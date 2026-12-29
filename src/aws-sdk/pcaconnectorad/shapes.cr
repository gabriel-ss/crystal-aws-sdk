require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PcaConnectorAd
  # An access control entry allows or denies Active Directory groups based
  # on their security identifiers (SIDs) from enrolling and/or autoenrolling
  # with the template.
  class AccessControlEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the Active Directory group. This name does not need to match
    # the group name in Active Directory.
    member group_display_name : ::String, "GroupDisplayName"

    # Security identifier (SID) of the group object from Active Directory.
    # The SID starts with "S-".
    member group_security_identifier : ::String, "GroupSecurityIdentifier"

    # Permissions to allow or deny an Active Directory group to enroll or
    # autoenroll certificates issued against a template.
    member access_rights : AWS::PcaConnectorAd::AccessRights, "AccessRights"

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn"

    # The date and time that the Access Control Entry was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Access Control Entry was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Summary of group access control entries that allow or deny Active
  # Directory groups based on their security identifiers (SIDs) from
  # enrolling and/or autofenrolling with the template.
  class AccessControlEntrySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the Active Directory group. This name does not need to match
    # the group name in Active Directory.
    member group_display_name : ::String, "GroupDisplayName"

    # Security identifier (SID) of the group object from Active Directory.
    # The SID starts with "S-".
    member group_security_identifier : ::String, "GroupSecurityIdentifier"

    # Allow or deny an Active Directory group from enrolling and
    # autoenrolling certificates issued against a template.
    member access_rights : AWS::PcaConnectorAd::AccessRights, "AccessRights"

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn"

    # The date and time that the Access Control Entry was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the Access Control Entry was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You can receive this error if you attempt to create a resource share
  # when you don't have the required permissions. This can be caused by
  # insufficient permissions in policies attached to your Amazon Web
  # Services Identity and Access Management (IAM) principal. It can also
  # happen because of restrictions in place from an Amazon Web Services
  # Organizations service control policy (SCP) that affects your Amazon Web
  # Services account.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::AccessRight, AccessRight,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # Allow or deny permissions for an Active Directory group to enroll or
  # autoenroll certificates for a template.
  class AccessRights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allow or deny an Active Directory group from enrolling certificates
    # issued against a template.
    member enroll : (AWS::PcaConnectorAd::AccessRight | ::String), "Enroll", converter: AWS::PcaConnectorAd::Converters::AccessRight

    # Allow or deny an Active Directory group from autoenrolling
    # certificates issued against a template. The Active Directory group
    # must be allowed to enroll to allow autoenrollment
    member auto_enroll : (AWS::PcaConnectorAd::AccessRight | ::String), "AutoEnroll", converter: AWS::PcaConnectorAd::Converters::AccessRight

    define_shape_methods
  end

  # Application policies describe what the certificate can be used for.
  class ApplicationPolicies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Application policies describe what the certificate can be used for.
    member policies : ::Array(AWS::PcaConnectorAd::ApplicationPolicy::Type), "Policies", converter: AWS::PcaConnectorAd::ApplicationPolicy::JSONArrayConverter, required: true

    # Marks the application policy extension as critical.
    member critical : ::Bool, "Critical"

    define_shape_methods
  end

  # Application policies describe what the certificate can be used for.
  module ApplicationPolicy
    module Readers
      define_variant_readers(
        {as_policy_type, Variants::PolicyType, (AWS::PcaConnectorAd::ApplicationPolicyType | ::String)},
        {as_policy_object_identifier, Variants::PolicyObjectIdentifier, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The type of application policy
      class PolicyType
        getter value : (AWS::PcaConnectorAd::ApplicationPolicyType | ::String)

        def initialize(@value : (AWS::PcaConnectorAd::ApplicationPolicyType | ::String))
        end

        include Readers
        override_variant_reader(as_policy_type, (AWS::PcaConnectorAd::ApplicationPolicyType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PcaConnectorAd::Converters::ApplicationPolicyType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::PcaConnectorAd::Converters::ApplicationPolicyType.to_json(value, json)
        end
      end

      # The object identifier (OID) of an application policy.
      class PolicyObjectIdentifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_policy_object_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PolicyType | Variants::PolicyObjectIdentifier | Unknown

    define_variant_factories(
      {policy_type, PolicyType, (AWS::PcaConnectorAd::ApplicationPolicyType | ::String)},
      {policy_object_identifier, PolicyObjectIdentifier, ::String},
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
                 when "PolicyType"             then Variants::PolicyType.new(pull)
                 when "PolicyObjectIdentifier" then Variants::PolicyObjectIdentifier.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApplicationPolicy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApplicationPolicy",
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
              in Variants::PolicyType             then "PolicyType"
              in Variants::PolicyObjectIdentifier then "PolicyObjectIdentifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PcaConnectorAd::ApplicationPolicy::Unknown"))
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
        pull.read_array { arr << ::AWS::PcaConnectorAd::ApplicationPolicy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PcaConnectorAd::ApplicationPolicy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PcaConnectorAd::ApplicationPolicy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PcaConnectorAd::ApplicationPolicy.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ApplicationPolicyType, ApplicationPolicyType,
    {AllApplicationPolicies, "ALL_APPLICATION_POLICIES", ""},
    {AnyPurpose, "ANY_PURPOSE", ""},
    {AttestationIdentityKeyCertificate, "ATTESTATION_IDENTITY_KEY_CERTIFICATE", ""},
    {CertificateRequestAgent, "CERTIFICATE_REQUEST_AGENT", ""},
    {ClientAuthentication, "CLIENT_AUTHENTICATION", ""},
    {CodeSigning, "CODE_SIGNING", ""},
    {CtlUsage, "CTL_USAGE", ""},
    {DigitalRights, "DIGITAL_RIGHTS", ""},
    {DirectoryServiceEmailReplication, "DIRECTORY_SERVICE_EMAIL_REPLICATION", ""},
    {DisallowedList, "DISALLOWED_LIST", ""},
    {DnsServerTrust, "DNS_SERVER_TRUST", ""},
    {DocumentEncryption, "DOCUMENT_ENCRYPTION", ""},
    {DocumentSigning, "DOCUMENT_SIGNING", ""},
    {DynamicCodeGenerator, "DYNAMIC_CODE_GENERATOR", ""},
    {EarlyLaunchAntimalwareDriver, "EARLY_LAUNCH_ANTIMALWARE_DRIVER", ""},
    {EmbeddedWindowsSystemComponentVerification, "EMBEDDED_WINDOWS_SYSTEM_COMPONENT_VERIFICATION", ""},
    {Enclave, "ENCLAVE", ""},
    {EncryptingFileSystem, "ENCRYPTING_FILE_SYSTEM", ""},
    {EndorsementKeyCertificate, "ENDORSEMENT_KEY_CERTIFICATE", ""},
    {FileRecovery, "FILE_RECOVERY", ""},
    {HalExtension, "HAL_EXTENSION", ""},
    {IpSecurityEndSystem, "IP_SECURITY_END_SYSTEM", ""},
    {IpSecurityIkeIntermediate, "IP_SECURITY_IKE_INTERMEDIATE", ""},
    {IpSecurityTunnelTermination, "IP_SECURITY_TUNNEL_TERMINATION", ""},
    {IpSecurityUser, "IP_SECURITY_USER", ""},
    {IsolatedUserMode, "ISOLATED_USER_MODE", ""},
    {KdcAuthentication, "KDC_AUTHENTICATION", ""},
    {KernelModeCodeSigning, "KERNEL_MODE_CODE_SIGNING", ""},
    {KeyPackLicenses, "KEY_PACK_LICENSES", ""},
    {KeyRecovery, "KEY_RECOVERY", ""},
    {KeyRecoveryAgent, "KEY_RECOVERY_AGENT", ""},
    {LicenseServerVerification, "LICENSE_SERVER_VERIFICATION", ""},
    {LifetimeSigning, "LIFETIME_SIGNING", ""},
    {MicrosoftPublisher, "MICROSOFT_PUBLISHER", ""},
    {MicrosoftTimeStamping, "MICROSOFT_TIME_STAMPING", ""},
    {MicrosoftTrustListSigning, "MICROSOFT_TRUST_LIST_SIGNING", ""},
    {OcspSigning, "OCSP_SIGNING", ""},
    {OemWindowsSystemComponentVerification, "OEM_WINDOWS_SYSTEM_COMPONENT_VERIFICATION", ""},
    {PlatformCertificate, "PLATFORM_CERTIFICATE", ""},
    {PreviewBuildSigning, "PREVIEW_BUILD_SIGNING", ""},
    {PrivateKeyArchival, "PRIVATE_KEY_ARCHIVAL", ""},
    {ProtectedProcessLightVerification, "PROTECTED_PROCESS_LIGHT_VERIFICATION", ""},
    {ProtectedProcessVerification, "PROTECTED_PROCESS_VERIFICATION", ""},
    {QualifiedSubordination, "QUALIFIED_SUBORDINATION", ""},
    {RevokedListSigner, "REVOKED_LIST_SIGNER", ""},
    {RootProgramAutoUpdateCaRevocation, "ROOT_PROGRAM_AUTO_UPDATE_CA_REVOCATION", ""},
    {RootProgramAutoUpdateEndRevocation, "ROOT_PROGRAM_AUTO_UPDATE_END_REVOCATION", ""},
    {RootProgramNoOscpFailoverToCrl, "ROOT_PROGRAM_NO_OSCP_FAILOVER_TO_CRL", ""},
    {RootListSigner, "ROOT_LIST_SIGNER", ""},
    {SecureEmail, "SECURE_EMAIL", ""},
    {ServerAuthentication, "SERVER_AUTHENTICATION", ""},
    {SmartCardLogin, "SMART_CARD_LOGIN", ""},
    {SpcEncryptedDigestRetryCount, "SPC_ENCRYPTED_DIGEST_RETRY_COUNT", ""},
    {SpcRelaxedPeMarkerCheck, "SPC_RELAXED_PE_MARKER_CHECK", ""},
    {TimeStamping, "TIME_STAMPING", ""},
    {WindowsHardwareDriverAttestedVerification, "WINDOWS_HARDWARE_DRIVER_ATTESTED_VERIFICATION", ""},
    {WindowsHardwareDriverExtendedVerification, "WINDOWS_HARDWARE_DRIVER_EXTENDED_VERIFICATION", ""},
    {WindowsHardwareDriverVerification, "WINDOWS_HARDWARE_DRIVER_VERIFICATION", ""},
    {WindowsHelloRecoveryKeyEncryption, "WINDOWS_HELLO_RECOVERY_KEY_ENCRYPTION", ""},
    {WindowsKitsComponent, "WINDOWS_KITS_COMPONENT", ""},
    {WindowsRtVerification, "WINDOWS_RT_VERIFICATION", ""},
    {WindowsSoftwareExtensionVerification, "WINDOWS_SOFTWARE_EXTENSION_VERIFICATION", ""},
    {WindowsStore, "WINDOWS_STORE", ""},
    {WindowsSystemComponentVerification, "WINDOWS_SYSTEM_COMPONENT_VERIFICATION", ""},
    {WindowsTcbComponent, "WINDOWS_TCB_COMPONENT", ""},
    {WindowsThirdPartyApplicationComponent, "WINDOWS_THIRD_PARTY_APPLICATION_COMPONENT", ""},
    {WindowsUpdate, "WINDOWS_UPDATE", ""},
  )

  # Information describing the end of the validity period of the
  # certificate. This parameter sets the “Not After” date for the
  # certificate. Certificate validity is the period of time during which a
  # certificate is valid. Validity can be expressed as an explicit date and
  # time when the certificate expires, or as a span of time after issuance,
  # stated in days, months, or years. For more information, see Validity in
  # RFC 5280. This value is unaffected when ValidityNotBefore is also
  # specified. For example, if Validity is set to 20 days in the future, the
  # certificate will expire 20 days from issuance time regardless of the
  # ValidityNotBefore value.
  class CertificateValidity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information describing the end of the validity period of the
    # certificate. This parameter sets the “Not After” date for the
    # certificate. Certificate validity is the period of time during which a
    # certificate is valid. Validity can be expressed as an explicit date
    # and time when the certificate expires, or as a span of time after
    # issuance, stated in days, months, or years. For more information, see
    # Validity in RFC 5280. This value is unaffected when ValidityNotBefore
    # is also specified. For example, if Validity is set to 20 days in the
    # future, the certificate will expire 20 days from issuance time
    # regardless of the ValidityNotBefore value.
    member validity_period : AWS::PcaConnectorAd::ValidityPeriod, "ValidityPeriod", required: true

    # **Required.**
    # Renewal period is the period of time before certificate expiration
    # when a new certificate will be requested.
    member renewal_period : AWS::PcaConnectorAd::ValidityPeriod, "RenewalPeriod", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ClientCompatibilityV2, ClientCompatibilityV2,
    {WindowsServer2003, "WINDOWS_SERVER_2003", ""},
    {WindowsServer2008, "WINDOWS_SERVER_2008", ""},
    {WindowsServer2008R2, "WINDOWS_SERVER_2008_R2", ""},
    {WindowsServer2012, "WINDOWS_SERVER_2012", ""},
    {WindowsServer2012R2, "WINDOWS_SERVER_2012_R2", ""},
    {WindowsServer2016, "WINDOWS_SERVER_2016", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ClientCompatibilityV3, ClientCompatibilityV3,
    {WindowsServer2008, "WINDOWS_SERVER_2008", ""},
    {WindowsServer2008R2, "WINDOWS_SERVER_2008_R2", ""},
    {WindowsServer2012, "WINDOWS_SERVER_2012", ""},
    {WindowsServer2012R2, "WINDOWS_SERVER_2012_R2", ""},
    {WindowsServer2016, "WINDOWS_SERVER_2016", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ClientCompatibilityV4, ClientCompatibilityV4,
    {WindowsServer2012, "WINDOWS_SERVER_2012", ""},
    {WindowsServer2012R2, "WINDOWS_SERVER_2012_R2", ""},
    {WindowsServer2016, "WINDOWS_SERVER_2016", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The identifier of the Amazon Web Services resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The resource type, which can be one of `Connector`, `Template`,
    # `TemplateGroupAccessControlEntry`, `ServicePrincipalName`, or
    # `DirectoryRegistration`.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # This request cannot be completed for one of the following reasons
  # because the requested resource was being concurrently modified by
  # another request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Amazon Web Services Private CA Connector for Active Directory is a
  # service that links your Active Directory with Amazon Web Services
  # Private CA. The connector brokers the exchange of certificates from
  # Amazon Web Services Private CA to domain-joined users and machines
  # managed with Active Directory.
  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the certificate authority being
    # used.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # Certificate enrollment endpoint for Active Directory domain-joined
    # objects reach out to when requesting certificates.
    member certificate_enrollment_policy_server_endpoint : ::String, "CertificateEnrollmentPolicyServerEndpoint"

    # The identifier of the Active Directory.
    member directory_id : ::String, "DirectoryId"

    # Information of the VPC and security group(s) used with the connector.
    member vpc_information : AWS::PcaConnectorAd::VpcInformation, "VpcInformation"

    # Status of the connector. Status can be creating, active, deleting, or
    # failed.
    member status : (AWS::PcaConnectorAd::ConnectorStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::ConnectorStatus

    # Additional information about the connector status if the status is
    # failed.
    member status_reason : (AWS::PcaConnectorAd::ConnectorStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorAd::Converters::ConnectorStatusReason

    # The date and time that the connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the connector was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ConnectorStatus, ConnectorStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ConnectorStatusReason, ConnectorStatusReason,
    {CaCertificateRegistrationFailed, "CA_CERTIFICATE_REGISTRATION_FAILED", ""},
    {DirectoryAccessDenied, "DIRECTORY_ACCESS_DENIED", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {InsufficientFreeAddresses, "INSUFFICIENT_FREE_ADDRESSES", ""},
    {InvalidSubnetIpProtocol, "INVALID_SUBNET_IP_PROTOCOL", ""},
    {PrivatecaAccessDenied, "PRIVATECA_ACCESS_DENIED", ""},
    {PrivatecaResourceNotFound, "PRIVATECA_RESOURCE_NOT_FOUND", ""},
    {SecurityGroupNotInVpc, "SECURITY_GROUP_NOT_IN_VPC", ""},
    {VpcAccessDenied, "VPC_ACCESS_DENIED", ""},
    {VpcEndpointLimitExceeded, "VPC_ENDPOINT_LIMIT_EXCEEDED", ""},
    {VpcResourceNotFound, "VPC_RESOURCE_NOT_FOUND", ""},
  )

  # Summary description of the Amazon Web Services Private CA AD connectors
  # belonging to an Amazon Web Services account.
  class ConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the certificate authority being
    # used.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # Certificate enrollment endpoint for Active Directory domain-joined
    # objects to request certificates.
    member certificate_enrollment_policy_server_endpoint : ::String, "CertificateEnrollmentPolicyServerEndpoint"

    # The identifier of the Active Directory.
    member directory_id : ::String, "DirectoryId"

    # Information of the VPC and security group(s) used with the connector.
    member vpc_information : AWS::PcaConnectorAd::VpcInformation, "VpcInformation"

    # Status of the connector. Status can be creating, active, deleting, or
    # failed.
    member status : (AWS::PcaConnectorAd::ConnectorStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::ConnectorStatus

    # Additional information about the connector status if the status is
    # failed.
    member status_reason : (AWS::PcaConnectorAd::ConnectorStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorAd::Converters::ConnectorStatusReason

    # The date and time that the connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the connector was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Active Directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the certificate authority being
    # used.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # Information about your VPC and security groups used with the
    # connector.
    member vpc_information : AWS::PcaConnectorAd::VpcInformation, "VpcInformation", required: true

    # Idempotency token.
    member client_token : ::String, "ClientToken"

    # Metadata assigned to a connector consisting of a key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If successful, the Amazon Resource Name (ARN) of the connector for
    # Active Directory.
    member connector_arn : ::String, "ConnectorArn"

    define_shape_methods
  end

  class CreateDirectoryRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Active Directory.
    member directory_id : ::String, "DirectoryId", required: true

    # Idempotency token.
    member client_token : ::String, "ClientToken"

    # Metadata assigned to a directory registration consisting of a
    # key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDirectoryRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn"

    define_shape_methods
  end

  class CreateServicePrincipalNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DirectoryRegistrationArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorArn"}

    # Idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTemplateGroupAccessControlEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    # Security identifier (SID) of the group object from Active Directory.
    # The SID starts with "S-".
    member group_security_identifier : ::String, "GroupSecurityIdentifier", required: true

    # **Required.**
    # Name of the Active Directory group. This name does not need to match
    # the group name in Active Directory.
    member group_display_name : ::String, "GroupDisplayName", required: true

    # **Required.**
    # Allow or deny permissions for an Active Directory group to enroll or
    # autoenroll certificates for a template.
    member access_rights : AWS::PcaConnectorAd::AccessRights, "AccessRights", required: true

    # Idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn", required: true

    # **Required.**
    # Name of the template. The template name must be unique.
    member name : ::String, "Name", required: true

    # **Required.**
    # Template configuration to define the information included in
    # certificates. Define certificate validity and renewal periods,
    # certificate request handling and enrollment options, key usage
    # extensions, application policies, and cryptography settings.
    member definition : AWS::PcaConnectorAd::TemplateDefinition::Type, "Definition", converter: AWS::PcaConnectorAd::TemplateDefinition, required: true

    # Idempotency token.
    member client_token : ::String, "ClientToken"

    # Metadata assigned to a template consisting of a key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If successful, the Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "TemplateArn"

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorArn"}

    define_shape_methods
  end

  class DeleteDirectoryRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DirectoryRegistrationArn"}

    define_shape_methods
  end

  class DeleteServicePrincipalNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DirectoryRegistrationArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorArn"}

    define_shape_methods
  end

  class DeleteTemplateGroupAccessControlEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    # Security identifier (SID) of the group object from Active Directory.
    # The SID starts with "S-".
    member group_security_identifier : ::String, "GroupSecurityIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupSecurityIdentifier"}

    define_shape_methods
  end

  class DeleteTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    define_shape_methods
  end

  # The directory registration represents the authorization of the connector
  # service with a directory.
  class DirectoryRegistration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # CreateDirectoryRegistration.
    member arn : ::String, "Arn"

    # The identifier of the Active Directory.
    member directory_id : ::String, "DirectoryId"

    # Status of the directory registration.
    member status : (AWS::PcaConnectorAd::DirectoryRegistrationStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::DirectoryRegistrationStatus

    # Additional information about the directory registration status if the
    # status is failed.
    member status_reason : (AWS::PcaConnectorAd::DirectoryRegistrationStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorAd::Converters::DirectoryRegistrationStatusReason

    # The date and time that the directory registration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the directory registration was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::DirectoryRegistrationStatus, DirectoryRegistrationStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::DirectoryRegistrationStatusReason, DirectoryRegistrationStatusReason,
    {DirectoryAccessDenied, "DIRECTORY_ACCESS_DENIED", ""},
    {DirectoryResourceNotFound, "DIRECTORY_RESOURCE_NOT_FOUND", ""},
    {DirectoryNotActive, "DIRECTORY_NOT_ACTIVE", ""},
    {DirectoryNotReachable, "DIRECTORY_NOT_REACHABLE", ""},
    {DirectoryTypeNotSupported, "DIRECTORY_TYPE_NOT_SUPPORTED", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  # The directory registration represents the authorization of the connector
  # service with the Active Directory.
  class DirectoryRegistrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member arn : ::String, "Arn"

    # The identifier of the Active Directory.
    member directory_id : ::String, "DirectoryId"

    # Status of the directory registration.
    member status : (AWS::PcaConnectorAd::DirectoryRegistrationStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::DirectoryRegistrationStatus

    # Additional information about the directory registration status if the
    # status is failed.
    member status_reason : (AWS::PcaConnectorAd::DirectoryRegistrationStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorAd::Converters::DirectoryRegistrationStatusReason

    # The date and time that the directory registration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the directory registration was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Template configurations for v2 template schema.
  class EnrollmentFlagsV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include symmetric algorithms allowed by the subject.
    member include_symmetric_algorithms : ::Bool, "IncludeSymmetricAlgorithms"

    # Require user interaction when the subject is enrolled and the private
    # key associated with the certificate is used.
    member user_interaction_required : ::Bool, "UserInteractionRequired"

    # Delete expired or revoked certificates instead of archiving them.
    member remove_invalid_certificate_from_personal_store : ::Bool, "RemoveInvalidCertificateFromPersonalStore"

    # This flag instructs the CA to not include the security extension
    # szOID_NTDS_CA_SECURITY_EXT (OID:1.3.6.1.4.1.311.25.2), as specified in
    # [MS-WCCE] sections 2.2.2.7.7.4 and 3.2.2.6.2.1.4.5.9, in the issued
    # certificate. This addresses a Windows Kerberos elevation-of-privilege
    # vulnerability.
    member no_security_extension : ::Bool, "NoSecurityExtension"

    # Allow renewal using the same key.
    member enable_key_reuse_on_nt_token_keyset_storage_full : ::Bool, "EnableKeyReuseOnNtTokenKeysetStorageFull"

    define_shape_methods
  end

  # Template configurations for v3 template schema.
  class EnrollmentFlagsV3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include symmetric algorithms allowed by the subject.
    member include_symmetric_algorithms : ::Bool, "IncludeSymmetricAlgorithms"

    # Require user interaction when the subject is enrolled and the private
    # key associated with the certificate is used.
    member user_interaction_required : ::Bool, "UserInteractionRequired"

    # Delete expired or revoked certificates instead of archiving them.
    member remove_invalid_certificate_from_personal_store : ::Bool, "RemoveInvalidCertificateFromPersonalStore"

    # This flag instructs the CA to not include the security extension
    # szOID_NTDS_CA_SECURITY_EXT (OID:1.3.6.1.4.1.311.25.2), as specified in
    # [MS-WCCE] sections 2.2.2.7.7.4 and 3.2.2.6.2.1.4.5.9, in the issued
    # certificate. This addresses a Windows Kerberos elevation-of-privilege
    # vulnerability.
    member no_security_extension : ::Bool, "NoSecurityExtension"

    # Allow renewal using the same key.
    member enable_key_reuse_on_nt_token_keyset_storage_full : ::Bool, "EnableKeyReuseOnNtTokenKeysetStorageFull"

    define_shape_methods
  end

  # Template configurations for v4 template schema.
  class EnrollmentFlagsV4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include symmetric algorithms allowed by the subject.
    member include_symmetric_algorithms : ::Bool, "IncludeSymmetricAlgorithms"

    # Require user interaction when the subject is enrolled and the private
    # key associated with the certificate is used.
    member user_interaction_required : ::Bool, "UserInteractionRequired"

    # Delete expired or revoked certificates instead of archiving them.
    member remove_invalid_certificate_from_personal_store : ::Bool, "RemoveInvalidCertificateFromPersonalStore"

    # This flag instructs the CA to not include the security extension
    # szOID_NTDS_CA_SECURITY_EXT (OID:1.3.6.1.4.1.311.25.2), as specified in
    # [MS-WCCE] sections 2.2.2.7.7.4 and 3.2.2.6.2.1.4.5.9, in the issued
    # certificate. This addresses a Windows Kerberos elevation-of-privilege
    # vulnerability.
    member no_security_extension : ::Bool, "NoSecurityExtension"

    # Allow renewal using the same key.
    member enable_key_reuse_on_nt_token_keyset_storage_full : ::Bool, "EnableKeyReuseOnNtTokenKeysetStorageFull"

    define_shape_methods
  end

  # Certificate extensions for v2 template schema
  class ExtensionsV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key usage extension defines the purpose (e.g., encipherment,
    # signature, certificate signing) of the key contained in the
    # certificate.
    member key_usage : AWS::PcaConnectorAd::KeyUsage, "KeyUsage", required: true

    # Application policies specify what the certificate is used for and its
    # purpose.
    member application_policies : AWS::PcaConnectorAd::ApplicationPolicies, "ApplicationPolicies"

    define_shape_methods
  end

  # Certificate extensions for v3 template schema
  class ExtensionsV3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key usage extension defines the purpose (e.g., encipherment,
    # signature, certificate signing) of the key contained in the
    # certificate.
    member key_usage : AWS::PcaConnectorAd::KeyUsage, "KeyUsage", required: true

    # Application policies specify what the certificate is used for and its
    # purpose.
    member application_policies : AWS::PcaConnectorAd::ApplicationPolicies, "ApplicationPolicies"

    define_shape_methods
  end

  # Certificate extensions for v4 template schema
  class ExtensionsV4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key usage extension defines the purpose (e.g., encipherment,
    # signature) of the key contained in the certificate.
    member key_usage : AWS::PcaConnectorAd::KeyUsage, "KeyUsage", required: true

    # Application policies specify what the certificate is used for and its
    # purpose.
    member application_policies : AWS::PcaConnectorAd::ApplicationPolicies, "ApplicationPolicies"

    define_shape_methods
  end

  # General flags for v2 template schema that defines if the template is for
  # a machine or a user and if the template can be issued using
  # autoenrollment.
  class GeneralFlagsV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows certificate issuance using autoenrollment. Set to TRUE to allow
    # autoenrollment.
    member auto_enrollment : ::Bool, "AutoEnrollment"

    # Defines if the template is for machines or users. Set to TRUE if the
    # template is for machines. Set to FALSE if the template is for users.
    member machine_type : ::Bool, "MachineType"

    define_shape_methods
  end

  # General flags for v3 template schema that defines if the template is for
  # a machine or a user and if the template can be issued using
  # autoenrollment.
  class GeneralFlagsV3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows certificate issuance using autoenrollment. Set to TRUE to allow
    # autoenrollment.
    member auto_enrollment : ::Bool, "AutoEnrollment"

    # Defines if the template is for machines or users. Set to TRUE if the
    # template is for machines. Set to FALSE if the template is for users
    member machine_type : ::Bool, "MachineType"

    define_shape_methods
  end

  # General flags for v4 template schema that defines if the template is for
  # a machine or a user and if the template can be issued using
  # autoenrollment.
  class GeneralFlagsV4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows certificate issuance using autoenrollment. Set to TRUE to allow
    # autoenrollment.
    member auto_enrollment : ::Bool, "AutoEnrollment"

    # Defines if the template is for machines or users. Set to TRUE if the
    # template is for machines. Set to FALSE if the template is for users
    member machine_type : ::Bool, "MachineType"

    define_shape_methods
  end

  class GetConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorArn"}

    define_shape_methods
  end

  class GetConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains information about your connector.
    member connector : AWS::PcaConnectorAd::Connector, "Connector"

    define_shape_methods
  end

  class GetDirectoryRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DirectoryRegistrationArn"}

    define_shape_methods
  end

  class GetDirectoryRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The directory registration represents the authorization of the
    # connector service with a directory.
    member directory_registration : AWS::PcaConnectorAd::DirectoryRegistration, "DirectoryRegistration"

    define_shape_methods
  end

  class GetServicePrincipalNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DirectoryRegistrationArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorArn"}

    define_shape_methods
  end

  class GetServicePrincipalNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service principal name that the connector uses to authenticate
    # with Active Directory.
    member service_principal_name : AWS::PcaConnectorAd::ServicePrincipalName, "ServicePrincipalName"

    define_shape_methods
  end

  class GetTemplateGroupAccessControlEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    # Security identifier (SID) of the group object from Active Directory.
    # The SID starts with "S-".
    member group_security_identifier : ::String, "GroupSecurityIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupSecurityIdentifier"}

    define_shape_methods
  end

  class GetTemplateGroupAccessControlEntryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An access control entry allows or denies an Active Directory group
    # from enrolling and/or autoenrolling with a template.
    member access_control_entry : AWS::PcaConnectorAd::AccessControlEntry, "AccessControlEntry"

    define_shape_methods
  end

  class GetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    define_shape_methods
  end

  class GetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A certificate template that the connector uses to issue certificates
    # from a private CA.
    member template : AWS::PcaConnectorAd::Template, "Template"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::HashAlgorithm, HashAlgorithm,
    {Sha256, "SHA256", ""},
    {Sha384, "SHA384", ""},
    {Sha512, "SHA512", ""},
  )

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

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", ""},
    {Dualstack, "DUALSTACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::KeySpec, KeySpec,
    {KeyExchange, "KEY_EXCHANGE", ""},
    {Signature, "SIGNATURE", ""},
  )

  # The key usage extension defines the purpose (e.g., encipherment,
  # signature) of the key contained in the certificate.
  class KeyUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key usage flags represent the purpose (e.g., encipherment,
    # signature) of the key contained in the certificate.
    member usage_flags : AWS::PcaConnectorAd::KeyUsageFlags, "UsageFlags", required: true

    # Sets the key usage extension to critical.
    member critical : ::Bool, "Critical"

    define_shape_methods
  end

  # The key usage flags represent the purpose (e.g., encipherment,
  # signature) of the key contained in the certificate.
  class KeyUsageFlags
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The digitalSignature is asserted when the subject public key is used
    # for verifying digital signatures.
    member digital_signature : ::Bool, "DigitalSignature"

    # NonRepudiation is asserted when the subject public key is used to
    # verify digital signatures.
    member non_repudiation : ::Bool, "NonRepudiation"

    # KeyEncipherment is asserted when the subject public key is used for
    # enciphering private or secret keys, i.e., for key transport.
    member key_encipherment : ::Bool, "KeyEncipherment"

    # DataEncipherment is asserted when the subject public key is used for
    # directly enciphering raw user data without the use of an intermediate
    # symmetric cipher.
    member data_encipherment : ::Bool, "DataEncipherment"

    # KeyAgreement is asserted when the subject public key is used for key
    # agreement.
    member key_agreement : ::Bool, "KeyAgreement"

    define_shape_methods
  end

  # The key usage property defines the purpose of the private key contained in
  # the certificate. You can specify specific purposes using property flags or
  # all by using property type ALL.
  module KeyUsageProperty
    module Readers
      define_variant_readers(
        {as_property_type, Variants::PropertyType, (AWS::PcaConnectorAd::KeyUsagePropertyType | ::String)},
        {as_property_flags, Variants::PropertyFlags, AWS::PcaConnectorAd::KeyUsagePropertyFlags},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # You can specify all key usages using property type ALL. You can use
      # property type or property flags but not both.
      class PropertyType
        getter value : (AWS::PcaConnectorAd::KeyUsagePropertyType | ::String)

        def initialize(@value : (AWS::PcaConnectorAd::KeyUsagePropertyType | ::String))
        end

        include Readers
        override_variant_reader(as_property_type, (AWS::PcaConnectorAd::KeyUsagePropertyType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PcaConnectorAd::Converters::KeyUsagePropertyType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::PcaConnectorAd::Converters::KeyUsagePropertyType.to_json(value, json)
        end
      end

      # You can specify key usage for encryption, key agreement, and
      # signature. You can use property flags or property type but not both.
      class PropertyFlags
        getter value : AWS::PcaConnectorAd::KeyUsagePropertyFlags

        def initialize(@value : AWS::PcaConnectorAd::KeyUsagePropertyFlags)
        end

        include Readers
        override_variant_reader(as_property_flags, AWS::PcaConnectorAd::KeyUsagePropertyFlags)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PcaConnectorAd::KeyUsagePropertyFlags.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PropertyType | Variants::PropertyFlags | Unknown

    define_variant_factories(
      {property_type, PropertyType, (AWS::PcaConnectorAd::KeyUsagePropertyType | ::String)},
      {property_flags, PropertyFlags, AWS::PcaConnectorAd::KeyUsagePropertyFlags},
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
                 when "PropertyType"  then Variants::PropertyType.new(pull)
                 when "PropertyFlags" then Variants::PropertyFlags.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "KeyUsageProperty",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "KeyUsageProperty",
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
              in Variants::PropertyType  then "PropertyType"
              in Variants::PropertyFlags then "PropertyFlags"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PcaConnectorAd::KeyUsageProperty::Unknown"))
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
        pull.read_array { arr << ::AWS::PcaConnectorAd::KeyUsageProperty.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PcaConnectorAd::KeyUsageProperty.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PcaConnectorAd::KeyUsageProperty.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PcaConnectorAd::KeyUsageProperty.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies key usage.
  class KeyUsagePropertyFlags
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows key for encryption and decryption.
    member decrypt : ::Bool, "Decrypt"

    # Allows key exchange without encryption.
    member key_agreement : ::Bool, "KeyAgreement"

    # Allow key use for digital signature.
    member sign : ::Bool, "Sign"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::KeyUsagePropertyType, KeyUsagePropertyType,
    {All, "ALL", ""},
  )

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response on each page. If additional
    # items exist beyond the number you specify, the `NextToken` element is
    # sent in the response. Use this `NextToken` value in a subsequent
    # request to retrieve additional items.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about each connector you have created.
    member connectors : ::Array(AWS::PcaConnectorAd::ConnectorSummary), "Connectors"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the NextToken parameter from the response you just received.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDirectoryRegistrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response on each page. If additional
    # items exist beyond the number you specify, the `NextToken` element is
    # sent in the response. Use this `NextToken` value in a subsequent
    # request to retrieve additional items.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListDirectoryRegistrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about each directory registration you have
    # created.
    member directory_registrations : ::Array(AWS::PcaConnectorAd::DirectoryRegistrationSummary), "DirectoryRegistrations"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListServicePrincipalNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response on each page. If additional
    # items exist beyond the number you specify, the `NextToken` element is
    # sent in the response. Use this `NextToken` value in a subsequent
    # request to retrieve additional items.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DirectoryRegistrationArn"}

    define_shape_methods
  end

  class ListServicePrincipalNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service principal name, if any, that the connector uses to
    # authenticate with Active Directory.
    member service_principal_names : ::Array(AWS::PcaConnectorAd::ServicePrincipalNameSummary), "ServicePrincipalNames"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you created the
    # resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags, if any, that are associated with your resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListTemplateGroupAccessControlEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response on each page. If additional
    # items exist beyond the number you specify, the `NextToken` element is
    # sent in the response. Use this `NextToken` value in a subsequent
    # request to retrieve additional items.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    define_shape_methods
  end

  class ListTemplateGroupAccessControlEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An access control entry grants or denies permission to an Active
    # Directory group to enroll certificates for a template.
    member access_control_entries : ::Array(AWS::PcaConnectorAd::AccessControlEntrySummary), "AccessControlEntries"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response on each page. If additional
    # items exist beyond the number you specify, the `NextToken` element is
    # sent in the response. Use this `NextToken` value in a subsequent
    # request to retrieve additional items.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn", ignore_serialize: true, required: true, http: {location: :query, wire: "ConnectorArn"}

    define_shape_methods
  end

  class ListTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Custom configuration templates used when issuing a certificate.
    member templates : ::Array(AWS::PcaConnectorAd::TemplateSummary), "Templates"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::PrivateKeyAlgorithm, PrivateKeyAlgorithm,
    {Rsa, "RSA", ""},
    {EcdhP256, "ECDH_P256", ""},
    {EcdhP384, "ECDH_P384", ""},
    {EcdhP521, "ECDH_P521", ""},
  )

  # Defines the attributes of the private key.
  class PrivateKeyAttributesV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Set the minimum key length of the private key.
    member minimal_key_length : ::Int32, "MinimalKeyLength", required: true

    # **Required.**
    # Defines the purpose of the private key. Set it to "KEY_EXCHANGE" or
    # "SIGNATURE" value.
    member key_spec : (AWS::PcaConnectorAd::KeySpec | ::String), "KeySpec", converter: AWS::PcaConnectorAd::Converters::KeySpec, required: true

    # Defines the cryptographic providers used to generate the private key.
    member crypto_providers : ::Array(::String), "CryptoProviders"

    define_shape_methods
  end

  # Defines the attributes of the private key.
  class PrivateKeyAttributesV3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Set the minimum key length of the private key.
    member minimal_key_length : ::Int32, "MinimalKeyLength", required: true

    # **Required.**
    # Defines the purpose of the private key. Set it to "KEY_EXCHANGE" or
    # "SIGNATURE" value.
    member key_spec : (AWS::PcaConnectorAd::KeySpec | ::String), "KeySpec", converter: AWS::PcaConnectorAd::Converters::KeySpec, required: true

    # **Required.**
    # The key usage property defines the purpose of the private key
    # contained in the certificate. You can specify specific purposes using
    # property flags or all by using property type ALL.
    member key_usage_property : AWS::PcaConnectorAd::KeyUsageProperty::Type, "KeyUsageProperty", converter: AWS::PcaConnectorAd::KeyUsageProperty, required: true

    # **Required.**
    # Defines the algorithm used to generate the private key.
    member algorithm : (AWS::PcaConnectorAd::PrivateKeyAlgorithm | ::String), "Algorithm", converter: AWS::PcaConnectorAd::Converters::PrivateKeyAlgorithm, required: true

    # Defines the cryptographic providers used to generate the private key.
    member crypto_providers : ::Array(::String), "CryptoProviders"

    define_shape_methods
  end

  # Defines the attributes of the private key.
  class PrivateKeyAttributesV4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Set the minimum key length of the private key.
    member minimal_key_length : ::Int32, "MinimalKeyLength", required: true

    # **Required.**
    # Defines the purpose of the private key. Set it to "KEY_EXCHANGE" or
    # "SIGNATURE" value.
    member key_spec : (AWS::PcaConnectorAd::KeySpec | ::String), "KeySpec", converter: AWS::PcaConnectorAd::Converters::KeySpec, required: true

    # Defines the cryptographic providers used to generate the private key.
    member crypto_providers : ::Array(::String), "CryptoProviders"

    # The key usage property defines the purpose of the private key
    # contained in the certificate. You can specify specific purposes using
    # property flags or all by using property type ALL.
    member key_usage_property : AWS::PcaConnectorAd::KeyUsageProperty::Type, "KeyUsageProperty", converter: AWS::PcaConnectorAd::KeyUsageProperty

    # Defines the algorithm used to generate the private key.
    member algorithm : (AWS::PcaConnectorAd::PrivateKeyAlgorithm | ::String), "Algorithm", converter: AWS::PcaConnectorAd::Converters::PrivateKeyAlgorithm

    define_shape_methods
  end

  # Private key flags for v2 templates specify the client compatibility, if
  # the private key can be exported, and if user input is required when
  # using a private key.
  class PrivateKeyFlagsV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the minimum client compatibility.
    member client_version : (AWS::PcaConnectorAd::ClientCompatibilityV2 | ::String), "ClientVersion", converter: AWS::PcaConnectorAd::Converters::ClientCompatibilityV2, required: true

    # Allows the private key to be exported.
    member exportable_key : ::Bool, "ExportableKey"

    # Require user input when using the private key for enrollment.
    member strong_key_protection_required : ::Bool, "StrongKeyProtectionRequired"

    define_shape_methods
  end

  # Private key flags for v3 templates specify the client compatibility, if
  # the private key can be exported, if user input is required when using a
  # private key, and if an alternate signature algorithm should be used.
  class PrivateKeyFlagsV3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the minimum client compatibility.
    member client_version : (AWS::PcaConnectorAd::ClientCompatibilityV3 | ::String), "ClientVersion", converter: AWS::PcaConnectorAd::Converters::ClientCompatibilityV3, required: true

    # Allows the private key to be exported.
    member exportable_key : ::Bool, "ExportableKey"

    # Requirer user input when using the private key for enrollment.
    member strong_key_protection_required : ::Bool, "StrongKeyProtectionRequired"

    # Reguires the PKCS #1 v2.1 signature format for certificates. You
    # should verify that your CA, objects, and applications can accept this
    # signature format.
    member require_alternate_signature_algorithm : ::Bool, "RequireAlternateSignatureAlgorithm"

    define_shape_methods
  end

  # Private key flags for v4 templates specify the client compatibility, if
  # the private key can be exported, if user input is required when using a
  # private key, if an alternate signature algorithm should be used, and if
  # certificates are renewed using the same private key.
  class PrivateKeyFlagsV4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the minimum client compatibility.
    member client_version : (AWS::PcaConnectorAd::ClientCompatibilityV4 | ::String), "ClientVersion", converter: AWS::PcaConnectorAd::Converters::ClientCompatibilityV4, required: true

    # Allows the private key to be exported.
    member exportable_key : ::Bool, "ExportableKey"

    # Require user input when using the private key for enrollment.
    member strong_key_protection_required : ::Bool, "StrongKeyProtectionRequired"

    # Requires the PKCS #1 v2.1 signature format for certificates. You
    # should verify that your CA, objects, and applications can accept this
    # signature format.
    member require_alternate_signature_algorithm : ::Bool, "RequireAlternateSignatureAlgorithm"

    # Renew certificate using the same private key.
    member require_same_key_renewal : ::Bool, "RequireSameKeyRenewal"

    # Specifies the cryptographic service provider category used to generate
    # private keys. Set to TRUE to use Legacy Cryptographic Service
    # Providers and FALSE to use Key Storage Providers.
    member use_legacy_provider : ::Bool, "UseLegacyProvider"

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
    # The resource type, which can be one of `Connector`, `Template`,
    # `TemplateGroupAccessControlEntry`, `ServicePrincipalName`, or
    # `DirectoryRegistration`.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The operation tried to access a nonexistent resource. The resource might
  # not be specified correctly, or its status might not be ACTIVE.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The service principal name that the connector uses to authenticate with
  # Active Directory.
  class ServicePrincipalName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn"

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector.html](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn"

    # The status of a service principal name.
    member status : (AWS::PcaConnectorAd::ServicePrincipalNameStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::ServicePrincipalNameStatus

    # Additional information for the status of a service principal name if
    # the status is failed.
    member status_reason : (AWS::PcaConnectorAd::ServicePrincipalNameStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorAd::Converters::ServicePrincipalNameStatusReason

    # The date and time that the service principal name was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the service principal name was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ServicePrincipalNameStatus, ServicePrincipalNameStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ServicePrincipalNameStatusReason, ServicePrincipalNameStatusReason,
    {DirectoryAccessDenied, "DIRECTORY_ACCESS_DENIED", ""},
    {DirectoryNotReachable, "DIRECTORY_NOT_REACHABLE", ""},
    {DirectoryResourceNotFound, "DIRECTORY_RESOURCE_NOT_FOUND", ""},
    {SpnExistsOnDifferentAdObject, "SPN_EXISTS_ON_DIFFERENT_AD_OBJECT", ""},
    {SpnLimitExceeded, "SPN_LIMIT_EXCEEDED", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {DirectoryNotActive, "DIRECTORY_NOT_ACTIVE", ""},
  )

  # The service principal name that the connector uses to authenticate with
  # Active Directory.
  class ServicePrincipalNameSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration.html).
    member directory_registration_arn : ::String, "DirectoryRegistrationArn"

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn"

    # The status of a service principal name.
    member status : (AWS::PcaConnectorAd::ServicePrincipalNameStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::ServicePrincipalNameStatus

    # Additional information for the status of a service principal name if
    # the status is failed.
    member status_reason : (AWS::PcaConnectorAd::ServicePrincipalNameStatusReason | ::String), "StatusReason", converter: AWS::PcaConnectorAd::Converters::ServicePrincipalNameStatusReason

    # The date and time that the service principal name was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Time when the service principal name was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The identifier of the Amazon Web Services resource.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The resource type, which can be one of `Connector`, `Template`,
    # `TemplateGroupAccessControlEntry`, `ServicePrincipalName`, or
    # `DirectoryRegistration`.
    member resource_type : ::String, "ResourceType"

    # **Required.**
    # Identifies the originating service.
    member service_code : ::String, "ServiceCode"

    # **Required.**
    # The code associated with the service quota.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Information to include in the subject name and alternate subject name of
  # the certificate. The subject name can be common name, directory path,
  # DNS as common name, or left blank. You can optionally include email to
  # the subject name for user templates. If you leave the subject name blank
  # then you must set a subject alternate name. The subject alternate name
  # (SAN) can include globally unique identifier (GUID), DNS, domain DNS,
  # email, service principal name (SPN), and user principal name (UPN). You
  # can leave the SAN blank. If you leave the SAN blank, then you must set a
  # subject name.
  class SubjectNameFlagsV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include the domain DNS in the subject alternate name.
    member san_require_domain_dns : ::Bool, "SanRequireDomainDns"

    # Include the service principal name (SPN) in the subject alternate
    # name.
    member san_require_spn : ::Bool, "SanRequireSpn"

    # Include the globally unique identifier (GUID) in the subject alternate
    # name.
    member san_require_directory_guid : ::Bool, "SanRequireDirectoryGuid"

    # Include the user principal name (UPN) in the subject alternate name.
    member san_require_upn : ::Bool, "SanRequireUpn"

    # Include the subject's email in the subject alternate name.
    member san_require_email : ::Bool, "SanRequireEmail"

    # Include the DNS in the subject alternate name.
    member san_require_dns : ::Bool, "SanRequireDns"

    # Include the DNS as common name in the subject name.
    member require_dns_as_cn : ::Bool, "RequireDnsAsCn"

    # Include the subject's email in the subject name.
    member require_email : ::Bool, "RequireEmail"

    # Include the common name in the subject name.
    member require_common_name : ::Bool, "RequireCommonName"

    # Include the directory path in the subject name.
    member require_directory_path : ::Bool, "RequireDirectoryPath"

    define_shape_methods
  end

  # Information to include in the subject name and alternate subject name of
  # the certificate. The subject name can be common name, directory path,
  # DNS as common name, or left blank. You can optionally include email to
  # the subject name for user templates. If you leave the subject name blank
  # then you must set a subject alternate name. The subject alternate name
  # (SAN) can include globally unique identifier (GUID), DNS, domain DNS,
  # email, service principal name (SPN), and user principal name (UPN). You
  # can leave the SAN blank. If you leave the SAN blank, then you must set a
  # subject name.
  class SubjectNameFlagsV3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include the domain DNS in the subject alternate name.
    member san_require_domain_dns : ::Bool, "SanRequireDomainDns"

    # Include the service principal name (SPN) in the subject alternate
    # name.
    member san_require_spn : ::Bool, "SanRequireSpn"

    # Include the globally unique identifier (GUID) in the subject alternate
    # name.
    member san_require_directory_guid : ::Bool, "SanRequireDirectoryGuid"

    # Include the user principal name (UPN) in the subject alternate name.
    member san_require_upn : ::Bool, "SanRequireUpn"

    # Include the subject's email in the subject alternate name.
    member san_require_email : ::Bool, "SanRequireEmail"

    # Include the DNS in the subject alternate name.
    member san_require_dns : ::Bool, "SanRequireDns"

    # Include the DNS as common name in the subject name.
    member require_dns_as_cn : ::Bool, "RequireDnsAsCn"

    # Include the subject's email in the subject name.
    member require_email : ::Bool, "RequireEmail"

    # Include the common name in the subject name.
    member require_common_name : ::Bool, "RequireCommonName"

    # Include the directory path in the subject name.
    member require_directory_path : ::Bool, "RequireDirectoryPath"

    define_shape_methods
  end

  # Information to include in the subject name and alternate subject name of
  # the certificate. The subject name can be common name, directory path,
  # DNS as common name, or left blank. You can optionally include email to
  # the subject name for user templates. If you leave the subject name blank
  # then you must set a subject alternate name. The subject alternate name
  # (SAN) can include globally unique identifier (GUID), DNS, domain DNS,
  # email, service principal name (SPN), and user principal name (UPN). You
  # can leave the SAN blank. If you leave the SAN blank, then you must set a
  # subject name.
  class SubjectNameFlagsV4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include the domain DNS in the subject alternate name.
    member san_require_domain_dns : ::Bool, "SanRequireDomainDns"

    # Include the service principal name (SPN) in the subject alternate
    # name.
    member san_require_spn : ::Bool, "SanRequireSpn"

    # Include the globally unique identifier (GUID) in the subject alternate
    # name.
    member san_require_directory_guid : ::Bool, "SanRequireDirectoryGuid"

    # Include the user principal name (UPN) in the subject alternate name.
    member san_require_upn : ::Bool, "SanRequireUpn"

    # Include the subject's email in the subject alternate name.
    member san_require_email : ::Bool, "SanRequireEmail"

    # Include the DNS in the subject alternate name.
    member san_require_dns : ::Bool, "SanRequireDns"

    # Include the DNS as common name in the subject name.
    member require_dns_as_cn : ::Bool, "RequireDnsAsCn"

    # Include the subject's email in the subject name.
    member require_email : ::Bool, "RequireEmail"

    # Include the common name in the subject name.
    member require_common_name : ::Bool, "RequireCommonName"

    # Include the directory path in the subject name.
    member require_directory_path : ::Bool, "RequireDirectoryPath"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you created the
    # resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Metadata assigned to a directory registration consisting of a
    # key-value pair.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  # An Active Directory compatible certificate template. Connectors issue
  # certificates against these templates based on the requestor's Active
  # Directory group membership.
  class Template
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn"

    # Template configuration to define the information included in
    # certificates. Define certificate validity and renewal periods,
    # certificate request handling and enrollment options, key usage
    # extensions, application policies, and cryptography settings.
    member definition : AWS::PcaConnectorAd::TemplateDefinition::Type, "Definition", converter: AWS::PcaConnectorAd::TemplateDefinition

    # Name of the templates. Template names must be unique.
    member name : ::String, "Name"

    # Object identifier of a template.
    member object_identifier : ::String, "ObjectIdentifier"

    # The template schema version. Template schema versions can be v2, v3,
    # or v4. The template configuration options change based on the template
    # schema version.
    member policy_schema : ::Int32, "PolicySchema"

    # Status of the template. Status can be creating, active, deleting, or
    # failed.
    member status : (AWS::PcaConnectorAd::TemplateStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::TemplateStatus

    # The version of the template. Template updates will increment the minor
    # revision. Re-enrolling all certificate holders will increment the
    # major revision.
    member revision : AWS::PcaConnectorAd::TemplateRevision, "Revision"

    # The date and time that the template was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the template was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Template configuration to define the information included in certificates.
  # Define certificate validity and renewal periods, certificate request
  # handling and enrollment options, key usage extensions, application
  # policies, and cryptography settings.
  module TemplateDefinition
    module Readers
      define_variant_readers(
        {as_template_v2, Variants::TemplateV2, AWS::PcaConnectorAd::TemplateV2},
        {as_template_v3, Variants::TemplateV3, AWS::PcaConnectorAd::TemplateV3},
        {as_template_v4, Variants::TemplateV4, AWS::PcaConnectorAd::TemplateV4},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Template configuration to define the information included in
      # certificates. Define certificate validity and renewal periods,
      # certificate request handling and enrollment options, key usage
      # extensions, application policies, and cryptography settings.
      class TemplateV2
        getter value : AWS::PcaConnectorAd::TemplateV2

        def initialize(@value : AWS::PcaConnectorAd::TemplateV2)
        end

        include Readers
        override_variant_reader(as_template_v2, AWS::PcaConnectorAd::TemplateV2)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PcaConnectorAd::TemplateV2.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Template configuration to define the information included in
      # certificates. Define certificate validity and renewal periods,
      # certificate request handling and enrollment options, key usage
      # extensions, application policies, and cryptography settings.
      class TemplateV3
        getter value : AWS::PcaConnectorAd::TemplateV3

        def initialize(@value : AWS::PcaConnectorAd::TemplateV3)
        end

        include Readers
        override_variant_reader(as_template_v3, AWS::PcaConnectorAd::TemplateV3)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PcaConnectorAd::TemplateV3.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Template configuration to define the information included in
      # certificates. Define certificate validity and renewal periods,
      # certificate request handling and enrollment options, key usage
      # extensions, application policies, and cryptography settings.
      class TemplateV4
        getter value : AWS::PcaConnectorAd::TemplateV4

        def initialize(@value : AWS::PcaConnectorAd::TemplateV4)
        end

        include Readers
        override_variant_reader(as_template_v4, AWS::PcaConnectorAd::TemplateV4)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PcaConnectorAd::TemplateV4.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TemplateV2 | Variants::TemplateV3 | Variants::TemplateV4 | Unknown

    define_variant_factories(
      {template_v2, TemplateV2, AWS::PcaConnectorAd::TemplateV2},
      {template_v3, TemplateV3, AWS::PcaConnectorAd::TemplateV3},
      {template_v4, TemplateV4, AWS::PcaConnectorAd::TemplateV4},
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
                 when "TemplateV2" then Variants::TemplateV2.new(pull)
                 when "TemplateV3" then Variants::TemplateV3.new(pull)
                 when "TemplateV4" then Variants::TemplateV4.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TemplateDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TemplateDefinition",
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
              in Variants::TemplateV2 then "TemplateV2"
              in Variants::TemplateV3 then "TemplateV3"
              in Variants::TemplateV4 then "TemplateV4"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PcaConnectorAd::TemplateDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::PcaConnectorAd::TemplateDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PcaConnectorAd::TemplateDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PcaConnectorAd::TemplateDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PcaConnectorAd::TemplateDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # The revision version of the template. Template updates will increment
  # the minor revision. Re-enrolling all certificate holders will increment
  # the major revision.
  class TemplateRevision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The revision version of the template. Re-enrolling all certificate
    # holders will increment the major revision.
    member major_revision : ::Int32, "MajorRevision", required: true

    # **Required.**
    # The revision version of the template. Re-enrolling all certificate
    # holders will increment the major revision.
    member minor_revision : ::Int32, "MinorRevision", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::TemplateStatus, TemplateStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # An Active Directory compatible certificate template. Connectors issue
  # certificates against these templates based on the requestor's Active
  # Directory group membership.
  class TemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector.html).
    member connector_arn : ::String, "ConnectorArn"

    # Template configuration to define the information included in
    # certificates. Define certificate validity and renewal periods,
    # certificate request handling and enrollment options, key usage
    # extensions, application policies, and cryptography settings.
    member definition : AWS::PcaConnectorAd::TemplateDefinition::Type, "Definition", converter: AWS::PcaConnectorAd::TemplateDefinition

    # Name of the template. The template name must be unique.
    member name : ::String, "Name"

    # Object identifier of a template.
    member object_identifier : ::String, "ObjectIdentifier"

    # The template schema version. Template schema versions can be v2, v3,
    # or v4. The template configuration options change based on the template
    # schema version.
    member policy_schema : ::Int32, "PolicySchema"

    # Status of the template. Status can be creating, active, deleting, or
    # failed.
    member status : (AWS::PcaConnectorAd::TemplateStatus | ::String), "Status", converter: AWS::PcaConnectorAd::Converters::TemplateStatus

    # The revision version of the template. Template updates will increment
    # the minor revision. Re-enrolling all certificate holders will
    # increment the major revision.
    member revision : AWS::PcaConnectorAd::TemplateRevision, "Revision"

    # The date and time that the template was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the template was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # v2 template schema that uses Legacy Cryptographic Providers.
  class TemplateV2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Certificate validity describes the validity and renewal periods of a
    # certificate.
    member certificate_validity : AWS::PcaConnectorAd::CertificateValidity, "CertificateValidity", required: true

    # **Required.**
    # Private key attributes allow you to specify the minimal key length,
    # key spec, and cryptographic providers for the private key of a
    # certificate for v2 templates. V2 templates allow you to use Legacy
    # Cryptographic Service Providers.
    member private_key_attributes : AWS::PcaConnectorAd::PrivateKeyAttributesV2, "PrivateKeyAttributes", required: true

    # **Required.**
    # Private key flags for v2 templates specify the client compatibility,
    # if the private key can be exported, and if user input is required when
    # using a private key.
    member private_key_flags : AWS::PcaConnectorAd::PrivateKeyFlagsV2, "PrivateKeyFlags", required: true

    # **Required.**
    # Enrollment flags describe the enrollment settings for certificates
    # such as using the existing private key and deleting expired or revoked
    # certificates.
    member enrollment_flags : AWS::PcaConnectorAd::EnrollmentFlagsV2, "EnrollmentFlags", required: true

    # **Required.**
    # Subject name flags describe the subject name and subject alternate
    # name that is included in a certificate.
    member subject_name_flags : AWS::PcaConnectorAd::SubjectNameFlagsV2, "SubjectNameFlags", required: true

    # **Required.**
    # General flags describe whether the template is used for computers or
    # users and if the template can be used with autoenrollment.
    member general_flags : AWS::PcaConnectorAd::GeneralFlagsV2, "GeneralFlags", required: true

    # **Required.**
    # Extensions describe the key usage extensions and application policies
    # for a template.
    member extensions : AWS::PcaConnectorAd::ExtensionsV2, "Extensions", required: true

    # List of templates in Active Directory that are superseded by this
    # template.
    member superseded_templates : ::Array(::String), "SupersededTemplates"

    define_shape_methods
  end

  # v3 template schema that uses Key Storage Providers.
  class TemplateV3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Certificate validity describes the validity and renewal periods of a
    # certificate.
    member certificate_validity : AWS::PcaConnectorAd::CertificateValidity, "CertificateValidity", required: true

    # **Required.**
    # Private key attributes allow you to specify the algorithm, minimal key
    # length, key spec, key usage, and cryptographic providers for the
    # private key of a certificate for v3 templates. V3 templates allow you
    # to use Key Storage Providers.
    member private_key_attributes : AWS::PcaConnectorAd::PrivateKeyAttributesV3, "PrivateKeyAttributes", required: true

    # **Required.**
    # Private key flags for v3 templates specify the client compatibility,
    # if the private key can be exported, if user input is required when
    # using a private key, and if an alternate signature algorithm should be
    # used.
    member private_key_flags : AWS::PcaConnectorAd::PrivateKeyFlagsV3, "PrivateKeyFlags", required: true

    # **Required.**
    # Enrollment flags describe the enrollment settings for certificates
    # such as using the existing private key and deleting expired or revoked
    # certificates.
    member enrollment_flags : AWS::PcaConnectorAd::EnrollmentFlagsV3, "EnrollmentFlags", required: true

    # **Required.**
    # Subject name flags describe the subject name and subject alternate
    # name that is included in a certificate.
    member subject_name_flags : AWS::PcaConnectorAd::SubjectNameFlagsV3, "SubjectNameFlags", required: true

    # **Required.**
    # General flags describe whether the template is used for computers or
    # users and if the template can be used with autoenrollment.
    member general_flags : AWS::PcaConnectorAd::GeneralFlagsV3, "GeneralFlags", required: true

    # **Required.**
    # Specifies the hash algorithm used to hash the private key.
    member hash_algorithm : (AWS::PcaConnectorAd::HashAlgorithm | ::String), "HashAlgorithm", converter: AWS::PcaConnectorAd::Converters::HashAlgorithm, required: true

    # **Required.**
    # Extensions describe the key usage extensions and application policies
    # for a template.
    member extensions : AWS::PcaConnectorAd::ExtensionsV3, "Extensions", required: true

    # List of templates in Active Directory that are superseded by this
    # template.
    member superseded_templates : ::Array(::String), "SupersededTemplates"

    define_shape_methods
  end

  # v4 template schema that can use either Legacy Cryptographic Providers or
  # Key Storage Providers.
  class TemplateV4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Certificate validity describes the validity and renewal periods of a
    # certificate.
    member certificate_validity : AWS::PcaConnectorAd::CertificateValidity, "CertificateValidity", required: true

    # **Required.**
    # Private key attributes allow you to specify the minimal key length,
    # key spec, key usage, and cryptographic providers for the private key
    # of a certificate for v4 templates. V4 templates allow you to use
    # either Key Storage Providers or Legacy Cryptographic Service
    # Providers. You specify the cryptography provider category in private
    # key flags.
    member private_key_attributes : AWS::PcaConnectorAd::PrivateKeyAttributesV4, "PrivateKeyAttributes", required: true

    # **Required.**
    # Private key flags for v4 templates specify the client compatibility,
    # if the private key can be exported, if user input is required when
    # using a private key, if an alternate signature algorithm should be
    # used, and if certificates are renewed using the same private key.
    member private_key_flags : AWS::PcaConnectorAd::PrivateKeyFlagsV4, "PrivateKeyFlags", required: true

    # **Required.**
    # Enrollment flags describe the enrollment settings for certificates
    # using the existing private key and deleting expired or revoked
    # certificates.
    member enrollment_flags : AWS::PcaConnectorAd::EnrollmentFlagsV4, "EnrollmentFlags", required: true

    # **Required.**
    # Subject name flags describe the subject name and subject alternate
    # name that is included in a certificate.
    member subject_name_flags : AWS::PcaConnectorAd::SubjectNameFlagsV4, "SubjectNameFlags", required: true

    # **Required.**
    # General flags describe whether the template is used for computers or
    # users and if the template can be used with autoenrollment.
    member general_flags : AWS::PcaConnectorAd::GeneralFlagsV4, "GeneralFlags", required: true

    # **Required.**
    # Extensions describe the key usage extensions and application policies
    # for a template.
    member extensions : AWS::PcaConnectorAd::ExtensionsV4, "Extensions", required: true

    # List of templates in Active Directory that are superseded by this
    # template.
    member superseded_templates : ::Array(::String), "SupersededTemplates"

    # Specifies the hash algorithm used to hash the private key. Hash
    # algorithm can only be specified when using Key Storage Providers.
    member hash_algorithm : (AWS::PcaConnectorAd::HashAlgorithm | ::String), "HashAlgorithm", converter: AWS::PcaConnectorAd::Converters::HashAlgorithm

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Identifies the originating service.
    member service_code : ::String, "ServiceCode"

    # The code associated with the quota.
    member quota_code : ::String, "QuotaCode"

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
    # The Amazon Resource Name (ARN) that was returned when you created the
    # resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Specifies a list of tag keys that you want to remove from the
    # specified resources.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateTemplateGroupAccessControlEntryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # **Required.**
    # Security identifier (SID) of the group object from Active Directory.
    # The SID starts with "S-".
    member group_security_identifier : ::String, "GroupSecurityIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupSecurityIdentifier"}

    # Name of the Active Directory group. This name does not need to match
    # the group name in Active Directory.
    member group_display_name : ::String, "GroupDisplayName"

    # Allow or deny permissions for an Active Directory group to enroll or
    # autoenroll certificates for a template.
    member access_rights : AWS::PcaConnectorAd::AccessRights, "AccessRights"

    define_shape_methods
  end

  class UpdateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateTemplate](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplate.html).
    member template_arn : ::String, "TemplateArn", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateArn"}

    # Template configuration to define the information included in
    # certificates. Define certificate validity and renewal periods,
    # certificate request handling and enrollment options, key usage
    # extensions, application policies, and cryptography settings.
    member definition : AWS::PcaConnectorAd::TemplateDefinition::Type, "Definition", converter: AWS::PcaConnectorAd::TemplateDefinition

    # This setting allows the major version of a template to be increased
    # automatically. All members of Active Directory groups that are allowed
    # to enroll with a template will receive a new certificate issued using
    # that template.
    member reenroll_all_certificate_holders : ::Bool, "ReenrollAllCertificateHolders"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The reason for the validation error. This won't be return for every
    # validation exception.
    member reason : (AWS::PcaConnectorAd::ValidationExceptionReason | ::String), "Reason", converter: AWS::PcaConnectorAd::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # An input validation error occurred. For example, invalid characters in a
  # template name, or if a pagination token is invalid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {InvalidPermission, "INVALID_PERMISSION", ""},
    {InvalidCaSubject, "INVALID_CA_SUBJECT", ""},
    {InvalidState, "INVALID_STATE", ""},
    {MismatchedConnector, "MISMATCHED_CONNECTOR", ""},
    {MismatchedVpc, "MISMATCHED_VPC", ""},
    {NoClientToken, "NO_CLIENT_TOKEN", ""},
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {Other, "OTHER", ""},
  )

  # Information describing the end of the validity period of the
  # certificate. This parameter sets the “Not After” date for the
  # certificate. Certificate validity is the period of time during which a
  # certificate is valid. Validity can be expressed as an explicit date and
  # time when the certificate expires, or as a span of time after issuance,
  # stated in hours, days, months, or years. For more information, see
  # Validity in RFC 5280. This value is unaffected when ValidityNotBefore is
  # also specified. For example, if Validity is set to 20 days in the
  # future, the certificate will expire 20 days from issuance time
  # regardless of the ValidityNotBefore value.
  class ValidityPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unit of time. You can select hours, days, weeks, months, and
    # years.
    member period_type : (AWS::PcaConnectorAd::ValidityPeriodType | ::String), "PeriodType", converter: AWS::PcaConnectorAd::Converters::ValidityPeriodType, required: true

    # **Required.**
    # The numeric value for the validity period.
    member period : ::Int64, "Period", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PcaConnectorAd::ValidityPeriodType, ValidityPeriodType,
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
    {Weeks, "WEEKS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
  )

  # Information about your VPC and security groups used with the connector.
  class VpcInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The security groups used with the connector. You can use a maximum of
    # 4 security groups with a connector.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # The VPC IP address type.
    member ip_address_type : (AWS::PcaConnectorAd::IpAddressType | ::String), "IpAddressType", converter: AWS::PcaConnectorAd::Converters::IpAddressType

    define_shape_methods
  end
end
