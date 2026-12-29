require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PcaConnectorScep
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You can receive this error if you attempt to perform an operation and
  # you don't have the required permissions. This can be caused by
  # insufficient permissions in policies attached to your Amazon Web
  # Services Identity and Access Management (IAM) principal. It can also
  # happen because of restrictions in place from an Amazon Web Services
  # Organizations service control policy (SCP) that affects your Amazon Web
  # Services account.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is malformed or contains an error such as an invalid
  # parameter value or a missing required parameter.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # For Connector for SCEP for general-purpose. An object containing
  # information about the specified connector's SCEP challenge passwords.
  class Challenge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the challenge.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "ConnectorArn"

    # The date and time that the challenge was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the challenge was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The SCEP challenge password, in UUID format.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", connector_arn="
      @connector_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about the connector's challenge.
  class ChallengeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the challenge.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "ConnectorArn"

    # The date and time that the connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the connector was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Details about the specified challenge, returned by the
  # [GetChallengeMetadata](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_GetChallengeMetadata.html)
  # action.
  class ChallengeMetadataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the challenge.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "ConnectorArn"

    # The date and time that the challenge was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the challenge was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The identifier of the Amazon Web Services resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The resource type, which can be either `Connector` or `Challenge`.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # This request can't be completed for one of the following reasons because
  # the requested resource was being concurrently modified by another
  # request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Connector for SCEP is a service that links Amazon Web Services Private
  # Certificate Authority to your SCEP-enabled devices. The connector
  # brokers the exchange of certificates from Amazon Web Services Private CA
  # to your SCEP-enabled devices and mobile device management systems. The
  # connector is a complex type that contains the connector's configuration
  # settings.
  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the certificate authority associated
    # with the connector.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # The connector type.
    member type_ : (AWS::PcaConnectorScep::ConnectorType | ::String), "Type", converter: AWS::PcaConnectorScep::Converters::ConnectorType

    # Contains settings relevant to the mobile device management system that
    # you chose for the connector. If you didn't configure
    # `MobileDeviceManagement`, then the connector is for general-purpose
    # use and this object is empty.
    member mobile_device_management : AWS::PcaConnectorScep::MobileDeviceManagement::Type, "MobileDeviceManagement", converter: AWS::PcaConnectorScep::MobileDeviceManagement

    # Contains OpenID Connect (OIDC) parameters for use with Connector for
    # SCEP for Microsoft Intune. For more information about using Connector
    # for SCEP for Microsoft Intune, see [Using Connector for SCEP for
    # Microsoft
    # Intune](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlconnector-for-scep-intune.html).
    member open_id_configuration : AWS::PcaConnectorScep::OpenIdConfiguration, "OpenIdConfiguration"

    # The connector's status.
    member status : (AWS::PcaConnectorScep::ConnectorStatus | ::String), "Status", converter: AWS::PcaConnectorScep::Converters::ConnectorStatus

    # Information about why connector creation failed, if status is
    # `FAILED`.
    member status_reason : (AWS::PcaConnectorScep::ConnectorStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorScep::Converters::ConnectorStatusReason

    # The connector's HTTPS public SCEP URL.
    member endpoint : ::String, "Endpoint"

    # The date and time that the connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the connector was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorScep::ConnectorStatus, ConnectorStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorScep::ConnectorStatusReason, ConnectorStatusReason,
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {PrivatecaAccessDenied, "PRIVATECA_ACCESS_DENIED", ""},
    {PrivatecaInvalidState, "PRIVATECA_INVALID_STATE", ""},
    {PrivatecaResourceNotFound, "PRIVATECA_RESOURCE_NOT_FOUND", ""},
    {VpcEndpointResourceNotFound, "VPC_ENDPOINT_RESOURCE_NOT_FOUND", ""},
    {VpcEndpointDnsEntriesNotFound, "VPC_ENDPOINT_DNS_ENTRIES_NOT_FOUND", ""},
  )

  # Lists the Amazon Web Services Private CA SCEP connectors belonging to
  # your Amazon Web Services account.
  class ConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the connector's associated
    # certificate authority.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # The connector type.
    member type_ : (AWS::PcaConnectorScep::ConnectorType | ::String), "Type", converter: AWS::PcaConnectorScep::Converters::ConnectorType

    # Contains settings relevant to the mobile device management system that
    # you chose for the connector. If you didn't configure
    # `MobileDeviceManagement`, then the connector is for general-purpose
    # use and this object is empty.
    member mobile_device_management : AWS::PcaConnectorScep::MobileDeviceManagement::Type, "MobileDeviceManagement", converter: AWS::PcaConnectorScep::MobileDeviceManagement

    # Contains OpenID Connect (OIDC) parameters for use with Microsoft
    # Intune.
    member open_id_configuration : AWS::PcaConnectorScep::OpenIdConfiguration, "OpenIdConfiguration"

    # The connector's status. Status can be creating, active, deleting, or
    # failed.
    member status : (AWS::PcaConnectorScep::ConnectorStatus | ::String), "Status", converter: AWS::PcaConnectorScep::Converters::ConnectorStatus

    # Information about why connector creation failed, if status is
    # `FAILED`.
    member status_reason : (AWS::PcaConnectorScep::ConnectorStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorScep::Converters::ConnectorStatusReason

    # The connector's HTTPS public SCEP URL.
    member endpoint : ::String, "Endpoint"

    # The date and time that the challenge was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the challenge was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorScep::ConnectorType, ConnectorType,
    {GeneralPurpose, "GENERAL_PURPOSE", ""},
    {Intune, "INTUNE", ""},
  )

  class CreateChallengeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # create a challenge for.
    member connector_arn : ::String, "ConnectorArn", required: true

    # Custom string that can be used to distinguish between calls to the
    # [CreateChallenge](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_CreateChallenge.html)
    # action. Client tokens for `CreateChallenge` time out after five
    # minutes. Therefore, if you call `CreateChallenge` multiple times with
    # the same client token within five minutes, Connector for SCEP
    # recognizes that you are requesting only one challenge and will only
    # respond with one. If you change the client token for each call,
    # Connector for SCEP recognizes that you are requesting multiple
    # challenge passwords.
    member client_token : ::String, "ClientToken"

    # The key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateChallengeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the challenge details for the specified connector.
    member challenge : AWS::PcaConnectorScep::Challenge, "Challenge"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " challenge="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Private
    # Certificate Authority certificate authority to use with this
    # connector. Due to security vulnerabilities present in the SCEP
    # protocol, we recommend using a private CA that's dedicated for use
    # with the connector.
    #
    # To retrieve the private CAs associated with your account, you can call
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # using the Amazon Web Services Private CA API.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # If you don't supply a value, by default Connector for SCEP creates a
    # connector for general-purpose use. A general-purpose connector is
    # designed to work with clients or endpoints that support the SCEP
    # protocol, except Connector for SCEP for Microsoft Intune. With
    # connectors for general-purpose use, you manage SCEP challenge
    # passwords using Connector for SCEP. For information about
    # considerations and limitations with using Connector for SCEP, see
    # [Considerations and
    # Limitations](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlc4scep-considerations-limitations.html).
    #
    # If you provide an `IntuneConfiguration`, Connector for SCEP creates a
    # connector for use with Microsoft Intune, and you manage the challenge
    # passwords using Microsoft Intune. For more information, see [Using
    # Connector for SCEP for Microsoft
    # Intune](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlconnector-for-scep-intune.html).
    member mobile_device_management : AWS::PcaConnectorScep::MobileDeviceManagement::Type, "MobileDeviceManagement", converter: AWS::PcaConnectorScep::MobileDeviceManagement

    # If you don't supply a value, by default Connector for SCEP creates a
    # connector accessible over the public internet. If you provide a VPC
    # endpoint ID, creates a connector accessible only through that specific
    # VPC endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # Custom string that can be used to distinguish between calls to the
    # [CreateChallenge](https://docs.aws.amazon.com/pca-connector-scep/latest/APIReference/API_CreateChallenge.html)
    # action. Client tokens for `CreateChallenge` time out after five
    # minutes. Therefore, if you call `CreateChallenge` multiple times with
    # the same client token within five minutes, Connector for SCEP
    # recognizes that you are requesting only one challenge and will only
    # respond with one. If you change the client token for each call,
    # Connector for SCEP recognizes that you are requesting multiple
    # challenge passwords.
    member client_token : ::String, "ClientToken"

    # The key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "ConnectorArn"

    define_shape_methods
  end

  class DeleteChallengeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the challenge password to delete.
    member challenge_arn : ::String, "ChallengeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChallengeArn"}

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector to delete.
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorArn"}

    define_shape_methods
  end

  class GetChallengeMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the challenge.
    member challenge_arn : ::String, "ChallengeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChallengeArn"}

    define_shape_methods
  end

  class GetChallengeMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata for the challenge.
    member challenge_metadata : AWS::PcaConnectorScep::ChallengeMetadata, "ChallengeMetadata"

    define_shape_methods
  end

  class GetChallengePasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the challenge.
    member challenge_arn : ::String, "ChallengeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChallengeArn"}

    define_shape_methods
  end

  class GetChallengePasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SCEP challenge password.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorArn"}

    define_shape_methods
  end

  class GetConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The properties of the connector.
    member connector : AWS::PcaConnectorScep::Connector, "Connector"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure with an internal server.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Contains configuration details for use with Microsoft Intune. For
  # information about using Connector for SCEP for Microsoft Intune, see
  # [Using Connector for SCEP for Microsoft
  # Intune](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlconnector-for-scep-intune.html).
  #
  # When you use Connector for SCEP for Microsoft Intune, certain
  # functionalities are enabled by accessing Microsoft Intune through the
  # Microsoft API. Your use of the Connector for SCEP and accompanying
  # Amazon Web Services services doesn't remove your need to have a valid
  # license for your use of the Microsoft Intune service. You should also
  # review the [Microsoft Intune® App Protection
  # Policies](https://learn.microsoft.com/en-us/mem/intune/apps/app-protection-policy).
  class IntuneConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The directory (tenant) ID from your Microsoft Entra ID app
    # registration.
    member azure_application_id : ::String, "AzureApplicationId", required: true

    # **Required.**
    # The primary domain from your Microsoft Entra ID app registration.
    member domain : ::String, "Domain", required: true

    define_shape_methods
  end

  class ListChallengeMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of objects that you want Connector for SCEP to
    # return for this request. If more objects are available, in the
    # response, Connector for SCEP provides a `NextToken` value that you can
    # use in a subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Connector for SCEP returns a `NextToken` value
    # in the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :query, wire: "ConnectorArn"}

    define_shape_methods
  end

  class ListChallengeMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The challenge metadata for the challenges belonging to your Amazon Web
    # Services account.
    member challenges : ::Array(AWS::PcaConnectorScep::ChallengeMetadataSummary), "Challenges"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Connector for SCEP returns a `NextToken` value
    # in the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of objects that you want Connector for SCEP to
    # return for this request. If more objects are available, in the
    # response, Connector for SCEP provides a `NextToken` value that you can
    # use in a subsequent call to get the next batch of objects.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Connector for SCEP returns a `NextToken` value
    # in the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connectors belonging to your Amazon Web Services account.
    member connectors : ::Array(AWS::PcaConnectorScep::ConnectorSummary), "Connectors"

    # When you request a list of objects with a `MaxResults` setting, if the
    # number of objects that are still available for retrieval exceeds the
    # maximum you requested, Connector for SCEP returns a `NextToken` value
    # in the response. To retrieve the next batch of objects, use the token
    # returned from the prior request in your next request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # If you don't supply a value, by default Connector for SCEP creates a
  # connector for general-purpose use. A general-purpose connector is designed
  # to work with clients or endpoints that support the SCEP protocol, except
  # Connector for SCEP for Microsoft Intune. For information about
  # considerations and limitations with using Connector for SCEP, see
  # [Considerations and
  # Limitations](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlc4scep-considerations-limitations.html).
  #
  # If you provide an `IntuneConfiguration`, Connector for SCEP creates a
  # connector for use with Microsoft Intune, and you manage the challenge
  # passwords using Microsoft Intune. For more information, see [Using
  # Connector for SCEP for Microsoft
  # Intune](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlconnector-for-scep-intune.html).
  module MobileDeviceManagement
    module Readers
      define_variant_readers(
        {as_intune, Variants::Intune, AWS::PcaConnectorScep::IntuneConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration settings for use with Microsoft Intune. For information
      # about using Connector for SCEP for Microsoft Intune, see [Using
      # Connector for SCEP for Microsoft
      # Intune](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlconnector-for-scep-intune.html).
      class Intune
        getter value : AWS::PcaConnectorScep::IntuneConfiguration

        def initialize(@value : AWS::PcaConnectorScep::IntuneConfiguration)
        end

        include Readers
        override_variant_reader(as_intune, AWS::PcaConnectorScep::IntuneConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PcaConnectorScep::IntuneConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Intune | Unknown

    define_variant_factories(
      {intune, Intune, AWS::PcaConnectorScep::IntuneConfiguration},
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
                 when "Intune" then Variants::Intune.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MobileDeviceManagement",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MobileDeviceManagement",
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
              in Variants::Intune then "Intune"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PcaConnectorScep::MobileDeviceManagement::Unknown"))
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
        pull.read_array { arr << ::AWS::PcaConnectorScep::MobileDeviceManagement.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PcaConnectorScep::MobileDeviceManagement.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PcaConnectorScep::MobileDeviceManagement.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PcaConnectorScep::MobileDeviceManagement.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains OpenID Connect (OIDC) parameters for use with Microsoft Intune.
  # For more information about using Connector for SCEP for Microsoft
  # Intune, see [Using Connector for SCEP for Microsoft
  # Intune](https://docs.aws.amazon.com/privateca/latest/userguide/scep-connector.htmlconnector-for-scep-intune.html).
  class OpenIdConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The issuer value to copy into your Microsoft Entra app registration's
    # OIDC.
    member issuer : ::String, "Issuer"

    # The subject value to copy into your Microsoft Entra app registration's
    # OIDC.
    member subject : ::String, "Subject"

    # The audience value to copy into your Microsoft Entra app
    # registration's OIDC.
    member audience : ::String, "Audience"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The identifier of the Amazon Web Services resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The resource type, which can be either `Connector` or `Challenge`.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The operation tried to access a nonexistent resource. The resource might
  # be incorrectly specified, or it might have a status other than `ACTIVE`.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The resource type, which can be either `Connector` or `Challenge`.
    member resource_type : ::String, "ResourceType"

    # **Required.**
    # Identifies the originating service.
    member service_code : ::String, "ServiceCode"

    # **Required.**
    # The quota identifier.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The limit on the number of requests per second was exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Specifies a list of tag keys that you want to remove from the
    # specified resources.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The reason for the validation error, if available. The service doesn't
    # return a reason for every validation exception.
    member reason : (AWS::PcaConnectorScep::ValidationExceptionReason | ::String), "Reason", converter: AWS::PcaConnectorScep::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # An input validation error occurred. For example, invalid characters in a
  # name tag, or an invalid pagination token.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorScep::ValidationExceptionReason, ValidationExceptionReason,
    {CaCertValidityTooShort, "CA_CERT_VALIDITY_TOO_SHORT", ""},
    {InvalidCaUsageMode, "INVALID_CA_USAGE_MODE", ""},
    {InvalidConnectorType, "INVALID_CONNECTOR_TYPE", ""},
    {InvalidState, "INVALID_STATE", ""},
    {NoClientToken, "NO_CLIENT_TOKEN", ""},
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {Other, "OTHER", ""},
  )
end
