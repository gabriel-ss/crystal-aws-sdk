require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RTBFabric
  class AcceptLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    # **Required.**
    # Settings for the application logs.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings", required: true

    # The timeout value in milliseconds.
    member timeout_in_millis : ::Int64, "timeoutInMillis"

    define_shape_methods
  end

  class AcceptLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the peer gateway.
    member peer_gateway_id : ::String, "peerGatewayId", required: true

    # **Required.**
    # The status of the link.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The timestamp of when the link was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the link was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # The direction of the link.
    member direction : (AWS::RTBFabric::LinkDirection | ::String), "direction", converter: AWS::RTBFabric::Converters::LinkDirection

    # The configuration of flow modules.
    member flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "flowModules"

    # The configuration of pending flow modules.
    member pending_flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "pendingFlowModules"

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The connectivity type of the link.
    member connectivity_type : (AWS::RTBFabric::ConnectivityType | ::String), "connectivityType", converter: AWS::RTBFabric::Converters::ConnectivityType

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed because you do not have sufficient
  # access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Describes a bid action.
  module Action
    module Readers
      define_variant_readers(
        {as_no_bid, Variants::NoBid, AWS::RTBFabric::NoBidAction},
        {as_header_tag, Variants::HeaderTag, AWS::RTBFabric::HeaderTagAction},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Describes a no bid action.
      class NoBid
        getter value : AWS::RTBFabric::NoBidAction

        def initialize(@value : AWS::RTBFabric::NoBidAction)
        end

        include Readers
        override_variant_reader(as_no_bid, AWS::RTBFabric::NoBidAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::NoBidAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Describes the header tag for a bid action.
      class HeaderTag
        getter value : AWS::RTBFabric::HeaderTagAction

        def initialize(@value : AWS::RTBFabric::HeaderTagAction)
        end

        include Readers
        override_variant_reader(as_header_tag, AWS::RTBFabric::HeaderTagAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::HeaderTagAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NoBid | Variants::HeaderTag | Unknown

    define_variant_factories(
      {no_bid, NoBid, AWS::RTBFabric::NoBidAction},
      {header_tag, HeaderTag, AWS::RTBFabric::HeaderTagAction},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "noBid"     then Variants::NoBid.new(pull)
                 when "headerTag" then Variants::HeaderTag.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Action",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Action",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::NoBid     then "noBid"
              in Variants::HeaderTag then "headerTag"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RTBFabric::Action::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RTBFabric::Action.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RTBFabric::Action.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RTBFabric::Action.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RTBFabric::Action.to_json(__v, json) } }
        end
      end
    end
  end

  class AssociateCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate to associate.
    member acm_certificate_arn : ::String, "acmCertificateArn", required: true

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member acm_certificate_arn : ::String, "acmCertificateArn", required: true

    # **Required.**
    # The status of the certificate association.
    member status : (AWS::RTBFabric::CertificateAssociationStatus | ::String), "status", converter: AWS::RTBFabric::Converters::CertificateAssociationStatus, required: true

    define_shape_methods
  end

  # Describes the configuration of an auto scaling group.
  class AutoScalingGroupsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The names of the auto scaling group.
    member auto_scaling_group_names : ::Array(::String), "autoScalingGroupNames", required: true

    # **Required.**
    # The role ARN of the auto scaling group.
    member role_arn : ::String, "roleArn", required: true

    # The health check configuration for the Auto Scaling group managed
    # endpoint.
    member health_check_config : AWS::RTBFabric::HealthCheckConfig, "healthCheckConfig"

    define_shape_methods
  end

  # A module that you can attach, as ListAvailableModules returns it.
  # ListAvailableModules and GetAvailableModule never return how a module is
  # implemented.
  class AvailableModuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The module's ID.
    member module_id : ::String, "moduleId", required: true

    # **Required.**
    # The module's ARN.
    member module_arn : ::String, "moduleArn", required: true

    # **Required.**
    # A label, not unique: modules can share a name.
    member module_name : ::String, "moduleName", required: true

    # **Required.**
    # The type of access that you have to the module.
    member subscription_type : (AWS::RTBFabric::SubscriptionType | ::String), "subscriptionType", converter: AWS::RTBFabric::Converters::SubscriptionType, required: true

    # **Required.**
    # Specifies whether your access to the module is current.
    member subscription_status : (AWS::RTBFabric::SubscriptionStatus | ::String), "subscriptionStatus", converter: AWS::RTBFabric::Converters::SubscriptionStatus, required: true

    # The Marketplace product the module is sold under. Present only when
    # subscriptionType is MARKETPLACE.
    member marketplace_product_id : ::String, "marketplaceProductId"

    define_shape_methods
  end

  # A version of a module that you can attach, as
  # ListAvailableModuleVersions returns it. ListAvailableModuleVersions and
  # GetAvailableModuleVersion never return how a version is implemented.
  class AvailableModuleVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version.
    member version : ::String, "version", required: true

    # **Required.**
    # The version's ARN.
    member module_version_arn : ::String, "moduleVersionArn", required: true

    # **Required.**
    # ACTIVE or DEPRECATED.
    member status : (AWS::RTBFabric::ModuleVersionStatus | ::String), "status", converter: AWS::RTBFabric::Converters::ModuleVersionStatus, required: true

    # **Required.**
    # The time when the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The status of a certificate association with a gateway.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::CertificateAssociationStatus, CertificateAssociationStatus,
    {PendingAssociation, "PENDING_ASSOCIATION", ""},
    {Associated, "ASSOCIATED", ""},
    {PendingDisassociation, "PENDING_DISASSOCIATION", ""},
    {Disassociated, "DISASSOCIATED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes a summary of a certificate association.
  class CertificateAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member acm_certificate_arn : ::String, "acmCertificateArn", required: true

    # **Required.**
    # The status of the certificate association.
    member status : (AWS::RTBFabric::CertificateAssociationStatus | ::String), "status", converter: AWS::RTBFabric::Converters::CertificateAssociationStatus, required: true

    # The timestamp of when the certificate was associated.
    member associated_at : ::Time, "associatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the certificate association was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ClientRoutingPolicy, ClientRoutingPolicy,
    {AvailabilityZoneAffinity, "AVAILABILITY_ZONE_AFFINITY", ""},
    {AnyAvailabilityZone, "ANY_AVAILABILITY_ZONE", ""},
  )

  # A capability that you can turn on when you attach a version, such as
  # FILTER or OBSERVE. Each capability needs a minimum permission.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ConfigurableAction, ConfigurableAction,
    {Filter, "FILTER", "Requires FILTER."},
    {EnrichRequestExt, "ENRICH_REQUEST_EXT", "Requires ENRICH_REQUEST_EXT."},
    {EnrichRequestHeaders, "ENRICH_REQUEST_HEADERS", "Requires ENRICH_REQUEST_HEADERS."},
    {Observe, "OBSERVE", "Requires READ_REQUEST_BODY or READ_REQUEST_HEADERS."},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed because of a conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The connectivity type for a link or gateway.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ConnectivityType, ConnectivityType,
    {Default, "DEFAULT", ""},
    {PublicIngress, "PUBLIC_INGRESS", ""},
    {PublicEgress, "PUBLIC_EGRESS", ""},
    {ExternalInbound, "EXTERNAL_INBOUND", ""},
  )

  class CreateInboundExternalLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    # **Required.**
    # Settings for the application logs.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings", required: true

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateInboundExternalLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", required: true

    define_shape_methods
  end

  class CreateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the peer gateway.
    member peer_gateway_id : ::String, "peerGatewayId", required: true

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    # Boolean to specify if an HTTP responder is allowed.
    member http_responder_allowed : ::Bool, "httpResponderAllowed"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # Application log settings for the link. This value is required. Under
    # `applicationLogs.sampling`, the `errorLog` and `filterLog` fields set
    # the percentage of eligible events to log. Valid values range from `0`
    # through `100`. To turn off application logs, set both fields to `0`,
    # as in `{"applicationLogs":{"sampling":{"errorLog":0,"filterLog":0}}}`.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings", required: true

    # The timeout value in milliseconds.
    member timeout_in_millis : ::Int64, "timeoutInMillis"

    define_shape_methods
  end

  class CreateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the peer gateway.
    member peer_gateway_id : ::String, "peerGatewayId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The timestamp of when the link was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the link was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # The direction of the link.
    member direction : (AWS::RTBFabric::LinkDirection | ::String), "direction", converter: AWS::RTBFabric::Converters::LinkDirection

    # The configuration of flow modules.
    member flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "flowModules"

    # The configuration of pending flow modules.
    member pending_flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "pendingFlowModules"

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The connectivity type of the link.
    member connectivity_type : (AWS::RTBFabric::ConnectivityType | ::String), "connectivityType", converter: AWS::RTBFabric::Converters::ConnectivityType

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    # The customer-provided unique identifier of the link.
    member customer_provided_id : ::String, "customerProvidedId"

    define_shape_methods
  end

  class CreateLinkRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # **Required.**
    # The priority of the routing rule. Lower numbers are evaluated first.
    # Valid values are 1 to 1000. Priority must be unique among non-deleted
    # rules within a link.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The conditions for the routing rule. All specified fields must match
    # for the rule to apply. At least one condition field must be set.
    member conditions : AWS::RTBFabric::RuleCondition, "conditions", required: true

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLinkRoutingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The status of the routing rule.
    member status : (AWS::RTBFabric::RuleStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RuleStatus, required: true

    # **Required.**
    # The timestamp of when the routing rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class CreateOutboundExternalLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    # **Required.**
    # The public endpoint of the link.
    member public_endpoint : ::String, "publicEndpoint", required: true

    # **Required.**
    # Settings for the application logs.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings", required: true

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateOutboundExternalLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    define_shape_methods
  end

  class CreateRequesterGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Virtual Private Cloud (VPC).
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The unique identifiers of the subnets.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The unique identifiers of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # An optional description for the requester gateway.
    member description : ::String, "description"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRequesterGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The domain name of the requester gateway.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::RequesterGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RequesterGatewayStatus, required: true

    define_shape_methods
  end

  class CreateResponderGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Virtual Private Cloud (VPC).
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # Unique identifiers of the subnets. A service quota for your account
    # sets the number of Availability Zones that your subnets can span. By
    # default, this quota is one Availability Zone. To span more
    # Availability Zones, request a quota increase.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The unique identifiers of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # The domain name for the responder gateway.
    member domain_name : ::String, "domainName"

    # **Required.**
    # The networking port to use.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The networking protocol to use.
    member protocol : (AWS::RTBFabric::Protocol | ::String), "protocol", converter: AWS::RTBFabric::Converters::Protocol, required: true

    member listener_config : AWS::RTBFabric::ListenerConfig, "listenerConfig"

    # The configuration of the trust store.
    member trust_store_configuration : AWS::RTBFabric::TrustStoreConfiguration, "trustStoreConfiguration"

    # The configuration for the managed endpoint.
    member managed_endpoint_configuration : AWS::RTBFabric::ManagedEndpointConfiguration::Type, "managedEndpointConfiguration", converter: AWS::RTBFabric::ManagedEndpointConfiguration

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # An optional description for the responder gateway.
    member description : ::String, "description"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The type of gateway. Valid values are `EXTERNAL` or `INTERNAL`.
    member gateway_type : (AWS::RTBFabric::GatewayType | ::String), "gatewayType", converter: AWS::RTBFabric::Converters::GatewayType

    # The client routing policy of the gateway. This policy controls which
    # Availability Zones RTB Fabric uses to reach the gateway for the
    # requester gateways that send traffic to it. Valid values are the
    # following:
    #
    # - `AVAILABILITY_ZONE_AFFINITY`: RTB Fabric routes each requester's
    #   traffic to gateway capacity in the requester's own Availability Zone
    #   when the gateway has capacity available there. Otherwise, RTB Fabric
    #   routes the traffic to gateway capacity in the other Availability
    #   Zones of the gateway.
    # - `ANY_AVAILABILITY_ZONE`: RTB Fabric routes each requester's traffic
    #   to gateway capacity in every Availability Zone that the subnets of
    #   the gateway span. The Availability Zone that the requester is in
    #   does not change this.
    #
    # If you don't specify a value, RTB Fabric uses
    # `AVAILABILITY_ZONE_AFFINITY`. To get the behavior of
    # `ANY_AVAILABILITY_ZONE`, create the gateway with subnets in more than
    # one Availability Zone. RTB Fabric does not support partial
    # Availability Zone affinity, so `PARTIAL_AVAILABILITY_ZONE_AFFINITY` is
    # not a valid value. For more information, see [Configuring Availability
    # Zone
    # affinity](https://docs.aws.amazon.com/rtb-fabric/latest/userguide/working-with-responder-gateways.html#configuring-availability-zone-affinity)
    # in the *Amazon Web Services RTB Fabric User Guide*.
    member client_routing_policy : (AWS::RTBFabric::ClientRoutingPolicy | ::String), "clientRoutingPolicy", converter: AWS::RTBFabric::Converters::ClientRoutingPolicy

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vpc_id="
      @vpc_id.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", listener_config="
      @listener_config.inspect(io)
      io << ", trust_store_configuration="
      io << "[REDACTED]"
      io << ", managed_endpoint_configuration="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", gateway_type="
      @gateway_type.inspect(io)
      io << ", client_routing_policy="
      @client_routing_policy.inspect(io)
      io << ">"
    end
  end

  class CreateResponderGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::ResponderGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::ResponderGatewayStatus, required: true

    # The listener configuration for the responder gateway.
    member listener_config : AWS::RTBFabric::ListenerConfig, "listenerConfig"

    # The external inbound endpoint for the responder gateway.
    member external_inbound_endpoint : ::String, "externalInboundEndpoint"

    # The client routing policy of the gateway. This policy controls which
    # Availability Zones RTB Fabric uses to reach the gateway for the
    # requester gateways that send traffic to it. For more information, see
    # [Configuring Availability Zone
    # affinity](https://docs.aws.amazon.com/rtb-fabric/latest/userguide/working-with-responder-gateways.html#configuring-availability-zone-affinity)
    # in the *Amazon Web Services RTB Fabric User Guide*.
    member client_routing_policy : (AWS::RTBFabric::ClientRoutingPolicy | ::String), "clientRoutingPolicy", converter: AWS::RTBFabric::Converters::ClientRoutingPolicy

    define_shape_methods
  end

  class DeleteInboundExternalLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    define_shape_methods
  end

  class DeleteInboundExternalLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    define_shape_methods
  end

  class DeleteLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    define_shape_methods
  end

  class DeleteLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the link.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    define_shape_methods
  end

  class DeleteLinkRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleId"}

    define_shape_methods
  end

  class DeleteLinkRoutingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The status of the routing rule.
    member status : (AWS::RTBFabric::RuleStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RuleStatus, required: true

    define_shape_methods
  end

  class DeleteOutboundExternalLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    define_shape_methods
  end

  class DeleteOutboundExternalLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    define_shape_methods
  end

  class DeleteRequesterGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    define_shape_methods
  end

  class DeleteRequesterGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::RequesterGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RequesterGatewayStatus, required: true

    define_shape_methods
  end

  class DeleteResponderGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    define_shape_methods
  end

  class DeleteResponderGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::ResponderGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::ResponderGatewayStatus, required: true

    define_shape_methods
  end

  class DisassociateCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate to disassociate.
    member acm_certificate_arn : ::String, "acmCertificateArn", ignore_serialize: true, required: true, http: {location: :query, wire: "acmCertificateArn"}

    define_shape_methods
  end

  class DisassociateCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member acm_certificate_arn : ::String, "acmCertificateArn", required: true

    # **Required.**
    # The status of the certificate association.
    member status : (AWS::RTBFabric::CertificateAssociationStatus | ::String), "status", converter: AWS::RTBFabric::Converters::CertificateAssociationStatus, required: true

    define_shape_methods
  end

  # Describes the configuration of an Amazon Elastic Kubernetes Service
  # endpoint.
  class EksEndpointsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the endpoint resource.
    member endpoints_resource_name : ::String, "endpointsResourceName", required: true

    # **Required.**
    # The namespace of the endpoint resource.
    member endpoints_resource_namespace : ::String, "endpointsResourceNamespace", required: true

    # **Required.**
    # The URI of the cluster API server endpoint.
    member cluster_api_server_endpoint_uri : ::String, "clusterApiServerEndpointUri", required: true

    # **Required.**
    # The CA certificate chain of the cluster API server.
    member cluster_api_server_ca_certificate_chain : ::String, "clusterApiServerCaCertificateChain", required: true

    # **Required.**
    # The name of the cluster.
    member cluster_name : ::String, "clusterName", required: true

    # **Required.**
    # The role ARN for the cluster.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoints_resource_name="
      @endpoints_resource_name.inspect(io)
      io << ", endpoints_resource_namespace="
      @endpoints_resource_namespace.inspect(io)
      io << ", cluster_api_server_endpoint_uri="
      @cluster_api_server_endpoint_uri.inspect(io)
      io << ", cluster_api_server_ca_certificate_chain="
      io << "[REDACTED]"
      io << ", cluster_name="
      @cluster_name.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ">"
    end
  end

  # Why a resource, or a change to it, failed.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ErrorCode, ErrorCode,
    {VpcNotFound, "VPC_NOT_FOUND", "The VPC no longer exists."},
    {Ec2SubnetNotFound, "EC2_SUBNET_NOT_FOUND", "A subnet no longer exists."},
    {Ec2SecurityGroupNotFound, "EC2_SECURITY_GROUP_NOT_FOUND", "A security group no longer exists."},
    {Ec2SubnetIpExhaustion, "EC2_SUBNET_IP_EXHAUSTION", "A subnet has no free IP addresses."},
    {IamAssumeRoleAccessDenied, "IAM_ASSUME_ROLE_ACCESS_DENIED", "RTB Fabric was denied when it assumed an IAM role in your account."},
    {InternalError, "INTERNAL_ERROR", "An internal error in RTB Fabric."},
  )

  # Describes one cause of a failure of a resource or an update, with an
  # error code, a description, and the IDs of the resources involved.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code for what failed.
    member code : (AWS::RTBFabric::ErrorCode | ::String), "code", converter: AWS::RTBFabric::Converters::ErrorCode, required: true

    # **Required.**
    # A description of the failure.
    member message : ::String, "message", required: true

    # The IDs of the resources involved, such as a subnet or security group.
    member resource_ids : ::Array(::String), "resourceIds"

    define_shape_methods
  end

  # What the flow does when the module fails or times out.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::FailureMode, FailureMode,
    {Open, "OPEN", "Continue the flow. The default."},
    {Closed, "CLOSED", "Short-circuit with a no-bid."},
  )

  # Describes the configuration of a filter.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes the criteria for a filter.
    member criteria : ::Array(AWS::RTBFabric::FilterCriterion), "criteria", required: true

    define_shape_methods
  end

  # Describes the criteria for a filter.
  class FilterCriterion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to filter.
    member path : ::String, "path", required: true

    # **Required.**
    # The value to filter.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::FilterType, FilterType,
    {Include, "INCLUDE", ""},
    {Exclude, "EXCLUDE", ""},
  )

  # One flow on a link: a set of modules that runs on the link's bid
  # requests.
  class Flow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The flow's name, unique within the link.
    member name : ::String, "name", required: true

    # **Required.**
    # The pipeline that the flow's modules run in. In a sequential pipeline,
    # each module sees the previous module's output. In a phased pipeline, a
    # phase's modules see the prior phase's output, not each other's.
    member pipeline : AWS::RTBFabric::FlowPipeline::Type, "pipeline", converter: AWS::RTBFabric::FlowPipeline, required: true

    define_shape_methods
  end

  # A version attached to a flow, with its settings.
  class FlowModule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The module's name, unique within the flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The version to attach. It must be ACTIVE and available to you (see
    # ListAvailableModuleVersions). You can keep a version that's already in
    # the link's flows after it's deprecated, but you can't give it a higher
    # share of traffic.
    member module_version_arn : ::String, "moduleVersionArn", required: true

    # The capabilities to turn on, chosen from the version's
    # `configurableActions`. If the version exposes one, it's the default.
    # If the version exposes more than one, this field is required. If it
    # exposes none, omit this field.
    member selected_actions : ::Array((AWS::RTBFabric::ConfigurableAction | ::String)), "selectedActions", converter: ::JSON::ArrayConverter(AWS::RTBFabric::Converters::ConfigurableAction)

    # Specifies what happens when the module fails – when its call fails
    # or times out, or when an express module's dataset is stale. The
    # default is OPEN.
    member failure_mode : (AWS::RTBFabric::FailureMode | ::String), "failureMode", converter: AWS::RTBFabric::Converters::FailureMode

    # The percentage of the flow's requests that the module runs on. The
    # flow skips the module on the rest of the requests. The default is 100.
    member activation_percentage : ::Float32, "activationPercentage", converter: AWS::JSON::Float32Converter

    # RTB Fabric validates the value against the version's
    # `configurationSchema` and rejects a value that fails with
    # ValidationException. Omit it when the schema is empty or fully
    # defaulted.
    member configuration_values : ::String, "configurationValues"

    define_shape_methods
  end

  # One phase of a phased pipeline. Its modules run concurrently on the
  # previous phase's output.
  class FlowPhase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # At most one MUTATE_REQUEST_BODY module.
    member modules : ::Array(AWS::RTBFabric::FlowModule), "modules", required: true

    define_shape_methods
  end

  # How a flow's modules run. In `sequential`, each module sees the previous
  # module's output; in `phased`, a phase's modules see the prior phase's
  # output, not each other's. Set exactly one. New members can be added, so
  # handle an unknown one.
  module FlowPipeline
    module Readers
      define_variant_readers(
        {as_sequential, Variants::Sequential, AWS::RTBFabric::SequentialPipeline},
        {as_phased, Variants::Phased, AWS::RTBFabric::PhasedPipeline},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Modules run in list order. Use it when each module needs the previous
      # module's output.
      class Sequential
        getter value : AWS::RTBFabric::SequentialPipeline

        def initialize(@value : AWS::RTBFabric::SequentialPipeline)
        end

        include Readers
        override_variant_reader(as_sequential, AWS::RTBFabric::SequentialPipeline)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::SequentialPipeline.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Phases run in order; a phase's modules run concurrently on the same
      # input. Use it when a phase's modules don't depend on each other.
      class Phased
        getter value : AWS::RTBFabric::PhasedPipeline

        def initialize(@value : AWS::RTBFabric::PhasedPipeline)
        end

        include Readers
        override_variant_reader(as_phased, AWS::RTBFabric::PhasedPipeline)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::PhasedPipeline.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Sequential | Variants::Phased | Unknown

    define_variant_factories(
      {sequential, Sequential, AWS::RTBFabric::SequentialPipeline},
      {phased, Phased, AWS::RTBFabric::PhasedPipeline},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "sequential" then Variants::Sequential.new(pull)
                 when "phased"     then Variants::Phased.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowPipeline",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowPipeline",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Sequential then "sequential"
              in Variants::Phased     then "phased"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RTBFabric::FlowPipeline::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RTBFabric::FlowPipeline.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RTBFabric::FlowPipeline.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RTBFabric::FlowPipeline.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RTBFabric::FlowPipeline.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of gateway.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::GatewayType, GatewayType,
    {External, "EXTERNAL", ""},
    {Internal, "INTERNAL", ""},
  )

  class GetAvailableModuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The module's ID.
    member module_id : ::String, "moduleId", ignore_serialize: true, required: true, http: {location: :label, wire: "moduleId"}

    define_shape_methods
  end

  class GetAvailableModuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The module's ID.
    member module_id : ::String, "moduleId", required: true

    # **Required.**
    # The module's ARN.
    member module_arn : ::String, "moduleArn", required: true

    # **Required.**
    # A label, not unique: modules can share a name.
    member module_name : ::String, "moduleName", required: true

    # **Required.**
    # The type of access that you have to the module.
    member subscription_type : (AWS::RTBFabric::SubscriptionType | ::String), "subscriptionType", converter: AWS::RTBFabric::Converters::SubscriptionType, required: true

    # **Required.**
    # Specifies whether your access to the module is current.
    member subscription_status : (AWS::RTBFabric::SubscriptionStatus | ::String), "subscriptionStatus", converter: AWS::RTBFabric::Converters::SubscriptionStatus, required: true

    # **Required.**
    # The time when the module was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The module's description.
    member description : ::String, "description"

    # The Marketplace product the module is sold under. Present only when
    # subscriptionType is MARKETPLACE.
    member marketplace_product_id : ::String, "marketplaceProductId"

    define_shape_methods
  end

  class GetAvailableModuleVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The module's ID.
    member module_id : ::String, "moduleId", ignore_serialize: true, required: true, http: {location: :label, wire: "moduleId"}

    # **Required.**
    # The version.
    member version : ::String, "version", ignore_serialize: true, required: true, http: {location: :label, wire: "version"}

    define_shape_methods
  end

  class GetAvailableModuleVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The module's ID.
    member module_id : ::String, "moduleId", required: true

    # **Required.**
    # The version.
    member version : ::String, "version", required: true

    # **Required.**
    # The version's ARN.
    member module_version_arn : ::String, "moduleVersionArn", required: true

    # **Required.**
    # ACTIVE or DEPRECATED.
    member status : (AWS::RTBFabric::ModuleVersionStatus | ::String), "status", converter: AWS::RTBFabric::Converters::ModuleVersionStatus, required: true

    # **Required.**
    # The data-access grants the version holds.
    member permissions : ::Array((AWS::RTBFabric::ModulePermission | ::String)), "permissions", converter: ::JSON::ArrayConverter(AWS::RTBFabric::Converters::ModulePermission), required: true

    # **Required.**
    # The capabilities that you can turn on when you attach the version.
    member configurable_actions : ::Array((AWS::RTBFabric::ConfigurableAction | ::String)), "configurableActions", converter: ::JSON::ArrayConverter(AWS::RTBFabric::Converters::ConfigurableAction), required: true

    # **Required.**
    # The time when the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the version last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The JSON Schema for the parameters that you can set in
    # `configurationValues` when you attach the version.
    member configuration_schema : ::String, "configurationSchema"

    # The vendor's release notes.
    member release_notes : ::String, "releaseNotes"

    define_shape_methods
  end

  class GetCertificateAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member acm_certificate_arn : ::String, "acmCertificateArn", ignore_serialize: true, required: true, http: {location: :query, wire: "acmCertificateArn"}

    define_shape_methods
  end

  class GetCertificateAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate.
    member acm_certificate_arn : ::String, "acmCertificateArn", required: true

    # **Required.**
    # The status of the certificate association.
    member status : (AWS::RTBFabric::CertificateAssociationStatus | ::String), "status", converter: AWS::RTBFabric::Converters::CertificateAssociationStatus, required: true

    # The timestamp of when the certificate was associated.
    member associated_at : ::Time, "associatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the certificate association was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    define_shape_methods
  end

  class GetInboundExternalLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    define_shape_methods
  end

  class GetInboundExternalLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The domain name.
    member domain_name : ::String, "domainName", required: true

    # The configuration of flow modules.
    member flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "flowModules"

    # The configuration of pending flow modules.
    member pending_flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "pendingFlowModules"

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    # The timestamp of when the inbound external link was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the inbound external link was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for the application logs.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The connectivity type of the link.
    member connectivity_type : (AWS::RTBFabric::ConnectivityType | ::String), "connectivityType", converter: AWS::RTBFabric::Converters::ConnectivityType

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    # The link's concurrency token. Pass it to PutLinkFlows unchanged; it
    # changes whenever the link does.
    member lock_token : ::String, "lockToken"

    # The link's active flows, in the form PutLinkFlows takes. Empty when
    # the link has no modules, and absent when its modules were set with
    # UpdateLinkModuleFlow.
    member flows : ::Array(AWS::RTBFabric::Flow), "flows"

    define_shape_methods
  end

  class GetLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    define_shape_methods
  end

  class GetLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the peer gateway.
    member peer_gateway_id : ::String, "peerGatewayId", required: true

    # **Required.**
    # The status of the link.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The timestamp of when the link was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the link was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # The direction of the link.
    member direction : (AWS::RTBFabric::LinkDirection | ::String), "direction", converter: AWS::RTBFabric::Converters::LinkDirection

    # The configuration of flow modules.
    member flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "flowModules"

    # The configuration of pending flow modules.
    member pending_flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "pendingFlowModules"

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    # Settings for the application logs.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The connectivity type of the link.
    member connectivity_type : (AWS::RTBFabric::ConnectivityType | ::String), "connectivityType", converter: AWS::RTBFabric::Converters::ConnectivityType

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Boolean to specify if an HTTP responder is allowed.
    member http_responder_allowed : ::Bool, "httpResponderAllowed"

    # The timeout value in milliseconds.
    member timeout_in_millis : ::Int64, "timeoutInMillis"

    # The link's concurrency token. Pass it to PutLinkFlows unchanged; it
    # changes whenever the link does.
    member lock_token : ::String, "lockToken"

    # The link's active flows, in the form PutLinkFlows takes. Empty when
    # the link has no modules, and absent when its modules were set with
    # UpdateLinkModuleFlow.
    member flows : ::Array(AWS::RTBFabric::Flow), "flows"

    define_shape_methods
  end

  class GetLinkRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleId"}

    define_shape_methods
  end

  class GetLinkRoutingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The priority of the routing rule.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The conditions for the routing rule.
    member conditions : AWS::RTBFabric::RuleCondition, "conditions", required: true

    # **Required.**
    # The status of the routing rule.
    member status : (AWS::RTBFabric::RuleStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RuleStatus, required: true

    # **Required.**
    # The timestamp of when the routing rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the routing rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    define_shape_methods
  end

  class GetOutboundExternalLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    define_shape_methods
  end

  class GetOutboundExternalLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The public endpoint for the link.
    member public_endpoint : ::String, "publicEndpoint", required: true

    # The configuration of flow modules.
    member flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "flowModules"

    # The configuration of pending flow modules.
    member pending_flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "pendingFlowModules"

    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    # The timestamp of when the outbound external link was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the outbound external link was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Settings for the application logs.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The connectivity type of the link.
    member connectivity_type : (AWS::RTBFabric::ConnectivityType | ::String), "connectivityType", converter: AWS::RTBFabric::Converters::ConnectivityType

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    # The link's concurrency token. Pass it to PutLinkFlows unchanged; it
    # changes whenever the link does.
    member lock_token : ::String, "lockToken"

    # The link's active flows, in the form PutLinkFlows takes. Empty when
    # the link has no modules, and absent when its modules were set with
    # UpdateLinkModuleFlow.
    member flows : ::Array(AWS::RTBFabric::Flow), "flows"

    define_shape_methods
  end

  class GetRequesterGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    define_shape_methods
  end

  class GetRequesterGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::RequesterGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RequesterGatewayStatus, required: true

    # **Required.**
    # The domain name of the requester gateway.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The unique identifier of the Virtual Private Cloud (VPC).
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The unique identifiers of the subnets.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The unique identifiers of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # The description of the requester gateway.
    member description : ::String, "description"

    # The timestamp of when the requester gateway was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the requester gateway was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The count of active links for the requester gateway.
    member active_links_count : ::Int32, "activeLinksCount"

    # The total count of links for the requester gateway.
    member total_links_count : ::Int32, "totalLinksCount"

    define_shape_methods
  end

  class GetResponderGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    define_shape_methods
  end

  class GetResponderGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Virtual Private Cloud (VPC).
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The unique identifiers of the subnets.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The unique identifiers of the security groups.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::ResponderGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::ResponderGatewayStatus, required: true

    # **Required.**
    # The networking port.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The networking protocol.
    member protocol : (AWS::RTBFabric::Protocol | ::String), "protocol", converter: AWS::RTBFabric::Converters::Protocol, required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # The description of the responder gateway.
    member description : ::String, "description"

    # The timestamp of when the responder gateway was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the responder gateway was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    # The domain name of the responder gateway.
    member domain_name : ::String, "domainName"

    # The listener configuration for the responder gateway.
    member listener_config : AWS::RTBFabric::ListenerConfig, "listenerConfig"

    # The configuration of the trust store.
    member trust_store_configuration : AWS::RTBFabric::TrustStoreConfiguration, "trustStoreConfiguration"

    # The configuration of the managed endpoint.
    member managed_endpoint_configuration : AWS::RTBFabric::ManagedEndpointConfiguration::Type, "managedEndpointConfiguration", converter: AWS::RTBFabric::ManagedEndpointConfiguration

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The count of active links for the responder gateway.
    member active_links_count : ::Int32, "activeLinksCount"

    # The total count of links for the responder gateway.
    member total_links_count : ::Int32, "totalLinksCount"

    # The count of requested links waiting for the responder gateway to
    # accept or reject.
    member links_requested_count : ::Int32, "linksRequestedCount"

    # The type of gateway. Valid values are `EXTERNAL` or `INTERNAL`.
    member gateway_type : (AWS::RTBFabric::GatewayType | ::String), "gatewayType", converter: AWS::RTBFabric::Converters::GatewayType

    # The external inbound endpoint for the responder gateway.
    member external_inbound_endpoint : ::String, "externalInboundEndpoint"

    # The client routing policy of the gateway. This policy controls which
    # Availability Zones RTB Fabric uses to reach the gateway for the
    # requester gateways that send traffic to it. RTB Fabric omits this
    # member if the gateway has never had a client routing policy. An
    # omitted value means that the gateway uses
    # `AVAILABILITY_ZONE_AFFINITY`. For more information, see [Configuring
    # Availability Zone
    # affinity](https://docs.aws.amazon.com/rtb-fabric/latest/userguide/working-with-responder-gateways.html#configuring-availability-zone-affinity)
    # in the *Amazon Web Services RTB Fabric User Guide*.
    member client_routing_policy : (AWS::RTBFabric::ClientRoutingPolicy | ::String), "clientRoutingPolicy", converter: AWS::RTBFabric::Converters::ClientRoutingPolicy

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vpc_id="
      @vpc_id.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", gateway_id="
      @gateway_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", error_details="
      @error_details.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", listener_config="
      @listener_config.inspect(io)
      io << ", trust_store_configuration="
      io << "[REDACTED]"
      io << ", managed_endpoint_configuration="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", active_links_count="
      @active_links_count.inspect(io)
      io << ", total_links_count="
      @total_links_count.inspect(io)
      io << ", links_requested_count="
      @links_requested_count.inspect(io)
      io << ", gateway_type="
      @gateway_type.inspect(io)
      io << ", external_inbound_endpoint="
      @external_inbound_endpoint.inspect(io)
      io << ", client_routing_policy="
      @client_routing_policy.inspect(io)
      io << ">"
    end
  end

  class GetUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the update.
    member update_id : ::String, "updateId", ignore_serialize: true, required: true, http: {location: :label, wire: "updateId"}

    define_shape_methods
  end

  class GetUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The update.
    member update : AWS::RTBFabric::Update, "update", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " update="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the header tag for a bid action.
  class HeaderTagAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bid action.
    member name : ::String, "name", required: true

    # **Required.**
    # The value of the bid action.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The health check configuration for a managed endpoint. Defines how the
  # service probes instances in the Auto Scaling group to determine their
  # health status.
  class HealthCheckConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The port to use for health check probes. Valid range is 80 to 65535.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The destination path for the health check request. Must start with
    # `/`.
    member path : ::String, "path", required: true

    # The protocol to use for health check probes.
    member protocol : (AWS::RTBFabric::Protocol | ::String), "protocol", converter: AWS::RTBFabric::Converters::Protocol

    # The timeout for each health check probe, in milliseconds. Valid range
    # is 100 to 5000.
    member timeout_ms : ::Int32, "timeoutMs"

    # The interval between health check probes, in seconds. Valid range is 5
    # to 60.
    member interval_seconds : ::Int32, "intervalSeconds"

    # The expected HTTP status code or status code pattern from healthy
    # instances. Supports a single code (for example, `200`), a range (for
    # example, `200-299`), or a comma-separated list (for example,
    # `200,204`).
    member status_code_matcher : ::String, "statusCodeMatcher"

    # The number of consecutive successful health checks required before an
    # instance is considered healthy. Valid range is 2 to 10.
    member healthy_threshold_count : ::Int32, "healthyThresholdCount"

    # The number of consecutive failed health checks required before an
    # instance is considered unhealthy. Valid range is 2 to 10.
    member unhealthy_threshold_count : ::Int32, "unhealthyThresholdCount"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed because of an internal server error.
  # Try your call again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Describes the configuration of a link application log.
  class LinkApplicationLogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes a link application log sample.
    member sampling : AWS::RTBFabric::LinkApplicationLogSampling, "sampling", required: true

    define_shape_methods
  end

  # Describes a link application log sample.
  class LinkApplicationLogSampling
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An error log entry.
    member error_log : ::Float64, "errorLog", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # A filter log entry.
    member filter_log : ::Float64, "filterLog", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Describes the attributes of a link.
  class LinkAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the masking for HTTP error codes.
    member responder_error_masking : ::Array(AWS::RTBFabric::ResponderErrorMaskingForHttpCode), "responderErrorMasking"

    # The customer-provided unique identifier of the link.
    member customer_provided_id : ::String, "customerProvidedId"

    define_shape_methods
  end

  # A requested link configuration.
  class LinkConfigParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The timeout value in milliseconds.
    member timeout_in_millis : ::Int64, "timeoutInMillis"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::LinkDirection, LinkDirection,
    {Response, "RESPONSE", ""},
    {Request, "REQUEST", ""},
  )

  # A requested link flow.
  module LinkFlowParameters
    module Readers
      define_variant_readers(
        {as_modules, Variants::Modules, ::Array(AWS::RTBFabric::ModuleConfiguration)},
        {as_flows, Variants::Flows, ::Array(AWS::RTBFabric::Flow)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The requested modules.
      class Modules
        getter value : ::Array(AWS::RTBFabric::ModuleConfiguration)

        def initialize(@value : ::Array(AWS::RTBFabric::ModuleConfiguration))
        end

        include Readers
        override_variant_reader(as_modules, ::Array(AWS::RTBFabric::ModuleConfiguration))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::RTBFabric::ModuleConfiguration
          pull.read_array { arr << AWS::RTBFabric::ModuleConfiguration.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Flows
        getter value : ::Array(AWS::RTBFabric::Flow)

        def initialize(@value : ::Array(AWS::RTBFabric::Flow))
        end

        include Readers
        override_variant_reader(as_flows, ::Array(AWS::RTBFabric::Flow))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::RTBFabric::Flow
          pull.read_array { arr << AWS::RTBFabric::Flow.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Modules | Variants::Flows | Unknown

    define_variant_factories(
      {modules, Modules, ::Array(AWS::RTBFabric::ModuleConfiguration)},
      {flows, Flows, ::Array(AWS::RTBFabric::Flow)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "modules" then Variants::Modules.new(pull)
                 when "flows"   then Variants::Flows.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LinkFlowParameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LinkFlowParameters",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Modules then "modules"
              in Variants::Flows   then "flows"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RTBFabric::LinkFlowParameters::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RTBFabric::LinkFlowParameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RTBFabric::LinkFlowParameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RTBFabric::LinkFlowParameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RTBFabric::LinkFlowParameters.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes the settings for a link log.
  class LinkLogSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes the configuration of a link application log.
    member application_logs : AWS::RTBFabric::LinkApplicationLogConfiguration, "applicationLogs", required: true

    define_shape_methods
  end

  # A summary of a link routing rule.
  class LinkRoutingRuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The priority of the routing rule.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The conditions for the routing rule.
    member conditions : AWS::RTBFabric::RuleCondition, "conditions", required: true

    # **Required.**
    # The status of the routing rule.
    member status : (AWS::RTBFabric::RuleStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RuleStatus, required: true

    # **Required.**
    # The timestamp of when the routing rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the routing rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::LinkStatus, LinkStatus,
    {PendingCreation, "PENDING_CREATION", ""},
    {PendingRequest, "PENDING_REQUEST", ""},
    {Requested, "REQUESTED", ""},
    {Accepted, "ACCEPTED", ""},
    {Active, "ACTIVE", ""},
    {Rejected, "REJECTED", ""},
    {Failed, "FAILED", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {Deleted, "DELETED", ""},
    {PendingUpdate, "PENDING_UPDATE", ""},
    {PendingIsolation, "PENDING_ISOLATION", ""},
    {Isolated, "ISOLATED", ""},
    {PendingRestoration, "PENDING_RESTORATION", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # The link an update targeted.
  class LinkTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    define_shape_methods
  end

  class ListAvailableModuleVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The module's ID.
    member module_id : ::String, "moduleId", ignore_serialize: true, required: true, http: {location: :label, wire: "moduleId"}

    # Lists only versions in this status. Only ACTIVE and DEPRECATED
    # versions are listed, so another value returns an empty list.
    member status : (AWS::RTBFabric::ModuleVersionStatus | ::String), "status", converter: AWS::RTBFabric::Converters::ModuleVersionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results for each page, from 1 to 10. The default
    # is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If nextToken is returned, there are more results available. Make the
    # call again using the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours; using an expired token fails with ValidationException.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAvailableModuleVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The module's ID.
    member module_id : ::String, "moduleId", required: true

    # **Required.**
    # The versions on this page, highest version first.
    member versions : ::Array(AWS::RTBFabric::AvailableModuleVersionSummary), "versions", required: true

    # If nextToken is returned, there are more results available. Make the
    # call again using the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours; using an expired token fails with ValidationException.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAvailableModulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Lists only modules that you have access to this way.
    member subscription_type : (AWS::RTBFabric::SubscriptionType | ::String), "subscriptionType", converter: AWS::RTBFabric::Converters::SubscriptionType, ignore_serialize: true, http: {location: :query, wire: "subscriptionType"}

    # The maximum number of results for each page, from 1 to 10. The default
    # is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If nextToken is returned, there are more results available. Make the
    # call again using the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours; using an expired token fails with ValidationException.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAvailableModulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The modules on this page, newest first.
    member modules : ::Array(AWS::RTBFabric::AvailableModuleSummary), "modules", required: true

    # If nextToken is returned, there are more results available. Make the
    # call again using the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours; using an expired token fails with ValidationException.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCertificateAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCertificateAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of certificate associations for the gateway.
    member certificate_associations : ::Array(AWS::RTBFabric::CertificateAssociationSummary), "certificateAssociations", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLinkRoutingRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListLinkRoutingRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of routing rules for the link.
    member rules : ::Array(AWS::RTBFabric::LinkRoutingRuleSummary), "rules"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about created links.
    member links : ::Array(AWS::RTBFabric::ListLinksResponseStructure), "links"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Describes a link.
  class ListLinksResponseStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the peer gateway.
    member peer_gateway_id : ::String, "peerGatewayId", required: true

    # **Required.**
    # The status of the link.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The timestamp of when the link was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the link was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # The direction of the link.
    member direction : (AWS::RTBFabric::LinkDirection | ::String), "direction", converter: AWS::RTBFabric::Converters::LinkDirection

    # Describes the configuration of flow modules.
    member flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "flowModules"

    # Describes the configuration of pending flow modules.
    member pending_flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "pendingFlowModules"

    # Describes attributes of a link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The connectivity type of the link.
    member connectivity_type : (AWS::RTBFabric::ConnectivityType | ::String), "connectivityType", converter: AWS::RTBFabric::Converters::ConnectivityType

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The public endpoint of the outbound link.
    member public_endpoint : ::String, "publicEndpoint"

    define_shape_methods
  end

  class ListRequesterGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRequesterGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the gateways.
    member gateway_ids : ::Array(::String), "gatewayIds"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResponderGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResponderGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the gateways.
    member gateway_ids : ::Array(::String), "gatewayIds"

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # retrieve tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListUpdatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # The ID of a link on this gateway, to list only that link's updates.
    # Omit both `linkId` and `ruleId` to list the gateway's own updates.
    member link_id : ::String, "linkId", ignore_serialize: true, http: {location: :query, wire: "linkId"}

    # The ID of a routing rule, to list only that rule's updates. Requires
    # `linkId`, because you address a rule through its link. A `ruleId`
    # without `linkId` fails with ValidationException.
    member rule_id : ::String, "ruleId", ignore_serialize: true, http: {location: :query, wire: "ruleId"}

    # Lists only updates of this type.
    member type_ : (AWS::RTBFabric::UpdateType | ::String), "type", converter: AWS::RTBFabric::Converters::UpdateType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # Lists only updates in this status.
    member status : (AWS::RTBFabric::UpdateStatus | ::String), "status", converter: AWS::RTBFabric::Converters::UpdateStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # If nextToken is returned, there are more results available. Make the
    # call again using the returned token to retrieve the next page. Keep
    # all other arguments unchanged.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return for each call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListUpdatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updates on this page.
    member updates : ::Array(AWS::RTBFabric::UpdateSummary), "updates", required: true

    # If nextToken is returned, there are more results available. Make the
    # call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Listener configuration for the protocols (HTTP, HTTPS, or both) accepted
  # by the gateway.
  class ListenerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The protocol for connections from clients to the gateway
    member protocols : ::Array((AWS::RTBFabric::Protocol | ::String)), "protocols", converter: ::JSON::ArrayConverter(AWS::RTBFabric::Converters::Protocol), required: true

    define_shape_methods
  end

  # Describes the configuration of a managed endpoint.
  module ManagedEndpointConfiguration
    module Readers
      define_variant_readers(
        {as_auto_scaling_groups, Variants::AutoScalingGroups, AWS::RTBFabric::AutoScalingGroupsConfiguration},
        {as_eks_endpoints, Variants::EksEndpoints, AWS::RTBFabric::EksEndpointsConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Describes the configuration of an auto scaling group.
      class AutoScalingGroups
        getter value : AWS::RTBFabric::AutoScalingGroupsConfiguration

        def initialize(@value : AWS::RTBFabric::AutoScalingGroupsConfiguration)
        end

        include Readers
        override_variant_reader(as_auto_scaling_groups, AWS::RTBFabric::AutoScalingGroupsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::AutoScalingGroupsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Describes the configuration of an Amazon Elastic Kubernetes Service
      # endpoint.
      class EksEndpoints
        getter value : AWS::RTBFabric::EksEndpointsConfiguration

        def initialize(@value : AWS::RTBFabric::EksEndpointsConfiguration)
        end

        include Readers
        override_variant_reader(as_eks_endpoints, AWS::RTBFabric::EksEndpointsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::EksEndpointsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AutoScalingGroups | Variants::EksEndpoints | Unknown

    define_variant_factories(
      {auto_scaling_groups, AutoScalingGroups, AWS::RTBFabric::AutoScalingGroupsConfiguration},
      {eks_endpoints, EksEndpoints, AWS::RTBFabric::EksEndpointsConfiguration},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "autoScalingGroups" then Variants::AutoScalingGroups.new(pull)
                 when "eksEndpoints"      then Variants::EksEndpoints.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ManagedEndpointConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ManagedEndpointConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AutoScalingGroups then "autoScalingGroups"
              in Variants::EksEndpoints      then "eksEndpoints"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RTBFabric::ManagedEndpointConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RTBFabric::ManagedEndpointConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RTBFabric::ManagedEndpointConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RTBFabric::ManagedEndpointConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RTBFabric::ManagedEndpointConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes the configuration of a module.
  class ModuleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the module.
    member name : ::String, "name", required: true

    # The version of the module.
    member version : ::String, "version"

    # The dependencies of the module.
    member depends_on : ::Array(::String), "dependsOn"

    # Describes the parameters of a module.
    member module_parameters : AWS::RTBFabric::ModuleParameters::Type, "moduleParameters", converter: AWS::RTBFabric::ModuleParameters

    define_shape_methods
  end

  # Describes the parameters of a module.
  module ModuleParameters
    module Readers
      define_variant_readers(
        {as_no_bid, Variants::NoBid, AWS::RTBFabric::NoBidModuleParameters},
        {as_open_rtb_attribute, Variants::OpenRtbAttribute, AWS::RTBFabric::OpenRtbAttributeModuleParameters},
        {as_rate_limiter, Variants::RateLimiter, AWS::RTBFabric::RateLimiterModuleParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Describes the parameters of a no bid module.
      class NoBid
        getter value : AWS::RTBFabric::NoBidModuleParameters

        def initialize(@value : AWS::RTBFabric::NoBidModuleParameters)
        end

        include Readers
        override_variant_reader(as_no_bid, AWS::RTBFabric::NoBidModuleParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::NoBidModuleParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Describes the parameters of an open RTB attribute module.
      class OpenRtbAttribute
        getter value : AWS::RTBFabric::OpenRtbAttributeModuleParameters

        def initialize(@value : AWS::RTBFabric::OpenRtbAttributeModuleParameters)
        end

        include Readers
        override_variant_reader(as_open_rtb_attribute, AWS::RTBFabric::OpenRtbAttributeModuleParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::OpenRtbAttributeModuleParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Describes the parameters of a rate limit.
      class RateLimiter
        getter value : AWS::RTBFabric::RateLimiterModuleParameters

        def initialize(@value : AWS::RTBFabric::RateLimiterModuleParameters)
        end

        include Readers
        override_variant_reader(as_rate_limiter, AWS::RTBFabric::RateLimiterModuleParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::RateLimiterModuleParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NoBid | Variants::OpenRtbAttribute | Variants::RateLimiter | Unknown

    define_variant_factories(
      {no_bid, NoBid, AWS::RTBFabric::NoBidModuleParameters},
      {open_rtb_attribute, OpenRtbAttribute, AWS::RTBFabric::OpenRtbAttributeModuleParameters},
      {rate_limiter, RateLimiter, AWS::RTBFabric::RateLimiterModuleParameters},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "noBid"            then Variants::NoBid.new(pull)
                 when "openRtbAttribute" then Variants::OpenRtbAttribute.new(pull)
                 when "rateLimiter"      then Variants::RateLimiter.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ModuleParameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ModuleParameters",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::NoBid            then "noBid"
              in Variants::OpenRtbAttribute then "openRtbAttribute"
              in Variants::RateLimiter      then "rateLimiter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RTBFabric::ModuleParameters::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RTBFabric::ModuleParameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RTBFabric::ModuleParameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RTBFabric::ModuleParameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RTBFabric::ModuleParameters.to_json(__v, json) } }
        end
      end
    end
  end

  # A data-access grant that a version holds.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ModulePermission, ModulePermission,
    {ReadRequestBody, "READ_REQUEST_BODY", "Read the bid request body."},
    {ReadRequestHeaders, "READ_REQUEST_HEADERS", "Read the bid request headers."},
    {MutateRequestBody, "MUTATE_REQUEST_BODY", "Change the bid request body."},
    {EnrichRequestHeaders, "ENRICH_REQUEST_HEADERS", "Add headers to the bid request."},
    {EnrichRequestExt, "ENRICH_REQUEST_EXT", "Write data into the bid request's ext object."},
    {Filter, "FILTER", "Drop the bid request and return a no-bid."},
  )

  # A version is CREATING while it is validated, then ACTIVE or
  # CREATE_FAILED. An ACTIVE version becomes DEPRECATED at the time its
  # vendor schedules.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ModuleVersionStatus, ModuleVersionStatus,
    {Creating, "CREATING", "Being validated."},
    {CreateFailed, "CREATE_FAILED", "Terminal. Re-publish as a new version."},
    {Active, "ACTIVE", "Attachable."},
    {Deprecated, "DEPRECATED", "Terminal. Can't be attached."},
  )

  # Describes a no bid action.
  class NoBidAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The reason code for the no bid action.
    member no_bid_reason_code : ::Int32, "noBidReasonCode"

    define_shape_methods
  end

  # Describes the parameters of a no bid module.
  class NoBidModuleParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The reason description.
    member reason : ::String, "reason"

    # The reason code.
    member reason_code : ::Int32, "reasonCode"

    # The pass through percentage.
    member pass_through_percentage : ::Float32, "passThroughPercentage", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Describes the parameters of an open RTB attribute module.
  class OpenRtbAttributeModuleParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter type.
    member filter_type : (AWS::RTBFabric::FilterType | ::String), "filterType", converter: AWS::RTBFabric::Converters::FilterType, required: true

    # **Required.**
    # Describes the configuration of a filter.
    member filter_configuration : ::Array(AWS::RTBFabric::Filter), "filterConfiguration", required: true

    # **Required.**
    # Describes a bid action.
    member action : AWS::RTBFabric::Action::Type, "action", converter: AWS::RTBFabric::Action, required: true

    # **Required.**
    # The hold back percentage.
    member holdback_percentage : ::Float32, "holdbackPercentage", converter: AWS::JSON::Float32Converter, required: true

    define_shape_methods
  end

  # Phases that run in order; each starts after the previous one completes.
  class PhasedPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # At most 8 modules in total across the phases; more fails with
    # ValidationException.
    member phases : ::Array(AWS::RTBFabric::FlowPhase), "phases", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::Protocol, Protocol,
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
  )

  class PutLinkFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry with the
    # same token and parameters, you get the original response without an
    # error. If you retry with the same token but different parameters, the
    # call fails with ValidationException. If you don't provide a token, the
    # SDK generates one, and RTB Fabric remembers it for 8 hours. A retry
    # returns the original `updateId` before `lockToken` is checked.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The concurrency token that you read from GetLink. If the link changed
    # since that read, by any operation, the call fails with
    # ConflictException.
    member lock_token : ::String, "lockToken", required: true

    # **Required.**
    # The link's flows, replacing the current ones. An empty list removes
    # every flow.
    member flows : ::Array(AWS::RTBFabric::Flow), "flows", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutLinkFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The link's status. A successful call returns PENDING_UPDATE, and the
    # link serves its prior flows until the change completes.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The ID of the update this call started.
    member update_id : ::String, "updateId", required: true

    define_shape_methods
  end

  # A key-value pair for query string matching in a routing rule condition.
  class QueryStringKeyValuePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the query string parameter to match. Must contain only RFC
    # 3986 unreserved characters.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the query string parameter to match. Must contain only
    # RFC 3986 unreserved characters.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Describes the parameters of a rate limit.
  class RateLimiterModuleParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The transactions per second rate limit.
    member tps : ::Float32, "tps", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class RejectLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    define_shape_methods
  end

  class RejectLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the peer gateway.
    member peer_gateway_id : ::String, "peerGatewayId", required: true

    # **Required.**
    # The status of the link.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The timestamp of when the link was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of when the link was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # The direction of the link.
    member direction : (AWS::RTBFabric::LinkDirection | ::String), "direction", converter: AWS::RTBFabric::Converters::LinkDirection

    # The configuration of flow modules.
    member flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "flowModules"

    # The configuration of pending flow modules.
    member pending_flow_modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "pendingFlowModules"

    # Attributes of the link.
    member attributes : AWS::RTBFabric::LinkAttributes, "attributes"

    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The connectivity type of the link.
    member connectivity_type : (AWS::RTBFabric::ConnectivityType | ::String), "connectivityType", converter: AWS::RTBFabric::Converters::ConnectivityType

    # The causes of the failure, such as a deleted subnet. Present only when
    # the resource has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::RequesterGatewayStatus, RequesterGatewayStatus,
    {PendingCreation, "PENDING_CREATION", ""},
    {Active, "ACTIVE", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {Deleted, "DELETED", ""},
    {Error, "ERROR", ""},
    {PendingUpdate, "PENDING_UPDATE", ""},
    {Isolated, "ISOLATED", ""},
    {PendingIsolation, "PENDING_ISOLATION", ""},
    {PendingRestoration, "PENDING_RESTORATION", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed because the resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ResponderErrorMaskingAction, ResponderErrorMaskingAction,
    {NoBid, "NO_BID", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # Describes the masking for HTTP error codes.
  class ResponderErrorMaskingForHttpCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTP error code.
    member http_code : ::String, "httpCode", required: true

    # **Required.**
    # The action for the error..
    member action : (AWS::RTBFabric::ResponderErrorMaskingAction | ::String), "action", converter: AWS::RTBFabric::Converters::ResponderErrorMaskingAction, required: true

    # **Required.**
    # The error log type.
    member logging_types : ::Array((AWS::RTBFabric::ResponderErrorMaskingLoggingType | ::String)), "loggingTypes", converter: ::JSON::ArrayConverter(AWS::RTBFabric::Converters::ResponderErrorMaskingLoggingType), required: true

    # The percentage of response logging.
    member response_logging_percentage : ::Float32, "responseLoggingPercentage", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ResponderErrorMaskingLoggingType, ResponderErrorMaskingLoggingType,
    {None, "NONE", ""},
    {Metric, "METRIC", ""},
    {Response, "RESPONSE", ""},
  )

  # A requested responder gateway configuration.
  class ResponderGatewayConfigParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The networking port.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The networking protocol.
    member protocol : (AWS::RTBFabric::Protocol | ::String), "protocol", converter: AWS::RTBFabric::Converters::Protocol, required: true

    # The gateway's description.
    member description : ::String, "description"

    # The gateway's client routing policy.
    member client_routing_policy : (AWS::RTBFabric::ClientRoutingPolicy | ::String), "clientRoutingPolicy", converter: AWS::RTBFabric::Converters::ClientRoutingPolicy

    # The gateway's domain name.
    member domain_name : ::String, "domainName"

    member listener_config : AWS::RTBFabric::ListenerConfig, "listenerConfig"

    member trust_store_configuration : AWS::RTBFabric::TrustStoreConfiguration, "trustStoreConfiguration"

    member managed_endpoint_configuration : AWS::RTBFabric::ManagedEndpointConfiguration::Type, "managedEndpointConfiguration", converter: AWS::RTBFabric::ManagedEndpointConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " port="
      @port.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", client_routing_policy="
      @client_routing_policy.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", listener_config="
      @listener_config.inspect(io)
      io << ", trust_store_configuration="
      io << "[REDACTED]"
      io << ", managed_endpoint_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::ResponderGatewayStatus, ResponderGatewayStatus,
    {PendingCreation, "PENDING_CREATION", ""},
    {Active, "ACTIVE", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {Deleted, "DELETED", ""},
    {Error, "ERROR", ""},
    {PendingUpdate, "PENDING_UPDATE", ""},
    {Isolated, "ISOLATED", ""},
    {PendingIsolation, "PENDING_ISOLATION", ""},
    {PendingRestoration, "PENDING_RESTORATION", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # A requested routing rule.
  class RoutingRuleParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member priority : ::Int32, "priority", required: true

    # **Required.**
    member conditions : AWS::RTBFabric::RuleCondition, "conditions", required: true

    define_shape_methods
  end

  # The routing rule an update targeted.
  class RoutingRuleTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the rule's link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    member rule_id : ::String, "ruleId", required: true

    define_shape_methods
  end

  # The conditions for a routing rule. All specified fields must match for
  # the rule to apply (AND logic). At least one condition field must be set.
  class RuleCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The exact host header value to match.
    member host_header : ::String, "hostHeader"

    # A wildcard pattern for host header matching (for example,
    # `*.example.com`).
    member host_header_wildcard : ::String, "hostHeaderWildcard"

    # The path prefix to match. The request path must start with this value.
    # Must start with `/`.
    member path_prefix : ::String, "pathPrefix"

    # The exact path to match. Must start with `/`.
    member path_exact : ::String, "pathExact"

    # A query string key-value pair that must be present and match exactly.
    member query_string_equals : AWS::RTBFabric::QueryStringKeyValuePair, "queryStringEquals"

    # A query string key that must be present in the request (any value is
    # accepted).
    member query_string_exists : ::String, "queryStringExists"

    define_shape_methods
  end

  # Status of a routing rule
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::RuleStatus, RuleStatus,
    {CreationInProgress, "CREATION_IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {DeletionInProgress, "DELETION_IN_PROGRESS", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Modules that run one after another, each on the previous module's
  # output.
  class SequentialPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # In execution order.
    member modules : ::Array(AWS::RTBFabric::FlowModule), "modules", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed because you exceeded a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Specifies whether your access to the module is current.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::SubscriptionStatus, SubscriptionStatus,
    {Active, "ACTIVE", "The access is current, and you can attach the module's versions."},
    {Expired, "EXPIRED", "The subscription or share ended. The module is still listed, but its\nversions can't be attached."},
  )

  # Indicates the type of access that you have to a module, such as a
  # subscription, a private share, or a built-in.
  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::SubscriptionType, SubscriptionType,
    {Marketplace, "MARKETPLACE", "The access is through an AWS Marketplace subscription."},
    {Private, "PRIVATE", "The module is your own, or a vendor shares it with you privately."},
    {AwsBuiltIn, "AWS_BUILT_IN", "The module is an AWS built-in, available to everyone."},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Describes the configuration of a trust store.
  class TrustStoreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate authority certificate.
    member certificate_authority_certificates : ::Array(::String), "certificateAuthorityCertificates", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_authority_certificates="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the key-value pairs for the tag or tags you want to remove
    # from the specified resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An accepted configuration change and its status.
  class Update
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the update.
    member update_id : ::String, "updateId", required: true

    # **Required.**
    # The type of change.
    member type_ : (AWS::RTBFabric::UpdateType | ::String), "type", converter: AWS::RTBFabric::Converters::UpdateType, required: true

    # **Required.**
    # The status of the update.
    member status : (AWS::RTBFabric::UpdateStatus | ::String), "status", converter: AWS::RTBFabric::Converters::UpdateStatus, required: true

    # **Required.**
    # The resource that the update targeted.
    member target : AWS::RTBFabric::UpdateTarget::Type, "target", converter: AWS::RTBFabric::UpdateTarget, required: true

    # **Required.**
    # The timestamp of when the update was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The changes that the update requested.
    member parameters : AWS::RTBFabric::UpdateParameters::Type, "parameters", converter: AWS::RTBFabric::UpdateParameters

    # The causes of the failure. Present only when the update has failed.
    member error_details : ::Array(AWS::RTBFabric::ErrorDetail), "errorDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " update_id="
      @update_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", error_details="
      @error_details.inspect(io)
      io << ">"
    end
  end

  class UpdateLinkModuleFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # **Required.**
    # The configuration of a module.
    member modules : ::Array(AWS::RTBFabric::ModuleConfiguration), "modules", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateLinkModuleFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The ID of the update this call started.
    member update_id : ::String, "updateId", required: true

    define_shape_methods
  end

  class UpdateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # Settings for the application logs.
    member log_settings : AWS::RTBFabric::LinkLogSettings, "logSettings"

    # The timeout value in milliseconds.
    member timeout_in_millis : ::Int64, "timeoutInMillis"

    # A unique, case-sensitive identifier for the request. The SDK generates
    # one when you don't.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::LinkStatus | ::String), "status", converter: AWS::RTBFabric::Converters::LinkStatus, required: true

    # **Required.**
    # The ID of the update this call started.
    member update_id : ::String, "updateId", required: true

    define_shape_methods
  end

  class UpdateLinkRoutingRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # **Required.**
    # The unique identifier of the link.
    member link_id : ::String, "linkId", ignore_serialize: true, required: true, http: {location: :label, wire: "linkId"}

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleId"}

    # **Required.**
    # The updated priority of the routing rule. Lower numbers are evaluated
    # first. Valid values are 1 to 1000. Priority must be unique among
    # non-deleted rules within a link.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The updated conditions for the routing rule. All specified fields must
    # match for the rule to apply. At least one condition field must be set.
    member conditions : AWS::RTBFabric::RuleCondition, "conditions", required: true

    # A unique, case-sensitive identifier for the request. The SDK generates
    # one when you don't.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateLinkRoutingRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the routing rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The status of the routing rule.
    member status : (AWS::RTBFabric::RuleStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RuleStatus, required: true

    # **Required.**
    # The timestamp of when the routing rule was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ID of the update this call started.
    member update_id : ::String, "updateId", required: true

    define_shape_methods
  end

  # What an update requested.
  module UpdateParameters
    module Readers
      define_variant_readers(
        {as_responder_gateway_config, Variants::ResponderGatewayConfig, AWS::RTBFabric::ResponderGatewayConfigParameters},
        {as_link_config, Variants::LinkConfig, AWS::RTBFabric::LinkConfigParameters},
        {as_link_flow, Variants::LinkFlow, AWS::RTBFabric::LinkFlowParameters::Type},
        {as_routing_rule, Variants::RoutingRule, AWS::RTBFabric::RoutingRuleParameters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The requested responder gateway configuration.
      class ResponderGatewayConfig
        getter value : AWS::RTBFabric::ResponderGatewayConfigParameters

        def initialize(@value : AWS::RTBFabric::ResponderGatewayConfigParameters)
        end

        include Readers
        override_variant_reader(as_responder_gateway_config, AWS::RTBFabric::ResponderGatewayConfigParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::ResponderGatewayConfigParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The requested link configuration.
      class LinkConfig
        getter value : AWS::RTBFabric::LinkConfigParameters

        def initialize(@value : AWS::RTBFabric::LinkConfigParameters)
        end

        include Readers
        override_variant_reader(as_link_config, AWS::RTBFabric::LinkConfigParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::LinkConfigParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The requested link flow.
      class LinkFlow
        getter value : AWS::RTBFabric::LinkFlowParameters::Type

        def initialize(@value : AWS::RTBFabric::LinkFlowParameters::Type)
        end

        include Readers
        override_variant_reader(as_link_flow, AWS::RTBFabric::LinkFlowParameters::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::LinkFlowParameters.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::RTBFabric::LinkFlowParameters.to_json(value, json)
        end
      end

      # The requested routing rule.
      class RoutingRule
        getter value : AWS::RTBFabric::RoutingRuleParameters

        def initialize(@value : AWS::RTBFabric::RoutingRuleParameters)
        end

        include Readers
        override_variant_reader(as_routing_rule, AWS::RTBFabric::RoutingRuleParameters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::RoutingRuleParameters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ResponderGatewayConfig | Variants::LinkConfig | Variants::LinkFlow | Variants::RoutingRule | Unknown

    define_variant_factories(
      {responder_gateway_config, ResponderGatewayConfig, AWS::RTBFabric::ResponderGatewayConfigParameters},
      {link_config, LinkConfig, AWS::RTBFabric::LinkConfigParameters},
      {link_flow, LinkFlow, AWS::RTBFabric::LinkFlowParameters::Type},
      {routing_rule, RoutingRule, AWS::RTBFabric::RoutingRuleParameters},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "responderGatewayConfig" then Variants::ResponderGatewayConfig.new(pull)
                 when "linkConfig"             then Variants::LinkConfig.new(pull)
                 when "linkFlow"               then Variants::LinkFlow.new(pull)
                 when "routingRule"            then Variants::RoutingRule.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateParameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateParameters",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ResponderGatewayConfig then "responderGatewayConfig"
              in Variants::LinkConfig             then "linkConfig"
              in Variants::LinkFlow               then "linkFlow"
              in Variants::RoutingRule            then "routingRule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RTBFabric::UpdateParameters::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RTBFabric::UpdateParameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RTBFabric::UpdateParameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RTBFabric::UpdateParameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RTBFabric::UpdateParameters.to_json(__v, json) } }
        end
      end
    end
  end

  class UpdateRequesterGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # An optional description for the requester gateway.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateRequesterGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::RequesterGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::RequesterGatewayStatus, required: true

    define_shape_methods
  end

  class UpdateResponderGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Domain name for the responder gateway. This operation does not change
    # the domain name of an existing gateway. To use a different domain
    # name, delete the gateway and create a new one.
    member domain_name : ::String, "domainName"

    # **Required.**
    # Networking port to use. This operation does not change the port of an
    # existing gateway. To use a different port, delete the gateway and
    # create a new one.
    member port : ::Int32, "port", required: true

    # **Required.**
    # Networking protocol to use. This operation does not change the
    # protocol of an existing gateway. To use a different protocol, delete
    # the gateway and create a new one.
    member protocol : (AWS::RTBFabric::Protocol | ::String), "protocol", converter: AWS::RTBFabric::Converters::Protocol, required: true

    # The listener configuration for the responder gateway.
    member listener_config : AWS::RTBFabric::ListenerConfig, "listenerConfig"

    # The configuration of the trust store.
    member trust_store_configuration : AWS::RTBFabric::TrustStoreConfiguration, "trustStoreConfiguration"

    # The configuration for the managed endpoint.
    member managed_endpoint_configuration : AWS::RTBFabric::ManagedEndpointConfiguration::Type, "managedEndpointConfiguration", converter: AWS::RTBFabric::ManagedEndpointConfiguration

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `clientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "gatewayId"}

    # An optional description for the responder gateway.
    member description : ::String, "description"

    # The client routing policy of the gateway. This policy controls which
    # Availability Zones RTB Fabric uses to reach the gateway for the
    # requester gateways that send traffic to it. Valid values are the
    # following:
    #
    # - `AVAILABILITY_ZONE_AFFINITY`: RTB Fabric routes each requester's
    #   traffic to gateway capacity in the requester's own Availability Zone
    #   when the gateway has capacity available there. Otherwise, RTB Fabric
    #   routes the traffic to gateway capacity in the other Availability
    #   Zones of the gateway.
    # - `ANY_AVAILABILITY_ZONE`: RTB Fabric routes each requester's traffic
    #   to gateway capacity in every Availability Zone that the subnets of
    #   the gateway span. The Availability Zone that the requester is in
    #   does not change this.
    #
    # If you don't specify a value, the gateway keeps its current client
    # routing policy. Changing the policy sets the gateway status to
    # `PENDING_UPDATE` until the change is complete. RTB Fabric does not
    # support partial Availability Zone affinity, so
    # `PARTIAL_AVAILABILITY_ZONE_AFFINITY` is not a valid value. For more
    # information, see [Configuring Availability Zone
    # affinity](https://docs.aws.amazon.com/rtb-fabric/latest/userguide/working-with-responder-gateways.html#configuring-availability-zone-affinity)
    # in the *Amazon Web Services RTB Fabric User Guide*.
    member client_routing_policy : (AWS::RTBFabric::ClientRoutingPolicy | ::String), "clientRoutingPolicy", converter: AWS::RTBFabric::Converters::ClientRoutingPolicy

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", port="
      @port.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", listener_config="
      @listener_config.inspect(io)
      io << ", trust_store_configuration="
      io << "[REDACTED]"
      io << ", managed_endpoint_configuration="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", gateway_id="
      @gateway_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", client_routing_policy="
      @client_routing_policy.inspect(io)
      io << ">"
    end
  end

  class UpdateResponderGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the gateway.
    member gateway_id : ::String, "gatewayId", required: true

    # **Required.**
    # The status of the request.
    member status : (AWS::RTBFabric::ResponderGatewayStatus | ::String), "status", converter: AWS::RTBFabric::Converters::ResponderGatewayStatus, required: true

    # The client routing policy of the gateway. If the operation changed
    # this policy, the gateway uses the new policy after its status returns
    # to `ACTIVE`. For more information, see [Configuring Availability Zone
    # affinity](https://docs.aws.amazon.com/rtb-fabric/latest/userguide/working-with-responder-gateways.html#configuring-availability-zone-affinity)
    # in the *Amazon Web Services RTB Fabric User Guide*.
    member client_routing_policy : (AWS::RTBFabric::ClientRoutingPolicy | ::String), "clientRoutingPolicy", converter: AWS::RTBFabric::Converters::ClientRoutingPolicy

    # **Required.**
    # The ID of the update this call started.
    member update_id : ::String, "updateId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::UpdateStatus, UpdateStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of an update.
  class UpdateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the update.
    member update_id : ::String, "updateId", required: true

    # **Required.**
    # The type of change.
    member type_ : (AWS::RTBFabric::UpdateType | ::String), "type", converter: AWS::RTBFabric::Converters::UpdateType, required: true

    # **Required.**
    # The status of the update.
    member status : (AWS::RTBFabric::UpdateStatus | ::String), "status", converter: AWS::RTBFabric::Converters::UpdateStatus, required: true

    # **Required.**
    # The timestamp of when the update was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # What an update targeted.
  module UpdateTarget
    module Readers
      define_variant_readers(
        {as_link, Variants::Link, AWS::RTBFabric::LinkTarget},
        {as_routing_rule, Variants::RoutingRule, AWS::RTBFabric::RoutingRuleTarget},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The gateway itself.
      class Gateway
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # A link on the gateway.
      class Link
        getter value : AWS::RTBFabric::LinkTarget

        def initialize(@value : AWS::RTBFabric::LinkTarget)
        end

        include Readers
        override_variant_reader(as_link, AWS::RTBFabric::LinkTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::LinkTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A routing rule on one of the gateway's links.
      class RoutingRule
        getter value : AWS::RTBFabric::RoutingRuleTarget

        def initialize(@value : AWS::RTBFabric::RoutingRuleTarget)
        end

        include Readers
        override_variant_reader(as_routing_rule, AWS::RTBFabric::RoutingRuleTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RTBFabric::RoutingRuleTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Gateway | Variants::Link | Variants::RoutingRule | Unknown

    define_variant_factories(
      {gateway, Gateway, ::Nil},
      {link, Link, AWS::RTBFabric::LinkTarget},
      {routing_rule, RoutingRule, AWS::RTBFabric::RoutingRuleTarget},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "gateway"     then Variants::Gateway.new(pull)
                 when "link"        then Variants::Link.new(pull)
                 when "routingRule" then Variants::RoutingRule.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateTarget",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Gateway     then "gateway"
              in Variants::Link        then "link"
              in Variants::RoutingRule then "routingRule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RTBFabric::UpdateTarget::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RTBFabric::UpdateTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RTBFabric::UpdateTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RTBFabric::UpdateTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RTBFabric::UpdateTarget.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RTBFabric::UpdateType, UpdateType,
    {GatewayConfigUpdate, "GATEWAY_CONFIG_UPDATE", ""},
    {LinkConfigUpdate, "LINK_CONFIG_UPDATE", ""},
    {LinkFlowUpdate, "LINK_FLOW_UPDATE", ""},
    {RoutingRuleUpdate, "ROUTING_RULE_UPDATE", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed because it fails satisfy the
  # constraints specified by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
