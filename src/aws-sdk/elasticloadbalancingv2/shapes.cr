require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ElasticLoadBalancingV2
  # The specified ALPN policy is not supported.
  class ALPNPolicyNotSupportedException < ServiceError
    query_error
  end

  # Information about an action.
  #
  # Each rule must include exactly one of the following routing actions:
  # `forward`, `fixed-response`, or `redirect`, and it must be the last
  # action to be performed.
  #
  # Optionally, a rule for an HTTPS listener can also include one of the
  # following user authentication actions: `authenticate-oidc`,
  # `authenticate-cognito`, or `jwt-validation`.
  class Action
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The type of action.
    member type_ : (AWS::ElasticLoadBalancingV2::ActionTypeEnum | ::String), "Type", required: true,
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :enum}

    # The Amazon Resource Name (ARN) of the target group. Specify only when
    # `Type` is `forward` and you want to route to a single target group. To
    # route to multiple target groups, you must use `ForwardConfig` instead.
    member target_group_arn : ::String, "TargetGroupArn",
      query: {key: "TargetGroupArn", kind: :scalar},
      xml_read: {name: "TargetGroupArn", kind: :read_text}

    # [HTTPS listeners] Information about an identity provider that is
    # compliant with OpenID Connect (OIDC). Specify only when `Type` is
    # `authenticate-oidc`.
    member authenticate_oidc_config : AWS::ElasticLoadBalancingV2::AuthenticateOidcActionConfig, "AuthenticateOidcConfig",
      query: {key: "AuthenticateOidcConfig", kind: :nested},
      xml_read: {name: "AuthenticateOidcConfig", kind: :struct}

    # [HTTPS listeners] Information for using Amazon Cognito to authenticate
    # users. Specify only when `Type` is `authenticate-cognito`.
    member authenticate_cognito_config : AWS::ElasticLoadBalancingV2::AuthenticateCognitoActionConfig, "AuthenticateCognitoConfig",
      query: {key: "AuthenticateCognitoConfig", kind: :nested},
      xml_read: {name: "AuthenticateCognitoConfig", kind: :struct}

    # The order for the action. This value is required for rules with
    # multiple actions. The action with the lowest value for order is
    # performed first.
    member order : ::Int32, "Order",
      query: {key: "Order", kind: :scalar},
      xml_read: {name: "Order", kind: :read_i32}

    # [Application Load Balancer] Information for creating a redirect
    # action. Specify only when `Type` is `redirect`.
    member redirect_config : AWS::ElasticLoadBalancingV2::RedirectActionConfig, "RedirectConfig",
      query: {key: "RedirectConfig", kind: :nested},
      xml_read: {name: "RedirectConfig", kind: :struct}

    # [Application Load Balancer] Information for creating an action that
    # returns a custom HTTP response. Specify only when `Type` is
    # `fixed-response`.
    member fixed_response_config : AWS::ElasticLoadBalancingV2::FixedResponseActionConfig, "FixedResponseConfig",
      query: {key: "FixedResponseConfig", kind: :nested},
      xml_read: {name: "FixedResponseConfig", kind: :struct}

    # Information for creating an action that distributes requests among
    # multiple target groups. Specify only when `Type` is `forward`.
    #
    # If you specify both `ForwardConfig` and `TargetGroupArn`, you can
    # specify only one target group using `ForwardConfig` and it must be the
    # same target group specified in `TargetGroupArn`.
    member forward_config : AWS::ElasticLoadBalancingV2::ForwardActionConfig, "ForwardConfig",
      query: {key: "ForwardConfig", kind: :nested},
      xml_read: {name: "ForwardConfig", kind: :struct}

    # [HTTPS listeners] Information for validating JWT access tokens in
    # client requests. Specify only when `Type` is `jwt-validation`.
    member jwt_validation_config : AWS::ElasticLoadBalancingV2::JwtValidationActionConfig, "JwtValidationConfig",
      query: {key: "JwtValidationConfig", kind: :nested},
      xml_read: {name: "JwtValidationConfig", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::ActionTypeEnum, ActionTypeEnum,
    {Forward, "forward", ""},
    {AuthenticateOidc, "authenticate-oidc", ""},
    {AuthenticateCognito, "authenticate-cognito", ""},
    {Redirect, "redirect", ""},
    {FixedResponse, "fixed-response", ""},
    {JwtValidation, "jwt-validation", ""},
  )

  class AddListenerCertificatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    # **Required.**
    # The certificate to add. You can specify one certificate per call. Set
    # `CertificateArn` to the certificate ARN but do not set `IsDefault`.
    member certificates : ::Array(AWS::ElasticLoadBalancingV2::Certificate), "Certificates", required: true,
      query: {key: "Certificates", kind: :list}

    define_shape_methods
  end

  class AddListenerCertificatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the certificates in the certificate list.
    member certificates : ::Array(AWS::ElasticLoadBalancingV2::Certificate), "Certificates",
      xml_read: {name: "Certificates", kind: :list, elem: :struct}

    define_shape_methods
  end

  class AddTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arns : ::Array(::String), "ResourceArns", required: true,
      query: {key: "ResourceArns", kind: :list}

    # **Required.**
    # The tags.
    member tags : ::Array(AWS::ElasticLoadBalancingV2::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class AddTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class AddTrustStoreRevocationsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    # The revocation file to add.
    member revocation_contents : ::Array(AWS::ElasticLoadBalancingV2::RevocationContent), "RevocationContents",
      query: {key: "RevocationContents", kind: :list}

    define_shape_methods
  end

  class AddTrustStoreRevocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the revocation file added to the trust store.
    member trust_store_revocations : ::Array(AWS::ElasticLoadBalancingV2::TrustStoreRevocation), "TrustStoreRevocations",
      xml_read: {name: "TrustStoreRevocations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Information about the override status applied to a target.
  class AdministrativeOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The state of the override.
    member state : (AWS::ElasticLoadBalancingV2::TargetAdministrativeOverrideStateEnum | ::String), "State",
      xml_read: {name: "State", kind: :enum}

    # The reason code for the state.
    member reason : (AWS::ElasticLoadBalancingV2::TargetAdministrativeOverrideReasonEnum | ::String), "Reason",
      xml_read: {name: "Reason", kind: :enum}

    # A description of the override state that provides additional details.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::AdvertiseTrustStoreCaNamesEnum, AdvertiseTrustStoreCaNamesEnum,
    {On, "on", ""},
    {Off, "off", ""},
  )

  # The specified allocation ID does not exist.
  class AllocationIdNotFoundException < ServiceError
    query_error
  end

  # Information about anomaly detection and mitigation.
  class AnomalyDetection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The latest anomaly detection result.
    member result : (AWS::ElasticLoadBalancingV2::AnomalyResultEnum | ::String), "Result",
      xml_read: {name: "Result", kind: :enum}

    # Indicates whether anomaly mitigation is in progress.
    member mitigation_in_effect : (AWS::ElasticLoadBalancingV2::MitigationInEffectEnum | ::String), "MitigationInEffect",
      xml_read: {name: "MitigationInEffect", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::AnomalyResultEnum, AnomalyResultEnum,
    {Anomalous, "anomalous", ""},
    {Normal, "normal", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::AuthenticateCognitoActionConditionalBehaviorEnum, AuthenticateCognitoActionConditionalBehaviorEnum,
    {Deny, "deny", ""},
    {Allow, "allow", ""},
    {Authenticate, "authenticate", ""},
  )

  # Request parameters to use when integrating with Amazon Cognito to
  # authenticate users.
  class AuthenticateCognitoActionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Cognito user pool.
    member user_pool_arn : ::String, "UserPoolArn", required: true,
      query: {key: "UserPoolArn", kind: :scalar},
      xml_read: {name: "UserPoolArn", kind: :read_text}

    # **Required.**
    # The ID of the Amazon Cognito user pool client.
    member user_pool_client_id : ::String, "UserPoolClientId", required: true,
      query: {key: "UserPoolClientId", kind: :scalar},
      xml_read: {name: "UserPoolClientId", kind: :read_text}

    # **Required.**
    # The domain prefix or fully-qualified domain name of the Amazon Cognito
    # user pool.
    member user_pool_domain : ::String, "UserPoolDomain", required: true,
      query: {key: "UserPoolDomain", kind: :scalar},
      xml_read: {name: "UserPoolDomain", kind: :read_text}

    # The name of the cookie used to maintain session information. The
    # default is AWSELBAuthSessionCookie.
    member session_cookie_name : ::String, "SessionCookieName",
      query: {key: "SessionCookieName", kind: :scalar},
      xml_read: {name: "SessionCookieName", kind: :read_text}

    # The set of user claims to be requested from the IdP. The default is
    # `openid`.
    #
    # To verify which scope values your IdP supports and how to separate
    # multiple values, see the documentation for your IdP.
    member scope : ::String, "Scope",
      query: {key: "Scope", kind: :scalar},
      xml_read: {name: "Scope", kind: :read_text}

    # The maximum duration of the authentication session, in seconds. The
    # default is 604800 seconds (7 days).
    member session_timeout : ::Int64, "SessionTimeout",
      query: {key: "SessionTimeout", kind: :scalar},
      xml_read: {name: "SessionTimeout", kind: :read_i64}

    # The query parameters (up to 10) to include in the redirect request to
    # the authorization endpoint.
    member authentication_request_extra_params : ::Hash(::String, ::String), "AuthenticationRequestExtraParams",
      query: {key: "AuthenticationRequestExtraParams", kind: :map},
      xml_read: {name: "AuthenticationRequestExtraParams", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    # The behavior if the user is not authenticated. The following are
    # possible values:
    #
    # - deny - Return an HTTP 401 Unauthorized error.
    # - allow - Allow the request to be forwarded to the target.
    # - authenticate - Redirect the request to the IdP authorization
    #   endpoint. This is the default value.
    member on_unauthenticated_request : (AWS::ElasticLoadBalancingV2::AuthenticateCognitoActionConditionalBehaviorEnum | ::String), "OnUnauthenticatedRequest",
      query: {key: "OnUnauthenticatedRequest", kind: :scalar},
      xml_read: {name: "OnUnauthenticatedRequest", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::AuthenticateOidcActionConditionalBehaviorEnum, AuthenticateOidcActionConditionalBehaviorEnum,
    {Deny, "deny", ""},
    {Allow, "allow", ""},
    {Authenticate, "authenticate", ""},
  )

  # Request parameters when using an identity provider (IdP) that is
  # compliant with OpenID Connect (OIDC) to authenticate users.
  class AuthenticateOidcActionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The OIDC issuer identifier of the IdP. This must be a full URL,
    # including the HTTPS protocol, the domain, and the path.
    member issuer : ::String, "Issuer", required: true,
      query: {key: "Issuer", kind: :scalar},
      xml_read: {name: "Issuer", kind: :read_text}

    # **Required.**
    # The authorization endpoint of the IdP. This must be a full URL,
    # including the HTTPS protocol, the domain, and the path.
    member authorization_endpoint : ::String, "AuthorizationEndpoint", required: true,
      query: {key: "AuthorizationEndpoint", kind: :scalar},
      xml_read: {name: "AuthorizationEndpoint", kind: :read_text}

    # **Required.**
    # The token endpoint of the IdP. This must be a full URL, including the
    # HTTPS protocol, the domain, and the path.
    member token_endpoint : ::String, "TokenEndpoint", required: true,
      query: {key: "TokenEndpoint", kind: :scalar},
      xml_read: {name: "TokenEndpoint", kind: :read_text}

    # **Required.**
    # The user info endpoint of the IdP. This must be a full URL, including
    # the HTTPS protocol, the domain, and the path.
    member user_info_endpoint : ::String, "UserInfoEndpoint", required: true,
      query: {key: "UserInfoEndpoint", kind: :scalar},
      xml_read: {name: "UserInfoEndpoint", kind: :read_text}

    # **Required.**
    # The OAuth 2.0 client identifier.
    member client_id : ::String, "ClientId", required: true,
      query: {key: "ClientId", kind: :scalar},
      xml_read: {name: "ClientId", kind: :read_text}

    # The OAuth 2.0 client secret. This parameter is required if you are
    # creating a rule. If you are modifying a rule, you can omit this
    # parameter if you set `UseExistingClientSecret` to true.
    member client_secret : ::String, "ClientSecret",
      query: {key: "ClientSecret", kind: :scalar},
      xml_read: {name: "ClientSecret", kind: :read_text}

    # The name of the cookie used to maintain session information. The
    # default is AWSELBAuthSessionCookie.
    member session_cookie_name : ::String, "SessionCookieName",
      query: {key: "SessionCookieName", kind: :scalar},
      xml_read: {name: "SessionCookieName", kind: :read_text}

    # The set of user claims to be requested from the IdP. The default is
    # `openid`.
    #
    # To verify which scope values your IdP supports and how to separate
    # multiple values, see the documentation for your IdP.
    member scope : ::String, "Scope",
      query: {key: "Scope", kind: :scalar},
      xml_read: {name: "Scope", kind: :read_text}

    # The maximum duration of the authentication session, in seconds. The
    # default is 604800 seconds (7 days).
    member session_timeout : ::Int64, "SessionTimeout",
      query: {key: "SessionTimeout", kind: :scalar},
      xml_read: {name: "SessionTimeout", kind: :read_i64}

    # The query parameters (up to 10) to include in the redirect request to
    # the authorization endpoint.
    member authentication_request_extra_params : ::Hash(::String, ::String), "AuthenticationRequestExtraParams",
      query: {key: "AuthenticationRequestExtraParams", kind: :map},
      xml_read: {name: "AuthenticationRequestExtraParams", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    # The behavior if the user is not authenticated. The following are
    # possible values:
    #
    # - deny - Return an HTTP 401 Unauthorized error.
    # - allow - Allow the request to be forwarded to the target.
    # - authenticate - Redirect the request to the IdP authorization
    #   endpoint. This is the default value.
    member on_unauthenticated_request : (AWS::ElasticLoadBalancingV2::AuthenticateOidcActionConditionalBehaviorEnum | ::String), "OnUnauthenticatedRequest",
      query: {key: "OnUnauthenticatedRequest", kind: :scalar},
      xml_read: {name: "OnUnauthenticatedRequest", kind: :enum}

    # Indicates whether to use the existing client secret when modifying a
    # rule. If you are creating a rule, you can omit this parameter or set
    # it to false.
    member use_existing_client_secret : ::Bool, "UseExistingClientSecret",
      query: {key: "UseExistingClientSecret", kind: :scalar},
      xml_read: {name: "UseExistingClientSecret", kind: :read_bool}

    define_shape_methods
  end

  # Information about an Availability Zone.
  class AvailabilityZone
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Availability Zone.
    member zone_name : ::String, "ZoneName",
      xml_read: {name: "ZoneName", kind: :read_text}

    # The ID of the subnet. You can specify one subnet per Availability
    # Zone.
    member subnet_id : ::String, "SubnetId",
      xml_read: {name: "SubnetId", kind: :read_text}

    # [Application Load Balancers on Outposts] The ID of the Outpost.
    member outpost_id : ::String, "OutpostId",
      xml_read: {name: "OutpostId", kind: :read_text}

    # [Network Load Balancers] If you need static IP addresses for your load
    # balancer, you can specify one Elastic IP address per Availability Zone
    # when you create an internal-facing load balancer. For internal load
    # balancers, you can specify a private IP address from the IPv4 range of
    # the subnet.
    member load_balancer_addresses : ::Array(AWS::ElasticLoadBalancingV2::LoadBalancerAddress), "LoadBalancerAddresses",
      xml_read: {name: "LoadBalancerAddresses", kind: :list, elem: :struct}

    # [Network Load Balancers with UDP listeners] The IPv6 prefixes to use
    # for source NAT. For each subnet, specify an IPv6 prefix (/80 netmask)
    # from the subnet CIDR block or `auto_assigned` to use an IPv6 prefix
    # selected at random from the subnet CIDR block.
    member source_nat_ipv6_prefixes : ::Array(::String), "SourceNatIpv6Prefixes",
      xml_read: {name: "SourceNatIpv6Prefixes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The specified Availability Zone is not supported.
  class AvailabilityZoneNotSupportedException < ServiceError
    query_error
  end

  # The specified ca certificate bundle does not exist.
  class CaCertificatesBundleNotFoundException < ServiceError
    query_error
  end

  # You've exceeded the daily capacity decrease limit for this reservation.
  class CapacityDecreaseRequestsLimitExceededException < ServiceError
    query_error
  end

  # There is a pending capacity reservation.
  class CapacityReservationPendingException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::CapacityReservationStateEnum, CapacityReservationStateEnum,
    {Provisioned, "provisioned", ""},
    {Pending, "pending", ""},
    {Rebalancing, "rebalancing", ""},
    {Failed, "failed", ""},
  )

  # The status of a capacity reservation.
  class CapacityReservationStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status code.
    member code : (AWS::ElasticLoadBalancingV2::CapacityReservationStateEnum | ::String), "Code",
      xml_read: {name: "Code", kind: :enum}

    # The reason code for the status.
    member reason : ::String, "Reason",
      xml_read: {name: "Reason", kind: :read_text}

    define_shape_methods
  end

  # You've exceeded the capacity units limit.
  class CapacityUnitsLimitExceededException < ServiceError
    query_error
  end

  # Information about an SSL server certificate.
  class Certificate
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "CertificateArn",
      query: {key: "CertificateArn", kind: :scalar},
      xml_read: {name: "CertificateArn", kind: :read_text}

    # Indicates whether the certificate is the default certificate. Do not
    # set this value when specifying a certificate as an input. This value
    # is not included in the output when describing a listener, but is
    # included when describing listener certificates.
    member is_default : ::Bool, "IsDefault",
      query: {key: "IsDefault", kind: :scalar},
      xml_read: {name: "IsDefault", kind: :read_bool}

    define_shape_methods
  end

  # The specified certificate does not exist.
  class CertificateNotFoundException < ServiceError
    query_error
  end

  # Information about a cipher used in a policy.
  class Cipher
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the cipher.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The priority of the cipher.
    member priority : ::Int32, "Priority",
      xml_read: {name: "Priority", kind: :read_i32}

    define_shape_methods
  end

  # Describes a client certificate identity filter.
  class ClientCertificateIdentityFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The client certificate field to match. The possible values are:
    #
    # - `subject-cn` – The common name in the certificate subject.
    # - `subject-ou` – The organizational unit in the certificate subject.
    # - `san-dns` – A DNS name in the subject alternative name (SAN).
    # - `san-uri` – A URI in the subject alternative name (SAN).
    #
    # If the client certificate doesn't contain the field, the filter
    # doesn't match. If the field has multiple values, the filter matches if
    # it matches any one of the values.
    member field : (AWS::ElasticLoadBalancingV2::ClientCertificateIdentityFilterField | ::String), "Field", required: true,
      query: {key: "Field", kind: :scalar},
      xml_read: {name: "Field", kind: :enum}

    # **Required.**
    # The action to take when the client certificate matches the filter. The
    # only supported action is `accept`.
    member action : (AWS::ElasticLoadBalancingV2::ClientCertificateIdentityFilterAction | ::String), "Action", required: true,
      query: {key: "Action", kind: :scalar},
      xml_read: {name: "Action", kind: :enum}

    # **Required.**
    # The match type. The possible values are `exact` and `prefix`.
    #
    # For the `subject-cn`, `subject-ou`, and `san-dns` fields, matching is
    # case-insensitive. For the `san-uri` field, the scheme and host are
    # matched case-insensitively, and the rest of the URI is matched
    # case-sensitively.
    member match_type : (AWS::ElasticLoadBalancingV2::ClientCertificateIdentityFilterMatchType | ::String), "MatchType", required: true,
      query: {key: "MatchType", kind: :scalar},
      xml_read: {name: "MatchType", kind: :enum}

    # **Required.**
    # The value to match. The value must be 1–256 printable ASCII
    # characters.
    #
    # If the field is `san-uri`, the value must begin with a letter. Before
    # the first colon, the value can contain only letters, digits, plus
    # signs (+), hyphens (-), or periods (.). If the match type is `exact`,
    # the value must contain a colon. For example,
    # `spiffe://example.com/workload` is a valid value.
    member value : ::String, "Value", required: true,
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::ClientCertificateIdentityFilterAction, ClientCertificateIdentityFilterAction,
    {Accept, "accept", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::ClientCertificateIdentityFilterField, ClientCertificateIdentityFilterField,
    {SubjectCn, "subject-cn", ""},
    {SubjectOu, "subject-ou", ""},
    {SanDns, "san-dns", ""},
    {SanUri, "san-uri", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::ClientCertificateIdentityFilterMatchType, ClientCertificateIdentityFilterMatchType,
    {Exact, "exact", ""},
    {Prefix, "prefix", ""},
  )

  class CreateListenerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    # The protocol for connections from clients to the load balancer. For
    # Application Load Balancers, the supported protocols are HTTP and
    # HTTPS. For Network Load Balancers, the supported protocols are TCP,
    # TLS, UDP, TCP_UDP, QUIC, and TCP_QUIC. You can’t specify the UDP,
    # TCP_UDP, QUIC, or TCP_QUIC protocol if dual-stack mode is enabled. You
    # can't specify a protocol for a Gateway Load Balancer.
    member protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "Protocol",
      query: {key: "Protocol", kind: :scalar}

    # The port on which the load balancer is listening. You can't specify a
    # port for a Gateway Load Balancer.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # [HTTPS and TLS listeners] The security policy that defines which
    # protocols and ciphers are supported.
    #
    # We recommend `ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09`, which
    # supports TLS 1.3 and TLS 1.2 and offers hybrid post-quantum key
    # exchange. For more information about post-quantum cryptography, see
    # [Migrating to quantum-resistant
    # cryptography](http://aws.amazon.com/security/post-quantum-cryptography/migrating-to-post-quantum-cryptography/)
    # on the Amazon Web Services website.
    #
    # - If you need a FIPS security policy, we recommend
    #   `ELBSecurityPolicy-TLS13-1-2-Res-FIPS-PQ-2025-09`.
    # - [Application Load Balancers] If you need a CNSA 2.0 security policy,
    #   we recommend
    #   `ELBSecurityPolicy-TLS13-1-2-CNSA2-INTEROP2-FIPS-PQ-2026-07`.
    #
    # For more information, see [Security
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/describe-ssl-policies.html)
    # in the *Application Load Balancers Guide* and [Security
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/describe-ssl-policies.html)
    # in the *Network Load Balancers Guide*.
    member ssl_policy : ::String, "SslPolicy",
      query: {key: "SslPolicy", kind: :scalar}

    # [HTTPS and TLS listeners] The default certificate for the listener.
    # You must provide exactly one certificate. Set `CertificateArn` to the
    # certificate ARN but do not set `IsDefault`.
    member certificates : ::Array(AWS::ElasticLoadBalancingV2::Certificate), "Certificates",
      query: {key: "Certificates", kind: :list}

    # **Required.**
    # The actions for the default rule.
    member default_actions : ::Array(AWS::ElasticLoadBalancingV2::Action), "DefaultActions", required: true,
      query: {key: "DefaultActions", kind: :list}

    # [TLS listeners] The name of the Application-Layer Protocol Negotiation
    # (ALPN) policy. You can specify one policy name. The following are the
    # possible values:
    #
    # - `HTTP1Only`
    # - `HTTP2Only`
    # - `HTTP2Optional`
    # - `HTTP2Preferred`
    # - `None`
    #
    # For more information, see [ALPN
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-listeners.html#alpn-policies)
    # in the *Network Load Balancers Guide*.
    member alpn_policy : ::Array(::String), "AlpnPolicy",
      query: {key: "AlpnPolicy", kind: :list}

    # The tags to assign to the listener.
    member tags : ::Array(AWS::ElasticLoadBalancingV2::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # [HTTPS and TLS listeners] The mutual authentication configuration
    # information.
    member mutual_authentication : AWS::ElasticLoadBalancingV2::MutualAuthenticationAttributes, "MutualAuthentication",
      query: {key: "MutualAuthentication", kind: :nested}

    define_shape_methods
  end

  class CreateListenerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the listener.
    member listeners : ::Array(AWS::ElasticLoadBalancingV2::Listener), "Listeners",
      xml_read: {name: "Listeners", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreateLoadBalancerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the load balancer.
    #
    # This name must be unique per region per account, can have a maximum of
    # 32 characters, must contain only alphanumeric characters or hyphens,
    # must not begin or end with a hyphen, and must not begin with
    # "internal-".
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # The IDs of the subnets. You can specify only one subnet per
    # Availability Zone. You must specify either subnets or subnet mappings,
    # but not both. To specify an Elastic IP address, specify subnet
    # mappings instead of subnets.
    #
    # [Application Load Balancers] You must specify subnets from at least
    # two Availability Zones.
    #
    # [Application Load Balancers on Outposts] You must specify one Outpost
    # subnet.
    #
    # [Application Load Balancers on Local Zones] You can specify subnets
    # from one or more Local Zones.
    #
    # [Network Load Balancers and Gateway Load Balancers] You can specify
    # subnets from one or more Availability Zones.
    member subnets : ::Array(::String), "Subnets",
      query: {key: "Subnets", kind: :list}

    # The IDs of the subnets. You can specify only one subnet per
    # Availability Zone. You must specify either subnets or subnet mappings,
    # but not both.
    #
    # [Application Load Balancers] You must specify subnets from at least
    # two Availability Zones. You can't specify Elastic IP addresses for
    # your subnets.
    #
    # [Application Load Balancers on Outposts] You must specify one Outpost
    # subnet.
    #
    # [Application Load Balancers on Local Zones] You can specify subnets
    # from one or more Local Zones.
    #
    # [Network Load Balancers] You can specify subnets from one or more
    # Availability Zones. You can specify one Elastic IP address per subnet
    # if you need static IP addresses for your internet-facing load
    # balancer. For internal load balancers, you can specify one private IP
    # address per subnet from the IPv4 range of the subnet. For
    # internet-facing load balancer, you can specify one IPv6 address per
    # subnet.
    #
    # [Gateway Load Balancers] You can specify subnets from one or more
    # Availability Zones. You can't specify Elastic IP addresses for your
    # subnets.
    member subnet_mappings : ::Array(AWS::ElasticLoadBalancingV2::SubnetMapping), "SubnetMappings",
      query: {key: "SubnetMappings", kind: :list}

    # [Application Load Balancers and Network Load Balancers] The IDs of the
    # security groups for the load balancer.
    member security_groups : ::Array(::String), "SecurityGroups",
      query: {key: "SecurityGroups", kind: :list}

    # The nodes of an Internet-facing load balancer have public IP
    # addresses. The DNS name of an Internet-facing load balancer is
    # publicly resolvable to the public IP addresses of the nodes.
    # Therefore, Internet-facing load balancers can route requests from
    # clients over the internet.
    #
    # The nodes of an internal load balancer have only private IP addresses.
    # The DNS name of an internal load balancer is publicly resolvable to
    # the private IP addresses of the nodes. Therefore, internal load
    # balancers can route requests only from clients with access to the VPC
    # for the load balancer.
    #
    # The default is an Internet-facing load balancer.
    #
    # You can't specify a scheme for a Gateway Load Balancer.
    member scheme : (AWS::ElasticLoadBalancingV2::LoadBalancerSchemeEnum | ::String), "Scheme",
      query: {key: "Scheme", kind: :scalar}

    # The tags to assign to the load balancer.
    member tags : ::Array(AWS::ElasticLoadBalancingV2::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The type of load balancer. The default is `application`.
    member type_ : (AWS::ElasticLoadBalancingV2::LoadBalancerTypeEnum | ::String), "Type",
      query: {key: "Type", kind: :scalar}

    # The IP address type. Internal load balancers must use `ipv4`.
    #
    # [Application Load Balancers] The possible values are `ipv4` (IPv4
    # addresses), `dualstack` (IPv4 and IPv6 addresses), and
    # `dualstack-without-public-ipv4` (public IPv6 addresses and private
    # IPv4 and IPv6 addresses).
    #
    # [Network Load Balancers and Gateway Load Balancers] The possible
    # values are `ipv4` (IPv4 addresses) and `dualstack` (IPv4 and IPv6
    # addresses).
    member ip_address_type : (AWS::ElasticLoadBalancingV2::IpAddressType | ::String), "IpAddressType",
      query: {key: "IpAddressType", kind: :scalar}

    # [Application Load Balancers on Outposts] The ID of the customer-owned
    # address pool (CoIP pool).
    member customer_owned_ipv4_pool : ::String, "CustomerOwnedIpv4Pool",
      query: {key: "CustomerOwnedIpv4Pool", kind: :scalar}

    # [Network Load Balancers with UDP listeners] Indicates whether to use
    # an IPv6 prefix from each subnet for source NAT. The IP address type
    # must be `dualstack`. The default value is `off`.
    member enable_prefix_for_ipv6_source_nat : (AWS::ElasticLoadBalancingV2::EnablePrefixForIpv6SourceNatEnum | ::String), "EnablePrefixForIpv6SourceNat",
      query: {key: "EnablePrefixForIpv6SourceNat", kind: :scalar}

    # [Application Load Balancers] The IPAM pools to use with the load
    # balancer.
    member ipam_pools : AWS::ElasticLoadBalancingV2::IpamPools, "IpamPools",
      query: {key: "IpamPools", kind: :nested}

    define_shape_methods
  end

  class CreateLoadBalancerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the load balancer.
    member load_balancers : ::Array(AWS::ElasticLoadBalancingV2::LoadBalancer), "LoadBalancers",
      xml_read: {name: "LoadBalancers", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreateRuleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    # **Required.**
    # The conditions.
    member conditions : ::Array(AWS::ElasticLoadBalancingV2::RuleCondition), "Conditions", required: true,
      query: {key: "Conditions", kind: :list}

    # **Required.**
    # The rule priority. A listener can't have multiple rules with the same
    # priority.
    member priority : ::Int32, "Priority", required: true,
      query: {key: "Priority", kind: :scalar}

    # **Required.**
    # The actions.
    member actions : ::Array(AWS::ElasticLoadBalancingV2::Action), "Actions", required: true,
      query: {key: "Actions", kind: :list}

    # The tags to assign to the rule.
    member tags : ::Array(AWS::ElasticLoadBalancingV2::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The transforms to apply to requests that match this rule. You can add
    # one host header rewrite transform and one URL rewrite transform.
    member transforms : ::Array(AWS::ElasticLoadBalancingV2::RuleTransform), "Transforms",
      query: {key: "Transforms", kind: :list}

    define_shape_methods
  end

  class CreateRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the rule.
    member rules : ::Array(AWS::ElasticLoadBalancingV2::Rule), "Rules",
      xml_read: {name: "Rules", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreateTargetGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the target group.
    #
    # This name must be unique per region per account, can have a maximum of
    # 32 characters, must contain only alphanumeric characters or hyphens,
    # and must not begin or end with a hyphen.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # The protocol to use for routing traffic to the targets. For
    # Application Load Balancers, the supported protocols are HTTP and
    # HTTPS. For Network Load Balancers, the supported protocols are TCP,
    # TLS, UDP, TCP_UDP, QUIC, or TCP_QUIC. For Gateway Load Balancers, the
    # supported protocol is GENEVE. A TCP_UDP listener must be associated
    # with a TCP_UDP target group. A TCP_QUIC listener must be associated
    # with a TCP_QUIC target group. If the target is a Lambda function, this
    # parameter does not apply.
    member protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "Protocol",
      query: {key: "Protocol", kind: :scalar}

    # [HTTP/HTTPS protocol] The protocol version. Specify `GRPC` to send
    # requests to targets using gRPC. Specify `HTTP2` to send requests to
    # targets using HTTP/2. The default is `HTTP1`, which sends requests to
    # targets using HTTP/1.1.
    member protocol_version : ::String, "ProtocolVersion",
      query: {key: "ProtocolVersion", kind: :scalar}

    # The port on which the targets receive traffic. This port is used
    # unless you specify a port override when registering the target. If the
    # target is a Lambda function, this parameter does not apply. If the
    # protocol is GENEVE, the supported port is 6081.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The identifier of the virtual private cloud (VPC). If the target is a
    # Lambda function, this parameter does not apply. Otherwise, this
    # parameter is required.
    member vpc_id : ::String, "VpcId",
      query: {key: "VpcId", kind: :scalar}

    # The protocol the load balancer uses when performing health checks on
    # targets. For Application Load Balancers, the default is HTTP. For
    # Network Load Balancers and Gateway Load Balancers, the default is TCP.
    # The TCP protocol is not supported for health checks if the protocol of
    # the target group is HTTP or HTTPS. The GENEVE, TLS, UDP, TCP_UDP,
    # QUIC, and TCP_QUIC protocols are not supported for health checks.
    member health_check_protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "HealthCheckProtocol",
      query: {key: "HealthCheckProtocol", kind: :scalar}

    # The port the load balancer uses when performing health checks on
    # targets. If the protocol is HTTP, HTTPS, TCP, TLS, UDP, TCP_UDP, QUIC,
    # or TCP_QUIC the default is `traffic-port`, which is the port on which
    # each target receives traffic from the load balancer. If the protocol
    # is GENEVE, the default is port 80.
    member health_check_port : ::String, "HealthCheckPort",
      query: {key: "HealthCheckPort", kind: :scalar}

    # Indicates whether health checks are enabled. If the target type is
    # `lambda`, health checks are disabled by default but can be enabled. If
    # the target type is `instance`, `ip`, or `alb`, health checks are
    # always enabled and can't be disabled.
    member health_check_enabled : ::Bool, "HealthCheckEnabled",
      query: {key: "HealthCheckEnabled", kind: :scalar}

    # [HTTP/HTTPS health checks] The destination for health checks on the
    # targets.
    #
    # [HTTP1 or HTTP2 protocol version] The ping path. The default is /.
    #
    # [GRPC protocol version] The path of a custom health check method with
    # the format /package.service/method. The default is /Amazon Web
    # Services.ALB/healthcheck.
    member health_check_path : ::String, "HealthCheckPath",
      query: {key: "HealthCheckPath", kind: :scalar}

    # The approximate amount of time, in seconds, between health checks of
    # an individual target. The range is 5-300. If the target group protocol
    # is TCP, TLS, UDP, TCP_UDP, QUIC, TCP_QUIC, HTTP or HTTPS, the default
    # is 30 seconds. If the target group protocol is GENEVE, the default is
    # 10 seconds. If the target type is `lambda`, the default is 35 seconds.
    member health_check_interval_seconds : ::Int32, "HealthCheckIntervalSeconds",
      query: {key: "HealthCheckIntervalSeconds", kind: :scalar}

    # The amount of time, in seconds, during which no response from a target
    # means a failed health check. The range is 2–120 seconds. For target
    # groups with a protocol of HTTP, the default is 6 seconds. For target
    # groups with a protocol of TCP, TLS or HTTPS, the default is 10
    # seconds. For target groups with a protocol of GENEVE, the default is 5
    # seconds. If the target type is `lambda`, the default is 30 seconds.
    member health_check_timeout_seconds : ::Int32, "HealthCheckTimeoutSeconds",
      query: {key: "HealthCheckTimeoutSeconds", kind: :scalar}

    # The number of consecutive health check successes required before
    # considering a target healthy. The range is 2-10. If the target group
    # protocol is TCP, TCP_UDP, UDP, TLS, HTTP or HTTPS, the default is 5.
    # For target groups with a protocol of GENEVE, the default is 5. If the
    # target type is `lambda`, the default is 5.
    member healthy_threshold_count : ::Int32, "HealthyThresholdCount",
      query: {key: "HealthyThresholdCount", kind: :scalar}

    # The number of consecutive health check failures required before
    # considering a target unhealthy. The range is 2-10. If the target group
    # protocol is TCP, TCP_UDP, UDP, TLS, QUIC, TCP_QUIC, HTTP or HTTPS, the
    # default is 2. For target groups with a protocol of GENEVE, the default
    # is 2. If the target type is `lambda`, the default is 5.
    member unhealthy_threshold_count : ::Int32, "UnhealthyThresholdCount",
      query: {key: "UnhealthyThresholdCount", kind: :scalar}

    # [HTTP/HTTPS health checks] The HTTP or gRPC codes to use when checking
    # for a successful response from a target. For target groups with a
    # protocol of TCP, TCP_UDP, UDP, QUIC, TCP_QUIC, or TLS the range is
    # 200-599. For target groups with a protocol of HTTP or HTTPS, the range
    # is 200-499. For target groups with a protocol of GENEVE, the range is
    # 200-399.
    member matcher : AWS::ElasticLoadBalancingV2::Matcher, "Matcher",
      query: {key: "Matcher", kind: :nested}

    # The type of target that you must specify when registering targets with
    # this target group. You can't specify targets for a target group using
    # more than one target type.
    #
    # - `instance` - Register targets by instance ID. This is the default
    #   value.
    # - `ip` - Register targets by IP address. You can specify IP addresses
    #   from the subnets of the virtual private cloud (VPC) for the target
    #   group, the RFC 1918 range (10.0.0.0/8, 172.16.0.0/12, and
    #   192.168.0.0/16), and the RFC 6598 range (100.64.0.0/10). You can't
    #   specify publicly routable IP addresses.
    # - `lambda` - Register a single Lambda function as a target.
    # - `alb` - Register a single Application Load Balancer as a target.
    member target_type : (AWS::ElasticLoadBalancingV2::TargetTypeEnum | ::String), "TargetType",
      query: {key: "TargetType", kind: :scalar}

    # The tags to assign to the target group.
    member tags : ::Array(AWS::ElasticLoadBalancingV2::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The IP address type. The default value is `ipv4`.
    member ip_address_type : (AWS::ElasticLoadBalancingV2::TargetGroupIpAddressTypeEnum | ::String), "IpAddressType",
      query: {key: "IpAddressType", kind: :scalar}

    # The port on which the target control agent and application load
    # balancer exchange management traffic for the target optimizer feature.
    member target_control_port : ::Int32, "TargetControlPort",
      query: {key: "TargetControlPort", kind: :scalar}

    # Specifies whether to enable QUIC connection ID encryption for the
    # target group. You can enable it only if the protocol is `QUIC` or
    # `TCP_QUIC` and the IP address type is `ipv4`. The default is `false`.
    #
    # If you enable it, Elastic Load Balancing creates a secret in your
    # Amazon Web Services account that it manages for you in Amazon Web
    # Services Secrets Manager (Secrets Manager), and rotates the encryption
    # keys automatically. Your targets read their keys from the secret and
    # use them to encrypt the server ID and the nonce in the connection IDs
    # that they generate. You can't enable or disable QUIC connection ID
    # encryption after you create the target group. For more information,
    # see [Encrypt QUIC connection IDs for your Network Load Balancer target
    # groups](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/quic-cid-encryption.html).
    member quic_cid_encryption_enabled : ::Bool, "QuicCidEncryptionEnabled",
      query: {key: "QuicCidEncryptionEnabled", kind: :scalar}

    define_shape_methods
  end

  class CreateTargetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the target group.
    member target_groups : ::Array(AWS::ElasticLoadBalancingV2::TargetGroup), "TargetGroups",
      xml_read: {name: "TargetGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreateTrustStoreRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the trust store.
    #
    # This name must be unique per region and can't be changed after
    # creation.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # The Amazon S3 bucket for the ca certificates bundle.
    member ca_certificates_bundle_s3_bucket : ::String, "CaCertificatesBundleS3Bucket", required: true,
      query: {key: "CaCertificatesBundleS3Bucket", kind: :scalar}

    # **Required.**
    # The Amazon S3 path for the ca certificates bundle.
    member ca_certificates_bundle_s3_key : ::String, "CaCertificatesBundleS3Key", required: true,
      query: {key: "CaCertificatesBundleS3Key", kind: :scalar}

    # The Amazon S3 object version for the ca certificates bundle. If
    # undefined the current version is used.
    member ca_certificates_bundle_s3_object_version : ::String, "CaCertificatesBundleS3ObjectVersion",
      query: {key: "CaCertificatesBundleS3ObjectVersion", kind: :scalar}

    # The tags to assign to the trust store.
    member tags : ::Array(AWS::ElasticLoadBalancingV2::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class CreateTrustStoreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the trust store created.
    member trust_stores : ::Array(AWS::ElasticLoadBalancingV2::TrustStore), "TrustStores",
      xml_read: {name: "TrustStores", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The specified association can't be within the same account.
  class DeleteAssociationSameAccountException < ServiceError
    query_error
  end

  class DeleteListenerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteListenerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteLoadBalancerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteLoadBalancerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteRuleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "RuleArn", required: true,
      query: {key: "RuleArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteSharedTrustStoreAssociationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true,
      query: {key: "ResourceArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteSharedTrustStoreAssociationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteTargetGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn", required: true,
      query: {key: "TargetGroupArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteTargetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteTrustStoreRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteTrustStoreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeregisterTargetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn", required: true,
      query: {key: "TargetGroupArn", kind: :scalar}

    # **Required.**
    # The targets. If you specified a port override when you registered a
    # target, you must specify both the target ID and the port when you
    # deregister it.
    member targets : ::Array(AWS::ElasticLoadBalancingV2::TargetDescription), "Targets", required: true,
      query: {key: "Targets", kind: :list}

    define_shape_methods
  end

  class DeregisterTargetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DescribeAccountLimitsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeAccountLimitsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the limits.
    member limits : ::Array(AWS::ElasticLoadBalancingV2::Limit), "Limits",
      xml_read: {name: "Limits", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeCapacityReservationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    define_shape_methods
  end

  class DescribeCapacityReservationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The last time the capacity reservation was modified.
    member last_modified_time : ::Time, "LastModifiedTime",
      xml_read: {name: "LastModifiedTime", kind: :read_time}

    # The amount of daily capacity decreases remaining.
    member decrease_requests_remaining : ::Int32, "DecreaseRequestsRemaining",
      xml_read: {name: "DecreaseRequestsRemaining", kind: :read_i32}

    # The requested minimum capacity reservation for the load balancer
    member minimum_load_balancer_capacity : AWS::ElasticLoadBalancingV2::MinimumLoadBalancerCapacity, "MinimumLoadBalancerCapacity",
      xml_read: {name: "MinimumLoadBalancerCapacity", kind: :struct}

    # The state of the capacity reservation.
    member capacity_reservation_state : ::Array(AWS::ElasticLoadBalancingV2::ZonalCapacityReservationState), "CapacityReservationState",
      xml_read: {name: "CapacityReservationState", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeListenerAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    define_shape_methods
  end

  class DescribeListenerAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the listener attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::ListenerAttribute), "Attributes",
      xml_read: {name: "Attributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeListenerCertificatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Names (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeListenerCertificatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the certificates.
    member certificates : ::Array(AWS::ElasticLoadBalancingV2::Certificate), "Certificates",
      xml_read: {name: "Certificates", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeListenersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn",
      query: {key: "LoadBalancerArn", kind: :scalar}

    # The Amazon Resource Names (ARN) of the listeners.
    member listener_arns : ::Array(::String), "ListenerArns",
      query: {key: "ListenerArns", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeListenersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the listeners.
    member listeners : ::Array(AWS::ElasticLoadBalancingV2::Listener), "Listeners",
      xml_read: {name: "Listeners", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeLoadBalancerAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    define_shape_methods
  end

  class DescribeLoadBalancerAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the load balancer attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::LoadBalancerAttribute), "Attributes",
      xml_read: {name: "Attributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeLoadBalancersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Names (ARN) of the load balancers. You can specify
    # up to 20 load balancers in a single call.
    member load_balancer_arns : ::Array(::String), "LoadBalancerArns",
      query: {key: "LoadBalancerArns", kind: :list}

    # The names of the load balancers.
    member names : ::Array(::String), "Names",
      query: {key: "Names", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeLoadBalancersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the load balancers.
    member load_balancers : ::Array(AWS::ElasticLoadBalancingV2::LoadBalancer), "LoadBalancers",
      xml_read: {name: "LoadBalancers", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeRulesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn",
      query: {key: "ListenerArn", kind: :scalar}

    # The Amazon Resource Names (ARN) of the rules.
    member rule_arns : ::Array(::String), "RuleArns",
      query: {key: "RuleArns", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the rules.
    member rules : ::Array(AWS::ElasticLoadBalancingV2::Rule), "Rules",
      xml_read: {name: "Rules", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeSSLPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The names of the policies.
    member names : ::Array(::String), "Names",
      query: {key: "Names", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    # The type of load balancer. The default lists the SSL policies for all
    # load balancers.
    member load_balancer_type : (AWS::ElasticLoadBalancingV2::LoadBalancerTypeEnum | ::String), "LoadBalancerType",
      query: {key: "LoadBalancerType", kind: :scalar}

    define_shape_methods
  end

  class DescribeSSLPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the security policies.
    member ssl_policies : ::Array(AWS::ElasticLoadBalancingV2::SslPolicy), "SslPolicies",
      xml_read: {name: "SslPolicies", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Names (ARN) of the resources. You can specify up
    # to 20 resources in a single call.
    member resource_arns : ::Array(::String), "ResourceArns", required: true,
      query: {key: "ResourceArns", kind: :list}

    define_shape_methods
  end

  class DescribeTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the tags.
    member tag_descriptions : ::Array(AWS::ElasticLoadBalancingV2::TagDescription), "TagDescriptions",
      xml_read: {name: "TagDescriptions", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeTargetGroupAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn", required: true,
      query: {key: "TargetGroupArn", kind: :scalar}

    define_shape_methods
  end

  class DescribeTargetGroupAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the target group attributes
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::TargetGroupAttribute), "Attributes",
      xml_read: {name: "Attributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeTargetGroupsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn",
      query: {key: "LoadBalancerArn", kind: :scalar}

    # The Amazon Resource Names (ARN) of the target groups.
    member target_group_arns : ::Array(::String), "TargetGroupArns",
      query: {key: "TargetGroupArns", kind: :list}

    # The names of the target groups.
    member names : ::Array(::String), "Names",
      query: {key: "Names", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeTargetGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the target groups.
    member target_groups : ::Array(AWS::ElasticLoadBalancingV2::TargetGroup), "TargetGroups",
      xml_read: {name: "TargetGroups", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeTargetHealthRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn", required: true,
      query: {key: "TargetGroupArn", kind: :scalar}

    # The targets.
    member targets : ::Array(AWS::ElasticLoadBalancingV2::TargetDescription), "Targets",
      query: {key: "Targets", kind: :list}

    # Used to include anomaly detection information.
    member include_ : ::Array((AWS::ElasticLoadBalancingV2::DescribeTargetHealthInputIncludeEnum | ::String)), "Include",
      query: {key: "Include", kind: :list}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::DescribeTargetHealthInputIncludeEnum, DescribeTargetHealthInputIncludeEnum,
    {Anomaly, "AnomalyDetection", ""},
    {All, "All", ""},
  )

  class DescribeTargetHealthResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the health of the targets.
    member target_health_descriptions : ::Array(AWS::ElasticLoadBalancingV2::TargetHealthDescription), "TargetHealthDescriptions",
      xml_read: {name: "TargetHealthDescriptions", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DescribeTrustStoreAssociationsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeTrustStoreAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the resources the trust store is associated to.
    member trust_store_associations : ::Array(AWS::ElasticLoadBalancingV2::TrustStoreAssociation), "TrustStoreAssociations",
      xml_read: {name: "TrustStoreAssociations", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  # Information about the revocations used by a trust store.
  class DescribeTrustStoreRevocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn",
      xml_read: {name: "TrustStoreArn", kind: :read_text}

    # The revocation ID of a revocation file in use.
    member revocation_id : ::Int64, "RevocationId",
      xml_read: {name: "RevocationId", kind: :read_i64}

    # The type of revocation file.
    member revocation_type : (AWS::ElasticLoadBalancingV2::RevocationType | ::String), "RevocationType",
      xml_read: {name: "RevocationType", kind: :enum}

    # The number of revoked certificates.
    member number_of_revoked_entries : ::Int64, "NumberOfRevokedEntries",
      xml_read: {name: "NumberOfRevokedEntries", kind: :read_i64}

    define_shape_methods
  end

  class DescribeTrustStoreRevocationsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    # The revocation IDs of the revocation files you want to describe.
    member revocation_ids : ::Array(::Int64), "RevocationIds",
      query: {key: "RevocationIds", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeTrustStoreRevocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the revocation file in the trust store.
    member trust_store_revocations : ::Array(AWS::ElasticLoadBalancingV2::DescribeTrustStoreRevocation), "TrustStoreRevocations",
      xml_read: {name: "TrustStoreRevocations", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  class DescribeTrustStoresRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arns : ::Array(::String), "TrustStoreArns",
      query: {key: "TrustStoreArns", kind: :list}

    # The names of the trust stores.
    member names : ::Array(::String), "Names",
      query: {key: "Names", kind: :list}

    # The marker for the next set of results. (You received this marker from
    # a previous call.)
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The maximum number of results to return with this call.
    member page_size : ::Int32, "PageSize",
      query: {key: "PageSize", kind: :scalar}

    define_shape_methods
  end

  class DescribeTrustStoresResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the trust stores.
    member trust_stores : ::Array(AWS::ElasticLoadBalancingV2::TrustStore), "TrustStores",
      xml_read: {name: "TrustStores", kind: :list, elem: :struct}

    # If there are additional results, this is the marker for the next set
    # of results. Otherwise, this is null.
    member next_marker : ::String, "NextMarker",
      xml_read: {name: "NextMarker", kind: :read_text}

    define_shape_methods
  end

  # A listener with the specified port already exists.
  class DuplicateListenerException < ServiceError
    query_error
  end

  # A load balancer with the specified name already exists.
  class DuplicateLoadBalancerNameException < ServiceError
    query_error
  end

  # A tag key was specified more than once.
  class DuplicateTagKeysException < ServiceError
    query_error
  end

  # A target group with the specified name already exists.
  class DuplicateTargetGroupNameException < ServiceError
    query_error
  end

  # A trust store with the specified name already exists.
  class DuplicateTrustStoreNameException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::EnablePrefixForIpv6SourceNatEnum, EnablePrefixForIpv6SourceNatEnum,
    {On, "on", ""},
    {Off, "off", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::EnforceSecurityGroupInboundRulesOnPrivateLinkTrafficEnum, EnforceSecurityGroupInboundRulesOnPrivateLinkTrafficEnum,
    {On, "on", ""},
    {Off, "off", ""},
  )

  # Information about an action that returns a custom HTTP response.
  class FixedResponseActionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The message.
    member message_body : ::String, "MessageBody",
      query: {key: "MessageBody", kind: :scalar},
      xml_read: {name: "MessageBody", kind: :read_text}

    # **Required.**
    # The HTTP response code (2XX, 4XX, or 5XX).
    member status_code : ::String, "StatusCode", required: true,
      query: {key: "StatusCode", kind: :scalar},
      xml_read: {name: "StatusCode", kind: :read_text}

    # The content type.
    #
    # Valid Values: text/plain | text/css | text/html |
    # application/javascript | application/json
    member content_type : ::String, "ContentType",
      query: {key: "ContentType", kind: :scalar},
      xml_read: {name: "ContentType", kind: :read_text}

    define_shape_methods
  end

  # Information about a forward action.
  class ForwardActionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The target groups.
    member target_groups : ::Array(AWS::ElasticLoadBalancingV2::TargetGroupTuple), "TargetGroups",
      query: {key: "TargetGroups", kind: :list},
      xml_read: {name: "TargetGroups", kind: :list, elem: :struct}

    # The target group stickiness for the rule.
    member target_group_stickiness_config : AWS::ElasticLoadBalancingV2::TargetGroupStickinessConfig, "TargetGroupStickinessConfig",
      query: {key: "TargetGroupStickinessConfig", kind: :nested},
      xml_read: {name: "TargetGroupStickinessConfig", kind: :struct}

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true,
      query: {key: "ResourceArn", kind: :scalar}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The content of the resource policy.
    member policy : ::String, "Policy",
      xml_read: {name: "Policy", kind: :read_text}

    define_shape_methods
  end

  class GetTrustStoreCaCertificatesBundleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    define_shape_methods
  end

  class GetTrustStoreCaCertificatesBundleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ca certificate bundles Amazon S3 URI.
    member location : ::String, "Location",
      xml_read: {name: "Location", kind: :read_text}

    define_shape_methods
  end

  class GetTrustStoreRevocationContentRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    # **Required.**
    # The revocation ID of the revocation file.
    member revocation_id : ::Int64, "RevocationId", required: true,
      query: {key: "RevocationId", kind: :scalar}

    define_shape_methods
  end

  class GetTrustStoreRevocationContentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The revocation files Amazon S3 URI.
    member location : ::String, "Location",
      xml_read: {name: "Location", kind: :read_text}

    define_shape_methods
  end

  # The health of the specified targets could not be retrieved due to an
  # internal error.
  class HealthUnavailableException < ServiceError
    query_error
  end

  # Information about a host header condition.
  class HostHeaderConditionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The host names. The maximum length of each string is 128 characters.
    # The comparison is case insensitive. The following wildcard characters
    # are supported: * (matches 0 or more characters) and ? (matches exactly
    # 1 character). You must include at least one "." character. You can
    # include only alphabetical characters after the final "." character.
    #
    # If you specify multiple strings, the condition is satisfied if one of
    # the strings matches the host name.
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    # The regular expressions to compare against the host header. The
    # maximum length of each string is 128 characters.
    member regex_values : ::Array(::String), "RegexValues",
      query: {key: "RegexValues", kind: :list},
      xml_read: {name: "RegexValues", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Information about a host header rewrite transform. This transform
  # matches a pattern in the host header in an HTTP request and replaces it
  # with the specified string.
  class HostHeaderRewriteConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The host header rewrite transform. Each transform consists of a
    # regular expression to match and a replacement string.
    member rewrites : ::Array(AWS::ElasticLoadBalancingV2::RewriteConfig), "Rewrites",
      query: {key: "Rewrites", kind: :list},
      xml_read: {name: "Rewrites", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Information about an HTTP header condition.
  #
  # There is a set of standard HTTP header fields. You can also define
  # custom HTTP header fields.
  class HttpHeaderConditionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the HTTP header field. The maximum length is 40
    # characters. The header name is case insensitive. The allowed
    # characters are specified by RFC 7230. Wildcards are not supported.
    #
    # You can't use an HTTP header condition to specify the host header.
    # Instead, use a [host
    # condition](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-listeners.html#host-conditions).
    member http_header_name : ::String, "HttpHeaderName",
      query: {key: "HttpHeaderName", kind: :scalar},
      xml_read: {name: "HttpHeaderName", kind: :read_text}

    # The strings to compare against the value of the HTTP header. The
    # maximum length of each string is 128 characters. The comparison
    # strings are case insensitive. The following wildcard characters are
    # supported: * (matches 0 or more characters) and ? (matches exactly 1
    # character).
    #
    # If the same header appears multiple times in the request, we search
    # them in order until a match is found.
    #
    # If you specify multiple strings, the condition is satisfied if one of
    # the strings matches the value of the HTTP header. To require that all
    # of the strings are a match, create one condition per string.
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    # The regular expression to compare against the HTTP header. The maximum
    # length of each string is 128 characters.
    member regex_values : ::Array(::String), "RegexValues",
      query: {key: "RegexValues", kind: :list},
      xml_read: {name: "RegexValues", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Information about an HTTP method condition.
  #
  # HTTP defines a set of request methods, also referred to as HTTP verbs.
  # For more information, see the [HTTP Method
  # Registry](https://www.iana.org/assignments/http-methods/http-methods.xhtml).
  # You can also define custom HTTP methods.
  class HttpRequestMethodConditionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the request method. The maximum length is 40 characters.
    # The allowed characters are A-Z, hyphen (-), and underscore (_). The
    # comparison is case sensitive. Wildcards are not supported; therefore,
    # the method name must be an exact match.
    #
    # If you specify multiple strings, the condition is satisfied if one of
    # the strings matches the HTTP request method. We recommend that you
    # route GET and HEAD requests in the same way, because the response to a
    # HEAD request may be cached.
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The specified configuration is not valid with this protocol.
  class IncompatibleProtocolsException < ServiceError
    query_error
  end

  # There is insufficient capacity to reserve.
  class InsufficientCapacityException < ServiceError
    query_error
  end

  # The specified ca certificate bundle is in an invalid format, or corrupt.
  class InvalidCaCertificatesBundleException < ServiceError
    query_error
  end

  # The requested configuration is not valid.
  class InvalidConfigurationRequestException < ServiceError
    query_error
  end

  # The requested action is not valid.
  class InvalidLoadBalancerActionException < ServiceError
    query_error
  end

  # The provided revocation file is an invalid format, or uses an incorrect
  # algorithm.
  class InvalidRevocationContentException < ServiceError
    query_error
  end

  # The requested scheme is not valid.
  class InvalidSchemeException < ServiceError
    query_error
  end

  # The specified security group does not exist.
  class InvalidSecurityGroupException < ServiceError
    query_error
  end

  # The specified subnet is out of available addresses.
  class InvalidSubnetException < ServiceError
    query_error
  end

  # The specified target does not exist, is not in the same VPC as the
  # target group, or has an unsupported instance type.
  class InvalidTargetException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::IpAddressType, IpAddressType,
    {Ipv4, "ipv4", ""},
    {Dualstack, "dualstack", ""},
    {DualstackWithoutPublicIpv4, "dualstack-without-public-ipv4", ""},
  )

  # An IPAM pool is a collection of IP address CIDRs. IPAM pools enable you
  # to organize your IP addresses according to your routing and security
  # needs.
  class IpamPools
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The ID of the IPv4 IPAM pool.
    member ipv4_ipam_pool_id : ::String, "Ipv4IpamPoolId",
      query: {key: "Ipv4IpamPoolId", kind: :scalar},
      xml_read: {name: "Ipv4IpamPoolId", kind: :read_text}

    define_shape_methods
  end

  # Information about an additional claim to validate.
  class JwtValidationActionAdditionalClaim
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The format of the claim value.
    member format : (AWS::ElasticLoadBalancingV2::JwtValidationActionAdditionalClaimFormatEnum | ::String), "Format", required: true,
      query: {key: "Format", kind: :scalar},
      xml_read: {name: "Format", kind: :enum}

    # **Required.**
    # The name of the claim. You can't specify `exp`, `iss`, `nbf`, or `iat`
    # because we validate them by default.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The claim value. The maximum size of the list is 10. Each value can be
    # up to 256 characters in length. If the format is
    # `space-separated-values`, the values can't include spaces.
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::JwtValidationActionAdditionalClaimFormatEnum, JwtValidationActionAdditionalClaimFormatEnum,
    {SingleString, "single-string", ""},
    {StringArray, "string-array", ""},
    {SpaceSeparatedValues, "space-separated-values", ""},
  )

  # Information about a JSON Web Token (JWT) validation action.
  class JwtValidationActionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The JSON Web Key Set (JWKS) endpoint. This endpoint contains JSON Web
    # Keys (JWK) that are used to validate signatures from the provider.
    #
    # This must be a full URL, including the HTTPS protocol, the domain, and
    # the path. The maximum length is 256 characters.
    member jwks_endpoint : ::String, "JwksEndpoint", required: true,
      query: {key: "JwksEndpoint", kind: :scalar},
      xml_read: {name: "JwksEndpoint", kind: :read_text}

    # **Required.**
    # The issuer of the JWT. The maximum length is 256 characters.
    member issuer : ::String, "Issuer", required: true,
      query: {key: "Issuer", kind: :scalar},
      xml_read: {name: "Issuer", kind: :read_text}

    # Additional claims to validate. The maximum size of the list is 10. We
    # validate the `exp`, `iss`, `nbf`, and `iat` claims by default.
    member additional_claims : ::Array(AWS::ElasticLoadBalancingV2::JwtValidationActionAdditionalClaim), "AdditionalClaims",
      query: {key: "AdditionalClaims", kind: :list},
      xml_read: {name: "AdditionalClaims", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Information about an Elastic Load Balancing resource limit for your
  # Amazon Web Services account.
  #
  # For more information, see the following:
  #
  # - [Quotas for your Application Load
  #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-limits.html)
  # - [Quotas for your Network Load
  #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-limits.html)
  # - [Quotas for your Gateway Load
  #   Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/gateway/quotas-limits.html)
  class Limit
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the limit.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The maximum value of the limit.
    member max : ::String, "Max",
      xml_read: {name: "Max", kind: :read_text}

    define_shape_methods
  end

  # Information about a listener.
  class Listener
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn",
      xml_read: {name: "ListenerArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn",
      xml_read: {name: "LoadBalancerArn", kind: :read_text}

    # The port on which the load balancer is listening.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # The protocol for connections from clients to the load balancer.
    member protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "Protocol",
      xml_read: {name: "Protocol", kind: :enum}

    # [HTTPS or TLS listener] The default certificate for the listener.
    member certificates : ::Array(AWS::ElasticLoadBalancingV2::Certificate), "Certificates",
      xml_read: {name: "Certificates", kind: :list, elem: :struct}

    # [HTTPS or TLS listener] The security policy that defines which
    # protocols and ciphers are supported.
    member ssl_policy : ::String, "SslPolicy",
      xml_read: {name: "SslPolicy", kind: :read_text}

    # The default actions for the listener.
    member default_actions : ::Array(AWS::ElasticLoadBalancingV2::Action), "DefaultActions",
      xml_read: {name: "DefaultActions", kind: :list, elem: :struct}

    # [TLS listener] The name of the Application-Layer Protocol Negotiation
    # (ALPN) policy.
    member alpn_policy : ::Array(::String), "AlpnPolicy",
      xml_read: {name: "AlpnPolicy", kind: :list, elem: :read_text}

    # The mutual authentication configuration information.
    member mutual_authentication : AWS::ElasticLoadBalancingV2::MutualAuthenticationAttributes, "MutualAuthentication",
      xml_read: {name: "MutualAuthentication", kind: :struct}

    define_shape_methods
  end

  # Information about a listener attribute.
  class ListenerAttribute
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the attribute.
    #
    # The following attribute is supported by Network Load Balancers, and
    # Gateway Load Balancers.
    #
    # - `tcp.idle_timeout.seconds` - The tcp idle timeout value, in seconds.
    #   The valid range is 60-6000 seconds. The default is 350 seconds.
    #
    # The following attribute is only supported by Gateway Load Balancers:
    #
    # - `send_tcp_reset.on_idle_timeout.enabled` – Specifies whether the
    #   Gateway Load Balancer sends a TCP Reset to the sender of traffic
    #   when a TCP flow's idle timeout expires. This attribute also applies
    #   to non-SYN TCP packets received for flows that are not in the flow
    #   table. The value is `true` or `false`. The default is `false`.
    #
    # The following attributes are only supported by Application Load
    # Balancers.
    #
    # - `routing.http.request.x_amzn_mtls_clientcert_serial_number.header_name`
    #   - Enables you to modify the header name of the
    #   **X-Amzn-Mtls-Clientcert-Serial-Number** HTTP request header.
    # - `routing.http.request.x_amzn_mtls_clientcert_issuer.header_name` -
    #   Enables you to modify the header name of the
    #   **X-Amzn-Mtls-Clientcert-Issuer** HTTP request header.
    # - `routing.http.request.x_amzn_mtls_clientcert_subject.header_name` -
    #   Enables you to modify the header name of the
    #   **X-Amzn-Mtls-Clientcert-Subject** HTTP request header.
    # - `routing.http.request.x_amzn_mtls_clientcert_validity.header_name` -
    #   Enables you to modify the header name of the
    #   **X-Amzn-Mtls-Clientcert-Validity** HTTP request header.
    # - `routing.http.request.x_amzn_mtls_clientcert_leaf.header_name` -
    #   Enables you to modify the header name of the
    #   **X-Amzn-Mtls-Clientcert-Leaf** HTTP request header.
    # - `routing.http.request.x_amzn_mtls_clientcert.header_name` - Enables
    #   you to modify the header name of the **X-Amzn-Mtls-Clientcert** HTTP
    #   request header.
    # - `routing.http.request.x_amzn_tls_version.header_name` - Enables you
    #   to modify the header name of the **X-Amzn-Tls-Version** HTTP request
    #   header.
    # - `routing.http.request.x_amzn_tls_cipher_suite.header_name` - Enables
    #   you to modify the header name of the **X-Amzn-Tls-Cipher-Suite**
    #   HTTP request header.
    # - `routing.http.response.server.enabled` - Enables you to allow or
    #   remove the HTTP response server header.
    # - `routing.http.response.strict_transport_security.header_value` -
    #   Informs browsers that the site should only be accessed using HTTPS,
    #   and that any future attempts to access it using HTTP should
    #   automatically be converted to HTTPS.
    # - `routing.http.response.access_control_allow_origin.header_value` -
    #   Specifies which origins are allowed to access the server.
    # - `routing.http.response.access_control_allow_methods.header_value` -
    #   Returns which HTTP methods are allowed when accessing the server
    #   from a different origin.
    # - `routing.http.response.access_control_allow_headers.header_value` -
    #   Specifies which headers can be used during the request.
    # - `routing.http.response.access_control_allow_credentials.header_value`
    #   - Indicates whether the browser should include credentials such as
    #   cookies or authentication when making requests.
    # - `routing.http.response.access_control_expose_headers.header_value` -
    #   Returns which headers the browser can expose to the requesting
    #   client.
    # - `routing.http.response.access_control_max_age.header_value` -
    #   Specifies how long the results of a preflight request can be cached,
    #   in seconds.
    # - `routing.http.response.content_security_policy.header_value` -
    #   Specifies restrictions enforced by the browser to help minimize the
    #   risk of certain types of security threats.
    # - `routing.http.response.x_content_type_options.header_value` -
    #   Indicates whether the MIME types advertised in the **Content-Type**
    #   headers should be followed and not be changed.
    # - `routing.http.response.x_frame_options.header_value` - Indicates
    #   whether the browser is allowed to render a page in a **frame**,
    #   **iframe**, **embed** or **object**.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value of the attribute.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # The specified listener does not exist.
  class ListenerNotFoundException < ServiceError
    query_error
  end

  # Information about a load balancer.
  class LoadBalancer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn",
      xml_read: {name: "LoadBalancerArn", kind: :read_text}

    # The public DNS name of the load balancer.
    member dns_name : ::String, "DNSName",
      xml_read: {name: "DNSName", kind: :read_text}

    # The ID of the Amazon Route 53 hosted zone associated with the load
    # balancer.
    member canonical_hosted_zone_id : ::String, "CanonicalHostedZoneId",
      xml_read: {name: "CanonicalHostedZoneId", kind: :read_text}

    # The date and time the load balancer was created.
    member created_time : ::Time, "CreatedTime",
      xml_read: {name: "CreatedTime", kind: :read_time}

    # The name of the load balancer.
    member load_balancer_name : ::String, "LoadBalancerName",
      xml_read: {name: "LoadBalancerName", kind: :read_text}

    # The nodes of an Internet-facing load balancer have public IP
    # addresses. The DNS name of an Internet-facing load balancer is
    # publicly resolvable to the public IP addresses of the nodes.
    # Therefore, Internet-facing load balancers can route requests from
    # clients over the internet.
    #
    # The nodes of an internal load balancer have only private IP addresses.
    # The DNS name of an internal load balancer is publicly resolvable to
    # the private IP addresses of the nodes. Therefore, internal load
    # balancers can route requests only from clients with access to the VPC
    # for the load balancer.
    member scheme : (AWS::ElasticLoadBalancingV2::LoadBalancerSchemeEnum | ::String), "Scheme",
      xml_read: {name: "Scheme", kind: :enum}

    # The ID of the VPC for the load balancer.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # The state of the load balancer.
    member state : AWS::ElasticLoadBalancingV2::LoadBalancerState, "State",
      xml_read: {name: "State", kind: :struct}

    # The type of load balancer.
    member type_ : (AWS::ElasticLoadBalancingV2::LoadBalancerTypeEnum | ::String), "Type",
      xml_read: {name: "Type", kind: :enum}

    # The subnets for the load balancer.
    member availability_zones : ::Array(AWS::ElasticLoadBalancingV2::AvailabilityZone), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :struct}

    # The IDs of the security groups for the load balancer.
    member security_groups : ::Array(::String), "SecurityGroups",
      xml_read: {name: "SecurityGroups", kind: :list, elem: :read_text}

    # The type of IP addresses used for public or private connections by the
    # subnets attached to your load balancer.
    #
    # [Application Load Balancers] The possible values are `ipv4` (IPv4
    # addresses), `dualstack` (IPv4 and IPv6 addresses), and
    # `dualstack-without-public-ipv4` (public IPv6 addresses and private
    # IPv4 and IPv6 addresses).
    #
    # [Network Load Balancers and Gateway Load Balancers] The possible
    # values are `ipv4` (IPv4 addresses) and `dualstack` (IPv4 and IPv6
    # addresses).
    member ip_address_type : (AWS::ElasticLoadBalancingV2::IpAddressType | ::String), "IpAddressType",
      xml_read: {name: "IpAddressType", kind: :enum}

    # [Application Load Balancers on Outposts] The ID of the customer-owned
    # address pool.
    member customer_owned_ipv4_pool : ::String, "CustomerOwnedIpv4Pool",
      xml_read: {name: "CustomerOwnedIpv4Pool", kind: :read_text}

    # Indicates whether to evaluate inbound security group rules for traffic
    # sent to a Network Load Balancer through Amazon Web Services
    # PrivateLink.
    member enforce_security_group_inbound_rules_on_private_link_traffic : ::String, "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic",
      xml_read: {name: "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic", kind: :read_text}

    # [Network Load Balancers with UDP listeners] Indicates whether to use
    # an IPv6 prefix from each subnet for source NAT. The IP address type
    # must be `dualstack`. The default value is `off`.
    member enable_prefix_for_ipv6_source_nat : (AWS::ElasticLoadBalancingV2::EnablePrefixForIpv6SourceNatEnum | ::String), "EnablePrefixForIpv6SourceNat",
      xml_read: {name: "EnablePrefixForIpv6SourceNat", kind: :enum}

    # [Application Load Balancers] The IPAM pool in use by the load
    # balancer, if configured.
    member ipam_pools : AWS::ElasticLoadBalancingV2::IpamPools, "IpamPools",
      xml_read: {name: "IpamPools", kind: :struct}

    define_shape_methods
  end

  # Information about a static IP address for a load balancer.
  class LoadBalancerAddress
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The static IP address.
    member ip_address : ::String, "IpAddress",
      xml_read: {name: "IpAddress", kind: :read_text}

    # [Network Load Balancers] The allocation ID of the Elastic IP address
    # for an internal-facing load balancer.
    member allocation_id : ::String, "AllocationId",
      xml_read: {name: "AllocationId", kind: :read_text}

    # [Network Load Balancers] The private IPv4 address for an internal load
    # balancer.
    member private_i_pv4_address : ::String, "PrivateIPv4Address",
      xml_read: {name: "PrivateIPv4Address", kind: :read_text}

    # [Network Load Balancers] The IPv6 address.
    member i_pv6_address : ::String, "IPv6Address",
      xml_read: {name: "IPv6Address", kind: :read_text}

    define_shape_methods
  end

  # Information about a load balancer attribute.
  class LoadBalancerAttribute
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the attribute.
    #
    # The following attributes are supported by all load balancers:
    #
    # - `deletion_protection.enabled` - Indicates whether deletion
    #   protection is enabled. The value is `true` or `false`. The default
    #   is `false`.
    # - `load_balancing.cross_zone.enabled` - Indicates whether cross-zone
    #   load balancing is enabled. The possible values are `true` and
    #   `false`. The default for Network Load Balancers and Gateway Load
    #   Balancers is `false`. The default for Application Load Balancers is
    #   `true`, and can't be changed.
    #
    # The following attributes are supported by both Application Load
    # Balancers and Network Load Balancers:
    #
    # - `access_logs.s3.enabled` - Indicates whether access logs are
    #   enabled. The value is `true` or `false`. The default is `false`.
    # - `access_logs.s3.bucket` - The name of the S3 bucket for the access
    #   logs. This attribute is required if access logs are enabled. The
    #   bucket must exist in the same region as the load balancer and have a
    #   bucket policy that grants Elastic Load Balancing permissions to
    #   write to the bucket.
    # - `access_logs.s3.prefix` - The prefix for the location in the S3
    #   bucket for the access logs.
    # - `ipv6.deny_all_igw_traffic` - Blocks internet gateway (IGW) access
    #   to the load balancer. It is set to `false` for internet-facing load
    #   balancers and `true` for internal load balancers, preventing
    #   unintended access to your internal load balancer through an internet
    #   gateway.
    # - `zonal_shift.config.enabled` - Indicates whether zonal shift is
    #   enabled. The possible values are `true` and `false`. The default is
    #   `false`.
    #
    # The following attributes are supported by only Application Load
    # Balancers:
    #
    # - `idle_timeout.timeout_seconds` - The idle timeout value, in seconds.
    #   The valid range is 1-4000 seconds. The default is 60 seconds.
    # - `client_keep_alive.seconds` - The client keep alive value, in
    #   seconds. The valid range is 60-604800 seconds. The default is 3600
    #   seconds.
    # - `connection_logs.s3.enabled` - Indicates whether connection logs are
    #   enabled. The value is `true` or `false`. The default is `false`.
    # - `connection_logs.s3.bucket` - The name of the S3 bucket for the
    #   connection logs. This attribute is required if connection logs are
    #   enabled. The bucket must exist in the same region as the load
    #   balancer and have a bucket policy that grants Elastic Load Balancing
    #   permissions to write to the bucket.
    # - `connection_logs.s3.prefix` - The prefix for the location in the S3
    #   bucket for the connection logs.
    # - `health_check_logs.s3.enabled` - Indicates whether health check logs
    #   are enabled. The value is `true` or `false`. The default is `false`.
    # - `health_check_logs.s3.bucket` - The name of the S3 bucket for the
    #   health check logs. This attribute is required if health check logs
    #   are enabled. The bucket must exist in the same region as the load
    #   balancer and have a bucket policy that grants Elastic Load Balancing
    #   permissions to write to the bucket.
    # - `health_check_logs.s3.prefix` - The prefix for the location in the
    #   S3 bucket for the health check logs.
    # - `routing.http.desync_mitigation_mode` - Determines how the load
    #   balancer handles requests that might pose a security risk to your
    #   application. The possible values are `monitor`, `defensive`, and
    #   `strictest`. The default is `defensive`.
    # - `routing.http.drop_invalid_header_fields.enabled` - Indicates
    #   whether HTTP headers with invalid header fields are removed by the
    #   load balancer (`true`) or routed to targets (`false`). The default
    #   is `false`.
    # - `routing.http.preserve_host_header.enabled` - Indicates whether the
    #   Application Load Balancer should preserve the `Host` header in the
    #   HTTP request and send it to the target without any change. The
    #   possible values are `true` and `false`. The default is `false`.
    # - `routing.http.x_amzn_tls_version_and_cipher_suite.enabled` -
    #   Indicates whether the two headers (`x-amzn-tls-version` and
    #   `x-amzn-tls-cipher-suite`), which contain information about the
    #   negotiated TLS version and cipher suite, are added to the client
    #   request before sending it to the target. The `x-amzn-tls-version`
    #   header has information about the TLS protocol version negotiated
    #   with the client, and the `x-amzn-tls-cipher-suite` header has
    #   information about the cipher suite negotiated with the client. Both
    #   headers are in OpenSSL format. The possible values for the attribute
    #   are `true` and `false`. The default is `false`.
    # - `routing.http.x_amzn_tls_kx.enabled` - Indicates whether the
    #   `x-amzn-tls-kx` header, which contains information about the
    #   negotiated key exchange group, is added to the client request before
    #   sending it to the target. The `x-amzn-tls-kx` header uses IANA TLS
    #   Supported Groups registry naming. The possible values for the
    #   attribute are `true` and `false`. The default is `false`.
    # - `routing.http.xff_client_port.enabled` - Indicates whether the
    #   `X-Forwarded-For` header should preserve the source port that the
    #   client used to connect to the load balancer. The possible values are
    #   `true` and `false`. The default is `false`.
    # - `routing.http.xff_header_processing.mode` - Enables you to modify,
    #   preserve, or remove the `X-Forwarded-For` header in the HTTP request
    #   before the Application Load Balancer sends the request to the
    #   target. The possible values are `append`, `preserve`, and `remove`.
    #   The default is `append`. If the value is `append`, the Application
    #   Load Balancer adds the client IP address (of the last hop) to the
    #   `X-Forwarded-For` header in the HTTP request before it sends it to
    #   targets.
    # - If the value is `preserve` the Application Load Balancer preserves
    #   the `X-Forwarded-For` header in the HTTP request, and sends it to
    #   targets without any change.
    # - If the value is `remove`, the Application Load Balancer removes the
    #   `X-Forwarded-For` header in the HTTP request before it sends it to
    #   targets.
    #
    # `routing.http2.enabled` - Indicates whether clients can connect to the
    # load balancer using HTTP/2. If `true`, clients can connect using
    # HTTP/2 or HTTP/1.1. However, all client requests are subject to the
    # stricter HTTP/2 header validation rules. For example, message header
    # names must contain only alphanumeric characters and hyphens. If
    # `false`, clients must connect using HTTP/1.1. The default is `true`.
    #
    # `waf.fail_open.enabled` - Indicates whether to allow a WAF-enabled
    # load balancer to route requests to targets if it is unable to forward
    # the request to Amazon Web Services WAF. The possible values are `true`
    # and `false`. The default is `false`.
    #
    # The following attributes are supported by only Network Load Balancers:
    #
    # - `dns_record.client_routing_policy` - Indicates how traffic is
    #   distributed among the load balancer Availability Zones. The possible
    #   values are `availability_zone_affinity` with 100 percent zonal
    #   affinity, `partial_availability_zone_affinity` with 85 percent zonal
    #   affinity, and `any_availability_zone` with 0 percent zonal affinity.
    # - `secondary_ips.auto_assigned.per_subnet` - The number of secondary
    #   IP addresses to configure for your load balancer nodes. Use to
    #   address port allocation errors if you can't add targets. The valid
    #   range is 0 to 7. The default is 0. After you set this value, you
    #   can't decrease it.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value of the attribute.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # The specified load balancer does not exist.
  class LoadBalancerNotFoundException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::LoadBalancerSchemeEnum, LoadBalancerSchemeEnum,
    {InternetFacing, "internet-facing", ""},
    {Internal, "internal", ""},
  )

  # Information about the state of the load balancer.
  class LoadBalancerState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The state code. The initial state of the load balancer is
    # `provisioning`. After the load balancer is fully set up and ready to
    # route traffic, its state is `active`. If load balancer is routing
    # traffic but does not have the resources it needs to scale, its state
    # is`active_impaired`. If the load balancer could not be set up, its
    # state is `failed`.
    member code : (AWS::ElasticLoadBalancingV2::LoadBalancerStateEnum | ::String), "Code",
      xml_read: {name: "Code", kind: :enum}

    # A description of the state.
    member reason : ::String, "Reason",
      xml_read: {name: "Reason", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::LoadBalancerStateEnum, LoadBalancerStateEnum,
    {Active, "active", ""},
    {Provisioning, "provisioning", ""},
    {ActiveImpaired, "active_impaired", ""},
    {Failed, "failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::LoadBalancerTypeEnum, LoadBalancerTypeEnum,
    {Application, "application", ""},
    {Network, "network", ""},
    {Gateway, "gateway", ""},
  )

  # The codes to use when checking for a successful response from a target.
  # If the protocol version is gRPC, these are gRPC codes. Otherwise, these
  # are HTTP codes.
  class Matcher
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # For Application Load Balancers, you can specify values between 200 and
    # 499, with the default value being 200. You can specify multiple values
    # (for example, "200,202") or a range of values (for example,
    # "200-299").
    #
    # For Network Load Balancers, you can specify values between 200 and
    # 599, with the default value being 200-399. You can specify multiple
    # values (for example, "200,202") or a range of values (for example,
    # "200-299").
    #
    # For Gateway Load Balancers, this must be "200–399".
    #
    # Note that when using shorthand syntax, some values such as commas need
    # to be escaped.
    member http_code : ::String, "HttpCode",
      query: {key: "HttpCode", kind: :scalar},
      xml_read: {name: "HttpCode", kind: :read_text}

    # You can specify values between 0 and 99. You can specify multiple
    # values (for example, "0,1") or a range of values (for example, "0-5").
    # The default value is 12.
    member grpc_code : ::String, "GrpcCode",
      query: {key: "GrpcCode", kind: :scalar},
      xml_read: {name: "GrpcCode", kind: :read_text}

    define_shape_methods
  end

  # The minimum capacity for a load balancer.
  class MinimumLoadBalancerCapacity
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The number of capacity units.
    member capacity_units : ::Int32, "CapacityUnits",
      query: {key: "CapacityUnits", kind: :scalar},
      xml_read: {name: "CapacityUnits", kind: :read_i32}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::MitigationInEffectEnum, MitigationInEffectEnum,
    {Yes, "yes", ""},
    {No, "no", ""},
  )

  class ModifyCapacityReservationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    # The minimum load balancer capacity reserved.
    member minimum_load_balancer_capacity : AWS::ElasticLoadBalancingV2::MinimumLoadBalancerCapacity, "MinimumLoadBalancerCapacity",
      query: {key: "MinimumLoadBalancerCapacity", kind: :nested}

    # Resets the capacity reservation.
    member reset_capacity_reservation : ::Bool, "ResetCapacityReservation",
      query: {key: "ResetCapacityReservation", kind: :scalar}

    define_shape_methods
  end

  class ModifyCapacityReservationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The last time the capacity reservation was modified.
    member last_modified_time : ::Time, "LastModifiedTime",
      xml_read: {name: "LastModifiedTime", kind: :read_time}

    # The amount of daily capacity decreases remaining.
    member decrease_requests_remaining : ::Int32, "DecreaseRequestsRemaining",
      xml_read: {name: "DecreaseRequestsRemaining", kind: :read_i32}

    # The requested minimum capacity reservation for the load balancer
    member minimum_load_balancer_capacity : AWS::ElasticLoadBalancingV2::MinimumLoadBalancerCapacity, "MinimumLoadBalancerCapacity",
      xml_read: {name: "MinimumLoadBalancerCapacity", kind: :struct}

    # The state of the capacity reservation.
    member capacity_reservation_state : ::Array(AWS::ElasticLoadBalancingV2::ZonalCapacityReservationState), "CapacityReservationState",
      xml_read: {name: "CapacityReservationState", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ModifyIpPoolsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    # The IPAM pools to be modified.
    member ipam_pools : AWS::ElasticLoadBalancingV2::IpamPools, "IpamPools",
      query: {key: "IpamPools", kind: :nested}

    # Remove the IP pools in use by the load balancer.
    member remove_ipam_pools : ::Array((AWS::ElasticLoadBalancingV2::RemoveIpamPoolEnum | ::String)), "RemoveIpamPools",
      query: {key: "RemoveIpamPools", kind: :list}

    define_shape_methods
  end

  class ModifyIpPoolsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The IPAM pool ID.
    member ipam_pools : AWS::ElasticLoadBalancingV2::IpamPools, "IpamPools",
      xml_read: {name: "IpamPools", kind: :struct}

    define_shape_methods
  end

  class ModifyListenerAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    # **Required.**
    # The listener attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::ListenerAttribute), "Attributes", required: true,
      query: {key: "Attributes", kind: :list}

    define_shape_methods
  end

  class ModifyListenerAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the listener attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::ListenerAttribute), "Attributes",
      xml_read: {name: "Attributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ModifyListenerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    # The port for connections from clients to the load balancer. You can't
    # specify a port for a Gateway Load Balancer.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar}

    # The protocol for connections from clients to the load balancer.
    # Application Load Balancers support the HTTP and HTTPS protocols.
    # Network Load Balancers support the TCP, TLS, UDP, TCP_UDP, QUIC, and
    # TCP_QUIC protocols. You can’t change the protocol to UDP, TCP_UDP,
    # QUIC, or TCP_QUIC if dual-stack mode is enabled. You can't specify a
    # protocol for a Gateway Load Balancer.
    member protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "Protocol",
      query: {key: "Protocol", kind: :scalar}

    # [HTTPS and TLS listeners] The security policy that defines which
    # protocols and ciphers are supported.
    #
    # We recommend `ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09`, which
    # supports TLS 1.3 and TLS 1.2 and offers hybrid post-quantum key
    # exchange. For more information about post-quantum cryptography, see
    # [Migrating to quantum-resistant
    # cryptography](http://aws.amazon.com/security/post-quantum-cryptography/migrating-to-post-quantum-cryptography/)
    # on the Amazon Web Services website.
    #
    # - If you need a FIPS security policy, we recommend
    #   `ELBSecurityPolicy-TLS13-1-2-Res-FIPS-PQ-2025-09`.
    # - [Application Load Balancers] If you need a CNSA 2.0 security policy,
    #   we recommend
    #   `ELBSecurityPolicy-TLS13-1-2-CNSA2-INTEROP2-FIPS-PQ-2026-07`.
    #
    # For more information, see [Security
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/describe-ssl-policies.html)
    # in the *Application Load Balancers Guide* or [Security
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/describe-ssl-policies.html)
    # in the *Network Load Balancers Guide*.
    member ssl_policy : ::String, "SslPolicy",
      query: {key: "SslPolicy", kind: :scalar}

    # [HTTPS and TLS listeners] The default certificate for the listener.
    # You must provide exactly one certificate. Set `CertificateArn` to the
    # certificate ARN but do not set `IsDefault`.
    member certificates : ::Array(AWS::ElasticLoadBalancingV2::Certificate), "Certificates",
      query: {key: "Certificates", kind: :list}

    # The actions for the default rule.
    member default_actions : ::Array(AWS::ElasticLoadBalancingV2::Action), "DefaultActions",
      query: {key: "DefaultActions", kind: :list}

    # [TLS listeners] The name of the Application-Layer Protocol Negotiation
    # (ALPN) policy. You can specify one policy name. The following are the
    # possible values:
    #
    # - `HTTP1Only`
    # - `HTTP2Only`
    # - `HTTP2Optional`
    # - `HTTP2Preferred`
    # - `None`
    #
    # For more information, see [ALPN
    # policies](https://docs.aws.amazon.com/elasticloadbalancing/latest/network/load-balancer-listeners.html#alpn-policies)
    # in the *Network Load Balancers Guide*.
    member alpn_policy : ::Array(::String), "AlpnPolicy",
      query: {key: "AlpnPolicy", kind: :list}

    # [HTTPS and TLS listeners] The mutual authentication configuration
    # information.
    member mutual_authentication : AWS::ElasticLoadBalancingV2::MutualAuthenticationAttributes, "MutualAuthentication",
      query: {key: "MutualAuthentication", kind: :nested}

    define_shape_methods
  end

  class ModifyListenerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the modified listener.
    member listeners : ::Array(AWS::ElasticLoadBalancingV2::Listener), "Listeners",
      xml_read: {name: "Listeners", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ModifyLoadBalancerAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    # **Required.**
    # The load balancer attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::LoadBalancerAttribute), "Attributes", required: true,
      query: {key: "Attributes", kind: :list}

    define_shape_methods
  end

  class ModifyLoadBalancerAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the load balancer attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::LoadBalancerAttribute), "Attributes",
      xml_read: {name: "Attributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ModifyRuleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "RuleArn", required: true,
      query: {key: "RuleArn", kind: :scalar}

    # The conditions.
    member conditions : ::Array(AWS::ElasticLoadBalancingV2::RuleCondition), "Conditions",
      query: {key: "Conditions", kind: :list}

    # The actions.
    member actions : ::Array(AWS::ElasticLoadBalancingV2::Action), "Actions",
      query: {key: "Actions", kind: :list}

    # The transforms to apply to requests that match this rule. You can add
    # one host header rewrite transform and one URL rewrite transform. If
    # you specify `Transforms`, you can't specify `ResetTransforms`.
    member transforms : ::Array(AWS::ElasticLoadBalancingV2::RuleTransform), "Transforms",
      query: {key: "Transforms", kind: :list}

    # Indicates whether to remove all transforms from the rule. If you
    # specify `ResetTransforms`, you can't specify `Transforms`.
    member reset_transforms : ::Bool, "ResetTransforms",
      query: {key: "ResetTransforms", kind: :scalar}

    define_shape_methods
  end

  class ModifyRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the modified rule.
    member rules : ::Array(AWS::ElasticLoadBalancingV2::Rule), "Rules",
      xml_read: {name: "Rules", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ModifyTargetGroupAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn", required: true,
      query: {key: "TargetGroupArn", kind: :scalar}

    # **Required.**
    # The target group attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::TargetGroupAttribute), "Attributes", required: true,
      query: {key: "Attributes", kind: :list}

    define_shape_methods
  end

  class ModifyTargetGroupAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the target group attributes.
    member attributes : ::Array(AWS::ElasticLoadBalancingV2::TargetGroupAttribute), "Attributes",
      xml_read: {name: "Attributes", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ModifyTargetGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn", required: true,
      query: {key: "TargetGroupArn", kind: :scalar}

    # The protocol the load balancer uses when performing health checks on
    # targets. For Application Load Balancers, the default is HTTP. For
    # Network Load Balancers and Gateway Load Balancers, the default is TCP.
    # The TCP protocol is not supported for health checks if the protocol of
    # the target group is HTTP or HTTPS. It is supported for health checks
    # only if the protocol of the target group is TCP, TLS, UDP, or TCP_UDP.
    # The GENEVE, TLS, UDP, TCP_UDP, QUIC, and TCP_QUIC protocols are not
    # supported for health checks.
    member health_check_protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "HealthCheckProtocol",
      query: {key: "HealthCheckProtocol", kind: :scalar}

    # The port the load balancer uses when performing health checks on
    # targets.
    member health_check_port : ::String, "HealthCheckPort",
      query: {key: "HealthCheckPort", kind: :scalar}

    # [HTTP/HTTPS health checks] The destination for health checks on the
    # targets.
    #
    # [HTTP1 or HTTP2 protocol version] The ping path. The default is /.
    #
    # [GRPC protocol version] The path of a custom health check method with
    # the format /package.service/method. The default is /Amazon Web
    # Services.ALB/healthcheck.
    member health_check_path : ::String, "HealthCheckPath",
      query: {key: "HealthCheckPath", kind: :scalar}

    # Indicates whether health checks are enabled. If the target type is
    # `lambda`, health checks are disabled by default but can be enabled. If
    # the target type is `instance`, `ip`, or `alb`, health checks are
    # always enabled and can't be disabled.
    member health_check_enabled : ::Bool, "HealthCheckEnabled",
      query: {key: "HealthCheckEnabled", kind: :scalar}

    # The approximate amount of time, in seconds, between health checks of
    # an individual target.
    member health_check_interval_seconds : ::Int32, "HealthCheckIntervalSeconds",
      query: {key: "HealthCheckIntervalSeconds", kind: :scalar}

    # [HTTP/HTTPS health checks] The amount of time, in seconds, during
    # which no response means a failed health check.
    member health_check_timeout_seconds : ::Int32, "HealthCheckTimeoutSeconds",
      query: {key: "HealthCheckTimeoutSeconds", kind: :scalar}

    # The number of consecutive health checks successes required before
    # considering an unhealthy target healthy.
    member healthy_threshold_count : ::Int32, "HealthyThresholdCount",
      query: {key: "HealthyThresholdCount", kind: :scalar}

    # The number of consecutive health check failures required before
    # considering the target unhealthy.
    member unhealthy_threshold_count : ::Int32, "UnhealthyThresholdCount",
      query: {key: "UnhealthyThresholdCount", kind: :scalar}

    # [HTTP/HTTPS health checks] The HTTP or gRPC codes to use when checking
    # for a successful response from a target. For target groups with a
    # protocol of TCP, TCP_UDP, UDP or TLS the range is 200-599. For target
    # groups with a protocol of HTTP or HTTPS, the range is 200-499. For
    # target groups with a protocol of GENEVE, the range is 200-399.
    member matcher : AWS::ElasticLoadBalancingV2::Matcher, "Matcher",
      query: {key: "Matcher", kind: :nested}

    define_shape_methods
  end

  class ModifyTargetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the modified target group.
    member target_groups : ::Array(AWS::ElasticLoadBalancingV2::TargetGroup), "TargetGroups",
      xml_read: {name: "TargetGroups", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ModifyTrustStoreRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    # **Required.**
    # The Amazon S3 bucket for the ca certificates bundle.
    member ca_certificates_bundle_s3_bucket : ::String, "CaCertificatesBundleS3Bucket", required: true,
      query: {key: "CaCertificatesBundleS3Bucket", kind: :scalar}

    # **Required.**
    # The Amazon S3 path for the ca certificates bundle.
    member ca_certificates_bundle_s3_key : ::String, "CaCertificatesBundleS3Key", required: true,
      query: {key: "CaCertificatesBundleS3Key", kind: :scalar}

    # The Amazon S3 object version for the ca certificates bundle. If
    # undefined the current version is used.
    member ca_certificates_bundle_s3_object_version : ::String, "CaCertificatesBundleS3ObjectVersion",
      query: {key: "CaCertificatesBundleS3ObjectVersion", kind: :scalar}

    define_shape_methods
  end

  class ModifyTrustStoreResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the modified trust store.
    member trust_stores : ::Array(AWS::ElasticLoadBalancingV2::TrustStore), "TrustStores",
      xml_read: {name: "TrustStores", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Information about the mutual authentication attributes of a listener.
  class MutualAuthenticationAttributes
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The client certificate handling method. The default value is `off`.
    #
    # [Application Load Balancers] The possible values are `off`,
    # `passthrough`, and `verify`.
    #
    # [Network Load Balancers] The possible values are `off` and `verify`.
    member mode : ::String, "Mode",
      query: {key: "Mode", kind: :scalar},
      xml_read: {name: "Mode", kind: :read_text}

    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn",
      query: {key: "TrustStoreArn", kind: :scalar},
      xml_read: {name: "TrustStoreArn", kind: :read_text}

    # Indicates whether expired client certificates are ignored.
    member ignore_client_certificate_expiry : ::Bool, "IgnoreClientCertificateExpiry",
      query: {key: "IgnoreClientCertificateExpiry", kind: :scalar},
      xml_read: {name: "IgnoreClientCertificateExpiry", kind: :read_bool}

    # Indicates a shared trust stores association status.
    member trust_store_association_status : (AWS::ElasticLoadBalancingV2::TrustStoreAssociationStatusEnum | ::String), "TrustStoreAssociationStatus",
      query: {key: "TrustStoreAssociationStatus", kind: :scalar},
      xml_read: {name: "TrustStoreAssociationStatus", kind: :enum}

    # Indicates whether trust store CA certificate names are advertised.
    member advertise_trust_store_ca_names : (AWS::ElasticLoadBalancingV2::AdvertiseTrustStoreCaNamesEnum | ::String), "AdvertiseTrustStoreCaNames",
      query: {key: "AdvertiseTrustStoreCaNames", kind: :scalar},
      xml_read: {name: "AdvertiseTrustStoreCaNames", kind: :enum}

    # [Network Load Balancers] The client certificate identity filters. The
    # load balancer admits a connection only if the client certificate
    # matches at least one filter. If you don't specify any filters, the
    # load balancer admits every client certificate that passes trust store
    # validation and revocation checks.
    #
    # You can specify filters only when the mode is `verify`. You can
    # specify up to 100 filters per listener.
    member client_certificate_identity_filters : ::Array(AWS::ElasticLoadBalancingV2::ClientCertificateIdentityFilter), "ClientCertificateIdentityFilters",
      query: {key: "ClientCertificateIdentityFilters", kind: :list},
      xml_read: {name: "ClientCertificateIdentityFilters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # This operation is not allowed.
  class OperationNotPermittedException < ServiceError
    query_error
  end

  # Information about a path pattern condition.
  class PathPatternConditionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The path patterns to compare against the request URL. The maximum
    # length of each string is 128 characters. The comparison is case
    # sensitive. The following wildcard characters are supported: * (matches
    # 0 or more characters) and ? (matches exactly 1 character).
    #
    # If you specify multiple strings, the condition is satisfied if one of
    # them matches the request URL. The path pattern is compared only to the
    # path of the URL, not to its query string. To compare against the query
    # string, use a [query string
    # condition](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-listeners.html#query-string-conditions).
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    # The regular expressions to compare against the request URL. The
    # maximum length of each string is 128 characters.
    member regex_values : ::Array(::String), "RegexValues",
      query: {key: "RegexValues", kind: :list},
      xml_read: {name: "RegexValues", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # This operation is not allowed while a prior request has not been
  # completed.
  class PriorRequestNotCompleteException < ServiceError
    query_error
  end

  # The specified priority is in use.
  class PriorityInUseException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::ProtocolEnum, ProtocolEnum,
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
    {Tcp, "TCP", ""},
    {Tls, "TLS", ""},
    {Udp, "UDP", ""},
    {TcpUdp, "TCP_UDP", ""},
    {Geneve, "GENEVE", ""},
    {Quic, "QUIC", ""},
    {TcpQuic, "TCP_QUIC", ""},
  )

  # Information about a query string condition.
  #
  # The query string component of a URI starts after the first '?' character
  # and is terminated by either a '#' character or the end of the URI. A
  # typical query string contains key/value pairs separated by '&'
  # characters. The allowed characters are specified by RFC 3986. Any
  # character can be percentage encoded.
  class QueryStringConditionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The key/value pairs or values to find in the query string. The maximum
    # length of each string is 128 characters. The comparison is case
    # insensitive. The following wildcard characters are supported: *
    # (matches 0 or more characters) and ? (matches exactly 1 character). To
    # search for a literal '*' or '?' character in a query string, you must
    # escape these characters in `Values` using a '\' character.
    #
    # If you specify multiple key/value pairs or values, the condition is
    # satisfied if one of them is found in the query string.
    member values : ::Array(AWS::ElasticLoadBalancingV2::QueryStringKeyValuePair), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Information about a key/value pair.
  class QueryStringKeyValuePair
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The key. You can omit the key.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # Describes the QUIC connection ID encryption settings for a target group,
  # including the secret that holds the encryption keys and the status of
  # that secret.
  class QuicCidEncryption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the secret that Elastic Load
    # Balancing manages for you in Secrets Manager. Your targets read their
    # encryption keys from this secret.
    member secret_arn : ::String, "SecretArn",
      xml_read: {name: "SecretArn", kind: :read_text}

    # The status of the secret. The possible values are:
    #
    # - `active` – The secret is available for normal use and rotation.
    # - `impaired` – The load balancer can't rotate the secret. For the
    #   cause, see `Reason`.
    member secret_status : (AWS::ElasticLoadBalancingV2::QuicCidEncryptionSecretStatusEnum | ::String), "SecretStatus",
      xml_read: {name: "SecretStatus", kind: :enum}

    # The reason that the secret status is `impaired`. The possible values
    # are:
    #
    # - `Secret.AccessDenied` – Your keys are still readable and your
    #   connections are unaffected, but the load balancer can't rotate the
    #   secret. Restore access to the secret for Elastic Load Balancing.
    # - `Secret.Deleted` – The secret no longer exists, so your targets
    #   can't read keys. If the secret is still in its recovery window,
    #   restore it and then set a rotation schedule in Secrets Manager.
    #   Otherwise, create a new target group.
    #
    # After you correct the condition, the status stays `impaired` until the
    # next rotation.
    member reason : (AWS::ElasticLoadBalancingV2::QuicCidEncryptionSecretReasonEnum | ::String), "Reason",
      xml_read: {name: "Reason", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::QuicCidEncryptionSecretReasonEnum, QuicCidEncryptionSecretReasonEnum,
    {SecretAccessDenied, "Secret.AccessDenied", ""},
    {SecretDeleted, "Secret.Deleted", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::QuicCidEncryptionSecretStatusEnum, QuicCidEncryptionSecretStatusEnum,
    {Active, "active", ""},
    {Impaired, "impaired", ""},
  )

  # Information about a redirect action.
  #
  # A URI consists of the following components:
  # protocol://hostname:port/path?query. You must modify at least one of the
  # following components to avoid a redirect loop: protocol, hostname, port,
  # or path. Any components that you do not modify retain their original
  # values.
  #
  # You can reuse URI components using the following reserved keywords:
  #
  # - #{protocol}
  # - #{host}
  # - #{port}
  # - #{path} (the leading "/" is removed)
  # - #{query}
  #
  # For example, you can change the path to "/new/#{path}", the hostname to
  # "example.#{host}", or the query to "#{query}&value=xyz".
  class RedirectActionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The protocol. You can specify HTTP, HTTPS, or #{protocol}. You can
    # redirect HTTP to HTTP, HTTP to HTTPS, and HTTPS to HTTPS. You can't
    # redirect HTTPS to HTTP.
    member protocol : ::String, "Protocol",
      query: {key: "Protocol", kind: :scalar},
      xml_read: {name: "Protocol", kind: :read_text}

    # The port. You can specify a value from 1 to 65535 or #{port}.
    member port : ::String, "Port",
      query: {key: "Port", kind: :scalar},
      xml_read: {name: "Port", kind: :read_text}

    # The hostname. This component is not percent-encoded. The hostname can
    # contain #{host}.
    member host : ::String, "Host",
      query: {key: "Host", kind: :scalar},
      xml_read: {name: "Host", kind: :read_text}

    # The absolute path, starting with the leading "/". This component is
    # not percent-encoded. The path can contain #{host}, #{path}, and
    # #{port}.
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar},
      xml_read: {name: "Path", kind: :read_text}

    # The query parameters, URL-encoded when necessary, but not
    # percent-encoded. Do not include the leading "?", as it is
    # automatically added. You can specify any of the reserved keywords.
    member query : ::String, "Query",
      query: {key: "Query", kind: :scalar},
      xml_read: {name: "Query", kind: :read_text}

    # **Required.**
    # The HTTP redirect code. The redirect is either permanent (HTTP 301) or
    # temporary (HTTP 302).
    member status_code : (AWS::ElasticLoadBalancingV2::RedirectActionStatusCodeEnum | ::String), "StatusCode", required: true,
      query: {key: "StatusCode", kind: :scalar},
      xml_read: {name: "StatusCode", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::RedirectActionStatusCodeEnum, RedirectActionStatusCodeEnum,
    {Http301, "HTTP_301", ""},
    {Http302, "HTTP_302", ""},
  )

  class RegisterTargetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn", required: true,
      query: {key: "TargetGroupArn", kind: :scalar}

    # **Required.**
    # The targets.
    member targets : ::Array(AWS::ElasticLoadBalancingV2::TargetDescription), "Targets", required: true,
      query: {key: "Targets", kind: :list}

    define_shape_methods
  end

  class RegisterTargetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::RemoveIpamPoolEnum, RemoveIpamPoolEnum,
    {Ipv4, "ipv4", ""},
  )

  class RemoveListenerCertificatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the listener.
    member listener_arn : ::String, "ListenerArn", required: true,
      query: {key: "ListenerArn", kind: :scalar}

    # **Required.**
    # The certificate to remove. You can specify one certificate per call.
    # Set `CertificateArn` to the certificate ARN but do not set
    # `IsDefault`.
    member certificates : ::Array(AWS::ElasticLoadBalancingV2::Certificate), "Certificates", required: true,
      query: {key: "Certificates", kind: :list}

    define_shape_methods
  end

  class RemoveListenerCertificatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class RemoveTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arns : ::Array(::String), "ResourceArns", required: true,
      query: {key: "ResourceArns", kind: :list}

    # **Required.**
    # The tag keys for the tags to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class RemoveTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class RemoveTrustStoreRevocationsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn", required: true,
      query: {key: "TrustStoreArn", kind: :scalar}

    # **Required.**
    # The revocation IDs of the revocation files you want to remove.
    member revocation_ids : ::Array(::Int64), "RevocationIds", required: true,
      query: {key: "RevocationIds", kind: :list}

    define_shape_methods
  end

  class RemoveTrustStoreRevocationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # A specified resource is in use.
  class ResourceInUseException < ServiceError
    query_error
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    query_error
  end

  # Information about a revocation file.
  class RevocationContent
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon S3 bucket for the revocation file.
    member s3_bucket : ::String, "S3Bucket",
      query: {key: "S3Bucket", kind: :scalar}

    # The Amazon S3 path for the revocation file.
    member s3_key : ::String, "S3Key",
      query: {key: "S3Key", kind: :scalar}

    # The Amazon S3 object version of the revocation file.
    member s3_object_version : ::String, "S3ObjectVersion",
      query: {key: "S3ObjectVersion", kind: :scalar}

    # The type of revocation file.
    member revocation_type : (AWS::ElasticLoadBalancingV2::RevocationType | ::String), "RevocationType",
      query: {key: "RevocationType", kind: :scalar}

    define_shape_methods
  end

  # The specified revocation file does not exist.
  class RevocationContentNotFoundException < ServiceError
    query_error
  end

  # The specified revocation ID does not exist.
  class RevocationIdNotFoundException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::RevocationType, RevocationType,
    {Crl, "CRL", ""},
  )

  # Information about a rewrite transform. This transform matches a pattern
  # and replaces it with the specified string.
  class RewriteConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The regular expression to match in the input string. The maximum
    # length of the string is 1,024 characters.
    member regex : ::String, "Regex", required: true,
      query: {key: "Regex", kind: :scalar},
      xml_read: {name: "Regex", kind: :read_text}

    # **Required.**
    # The replacement string to use when rewriting the matched input. The
    # maximum length of the string is 1,024 characters. You can specify
    # capture groups in the regular expression (for example, $1 and $2).
    member replace : ::String, "Replace", required: true,
      query: {key: "Replace", kind: :scalar},
      xml_read: {name: "Replace", kind: :read_text}

    define_shape_methods
  end

  # Information about a rule.
  class Rule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "RuleArn",
      xml_read: {name: "RuleArn", kind: :read_text}

    # The priority.
    member priority : ::String, "Priority",
      xml_read: {name: "Priority", kind: :read_text}

    # The conditions. Each rule can include zero or one of the following
    # conditions: `http-request-method`, `host-header`, `path-pattern`, and
    # `source-ip`, and zero or more of the following conditions:
    # `http-header` and `query-string`.
    member conditions : ::Array(AWS::ElasticLoadBalancingV2::RuleCondition), "Conditions",
      xml_read: {name: "Conditions", kind: :list, elem: :struct}

    # The actions. Each rule must include exactly one of the following types
    # of actions: `forward`, `redirect`, or `fixed-response`, and it must be
    # the last action to be performed.
    member actions : ::Array(AWS::ElasticLoadBalancingV2::Action), "Actions",
      xml_read: {name: "Actions", kind: :list, elem: :struct}

    # Indicates whether this is the default rule.
    member is_default : ::Bool, "IsDefault",
      xml_read: {name: "IsDefault", kind: :read_bool}

    # The transforms for the rule.
    member transforms : ::Array(AWS::ElasticLoadBalancingV2::RuleTransform), "Transforms",
      xml_read: {name: "Transforms", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Information about a condition for a rule.
  #
  # Each rule can optionally include up to one of each of the following
  # conditions: `http-request-method`, `host-header`, `path-pattern`, and
  # `source-ip`. Each rule can also optionally include one or more of each
  # of the following conditions: `http-header` and `query-string`. Note that
  # the value for a condition can't be empty.
  #
  # For Network Load Balancer listener rules, the only supported condition
  # is `source-ip`. Use `SourceIpConfig` with `IpAddressType` to match on
  # the IP address type of the source traffic (`ipv4` or `ipv6`).
  #
  # For more information, see [Quotas for your Application Load
  # Balancers](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-limits.html).
  class RuleCondition
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the field. The possible values are:
    #
    # - `http-header` – [ALB] Matches on an HTTP header field.
    # - `http-request-method` – [ALB] Matches on the HTTP request method.
    # - `host-header` – [ALB] Matches on the host header.
    # - `path-pattern` – [ALB] Matches on the URL path of the request.
    # - `query-string` – [ALB] Matches on a query string parameter.
    # - `source-ip` – [ALB, NLB] Matches on the source IP address. For
    #   ALB, use `SourceIpConfig` with `Values` to specify CIDR ranges. For
    #   NLB, use `SourceIpConfig` with `IpAddressType` to match the IP
    #   address type (`ipv4` or `ipv6`).
    member field : ::String, "Field",
      query: {key: "Field", kind: :scalar},
      xml_read: {name: "Field", kind: :read_text}

    # The condition value. Specify only when `Field` is `host-header` or
    # `path-pattern`. Alternatively, to specify multiple host names or
    # multiple path patterns, use `HostHeaderConfig` or `PathPatternConfig`.
    #
    # If `Field` is `host-header` and you are not using `HostHeaderConfig`,
    # you can specify a single host name (for example, my.example.com) in
    # `Values`. A host name is case insensitive, can be up to 128 characters
    # in length, and can contain any of the following characters.
    #
    # - A-Z, a-z, 0-9
    # - - .
    # - * (matches 0 or more characters)
    # - ? (matches exactly 1 character)
    #
    # If `Field` is `path-pattern` and you are not using
    # `PathPatternConfig`, you can specify a single path pattern (for
    # example, /img/*) in `Values`. A path pattern is case-sensitive, can be
    # up to 128 characters in length, and can contain any of the following
    # characters.
    #
    # - A-Z, a-z, 0-9
    # - _ - . $ / ~ " ' @ : +
    # - & (using &)
    # - * (matches 0 or more characters)
    # - ? (matches exactly 1 character)
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    # Information for a host header condition. Specify only when `Field` is
    # `host-header`.
    member host_header_config : AWS::ElasticLoadBalancingV2::HostHeaderConditionConfig, "HostHeaderConfig",
      query: {key: "HostHeaderConfig", kind: :nested},
      xml_read: {name: "HostHeaderConfig", kind: :struct}

    # Information for a path pattern condition. Specify only when `Field` is
    # `path-pattern`.
    member path_pattern_config : AWS::ElasticLoadBalancingV2::PathPatternConditionConfig, "PathPatternConfig",
      query: {key: "PathPatternConfig", kind: :nested},
      xml_read: {name: "PathPatternConfig", kind: :struct}

    # Information for an HTTP header condition. Specify only when `Field` is
    # `http-header`.
    member http_header_config : AWS::ElasticLoadBalancingV2::HttpHeaderConditionConfig, "HttpHeaderConfig",
      query: {key: "HttpHeaderConfig", kind: :nested},
      xml_read: {name: "HttpHeaderConfig", kind: :struct}

    # Information for a query string condition. Specify only when `Field` is
    # `query-string`.
    member query_string_config : AWS::ElasticLoadBalancingV2::QueryStringConditionConfig, "QueryStringConfig",
      query: {key: "QueryStringConfig", kind: :nested},
      xml_read: {name: "QueryStringConfig", kind: :struct}

    # Information for an HTTP method condition. Specify only when `Field` is
    # `http-request-method`.
    member http_request_method_config : AWS::ElasticLoadBalancingV2::HttpRequestMethodConditionConfig, "HttpRequestMethodConfig",
      query: {key: "HttpRequestMethodConfig", kind: :nested},
      xml_read: {name: "HttpRequestMethodConfig", kind: :struct}

    # Information for a source IP condition. Specify only when `Field` is
    # `source-ip`.
    member source_ip_config : AWS::ElasticLoadBalancingV2::SourceIpConditionConfig, "SourceIpConfig",
      query: {key: "SourceIpConfig", kind: :nested},
      xml_read: {name: "SourceIpConfig", kind: :struct}

    # The regular expressions to match against the condition field. The
    # maximum length of each string is 128 characters. Specify only when
    # `Field` is `http-header`, `host-header`, or `path-pattern`.
    member regex_values : ::Array(::String), "RegexValues",
      query: {key: "RegexValues", kind: :list},
      xml_read: {name: "RegexValues", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # The specified rule does not exist.
  class RuleNotFoundException < ServiceError
    query_error
  end

  # Information about the priorities for the rules for a listener.
  class RulePriorityPair
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "RuleArn",
      query: {key: "RuleArn", kind: :scalar}

    # The rule priority.
    member priority : ::Int32, "Priority",
      query: {key: "Priority", kind: :scalar}

    define_shape_methods
  end

  # Information about a transform to apply to requests that match a rule.
  # Transforms are applied to requests before they are sent to targets.
  class RuleTransform
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The type of transform.
    #
    # - `host-header-rewrite` - Rewrite the host header.
    # - `url-rewrite` - Rewrite the request URL.
    member type_ : (AWS::ElasticLoadBalancingV2::TransformTypeEnum | ::String), "Type", required: true,
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :enum}

    # Information about a host header rewrite transform. This transform
    # modifies the host header in an HTTP request. Specify only when `Type`
    # is `host-header-rewrite`.
    member host_header_rewrite_config : AWS::ElasticLoadBalancingV2::HostHeaderRewriteConfig, "HostHeaderRewriteConfig",
      query: {key: "HostHeaderRewriteConfig", kind: :nested},
      xml_read: {name: "HostHeaderRewriteConfig", kind: :struct}

    # Information about a URL rewrite transform. This transform modifies the
    # request URL. Specify only when `Type` is `url-rewrite`.
    member url_rewrite_config : AWS::ElasticLoadBalancingV2::UrlRewriteConfig, "UrlRewriteConfig",
      query: {key: "UrlRewriteConfig", kind: :nested},
      xml_read: {name: "UrlRewriteConfig", kind: :struct}

    define_shape_methods
  end

  # The specified SSL policy does not exist.
  class SSLPolicyNotFoundException < ServiceError
    query_error
  end

  class SetIpAddressTypeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    # **Required.**
    # The IP address type. Internal load balancers must use `ipv4`.
    #
    # [Application Load Balancers] The possible values are `ipv4` (IPv4
    # addresses), `dualstack` (IPv4 and IPv6 addresses), and
    # `dualstack-without-public-ipv4` (public IPv6 addresses and private
    # IPv4 and IPv6 addresses).
    #
    # Application Load Balancer authentication supports IPv4 addresses only
    # when connecting to an Identity Provider (IdP) or Amazon Cognito
    # endpoint. Without a public IPv4 address the load balancer can't
    # complete the authentication process, resulting in HTTP 500 errors.
    #
    # [Network Load Balancers and Gateway Load Balancers] The possible
    # values are `ipv4` (IPv4 addresses) and `dualstack` (IPv4 and IPv6
    # addresses).
    member ip_address_type : (AWS::ElasticLoadBalancingV2::IpAddressType | ::String), "IpAddressType", required: true,
      query: {key: "IpAddressType", kind: :scalar}

    define_shape_methods
  end

  class SetIpAddressTypeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The IP address type.
    member ip_address_type : (AWS::ElasticLoadBalancingV2::IpAddressType | ::String), "IpAddressType",
      xml_read: {name: "IpAddressType", kind: :enum}

    define_shape_methods
  end

  class SetRulePrioritiesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The rule priorities.
    member rule_priorities : ::Array(AWS::ElasticLoadBalancingV2::RulePriorityPair), "RulePriorities", required: true,
      query: {key: "RulePriorities", kind: :list}

    define_shape_methods
  end

  class SetRulePrioritiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the rules.
    member rules : ::Array(AWS::ElasticLoadBalancingV2::Rule), "Rules",
      xml_read: {name: "Rules", kind: :list, elem: :struct}

    define_shape_methods
  end

  class SetSecurityGroupsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    # **Required.**
    # The IDs of the security groups.
    member security_groups : ::Array(::String), "SecurityGroups", required: true,
      query: {key: "SecurityGroups", kind: :list}

    # Indicates whether to evaluate inbound security group rules for traffic
    # sent to a Network Load Balancer through Amazon Web Services
    # PrivateLink. Applies only if the load balancer has an associated
    # security group. The default is `on`.
    member enforce_security_group_inbound_rules_on_private_link_traffic : (AWS::ElasticLoadBalancingV2::EnforceSecurityGroupInboundRulesOnPrivateLinkTrafficEnum | ::String), "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic",
      query: {key: "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic", kind: :scalar}

    define_shape_methods
  end

  class SetSecurityGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The IDs of the security groups associated with the load balancer.
    member security_group_ids : ::Array(::String), "SecurityGroupIds",
      xml_read: {name: "SecurityGroupIds", kind: :list, elem: :read_text}

    # Indicates whether to evaluate inbound security group rules for traffic
    # sent to a Network Load Balancer through Amazon Web Services
    # PrivateLink.
    member enforce_security_group_inbound_rules_on_private_link_traffic : (AWS::ElasticLoadBalancingV2::EnforceSecurityGroupInboundRulesOnPrivateLinkTrafficEnum | ::String), "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic",
      xml_read: {name: "EnforceSecurityGroupInboundRulesOnPrivateLinkTraffic", kind: :enum}

    define_shape_methods
  end

  class SetSubnetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the load balancer.
    member load_balancer_arn : ::String, "LoadBalancerArn", required: true,
      query: {key: "LoadBalancerArn", kind: :scalar}

    # The IDs of the public subnets. You can specify only one subnet per
    # Availability Zone. You must specify either subnets or subnet mappings.
    #
    # [Application Load Balancers] You must specify subnets from at least
    # two Availability Zones.
    #
    # [Application Load Balancers on Outposts] You must specify one Outpost
    # subnet.
    #
    # [Application Load Balancers on Local Zones] You can specify subnets
    # from one or more Local Zones.
    #
    # [Network Load Balancers] You can specify subnets from one or more
    # Availability Zones.
    #
    # [Gateway Load Balancers] You can specify subnets from one or more
    # Availability Zones. You must include all subnets that were enabled
    # previously, with their existing configurations, plus any additional
    # subnets.
    member subnets : ::Array(::String), "Subnets",
      query: {key: "Subnets", kind: :list}

    # The IDs of the public subnets. You can specify only one subnet per
    # Availability Zone. You must specify either subnets or subnet mappings.
    #
    # [Application Load Balancers] You must specify subnets from at least
    # two Availability Zones. You can't specify Elastic IP addresses for
    # your subnets.
    #
    # [Application Load Balancers on Outposts] You must specify one Outpost
    # subnet.
    #
    # [Application Load Balancers on Local Zones] You can specify subnets
    # from one or more Local Zones.
    #
    # [Network Load Balancers] You can specify subnets from one or more
    # Availability Zones. You can specify one Elastic IP address per subnet
    # if you need static IP addresses for your internet-facing load
    # balancer. For internal load balancers, you can specify one private IP
    # address per subnet from the IPv4 range of the subnet. For
    # internet-facing load balancer, you can specify one IPv6 address per
    # subnet.
    #
    # [Gateway Load Balancers] You can specify subnets from one or more
    # Availability Zones.
    member subnet_mappings : ::Array(AWS::ElasticLoadBalancingV2::SubnetMapping), "SubnetMappings",
      query: {key: "SubnetMappings", kind: :list}

    # The IP address type.
    #
    # [Application Load Balancers] The possible values are `ipv4` (IPv4
    # addresses), `dualstack` (IPv4 and IPv6 addresses), and
    # `dualstack-without-public-ipv4` (public IPv6 addresses and private
    # IPv4 and IPv6 addresses).
    #
    # [Network Load Balancers and Gateway Load Balancers] The possible
    # values are `ipv4` (IPv4 addresses) and `dualstack` (IPv4 and IPv6
    # addresses).
    member ip_address_type : (AWS::ElasticLoadBalancingV2::IpAddressType | ::String), "IpAddressType",
      query: {key: "IpAddressType", kind: :scalar}

    # [Network Load Balancers with UDP listeners] Indicates whether to use
    # an IPv6 prefix from each subnet for source NAT. The IP address type
    # must be `dualstack`. The default value is `off`.
    member enable_prefix_for_ipv6_source_nat : (AWS::ElasticLoadBalancingV2::EnablePrefixForIpv6SourceNatEnum | ::String), "EnablePrefixForIpv6SourceNat",
      query: {key: "EnablePrefixForIpv6SourceNat", kind: :scalar}

    define_shape_methods
  end

  class SetSubnetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the subnets.
    member availability_zones : ::Array(AWS::ElasticLoadBalancingV2::AvailabilityZone), "AvailabilityZones",
      xml_read: {name: "AvailabilityZones", kind: :list, elem: :struct}

    # The IP address type.
    member ip_address_type : (AWS::ElasticLoadBalancingV2::IpAddressType | ::String), "IpAddressType",
      xml_read: {name: "IpAddressType", kind: :enum}

    # [Network Load Balancers] Indicates whether to use an IPv6 prefix from
    # each subnet for source NAT.
    member enable_prefix_for_ipv6_source_nat : (AWS::ElasticLoadBalancingV2::EnablePrefixForIpv6SourceNatEnum | ::String), "EnablePrefixForIpv6SourceNat",
      xml_read: {name: "EnablePrefixForIpv6SourceNat", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::SourceIpAddressTypeEnum, SourceIpAddressTypeEnum,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
  )

  # Information about a source IP condition.
  #
  # You can use this condition to route based on the IP address of the
  # source that connects to the load balancer. If a client is behind a
  # proxy, this is the IP address of the proxy not the IP address of the
  # client.
  #
  # For Application Load Balancers, use `Values` to specify CIDR ranges. For
  # Network Load Balancers, use `IpAddressType` to match on the IP address
  # type of the source traffic.
  class SourceIpConditionConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The source IP addresses, in CIDR format. You can use both IPv4 and
    # IPv6 addresses. Wildcards are not supported.
    #
    # If you specify multiple addresses, the condition is satisfied if the
    # source IP address of the request matches one of the CIDR blocks. This
    # condition is not satisfied by the addresses in the X-Forwarded-For
    # header. To search for addresses in the X-Forwarded-For header, use an
    # [HTTP header
    # condition](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/load-balancer-listeners.html#http-header-conditions).
    #
    # The total number of values must be less than, or equal to five.
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    # The IP address type for Network Load Balancers.
    #
    # The valid values are:
    #
    # - `ipv4` – IPv4 addresses only.
    # - `ipv6` – IPv6 addresses only.
    member ip_address_type : (AWS::ElasticLoadBalancingV2::SourceIpAddressTypeEnum | ::String), "IpAddressType",
      query: {key: "IpAddressType", kind: :scalar},
      xml_read: {name: "IpAddressType", kind: :enum}

    define_shape_methods
  end

  # Information about a policy used for SSL negotiation.
  class SslPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The protocols.
    member ssl_protocols : ::Array(::String), "SslProtocols",
      xml_read: {name: "SslProtocols", kind: :list, elem: :read_text}

    # The ciphers.
    member ciphers : ::Array(AWS::ElasticLoadBalancingV2::Cipher), "Ciphers",
      xml_read: {name: "Ciphers", kind: :list, elem: :struct}

    # The name of the policy.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The supported load balancers.
    member supported_load_balancer_types : ::Array(::String), "SupportedLoadBalancerTypes",
      xml_read: {name: "SupportedLoadBalancerTypes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Information about a subnet mapping.
  class SubnetMapping
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The ID of the subnet.
    member subnet_id : ::String, "SubnetId",
      query: {key: "SubnetId", kind: :scalar}

    # [Network Load Balancers] The allocation ID of the Elastic IP address
    # for an internet-facing load balancer.
    member allocation_id : ::String, "AllocationId",
      query: {key: "AllocationId", kind: :scalar}

    # [Network Load Balancers] The private IPv4 address for an internal load
    # balancer.
    member private_i_pv4_address : ::String, "PrivateIPv4Address",
      query: {key: "PrivateIPv4Address", kind: :scalar}

    # [Network Load Balancers] The IPv6 address.
    member i_pv6_address : ::String, "IPv6Address",
      query: {key: "IPv6Address", kind: :scalar}

    # [Network Load Balancers with UDP listeners] The IPv6 prefix to use for
    # source NAT. Specify an IPv6 prefix (/80 netmask) from the subnet CIDR
    # block or `auto_assigned` to use an IPv6 prefix selected at random from
    # the subnet CIDR block.
    member source_nat_ipv6_prefix : ::String, "SourceNatIpv6Prefix",
      query: {key: "SourceNatIpv6Prefix", kind: :scalar}

    define_shape_methods
  end

  # The specified subnet does not exist.
  class SubnetNotFoundException < ServiceError
    query_error
  end

  # Information about a tag.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true,
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value of the tag.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  # The tags associated with a resource.
  class TagDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn",
      xml_read: {name: "ResourceArn", kind: :read_text}

    # Information about the tags.
    member tags : ::Array(AWS::ElasticLoadBalancingV2::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TargetAdministrativeOverrideReasonEnum, TargetAdministrativeOverrideReasonEnum,
    {InternalError, "AdministrativeOverride.Unknown", ""},
    {NoOverrideEngaged, "AdministrativeOverride.NoOverride", ""},
    {ZonalShiftEngaged, "AdministrativeOverride.ZonalShiftActive", ""},
    {ZonalShiftDelegatedToDns, "AdministrativeOverride.ZonalShiftDelegatedToDns", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TargetAdministrativeOverrideStateEnum, TargetAdministrativeOverrideStateEnum,
    {Unknown, "unknown", ""},
    {NoOverride, "no_override", ""},
    {ZonalShiftActive, "zonal_shift_active", ""},
    {ZonalShiftDelegatedToDns, "zonal_shift_delegated_to_dns", ""},
  )

  # Information about a target.
  class TargetDescription
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ID of the target. If the target type of the target group is
    # `instance`, specify an instance ID. If the target type is `ip`,
    # specify an IP address. If the target type is `lambda`, specify the ARN
    # of the Lambda function. If the target type is `alb`, specify the ARN
    # of the Application Load Balancer target.
    member id : ::String, "Id", required: true,
      query: {key: "Id", kind: :scalar},
      xml_read: {name: "Id", kind: :read_text}

    # The port on which the target is listening. If the target group
    # protocol is GENEVE, the supported port is 6081. If the target type is
    # `alb`, the targeted Application Load Balancer must have at least one
    # listener whose port matches the target group port. This parameter is
    # not used if the target is a Lambda function.
    member port : ::Int32, "Port",
      query: {key: "Port", kind: :scalar},
      xml_read: {name: "Port", kind: :read_i32}

    # An Availability Zone or `all`. This determines whether the target
    # receives traffic from the load balancer nodes in the specified
    # Availability Zone or from all enabled Availability Zones for the load
    # balancer.
    #
    # For Application Load Balancer target groups, the specified
    # Availability Zone value is only applicable when cross-zone load
    # balancing is off. Otherwise the parameter is ignored and treated as
    # `all`.
    #
    # This parameter is not supported if the target type of the target group
    # is `instance` or `alb`.
    #
    # If the target type is `ip` and the IP address is in a subnet of the
    # VPC for the target group, the Availability Zone is automatically
    # detected and this parameter is optional. If the IP address is outside
    # the VPC, this parameter is required.
    #
    # For Application Load Balancer target groups with cross-zone load
    # balancing off, if the target type is `ip` and the IP address is
    # outside of the VPC for the target group, this should be an
    # Availability Zone inside the VPC for the target group.
    #
    # If the target type is `lambda`, this parameter is optional and the
    # only supported value is `all`.
    member availability_zone : ::String, "AvailabilityZone",
      query: {key: "AvailabilityZone", kind: :scalar},
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The server ID for the targets. This value is required if the protocol
    # is `QUIC` or `TCP_QUIC` and can't be used with other protocols.
    #
    # The ID consists of the `0x` prefix followed by 16 hexadecimal
    # characters. Any letters must be lowercase. The value must be unique at
    # the listener level. You can't modify the server ID for a registered
    # target. You must deregister the target and then provide a new server
    # ID when you register the target again.
    member quic_server_id : ::String, "QuicServerId",
      query: {key: "QuicServerId", kind: :scalar},
      xml_read: {name: "QuicServerId", kind: :read_text}

    define_shape_methods
  end

  # Information about a target group.
  class TargetGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn",
      xml_read: {name: "TargetGroupArn", kind: :read_text}

    # The name of the target group.
    member target_group_name : ::String, "TargetGroupName",
      xml_read: {name: "TargetGroupName", kind: :read_text}

    # The protocol to use for routing traffic to the targets.
    member protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "Protocol",
      xml_read: {name: "Protocol", kind: :enum}

    # The port on which the targets are listening. This parameter is not
    # used if the target is a Lambda function.
    member port : ::Int32, "Port",
      xml_read: {name: "Port", kind: :read_i32}

    # The ID of the VPC for the targets.
    member vpc_id : ::String, "VpcId",
      xml_read: {name: "VpcId", kind: :read_text}

    # The protocol to use to connect with the target. The GENEVE, TLS, UDP,
    # and TCP_UDP protocols are not supported for health checks.
    member health_check_protocol : (AWS::ElasticLoadBalancingV2::ProtocolEnum | ::String), "HealthCheckProtocol",
      xml_read: {name: "HealthCheckProtocol", kind: :enum}

    # The port to use to connect with the target.
    member health_check_port : ::String, "HealthCheckPort",
      xml_read: {name: "HealthCheckPort", kind: :read_text}

    # Indicates whether health checks are enabled.
    member health_check_enabled : ::Bool, "HealthCheckEnabled",
      xml_read: {name: "HealthCheckEnabled", kind: :read_bool}

    # The approximate amount of time, in seconds, between health checks of
    # an individual target.
    member health_check_interval_seconds : ::Int32, "HealthCheckIntervalSeconds",
      xml_read: {name: "HealthCheckIntervalSeconds", kind: :read_i32}

    # The amount of time, in seconds, during which no response means a
    # failed health check.
    member health_check_timeout_seconds : ::Int32, "HealthCheckTimeoutSeconds",
      xml_read: {name: "HealthCheckTimeoutSeconds", kind: :read_i32}

    # The number of consecutive health checks successes required before
    # considering an unhealthy target healthy.
    member healthy_threshold_count : ::Int32, "HealthyThresholdCount",
      xml_read: {name: "HealthyThresholdCount", kind: :read_i32}

    # The number of consecutive health check failures required before
    # considering the target unhealthy.
    member unhealthy_threshold_count : ::Int32, "UnhealthyThresholdCount",
      xml_read: {name: "UnhealthyThresholdCount", kind: :read_i32}

    # The destination for health checks on the targets.
    member health_check_path : ::String, "HealthCheckPath",
      xml_read: {name: "HealthCheckPath", kind: :read_text}

    # The HTTP or gRPC codes to use when checking for a successful response
    # from a target.
    member matcher : AWS::ElasticLoadBalancingV2::Matcher, "Matcher",
      xml_read: {name: "Matcher", kind: :struct}

    # The Amazon Resource Name (ARN) of the load balancer that routes
    # traffic to this target group. You can use each target group with only
    # one load balancer.
    member load_balancer_arns : ::Array(::String), "LoadBalancerArns",
      xml_read: {name: "LoadBalancerArns", kind: :list, elem: :read_text}

    # The type of target that you must specify when registering targets with
    # this target group. The possible values are `instance` (register
    # targets by instance ID), `ip` (register targets by IP address),
    # `lambda` (register a single Lambda function as a target), or `alb`
    # (register a single Application Load Balancer as a target).
    member target_type : (AWS::ElasticLoadBalancingV2::TargetTypeEnum | ::String), "TargetType",
      xml_read: {name: "TargetType", kind: :enum}

    # [HTTP/HTTPS protocol] The protocol version. The possible values are
    # `GRPC`, `HTTP1`, and `HTTP2`.
    member protocol_version : ::String, "ProtocolVersion",
      xml_read: {name: "ProtocolVersion", kind: :read_text}

    # The IP address type. The default value is `ipv4`.
    member ip_address_type : (AWS::ElasticLoadBalancingV2::TargetGroupIpAddressTypeEnum | ::String), "IpAddressType",
      xml_read: {name: "IpAddressType", kind: :enum}

    # The port on which the target control agent and application load
    # balancer exchange management traffic for the target optimizer feature.
    member target_control_port : ::Int32, "TargetControlPort",
      xml_read: {name: "TargetControlPort", kind: :read_i32}

    # The QUIC connection ID encryption settings for the target group. This
    # appears only if QUIC connection ID encryption is enabled for the
    # target group.
    member quic_cid_encryption : AWS::ElasticLoadBalancingV2::QuicCidEncryption, "QuicCidEncryption",
      xml_read: {name: "QuicCidEncryption", kind: :struct}

    define_shape_methods
  end

  # You've reached the limit on the number of load balancers per target
  # group.
  class TargetGroupAssociationLimitException < ServiceError
    query_error
  end

  # Information about a target group attribute.
  class TargetGroupAttribute
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the attribute.
    #
    # The following attributes are supported by all load balancers:
    #
    # - `deregistration_delay.timeout_seconds` - The amount of time, in
    #   seconds, for Elastic Load Balancing to wait before changing the
    #   state of a deregistering target from `draining` to `unused`. The
    #   range is 0-3600 seconds. The default value is 300 seconds. If the
    #   target is a Lambda function, this attribute is not supported.
    # - `stickiness.enabled` - Indicates whether target stickiness is
    #   enabled. The value is `true` or `false`. The default is `false`.
    # - `stickiness.type` - Indicates the type of stickiness. The possible
    #   values are: `lb_cookie` and `app_cookie` for Application Load
    #   Balancers.
    # - `source_ip` for Network Load Balancers.
    # - `source_ip_dest_ip` and `source_ip_dest_ip_proto` for Gateway Load
    #   Balancers.
    #
    # The following attributes are supported by Application Load Balancers
    # and Network Load Balancers:
    #
    # - `load_balancing.cross_zone.enabled` - Indicates whether cross zone
    #   load balancing is enabled. The value is `true`, `false` or
    #   `use_load_balancer_configuration`. The default is
    #   `use_load_balancer_configuration`.
    # - `target_group_health.dns_failover.minimum_healthy_targets.count` -
    #   The minimum number of targets that must be healthy. If the number of
    #   healthy targets is below this value, mark the zone as unhealthy in
    #   DNS, so that traffic is routed only to healthy zones. The possible
    #   values are `off` or an integer from 1 to the maximum number of
    #   targets. The default is 1.
    # - `target_group_health.dns_failover.minimum_healthy_targets.percentage`
    #   - The minimum percentage of targets that must be healthy. If the
    #   percentage of healthy targets is below this value, mark the zone as
    #   unhealthy in DNS, so that traffic is routed only to healthy zones.
    #   The possible values are `off` or an integer from 1 to 100. The
    #   default is `off`.
    # - `target_group_health.unhealthy_state_routing.minimum_healthy_targets.count`
    #   - The minimum number of targets that must be healthy. If the number
    #   of healthy targets is below this value, send traffic to all targets,
    #   including unhealthy targets. The possible values are 1 to the
    #   maximum number of targets. The default is 1.
    # - `target_group_health.unhealthy_state_routing.minimum_healthy_targets.percentage`
    #   - The minimum percentage of targets that must be healthy. If the
    #   percentage of healthy targets is below this value, send traffic to
    #   all targets, including unhealthy targets. The possible values are
    #   `off` or an integer from 1 to 100. The default is `off`.
    #
    # The following attributes are supported only if the load balancer is an
    # Application Load Balancer and the target is an instance or an IP
    # address:
    #
    # - `load_balancing.algorithm.type` - The load balancing algorithm
    #   determines how the load balancer selects targets when routing
    #   requests. The value is `round_robin`, `least_outstanding_requests`,
    #   or `weighted_random`. The default is `round_robin`.
    # - `load_balancing.algorithm.anomaly_mitigation` - Only available when
    #   `load_balancing.algorithm.type` is `weighted_random`. Indicates
    #   whether anomaly mitigation is enabled. The value is `on` or `off`.
    #   The default is `off`.
    # - `slow_start.duration_seconds` - The time period, in seconds, during
    #   which a newly registered target receives an increasing share of the
    #   traffic to the target group. After this time period ends, the target
    #   receives its full share of traffic. The range is 30-900 seconds (15
    #   minutes). The default is 0 seconds (disabled).
    # - `stickiness.app_cookie.cookie_name` - Indicates the name of the
    #   application-based cookie. Names that start with the following
    #   prefixes are not allowed: `AWSALB`, `AWSALBAPP`, and `AWSALBTG`;
    #   they're reserved for use by the load balancer.
    # - `stickiness.app_cookie.duration_seconds` - The time period, in
    #   seconds, during which requests from a client should be routed to the
    #   same target. After this time period expires, the application-based
    #   cookie is considered stale. The range is 1 second to 1 week (604800
    #   seconds). The default value is 1 day (86400 seconds).
    # - `stickiness.lb_cookie.duration_seconds` - The time period, in
    #   seconds, during which requests from a client should be routed to the
    #   same target. After this time period expires, the load
    #   balancer-generated cookie is considered stale. The range is 1 second
    #   to 1 week (604800 seconds). The default value is 1 day (86400
    #   seconds).
    # - `waf.http2.traffic_inspection_behavior` – Specifies when Amazon
    #   Web Services WAF inspects HTTP/2 requests. This attribute applies
    #   only to target groups that use the `HTTP2` protocol version. The
    #   possible values are: `inspect_immediately` – Inspects each request
    #   as soon as data is available. This is the default.
    # - `inspect_after_sufficient_data` – Accumulates HTTP/2 data frames
    #   before inspection.
    #
    # `routing.http2.rst_stream_error_forwarding.enabled` – Specifies
    # whether the load balancer forwards an HTTP/2 or gRPC target's
    # `RST_STREAM` error code to the client, instead of returning an HTTP
    # 502 (Bad Gateway) response. This attribute applies only to target
    # groups that use the `HTTP2` or `GRPC` protocol version. The value is
    # `true` or `false`. The default is `false`.
    #
    # The following attribute is supported only if the load balancer is an
    # Application Load Balancer and the target is a Lambda function:
    #
    # - `lambda.multi_value_headers.enabled` - Indicates whether the request
    #   and response headers that are exchanged between the load balancer
    #   and the Lambda function include arrays of values or strings. The
    #   value is `true` or `false`. The default is `false`. If the value is
    #   `false` and the request contains a duplicate header field name or
    #   query parameter key, the load balancer uses the last value sent by
    #   the client.
    #
    # The following attributes are supported only by Network Load Balancers:
    #
    # - `deregistration_delay.connection_termination.enabled` - Indicates
    #   whether the load balancer terminates connections at the end of the
    #   deregistration timeout. The value is `true` or `false`. For new
    #   UDP/TCP_UDP target groups the default is `true`. Otherwise, the
    #   default is `false`.
    # - `preserve_client_ip.enabled` - Indicates whether client IP
    #   preservation is enabled. The value is `true` or `false`. The default
    #   is disabled if the target group type is IP address and the target
    #   group protocol is TCP or TLS. Otherwise, the default is enabled.
    #   Client IP preservation can't be disabled for UDP and TCP_UDP target
    #   groups.
    # - `proxy_protocol_v2.enabled` - Indicates whether Proxy Protocol
    #   version 2 is enabled. The value is `true` or `false`. The default is
    #   `false`.
    # - `target_health_state.unhealthy.connection_termination.enabled` -
    #   Indicates whether the load balancer terminates connections to
    #   unhealthy targets. The value is `true` or `false`. The default is
    #   `true`. This attribute can't be enabled for UDP and TCP_UDP target
    #   groups.
    # - `target_health_state.unhealthy.draining_interval_seconds` - The
    #   amount of time for Elastic Load Balancing to wait before changing
    #   the state of an unhealthy target from `unhealthy.draining` to
    #   `unhealthy`. The range is 0-360000 seconds. The default value is 0
    #   seconds. Note: This attribute can only be configured when
    #   `target_health_state.unhealthy.connection_termination.enabled` is
    #   `false`.
    #
    # The following attributes are supported only by Gateway Load Balancers:
    #
    # - `target_failover.on_deregistration` - Indicates how the Gateway Load
    #   Balancer handles existing flows when a target is deregistered. The
    #   possible values are `rebalance` and `no_rebalance`. The default is
    #   `no_rebalance`. The two attributes
    #   (`target_failover.on_deregistration` and
    #   `target_failover.on_unhealthy`) can't be set independently. The
    #   value you set for both attributes must be the same.
    # - `target_failover.on_unhealthy` - Indicates how the Gateway Load
    #   Balancer handles existing flows when a target is unhealthy. The
    #   possible values are `rebalance` and `no_rebalance`. The default is
    #   `no_rebalance`. The two attributes
    #   (`target_failover.on_deregistration` and
    #   `target_failover.on_unhealthy`) can't be set independently. The
    #   value you set for both attributes must be the same.
    # - `send_tcp_reset.on_unhealthy.enabled` – Specifies whether the
    #   Gateway Load Balancer sends a TCP Reset to the sender of traffic
    #   when a target becomes unhealthy. After sending the reset, the
    #   Gateway Load Balancer removes the flow entry from its flow table.
    #   The value is `true` or `false`. The default is `false`. This
    #   attribute does not apply when `target_failover.on_unhealthy` is set
    #   to `rebalance`. This feature requires 5-tuple flow stickiness, which
    #   the target group uses by default when `stickiness.enabled` is set to
    #   `false`.
    # - `send_tcp_reset.on_deregistration.enabled` – Specifies whether the
    #   Gateway Load Balancer sends a TCP Reset to the sender of traffic
    #   when a target is deregistered. The reset occurs after the connection
    #   drain time has elapsed. The value is `true` or `false`. The default
    #   is `false`. This attribute does not apply when
    #   `target_failover.on_deregistration` is set to `rebalance`. This
    #   feature requires 5-tuple flow stickiness, which the target group
    #   uses by default when `stickiness.enabled` is set to `false`.
    member key : ::String, "Key",
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # The value of the attribute.
    member value : ::String, "Value",
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TargetGroupIpAddressTypeEnum, TargetGroupIpAddressTypeEnum,
    {Ipv4, "ipv4", ""},
    {Ipv6, "ipv6", ""},
  )

  # The specified target group does not exist.
  class TargetGroupNotFoundException < ServiceError
    query_error
  end

  # Information about the target group stickiness for a rule.
  class TargetGroupStickinessConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates whether target group stickiness is enabled.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # [Application Load Balancers] The time period, in seconds, during which
    # requests from a client should be routed to the same target group. The
    # range is 1-604800 seconds (7 days). You must specify this value when
    # enabling target group stickiness.
    member duration_seconds : ::Int32, "DurationSeconds",
      query: {key: "DurationSeconds", kind: :scalar},
      xml_read: {name: "DurationSeconds", kind: :read_i32}

    define_shape_methods
  end

  # Information about how traffic will be distributed between multiple
  # target groups in a forward rule.
  class TargetGroupTuple
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the target group.
    member target_group_arn : ::String, "TargetGroupArn",
      query: {key: "TargetGroupArn", kind: :scalar},
      xml_read: {name: "TargetGroupArn", kind: :read_text}

    # The weight. The range is 0 to 999.
    member weight : ::Int32, "Weight",
      query: {key: "Weight", kind: :scalar},
      xml_read: {name: "Weight", kind: :read_i32}

    define_shape_methods
  end

  # Information about the current health of a target.
  class TargetHealth
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The state of the target.
    member state : (AWS::ElasticLoadBalancingV2::TargetHealthStateEnum | ::String), "State",
      xml_read: {name: "State", kind: :enum}

    # The reason code.
    #
    # If the target state is `healthy`, a reason code is not provided.
    #
    # If the target state is `initial`, the reason code can be one of the
    # following values:
    #
    # - `Elb.RegistrationInProgress` - The target is in the process of being
    #   registered with the load balancer.
    # - `Elb.InitialHealthChecking` - The load balancer is still sending the
    #   target the minimum number of health checks required to determine its
    #   health status.
    #
    # If the target state is `unhealthy`, the reason code can be one of the
    # following values:
    #
    # - `Target.ResponseCodeMismatch` - The health checks did not return an
    #   expected HTTP code.
    # - `Target.Timeout` - The health check requests timed out.
    # - `Target.FailedHealthChecks` - The load balancer received an error
    #   while establishing a connection to the target or the target response
    #   was malformed.
    # - `Elb.InternalError` - The health checks failed due to an internal
    #   error.
    #
    # If the target state is `unused`, the reason code can be one of the
    # following values:
    #
    # - `Target.NotRegistered` - The target is not registered with the
    #   target group.
    # - `Target.NotInUse` - The target group is not used by any load
    #   balancer or the target is in an Availability Zone that is not
    #   enabled for its load balancer.
    # - `Target.InvalidState` - The target is in the stopped or terminated
    #   state.
    # - `Target.IpUnusable` - The target IP address is reserved for use by a
    #   load balancer.
    #
    # If the target state is `draining`, the reason code can be the
    # following value:
    #
    # - `Target.DeregistrationInProgress` - The target is in the process of
    #   being deregistered and the deregistration delay period has not
    #   expired.
    #
    # If the target state is `unavailable`, the reason code can be the
    # following value:
    #
    # - `Target.HealthCheckDisabled` - Health checks are disabled for the
    #   target group.
    # - `Elb.InternalError` - Target health is unavailable due to an
    #   internal error.
    member reason : (AWS::ElasticLoadBalancingV2::TargetHealthReasonEnum | ::String), "Reason",
      xml_read: {name: "Reason", kind: :enum}

    # A description of the target health that provides additional details.
    # If the state is `healthy`, a description is not provided.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  # Information about the health of a target.
  class TargetHealthDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The description of the target.
    member target : AWS::ElasticLoadBalancingV2::TargetDescription, "Target",
      xml_read: {name: "Target", kind: :struct}

    # The port to use to connect with the target.
    member health_check_port : ::String, "HealthCheckPort",
      xml_read: {name: "HealthCheckPort", kind: :read_text}

    # The health information for the target.
    member target_health : AWS::ElasticLoadBalancingV2::TargetHealth, "TargetHealth",
      xml_read: {name: "TargetHealth", kind: :struct}

    # The anomaly detection result for the target.
    #
    # If no anomalies were detected, the result is `normal`.
    #
    # If anomalies were detected, the result is `anomalous`.
    member anomaly_detection : AWS::ElasticLoadBalancingV2::AnomalyDetection, "AnomalyDetection",
      xml_read: {name: "AnomalyDetection", kind: :struct}

    # The administrative override information for the target.
    member administrative_override : AWS::ElasticLoadBalancingV2::AdministrativeOverride, "AdministrativeOverride",
      xml_read: {name: "AdministrativeOverride", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TargetHealthReasonEnum, TargetHealthReasonEnum,
    {RegistrationInProgress, "Elb.RegistrationInProgress", ""},
    {InitialHealthChecking, "Elb.InitialHealthChecking", ""},
    {ResponseCodeMismatch, "Target.ResponseCodeMismatch", ""},
    {Timeout, "Target.Timeout", ""},
    {FailedHealthChecks, "Target.FailedHealthChecks", ""},
    {NotRegistered, "Target.NotRegistered", ""},
    {NotInUse, "Target.NotInUse", ""},
    {DeregistrationInProgress, "Target.DeregistrationInProgress", ""},
    {InvalidState, "Target.InvalidState", ""},
    {IpUnusable, "Target.IpUnusable", ""},
    {HealthCheckDisabled, "Target.HealthCheckDisabled", ""},
    {InternalError, "Elb.InternalError", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TargetHealthStateEnum, TargetHealthStateEnum,
    {Initial, "initial", ""},
    {Healthy, "healthy", ""},
    {Unhealthy, "unhealthy", ""},
    {UnhealthyDraining, "unhealthy.draining", ""},
    {Unused, "unused", ""},
    {Draining, "draining", ""},
    {Unavailable, "unavailable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TargetTypeEnum, TargetTypeEnum,
    {Instance, "instance", ""},
    {Ip, "ip", ""},
    {Lambda, "lambda", ""},
    {Alb, "alb", ""},
  )

  # You've reached the limit on the number of actions per rule.
  class TooManyActionsException < ServiceError
    query_error
  end

  # You've reached the limit on the number of certificates per load
  # balancer.
  class TooManyCertificatesException < ServiceError
    query_error
  end

  # You've reached the limit on the number of listeners per load balancer.
  class TooManyListenersException < ServiceError
    query_error
  end

  # You've reached the limit on the number of load balancers for your Amazon
  # Web Services account.
  class TooManyLoadBalancersException < ServiceError
    query_error
  end

  # You've reached the limit on the number of times a target can be
  # registered with a load balancer.
  class TooManyRegistrationsForTargetIdException < ServiceError
    query_error
  end

  # You've reached the limit on the number of rules per load balancer.
  class TooManyRulesException < ServiceError
    query_error
  end

  # You've reached the limit on the number of tags for this resource.
  class TooManyTagsException < ServiceError
    query_error
  end

  # You've reached the limit on the number of target groups for your Amazon
  # Web Services account.
  class TooManyTargetGroupsException < ServiceError
    query_error
  end

  # You've reached the limit on the number of targets.
  class TooManyTargetsException < ServiceError
    query_error
  end

  # The specified trust store has too many revocation entries.
  class TooManyTrustStoreRevocationEntriesException < ServiceError
    query_error
  end

  # You've reached the limit on the number of trust stores for your Amazon
  # Web Services account.
  class TooManyTrustStoresException < ServiceError
    query_error
  end

  # You've reached the limit on the number of unique target groups per load
  # balancer across all listeners. If a target group is used by multiple
  # actions for a load balancer, it is counted as only one use.
  class TooManyUniqueTargetGroupsPerLoadBalancerException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TransformTypeEnum, TransformTypeEnum,
    {HostHeaderRewrite, "host-header-rewrite", ""},
    {UrlRewrite, "url-rewrite", ""},
  )

  # Information about a trust store.
  class TrustStore
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the trust store.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn",
      xml_read: {name: "TrustStoreArn", kind: :read_text}

    # The current status of the trust store.
    member status : (AWS::ElasticLoadBalancingV2::TrustStoreStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The number of ca certificates in the trust store.
    member number_of_ca_certificates : ::Int32, "NumberOfCaCertificates",
      xml_read: {name: "NumberOfCaCertificates", kind: :read_i32}

    # The number of revoked certificates in the trust store.
    member total_revoked_entries : ::Int64, "TotalRevokedEntries",
      xml_read: {name: "TotalRevokedEntries", kind: :read_i64}

    define_shape_methods
  end

  # Information about the resources a trust store is associated with.
  class TrustStoreAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn",
      xml_read: {name: "ResourceArn", kind: :read_text}

    define_shape_methods
  end

  # The specified association does not exist.
  class TrustStoreAssociationNotFoundException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TrustStoreAssociationStatusEnum, TrustStoreAssociationStatusEnum,
    {Active, "active", ""},
    {Removed, "removed", ""},
  )

  # The specified trust store is currently in use.
  class TrustStoreInUseException < ServiceError
    query_error
  end

  # The specified trust store does not exist.
  class TrustStoreNotFoundException < ServiceError
    query_error
  end

  # The specified trust store is not active.
  class TrustStoreNotReadyException < ServiceError
    query_error
  end

  # Information about a revocation file in use by a trust store.
  class TrustStoreRevocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the trust store.
    member trust_store_arn : ::String, "TrustStoreArn",
      xml_read: {name: "TrustStoreArn", kind: :read_text}

    # The revocation ID of the revocation file.
    member revocation_id : ::Int64, "RevocationId",
      xml_read: {name: "RevocationId", kind: :read_i64}

    # The type of revocation file.
    member revocation_type : (AWS::ElasticLoadBalancingV2::RevocationType | ::String), "RevocationType",
      xml_read: {name: "RevocationType", kind: :enum}

    # The number of revoked certificates.
    member number_of_revoked_entries : ::Int64, "NumberOfRevokedEntries",
      xml_read: {name: "NumberOfRevokedEntries", kind: :read_i64}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticLoadBalancingV2::TrustStoreStatus, TrustStoreStatus,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
  )

  # The specified protocol is not supported.
  class UnsupportedProtocolException < ServiceError
    query_error
  end

  # Information about a URL rewrite transform. This transform matches a
  # pattern in the request URL and replaces it with the specified string.
  class UrlRewriteConfig
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The URL rewrite transform to apply to the request. The transform
    # consists of a regular expression to match and a replacement string.
    member rewrites : ::Array(AWS::ElasticLoadBalancingV2::RewriteConfig), "Rewrites",
      query: {key: "Rewrites", kind: :list},
      xml_read: {name: "Rewrites", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The capacity reservation status for each Availability Zone.
  class ZonalCapacityReservationState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The state of the capacity reservation.
    member state : AWS::ElasticLoadBalancingV2::CapacityReservationStatus, "State",
      xml_read: {name: "State", kind: :struct}

    # Information about the Availability Zone.
    member availability_zone : ::String, "AvailabilityZone",
      xml_read: {name: "AvailabilityZone", kind: :read_text}

    # The number of effective capacity units.
    member effective_capacity_units : ::Float64, "EffectiveCapacityUnits",
      xml_read: {name: "EffectiveCapacityUnits", kind: :read_f64}

    define_shape_methods
  end
end
