require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceDiscovery
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this operation. For the
  # permissions that each operation requires, see [Access control for the
  # AWS Marketplace Discovery
  # API](https://docs.aws.amazon.com/marketplace/latest/developerguide/discovery-api-access-control.html)
  # in the *AWS Marketplace Developer Guide*.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains supported Amazon EBS volume information for an AMI fulfillment
  # option.
  class AmazonMachineImageEbsVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The supported Amazon EBS volume types.
    member volume_types : ::Array(::String), "volumeTypes", required: true

    # The total number of provisioned input/output operations per second
    # (IOPS) that the volume supports.
    member iops : ::Int32, "iops"

    define_shape_methods
  end

  # Describes an Amazon Machine Image (AMI) fulfillment option, including
  # version details, supported operating systems, and recommended instance
  # types.
  class AmazonMachineImageFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The display name of the fulfillment option version.
    member fulfillment_option_name : ::String, "fulfillmentOptionName", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # **Required.**
    # The operating systems supported by this AMI.
    member operating_systems : ::Array(AWS::MarketplaceDiscovery::AmazonMachineImageOperatingSystem), "operatingSystems", required: true

    # **Required.**
    # The architecture of the AMI, such as `x86_64`.
    member architecture : ::String, "architecture", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # The recommended instance types for running this AMI.
    member recommendation : AWS::MarketplaceDiscovery::AmazonMachineImageRecommendation, "recommendation"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # Instructions on how to deploy and use this fulfillment option.
    member usage_instructions : ::String, "usageInstructions"

    # The date and time when the AMI became available for fulfillment.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The URL pattern for accessing the product when an instance is running.
    member access_url_template : ::String, "accessUrlTemplate"

    # The alias of the AMI associated with this fulfillment option.
    member ami_alias : ::String, "amiAlias"

    # The supported Amazon Elastic Block Store (Amazon EBS) volume
    # configuration for the AMI.
    member ebs_volume : AWS::MarketplaceDiscovery::AmazonMachineImageEbsVolume, "ebsVolume"

    # A short description of the fulfillment option.
    member short_description : ::String, "shortDescription"

    define_shape_methods
  end

  # Describes an operating system that an AMI fulfillment option supports.
  class AmazonMachineImageOperatingSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operating system family, such as Linux or Windows.
    member operating_system_family_name : ::String, "operatingSystemFamilyName", required: true

    # **Required.**
    # The specific operating system name, such as Amazon Linux 2 or Windows
    # Server 2022.
    member operating_system_name : ::String, "operatingSystemName", required: true

    # The version of the operating system.
    member operating_system_version : ::String, "operatingSystemVersion"

    define_shape_methods
  end

  # The recommended instance types for running an AMI fulfillment option.
  class AmazonMachineImageRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommended Amazon Elastic Compute Cloud (Amazon EC2) instance
    # type for this AMI.
    member instance_type : ::String, "instanceType", required: true

    # The recommended security group configurations for this AMI.
    member security_groups : ::Array(AWS::MarketplaceDiscovery::AmazonMachineImageSecurityGroup), "securityGroups"

    define_shape_methods
  end

  # Contains a recommended security group configuration for an AMI
  # fulfillment option.
  class AmazonMachineImageSecurityGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IP protocol name, such as `tcp`.
    member protocol : ::String, "protocol", required: true

    # **Required.**
    # The start of the port range.
    member from_port : ::Int32, "fromPort", required: true

    # **Required.**
    # The end of the port range.
    member to_port : ::Int32, "toPort", required: true

    # **Required.**
    # The IP address ranges in Classless Inter-Domain Routing (CIDR) format.
    member cidr_ip_addresses : ::Array(::String), "cidrIpAddresses", required: true

    define_shape_methods
  end

  # Describes one way that you can access the endpoints of an API fulfillment
  # option: by registering with the seller, or by paying per request.
  module ApiAccessConfiguration
    module Readers
      define_variant_readers(
        {as_registration_with_seller, Variants::RegistrationWithSeller, AWS::MarketplaceDiscovery::ApiRegistrationWithSellerConfiguration},
        {as_agentic_commerce, Variants::AgenticCommerce, AWS::MarketplaceDiscovery::ApiAgenticCommerceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # You register with the seller and call the endpoints with credentials
      # that the seller issues.
      class RegistrationWithSeller
        getter value : AWS::MarketplaceDiscovery::ApiRegistrationWithSellerConfiguration

        def initialize(@value : AWS::MarketplaceDiscovery::ApiRegistrationWithSellerConfiguration)
        end

        include Readers
        override_variant_reader(as_registration_with_seller, AWS::MarketplaceDiscovery::ApiRegistrationWithSellerConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ApiRegistrationWithSellerConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Your agent pays for each request through a supported payment protocol.
      # You don't register with the seller or use credentials that the seller
      # issues.
      class AgenticCommerce
        getter value : AWS::MarketplaceDiscovery::ApiAgenticCommerceConfiguration

        def initialize(@value : AWS::MarketplaceDiscovery::ApiAgenticCommerceConfiguration)
        end

        include Readers
        override_variant_reader(as_agentic_commerce, AWS::MarketplaceDiscovery::ApiAgenticCommerceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ApiAgenticCommerceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RegistrationWithSeller | Variants::AgenticCommerce | Unknown

    define_variant_factories(
      {registration_with_seller, RegistrationWithSeller, AWS::MarketplaceDiscovery::ApiRegistrationWithSellerConfiguration},
      {agentic_commerce, AgenticCommerce, AWS::MarketplaceDiscovery::ApiAgenticCommerceConfiguration},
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
                 when "registrationWithSeller" then Variants::RegistrationWithSeller.new(pull)
                 when "agenticCommerce"        then Variants::AgenticCommerce.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApiAccessConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApiAccessConfiguration",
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
              in Variants::RegistrationWithSeller then "registrationWithSeller"
              in Variants::AgenticCommerce        then "agenticCommerce"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::ApiAccessConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::ApiAccessConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::ApiAccessConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::ApiAccessConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::ApiAccessConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes how your agent interacts with the endpoints of this
  # fulfillment option.
  class ApiAgenticCommerceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payment protocols that the endpoints of this fulfillment option
    # accept.
    member payment_protocols : ::Array((AWS::MarketplaceDiscovery::ApiPaymentProtocol | ::String)), "paymentProtocols", converter: ::JSON::ArrayConverter(AWS::MarketplaceDiscovery::Converters::ApiPaymentProtocol), required: true

    # **Required.**
    # The public key that verifies the seller's signed payment quotes.
    member public_key_source : AWS::MarketplaceDiscovery::ApiPublicKeySource::Type, "publicKeySource", converter: AWS::MarketplaceDiscovery::ApiPublicKeySource, required: true

    define_shape_methods
  end

  # The type of authorization supported by an API endpoint.
  #
  # API_KEY
  #
  # API key-based authorization.
  #
  # OAUTH2
  #
  # OAuth 2.0-based authorization.
  #
  # PAYMENT_TOKEN
  #
  # Payment token-based authorization for transactions that AI agents
  # initiate.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ApiAuthorizationType, ApiAuthorizationType,
    {ApiKey, "API_KEY", ""},
    {Oauth2, "OAUTH2", ""},
    {PaymentToken, "PAYMENT_TOKEN", ""},
  )

  # Contains information about an endpoint through which you access an API
  # fulfillment option, including its URL, authorization types, integration
  # protocols, and schemas.
  class ApiEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of this endpoint.
    member name : ::String, "name"

    # The behavior of this endpoint, which determines whether the URL is
    # static or contains placeholder variables.
    member endpoint_type : (AWS::MarketplaceDiscovery::ApiEndpointType | ::String), "endpointType", converter: AWS::MarketplaceDiscovery::Converters::ApiEndpointType

    # The URL of this endpoint. It can include Request for Comments (RFC)
    # 6570 Level 1 placeholders when `endpointType` is `DYNAMIC`.
    member endpoint_url : ::String, "endpointUrl"

    # A description of this endpoint.
    member description : ::String, "description"

    # The authorization types supported by this endpoint.
    member authorization_types : ::Array((AWS::MarketplaceDiscovery::ApiAuthorizationType | ::String)), "authorizationTypes", converter: ::JSON::ArrayConverter(AWS::MarketplaceDiscovery::Converters::ApiAuthorizationType)

    # The integration protocols supported by this endpoint.
    member integration_protocols : ::Array(AWS::MarketplaceDiscovery::ApiIntegrationProtocol), "integrationProtocols"

    # The schemas describing this endpoint.
    member schemas : ::Array(AWS::MarketplaceDiscovery::ApiEndpointSchema), "schemas"

    # The parameters that define placeholder variables in a dynamic endpoint
    # URL. Required when `endpointType` is `DYNAMIC`.
    member endpoint_url_parameters : ::Array(AWS::MarketplaceDiscovery::ApiEndpointUrlParameter), "endpointUrlParameters"

    # A seller-provided, free-form description of the estimated cost of a
    # request to this endpoint.
    member estimated_cost_description : ::String, "estimatedCostDescription"

    define_shape_methods
  end

  # Contains information about a schema, such as its type and URL, that
  # describes the shape of data exchanged with an endpoint.
  class ApiEndpointSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema type.
    member endpoint_schema_type : (AWS::MarketplaceDiscovery::ApiEndpointSchemaType | ::String), "endpointSchemaType", converter: AWS::MarketplaceDiscovery::Converters::ApiEndpointSchemaType, required: true

    # **Required.**
    # The URL of the schema.
    member schema_url : ::String, "schemaUrl", required: true

    define_shape_methods
  end

  # The type of endpoint schema.
  #
  # OPEN_API
  #
  # An OpenAPI specification.
  #
  # SMITHY_AST
  #
  # A Smithy AST specification.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ApiEndpointSchemaType, ApiEndpointSchemaType,
    {OpenApi, "OPEN_API", ""},
    {SmithyAst, "SMITHY_AST", ""},
  )

  # Contains the type of behavior for an endpoint URL, indicating whether
  # the URL is a static literal value or contains dynamic placeholder
  # variables.
  #
  # DYNAMIC
  #
  # The endpoint URL contains RFC 6570 placeholders that the service
  # resolves at fulfillment time.
  #
  # STATIC
  #
  # The endpoint URL is a literal URL used directly.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ApiEndpointType, ApiEndpointType,
    {Static, "STATIC", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  # A parameter that defines a placeholder variable in a dynamic endpoint
  # URL.
  class ApiEndpointUrlParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter. Must match a placeholder in the endpoint
    # URL.
    member name : ::String, "name", required: true

    # A human-readable description of the parameter.
    member description : ::String, "description"

    # The default value for the parameter if you do not provide one.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  # Describes an API-based fulfillment option, where you access the product
  # through an API integration.
  class ApiFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # **Required.**
    # The AWS services supported by this API integration.
    member aws_supported_services : ::Array(AWS::MarketplaceDiscovery::AwsSupportedService), "awsSupportedServices", required: true

    # **Required.**
    # The endpoints for this API fulfillment option.
    member endpoints : ::Array(AWS::MarketplaceDiscovery::ApiEndpoint), "endpoints", default: ::Array(AWS::MarketplaceDiscovery::ApiEndpoint).new, required: true

    # **Required.**
    # The ways that you can access this fulfillment option.
    member access_models : ::Array(AWS::MarketplaceDiscovery::ApiAccessConfiguration::Type), "accessModels", default: ::Array(AWS::MarketplaceDiscovery::ApiAccessConfiguration::Type).new, converter: AWS::MarketplaceDiscovery::ApiAccessConfiguration::JSONArrayConverter, required: true

    # Instructions on how to integrate with and use this API.
    member usage_instructions : ::String, "usageInstructions"

    # The date and time when the fulfillment option became available.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of API, such as an agent, an MCP server, or a knowledge base.
    member api_type : (AWS::MarketplaceDiscovery::ApiType | ::String), "apiType", converter: AWS::MarketplaceDiscovery::Converters::ApiType

    # Specifies whether the fulfillment option supports Quick Launch.
    member quick_launch : (AWS::MarketplaceDiscovery::ApiQuickLaunchStatus | ::String), "quickLaunch", converter: AWS::MarketplaceDiscovery::Converters::ApiQuickLaunchStatus

    define_shape_methods
  end

  # An integration protocol supported by an endpoint.
  class ApiIntegrationProtocol
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protocol type.
    member integration_protocol_type : (AWS::MarketplaceDiscovery::ApiIntegrationProtocolType | ::String), "integrationProtocolType", converter: AWS::MarketplaceDiscovery::Converters::ApiIntegrationProtocolType, required: true

    # **Required.**
    # The instructions for using this protocol with the endpoint.
    member usage_instructions : ::String, "usageInstructions", required: true

    define_shape_methods
  end

  # The type of integration protocol.
  #
  # A2A
  #
  # Agent-to-Agent protocol.
  #
  # MCP
  #
  # Model Context Protocol.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ApiIntegrationProtocolType, ApiIntegrationProtocolType,
    {A2A, "A2A", ""},
    {Mcp, "MCP", ""},
  )

  # Describes a JSON Web Key Set (JWKS) that the seller hosts to publish the
  # public key for its signed payment quotes.
  class ApiJwksKeySource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTPS URL of the seller's JSON Web Key Set.
    member jwks_uri : ::String, "jwksUri", required: true

    define_shape_methods
  end

  # Describes an AWS KMS key in the seller's AWS account that signs the
  # seller's payment quotes.
  class ApiKmsKeySource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the AWS KMS alias that identifies the seller's signing key.
    member alias_arn : ::String, "aliasArn", required: true

    # **Required.**
    # The ARN of the IAM role in the seller's AWS account.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # A payment protocol that an agentic commerce fulfillment option accepts.
  #
  # X402
  #
  # The x402 protocol.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ApiPaymentProtocol, ApiPaymentProtocol,
    {X402, "X402", ""},
  )

  # Identifies the seller's public key that verifies the seller's signed
  # payment quotes.
  module ApiPublicKeySource
    module Readers
      define_variant_readers(
        {as_jwks_key_source, Variants::JwksKeySource, AWS::MarketplaceDiscovery::ApiJwksKeySource},
        {as_kms_key_source, Variants::KmsKeySource, AWS::MarketplaceDiscovery::ApiKmsKeySource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The public key is published in a JSON Web Key Set (JWKS) that the
      # seller hosts.
      class JwksKeySource
        getter value : AWS::MarketplaceDiscovery::ApiJwksKeySource

        def initialize(@value : AWS::MarketplaceDiscovery::ApiJwksKeySource)
        end

        include Readers
        override_variant_reader(as_jwks_key_source, AWS::MarketplaceDiscovery::ApiJwksKeySource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ApiJwksKeySource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The key pair is held in AWS Key Management Service (AWS KMS) in the
      # seller's AWS account.
      class KmsKeySource
        getter value : AWS::MarketplaceDiscovery::ApiKmsKeySource

        def initialize(@value : AWS::MarketplaceDiscovery::ApiKmsKeySource)
        end

        include Readers
        override_variant_reader(as_kms_key_source, AWS::MarketplaceDiscovery::ApiKmsKeySource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ApiKmsKeySource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::JwksKeySource | Variants::KmsKeySource | Unknown

    define_variant_factories(
      {jwks_key_source, JwksKeySource, AWS::MarketplaceDiscovery::ApiJwksKeySource},
      {kms_key_source, KmsKeySource, AWS::MarketplaceDiscovery::ApiKmsKeySource},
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
                 when "jwksKeySource" then Variants::JwksKeySource.new(pull)
                 when "kmsKeySource"  then Variants::KmsKeySource.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApiPublicKeySource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApiPublicKeySource",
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
              in Variants::JwksKeySource then "jwksKeySource"
              in Variants::KmsKeySource  then "kmsKeySource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::ApiPublicKeySource::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::ApiPublicKeySource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::ApiPublicKeySource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::ApiPublicKeySource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::ApiPublicKeySource.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies whether an API fulfillment option supports Quick Launch.
  #
  # DISABLED
  #
  # The Quick Launch experience is disabled.
  #
  # ENABLED
  #
  # The Quick Launch experience is enabled.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ApiQuickLaunchStatus, ApiQuickLaunchStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Describes how you register with the seller to access the endpoints of an
  # API fulfillment option.
  class ApiRegistrationWithSellerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the seller's software registration landing page.
    member fulfillment_url : ::String, "fulfillmentUrl", required: true

    define_shape_methods
  end

  # The type of an API fulfillment option.
  #
  # AGENT
  #
  # An API-based agent.
  #
  # GUARDRAIL
  #
  # An API-based guardrail.
  #
  # KNOWLEDGE_BASE
  #
  # An API-based knowledge base.
  #
  # MCP_SERVER
  #
  # An API-based Model Context Protocol (MCP) server.
  #
  # OTHER
  #
  # An API type that is not one of the defined values.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ApiType, ApiType,
    {Agent, "AGENT", ""},
    {Guardrail, "GUARDRAIL", ""},
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {McpServer, "MCP_SERVER", ""},
    {Other, "OTHER", ""},
  )

  # Describes an AWS service supported by a fulfillment option.
  class AwsSupportedService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable identifier of the supported service.
    member supported_service_type : ::String, "supportedServiceType", required: true

    # **Required.**
    # The human-readable name of the supported service.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # A description of the supported service.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  # Describes an AWS VPC SSE Connect fulfillment option.
  class AwsVpcSseConnectFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # Instructions on how to access and use this fulfillment option.
    member usage_instructions : ::String, "usageInstructions"

    # The URL where you complete fulfillment of the product after you
    # subscribe.
    member fulfillment_url : ::String, "fulfillmentUrl"

    define_shape_methods
  end

  # A failure for one ID requested in a batch operation. Match each error to
  # its request entry by `identifier`, not by position in the list.
  class BatchGetError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID from the request entry that failed.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The category of the failure.
    member code : (AWS::MarketplaceDiscovery::BatchGetErrorCode | ::String), "code", converter: AWS::MarketplaceDiscovery::Converters::BatchGetErrorCode, required: true

    # **Required.**
    # A human-readable description of the failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The category of a failure for one ID in a batch operation.
  #
  # RESOURCE_NOT_FOUND
  #
  # The requested resource was not found. Don't retry the request for this
  # ID.
  #
  # INTERNAL_SERVICE_ERROR
  #
  # An internal error occurred for this ID while the rest of the request
  # succeeded. You can retry the request for this ID.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::BatchGetErrorCode, BatchGetErrorCode,
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
  )

  class BatchGetOfferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The offers to retrieve. Each entry contains an offer ID and its own
    # locale. Offer IDs must be unique within a request.
    member requests : ::Array(AWS::MarketplaceDiscovery::BatchGetOfferRequestEntry), "requests", required: true

    define_shape_methods
  end

  class BatchGetOfferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The offers that were found. Each item matches the `GetOffer` output
    # for that offer and includes its own locale.
    member offers : ::Array(AWS::MarketplaceDiscovery::GetOfferResult), "offers", required: true

    # **Required.**
    # Failures for individual offer IDs. The list is empty when every
    # requested offer was returned. Each requested offer ID appears either
    # in `offers` or in `errors`, never both.
    member errors : ::Array(AWS::MarketplaceDiscovery::BatchGetError), "errors", required: true

    define_shape_methods
  end

  # A request to retrieve one offer. It takes the same fields as the
  # `GetOffer` input.
  class BatchGetOfferRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the offer to retrieve.
    member offer_id : ::String, "offerId", required: true

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    define_shape_methods
  end

  class BatchGetProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The products to retrieve. Each entry contains a product ID and its own
    # locale. Product IDs must be unique within a request.
    member requests : ::Array(AWS::MarketplaceDiscovery::BatchGetProductRequestEntry), "requests", required: true

    define_shape_methods
  end

  class BatchGetProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The products that were found. Each item matches the `GetProduct`
    # output for that product and includes its own locale.
    member products : ::Array(AWS::MarketplaceDiscovery::GetProductResult), "products", required: true

    # **Required.**
    # Failures for individual product IDs. The list is empty when every
    # requested product was returned. Each requested product ID appears
    # either in `products` or in `errors`, never both.
    member errors : ::Array(AWS::MarketplaceDiscovery::BatchGetError), "errors", required: true

    define_shape_methods
  end

  # A request to retrieve one product. It takes the same fields as the
  # `GetProduct` input.
  class BatchGetProductRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the product to retrieve.
    member product_id : ::String, "productId", required: true

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::BillingPeriodType, BillingPeriodType,
    {Monthly, "Monthly", ""},
  )

  # Describes a Bring Your Own License (BYOL) pricing term. With this term,
  # you use your existing license for the product.
  class ByolPricingTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    define_shape_methods
  end

  # A summary of the case studies associated with a listing.
  class CaseStudiesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of case studies associated with the listing.
    member case_study_count : ::Int64, "caseStudyCount", required: true

    define_shape_methods
  end

  # A case study associated with a listing.
  class CaseStudy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the case study.
    member case_study_id : ::String, "caseStudyId", required: true

    # **Required.**
    # The case study name displayed to you.
    member case_study_name : ::String, "caseStudyName", required: true

    # **Required.**
    # A brief value proposition for the case study.
    member short_description : ::String, "shortDescription", required: true

    # The key implementation dates for the engagement.
    member engagement_dates : AWS::MarketplaceDiscovery::EngagementDates, "engagementDates"

    # The business challenge that the engagement addresses.
    member challenge : ::String, "challenge"

    # How the partner resolved the challenge.
    member resolution : ::String, "resolution"

    # The implementation approach used for the engagement.
    member implementation_approach : ::String, "implementationApproach"

    # The results and outcomes achieved by the engagement.
    member outcome : ::String, "outcome"

    # Resources related to the case study.
    member resources : ::Array(AWS::MarketplaceDiscovery::CaseStudyResource), "resources"

    define_shape_methods
  end

  # A resource that a case study cites, such as supporting documentation or
  # a web page.
  class CaseStudyResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the resource value.
    member content_type : (AWS::MarketplaceDiscovery::ResourceContentType | ::String), "contentType", converter: AWS::MarketplaceDiscovery::Converters::ResourceContentType, required: true

    # **Required.**
    # The resource value, such as a URL.
    member value : ::String, "value", required: true

    # **Required.**
    # The type of case study resource.
    member resource_type : (AWS::MarketplaceDiscovery::CaseStudyResourceType | ::String), "resourceType", converter: AWS::MarketplaceDiscovery::Converters::CaseStudyResourceType, required: true

    # The resource name displayed to you.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # The type of a case study resource. This field has one of the following
  # values:
  #
  # CASE_STUDY_WEBSITE
  #
  # A link to a public web page about the case study.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::CaseStudyResourceType, CaseStudyResourceType,
    {CaseStudyWebsite, "CASE_STUDY_WEBSITE", ""},
  )

  # A category that classifies a listing or product into a logical group.
  class Category
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable identifier of the category.
    member category_id : ::String, "categoryId", required: true

    # **Required.**
    # The human-readable name of the category.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  # Describes an AWS CloudFormation template fulfillment option for
  # infrastructure deployment.
  class CloudFormationFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The display name of the fulfillment option version.
    member fulfillment_option_name : ::String, "fulfillmentOptionName", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # Instructions on how to deploy and use this CloudFormation template.
    member usage_instructions : ::String, "usageInstructions"

    # The date and time when the CloudFormation fulfillment option became
    # available for fulfillment.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The URL of the architecture diagram for the CloudFormation template.
    member architecture_diagram_url : ::String, "architectureDiagramUrl"

    # The URL of the CloudFormation template.
    member deployment_template_url : ::String, "deploymentTemplateUrl"

    # A short description of the fulfillment option.
    member short_description : ::String, "shortDescription"

    # A detailed description of the fulfillment option.
    member long_description : ::String, "longDescription"

    define_shape_methods
  end

  # Describes a commitment term that provides the total pre-tax amount that
  # the buyer commits to spend over the duration of the agreement.
  class CommitmentTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # Defines the currency for the prices in this term.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The total amount committed for the duration of the agreement, before
    # tax, in the currency given by `currencyCode`.
    member total_amount : ::String, "totalAmount", required: true

    define_shape_methods
  end

  # Describes a configurable upfront pricing term with selectable rate
  # cards. You choose from predefined pricing configurations.
  class ConfigurableUpfrontPricingTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # Defines the currency for the prices in this term.
    member currency_code : ::String, "currencyCode", required: true

    # The rate cards available for selection, each with a selector,
    # constraints, and per-unit rates.
    member rate_cards : ::Array(AWS::MarketplaceDiscovery::ConfigurableUpfrontRateCardItem), "rateCards"

    define_shape_methods
  end

  # A rate card item within a configurable upfront pricing term, including a
  # selector for choosing the configuration and per-unit rates.
  class ConfigurableUpfrontRateCardItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The selector criteria for this rate card, such as duration.
    member selector : AWS::MarketplaceDiscovery::Selector, "selector", required: true

    # **Required.**
    # Constraints on how you can configure this rate card, such as whether
    # you can select multiple dimensions.
    member constraints : AWS::MarketplaceDiscovery::Constraints, "constraints", required: true

    # **Required.**
    # The per-unit rates for this configuration.
    member rate_card : ::Array(AWS::MarketplaceDiscovery::RateCardItem), "rateCard", required: true

    define_shape_methods
  end

  # Constraints that control how you can configure a rate card.
  class Constraints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether you can select multiple dimensions. This field has
    # one of the following values:
    #
    # Allowed
    #
    # You can select more than one dimension.
    #
    # Disallowed
    #
    # You can select only one dimension.
    member multiple_dimension_selection : (AWS::MarketplaceDiscovery::RateCardConstraintType | ::String), "multipleDimensionSelection", converter: AWS::MarketplaceDiscovery::Converters::RateCardConstraintType, required: true

    # **Required.**
    # Specifies whether you can configure quantities. This field has one of
    # the following values:
    #
    # Allowed
    #
    # You can set the quantity of each dimension.
    #
    # Disallowed
    #
    # You cannot change the quantity.
    member quantity_configuration : (AWS::MarketplaceDiscovery::RateCardConstraintType | ::String), "quantityConfiguration", converter: AWS::MarketplaceDiscovery::Converters::RateCardConstraintType, required: true

    define_shape_methods
  end

  # Describes a container image fulfillment option for container-based
  # deployment.
  class ContainerFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The display name of the fulfillment option version.
    member fulfillment_option_name : ::String, "fulfillmentOptionName", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # The operating systems supported by this container image.
    member operating_systems : ::Array(AWS::MarketplaceDiscovery::ContainerOperatingSystem), "operatingSystems"

    # The AWS services supported by this container deployment.
    member aws_supported_services : ::Array(AWS::MarketplaceDiscovery::AwsSupportedService), "awsSupportedServices"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # Instructions on how to deploy and use this container image.
    member usage_instructions : ::String, "usageInstructions"

    define_shape_methods
  end

  # Describes an operating system that a container fulfillment option
  # supports.
  class ContainerOperatingSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operating system family, such as Linux.
    member operating_system_family_name : ::String, "operatingSystemFamilyName", required: true

    # **Required.**
    # The specific operating system name.
    member operating_system_name : ::String, "operatingSystemName", required: true

    define_shape_methods
  end

  # Describes a data artifact within a Data Exchange fulfillment option.
  class DataArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the data artifact resource.
    member resource_type : ::String, "resourceType", required: true

    # **Required.**
    # The classification of sensitive data contained in the dataset.
    member data_classification : ::String, "dataClassification", required: true

    # A description of the data artifact.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the data artifact.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # Describes a Data as a Service fulfillment option, where the seller
  # delivers data to you as a service.
  class DataAsAServiceFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # Instructions on how to access and use this fulfillment option.
    member usage_instructions : ::String, "usageInstructions"

    # The URL where you complete fulfillment of the product after you
    # subscribe.
    member fulfillment_url : ::String, "fulfillmentUrl"

    define_shape_methods
  end

  # Describes an AWS Data Exchange fulfillment option for data set delivery.
  class DataExchangeFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The data artifacts included in this Data Exchange fulfillment option.
    member data_artifacts : ::Array(AWS::MarketplaceDiscovery::DataArtifact), "dataArtifacts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::DeployedOnAwsStatus, DeployedOnAwsStatus,
    {Deployed, "DEPLOYED", ""},
    {NotDeployed, "NOT_DEPLOYED", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  # The discount for one dimension.
  class DimensionDiscount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the dimension that the discount applies to.
    member dimension_key : ::String, "dimensionKey", required: true

    # **Required.**
    # The human-readable name of the dimension.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The discount percentage, from `0.00` to `100.00`, with up to two
    # decimal places.
    member discount_percentage : ::String, "discountPercentage", required: true

    define_shape_methods
  end

  # A label that groups or categorizes pricing dimensions, such as by region
  # or SageMaker option.
  class DimensionLabel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the dimension label. This field has one of the following
    # values:
    #
    # Region
    #
    # The label groups dimensions by AWS Region.
    #
    # SagemakerOption
    #
    # The label groups dimensions by Amazon SageMaker option.
    member label_type : (AWS::MarketplaceDiscovery::DimensionLabelType | ::String), "labelType", converter: AWS::MarketplaceDiscovery::Converters::DimensionLabelType, required: true

    # **Required.**
    # The value used to group dimensions together.
    member label_value : ::String, "labelValue", required: true

    # The human-readable display name of the label.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::DimensionLabelType, DimensionLabelType,
    {Region, "Region", ""},
    {SagemakerOption, "SagemakerOption", ""},
  )

  # The scope of a discount rule.
  class DiscountAppliesTo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The products that the discount rule applies to.
    member products : ::Array(AWS::MarketplaceDiscovery::DiscountProduct), "products", required: true

    define_shape_methods
  end

  # Defines a discount pricing term.
  class DiscountPricingTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # The discount rules for this term.
    member discounts : ::Array(AWS::MarketplaceDiscovery::DiscountRule), "discounts", required: true

    define_shape_methods
  end

  # A product that a discount rule applies to.
  class DiscountProduct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the product.
    member id : ::String, "id", required: true

    # **Required.**
    # The display name of the product.
    member product_name : ::String, "productName", required: true

    define_shape_methods
  end

  # A discount rule that applies per-dimension discounts to a set of
  # products.
  class DiscountRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The products that the discount rule applies to.
    member applies_to : AWS::MarketplaceDiscovery::DiscountAppliesTo, "appliesTo", required: true

    # **Required.**
    # The discount percentage for each dimension that the rule covers.
    member dimension_discounts : ::Array(AWS::MarketplaceDiscovery::DimensionDiscount), "dimensionDiscounts", required: true

    # **Required.**
    # Indicates whether price protection is enabled for this discount rule.
    member price_protection : (AWS::MarketplaceDiscovery::PriceProtection | ::String), "priceProtection", converter: AWS::MarketplaceDiscovery::Converters::PriceProtection, required: true

    define_shape_methods
  end

  # A legal document associated with a legal term, such as an End User
  # License Agreement (EULA) or a data subscription agreement.
  class DocumentItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category of the legal document, such as `StandardEula` or
    # `CustomEula`.
    member type_ : (AWS::MarketplaceDiscovery::LegalDocumentType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::LegalDocumentType, required: true

    # **Required.**
    # The URL where the legal document can be accessed.
    member url : ::String, "url", required: true

    # The version of the standard contract, if applicable.
    member version : ::String, "version"

    define_shape_methods
  end

  # Describes an Amazon Elastic Compute Cloud (Amazon EC2) Image Builder
  # component fulfillment option.
  class Ec2ImageBuilderComponentFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The display name of the fulfillment option version.
    member fulfillment_option_name : ::String, "fulfillmentOptionName", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # The operating systems supported by this EC2 Image Builder component.
    member operating_systems : ::Array(AWS::MarketplaceDiscovery::ContainerOperatingSystem), "operatingSystems"

    # The AWS services that this EC2 Image Builder component supports.
    member aws_supported_services : ::Array(AWS::MarketplaceDiscovery::AwsSupportedService), "awsSupportedServices"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # Instructions on how to deploy and use this EC2 Image Builder
    # component.
    member usage_instructions : ::String, "usageInstructions"

    define_shape_methods
  end

  # Describes an Amazon Elastic Container Registry (Amazon ECR) Public
  # fulfillment option, where you pull the seller's container images from
  # Amazon ECR Public.
  class EcrPublicFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # Instructions on how to access and use this fulfillment option.
    member usage_instructions : ::String, "usageInstructions"

    # The URL where you complete fulfillment of the product after you
    # subscribe.
    member fulfillment_url : ::String, "fulfillmentUrl"

    define_shape_methods
  end

  # Describes an Amazon Elastic Kubernetes Service (Amazon EKS) add-on
  # fulfillment option.
  class EksAddOnFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The display name of the fulfillment option version.
    member fulfillment_option_name : ::String, "fulfillmentOptionName", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # The operating systems supported by this EKS add-on.
    member operating_systems : ::Array(AWS::MarketplaceDiscovery::EksAddOnOperatingSystem), "operatingSystems"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # Instructions on how to deploy and use this EKS add-on.
    member usage_instructions : ::String, "usageInstructions"

    # The AWS services supported by this EKS add-on.
    member aws_supported_services : ::Array(AWS::MarketplaceDiscovery::AwsSupportedService), "awsSupportedServices"

    define_shape_methods
  end

  # Describes an operating system that an Amazon EKS add-on fulfillment
  # option supports.
  class EksAddOnOperatingSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operating system family, such as Linux.
    member operating_system_family_name : ::String, "operatingSystemFamilyName", required: true

    # **Required.**
    # The specific operating system name.
    member operating_system_name : ::String, "operatingSystemName", required: true

    define_shape_methods
  end

  # Key implementation dates for a case study.
  class EngagementDates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The implementation start date.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The implementation completion date. The service omits this field for
    # an engagement in progress.
    member completion_date : ::Time, "completionDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A single fixed price increase percentage applied at each renewal cycle.
  class FixedPercentage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The percentage value applied at each renewal cycle.
    member percentage_value : ::String, "percentageValue", required: true

    define_shape_methods
  end

  # Describes a fixed upfront pricing term with a pre-paid amount and
  # granted entitlements.
  class FixedUpfrontPricingTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # Defines the currency for the prices in this term.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The price charged upfront for this term.
    member price : ::String, "price", required: true

    # **Required.**
    # The entitlements that you receive as part of this term.
    member grants : ::Array(AWS::MarketplaceDiscovery::GrantItem), "grants", required: true

    # The duration of the fixed pricing term, in ISO 8601 format.
    member duration : ::String, "duration"

    define_shape_methods
  end

  # Describes a free trial pricing term. With this term, you can try the
  # product before you purchase it.
  class FreeTrialPricingTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # The entitlements that you receive during the free trial.
    member grants : ::Array(AWS::MarketplaceDiscovery::GrantItem), "grants", required: true

    # The duration of the free trial period.
    member duration : ::String, "duration"

    define_shape_methods
  end

  # Describes a fulfillment option for a product. Each element contains
  # exactly one fulfillment option type.
  module FulfillmentOption
    module Readers
      define_variant_readers(
        {as_amazon_machine_image_fulfillment_option, Variants::AmazonMachineImageFulfillmentOption, AWS::MarketplaceDiscovery::AmazonMachineImageFulfillmentOption},
        {as_api_fulfillment_option, Variants::ApiFulfillmentOption, AWS::MarketplaceDiscovery::ApiFulfillmentOption},
        {as_cloud_formation_fulfillment_option, Variants::CloudFormationFulfillmentOption, AWS::MarketplaceDiscovery::CloudFormationFulfillmentOption},
        {as_container_fulfillment_option, Variants::ContainerFulfillmentOption, AWS::MarketplaceDiscovery::ContainerFulfillmentOption},
        {as_helm_fulfillment_option, Variants::HelmFulfillmentOption, AWS::MarketplaceDiscovery::HelmFulfillmentOption},
        {as_eks_add_on_fulfillment_option, Variants::EksAddOnFulfillmentOption, AWS::MarketplaceDiscovery::EksAddOnFulfillmentOption},
        {as_ec2_image_builder_component_fulfillment_option, Variants::Ec2ImageBuilderComponentFulfillmentOption, AWS::MarketplaceDiscovery::Ec2ImageBuilderComponentFulfillmentOption},
        {as_data_exchange_fulfillment_option, Variants::DataExchangeFulfillmentOption, AWS::MarketplaceDiscovery::DataExchangeFulfillmentOption},
        {as_professional_services_fulfillment_option, Variants::ProfessionalServicesFulfillmentOption, AWS::MarketplaceDiscovery::ProfessionalServicesFulfillmentOption},
        {as_saas_fulfillment_option, Variants::SaasFulfillmentOption, AWS::MarketplaceDiscovery::SaasFulfillmentOption},
        {as_sage_maker_algorithm_fulfillment_option, Variants::SageMakerAlgorithmFulfillmentOption, AWS::MarketplaceDiscovery::SageMakerAlgorithmFulfillmentOption},
        {as_sage_maker_model_fulfillment_option, Variants::SageMakerModelFulfillmentOption, AWS::MarketplaceDiscovery::SageMakerModelFulfillmentOption},
        {as_rtb_module_fulfillment_option, Variants::RtbModuleFulfillmentOption, AWS::MarketplaceDiscovery::RtbModuleFulfillmentOption},
        {as_ecr_public_fulfillment_option, Variants::EcrPublicFulfillmentOption, AWS::MarketplaceDiscovery::EcrPublicFulfillmentOption},
        {as_data_as_a_service_fulfillment_option, Variants::DataAsAServiceFulfillmentOption, AWS::MarketplaceDiscovery::DataAsAServiceFulfillmentOption},
        {as_aws_vpc_sse_connect_fulfillment_option, Variants::AwsVpcSseConnectFulfillmentOption, AWS::MarketplaceDiscovery::AwsVpcSseConnectFulfillmentOption},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An Amazon Machine Image (AMI) fulfillment option for Amazon Elastic
      # Compute Cloud (Amazon EC2) deployment.
      class AmazonMachineImageFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::AmazonMachineImageFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::AmazonMachineImageFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_amazon_machine_image_fulfillment_option, AWS::MarketplaceDiscovery::AmazonMachineImageFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::AmazonMachineImageFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An API-based fulfillment option for programmatic integration.
      class ApiFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::ApiFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::ApiFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_api_fulfillment_option, AWS::MarketplaceDiscovery::ApiFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ApiFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An AWS CloudFormation template fulfillment option for infrastructure
      # deployment.
      class CloudFormationFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::CloudFormationFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::CloudFormationFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_cloud_formation_fulfillment_option, AWS::MarketplaceDiscovery::CloudFormationFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::CloudFormationFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container image fulfillment option for container-based deployment.
      class ContainerFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::ContainerFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::ContainerFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_container_fulfillment_option, AWS::MarketplaceDiscovery::ContainerFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ContainerFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Helm chart fulfillment option for Kubernetes deployment.
      class HelmFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::HelmFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::HelmFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_helm_fulfillment_option, AWS::MarketplaceDiscovery::HelmFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::HelmFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon EKS add-on fulfillment option.
      class EksAddOnFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::EksAddOnFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::EksAddOnFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_eks_add_on_fulfillment_option, AWS::MarketplaceDiscovery::EksAddOnFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::EksAddOnFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon Elastic Compute Cloud (Amazon EC2) Image Builder component
      # fulfillment option.
      class Ec2ImageBuilderComponentFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::Ec2ImageBuilderComponentFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::Ec2ImageBuilderComponentFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_ec2_image_builder_component_fulfillment_option, AWS::MarketplaceDiscovery::Ec2ImageBuilderComponentFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::Ec2ImageBuilderComponentFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An AWS Data Exchange fulfillment option for data set delivery.
      class DataExchangeFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::DataExchangeFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::DataExchangeFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_data_exchange_fulfillment_option, AWS::MarketplaceDiscovery::DataExchangeFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::DataExchangeFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A professional services fulfillment option.
      class ProfessionalServicesFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::ProfessionalServicesFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::ProfessionalServicesFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_professional_services_fulfillment_option, AWS::MarketplaceDiscovery::ProfessionalServicesFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ProfessionalServicesFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Software as a Service (SaaS) fulfillment option.
      class SaasFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::SaasFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::SaasFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_saas_fulfillment_option, AWS::MarketplaceDiscovery::SaasFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::SaasFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon SageMaker algorithm fulfillment option.
      class SageMakerAlgorithmFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::SageMakerAlgorithmFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::SageMakerAlgorithmFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_sage_maker_algorithm_fulfillment_option, AWS::MarketplaceDiscovery::SageMakerAlgorithmFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::SageMakerAlgorithmFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon SageMaker model fulfillment option.
      class SageMakerModelFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::SageMakerModelFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::SageMakerModelFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_sage_maker_model_fulfillment_option, AWS::MarketplaceDiscovery::SageMakerModelFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::SageMakerModelFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An AWS RTB Fabric Module fulfillment option for a module that you
      # attach to your AWS RTB Fabric links.
      class RtbModuleFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::RtbModuleFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::RtbModuleFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_rtb_module_fulfillment_option, AWS::MarketplaceDiscovery::RtbModuleFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::RtbModuleFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon ECR Public fulfillment option for container images that you
      # pull from Amazon ECR Public.
      class EcrPublicFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::EcrPublicFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::EcrPublicFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_ecr_public_fulfillment_option, AWS::MarketplaceDiscovery::EcrPublicFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::EcrPublicFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Data as a Service fulfillment option for data that the seller
      # delivers to you as a service.
      class DataAsAServiceFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::DataAsAServiceFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::DataAsAServiceFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_data_as_a_service_fulfillment_option, AWS::MarketplaceDiscovery::DataAsAServiceFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::DataAsAServiceFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An AWS VPC SSE Connect fulfillment option.
      class AwsVpcSseConnectFulfillmentOption
        getter value : AWS::MarketplaceDiscovery::AwsVpcSseConnectFulfillmentOption

        def initialize(@value : AWS::MarketplaceDiscovery::AwsVpcSseConnectFulfillmentOption)
        end

        include Readers
        override_variant_reader(as_aws_vpc_sse_connect_fulfillment_option, AWS::MarketplaceDiscovery::AwsVpcSseConnectFulfillmentOption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::AwsVpcSseConnectFulfillmentOption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AmazonMachineImageFulfillmentOption | Variants::ApiFulfillmentOption | Variants::CloudFormationFulfillmentOption | Variants::ContainerFulfillmentOption | Variants::HelmFulfillmentOption | Variants::EksAddOnFulfillmentOption | Variants::Ec2ImageBuilderComponentFulfillmentOption | Variants::DataExchangeFulfillmentOption | Variants::ProfessionalServicesFulfillmentOption | Variants::SaasFulfillmentOption | Variants::SageMakerAlgorithmFulfillmentOption | Variants::SageMakerModelFulfillmentOption | Variants::RtbModuleFulfillmentOption | Variants::EcrPublicFulfillmentOption | Variants::DataAsAServiceFulfillmentOption | Variants::AwsVpcSseConnectFulfillmentOption | Unknown

    define_variant_factories(
      {amazon_machine_image_fulfillment_option, AmazonMachineImageFulfillmentOption, AWS::MarketplaceDiscovery::AmazonMachineImageFulfillmentOption},
      {api_fulfillment_option, ApiFulfillmentOption, AWS::MarketplaceDiscovery::ApiFulfillmentOption},
      {cloud_formation_fulfillment_option, CloudFormationFulfillmentOption, AWS::MarketplaceDiscovery::CloudFormationFulfillmentOption},
      {container_fulfillment_option, ContainerFulfillmentOption, AWS::MarketplaceDiscovery::ContainerFulfillmentOption},
      {helm_fulfillment_option, HelmFulfillmentOption, AWS::MarketplaceDiscovery::HelmFulfillmentOption},
      {eks_add_on_fulfillment_option, EksAddOnFulfillmentOption, AWS::MarketplaceDiscovery::EksAddOnFulfillmentOption},
      {ec2_image_builder_component_fulfillment_option, Ec2ImageBuilderComponentFulfillmentOption, AWS::MarketplaceDiscovery::Ec2ImageBuilderComponentFulfillmentOption},
      {data_exchange_fulfillment_option, DataExchangeFulfillmentOption, AWS::MarketplaceDiscovery::DataExchangeFulfillmentOption},
      {professional_services_fulfillment_option, ProfessionalServicesFulfillmentOption, AWS::MarketplaceDiscovery::ProfessionalServicesFulfillmentOption},
      {saas_fulfillment_option, SaasFulfillmentOption, AWS::MarketplaceDiscovery::SaasFulfillmentOption},
      {sage_maker_algorithm_fulfillment_option, SageMakerAlgorithmFulfillmentOption, AWS::MarketplaceDiscovery::SageMakerAlgorithmFulfillmentOption},
      {sage_maker_model_fulfillment_option, SageMakerModelFulfillmentOption, AWS::MarketplaceDiscovery::SageMakerModelFulfillmentOption},
      {rtb_module_fulfillment_option, RtbModuleFulfillmentOption, AWS::MarketplaceDiscovery::RtbModuleFulfillmentOption},
      {ecr_public_fulfillment_option, EcrPublicFulfillmentOption, AWS::MarketplaceDiscovery::EcrPublicFulfillmentOption},
      {data_as_a_service_fulfillment_option, DataAsAServiceFulfillmentOption, AWS::MarketplaceDiscovery::DataAsAServiceFulfillmentOption},
      {aws_vpc_sse_connect_fulfillment_option, AwsVpcSseConnectFulfillmentOption, AWS::MarketplaceDiscovery::AwsVpcSseConnectFulfillmentOption},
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
                 when "amazonMachineImageFulfillmentOption"       then Variants::AmazonMachineImageFulfillmentOption.new(pull)
                 when "apiFulfillmentOption"                      then Variants::ApiFulfillmentOption.new(pull)
                 when "cloudFormationFulfillmentOption"           then Variants::CloudFormationFulfillmentOption.new(pull)
                 when "containerFulfillmentOption"                then Variants::ContainerFulfillmentOption.new(pull)
                 when "helmFulfillmentOption"                     then Variants::HelmFulfillmentOption.new(pull)
                 when "eksAddOnFulfillmentOption"                 then Variants::EksAddOnFulfillmentOption.new(pull)
                 when "ec2ImageBuilderComponentFulfillmentOption" then Variants::Ec2ImageBuilderComponentFulfillmentOption.new(pull)
                 when "dataExchangeFulfillmentOption"             then Variants::DataExchangeFulfillmentOption.new(pull)
                 when "professionalServicesFulfillmentOption"     then Variants::ProfessionalServicesFulfillmentOption.new(pull)
                 when "saasFulfillmentOption"                     then Variants::SaasFulfillmentOption.new(pull)
                 when "sageMakerAlgorithmFulfillmentOption"       then Variants::SageMakerAlgorithmFulfillmentOption.new(pull)
                 when "sageMakerModelFulfillmentOption"           then Variants::SageMakerModelFulfillmentOption.new(pull)
                 when "rtbModuleFulfillmentOption"                then Variants::RtbModuleFulfillmentOption.new(pull)
                 when "ecrPublicFulfillmentOption"                then Variants::EcrPublicFulfillmentOption.new(pull)
                 when "dataAsAServiceFulfillmentOption"           then Variants::DataAsAServiceFulfillmentOption.new(pull)
                 when "awsVpcSseConnectFulfillmentOption"         then Variants::AwsVpcSseConnectFulfillmentOption.new(pull)
                 else                                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FulfillmentOption",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FulfillmentOption",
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
              in Variants::AmazonMachineImageFulfillmentOption       then "amazonMachineImageFulfillmentOption"
              in Variants::ApiFulfillmentOption                      then "apiFulfillmentOption"
              in Variants::CloudFormationFulfillmentOption           then "cloudFormationFulfillmentOption"
              in Variants::ContainerFulfillmentOption                then "containerFulfillmentOption"
              in Variants::HelmFulfillmentOption                     then "helmFulfillmentOption"
              in Variants::EksAddOnFulfillmentOption                 then "eksAddOnFulfillmentOption"
              in Variants::Ec2ImageBuilderComponentFulfillmentOption then "ec2ImageBuilderComponentFulfillmentOption"
              in Variants::DataExchangeFulfillmentOption             then "dataExchangeFulfillmentOption"
              in Variants::ProfessionalServicesFulfillmentOption     then "professionalServicesFulfillmentOption"
              in Variants::SaasFulfillmentOption                     then "saasFulfillmentOption"
              in Variants::SageMakerAlgorithmFulfillmentOption       then "sageMakerAlgorithmFulfillmentOption"
              in Variants::SageMakerModelFulfillmentOption           then "sageMakerModelFulfillmentOption"
              in Variants::RtbModuleFulfillmentOption                then "rtbModuleFulfillmentOption"
              in Variants::EcrPublicFulfillmentOption                then "ecrPublicFulfillmentOption"
              in Variants::DataAsAServiceFulfillmentOption           then "dataAsAServiceFulfillmentOption"
              in Variants::AwsVpcSseConnectFulfillmentOption         then "awsVpcSseConnectFulfillmentOption"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::FulfillmentOption::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::FulfillmentOption.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::FulfillmentOption.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::FulfillmentOption.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::FulfillmentOption.to_json(__v, json) } }
        end
      end
    end
  end

  # A summary of a fulfillment option available for deploying or accessing a
  # listing or product.
  class FulfillmentOptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable type of the fulfillment option, such as `SAAS` or
    # `AMAZON_MACHINE_IMAGE`.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # The human-readable name of the fulfillment option type.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  # The type of a fulfillment option, which is how you deploy or access the
  # product. This field has one of the following values:
  #
  # AMAZON_MACHINE_IMAGE
  #
  # An Amazon Machine Image (AMI) that you launch on Amazon EC2.
  #
  # API
  #
  # An API that you call, such as an agent, a guardrail, a knowledge base,
  # or a Model Context Protocol (MCP) server.
  #
  # AWS_VPC_SSE_CONNECT
  #
  # An AWS VPC SSE Connect fulfillment option.
  #
  # CLOUDFORMATION_TEMPLATE
  #
  # An AWS CloudFormation template that you deploy.
  #
  # CONTAINER
  #
  # A container image.
  #
  # DATA_AS_A_SERVICE
  #
  # A Data as a Service fulfillment option.
  #
  # DATA_EXCHANGE
  #
  # A data set that you access through AWS Data Exchange.
  #
  # EC2_IMAGE_BUILDER_COMPONENT
  #
  # An EC2 Image Builder component.
  #
  # ECR_PUBLIC
  #
  # An Amazon Elastic Container Registry (Amazon ECR) Public fulfillment
  # option.
  #
  # EKS_ADD_ON
  #
  # An Amazon EKS add-on.
  #
  # HELM
  #
  # A Helm chart.
  #
  # PROFESSIONAL_SERVICES
  #
  # A professional service that the seller delivers to you.
  #
  # RTB_MODULE
  #
  # An AWS RTB Fabric Module fulfillment option.
  #
  # SAAS
  #
  # A Software as a Service (SaaS) product that you access through the
  # seller's website.
  #
  # SAGEMAKER_ALGORITHM
  #
  # An Amazon SageMaker algorithm.
  #
  # SAGEMAKER_MODEL
  #
  # An Amazon SageMaker model.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::FulfillmentOptionType, FulfillmentOptionType,
    {AmazonMachineImage, "AMAZON_MACHINE_IMAGE", ""},
    {Api, "API", ""},
    {CloudformationTemplate, "CLOUDFORMATION_TEMPLATE", ""},
    {Container, "CONTAINER", ""},
    {Helm, "HELM", ""},
    {EksAddOn, "EKS_ADD_ON", ""},
    {Ec2ImageBuilderComponent, "EC2_IMAGE_BUILDER_COMPONENT", ""},
    {DataExchange, "DATA_EXCHANGE", ""},
    {ProfessionalServices, "PROFESSIONAL_SERVICES", ""},
    {Saas, "SAAS", ""},
    {SagemakerAlgorithm, "SAGEMAKER_ALGORITHM", ""},
    {SagemakerModel, "SAGEMAKER_MODEL", ""},
    {RtbModule, "RTB_MODULE", ""},
    {EcrPublic, "ECR_PUBLIC", ""},
    {DataAsAService, "DATA_AS_A_SERVICE", ""},
    {AwsVpcSseConnect, "AWS_VPC_SSE_CONNECT", ""},
  )

  class GetListingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the listing to retrieve.
    member listing_id : ::String, "listingId", required: true

    define_shape_methods
  end

  class GetListingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The products and offers associated with this listing. Each entity
    # contains product and offer information.
    member associated_entities : ::Array(AWS::MarketplaceDiscovery::ListingAssociatedEntity), "associatedEntities", required: true

    # **Required.**
    # Badges indicating special attributes of the listing, such as free tier
    # eligibility, free trial availability, or Quick Launch support.
    member badges : ::Array(AWS::MarketplaceDiscovery::ListingBadge), "badges", required: true

    # **Required.**
    # The name of the catalog that the listing belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The categories that classify this listing into logical groups.
    member categories : ::Array(AWS::MarketplaceDiscovery::Category), "categories", required: true

    # **Required.**
    # A summary of fulfillment options available for deploying or accessing
    # the listing, such as Amazon Machine Image (AMI), Software as a Service
    # (SaaS), or Container.
    member fulfillment_option_summaries : ::Array(AWS::MarketplaceDiscovery::FulfillmentOptionSummary), "fulfillmentOptionSummaries", required: true

    # **Required.**
    # A list of key features that the listing offers to customers.
    member highlights : ::Array(::String), "highlights", required: true

    # **Required.**
    # The unique identifier of the listing.
    member listing_id : ::String, "listingId", required: true

    # **Required.**
    # The human-readable display name of the listing.
    member listing_name : ::String, "listingName", required: true

    # **Required.**
    # The URL of the logo thumbnail image for the listing.
    member logo_thumbnail_url : ::String, "logoThumbnailUrl", required: true

    # **Required.**
    # A detailed description of what the listing offers, in paragraph
    # format.
    member long_description : ::String, "longDescription", required: true

    # **Required.**
    # The pricing models for offers associated with this listing, such as
    # usage-based, contract, Bring Your Own License (BYOL), or free.
    member pricing_models : ::Array(AWS::MarketplaceDiscovery::PricingModel), "pricingModels", required: true

    # **Required.**
    # The pricing units that define the billing dimensions for offers
    # associated with this listing, such as users, hosts, or data.
    member pricing_units : ::Array(AWS::MarketplaceDiscovery::PricingUnit), "pricingUnits", required: true

    # **Required.**
    # Embedded promotional media provided by the creator of the product,
    # such as images and videos.
    member promotional_media : ::Array(AWS::MarketplaceDiscovery::PromotionalMedia::Type), "promotionalMedia", converter: AWS::MarketplaceDiscovery::PromotionalMedia::JSONArrayConverter, required: true

    # **Required.**
    # The entity who created and published the listing.
    member publisher : AWS::MarketplaceDiscovery::SellerInformation, "publisher", required: true

    # **Required.**
    # Resources that provide further information about using the product or
    # requesting support, such as documentation links, support contacts, and
    # usage instructions.
    member resources : ::Array(AWS::MarketplaceDiscovery::Resource), "resources", required: true

    # **Required.**
    # The engagement options available to you, such as buying now,
    # requesting a private offer, or requesting a demo.
    member seller_engagements : ::Array(AWS::MarketplaceDiscovery::SellerEngagement), "sellerEngagements", required: true

    # **Required.**
    # A 1–3 sentence summary describing the key aspects of the listing.
    member short_description : ::String, "shortDescription", required: true

    # **Required.**
    # Use cases associated with the listing, describing scenarios where you
    # can apply the product.
    member use_cases : ::Array(AWS::MarketplaceDiscovery::UseCaseEntry), "useCases", required: true

    # **Required.**
    # Indicators describing purchase characteristics of this listing, such
    # as whether you can subscribe to it or use it without a subscription.
    # The list is empty when no special purchase conditions apply.
    member purchase_indicators : ::Array(AWS::MarketplaceDiscovery::PurchaseIndicator), "purchaseIndicators", default: ::Array(AWS::MarketplaceDiscovery::PurchaseIndicator).new, required: true

    # The locale of the returned content. This value indicates whether the
    # response contains content in the requested locale or fell back to the
    # default locale. See `Locale` for details.
    member locale : ::String, "locale"

    # Optional guidance explaining how to use data in this listing.
    # Primarily defines how to integrate with a multi-product listing.
    member integration_guide : ::String, "integrationGuide"

    # A summary of customer reviews available for the listing, including
    # average rating and total review count by source.
    member review_summary : AWS::MarketplaceDiscovery::ReviewSummary, "reviewSummary"

    define_shape_methods
  end

  class GetOfferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the offer to retrieve.
    member offer_id : ::String, "offerId", required: true

    define_shape_methods
  end

  class GetOfferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the offer.
    member offer_id : ::String, "offerId", required: true

    # **Required.**
    # The name of the catalog that the offer belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The entity responsible for selling the product under this offer.
    member seller_of_record : AWS::MarketplaceDiscovery::SellerInformation, "sellerOfRecord", required: true

    # **Required.**
    # The products and offer sets associated with this offer.
    member associated_entities : ::Array(AWS::MarketplaceDiscovery::OfferAssociatedEntity), "associatedEntities", required: true

    # **Required.**
    # An encoded string that you pass when you accept the terms and create
    # an agreement.
    member agreement_proposal_id : ::String, "agreementProposalId", required: true

    # **Required.**
    # The pricing model that determines how you are charged, such as
    # usage-based, contract, Bring Your Own License (BYOL), or free.
    member pricing_model : AWS::MarketplaceDiscovery::PricingModel, "pricingModel", required: true

    # **Required.**
    # Badges indicating special attributes of the offer, such as private
    # pricing, future-dated, or replacement offer.
    member badges : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionBadge), "badges", required: true

    # The locale of the returned content. This value indicates whether the
    # response contains content in the requested locale or fell back to the
    # default locale. See `Locale` for details.
    member locale : ::String, "locale"

    # The display name of the offer. The seller provides this free-form
    # text.
    member offer_name : ::String, "offerName"

    # The date and time until which you can procure the offer. This value is
    # null for offers that never expire.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the offer became available to you.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the existing agreement that this offer would
    # replace.
    member replacement_agreement_id : ::String, "replacementAgreementId"

    # The identifier of the existing agreement that this offer would amend.
    member amendment_agreement_id : ::String, "amendmentAgreementId"

    # Compliance documents provided by the seller.
    member seller_compliance_documents : ::Hash(::String, ::Array(AWS::MarketplaceDiscovery::SellerComplianceDocument)), "sellerComplianceDocuments"

    define_shape_methods
  end

  # Information about an offer. It has the same fields as the `GetOffer`
  # output.
  class GetOfferResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the offer.
    member offer_id : ::String, "offerId", required: true

    # **Required.**
    # The name of the catalog that the offer belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The entity responsible for selling the product under this offer.
    member seller_of_record : AWS::MarketplaceDiscovery::SellerInformation, "sellerOfRecord", required: true

    # **Required.**
    # The products and offer sets associated with this offer.
    member associated_entities : ::Array(AWS::MarketplaceDiscovery::OfferAssociatedEntity), "associatedEntities", required: true

    # **Required.**
    # An encoded string that you pass when you accept the terms and create
    # an agreement.
    member agreement_proposal_id : ::String, "agreementProposalId", required: true

    # **Required.**
    # The pricing model that determines how you are charged, such as
    # usage-based, contract, Bring Your Own License (BYOL), or free.
    member pricing_model : AWS::MarketplaceDiscovery::PricingModel, "pricingModel", required: true

    # **Required.**
    # Badges indicating special attributes of the offer, such as private
    # pricing, future-dated, or replacement offer.
    member badges : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionBadge), "badges", required: true

    # The locale of the returned content. This value indicates whether the
    # response contains content in the requested locale or fell back to the
    # default locale. See `Locale` for details.
    member locale : ::String, "locale"

    # The display name of the offer. The seller provides this free-form
    # text.
    member offer_name : ::String, "offerName"

    # The date and time until which you can procure the offer. This value is
    # null for offers that never expire.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the offer became available to you.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the existing agreement that this offer would
    # replace.
    member replacement_agreement_id : ::String, "replacementAgreementId"

    # The identifier of the existing agreement that this offer would amend.
    member amendment_agreement_id : ::String, "amendmentAgreementId"

    # Compliance documents provided by the seller.
    member seller_compliance_documents : ::Hash(::String, ::Array(AWS::MarketplaceDiscovery::SellerComplianceDocument)), "sellerComplianceDocuments"

    define_shape_methods
  end

  class GetOfferSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the offer set to retrieve.
    member offer_set_id : ::String, "offerSetId", required: true

    define_shape_methods
  end

  class GetOfferSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the offer set.
    member offer_set_id : ::String, "offerSetId", required: true

    # **Required.**
    # The name of the catalog that the offer set belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The entity responsible for selling the products under this offer set.
    member seller_of_record : AWS::MarketplaceDiscovery::SellerInformation, "sellerOfRecord", required: true

    # **Required.**
    # Badges indicating special attributes of the offer set, such as private
    # pricing or future-dated.
    member badges : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionBadge), "badges", required: true

    # **Required.**
    # The products and offers included in this offer set.
    member associated_entities : ::Array(AWS::MarketplaceDiscovery::OfferSetAssociatedEntity), "associatedEntities", required: true

    # The locale of the returned content. This value indicates whether the
    # response contains content in the requested locale or fell back to the
    # default locale. See `Locale` for details.
    member locale : ::String, "locale"

    # The display name of the offer set.
    member offer_set_name : ::String, "offerSetName"

    # The date and time when the offer set became available to you.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the offer set expires and is no longer
    # available for procurement.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    # Detailed information about the offer set that helps you understand its
    # purpose and contents.
    member buyer_notes : ::String, "buyerNotes"

    define_shape_methods
  end

  class GetOfferTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the offer whose terms to retrieve.
    member offer_id : ::String, "offerId", required: true

    # The maximum number of terms to return in each call. If you omit this
    # field, the default is 10. Use `nextToken` to retrieve the next page.
    member max_results : ::Int32, "maxResults"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetOfferTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The terms attached to the offer. Each element contains exactly one
    # term type.
    member offer_terms : ::Array(AWS::MarketplaceDiscovery::OfferTerm::Type), "offerTerms", converter: AWS::MarketplaceDiscovery::OfferTerm::JSONArrayConverter, required: true

    # The locale of the returned content. This value indicates whether the
    # response contains content in the requested locale or fell back to the
    # default locale. See `Locale` for details.
    member locale : ::String, "locale"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetPrincipalOfferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the principal offer to retrieve.
    member principal_offer_id : ::String, "principalOfferId", required: true

    define_shape_methods
  end

  class GetPrincipalOfferResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the principal offer.
    member principal_offer_id : ::String, "principalOfferId", required: true

    # **Required.**
    # The name of the catalog that the principal offer belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The entity responsible for selling this principal offer.
    member seller_of_record : AWS::MarketplaceDiscovery::SellerInformation, "sellerOfRecord", required: true

    # **Required.**
    # An encoded string that you pass when you accept the terms and create
    # an agreement.
    member agreement_proposal_id : ::String, "agreementProposalId", required: true

    # **Required.**
    # Badges indicating special attributes of the principal offer, such as
    # private pricing.
    member badges : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionBadge), "badges", required: true

    member locale : ::String, "locale"

    # The display name of the principal offer. The seller provides this
    # free-form text.
    member principal_offer_name : ::String, "principalOfferName"

    # The date and time when the principal offer became available to you.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time until which you can accept the principal offer. This
    # value is null for principal offers that never expire.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetPrincipalOfferTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the principal offer whose terms to retrieve.
    member principal_offer_id : ::String, "principalOfferId", required: true

    # The maximum number of terms to return in each call. If you omit this
    # field, the default is 10. Use `nextToken` to retrieve the next page.
    member max_results : ::Int32, "maxResults"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetPrincipalOfferTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The terms attached to the principal offer. Each element contains
    # exactly one term type.
    member terms : ::Array(AWS::MarketplaceDiscovery::PrincipalOfferTerm::Type), "terms", converter: AWS::MarketplaceDiscovery::PrincipalOfferTerm::JSONArrayConverter, required: true

    member locale : ::String, "locale"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the product to retrieve.
    member product_id : ::String, "productId", required: true

    define_shape_methods
  end

  class GetProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The name of the catalog that the product belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The human-readable display name of the product.
    member product_name : ::String, "productName", required: true

    # **Required.**
    # The entity who manufactured the product.
    member manufacturer : AWS::MarketplaceDiscovery::SellerInformation, "manufacturer", required: true

    # **Required.**
    # Specifies whether the product is deployed on AWS infrastructure.
    member deployed_on_aws : (AWS::MarketplaceDiscovery::DeployedOnAwsStatus | ::String), "deployedOnAws", converter: AWS::MarketplaceDiscovery::Converters::DeployedOnAwsStatus, required: true

    # **Required.**
    # A 1–3 sentence summary describing the key aspects of the product.
    member short_description : ::String, "shortDescription", required: true

    # **Required.**
    # A detailed description of what the product does, in paragraph format.
    member long_description : ::String, "longDescription", required: true

    # **Required.**
    # The URL of the logo thumbnail image for the product.
    member logo_thumbnail_url : ::String, "logoThumbnailUrl", required: true

    # **Required.**
    # A summary of fulfillment options available for deploying or accessing
    # the product, such as Amazon Machine Image (AMI), Software as a Service
    # (SaaS), or Container.
    member fulfillment_option_summaries : ::Array(AWS::MarketplaceDiscovery::FulfillmentOptionSummary), "fulfillmentOptionSummaries", required: true

    # **Required.**
    # The categories that classify this product into logical groups.
    member categories : ::Array(AWS::MarketplaceDiscovery::Category), "categories", required: true

    # **Required.**
    # A list of key features that the product offers to customers.
    member highlights : ::Array(::String), "highlights", required: true

    # **Required.**
    # Embedded promotional media provided by the creator of the product,
    # such as images and videos.
    member promotional_media : ::Array(AWS::MarketplaceDiscovery::PromotionalMedia::Type), "promotionalMedia", converter: AWS::MarketplaceDiscovery::PromotionalMedia::JSONArrayConverter, required: true

    # **Required.**
    # Resources that provide further information about using the product or
    # requesting support, such as documentation links, support contacts, and
    # usage instructions.
    member resources : ::Array(AWS::MarketplaceDiscovery::Resource), "resources", required: true

    # **Required.**
    # The engagement options available to you, such as buying now,
    # requesting a private offer, or requesting a demo.
    member seller_engagements : ::Array(AWS::MarketplaceDiscovery::SellerEngagement), "sellerEngagements", required: true

    # **Required.**
    # The default listing identifier associated with the product.
    member listing_id : ::String, "listingId", required: true

    # **Required.**
    # Indicators describing purchase characteristics of this product, such
    # as whether you can subscribe to it or use it without a subscription.
    # The list is empty when no special purchase conditions apply.
    member purchase_indicators : ::Array(AWS::MarketplaceDiscovery::PurchaseIndicator), "purchaseIndicators", default: ::Array(AWS::MarketplaceDiscovery::PurchaseIndicator).new, required: true

    # The locale of the returned content. This value indicates whether the
    # response contains content in the requested locale or fell back to the
    # default locale. See `Locale` for details.
    member locale : ::String, "locale"

    define_shape_methods
  end

  # Information about a product. It has the same fields as the `GetProduct`
  # output.
  class GetProductResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The name of the catalog that the product belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The human-readable display name of the product.
    member product_name : ::String, "productName", required: true

    # **Required.**
    # The entity who manufactured the product.
    member manufacturer : AWS::MarketplaceDiscovery::SellerInformation, "manufacturer", required: true

    # **Required.**
    # Specifies whether the product is deployed on AWS infrastructure.
    member deployed_on_aws : (AWS::MarketplaceDiscovery::DeployedOnAwsStatus | ::String), "deployedOnAws", converter: AWS::MarketplaceDiscovery::Converters::DeployedOnAwsStatus, required: true

    # **Required.**
    # A 1–3 sentence summary describing the key aspects of the product.
    member short_description : ::String, "shortDescription", required: true

    # **Required.**
    # A detailed description of what the product does, in paragraph format.
    member long_description : ::String, "longDescription", required: true

    # **Required.**
    # The URL of the logo thumbnail image for the product.
    member logo_thumbnail_url : ::String, "logoThumbnailUrl", required: true

    # **Required.**
    # A summary of fulfillment options available for deploying or accessing
    # the product, such as Amazon Machine Image (AMI), Software as a Service
    # (SaaS), or Container.
    member fulfillment_option_summaries : ::Array(AWS::MarketplaceDiscovery::FulfillmentOptionSummary), "fulfillmentOptionSummaries", required: true

    # **Required.**
    # The categories that classify this product into logical groups.
    member categories : ::Array(AWS::MarketplaceDiscovery::Category), "categories", required: true

    # **Required.**
    # A list of key features that the product offers to customers.
    member highlights : ::Array(::String), "highlights", required: true

    # **Required.**
    # Embedded promotional media provided by the creator of the product,
    # such as images and videos.
    member promotional_media : ::Array(AWS::MarketplaceDiscovery::PromotionalMedia::Type), "promotionalMedia", converter: AWS::MarketplaceDiscovery::PromotionalMedia::JSONArrayConverter, required: true

    # **Required.**
    # Resources that provide further information about using the product or
    # requesting support, such as documentation links, support contacts, and
    # usage instructions.
    member resources : ::Array(AWS::MarketplaceDiscovery::Resource), "resources", required: true

    # **Required.**
    # The engagement options available to you, such as buying now,
    # requesting a private offer, or requesting a demo.
    member seller_engagements : ::Array(AWS::MarketplaceDiscovery::SellerEngagement), "sellerEngagements", required: true

    # **Required.**
    # The default listing identifier associated with the product.
    member listing_id : ::String, "listingId", required: true

    # **Required.**
    # Indicators describing purchase characteristics of this product, such
    # as whether you can subscribe to it or use it without a subscription.
    # The list is empty when no special purchase conditions apply.
    member purchase_indicators : ::Array(AWS::MarketplaceDiscovery::PurchaseIndicator), "purchaseIndicators", default: ::Array(AWS::MarketplaceDiscovery::PurchaseIndicator).new, required: true

    # The locale of the returned content. This value indicates whether the
    # response contains content in the requested locale or fell back to the
    # default locale. See `Locale` for details.
    member locale : ::String, "locale"

    define_shape_methods
  end

  # An entitlement that you receive as part of a pricing term.
  class GrantItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable key identifying the entitlement dimension.
    member dimension_key : ::String, "dimensionKey", required: true

    # **Required.**
    # The human-readable name of the entitlement dimension.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The unit of measurement for the entitlement.
    member unit : ::String, "unit", required: true

    # A description of the entitlement.
    member description : ::String, "description"

    # Labels that categorize this entitlement, such as by region.
    member dimension_labels : ::Array(AWS::MarketplaceDiscovery::DimensionLabel), "dimensionLabels"

    # The maximum quantity of the entitlement that you can receive.
    member max_quantity : ::Int32, "maxQuantity"

    define_shape_methods
  end

  # Describes a Helm chart fulfillment option for Kubernetes deployment.
  class HelmFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The display name of the fulfillment option version.
    member fulfillment_option_name : ::String, "fulfillmentOptionName", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # The operating systems supported by this Helm chart.
    member operating_systems : ::Array(AWS::MarketplaceDiscovery::HelmOperatingSystem), "operatingSystems"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # The AWS services supported by this Helm chart deployment.
    member aws_supported_services : ::Array(AWS::MarketplaceDiscovery::AwsSupportedService), "awsSupportedServices"

    # Instructions on how to deploy and use this Helm chart.
    member usage_instructions : ::String, "usageInstructions"

    define_shape_methods
  end

  # Describes an operating system that a Helm chart fulfillment option
  # supports.
  class HelmOperatingSystem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operating system family, such as Linux.
    member operating_system_family_name : ::String, "operatingSystemFamilyName", required: true

    # **Required.**
    # The specific operating system name.
    member operating_system_name : ::String, "operatingSystemName", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Unexpected error during processing of the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::LegalDocumentType, LegalDocumentType,
    {CustomEula, "CustomEula", ""},
    {CustomDsa, "CustomDsa", ""},
    {EnterpriseEula, "EnterpriseEula", ""},
    {StandardEula, "StandardEula", ""},
    {StandardDsa, "StandardDsa", ""},
  )

  # Describes a legal term containing documents proposed to you, such as End
  # User License Agreements (EULAs) and data subscription agreements.
  class LegalTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # The legal documents proposed to you as part of this term.
    member documents : ::Array(AWS::MarketplaceDiscovery::DocumentItem), "documents", required: true

    define_shape_methods
  end

  class ListFulfillmentOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the product for which to list fulfillment
    # options.
    member product_id : ::String, "productId", required: true

    # The maximum number of fulfillment options to return in each call. If
    # you omit this field, the default is 25. Use `nextToken` to retrieve
    # the next page.
    member max_results : ::Int32, "maxResults"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFulfillmentOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fulfillment options available for the product. Each option
    # describes how you can deploy or access the product.
    member fulfillment_options : ::Array(AWS::MarketplaceDiscovery::FulfillmentOption::Type), "fulfillmentOptions", converter: AWS::MarketplaceDiscovery::FulfillmentOption::JSONArrayConverter, required: true

    member locale : ::String, "locale"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the listing and attribute types to retrieve.
  class ListListingAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # **Required.**
    # The unique identifier of the listing whose attributes are requested.
    member listing_id : ::String, "listingId", required: true

    # **Required.**
    # The attribute types to retrieve. Specify one or more of the following
    # values:
    #
    # CASE_STUDY
    #
    # Case studies associated with the listing.
    #
    # SPECIALIZATION_DETAIL
    #
    # Specializations earned for the listing.
    #
    # TRUST_CENTER_CERTIFICATION
    #
    # Trust center certifications associated with the listing.
    #
    # TRUST_CENTER_CONTROL
    #
    # Trust center controls associated with the listing.
    #
    # TRUST_CENTER_DOCUMENT
    #
    # Trust center documents associated with the listing.
    #
    # TRUST_CENTER_FAQ
    #
    # The trust center FAQ associated with the listing.
    #
    # TRUST_CENTER_SOURCE
    #
    # Trust center sources associated with the listing.
    #
    # TRUST_CENTER_UPDATE
    #
    # Trust center updates associated with the listing.
    #
    # The order of these values does not control the order of attribute
    # types in the response.
    member attribute_types : ::Array((AWS::MarketplaceDiscovery::ListingAttributeType | ::String)), "attributeTypes", converter: ::JSON::ArrayConverter(AWS::MarketplaceDiscovery::Converters::ListingAttributeType), required: true

    # The maximum number of attributes to return in each call. If you omit
    # this field, the default is 25. Use `nextToken` to retrieve the next
    # page.
    member max_results : ::Int32, "maxResults"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the requested listing attributes and pagination information.
  class ListListingAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested attributes. Each entry contains one attribute type.
    #
    # The order of attribute types in this list is not guaranteed.
    member listing_attributes : ::Array(AWS::MarketplaceDiscovery::ListingAttributeResults::Type), "listingAttributes", converter: AWS::MarketplaceDiscovery::ListingAttributeResults::JSONArrayConverter, required: true

    # The locale of the returned content. See `Locale` for details.
    member locale : ::String, "locale"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPurchaseOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # Filters to narrow the results. A result must match every filter.
    # Within one filter, a result matches if it has any of the values.
    member filters : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionFilter), "filters"

    # The maximum number of purchase options to return in each call. If you
    # omit this field, the default is 25. Use `nextToken` to retrieve the
    # next page.
    member max_results : ::Int32, "maxResults"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPurchaseOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The purchase options available to you. Each option is an offer for a
    # single product, an offer set spanning multiple products, or a
    # principal offer whose terms apply across multiple products.
    member purchase_options : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionSummary), "purchaseOptions"

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A product and offer associated with a listing.
  class ListingAssociatedEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the product associated with the listing.
    member product : AWS::MarketplaceDiscovery::ProductInformation, "product"

    # Information about the default offer associated with the listing.
    member offer : AWS::MarketplaceDiscovery::OfferInformation, "offer"

    define_shape_methods
  end

  # An attribute associated with a listing. Each entry contains one attribute
  # type.
  module ListingAttributeResults
    module Readers
      define_variant_readers(
        {as_case_study, Variants::CaseStudy, AWS::MarketplaceDiscovery::CaseStudy},
        {as_specialization_detail, Variants::SpecializationDetail, AWS::MarketplaceDiscovery::SpecializationDetail::Type},
        {as_trust_center_source, Variants::TrustCenterSource, AWS::MarketplaceDiscovery::TrustCenterSource},
        {as_trust_center_certification, Variants::TrustCenterCertification, AWS::MarketplaceDiscovery::TrustCenterCertificationAttribute},
        {as_trust_center_document, Variants::TrustCenterDocument, AWS::MarketplaceDiscovery::TrustCenterDocumentAttribute},
        {as_trust_center_control, Variants::TrustCenterControl, AWS::MarketplaceDiscovery::TrustCenterControl},
        {as_trust_center_faq, Variants::TrustCenterFaq, AWS::MarketplaceDiscovery::TrustCenterFaqAttribute},
        {as_trust_center_update, Variants::TrustCenterUpdate, AWS::MarketplaceDiscovery::TrustCenterUpdateAttribute},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A case study associated with the listing.
      class CaseStudy
        getter value : AWS::MarketplaceDiscovery::CaseStudy

        def initialize(@value : AWS::MarketplaceDiscovery::CaseStudy)
        end

        include Readers
        override_variant_reader(as_case_study, AWS::MarketplaceDiscovery::CaseStudy)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::CaseStudy.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A specialization earned for the listing. Each result is either a
      # specialization or a category under a specialization.
      class SpecializationDetail
        getter value : AWS::MarketplaceDiscovery::SpecializationDetail::Type

        def initialize(@value : AWS::MarketplaceDiscovery::SpecializationDetail::Type)
        end

        include Readers
        override_variant_reader(as_specialization_detail, AWS::MarketplaceDiscovery::SpecializationDetail::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::SpecializationDetail.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::MarketplaceDiscovery::SpecializationDetail.to_json(value, json)
        end
      end

      # A trust center source associated with the listing.
      class TrustCenterSource
        getter value : AWS::MarketplaceDiscovery::TrustCenterSource

        def initialize(@value : AWS::MarketplaceDiscovery::TrustCenterSource)
        end

        include Readers
        override_variant_reader(as_trust_center_source, AWS::MarketplaceDiscovery::TrustCenterSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::TrustCenterSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A trust center certification associated with the listing.
      class TrustCenterCertification
        getter value : AWS::MarketplaceDiscovery::TrustCenterCertificationAttribute

        def initialize(@value : AWS::MarketplaceDiscovery::TrustCenterCertificationAttribute)
        end

        include Readers
        override_variant_reader(as_trust_center_certification, AWS::MarketplaceDiscovery::TrustCenterCertificationAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::TrustCenterCertificationAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A trust center document associated with the listing.
      class TrustCenterDocument
        getter value : AWS::MarketplaceDiscovery::TrustCenterDocumentAttribute

        def initialize(@value : AWS::MarketplaceDiscovery::TrustCenterDocumentAttribute)
        end

        include Readers
        override_variant_reader(as_trust_center_document, AWS::MarketplaceDiscovery::TrustCenterDocumentAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::TrustCenterDocumentAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A trust center control associated with the listing.
      class TrustCenterControl
        getter value : AWS::MarketplaceDiscovery::TrustCenterControl

        def initialize(@value : AWS::MarketplaceDiscovery::TrustCenterControl)
        end

        include Readers
        override_variant_reader(as_trust_center_control, AWS::MarketplaceDiscovery::TrustCenterControl)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::TrustCenterControl.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A trust center frequently asked question associated with the listing.
      class TrustCenterFaq
        getter value : AWS::MarketplaceDiscovery::TrustCenterFaqAttribute

        def initialize(@value : AWS::MarketplaceDiscovery::TrustCenterFaqAttribute)
        end

        include Readers
        override_variant_reader(as_trust_center_faq, AWS::MarketplaceDiscovery::TrustCenterFaqAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::TrustCenterFaqAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A trust center update associated with the listing.
      class TrustCenterUpdate
        getter value : AWS::MarketplaceDiscovery::TrustCenterUpdateAttribute

        def initialize(@value : AWS::MarketplaceDiscovery::TrustCenterUpdateAttribute)
        end

        include Readers
        override_variant_reader(as_trust_center_update, AWS::MarketplaceDiscovery::TrustCenterUpdateAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::TrustCenterUpdateAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CaseStudy | Variants::SpecializationDetail | Variants::TrustCenterSource | Variants::TrustCenterCertification | Variants::TrustCenterDocument | Variants::TrustCenterControl | Variants::TrustCenterFaq | Variants::TrustCenterUpdate | Unknown

    define_variant_factories(
      {case_study, CaseStudy, AWS::MarketplaceDiscovery::CaseStudy},
      {specialization_detail, SpecializationDetail, AWS::MarketplaceDiscovery::SpecializationDetail::Type},
      {trust_center_source, TrustCenterSource, AWS::MarketplaceDiscovery::TrustCenterSource},
      {trust_center_certification, TrustCenterCertification, AWS::MarketplaceDiscovery::TrustCenterCertificationAttribute},
      {trust_center_document, TrustCenterDocument, AWS::MarketplaceDiscovery::TrustCenterDocumentAttribute},
      {trust_center_control, TrustCenterControl, AWS::MarketplaceDiscovery::TrustCenterControl},
      {trust_center_faq, TrustCenterFaq, AWS::MarketplaceDiscovery::TrustCenterFaqAttribute},
      {trust_center_update, TrustCenterUpdate, AWS::MarketplaceDiscovery::TrustCenterUpdateAttribute},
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
                 when "caseStudy"                then Variants::CaseStudy.new(pull)
                 when "specializationDetail"     then Variants::SpecializationDetail.new(pull)
                 when "trustCenterSource"        then Variants::TrustCenterSource.new(pull)
                 when "trustCenterCertification" then Variants::TrustCenterCertification.new(pull)
                 when "trustCenterDocument"      then Variants::TrustCenterDocument.new(pull)
                 when "trustCenterControl"       then Variants::TrustCenterControl.new(pull)
                 when "trustCenterFaq"           then Variants::TrustCenterFaq.new(pull)
                 when "trustCenterUpdate"        then Variants::TrustCenterUpdate.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ListingAttributeResults",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ListingAttributeResults",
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
              in Variants::CaseStudy                then "caseStudy"
              in Variants::SpecializationDetail     then "specializationDetail"
              in Variants::TrustCenterSource        then "trustCenterSource"
              in Variants::TrustCenterCertification then "trustCenterCertification"
              in Variants::TrustCenterDocument      then "trustCenterDocument"
              in Variants::TrustCenterControl       then "trustCenterControl"
              in Variants::TrustCenterFaq           then "trustCenterFaq"
              in Variants::TrustCenterUpdate        then "trustCenterUpdate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::ListingAttributeResults::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::ListingAttributeResults.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::ListingAttributeResults.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::ListingAttributeResults.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::ListingAttributeResults.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of a listing attribute. This field has one of the following
  # values:
  #
  # CASE_STUDY
  #
  # Case studies associated with the listing.
  #
  # SPECIALIZATION_DETAIL
  #
  # Specializations earned for the listing.
  #
  # TRUST_CENTER_CERTIFICATION
  #
  # Trust center certifications associated with the listing.
  #
  # TRUST_CENTER_CONTROL
  #
  # Trust center controls associated with the listing.
  #
  # TRUST_CENTER_DOCUMENT
  #
  # Trust center documents associated with the listing.
  #
  # TRUST_CENTER_FAQ
  #
  # The trust center FAQ associated with the listing.
  #
  # TRUST_CENTER_SOURCE
  #
  # Trust center sources associated with the listing.
  #
  # TRUST_CENTER_UPDATE
  #
  # Trust center updates associated with the listing.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ListingAttributeType, ListingAttributeType,
    {CaseStudy, "CASE_STUDY", ""},
    {SpecializationDetail, "SPECIALIZATION_DETAIL", ""},
    {TrustCenterSource, "TRUST_CENTER_SOURCE", ""},
    {TrustCenterCertification, "TRUST_CENTER_CERTIFICATION", ""},
    {TrustCenterDocument, "TRUST_CENTER_DOCUMENT", ""},
    {TrustCenterControl, "TRUST_CENTER_CONTROL", ""},
    {TrustCenterFaq, "TRUST_CENTER_FAQ", ""},
    {TrustCenterUpdate, "TRUST_CENTER_UPDATE", ""},
  )

  # A badge indicating a special attribute of a listing, such as free tier
  # eligibility or Quick Launch support.
  class ListingBadge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The human-readable name of the badge.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The machine-readable type of the badge. See `ListingBadgeType` for the
    # values.
    member badge_type : (AWS::MarketplaceDiscovery::ListingBadgeType | ::String), "badgeType", converter: AWS::MarketplaceDiscovery::Converters::ListingBadgeType, required: true

    define_shape_methods
  end

  # The type of a listing badge. This field has one of the following values:
  #
  # AWS_FREE_TIER
  #
  # The listing is eligible for the AWS Free Tier.
  #
  # DEPLOYED_ON_AWS
  #
  # The products in the listing are deployed on AWS infrastructure.
  #
  # FREE_TRIAL
  #
  # The listing offers a free trial.
  #
  # MULTI_PRODUCT
  #
  # The listing is a multi-product solution.
  #
  # QUICK_LAUNCH
  #
  # The listing supports Quick Launch, an AWS Marketplace deployment option
  # that reduces the time, resources, and steps required to configure,
  # deploy, and launch the software.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ListingBadgeType, ListingBadgeType,
    {AwsFreeTier, "AWS_FREE_TIER", ""},
    {FreeTrial, "FREE_TRIAL", ""},
    {DeployedOnAws, "DEPLOYED_ON_AWS", ""},
    {QuickLaunch, "QUICK_LAUNCH", ""},
    {MultiProduct, "MULTI_PRODUCT", ""},
  )

  # A facet value with display information and a count of matching listings.
  # Used to build filter and browse experiences.
  class ListingFacet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The internal value used for filtering when passed back in a search
    # filter.
    member value : ::String, "value", required: true

    # **Required.**
    # The human-readable name of the facet value, suitable for display in a
    # user interface.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The number of listings matching this facet value.
    member count : ::Int64, "count", required: true

    # The parent facet value for hierarchical facets, such as subcategories.
    member parent : ::String, "parent"

    define_shape_methods
  end

  # Summary information about a listing returned by search operations,
  # including the listing name, description, badges, categories, pricing
  # models, reviews, and associated products.
  class ListingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the listing.
    member listing_id : ::String, "listingId", required: true

    # **Required.**
    # The human-readable display name of the listing.
    member listing_name : ::String, "listingName", required: true

    # **Required.**
    # The entity who created and published the listing.
    member publisher : AWS::MarketplaceDiscovery::SellerInformation, "publisher", required: true

    # **Required.**
    # A summary of fulfillment options available for the listing.
    member fulfillment_option_summaries : ::Array(AWS::MarketplaceDiscovery::FulfillmentOptionSummary), "fulfillmentOptionSummaries", required: true

    # **Required.**
    # The name of the catalog that the listing belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # A 1–3 sentence summary describing the key aspects of the listing.
    member short_description : ::String, "shortDescription", required: true

    # **Required.**
    # The URL of the logo thumbnail image for the listing.
    member logo_thumbnail_url : ::String, "logoThumbnailUrl", required: true

    # **Required.**
    # The categories that classify this listing into logical groups.
    member categories : ::Array(AWS::MarketplaceDiscovery::Category), "categories", required: true

    # **Required.**
    # Badges indicating special attributes of the listing.
    member badges : ::Array(AWS::MarketplaceDiscovery::ListingBadge), "badges", required: true

    # **Required.**
    # A summary of customer reviews for the listing.
    member review_summary : AWS::MarketplaceDiscovery::ReviewSummary, "reviewSummary", required: true

    # **Required.**
    # The pricing models for offers associated with this listing.
    member pricing_models : ::Array(AWS::MarketplaceDiscovery::PricingModel), "pricingModels", required: true

    # **Required.**
    # The pricing units that define the billing dimensions for offers
    # associated with this listing.
    member pricing_units : ::Array(AWS::MarketplaceDiscovery::PricingUnit), "pricingUnits", required: true

    # **Required.**
    # The products associated with this listing.
    member associated_entities : ::Array(AWS::MarketplaceDiscovery::ListingSummaryAssociatedEntity), "associatedEntities", required: true

    # A summary of trust center sources and certifications associated with
    # the listing.
    member trust_center_summary : AWS::MarketplaceDiscovery::TrustCenterSummary, "trustCenterSummary"

    # A summary of the case studies associated with the listing. Retrieve
    # the case studies with `ListListingAttributes`.
    member case_studies_summary : AWS::MarketplaceDiscovery::CaseStudiesSummary, "caseStudiesSummary"

    # A summary of the use cases the listing is written for: the name and
    # identifier of each, without descriptions. The summary is empty when
    # the listing has none.
    member use_case_summary : AWS::MarketplaceDiscovery::UseCaseSummary, "useCaseSummary"

    # The seller engagement options available for this listing, such as
    # buying now, requesting a private offer, or requesting a demo.
    member seller_engagements : ::Array(AWS::MarketplaceDiscovery::SellerEngagement), "sellerEngagements"

    # The payment protocols that the listing supports.
    member payment_protocols : ::Array(AWS::MarketplaceDiscovery::PaymentProtocol), "paymentProtocols"

    define_shape_methods
  end

  # A product associated with a listing summary.
  class ListingSummaryAssociatedEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the associated product.
    member product : AWS::MarketplaceDiscovery::ProductInformation, "product"

    define_shape_methods
  end

  # Describes a net payment term that sets how many days after the invoice
  # date the payment is due.
  class NetPaymentTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # The duration after invoice date by which payment is due.
    member payment_due_period : ::String, "paymentDuePeriod", required: true

    define_shape_methods
  end

  # A product and optional offer set associated with an offer.
  class OfferAssociatedEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the product associated with the offer.
    member product : AWS::MarketplaceDiscovery::ProductInformation, "product", required: true

    # Information about the offer set, if the offer is part of a bundled
    # offer set.
    member offer_set : AWS::MarketplaceDiscovery::OfferSetInformation, "offerSet"

    define_shape_methods
  end

  # Summary information about an offer, including the offer identifier,
  # name, and seller of record.
  class OfferInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the offer.
    member offer_id : ::String, "offerId", required: true

    # **Required.**
    # The entity responsible for selling the product under this offer.
    member seller_of_record : AWS::MarketplaceDiscovery::SellerInformation, "sellerOfRecord", required: true

    # The display name of the offer.
    member offer_name : ::String, "offerName"

    define_shape_methods
  end

  # A product and offer associated with an offer set.
  class OfferSetAssociatedEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the product associated with the offer set.
    member product : AWS::MarketplaceDiscovery::ProductInformation, "product", required: true

    # **Required.**
    # Information about the offer associated with the offer set.
    member offer : AWS::MarketplaceDiscovery::OfferInformation, "offer", required: true

    define_shape_methods
  end

  # Summary information about an offer set, including the identifier and
  # seller of record.
  class OfferSetInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the offer set.
    member offer_set_id : ::String, "offerSetId", required: true

    # **Required.**
    # The entity responsible for selling the products under this offer set.
    member seller_of_record : AWS::MarketplaceDiscovery::SellerInformation, "sellerOfRecord", required: true

    define_shape_methods
  end

  # A term attached to an offer. Each element contains exactly one term type,
  # such as a pricing term, legal term, or payment schedule term.
  module OfferTerm
    module Readers
      define_variant_readers(
        {as_byol_pricing_term, Variants::ByolPricingTerm, AWS::MarketplaceDiscovery::ByolPricingTerm},
        {as_configurable_upfront_pricing_term, Variants::ConfigurableUpfrontPricingTerm, AWS::MarketplaceDiscovery::ConfigurableUpfrontPricingTerm},
        {as_fixed_upfront_pricing_term, Variants::FixedUpfrontPricingTerm, AWS::MarketplaceDiscovery::FixedUpfrontPricingTerm},
        {as_free_trial_pricing_term, Variants::FreeTrialPricingTerm, AWS::MarketplaceDiscovery::FreeTrialPricingTerm},
        {as_legal_term, Variants::LegalTerm, AWS::MarketplaceDiscovery::LegalTerm},
        {as_payment_schedule_term, Variants::PaymentScheduleTerm, AWS::MarketplaceDiscovery::PaymentScheduleTerm},
        {as_recurring_payment_term, Variants::RecurringPaymentTerm, AWS::MarketplaceDiscovery::RecurringPaymentTerm},
        {as_renewal_term, Variants::RenewalTerm, AWS::MarketplaceDiscovery::RenewalTerm},
        {as_support_term, Variants::SupportTerm, AWS::MarketplaceDiscovery::SupportTerm},
        {as_usage_based_pricing_term, Variants::UsageBasedPricingTerm, AWS::MarketplaceDiscovery::UsageBasedPricingTerm},
        {as_validity_term, Variants::ValidityTerm, AWS::MarketplaceDiscovery::ValidityTerm},
        {as_variable_payment_term, Variants::VariablePaymentTerm, AWS::MarketplaceDiscovery::VariablePaymentTerm},
        {as_net_payment_term, Variants::NetPaymentTerm, AWS::MarketplaceDiscovery::NetPaymentTerm},
        {as_commitment_term, Variants::CommitmentTerm, AWS::MarketplaceDiscovery::CommitmentTerm},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ByolPricingTerm
        getter value : AWS::MarketplaceDiscovery::ByolPricingTerm

        def initialize(@value : AWS::MarketplaceDiscovery::ByolPricingTerm)
        end

        include Readers
        override_variant_reader(as_byol_pricing_term, AWS::MarketplaceDiscovery::ByolPricingTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ByolPricingTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConfigurableUpfrontPricingTerm
        getter value : AWS::MarketplaceDiscovery::ConfigurableUpfrontPricingTerm

        def initialize(@value : AWS::MarketplaceDiscovery::ConfigurableUpfrontPricingTerm)
        end

        include Readers
        override_variant_reader(as_configurable_upfront_pricing_term, AWS::MarketplaceDiscovery::ConfigurableUpfrontPricingTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ConfigurableUpfrontPricingTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class FixedUpfrontPricingTerm
        getter value : AWS::MarketplaceDiscovery::FixedUpfrontPricingTerm

        def initialize(@value : AWS::MarketplaceDiscovery::FixedUpfrontPricingTerm)
        end

        include Readers
        override_variant_reader(as_fixed_upfront_pricing_term, AWS::MarketplaceDiscovery::FixedUpfrontPricingTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::FixedUpfrontPricingTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class FreeTrialPricingTerm
        getter value : AWS::MarketplaceDiscovery::FreeTrialPricingTerm

        def initialize(@value : AWS::MarketplaceDiscovery::FreeTrialPricingTerm)
        end

        include Readers
        override_variant_reader(as_free_trial_pricing_term, AWS::MarketplaceDiscovery::FreeTrialPricingTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::FreeTrialPricingTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class LegalTerm
        getter value : AWS::MarketplaceDiscovery::LegalTerm

        def initialize(@value : AWS::MarketplaceDiscovery::LegalTerm)
        end

        include Readers
        override_variant_reader(as_legal_term, AWS::MarketplaceDiscovery::LegalTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::LegalTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class PaymentScheduleTerm
        getter value : AWS::MarketplaceDiscovery::PaymentScheduleTerm

        def initialize(@value : AWS::MarketplaceDiscovery::PaymentScheduleTerm)
        end

        include Readers
        override_variant_reader(as_payment_schedule_term, AWS::MarketplaceDiscovery::PaymentScheduleTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::PaymentScheduleTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class RecurringPaymentTerm
        getter value : AWS::MarketplaceDiscovery::RecurringPaymentTerm

        def initialize(@value : AWS::MarketplaceDiscovery::RecurringPaymentTerm)
        end

        include Readers
        override_variant_reader(as_recurring_payment_term, AWS::MarketplaceDiscovery::RecurringPaymentTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::RecurringPaymentTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class RenewalTerm
        getter value : AWS::MarketplaceDiscovery::RenewalTerm

        def initialize(@value : AWS::MarketplaceDiscovery::RenewalTerm)
        end

        include Readers
        override_variant_reader(as_renewal_term, AWS::MarketplaceDiscovery::RenewalTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::RenewalTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class SupportTerm
        getter value : AWS::MarketplaceDiscovery::SupportTerm

        def initialize(@value : AWS::MarketplaceDiscovery::SupportTerm)
        end

        include Readers
        override_variant_reader(as_support_term, AWS::MarketplaceDiscovery::SupportTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::SupportTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class UsageBasedPricingTerm
        getter value : AWS::MarketplaceDiscovery::UsageBasedPricingTerm

        def initialize(@value : AWS::MarketplaceDiscovery::UsageBasedPricingTerm)
        end

        include Readers
        override_variant_reader(as_usage_based_pricing_term, AWS::MarketplaceDiscovery::UsageBasedPricingTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::UsageBasedPricingTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ValidityTerm
        getter value : AWS::MarketplaceDiscovery::ValidityTerm

        def initialize(@value : AWS::MarketplaceDiscovery::ValidityTerm)
        end

        include Readers
        override_variant_reader(as_validity_term, AWS::MarketplaceDiscovery::ValidityTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ValidityTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class VariablePaymentTerm
        getter value : AWS::MarketplaceDiscovery::VariablePaymentTerm

        def initialize(@value : AWS::MarketplaceDiscovery::VariablePaymentTerm)
        end

        include Readers
        override_variant_reader(as_variable_payment_term, AWS::MarketplaceDiscovery::VariablePaymentTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::VariablePaymentTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A net payment term.
      class NetPaymentTerm
        getter value : AWS::MarketplaceDiscovery::NetPaymentTerm

        def initialize(@value : AWS::MarketplaceDiscovery::NetPaymentTerm)
        end

        include Readers
        override_variant_reader(as_net_payment_term, AWS::MarketplaceDiscovery::NetPaymentTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::NetPaymentTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class CommitmentTerm
        getter value : AWS::MarketplaceDiscovery::CommitmentTerm

        def initialize(@value : AWS::MarketplaceDiscovery::CommitmentTerm)
        end

        include Readers
        override_variant_reader(as_commitment_term, AWS::MarketplaceDiscovery::CommitmentTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::CommitmentTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ByolPricingTerm | Variants::ConfigurableUpfrontPricingTerm | Variants::FixedUpfrontPricingTerm | Variants::FreeTrialPricingTerm | Variants::LegalTerm | Variants::PaymentScheduleTerm | Variants::RecurringPaymentTerm | Variants::RenewalTerm | Variants::SupportTerm | Variants::UsageBasedPricingTerm | Variants::ValidityTerm | Variants::VariablePaymentTerm | Variants::NetPaymentTerm | Variants::CommitmentTerm | Unknown

    define_variant_factories(
      {byol_pricing_term, ByolPricingTerm, AWS::MarketplaceDiscovery::ByolPricingTerm},
      {configurable_upfront_pricing_term, ConfigurableUpfrontPricingTerm, AWS::MarketplaceDiscovery::ConfigurableUpfrontPricingTerm},
      {fixed_upfront_pricing_term, FixedUpfrontPricingTerm, AWS::MarketplaceDiscovery::FixedUpfrontPricingTerm},
      {free_trial_pricing_term, FreeTrialPricingTerm, AWS::MarketplaceDiscovery::FreeTrialPricingTerm},
      {legal_term, LegalTerm, AWS::MarketplaceDiscovery::LegalTerm},
      {payment_schedule_term, PaymentScheduleTerm, AWS::MarketplaceDiscovery::PaymentScheduleTerm},
      {recurring_payment_term, RecurringPaymentTerm, AWS::MarketplaceDiscovery::RecurringPaymentTerm},
      {renewal_term, RenewalTerm, AWS::MarketplaceDiscovery::RenewalTerm},
      {support_term, SupportTerm, AWS::MarketplaceDiscovery::SupportTerm},
      {usage_based_pricing_term, UsageBasedPricingTerm, AWS::MarketplaceDiscovery::UsageBasedPricingTerm},
      {validity_term, ValidityTerm, AWS::MarketplaceDiscovery::ValidityTerm},
      {variable_payment_term, VariablePaymentTerm, AWS::MarketplaceDiscovery::VariablePaymentTerm},
      {net_payment_term, NetPaymentTerm, AWS::MarketplaceDiscovery::NetPaymentTerm},
      {commitment_term, CommitmentTerm, AWS::MarketplaceDiscovery::CommitmentTerm},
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
                 when "byolPricingTerm"                then Variants::ByolPricingTerm.new(pull)
                 when "configurableUpfrontPricingTerm" then Variants::ConfigurableUpfrontPricingTerm.new(pull)
                 when "fixedUpfrontPricingTerm"        then Variants::FixedUpfrontPricingTerm.new(pull)
                 when "freeTrialPricingTerm"           then Variants::FreeTrialPricingTerm.new(pull)
                 when "legalTerm"                      then Variants::LegalTerm.new(pull)
                 when "paymentScheduleTerm"            then Variants::PaymentScheduleTerm.new(pull)
                 when "recurringPaymentTerm"           then Variants::RecurringPaymentTerm.new(pull)
                 when "renewalTerm"                    then Variants::RenewalTerm.new(pull)
                 when "supportTerm"                    then Variants::SupportTerm.new(pull)
                 when "usageBasedPricingTerm"          then Variants::UsageBasedPricingTerm.new(pull)
                 when "validityTerm"                   then Variants::ValidityTerm.new(pull)
                 when "variablePaymentTerm"            then Variants::VariablePaymentTerm.new(pull)
                 when "netPaymentTerm"                 then Variants::NetPaymentTerm.new(pull)
                 when "commitmentTerm"                 then Variants::CommitmentTerm.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OfferTerm",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OfferTerm",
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
              in Variants::ByolPricingTerm                then "byolPricingTerm"
              in Variants::ConfigurableUpfrontPricingTerm then "configurableUpfrontPricingTerm"
              in Variants::FixedUpfrontPricingTerm        then "fixedUpfrontPricingTerm"
              in Variants::FreeTrialPricingTerm           then "freeTrialPricingTerm"
              in Variants::LegalTerm                      then "legalTerm"
              in Variants::PaymentScheduleTerm            then "paymentScheduleTerm"
              in Variants::RecurringPaymentTerm           then "recurringPaymentTerm"
              in Variants::RenewalTerm                    then "renewalTerm"
              in Variants::SupportTerm                    then "supportTerm"
              in Variants::UsageBasedPricingTerm          then "usageBasedPricingTerm"
              in Variants::ValidityTerm                   then "validityTerm"
              in Variants::VariablePaymentTerm            then "variablePaymentTerm"
              in Variants::NetPaymentTerm                 then "netPaymentTerm"
              in Variants::CommitmentTerm                 then "commitmentTerm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::OfferTerm::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::OfferTerm.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::OfferTerm.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::OfferTerm.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::OfferTerm.to_json(__v, json) } }
        end
      end
    end
  end

  # A payment protocol that a listing supports.
  class PaymentProtocol
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable value of the payment protocol.
    member payment_protocol_type : (AWS::MarketplaceDiscovery::PaymentProtocolType | ::String), "paymentProtocolType", converter: AWS::MarketplaceDiscovery::Converters::PaymentProtocolType, required: true

    # **Required.**
    # The human-readable name of the payment protocol.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  # The type of payment protocol.
  #
  # X402
  #
  # The x402 payment protocol.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PaymentProtocolType, PaymentProtocolType,
    {X402, "X402", ""},
  )

  # A single installment entry in the renewal payment schedule.
  class PaymentScheduleEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The relative offset from the renewal agreement start date when this
    # installment is due, represented in ISO 8601 duration format (for
    # example, P1M or P30D).
    member charge_date_offset : ::String, "chargeDateOffset", required: true

    # **Required.**
    # The percentage of the increased Total Contract Value (TCV) to charge
    # in this installment. All entries in a schedule sum to 100.00.
    member charge_percentage : ::String, "chargePercentage", required: true

    # The optional calendar day of month on which the charge occurs. When
    # absent, the charge day is derived from `chargeDateOffset`. For months
    # with fewer days than the specified day, the charge occurs on the last
    # day of the month. For example, if `dayOfMonth` is 31, the charge in
    # April occurs on April 30.
    member day_of_month : ::Int32, "dayOfMonth"

    define_shape_methods
  end

  # Describes a payment schedule term with installment payments at specified
  # dates.
  class PaymentScheduleTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # Defines the currency for the prices in this term.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The payment schedule installments, each with a charge date and amount.
    member schedule : ::Array(AWS::MarketplaceDiscovery::ScheduleItem), "schedule", required: true

    define_shape_methods
  end

  # A template for the payment schedule term on the renewal offer.
  class PaymentScheduleTermTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An ordered list of installment entries for the renewal payment
    # schedule.
    member schedule : ::Array(AWS::MarketplaceDiscovery::PaymentScheduleEntry), "schedule", required: true

    define_shape_methods
  end

  # A price increase percentage range with minimum, maximum, and default
  # values.
  class PercentageRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum percentage by which the price can increase at each renewal
    # cycle.
    member minimum_value : ::String, "minimumValue", required: true

    # **Required.**
    # The maximum percentage by which the price can increase at each renewal
    # cycle.
    member maximum_value : ::String, "maximumValue", required: true

    # **Required.**
    # The percentage increase applied by default when no other value is
    # finalized before the adjustment deadline. Falls between `minimumValue`
    # and `maximumValue`.
    member default_value : ::String, "defaultValue", required: true

    define_shape_methods
  end

  # The pricing adjustment that applies at each renewal cycle, expressed as
  # either a fixed percentage or a percentage range. Exactly one of the
  # following members is present:
  #
  # fixedPercentage
  #
  # A single fixed percentage applied uniformly at every renewal cycle.
  #
  # percentageRange
  #
  # A percentage range with minimum, maximum, and default values that bound
  # the price increase at each renewal cycle.
  module PriceIncrease
    module Readers
      define_variant_readers(
        {as_fixed_percentage, Variants::FixedPercentage, AWS::MarketplaceDiscovery::FixedPercentage},
        {as_percentage_range, Variants::PercentageRange, AWS::MarketplaceDiscovery::PercentageRange},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single fixed percentage applied uniformly at every renewal cycle.
      class FixedPercentage
        getter value : AWS::MarketplaceDiscovery::FixedPercentage

        def initialize(@value : AWS::MarketplaceDiscovery::FixedPercentage)
        end

        include Readers
        override_variant_reader(as_fixed_percentage, AWS::MarketplaceDiscovery::FixedPercentage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::FixedPercentage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A percentage band with minimum, maximum, and default values that bound
      # the price increase at each renewal cycle.
      class PercentageRange
        getter value : AWS::MarketplaceDiscovery::PercentageRange

        def initialize(@value : AWS::MarketplaceDiscovery::PercentageRange)
        end

        include Readers
        override_variant_reader(as_percentage_range, AWS::MarketplaceDiscovery::PercentageRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::PercentageRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FixedPercentage | Variants::PercentageRange | Unknown

    define_variant_factories(
      {fixed_percentage, FixedPercentage, AWS::MarketplaceDiscovery::FixedPercentage},
      {percentage_range, PercentageRange, AWS::MarketplaceDiscovery::PercentageRange},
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
                 when "fixedPercentage" then Variants::FixedPercentage.new(pull)
                 when "percentageRange" then Variants::PercentageRange.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PriceIncrease",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PriceIncrease",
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
              in Variants::FixedPercentage then "fixedPercentage"
              in Variants::PercentageRange then "percentageRange"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::PriceIncrease::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::PriceIncrease.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::PriceIncrease.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::PriceIncrease.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::PriceIncrease.to_json(__v, json) } }
        end
      end
    end
  end

  # Indicates whether price protection is enabled for a discount rule.
  #
  # Enabled
  #
  # Price protection is enabled.
  #
  # Disabled
  #
  # Price protection is disabled.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PriceProtection, PriceProtection,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # A pricing model that determines how you are charged for a listing, such
  # as usage-based, contract, Bring Your Own License (BYOL), or free.
  class PricingModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable type of the pricing model. See `PricingModelType`
    # for the values.
    member pricing_model_type : (AWS::MarketplaceDiscovery::PricingModelType | ::String), "pricingModelType", converter: AWS::MarketplaceDiscovery::Converters::PricingModelType, required: true

    # **Required.**
    # The human-readable name of the pricing model.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  # The type of a pricing model. This field has one of the following values:
  #
  # BYOL
  #
  # You bring your own license to use the product.
  #
  # CONTRACT
  #
  # You pay in advance for the use of the product, or on a flexible payment
  # schedule. You can also pay for additional usage beyond the contract.
  #
  # FREE
  #
  # You pay nothing for the product. No pricing term or payment schedule
  # term has a non-zero rate.
  #
  # USAGE
  #
  # You pay for your usage of the product.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PricingModelType, PricingModelType,
    {Usage, "USAGE", ""},
    {Contract, "CONTRACT", ""},
    {Byol, "BYOL", ""},
    {Free, "FREE", ""},
  )

  # A pricing unit that defines the billing dimension for a listing, such as
  # users, hosts, bandwidth, or data.
  class PricingUnit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable type of the pricing unit.
    member pricing_unit_type : (AWS::MarketplaceDiscovery::PricingUnitType | ::String), "pricingUnitType", converter: AWS::MarketplaceDiscovery::Converters::PricingUnitType, required: true

    # **Required.**
    # The human-readable name of the pricing unit.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PricingUnitType, PricingUnitType,
    {Users, "USERS", ""},
    {Hosts, "HOSTS", ""},
    {Bandwidth, "BANDWIDTH", ""},
    {Data, "DATA", ""},
    {Tiers, "TIERS", ""},
    {Requests, "REQUESTS", ""},
    {Units, "UNITS", ""},
  )

  # A term attached to a principal offer. Each element contains exactly one
  # term type, such as a discount pricing term, validity term, or legal term.
  module PrincipalOfferTerm
    module Readers
      define_variant_readers(
        {as_discount_pricing_term, Variants::DiscountPricingTerm, AWS::MarketplaceDiscovery::DiscountPricingTerm},
        {as_validity_term, Variants::ValidityTerm, AWS::MarketplaceDiscovery::ValidityTerm},
        {as_legal_term, Variants::LegalTerm, AWS::MarketplaceDiscovery::LegalTerm},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A discount pricing term defining per-product, per-dimension discount
      # percentages.
      class DiscountPricingTerm
        getter value : AWS::MarketplaceDiscovery::DiscountPricingTerm

        def initialize(@value : AWS::MarketplaceDiscovery::DiscountPricingTerm)
        end

        include Readers
        override_variant_reader(as_discount_pricing_term, AWS::MarketplaceDiscovery::DiscountPricingTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::DiscountPricingTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A validity term specifying the duration or date range of the
      # agreement.
      class ValidityTerm
        getter value : AWS::MarketplaceDiscovery::ValidityTerm

        def initialize(@value : AWS::MarketplaceDiscovery::ValidityTerm)
        end

        include Readers
        override_variant_reader(as_validity_term, AWS::MarketplaceDiscovery::ValidityTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::ValidityTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A legal term containing documents proposed to you.
      class LegalTerm
        getter value : AWS::MarketplaceDiscovery::LegalTerm

        def initialize(@value : AWS::MarketplaceDiscovery::LegalTerm)
        end

        include Readers
        override_variant_reader(as_legal_term, AWS::MarketplaceDiscovery::LegalTerm)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::LegalTerm.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DiscountPricingTerm | Variants::ValidityTerm | Variants::LegalTerm | Unknown

    define_variant_factories(
      {discount_pricing_term, DiscountPricingTerm, AWS::MarketplaceDiscovery::DiscountPricingTerm},
      {validity_term, ValidityTerm, AWS::MarketplaceDiscovery::ValidityTerm},
      {legal_term, LegalTerm, AWS::MarketplaceDiscovery::LegalTerm},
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
                 when "discountPricingTerm" then Variants::DiscountPricingTerm.new(pull)
                 when "validityTerm"        then Variants::ValidityTerm.new(pull)
                 when "legalTerm"           then Variants::LegalTerm.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrincipalOfferTerm",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrincipalOfferTerm",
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
              in Variants::DiscountPricingTerm then "discountPricingTerm"
              in Variants::ValidityTerm        then "validityTerm"
              in Variants::LegalTerm           then "legalTerm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::PrincipalOfferTerm::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::PrincipalOfferTerm.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::PrincipalOfferTerm.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::PrincipalOfferTerm.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::PrincipalOfferTerm.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about a product, including the identifier, name, and
  # manufacturer.
  class ProductInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The human-readable display name of the product.
    member product_name : ::String, "productName", required: true

    # **Required.**
    # The entity who manufactured the product.
    member manufacturer : AWS::MarketplaceDiscovery::SellerInformation, "manufacturer", required: true

    define_shape_methods
  end

  # Describes a professional services fulfillment option.
  class ProfessionalServicesFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    define_shape_methods
  end

  # An embedded promotional image for a product.
  class PromotionalEmbeddedImage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title displayed when hovering over the image.
    member title : ::String, "title", required: true

    # **Required.**
    # The URL of the image file.
    member url : ::String, "url", required: true

    # An optional description of the image.
    member description : ::String, "description"

    define_shape_methods
  end

  # An embedded promotional video for a product.
  class PromotionalEmbeddedVideo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title displayed when hovering over the video.
    member title : ::String, "title", required: true

    # **Required.**
    # The URL of the video file.
    member url : ::String, "url", required: true

    # **Required.**
    # The URL of the high-resolution preview image for the video.
    member preview : ::String, "preview", required: true

    # **Required.**
    # The URL of the thumbnail image for the video.
    member thumbnail : ::String, "thumbnail", required: true

    # An optional description of the video.
    member description : ::String, "description"

    define_shape_methods
  end

  # Embedded promotional media for a product, such as images or videos. Each
  # element contains exactly one media type.
  module PromotionalMedia
    module Readers
      define_variant_readers(
        {as_embedded_image, Variants::EmbeddedImage, AWS::MarketplaceDiscovery::PromotionalEmbeddedImage},
        {as_embedded_video, Variants::EmbeddedVideo, AWS::MarketplaceDiscovery::PromotionalEmbeddedVideo},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class EmbeddedImage
        getter value : AWS::MarketplaceDiscovery::PromotionalEmbeddedImage

        def initialize(@value : AWS::MarketplaceDiscovery::PromotionalEmbeddedImage)
        end

        include Readers
        override_variant_reader(as_embedded_image, AWS::MarketplaceDiscovery::PromotionalEmbeddedImage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::PromotionalEmbeddedImage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class EmbeddedVideo
        getter value : AWS::MarketplaceDiscovery::PromotionalEmbeddedVideo

        def initialize(@value : AWS::MarketplaceDiscovery::PromotionalEmbeddedVideo)
        end

        include Readers
        override_variant_reader(as_embedded_video, AWS::MarketplaceDiscovery::PromotionalEmbeddedVideo)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::PromotionalEmbeddedVideo.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EmbeddedImage | Variants::EmbeddedVideo | Unknown

    define_variant_factories(
      {embedded_image, EmbeddedImage, AWS::MarketplaceDiscovery::PromotionalEmbeddedImage},
      {embedded_video, EmbeddedVideo, AWS::MarketplaceDiscovery::PromotionalEmbeddedVideo},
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
                 when "embeddedImage" then Variants::EmbeddedImage.new(pull)
                 when "embeddedVideo" then Variants::EmbeddedVideo.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PromotionalMedia",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PromotionalMedia",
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
              in Variants::EmbeddedImage then "embeddedImage"
              in Variants::EmbeddedVideo then "embeddedVideo"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::PromotionalMedia::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::PromotionalMedia.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::PromotionalMedia.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::PromotionalMedia.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::PromotionalMedia.to_json(__v, json) } }
        end
      end
    end
  end

  # An indicator describing a purchase characteristic, such as availability
  # for use without a subscription.
  class PurchaseIndicator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of purchase indicator.
    member indicator_type : (AWS::MarketplaceDiscovery::PurchaseIndicatorType | ::String), "indicatorType", converter: AWS::MarketplaceDiscovery::Converters::PurchaseIndicatorType, required: true

    define_shape_methods
  end

  # The type of purchase condition that applies to a product or listing.
  # This field has one of the following values:
  #
  # AVAILABLE_FOR_USE_WITHOUT_SUBSCRIPTION
  #
  # Indicates the product can be used without a subscription.
  #
  # NOT_AVAILABLE_FOR_SUBSCRIPTION
  #
  # Indicates the product is not available for new subscriptions.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PurchaseIndicatorType, PurchaseIndicatorType,
    {NotAvailableForSubscription, "NOT_AVAILABLE_FOR_SUBSCRIPTION", ""},
    {AvailableForUseWithoutSubscription, "AVAILABLE_FOR_USE_WITHOUT_SUBSCRIPTION", ""},
  )

  # A product, offer, and optional offer set associated with a purchase
  # option.
  class PurchaseOptionAssociatedEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the product associated with the purchase option.
    member product : AWS::MarketplaceDiscovery::ProductInformation, "product", required: true

    # **Required.**
    # Information about the offer associated with the purchase option.
    member offer : AWS::MarketplaceDiscovery::OfferInformation, "offer", required: true

    # Information about the offer set, if the purchase option is part of a
    # bundled offer set.
    member offer_set : AWS::MarketplaceDiscovery::OfferSetInformation, "offerSet"

    define_shape_methods
  end

  # A badge indicating a special attribute of a purchase option, such as
  # private pricing or future-dated.
  class PurchaseOptionBadge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The human-readable name of the badge.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The machine-readable type of the badge. See `PurchaseOptionBadgeType`
    # for the values.
    member badge_type : (AWS::MarketplaceDiscovery::PurchaseOptionBadgeType | ::String), "badgeType", converter: AWS::MarketplaceDiscovery::Converters::PurchaseOptionBadgeType, required: true

    define_shape_methods
  end

  # The type of a purchase option badge. This field has one of the following
  # values:
  #
  # AMENDMENT
  #
  # The purchase option amends an existing agreement.
  #
  # AUTO_RENEW
  #
  # The purchase option includes auto-renewal terms that the seller
  # configured.
  #
  # FUTURE_DATED
  #
  # The purchase option is future-dated.
  #
  # PRIVATE_PRICING
  #
  # The purchase option has private pricing.
  #
  # REPLACEMENT_OFFER
  #
  # The purchase option replaces an existing agreement.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PurchaseOptionBadgeType, PurchaseOptionBadgeType,
    {PrivatePricing, "PRIVATE_PRICING", ""},
    {FutureDated, "FUTURE_DATED", ""},
    {ReplacementOffer, "REPLACEMENT_OFFER", ""},
    {AutoRenew, "AUTO_RENEW", ""},
    {Amendment, "AMENDMENT", ""},
  )

  # A filter used to narrow purchase option results by product, seller,
  # type, visibility, or availability.
  class PurchaseOptionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of filter to apply. This field has one of the following
    # values:
    #
    # AVAILABILITY_STATUS
    #
    # Filters by whether the purchase option is available or expired.
    #
    # PRODUCT_ID
    #
    # Filters by product.
    #
    # PURCHASE_OPTION_TYPE
    #
    # Filters by offer, offer set, or principal offer.
    #
    # SELLER_OF_RECORD_PROFILE_ID
    #
    # Filters by seller.
    #
    # VISIBILITY_SCOPE
    #
    # Filters by visibility.
    #
    # See `filterValues` for the values that each type accepts.
    member filter_type : (AWS::MarketplaceDiscovery::PurchaseOptionFilterType | ::String), "filterType", converter: AWS::MarketplaceDiscovery::Converters::PurchaseOptionFilterType, required: true

    # **Required.**
    # The values to filter by. Supported values depend on `filterType`:
    #
    # AVAILABILITY_STATUS
    #
    # One or more availability statuses to filter by: `AVAILABLE` or
    # `EXPIRED`.
    #
    # PRODUCT_ID
    #
    # One or more product identifiers to filter by.
    #
    # PURCHASE_OPTION_TYPE
    #
    # One or more purchase option types to filter by: `OFFER`, `OFFERSET`,
    # or `PRINCIPAL_OFFER`.
    #
    # SELLER_OF_RECORD_PROFILE_ID
    #
    # One or more seller profile identifiers to filter by.
    #
    # VISIBILITY_SCOPE
    #
    # The visibility scope to filter by: `PRIVATE`.
    #
    # To retrieve private offers and offer sets visible to you, use
    # `VISIBILITY_SCOPE` with `PRIVATE`. Within one filter, a result matches
    # if it has any of the values.
    member filter_values : ::Array(::String), "filterValues", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PurchaseOptionFilterType, PurchaseOptionFilterType,
    {ProductId, "PRODUCT_ID", ""},
    {SellerOfRecordProfileId, "SELLER_OF_RECORD_PROFILE_ID", ""},
    {PurchaseOptionType, "PURCHASE_OPTION_TYPE", ""},
    {VisibilityScope, "VISIBILITY_SCOPE", ""},
    {AvailabilityStatus, "AVAILABILITY_STATUS", ""},
  )

  # Summary information about a purchase option (offer, offer set, or
  # principal offer) available to you, including the seller and badges.
  class PurchaseOptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the purchase option.
    member purchase_option_id : ::String, "purchaseOptionId", required: true

    # **Required.**
    # The name of the catalog that the purchase option belongs to.
    member catalog : ::String, "catalog", required: true

    # **Required.**
    # The type of purchase option. This field has one of the following
    # values:
    #
    # OFFER
    #
    # An offer for a single product.
    #
    # OFFERSET
    #
    # An offer set that bundles offers for several products.
    #
    # PRINCIPAL_OFFER
    #
    # An offer whose terms apply across multiple products.
    member purchase_option_type : (AWS::MarketplaceDiscovery::PurchaseOptionType | ::String), "purchaseOptionType", converter: AWS::MarketplaceDiscovery::Converters::PurchaseOptionType, required: true

    # **Required.**
    # The entity responsible for selling the product under this purchase
    # option.
    member seller_of_record : AWS::MarketplaceDiscovery::SellerInformation, "sellerOfRecord", required: true

    # **Required.**
    # The products, offers, and offer sets associated with this purchase
    # option. For `PRINCIPAL_OFFER` purchase options, this list is empty.
    member associated_entities : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionAssociatedEntity), "associatedEntities", required: true

    # The display name of the purchase option.
    member purchase_option_name : ::String, "purchaseOptionName"

    # The date and time when the purchase option became available to you.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the purchase option expires and is no longer
    # available for procurement.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    # Badges indicating special attributes of the purchase option, such as
    # private pricing or future-dated.
    member badges : ::Array(AWS::MarketplaceDiscovery::PurchaseOptionBadge), "badges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::PurchaseOptionType, PurchaseOptionType,
    {Offer, "OFFER", ""},
    {Offerset, "OFFERSET", ""},
    {PrincipalOffer, "PRINCIPAL_OFFER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::RateCardConstraintType, RateCardConstraintType,
    {Allowed, "Allowed", ""},
    {Disallowed, "Disallowed", ""},
  )

  # A per-unit rate within a rate card, defining the price for a specific
  # dimension.
  class RateCardItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The machine-readable key identifying the dimension being priced.
    member dimension_key : ::String, "dimensionKey", required: true

    # **Required.**
    # The human-readable name of the dimension.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The unit of measurement for the dimension.
    member unit : ::String, "unit", required: true

    # **Required.**
    # The price per unit for the dimension.
    member price : ::String, "price", required: true

    # **Required.**
    # The price overrides for the dimension in individual AWS Regions. When
    # a Regional price is present for an AWS Region, it replaces the default
    # price.
    member regional_prices : ::Array(AWS::MarketplaceDiscovery::RegionalPrice), "regionalPrices", default: ::Array(AWS::MarketplaceDiscovery::RegionalPrice).new, required: true

    # A description of the dimension being priced.
    member description : ::String, "description"

    # Labels that categorize this dimension, such as by region.
    member dimension_labels : ::Array(AWS::MarketplaceDiscovery::DimensionLabel), "dimensionLabels"

    define_shape_methods
  end

  # Describes a recurring payment term with fixed charges at regular billing
  # intervals.
  class RecurringPaymentTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # Defines the currency for the prices in this term.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The billing period frequency, such as `Monthly`.
    member billing_period : (AWS::MarketplaceDiscovery::BillingPeriodType | ::String), "billingPeriod", converter: AWS::MarketplaceDiscovery::Converters::BillingPeriodType, required: true

    # **Required.**
    # The amount charged each billing period.
    member price : ::String, "price", required: true

    define_shape_methods
  end

  # A price override for a pricing dimension in one AWS Region.
  class RegionalPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Region the override applies to.
    member region : ::String, "region", required: true

    # **Required.**
    # The human-readable display name of the Region.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The per-unit price for the dimension in this Region.
    member price : ::String, "price", required: true

    define_shape_methods
  end

  # Describes a renewal term that renews the agreement automatically.
  class RenewalTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # The maximum number of renewals allowed on this offer. Absent means
    # unlimited renewals.
    member max_renewals : ::Int32, "maxRenewals"

    # The duration before the agreement end date when the lockout window
    # begins, in ISO 8601 format (for example, P30D). Absent means no
    # lockout.
    member lockout_period : ::String, "lockoutPeriod"

    # The duration before the agreement end date by which the renewal price
    # is finalized, represented in ISO 8601 format (for example, P30D). This
    # field applies only with `PercentageRange`.
    member adjustment_deadline : ::String, "adjustmentDeadline"

    # The price increase applied at each renewal cycle. Absent means
    # identical pricing on renewal.
    member price_increase : AWS::MarketplaceDiscovery::PriceIncrease::Type, "priceIncrease", converter: AWS::MarketplaceDiscovery::PriceIncrease

    # Structural templates defining how specific terms are reshaped on each
    # renewal cycle. Absent for upfront-only offers.
    member term_templates : ::Array(AWS::MarketplaceDiscovery::TermTemplate::Type), "termTemplates", converter: AWS::MarketplaceDiscovery::TermTemplate::JSONArrayConverter

    define_shape_methods
  end

  # A resource that provides supplementary information about a product, such
  # as documentation links, support contacts, or usage instructions.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category of the resource, such as manufacturer support or usage
    # instructions. This field has one of the following values:
    #
    # MANUFACTURER_INSTRUCTIONS
    #
    # Usage instructions from the seller.
    #
    # MANUFACTURER_SUPPORT
    #
    # Support information from the seller.
    member resource_type : (AWS::MarketplaceDiscovery::ResourceType | ::String), "resourceType", converter: AWS::MarketplaceDiscovery::Converters::ResourceType, required: true

    # **Required.**
    # The format of the resource content, such as a URL, email address, or
    # text. This field has one of the following values:
    #
    # EMAIL
    #
    # An email address.
    #
    # LINK
    #
    # A URL.
    #
    # OTHER
    #
    # Text in another format.
    #
    # PHONE_NUMBER
    #
    # A phone number.
    member content_type : (AWS::MarketplaceDiscovery::ResourceContentType | ::String), "contentType", converter: AWS::MarketplaceDiscovery::Converters::ResourceContentType, required: true

    # **Required.**
    # The resource content. Interpretation depends on the content type.
    member value : ::String, "value", required: true

    # An optional human-readable label for the resource.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # The format of a resource value. This field has one of the following
  # values:
  #
  # EMAIL
  #
  # An email address.
  #
  # LINK
  #
  # A URL.
  #
  # OTHER
  #
  # Text in another format.
  #
  # PHONE_NUMBER
  #
  # A phone number.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ResourceContentType, ResourceContentType,
    {Email, "EMAIL", ""},
    {PhoneNumber, "PHONE_NUMBER", ""},
    {Link, "LINK", ""},
    {Other, "OTHER", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource doesn't exist. Verify that the identifier is
  # correct.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The category of a resource. This field has one of the following values:
  #
  # MANUFACTURER_INSTRUCTIONS
  #
  # Usage instructions from the seller.
  #
  # MANUFACTURER_SUPPORT
  #
  # Support information from the seller.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ResourceType, ResourceType,
    {ManufacturerSupport, "MANUFACTURER_SUPPORT", ""},
    {ManufacturerInstructions, "MANUFACTURER_INSTRUCTIONS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ReviewSourceId, ReviewSourceId,
    {AwsMarketplace, "AWS_MARKETPLACE", ""},
    {G2, "G2", ""},
    {Peerspot, "PEERSPOT", ""},
  )

  # A review summary from a specific source, including the average rating
  # and total review count.
  class ReviewSourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the review source. This field has one of the following
    # values:
    #
    # - AWS Marketplace
    # - G2
    # - PeerSpot
    member source_name : ::String, "sourceName", required: true

    # **Required.**
    # The machine-readable identifier of the review source. This field has
    # one of the following values:
    #
    # AWS_MARKETPLACE
    #
    # The reviews come from AWS Marketplace.
    #
    # G2
    #
    # The reviews come from G2.
    #
    # PEERSPOT
    #
    # The reviews come from PeerSpot.
    member source_id : (AWS::MarketplaceDiscovery::ReviewSourceId | ::String), "sourceId", converter: AWS::MarketplaceDiscovery::Converters::ReviewSourceId, required: true

    # **Required.**
    # The average rating across all reviews from this source.
    member average_rating : ::String, "averageRating", required: true

    # **Required.**
    # The total number of reviews available from this source.
    member total_reviews : ::Int64, "totalReviews", required: true

    # The URL where you can read the reviews at their source.
    member source_url : ::String, "sourceUrl"

    define_shape_methods
  end

  # A summary of customer reviews available for a listing, aggregated by
  # review source.
  class ReviewSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Review summaries from different sources, such as AWS Marketplace, G2,
    # and PeerSpot.
    member review_source_summaries : ::Array(AWS::MarketplaceDiscovery::ReviewSourceSummary), "reviewSourceSummaries", required: true

    define_shape_methods
  end

  # Describes an AWS RTB Fabric Module fulfillment option, where you attach
  # the seller's module to your AWS RTB Fabric links.
  class RtbModuleFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # Instructions on how to access and use this fulfillment option.
    member usage_instructions : ::String, "usageInstructions"

    # The URL where you complete fulfillment of the product after you
    # subscribe.
    member fulfillment_url : ::String, "fulfillmentUrl"

    define_shape_methods
  end

  # Contains a single AWS CloudFormation deployment template for a Software
  # as a Service (SaaS) product.
  class SaasCloudFormationDeploymentTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display name of the deployment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The default CloudFormation stack name used when deploying this
    # template.
    member default_stack_name : ::String, "defaultStackName", required: true

    # **Required.**
    # The URL of the CloudFormation deployment template.
    member template_url : ::String, "templateUrl", required: true

    # **Required.**
    # The AWS Identity and Access Management (IAM) policy that you need to
    # deploy this template.
    member iam_policy : ::String, "iamPolicy", required: true

    # A description of the deployment template.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains a deployment template for a SaaS product. Exactly one member is
  # set, indicating the deployment template type.
  module SaasDeploymentTemplate
    module Readers
      define_variant_readers(
        {as_cloud_formation_deployment_template, Variants::CloudFormationDeploymentTemplate, AWS::MarketplaceDiscovery::SaasCloudFormationDeploymentTemplate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An AWS CloudFormation deployment template.
      class CloudFormationDeploymentTemplate
        getter value : AWS::MarketplaceDiscovery::SaasCloudFormationDeploymentTemplate

        def initialize(@value : AWS::MarketplaceDiscovery::SaasCloudFormationDeploymentTemplate)
        end

        include Readers
        override_variant_reader(as_cloud_formation_deployment_template, AWS::MarketplaceDiscovery::SaasCloudFormationDeploymentTemplate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::SaasCloudFormationDeploymentTemplate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CloudFormationDeploymentTemplate | Unknown

    define_variant_factories(
      {cloud_formation_deployment_template, CloudFormationDeploymentTemplate, AWS::MarketplaceDiscovery::SaasCloudFormationDeploymentTemplate},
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
                 when "cloudFormationDeploymentTemplate" then Variants::CloudFormationDeploymentTemplate.new(pull)
                 else                                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SaasDeploymentTemplate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SaasDeploymentTemplate",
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
              in Variants::CloudFormationDeploymentTemplate then "cloudFormationDeploymentTemplate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::SaasDeploymentTemplate::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::SaasDeploymentTemplate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::SaasDeploymentTemplate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::SaasDeploymentTemplate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::SaasDeploymentTemplate.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes a Software as a Service (SaaS) fulfillment option.
  class SaasFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # **Required.**
    # Specifies whether the SaaS product supports Quick Launch deployment.
    # This field has one of the following values:
    #
    # DISABLED
    #
    # The product does not support Quick Launch.
    #
    # ENABLED
    #
    # The product supports Quick Launch.
    member quick_launch : (AWS::MarketplaceDiscovery::SaasQuickLaunchStatus | ::String), "quickLaunch", converter: AWS::MarketplaceDiscovery::Converters::SaasQuickLaunchStatus, required: true

    # **Required.**
    # The AWS CloudFormation deployment templates available for this SaaS
    # product. The list is empty when no deployment templates are available.
    member deployment_templates : ::Array(AWS::MarketplaceDiscovery::SaasDeploymentTemplate::Type), "deploymentTemplates", default: ::Array(AWS::MarketplaceDiscovery::SaasDeploymentTemplate::Type).new, converter: AWS::MarketplaceDiscovery::SaasDeploymentTemplate::JSONArrayConverter, required: true

    # The URL of the seller's software registration landing page.
    member fulfillment_url : ::String, "fulfillmentUrl"

    # Instructions on how you access and use this SaaS product.
    member usage_instructions : ::String, "usageInstructions"

    # The date and time when the SaaS product became available for
    # fulfillment.
    member available_from_time : ::Time, "availableFromTime", converter: AWS::JSON::EpochSecondsConverter

    # The URL that you use to launch the seller's SaaS product. This URL is
    # distinct from `fulfillmentUrl`, which is the seller's software
    # registration landing page.
    member launch_url : ::String, "launchUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SaasQuickLaunchStatus, SaasQuickLaunchStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Describes an Amazon SageMaker algorithm fulfillment option, including
  # version details and recommended instance types.
  class SageMakerAlgorithmFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # Instructions on how to use this SageMaker algorithm.
    member usage_instructions : ::String, "usageInstructions"

    # The recommended instance types for training and inference with this
    # algorithm.
    member recommendation : AWS::MarketplaceDiscovery::SageMakerAlgorithmRecommendation, "recommendation"

    define_shape_methods
  end

  # The recommended instance types for training and inference with a
  # SageMaker algorithm.
  class SageMakerAlgorithmRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The instance type that the seller recommends for batch transform jobs
    # with this algorithm.
    member recommended_batch_transform_instance_type : ::String, "recommendedBatchTransformInstanceType", required: true

    # **Required.**
    # The recommended instance type for training.
    member recommended_training_instance_type : ::String, "recommendedTrainingInstanceType", required: true

    # The instance type that the seller recommends for real-time inference
    # endpoints with this algorithm.
    member recommended_realtime_inference_instance_type : ::String, "recommendedRealtimeInferenceInstanceType"

    define_shape_methods
  end

  # Describes an Amazon SageMaker model fulfillment option, including
  # version details and recommended instance types.
  class SageMakerModelFulfillmentOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the fulfillment option.
    member fulfillment_option_id : ::String, "fulfillmentOptionId", required: true

    # **Required.**
    # The category of the fulfillment option.
    member fulfillment_option_type : (AWS::MarketplaceDiscovery::FulfillmentOptionType | ::String), "fulfillmentOptionType", converter: AWS::MarketplaceDiscovery::Converters::FulfillmentOptionType, required: true

    # **Required.**
    # A human-readable name for the fulfillment option type.
    member fulfillment_option_display_name : ::String, "fulfillmentOptionDisplayName", required: true

    # The version identifier of the fulfillment option.
    member fulfillment_option_version : ::String, "fulfillmentOptionVersion"

    # Release notes that describe the changes in this version of the
    # fulfillment option.
    member release_notes : ::String, "releaseNotes"

    # Instructions on how to use this SageMaker model.
    member usage_instructions : ::String, "usageInstructions"

    # The recommended instance types for inference with this model.
    member recommendation : AWS::MarketplaceDiscovery::SageMakerModelRecommendation, "recommendation"

    # The Multipurpose Internet Mail Extensions (MIME) types that this model
    # accepts as input.
    member supported_content_types : ::Array(::String), "supportedContentTypes"

    # The MIME types that this model returns as output.
    member supported_response_mime_types : ::Array(::String), "supportedResponseMimeTypes"

    define_shape_methods
  end

  # The recommended instance types for inference with a SageMaker model.
  class SageMakerModelRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The instance type that the seller recommends for batch transform jobs
    # with this model package.
    member recommended_batch_transform_instance_type : ::String, "recommendedBatchTransformInstanceType", required: true

    # The instance type that the seller recommends for real-time inference
    # endpoints with this model package.
    member recommended_realtime_inference_instance_type : ::String, "recommendedRealtimeInferenceInstanceType"

    define_shape_methods
  end

  # A payment installment within a payment schedule term.
  class ScheduleItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date when the payment is due.
    member charge_date : ::Time, "chargeDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The amount to be charged on the charge date.
    member charge_amount : ::String, "chargeAmount", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SearchFacetType, SearchFacetType,
    {AverageCustomerRating, "AVERAGE_CUSTOMER_RATING", ""},
    {Category, "CATEGORY", ""},
    {Publisher, "PUBLISHER", ""},
    {FulfillmentOptionType, "FULFILLMENT_OPTION_TYPE", ""},
    {PricingModel, "PRICING_MODEL", ""},
    {PricingUnit, "PRICING_UNIT", ""},
    {DeployedOnAws, "DEPLOYED_ON_AWS", ""},
    {NumberOfProducts, "NUMBER_OF_PRODUCTS", ""},
    {Certificates, "CERTIFICATES", ""},
    {Specialization, "SPECIALIZATION", ""},
    {SpecializationCategory, "SPECIALIZATION_CATEGORY", ""},
    {SellerEngagement, "SELLER_ENGAGEMENT", ""},
    {PaymentProtocol, "PAYMENT_PROTOCOL", ""},
    {TrustCenter, "TRUST_CENTER", ""},
  )

  class SearchFacetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # The search query text to filter listings before retrieving facets.
    member search_text : ::String, "searchText"

    # Filters to apply before retrieving facets. A result must match every
    # filter. Within one filter, a result matches if it has any of the
    # values.
    member filters : ::Array(AWS::MarketplaceDiscovery::SearchFilter), "filters"

    # The facet types to retrieve. If you omit this field or leave it empty,
    # the service returns all available facets. The values for each facet
    # type are as follows:
    #
    # AVERAGE_CUSTOMER_RATING
    #
    # Average customer ratings. To filter by rating, use
    # `MIN_AVERAGE_CUSTOMER_RATING` and `MAX_AVERAGE_CUSTOMER_RATING`.
    #
    # CATEGORY
    #
    # Category identifiers.
    #
    # CERTIFICATES
    #
    # Certification identifiers, such as `ISO_27001` or `SOC2_TYPE_2`.
    #
    # DEPLOYED_ON_AWS
    #
    # The single value `DEPLOYED_ON_AWS`, for listings whose products are
    # deployed on AWS infrastructure.
    #
    # FULFILLMENT_OPTION_TYPE
    #
    # Fulfillment option types, such as `SAAS`, `AMAZON_MACHINE_IMAGE`, or
    # `CONTAINER`.
    #
    # NUMBER_OF_PRODUCTS
    #
    # `SINGLE_PRODUCT` for single-product listings and `MULTI_PRODUCT` for
    # multi-product solutions.
    #
    # PAYMENT_PROTOCOL
    #
    # `PaymentProtocolType` values, such as `X402`.
    #
    # PRICING_MODEL
    #
    # Pricing models, such as `BYOL` or `USAGE`.
    #
    # PRICING_UNIT
    #
    # Pricing units, such as `USERS`, `HOSTS`, or `REQUESTS`.
    #
    # PUBLISHER
    #
    # Publisher identifiers.
    #
    # SELLER_ENGAGEMENT
    #
    # `SellerEngagementType` values, such as `BUY_NOW` or
    # `REQUEST_FOR_DEMO`.
    #
    # SPECIALIZATION
    #
    # Specialization identifiers.
    #
    # SPECIALIZATION_CATEGORY
    #
    # Specialization category identifiers.
    #
    # TRUST_CENTER
    #
    # The single value `HAS_TRUST_CENTER`, for listings that have a trust
    # center.
    member facet_types : ::Array((AWS::MarketplaceDiscovery::SearchFacetType | ::String)), "facetTypes", converter: ::JSON::ArrayConverter(AWS::MarketplaceDiscovery::Converters::SearchFacetType)

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchFacetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of listings matching the search criteria.
    member total_results : ::Int64, "totalResults", required: true

    # **Required.**
    # A map of facet types to their corresponding facet values. Each facet
    # value includes a display name, internal value, and count of matching
    # listings.
    member listing_facets : ::Hash((AWS::MarketplaceDiscovery::SearchFacetType | ::String), ::Array(AWS::MarketplaceDiscovery::ListingFacet)), "listingFacets", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MarketplaceDiscovery::SearchFacetType, AWS::JSON::IdentityConverter(::Array(AWS::MarketplaceDiscovery::ListingFacet))), required: true

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A filter used to narrow search results by attribute, such as category,
  # pricing model, or fulfillment type.
  class SearchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of filter to apply. See `filterValues` for the supported
    # types and their values.
    member filter_type : (AWS::MarketplaceDiscovery::SearchFilterType | ::String), "filterType", converter: AWS::MarketplaceDiscovery::Converters::SearchFilterType, required: true

    # **Required.**
    # The values to filter by. Term filters accept multiple values, and a
    # result matches if it has any of them. Range filters accept a single
    # value. For filter types that have a facet type of the same name, use
    # `SearchFacets` to retrieve the available values. The supported values
    # for each `filterType` are as follows:
    #
    # CATEGORY
    #
    # One or more category identifiers. Matches listings in those
    # categories.
    #
    # CERTIFICATES
    #
    # One or more certification identifiers, such as `ISO_27001` or
    # `SOC2_TYPE_2`. Matches listings that hold those certifications.
    #
    # DEPLOYED_ON_AWS
    #
    # The single value `DEPLOYED_ON_AWS`. Matches listings whose products
    # are deployed on AWS infrastructure.
    #
    # FULFILLMENT_OPTION_TYPE
    #
    # One or more fulfillment option types, such as `SAAS`,
    # `AMAZON_MACHINE_IMAGE`, or `CONTAINER`. Matches listings that you can
    # deploy or access in those ways.
    #
    # MAX_AVERAGE_CUSTOMER_RATING
    #
    # A single rating between `0.0` and `5.0`. Matches listings whose
    # average customer rating is at or below that value.
    #
    # MIN_AVERAGE_CUSTOMER_RATING
    #
    # A single rating between `0.0` and `5.0`. Matches listings whose
    # average customer rating is at or above that value.
    #
    # NUMBER_OF_PRODUCTS
    #
    # `SINGLE_PRODUCT` or `MULTI_PRODUCT`. Matches single-product listings
    # or multi-product solutions.
    #
    # PAYMENT_PROTOCOL
    #
    # One or more `PaymentProtocolType` values, such as `X402`. Matches
    # listings that support those payment protocols.
    #
    # PRICING_MODEL
    #
    # One or more of `BYOL`, `CONTRACT`, `FREE`, and `USAGE`. Matches
    # listings with offers that use those pricing models.
    #
    # PRICING_UNIT
    #
    # One or more pricing units, such as `USERS`, `HOSTS`, or `REQUESTS`.
    # Matches listings that bill by those units.
    #
    # PRODUCT_ID
    #
    # One or more product identifiers. Matches listings that contain those
    # products.
    #
    # PUBLISHER
    #
    # One or more publisher identifiers. Matches listings from those
    # sellers.
    #
    # SELLER_ENGAGEMENT
    #
    # One or more `SellerEngagementType` values, such as `BUY_NOW` or
    # `REQUEST_FOR_DEMO`. Matches listings that offer those ways to engage
    # with the seller.
    #
    # SPECIALIZATION
    #
    # One or more specialization identifiers. Matches listings that earned
    # those specializations.
    #
    # SPECIALIZATION_CATEGORY
    #
    # One or more specialization category identifiers. Matches listings that
    # earned a category under a specialization.
    #
    # TRUST_CENTER
    #
    # The single value `HAS_TRUST_CENTER`. Matches listings that have a
    # trust center.
    member filter_values : ::Array(::String), "filterValues", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SearchFilterType, SearchFilterType,
    {MinAverageCustomerRating, "MIN_AVERAGE_CUSTOMER_RATING", ""},
    {MaxAverageCustomerRating, "MAX_AVERAGE_CUSTOMER_RATING", ""},
    {Category, "CATEGORY", ""},
    {Publisher, "PUBLISHER", ""},
    {FulfillmentOptionType, "FULFILLMENT_OPTION_TYPE", ""},
    {PricingModel, "PRICING_MODEL", ""},
    {PricingUnit, "PRICING_UNIT", ""},
    {DeployedOnAws, "DEPLOYED_ON_AWS", ""},
    {NumberOfProducts, "NUMBER_OF_PRODUCTS", ""},
    {Certificates, "CERTIFICATES", ""},
    {ProductId, "PRODUCT_ID", ""},
    {Specialization, "SPECIALIZATION", ""},
    {SpecializationCategory, "SPECIALIZATION_CATEGORY", ""},
    {SellerEngagement, "SELLER_ENGAGEMENT", ""},
    {PaymentProtocol, "PAYMENT_PROTOCOL", ""},
    {TrustCenter, "TRUST_CENTER", ""},
  )

  class SearchListingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The preferred locale for response content, as a Best Current Practice
    # 47 (BCP 47) language tag or a comma-separated priority list of
    # language tags. See `Locale` for supported values, constraints,
    # fallback behavior, and the default locale. If you omit this field, the
    # service returns content in the default locale.
    member locale : ::String, "locale"

    # The search query text to find relevant listings.
    member search_text : ::String, "searchText"

    # Filters to narrow search results. A result must match every filter.
    # Within one filter, a result matches if it has any of the values.
    member filters : ::Array(AWS::MarketplaceDiscovery::SearchFilter), "filters"

    # The maximum number of listings to return in each call. If you omit
    # this field, the default is 25. Use `nextToken` to retrieve the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The field to sort results by. If you do not specify a value, the
    # service sorts by `RELEVANCE`. This field has one of the following
    # values:
    #
    # AVERAGE_CUSTOMER_RATING
    #
    # Sorts by average customer rating.
    #
    # RELEVANCE
    #
    # Sorts by relevance to the search query.
    member sort_by : (AWS::MarketplaceDiscovery::SearchListingsSortBy | ::String), "sortBy", converter: AWS::MarketplaceDiscovery::Converters::SearchListingsSortBy

    # The sort direction. If you do not specify a value, the service sorts
    # in `DESCENDING` order. This field has one of the following values:
    #
    # ASCENDING
    #
    # Sorts from lowest to highest.
    #
    # DESCENDING
    #
    # Sorts from highest to lowest.
    member sort_order : (AWS::MarketplaceDiscovery::SearchListingsSortOrder | ::String), "sortOrder", converter: AWS::MarketplaceDiscovery::Converters::SearchListingsSortOrder

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchListingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of listings matching the search criteria.
    member total_results : ::Int64, "totalResults", required: true

    # **Required.**
    # The listing summaries matching the search criteria. Each summary
    # includes the listing name, description, badges, categories, pricing
    # models, reviews, and associated products.
    member listing_summaries : ::Array(AWS::MarketplaceDiscovery::ListingSummary), "listingSummaries", required: true

    # If the service returns `nextToken`, more results are available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again with the returned token to retrieve the next page. Keep
    # all other arguments unchanged. Each pagination token expires after 24
    # hours. An expired pagination token returns a `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SearchListingsSortBy, SearchListingsSortBy,
    {Relevance, "RELEVANCE", ""},
    {AverageCustomerRating, "AVERAGE_CUSTOMER_RATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SearchListingsSortOrder, SearchListingsSortOrder,
    {Descending, "DESCENDING", ""},
    {Ascending, "ASCENDING", ""},
  )

  # A selector used to choose a specific configuration within a configurable
  # upfront rate card.
  class Selector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category of the selector, such as `Duration`.
    member type_ : (AWS::MarketplaceDiscovery::SelectorType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::SelectorType, required: true

    # **Required.**
    # The value of the selector.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SelectorType, SelectorType,
    {Duration, "Duration", ""},
  )

  # A tax or regulatory compliance document that the seller provides.
  class SellerComplianceDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the document value.
    member content_type : (AWS::MarketplaceDiscovery::ResourceContentType | ::String), "contentType", converter: AWS::MarketplaceDiscovery::Converters::ResourceContentType, required: true

    # **Required.**
    # The document value.
    member value : ::String, "value", required: true

    # **Required.**
    # The type of compliance document.
    member document_type : (AWS::MarketplaceDiscovery::SellerComplianceDocumentType | ::String), "documentType", converter: AWS::MarketplaceDiscovery::Converters::SellerComplianceDocumentType, required: true

    # The document name.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # The type of a seller compliance document. This field has one of the
  # following values:
  #
  # IN_FORM_41
  #
  # A Form 41 tax filing.
  #
  # IN_NO_PERMANENT_ESTABLISHMENT_DECLARATION
  #
  # A No Permanent Establishment declaration.
  #
  # IN_TAX_RESIDENCY_CERTIFICATE
  #
  # A tax residency certificate.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SellerComplianceDocumentType, SellerComplianceDocumentType,
    {InNoPermanentEstablishmentDeclaration, "IN_NO_PERMANENT_ESTABLISHMENT_DECLARATION", ""},
    {InTaxResidencyCertificate, "IN_TAX_RESIDENCY_CERTIFICATE", ""},
    {InForm41, "IN_FORM_41", ""},
  )

  # A way you can engage with the seller of a product, such as requesting a
  # private offer or a demo.
  class SellerEngagement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of engagement. This field has one of the following values:
    #
    # BUY_NOW
    #
    # The product is available for immediate purchase.
    #
    # EXPRESS_PRIVATE_OFFER
    #
    # You can request an express private offer and accept it immediately.
    #
    # REQUEST_FOR_DEMO
    #
    # You can request a demo from the seller.
    #
    # REQUEST_FOR_PRIVATE_OFFER
    #
    # You can request a private offer from the seller.
    #
    # TRY_FOR_FREE
    #
    # The product offers a free trial.
    member engagement_type : (AWS::MarketplaceDiscovery::SellerEngagementType | ::String), "engagementType", converter: AWS::MarketplaceDiscovery::Converters::SellerEngagementType, required: true

    # **Required.**
    # The format of the engagement value, such as a URL.
    member content_type : (AWS::MarketplaceDiscovery::SellerEngagementContentType | ::String), "contentType", converter: AWS::MarketplaceDiscovery::Converters::SellerEngagementContentType, required: true

    # **Required.**
    # The engagement value, such as a URL to the engagement form.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SellerEngagementContentType, SellerEngagementContentType,
    {Link, "LINK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SellerEngagementType, SellerEngagementType,
    {RequestForPrivateOffer, "REQUEST_FOR_PRIVATE_OFFER", ""},
    {RequestForDemo, "REQUEST_FOR_DEMO", ""},
    {ExpressPrivateOffer, "EXPRESS_PRIVATE_OFFER", ""},
    {BuyNow, "BUY_NOW", ""},
    {TryForFree, "TRY_FOR_FREE", ""},
  )

  # Information about a seller, including the profile identifier and display
  # name.
  class SellerInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the seller profile.
    member seller_profile_id : ::String, "sellerProfileId", required: true

    # **Required.**
    # The human-readable name of the seller.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  # A specialization earned for the listing, such as an AWS Competency.
  class Specialization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the specialization.
    member specialization_id : ::String, "specializationId", required: true

    # **Required.**
    # The name of the specialization displayed to you.
    member specialization_name : ::String, "specializationName", required: true

    # **Required.**
    # The types that categorize this specialization.
    member specialization_types : ::Array(AWS::MarketplaceDiscovery::SpecializationTypeDetail), "specializationTypes", required: true

    # A description of the specialization displayed to you.
    member description : ::String, "description"

    # The identifiers of the case studies that this specialization cites.
    # Retrieve the case studies with the `CASE_STUDY` attribute type.
    member case_study_ids : ::Array(::String), "caseStudyIds"

    define_shape_methods
  end

  # A category under a specialization that the listing earned.
  class SpecializationCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the category.
    member specialization_category_id : ::String, "specializationCategoryId", required: true

    # **Required.**
    # The name of the category displayed to you.
    member specialization_category_name : ::String, "specializationCategoryName", required: true

    # **Required.**
    # The identifier of the parent specialization.
    member parent_specialization_id : ::String, "parentSpecializationId", required: true

    define_shape_methods
  end

  # A specialization result for a listing. Exactly one member is set: a
  # specialization or a category under one.
  module SpecializationDetail
    module Readers
      define_variant_readers(
        {as_specialization, Variants::Specialization, AWS::MarketplaceDiscovery::Specialization},
        {as_specialization_category, Variants::SpecializationCategory, AWS::MarketplaceDiscovery::SpecializationCategory},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A specialization earned for the listing.
      class Specialization
        getter value : AWS::MarketplaceDiscovery::Specialization

        def initialize(@value : AWS::MarketplaceDiscovery::Specialization)
        end

        include Readers
        override_variant_reader(as_specialization, AWS::MarketplaceDiscovery::Specialization)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::Specialization.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A category under a specialization that the listing earned.
      class SpecializationCategory
        getter value : AWS::MarketplaceDiscovery::SpecializationCategory

        def initialize(@value : AWS::MarketplaceDiscovery::SpecializationCategory)
        end

        include Readers
        override_variant_reader(as_specialization_category, AWS::MarketplaceDiscovery::SpecializationCategory)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::SpecializationCategory.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Specialization | Variants::SpecializationCategory | Unknown

    define_variant_factories(
      {specialization, Specialization, AWS::MarketplaceDiscovery::Specialization},
      {specialization_category, SpecializationCategory, AWS::MarketplaceDiscovery::SpecializationCategory},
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
                 when "specialization"         then Variants::Specialization.new(pull)
                 when "specializationCategory" then Variants::SpecializationCategory.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SpecializationDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SpecializationDetail",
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
              in Variants::Specialization         then "specialization"
              in Variants::SpecializationCategory then "specializationCategory"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::SpecializationDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::SpecializationDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::SpecializationDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::SpecializationDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::SpecializationDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # The type a specialization is categorized under. This field has one of
  # the following values:
  #
  # INDUSTRY
  #
  # An industry specialization.
  #
  # SERVICES
  #
  # A services specialization.
  #
  # USE_CASE
  #
  # A use-case specialization.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::SpecializationType, SpecializationType,
    {UseCase, "USE_CASE", ""},
    {Industry, "INDUSTRY", ""},
    {Services, "SERVICES", ""},
  )

  # Describes a specialization type with its display information.
  class SpecializationTypeDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The specialization type.
    member specialization_type : (AWS::MarketplaceDiscovery::SpecializationType | ::String), "specializationType", converter: AWS::MarketplaceDiscovery::Converters::SpecializationType, required: true

    # **Required.**
    # The name of the specialization type displayed to you.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  # Describes a support term that includes the refund policy for the offer.
  class SupportTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # The refund policy description for the offer.
    member refund_policy : ::String, "refundPolicy", required: true

    define_shape_methods
  end

  # A structural template defining how a specific term type is reshaped on
  # each renewal cycle. Exactly one variant is present.
  module TermTemplate
    module Readers
      define_variant_readers(
        {as_payment_schedule_term_template, Variants::PaymentScheduleTermTemplate, AWS::MarketplaceDiscovery::PaymentScheduleTermTemplate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The installment schedule used to structure payments on the renewal
      # offer.
      class PaymentScheduleTermTemplate
        getter value : AWS::MarketplaceDiscovery::PaymentScheduleTermTemplate

        def initialize(@value : AWS::MarketplaceDiscovery::PaymentScheduleTermTemplate)
        end

        include Readers
        override_variant_reader(as_payment_schedule_term_template, AWS::MarketplaceDiscovery::PaymentScheduleTermTemplate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::MarketplaceDiscovery::PaymentScheduleTermTemplate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PaymentScheduleTermTemplate | Unknown

    define_variant_factories(
      {payment_schedule_term_template, PaymentScheduleTermTemplate, AWS::MarketplaceDiscovery::PaymentScheduleTermTemplate},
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
                 when "paymentScheduleTermTemplate" then Variants::PaymentScheduleTermTemplate.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TermTemplate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TermTemplate",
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
              in Variants::PaymentScheduleTermTemplate then "paymentScheduleTermTemplate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MarketplaceDiscovery::TermTemplate::Unknown"))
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
        pull.read_array { arr << ::AWS::MarketplaceDiscovery::TermTemplate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MarketplaceDiscovery::TermTemplate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MarketplaceDiscovery::TermTemplate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MarketplaceDiscovery::TermTemplate.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::TermType, TermType,
    {ByolPricingTerm, "ByolPricingTerm", ""},
    {ConfigurableUpfrontPricingTerm, "ConfigurableUpfrontPricingTerm", ""},
    {FixedUpfrontPricingTerm, "FixedUpfrontPricingTerm", ""},
    {UsageBasedPricingTerm, "UsageBasedPricingTerm", ""},
    {FreeTrialPricingTerm, "FreeTrialPricingTerm", ""},
    {LegalTerm, "LegalTerm", ""},
    {PaymentScheduleTerm, "PaymentScheduleTerm", ""},
    {RecurringPaymentTerm, "RecurringPaymentTerm", ""},
    {RenewalTerm, "RenewalTerm", ""},
    {SupportTerm, "SupportTerm", ""},
    {ValidityTerm, "ValidityTerm", ""},
    {VariablePaymentTerm, "VariablePaymentTerm", ""},
    {NetPaymentTerm, "NetPaymentTerm", ""},
    {DiscountPricingTerm, "DiscountPricingTerm", ""},
    {CommitmentTerm, "CommitmentTerm", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Reduce the frequency
  # of your requests and retry.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A trust center certification associated with a listing.
  class TrustCenterCertificationAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certification type. The set of values is open and can include
    # provider-defined certifications.
    member certification_type : ::String, "certificationType", required: true

    # **Required.**
    # The authoritative certification name displayed to you.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The URL of the certification logo.
    member logo_url : ::String, "logoUrl", required: true

    define_shape_methods
  end

  # Summary information for a certification associated with a listing.
  class TrustCenterCertificationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certification type. The set of values is open and can include
    # provider-defined certifications.
    member certification_type : ::String, "certificationType", required: true

    # **Required.**
    # The certification name displayed to you.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The URL of the certification logo.
    member logo_url : ::String, "logoUrl", required: true

    define_shape_methods
  end

  # A control that a trust center publishes.
  class TrustCenterControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the control.
    member name : ::String, "name", required: true

    # **Required.**
    # The trust center domains to which the control applies.
    member domains : ::Array((AWS::MarketplaceDiscovery::TrustCenterControlDomain | ::String)), "domains", converter: ::JSON::ArrayConverter(AWS::MarketplaceDiscovery::Converters::TrustCenterControlDomain), required: true

    # A description of the control.
    member description : ::String, "description"

    define_shape_methods
  end

  # A broad classification of trust center controls.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::TrustCenterControlDomain, TrustCenterControlDomain,
    {Security, "SECURITY", ""},
    {AiGovernance, "AI_GOVERNANCE", ""},
    {Resilience, "RESILIENCE", ""},
  )

  # Ways to access a trust center document.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::TrustCenterDocumentAccessType, TrustCenterDocumentAccessType,
    {Download, "DOWNLOAD", ""},
    {View, "VIEW", ""},
    {RequestAccess, "REQUEST_ACCESS", ""},
  )

  # A trust center document associated with a listing.
  class TrustCenterDocumentAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the document resource value.
    member content_type : (AWS::MarketplaceDiscovery::ResourceContentType | ::String), "contentType", converter: AWS::MarketplaceDiscovery::Converters::ResourceContentType, required: true

    # **Required.**
    # The URL used to download, view, or request access to the document.
    member value : ::String, "value", required: true

    # **Required.**
    # How the document can be accessed.
    member access_type : (AWS::MarketplaceDiscovery::TrustCenterDocumentAccessType | ::String), "accessType", converter: AWS::MarketplaceDiscovery::Converters::TrustCenterDocumentAccessType, required: true

    # The document name displayed to you.
    member display_name : ::String, "displayName"

    # The subject area of the document.
    member subject_area : ::String, "subjectArea"

    define_shape_methods
  end

  # A frequently asked question that a trust center publishes.
  class TrustCenterFaqAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The question.
    member question : ::String, "question", required: true

    # **Required.**
    # The answer.
    member answer : ::String, "answer", required: true

    # The subject area of the question.
    member subject_area : ::String, "subjectArea"

    define_shape_methods
  end

  # The provider hosting a trust center.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::TrustCenterProvider, TrustCenterProvider,
    {Drata, "DRATA", ""},
    {Vanta, "VANTA", ""},
    {Other, "OTHER", ""},
  )

  # A source of trust center information.
  class TrustCenterSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the trust center source value.
    member content_type : (AWS::MarketplaceDiscovery::ResourceContentType | ::String), "contentType", converter: AWS::MarketplaceDiscovery::Converters::ResourceContentType, required: true

    # **Required.**
    # The URL of the trust center.
    member value : ::String, "value", required: true

    # **Required.**
    # The provider hosting the trust center.
    member provider : (AWS::MarketplaceDiscovery::TrustCenterProvider | ::String), "provider", converter: AWS::MarketplaceDiscovery::Converters::TrustCenterProvider, required: true

    # The trust center provider name displayed to you.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # Summary information for a source of trust center information.
  class TrustCenterSourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the trust center source value.
    member content_type : (AWS::MarketplaceDiscovery::ResourceContentType | ::String), "contentType", converter: AWS::MarketplaceDiscovery::Converters::ResourceContentType, required: true

    # **Required.**
    # The URL of the trust center.
    member value : ::String, "value", required: true

    # **Required.**
    # The provider hosting the trust center.
    member provider : (AWS::MarketplaceDiscovery::TrustCenterProvider | ::String), "provider", converter: AWS::MarketplaceDiscovery::Converters::TrustCenterProvider, required: true

    # The trust center provider name displayed to you.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # A summary of trust center information associated with a listing.
  class TrustCenterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Trust center source summaries associated with the listing.
    member source_summaries : ::Array(AWS::MarketplaceDiscovery::TrustCenterSourceSummary), "sourceSummaries", required: true

    # **Required.**
    # A subset of certifications associated with the listing, selected by
    # importance.
    member certification_summaries : ::Array(AWS::MarketplaceDiscovery::TrustCenterCertificationSummary), "certificationSummaries", required: true

    # **Required.**
    # The total number of distinct certifications associated with the
    # listing, including certifications omitted from
    # `certificationSummaries`.
    member total_certification_count : ::Int64, "totalCertificationCount", required: true

    define_shape_methods
  end

  # An update that a trust center publishes.
  class TrustCenterUpdateAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The update title.
    member title : ::String, "title", required: true

    # **Required.**
    # The update description.
    member description : ::String, "description", required: true

    # **Required.**
    # The time when the update was published.
    member published_time : ::Time, "publishedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Describes a usage-based pricing term, typically pay-as-you-go. You are
  # charged based on your use of the product.
  class UsageBasedPricingTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # Defines the currency for the prices in this term.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The rate cards containing per-unit rates for usage-based pricing.
    member rate_cards : ::Array(AWS::MarketplaceDiscovery::UsageBasedRateCardItem), "rateCards", required: true

    define_shape_methods
  end

  # A rate card within a usage-based pricing term, containing per-unit
  # rates.
  class UsageBasedRateCardItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The per-unit rates for this usage-based rate card.
    member rate_card : ::Array(AWS::MarketplaceDiscovery::RateCardItem), "rateCard", required: true

    define_shape_methods
  end

  # A use case describing a scenario where the product can be applied.
  class UseCase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the use case.
    member description : ::String, "description", required: true

    # **Required.**
    # The human-readable name of the use case.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The machine-readable identifier of the use case.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # An entry in the list of use cases for a listing.
  class UseCaseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The use case details.
    member use_case : AWS::MarketplaceDiscovery::UseCase, "useCase", required: true

    define_shape_methods
  end

  # The name and identifier of a use case.
  class UseCaseInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The human-readable name of the use case.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The machine-readable identifier of the use case.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The use cases of a listing, in summary form.
  class UseCaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The use cases, in the order the seller defined them.
    member use_cases : ::Array(AWS::MarketplaceDiscovery::UseCaseSummaryEntry), "useCases", required: true

    define_shape_methods
  end

  # A use case entry, as in `GetListing` without the description.
  class UseCaseSummaryEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name and identifier of the use case.
    member use_case : AWS::MarketplaceDiscovery::UseCaseInformation, "useCase", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The reason that the input fails to satisfy the constraints that the
    # Discovery API specifies. This field has one of the following values:
    #
    # INVALID_PAGINATION_TOKEN
    #
    # The `nextToken` value is malformed, expired, or belongs to a different
    # request. Start the pagination again from the first page.
    #
    # MALFORMED_REQUEST_PARAMETERS
    #
    # One or more request parameters have an invalid value. Correct the
    # parameters that you specified, and then resubmit your request.
    #
    # PAGINATION_LIMIT_EXCEEDED
    #
    # The request asks for results beyond the deepest page that the
    # operation returns. Narrow your request with filters or a more specific
    # search.
    member reason : (AWS::MarketplaceDiscovery::ValidationExceptionReason | ::String), "reason", converter: AWS::MarketplaceDiscovery::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  # Check the `reason` field for the constraint that failed.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::ValidationExceptionReason, ValidationExceptionReason,
    {InvalidPaginationToken, "INVALID_PAGINATION_TOKEN", ""},
    {MalformedRequestParameters, "MALFORMED_REQUEST_PARAMETERS", ""},
    {PaginationLimitExceeded, "PAGINATION_LIMIT_EXCEEDED", ""},
  )

  # Describes a validity term that specifies the duration or date range of
  # an agreement.
  class ValidityTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # The duration of the agreement, in ISO 8601 format.
    member agreement_duration : ::String, "agreementDuration"

    # The date when the agreement ends.
    member agreement_end_date : ::Time, "agreementEndDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the agreement starts.
    member agreement_start_date : ::Time, "agreementStartDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The approval strategy for payment requests that the seller submits under
  # a variable payment term. This field has one of the following values:
  #
  # AUTO_APPROVE_ON_CREATION
  #
  # The payment request is approved when the seller submits it. You don't
  # need to take any action.
  #
  # AUTO_APPROVE_ON_EXPIRATION
  #
  # The payment request is approved automatically if you don't approve or
  # reject it before the approval period ends.
  #
  # WAIT_FOR_APPROVAL
  #
  # The payment request is charged only after you approve it.
  ::AWS::Core.define_aws_enum(::AWS::MarketplaceDiscovery::VariablePaymentRequestApprovalStrategy, VariablePaymentRequestApprovalStrategy,
    {AutoApproveOnCreation, "AUTO_APPROVE_ON_CREATION", ""},
    {AutoApproveOnExpiration, "AUTO_APPROVE_ON_EXPIRATION", ""},
    {WaitForApproval, "WAIT_FOR_APPROVAL", ""},
  )

  # Describes a variable payment term with a maximum total charge amount.
  class VariablePaymentTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the term.
    member id : ::String, "id", required: true

    # **Required.**
    # The category of the term.
    member type_ : (AWS::MarketplaceDiscovery::TermType | ::String), "type", converter: AWS::MarketplaceDiscovery::Converters::TermType, required: true

    # **Required.**
    # Defines the currency for the prices in this term.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The maximum total amount that can be charged under this term.
    member max_total_charge_amount : ::String, "maxTotalChargeAmount", required: true

    # **Required.**
    # The payment request approval strategies that you can choose from when
    # you accept the term. See `VariablePaymentRequestApprovalStrategy` for
    # the values.
    member payment_request_approval_strategies : ::Array((AWS::MarketplaceDiscovery::VariablePaymentRequestApprovalStrategy | ::String)), "paymentRequestApprovalStrategies", default: ::Array((AWS::MarketplaceDiscovery::VariablePaymentRequestApprovalStrategy | ::String)).new, converter: ::JSON::ArrayConverter(AWS::MarketplaceDiscovery::Converters::VariablePaymentRequestApprovalStrategy), required: true

    define_shape_methods
  end
end
