require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PaymentCryptography
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  #
  # This exception is thrown when the caller lacks the necessary IAM
  # permissions to perform the requested operation. Verify that your IAM
  # policy includes the required permissions for the specific Amazon Web
  # Services Payment Cryptography action you're attempting.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Input parameters for adding replication regions to a specific key.
  class AddKeyReplicationRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key identifier (ARN or alias) of the key for which to add
    # replication regions.
    #
    # This key must exist and be in a valid state for replication
    # operations.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The list of Amazon Web Services Regions to add to the key's
    # replication configuration.
    #
    # Each region must be a valid Amazon Web Services Region where Amazon
    # Web Services Payment Cryptography is available. The key will be
    # replicated to these regions, allowing cryptographic operations to be
    # performed closer to your applications.
    member replication_regions : ::Array(::String), "ReplicationRegions", required: true

    define_shape_methods
  end

  # Output from adding replication regions to a key.
  class AddKeyReplicationRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated key metadata after adding the replication regions.
    #
    # This includes the current state of the key and its replication
    # configuration.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  # Contains information about an alias.
  class Alias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name that you can use to refer to a key. The value must
    # begin with `alias/`.
    #
    # **Important:**
    #
    # Do not include confidential or sensitive information in this field.
    # This field may be displayed in plaintext in CloudTrail logs and other
    # output.
    member alias_name : ::String, "AliasName", required: true

    # The `KeyARN` of the key associated with the alias.
    member key_arn : ::String, "KeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::As2805KeyVariant, As2805KeyVariant,
    {TerminalMajorKeyVariant00, "TERMINAL_MAJOR_KEY_VARIANT_00", ""},
    {PinEncryptionKeyVariant28, "PIN_ENCRYPTION_KEY_VARIANT_28", ""},
    {MessageAuthenticationKeyVariant24, "MESSAGE_AUTHENTICATION_KEY_VARIANT_24", ""},
    {DataEncryptionKeyVariant22, "DATA_ENCRYPTION_KEY_VARIANT_22", ""},
  )

  class AssociateMpaTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected operation to associate with the MPA team. Currently, the
    # only supported value is `IMPORT_ROOT_PUBLIC_KEY_CERTIFICATE`.
    member action : (AWS::PaymentCryptography::MpaOperation | ::String), "Action", converter: AWS::PaymentCryptography::Converters::MpaOperation, required: true

    # **Required.**
    # The ARN of the MPA team to associate with the protected operation.
    member mpa_team_arn : ::String, "MpaTeamArn", required: true

    # The comment from the requester explaining the reason for the
    # association.
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      @action.inspect(io)
      io << ", mpa_team_arn="
      @mpa_team_arn.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateMpaTeamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the MPA team association.
    member mpa_team_association : AWS::PaymentCryptography::MpaTeamAssociation, "MpaTeamAssociation", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::AssociationState, AssociationState,
    {Active, "ACTIVE", ""},
    {UpdatePending, "UPDATE_PENDING", ""},
    {DeletePending, "DELETE_PENDING", ""},
  )

  # The metadata used to create the certificate signing request.
  class CertificateSubjectType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name you provide to create the certificate signing request.
    member common_name : ::String, "CommonName", required: true

    # The organization unit you provide to create the certificate signing
    # request.
    member organization_unit : ::String, "OrganizationUnit"

    # The organization you provide to create the certificate signing
    # request.
    member organization : ::String, "Organization"

    # The city you provide to create the certificate signing request.
    member city : ::String, "City"

    # The country you provide to create the certificate signing request.
    member country : ::String, "Country"

    # The state or province you provide to create the certificate signing
    # request.
    member state_or_province : ::String, "StateOrProvince"

    # The email address you provide to create the certificate signing
    # request.
    member email_address : ::String, "EmailAddress"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This request can cause an inconsistent state for the resource.
  #
  # The requested operation conflicts with the current state of the
  # resource. For example, attempting to delete a key that is currently
  # being used, or trying to create a resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name that you can use to refer to a key. An alias must
    # begin with `alias/` followed by a name, for example
    # `alias/ExampleAlias`. It can contain only alphanumeric characters,
    # forward slashes (/), underscores (_), and dashes (-).
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    member alias_name : ::String, "AliasName", required: true

    # The `KeyARN` of the key to associate with the alias.
    member key_arn : ::String, "KeyArn"

    define_shape_methods
  end

  class CreateAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The alias for the key.
    member alias_ : AWS::PaymentCryptography::Alias, "Alias", required: true

    define_shape_methods
  end

  class CreateKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The role of the key, the algorithm it supports, and the cryptographic
    # operations allowed with the key. This data is immutable after the key
    # is created.
    member key_attributes : AWS::PaymentCryptography::KeyAttributes, "KeyAttributes", required: true

    # The algorithm that Amazon Web Services Payment Cryptography uses to
    # calculate the key check value (KCV). It is used to validate the key
    # integrity.
    #
    # For TDES keys, the KCV is computed by encrypting 8 bytes, each with
    # value of zero, with the key to be checked and retaining the 3 highest
    # order bytes of the encrypted result. For AES keys, the KCV is computed
    # using a CMAC algorithm where the input data is 16 bytes of zero and
    # retaining the 3 highest order bytes of the encrypted result. For HMAC
    # keys, the KCV is computed using the hash selected at key creation on a
    # zero-length message, taking the leftmost 3 bytes.
    member key_check_value_algorithm : (AWS::PaymentCryptography::KeyCheckValueAlgorithm | ::String), "KeyCheckValueAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyCheckValueAlgorithm

    # **Required.**
    # Specifies whether the key is exportable from the service.
    member exportable : ::Bool, "Exportable", required: true

    # Specifies whether to enable the key. If the key is enabled, it is
    # activated for use within the service. If the key is not enabled, then
    # it is created but not activated. The default value is enabled.
    member enabled : ::Bool, "Enabled"

    # Assigns one or more tags to the Amazon Web Services Payment
    # Cryptography key. Use this parameter to tag a key when it is created.
    # To tag an existing Amazon Web Services Payment Cryptography key, use
    # the
    # [TagResource](https://docs.aws.amazon.com/payment-cryptography/latest/APIReference/API_TagResource.html)
    # operation.
    #
    # Each tag consists of a tag key and a tag value. Both the tag key and
    # the tag value are required, but the tag value can be an empty (null)
    # string. You can't have more than one tag on an Amazon Web Services
    # Payment Cryptography key with the same tag key.
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    #
    # **Note:**
    #
    # Tagging or untagging an Amazon Web Services Payment Cryptography key
    # can allow or deny permission to the key.
    member tags : ::Array(AWS::PaymentCryptography::Tag), "Tags"

    # The intended cryptographic usage of keys derived from the ECC key pair
    # to be created.
    #
    # After creating an ECC key pair, you cannot change the intended
    # cryptographic usage of keys derived from it using ECDH.
    member derive_key_usage : (AWS::PaymentCryptography::DeriveKeyUsage | ::String), "DeriveKeyUsage", converter: AWS::PaymentCryptography::Converters::DeriveKeyUsage

    member replication_regions : ::Array(::String), "ReplicationRegions"

    define_shape_methods
  end

  class CreateKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key material that contains all the key attributes.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  class DeleteAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name that you can use to refer Amazon Web Services Payment
    # Cryptography key. This value must begin with `alias/` followed by a
    # name, such as `alias/ExampleAlias`.
    member alias_name : ::String, "AliasName", required: true

    define_shape_methods
  end

  class DeleteAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key that is scheduled for deletion.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # The waiting period for key deletion. The default value is seven days.
    member delete_key_in_days : ::Int32, "DeleteKeyInDays"

    define_shape_methods
  end

  class DeleteKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key that is scheduled for deletion.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key whose resource-based policy you want to
    # delete.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::DeriveKeyUsage, DeriveKeyUsage,
    {Tr31B0BaseDerivationKey, "TR31_B0_BASE_DERIVATION_KEY", ""},
    {Tr31C0CardVerificationKey, "TR31_C0_CARD_VERIFICATION_KEY", ""},
    {Tr31D0SymmetricDataEncryptionKey, "TR31_D0_SYMMETRIC_DATA_ENCRYPTION_KEY", ""},
    {Tr31E0EmvMkeyAppCryptograms, "TR31_E0_EMV_MKEY_APP_CRYPTOGRAMS", ""},
    {Tr31E1EmvMkeyConfidentiality, "TR31_E1_EMV_MKEY_CONFIDENTIALITY", ""},
    {Tr31E2EmvMkeyIntegrity, "TR31_E2_EMV_MKEY_INTEGRITY", ""},
    {Tr31E4EmvMkeyDynamicNumbers, "TR31_E4_EMV_MKEY_DYNAMIC_NUMBERS", ""},
    {Tr31E5EmvMkeyCardPersonalization, "TR31_E5_EMV_MKEY_CARD_PERSONALIZATION", ""},
    {Tr31E6EmvMkeyOther, "TR31_E6_EMV_MKEY_OTHER", ""},
    {Tr31K0KeyEncryptionKey, "TR31_K0_KEY_ENCRYPTION_KEY", ""},
    {Tr31K1KeyBlockProtectionKey, "TR31_K1_KEY_BLOCK_PROTECTION_KEY", ""},
    {Tr31M3Iso97973MacKey, "TR31_M3_ISO_9797_3_MAC_KEY", ""},
    {Tr31M1Iso97971MacKey, "TR31_M1_ISO_9797_1_MAC_KEY", ""},
    {Tr31M6Iso97975CmacKey, "TR31_M6_ISO_9797_5_CMAC_KEY", ""},
    {Tr31M7HmacKey, "TR31_M7_HMAC_KEY", ""},
    {Tr31P0PinEncryptionKey, "TR31_P0_PIN_ENCRYPTION_KEY", ""},
    {Tr31P1PinGenerationKey, "TR31_P1_PIN_GENERATION_KEY", ""},
    {Tr31V1Ibm3624PinVerificationKey, "TR31_V1_IBM3624_PIN_VERIFICATION_KEY", ""},
    {Tr31V2VisaPinVerificationKey, "TR31_V2_VISA_PIN_VERIFICATION_KEY", ""},
  )

  # The shared information used when deriving a key using ECDH.
  module DiffieHellmanDerivationData
    module Readers
      define_variant_readers(
        {as_shared_information, Variants::SharedInformation, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string containing information that binds the ECDH derived key to the
      # two parties involved or to the context of the key.
      #
      # It may include details like identities of the two parties deriving the
      # key, context of the operation, session IDs, and optionally a nonce. It
      # must not contain zero bytes. It is not recommended to reuse shared
      # information for multiple ECDH key derivations, as it could result in
      # derived key material being the same across different derivations.
      class SharedInformation
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_shared_information, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SharedInformation | Unknown

    define_variant_factories(
      {shared_information, SharedInformation, ::String},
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
                 when "SharedInformation" then Variants::SharedInformation.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DiffieHellmanDerivationData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DiffieHellmanDerivationData",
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
              in Variants::SharedInformation then "SharedInformation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptography::DiffieHellmanDerivationData::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptography::DiffieHellmanDerivationData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptography::DiffieHellmanDerivationData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptography::DiffieHellmanDerivationData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptography::DiffieHellmanDerivationData.to_json(__v, json) } }
        end
      end
    end
  end

  # Input parameters for disabling default key replication regions for the
  # account.
  class DisableDefaultKeyReplicationRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Amazon Web Services Regions to remove from the account's
    # default replication regions.
    #
    # New keys created after this operation will not automatically be
    # replicated to these regions, though existing keys with replication to
    # these regions will be unaffected.
    member replication_regions : ::Array(::String), "ReplicationRegions", required: true

    define_shape_methods
  end

  # Output from disabling default key replication regions for the account.
  class DisableDefaultKeyReplicationRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The remaining list of regions where default key replication is still
    # enabled for the account.
    #
    # This reflects the account's default replication configuration after
    # removing the specified regions.
    member enabled_replication_regions : ::Array(::String), "EnabledReplicationRegions", required: true

    define_shape_methods
  end

  class DisassociateMpaTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected operation to disassociate from the MPA team. Currently,
    # the only supported value is `IMPORT_ROOT_PUBLIC_KEY_CERTIFICATE`.
    member action : (AWS::PaymentCryptography::MpaOperation | ::String), "Action", converter: AWS::PaymentCryptography::Converters::MpaOperation, required: true

    # The comment from the requester explaining the reason for the
    # disassociation.
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      @action.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateMpaTeamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the MPA team association.
    member mpa_team_association : AWS::PaymentCryptography::MpaTeamAssociation, "MpaTeamAssociation", required: true

    define_shape_methods
  end

  # Input parameters for enabling default key replication regions for the
  # account.
  class EnableDefaultKeyReplicationRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Amazon Web Services Regions to enable as default
    # replication regions for the Amazon Web Services account for
    # [Multi-Region key
    # replication](https://docs.aws.amazon.com/payment-cryptography/latest/userguide/keys-multi-region-replication.html).
    #
    # New keys created in this account will automatically be replicated to
    # these regions unless explicitly overridden during key creation.
    member replication_regions : ::Array(::String), "ReplicationRegions", required: true

    define_shape_methods
  end

  # Output from enabling default key replication regions for the account.
  class EnableDefaultKeyReplicationRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The complete list of regions where default key replication is now
    # enabled for the account.
    #
    # This includes both previously enabled regions and the newly added
    # regions from this operation.
    member enabled_replication_regions : ::Array(::String), "EnabledReplicationRegions", required: true

    define_shape_methods
  end

  # Parameter information for key material export using AS2805 key
  # cryptogram format.
  class ExportAs2805KeyCryptogram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member wrapping_key_identifier : ::String, "WrappingKeyIdentifier", required: true

    # **Required.**
    # The cryptographic usage of the key under export.
    member as2805_key_variant : (AWS::PaymentCryptography::As2805KeyVariant | ::String), "As2805KeyVariant", converter: AWS::PaymentCryptography::Converters::As2805KeyVariant, required: true

    define_shape_methods
  end

  # The attributes for IPEK generation during export.
  class ExportAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Parameter information for IPEK export.
    member export_dukpt_initial_key : AWS::PaymentCryptography::ExportDukptInitialKey, "ExportDukptInitialKey"

    # The algorithm that Amazon Web Services Payment Cryptography uses to
    # calculate the key check value (KCV). It is used to validate the key
    # integrity. Specify KCV for IPEK export only.
    #
    # For TDES keys, the KCV is computed by encrypting 8 bytes, each with
    # value of zero, with the key to be checked and retaining the 3 highest
    # order bytes of the encrypted result. For AES keys, the KCV is computed
    # using a CMAC algorithm where the input data is 16 bytes of zero and
    # retaining the 3 highest order bytes of the encrypted result. For HMAC
    # keys, the KCV is computed using the hash selected at key creation on a
    # zero-length message, taking the leftmost 3 bytes.
    member key_check_value_algorithm : (AWS::PaymentCryptography::KeyCheckValueAlgorithm | ::String), "KeyCheckValueAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyCheckValueAlgorithm

    define_shape_methods
  end

  # Key derivation parameter information for key material export using
  # asymmetric ECDH key exchange method.
  class ExportDiffieHellmanTr31KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the asymmetric ECC key created within Amazon Web
    # Services Payment Cryptography.
    member private_key_identifier : ::String, "PrivateKeyIdentifier", required: true

    # **Required.**
    # The `keyARN` of the CA that signed the `PublicKeyCertificate` for the
    # client's receiving ECC key pair.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    # **Required.**
    # The public key certificate of the client's receiving ECC key pair, in
    # PEM format (base64 encoded), to use for ECDH key derivation.
    member public_key_certificate : ::String, "PublicKeyCertificate", required: true

    # **Required.**
    # The key algorithm of the shared derived ECDH key.
    member derive_key_algorithm : (AWS::PaymentCryptography::SymmetricKeyAlgorithm | ::String), "DeriveKeyAlgorithm", converter: AWS::PaymentCryptography::Converters::SymmetricKeyAlgorithm, required: true

    # **Required.**
    # The key derivation function to use when deriving a key using ECDH.
    member key_derivation_function : (AWS::PaymentCryptography::KeyDerivationFunction | ::String), "KeyDerivationFunction", converter: AWS::PaymentCryptography::Converters::KeyDerivationFunction, required: true

    # **Required.**
    # The hash type to use when deriving a key using ECDH.
    member key_derivation_hash_algorithm : (AWS::PaymentCryptography::KeyDerivationHashAlgorithm | ::String), "KeyDerivationHashAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyDerivationHashAlgorithm, required: true

    # **Required.**
    # The shared information used when deriving a key using ECDH.
    member derivation_data : AWS::PaymentCryptography::DiffieHellmanDerivationData::Type, "DerivationData", converter: AWS::PaymentCryptography::DiffieHellmanDerivationData, required: true

    member key_block_headers : AWS::PaymentCryptography::KeyBlockHeaders, "KeyBlockHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " private_key_identifier="
      @private_key_identifier.inspect(io)
      io << ", certificate_authority_public_key_identifier="
      @certificate_authority_public_key_identifier.inspect(io)
      io << ", public_key_certificate="
      @public_key_certificate.inspect(io)
      io << ", derive_key_algorithm="
      @derive_key_algorithm.inspect(io)
      io << ", key_derivation_function="
      @key_derivation_function.inspect(io)
      io << ", key_derivation_hash_algorithm="
      @key_derivation_hash_algorithm.inspect(io)
      io << ", derivation_data="
      @derivation_data.inspect(io)
      io << ", key_block_headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information for IPEK generation during export.
  class ExportDukptInitialKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The KSN for IPEK generation using DUKPT.
    #
    # KSN must be padded before sending to Amazon Web Services Payment
    # Cryptography. KSN hex length should be 20 for a TDES_2KEY key or 24
    # for an AES key.
    member key_serial_number : ::String, "KeySerialNumber", required: true

    define_shape_methods
  end

  # Parameter information for key material export using asymmetric RSA wrap
  # and unwrap key exchange method.
  class ExportKeyCryptogram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the certificate chain that signs the wrapping key
    # certificate during RSA wrap and unwrap key export.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    # **Required.**
    # The wrapping key certificate in PEM format (base64 encoded). Amazon
    # Web Services Payment Cryptography uses this certificate to wrap the
    # key under export.
    member wrapping_key_certificate : ::String, "WrappingKeyCertificate", required: true

    # The wrapping spec for the key under export.
    member wrapping_spec : (AWS::PaymentCryptography::WrappingKeySpec | ::String), "WrappingSpec", converter: AWS::PaymentCryptography::Converters::WrappingKeySpec

    define_shape_methods
  end

  class ExportKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key block format type, for example, TR-34 or TR-31, to use during
    # key material export.
    member key_material : AWS::PaymentCryptography::ExportKeyMaterial::Type, "KeyMaterial", converter: AWS::PaymentCryptography::ExportKeyMaterial, required: true

    # **Required.**
    # The `KeyARN` of the key under export from Amazon Web Services Payment
    # Cryptography.
    member export_key_identifier : ::String, "ExportKeyIdentifier", required: true

    # The attributes for IPEK generation during export.
    member export_attributes : AWS::PaymentCryptography::ExportAttributes, "ExportAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_material="
      io << "[REDACTED]"
      io << ", export_key_identifier="
      @export_key_identifier.inspect(io)
      io << ", export_attributes="
      @export_attributes.inspect(io)
      io << ">"
    end
  end

  # Parameter information for key material export from Amazon Web Services
  # Payment Cryptography using TR-31 or TR-34 or RSA wrap and unwrap key
  # exchange method.
  module ExportKeyMaterial
    module Readers
      define_variant_readers(
        {as_tr31_key_block, Variants::Tr31KeyBlock, AWS::PaymentCryptography::ExportTr31KeyBlock},
        {as_tr34_key_block, Variants::Tr34KeyBlock, AWS::PaymentCryptography::ExportTr34KeyBlock},
        {as_key_cryptogram, Variants::KeyCryptogram, AWS::PaymentCryptography::ExportKeyCryptogram},
        {as_diffie_hellman_tr31_key_block, Variants::DiffieHellmanTr31KeyBlock, AWS::PaymentCryptography::ExportDiffieHellmanTr31KeyBlock},
        {as_as2805_key_cryptogram, Variants::As2805KeyCryptogram, AWS::PaymentCryptography::ExportAs2805KeyCryptogram},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameter information for key material export using symmetric TR-31
      # key exchange method.
      class Tr31KeyBlock
        getter value : AWS::PaymentCryptography::ExportTr31KeyBlock

        def initialize(@value : AWS::PaymentCryptography::ExportTr31KeyBlock)
        end

        include Readers
        override_variant_reader(as_tr31_key_block, AWS::PaymentCryptography::ExportTr31KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ExportTr31KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for key material export using the asymmetric
      # TR-34 key exchange method.
      class Tr34KeyBlock
        getter value : AWS::PaymentCryptography::ExportTr34KeyBlock

        def initialize(@value : AWS::PaymentCryptography::ExportTr34KeyBlock)
        end

        include Readers
        override_variant_reader(as_tr34_key_block, AWS::PaymentCryptography::ExportTr34KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ExportTr34KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for key material export using asymmetric RSA
      # wrap and unwrap key exchange method
      class KeyCryptogram
        getter value : AWS::PaymentCryptography::ExportKeyCryptogram

        def initialize(@value : AWS::PaymentCryptography::ExportKeyCryptogram)
        end

        include Readers
        override_variant_reader(as_key_cryptogram, AWS::PaymentCryptography::ExportKeyCryptogram)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ExportKeyCryptogram.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Key derivation parameter information for key material export using
      # asymmetric ECDH key exchange method.
      class DiffieHellmanTr31KeyBlock
        getter value : AWS::PaymentCryptography::ExportDiffieHellmanTr31KeyBlock

        def initialize(@value : AWS::PaymentCryptography::ExportDiffieHellmanTr31KeyBlock)
        end

        include Readers
        override_variant_reader(as_diffie_hellman_tr31_key_block, AWS::PaymentCryptography::ExportDiffieHellmanTr31KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ExportDiffieHellmanTr31KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for key material export using AS2805 key
      # cryptogram format.
      class As2805KeyCryptogram
        getter value : AWS::PaymentCryptography::ExportAs2805KeyCryptogram

        def initialize(@value : AWS::PaymentCryptography::ExportAs2805KeyCryptogram)
        end

        include Readers
        override_variant_reader(as_as2805_key_cryptogram, AWS::PaymentCryptography::ExportAs2805KeyCryptogram)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ExportAs2805KeyCryptogram.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tr31KeyBlock | Variants::Tr34KeyBlock | Variants::KeyCryptogram | Variants::DiffieHellmanTr31KeyBlock | Variants::As2805KeyCryptogram | Unknown

    define_variant_factories(
      {tr31_key_block, Tr31KeyBlock, AWS::PaymentCryptography::ExportTr31KeyBlock},
      {tr34_key_block, Tr34KeyBlock, AWS::PaymentCryptography::ExportTr34KeyBlock},
      {key_cryptogram, KeyCryptogram, AWS::PaymentCryptography::ExportKeyCryptogram},
      {diffie_hellman_tr31_key_block, DiffieHellmanTr31KeyBlock, AWS::PaymentCryptography::ExportDiffieHellmanTr31KeyBlock},
      {as2805_key_cryptogram, As2805KeyCryptogram, AWS::PaymentCryptography::ExportAs2805KeyCryptogram},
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
                 when "Tr31KeyBlock"              then Variants::Tr31KeyBlock.new(pull)
                 when "Tr34KeyBlock"              then Variants::Tr34KeyBlock.new(pull)
                 when "KeyCryptogram"             then Variants::KeyCryptogram.new(pull)
                 when "DiffieHellmanTr31KeyBlock" then Variants::DiffieHellmanTr31KeyBlock.new(pull)
                 when "As2805KeyCryptogram"       then Variants::As2805KeyCryptogram.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExportKeyMaterial",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExportKeyMaterial",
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
              in Variants::Tr31KeyBlock              then "Tr31KeyBlock"
              in Variants::Tr34KeyBlock              then "Tr34KeyBlock"
              in Variants::KeyCryptogram             then "KeyCryptogram"
              in Variants::DiffieHellmanTr31KeyBlock then "DiffieHellmanTr31KeyBlock"
              in Variants::As2805KeyCryptogram       then "As2805KeyCryptogram"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptography::ExportKeyMaterial::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptography::ExportKeyMaterial.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptography::ExportKeyMaterial.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptography::ExportKeyMaterial.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptography::ExportKeyMaterial.to_json(__v, json) } }
        end
      end
    end
  end

  class ExportKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key material under export as a TR-34 WrappedKeyBlock or a TR-31
    # WrappedKeyBlock. or a RSA WrappedKeyCryptogram.
    member wrapped_key : AWS::PaymentCryptography::WrappedKey, "WrappedKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wrapped_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information for key material export using symmetric TR-31 key
  # exchange method.
  class ExportTr31KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the the wrapping key. This key encrypts or wraps the
    # key under export for TR-31 key block generation.
    member wrapping_key_identifier : ::String, "WrappingKeyIdentifier", required: true

    # Optional metadata for export associated with the key material. This
    # data is signed but transmitted in clear text.
    member key_block_headers : AWS::PaymentCryptography::KeyBlockHeaders, "KeyBlockHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wrapping_key_identifier="
      @wrapping_key_identifier.inspect(io)
      io << ", key_block_headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information for key material export using the asymmetric TR-34
  # key exchange method.
  class ExportTr34KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the certificate chain that signs the wrapping key
    # certificate during TR-34 key export.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    # **Required.**
    # The `KeyARN` of the wrapping key certificate. Amazon Web Services
    # Payment Cryptography uses this certificate to wrap the key under
    # export.
    member wrapping_key_certificate : ::String, "WrappingKeyCertificate", required: true

    # **Required.**
    # The format of key block that Amazon Web Services Payment Cryptography
    # will use during key export.
    member key_block_format : (AWS::PaymentCryptography::Tr34KeyBlockFormat | ::String), "KeyBlockFormat", converter: AWS::PaymentCryptography::Converters::Tr34KeyBlockFormat, required: true

    # The export token to initiate key export from Amazon Web Services
    # Payment Cryptography. It also contains the signing key certificate
    # that will sign the wrapped key during TR-34 key block generation. Call
    # [GetParametersForExport](https://docs.aws.amazon.com/payment-cryptography/latest/APIReference/API_GetParametersForExport.html)
    # to receive an export token. It expires after 30 days. You can use the
    # same export token to export multiple keys from the same service
    # account.
    member export_token : ::String, "ExportToken", default: ""

    # Key Identifier used for signing the export key
    member signing_key_identifier : ::String, "SigningKeyIdentifier"

    # The certificate used to sign the TR-34 key block.
    member signing_key_certificate : ::String, "SigningKeyCertificate"

    # A random number value that is unique to the TR-34 key block generated
    # using 2 pass. The operation will fail, if a random nonce value is not
    # provided for a TR-34 key block generated using 2 pass.
    member random_nonce : ::String, "RandomNonce"

    # Optional metadata for export associated with the key material. This
    # data is signed but transmitted in clear text.
    member key_block_headers : AWS::PaymentCryptography::KeyBlockHeaders, "KeyBlockHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_authority_public_key_identifier="
      @certificate_authority_public_key_identifier.inspect(io)
      io << ", wrapping_key_certificate="
      @wrapping_key_certificate.inspect(io)
      io << ", key_block_format="
      @key_block_format.inspect(io)
      io << ", export_token="
      @export_token.inspect(io)
      io << ", signing_key_identifier="
      @signing_key_identifier.inspect(io)
      io << ", signing_key_certificate="
      @signing_key_certificate.inspect(io)
      io << ", random_nonce="
      @random_nonce.inspect(io)
      io << ", key_block_headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The alias of the Amazon Web Services Payment Cryptography key.
    member alias_name : ::String, "AliasName", required: true

    define_shape_methods
  end

  class GetAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The alias of the Amazon Web Services Payment Cryptography key.
    member alias_ : AWS::PaymentCryptography::Alias, "Alias", required: true

    define_shape_methods
  end

  class GetCertificateSigningRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Asymmetric key used for generating the certificate signing request
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The cryptographic algorithm used to sign your CSR.
    member signing_algorithm : (AWS::PaymentCryptography::SigningAlgorithmType | ::String), "SigningAlgorithm", converter: AWS::PaymentCryptography::Converters::SigningAlgorithmType, required: true

    # **Required.**
    # The metadata used to create the CSR.
    member certificate_subject : AWS::PaymentCryptography::CertificateSubjectType, "CertificateSubject", required: true

    define_shape_methods
  end

  class GetCertificateSigningRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certificate signing request generated using the key pair
    # associated with the key identifier.
    member certificate_signing_request : ::String, "CertificateSigningRequest", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_signing_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input parameters for retrieving the account's default key replication
  # regions. This operation requires no input parameters.
  class GetDefaultKeyReplicationRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Output containing the account's current default key replication
  # configuration.
  class GetDefaultKeyReplicationRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of regions where default key replication is currently enabled
    # for the account.
    #
    # New keys created in this account will automatically be replicated to
    # these regions unless explicitly configured otherwise during key
    # creation.
    member enabled_replication_regions : ::Array(::String), "EnabledReplicationRegions", required: true

    define_shape_methods
  end

  class GetKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the Amazon Web Services Payment Cryptography key.
    member key_identifier : ::String, "KeyIdentifier", required: true

    define_shape_methods
  end

  class GetKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains the key metadata, including both immutable and mutable
    # attributes for the key, but does not include actual cryptographic key
    # material.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  class GetMpaTeamAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected operation whose MPA team association you want to
    # retrieve. Currently, the only supported value is
    # `IMPORT_ROOT_PUBLIC_KEY_CERTIFICATE`.
    member action : (AWS::PaymentCryptography::MpaOperation | ::String), "Action", converter: AWS::PaymentCryptography::Converters::MpaOperation, required: true

    define_shape_methods
  end

  class GetMpaTeamAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the MPA team association.
    member mpa_team_association : AWS::PaymentCryptography::MpaTeamAssociation, "MpaTeamAssociation", required: true

    define_shape_methods
  end

  class GetParametersForExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key block format type (for example, TR-34 or TR-31) to use during
    # key material export. Export token is only required for a TR-34 key
    # export, `TR34_KEY_BLOCK`. Export token is not required for TR-31 key
    # export.
    member key_material_type : (AWS::PaymentCryptography::KeyMaterialType | ::String), "KeyMaterialType", converter: AWS::PaymentCryptography::Converters::KeyMaterialType, required: true

    # **Required.**
    # The signing key algorithm to generate a signing key certificate. This
    # certificate signs the wrapped key under export within the TR-34 key
    # block. `RSA_2048` is the only signing key algorithm allowed.
    member signing_key_algorithm : (AWS::PaymentCryptography::KeyAlgorithm | ::String), "SigningKeyAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyAlgorithm, required: true

    # Specifies whether to reuse the existing export token and signing key
    # certificate. If set to `true` and a valid export token exists for the
    # same key material type and signing key algorithm with at least 7 days
    # of remaining validity, the existing token and signing key certificate
    # are returned. Otherwise, a new export token and signing key
    # certificate are generated. The default value is `false`, which
    # generates a new export token and signing key certificate on every
    # call.
    member reuse_last_generated_token : ::Bool, "ReuseLastGeneratedToken"

    define_shape_methods
  end

  class GetParametersForExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The signing key certificate in PEM format (base64 encoded) of the
    # public key for signature within the TR-34 key block. The certificate
    # expires after 30 days.
    member signing_key_certificate : ::String, "SigningKeyCertificate", required: true

    # **Required.**
    # The root certificate authority (CA) that signed the signing key
    # certificate in PEM format (base64 encoded).
    member signing_key_certificate_chain : ::String, "SigningKeyCertificateChain", required: true

    # **Required.**
    # The algorithm of the signing key certificate for use in TR-34 key
    # block generation. `RSA_2048` is the only signing key algorithm
    # allowed.
    member signing_key_algorithm : (AWS::PaymentCryptography::KeyAlgorithm | ::String), "SigningKeyAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyAlgorithm, required: true

    # **Required.**
    # The export token to initiate key export from Amazon Web Services
    # Payment Cryptography. The export token expires after 30 days. You can
    # use the same export token to export multiple keys from the same
    # service account.
    member export_token : ::String, "ExportToken", required: true

    # **Required.**
    # The validity period of the export token.
    member parameters_valid_until_timestamp : ::Time, "ParametersValidUntilTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetParametersForImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The method to use for key material import. Import token is only
    # required for TR-34 WrappedKeyBlock (`TR34_KEY_BLOCK`) and RSA
    # WrappedKeyCryptogram (`KEY_CRYPTOGRAM`).
    #
    # Import token is not required for TR-31, root public key cerificate or
    # trusted public key certificate.
    member key_material_type : (AWS::PaymentCryptography::KeyMaterialType | ::String), "KeyMaterialType", converter: AWS::PaymentCryptography::Converters::KeyMaterialType, required: true

    # **Required.**
    # The wrapping key algorithm to generate a wrapping key certificate.
    # This certificate wraps the key under import.
    #
    # At this time, `RSA_2048` is the allowed algorithm for TR-34
    # WrappedKeyBlock import. Additionally, `RSA_2048`, `RSA_3072`,
    # `RSA_4096` are the allowed algorithms for RSA WrappedKeyCryptogram
    # import.
    member wrapping_key_algorithm : (AWS::PaymentCryptography::KeyAlgorithm | ::String), "WrappingKeyAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyAlgorithm, required: true

    # Specifies whether to reuse the existing import token and wrapping key
    # certificate. If set to `true` and a valid import token exists for the
    # same key material type and wrapping key algorithm with at least 7 days
    # of remaining validity, the existing token and wrapping key certificate
    # are returned. Otherwise, a new import token and wrapping key
    # certificate are generated. The default value is `false`, which
    # generates a new import token and wrapping key certificate on every
    # call.
    member reuse_last_generated_token : ::Bool, "ReuseLastGeneratedToken"

    define_shape_methods
  end

  class GetParametersForImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The wrapping key certificate in PEM format (base64 encoded) of the
    # wrapping key for use within the TR-34 key block. The certificate
    # expires in 30 days.
    member wrapping_key_certificate : ::String, "WrappingKeyCertificate", required: true

    # **Required.**
    # The Amazon Web Services Payment Cryptography root certificate
    # authority (CA) that signed the wrapping key certificate in PEM format
    # (base64 encoded).
    member wrapping_key_certificate_chain : ::String, "WrappingKeyCertificateChain", required: true

    # **Required.**
    # The algorithm of the wrapping key for use within TR-34 WrappedKeyBlock
    # or RSA WrappedKeyCryptogram.
    member wrapping_key_algorithm : (AWS::PaymentCryptography::KeyAlgorithm | ::String), "WrappingKeyAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyAlgorithm, required: true

    # **Required.**
    # The import token to initiate key import into Amazon Web Services
    # Payment Cryptography. The import token expires after 30 days. You can
    # use the same import token to import multiple keys to the same service
    # account.
    member import_token : ::String, "ImportToken", required: true

    # **Required.**
    # The validity period of the import token.
    member parameters_valid_until_timestamp : ::Time, "ParametersValidUntilTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetPublicKeyCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the asymmetric key pair.
    member key_identifier : ::String, "KeyIdentifier", required: true

    define_shape_methods
  end

  class GetPublicKeyCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The public key component of the asymmetric key pair in a certificate
    # PEM format (base64 encoded). It is signed by the root certificate
    # authority (CA). The certificate is valid for 90 days from the time it
    # is issued. The service returns a cached certificate if one exists with
    # at least 30 days of remaining validity. Otherwise, a new 90-day
    # certificate is issued.
    member key_certificate : ::String, "KeyCertificate", required: true

    # **Required.**
    # The root certificate authority (CA) that signed the public key
    # certificate in PEM format (base64 encoded) of the asymmetric key pair.
    member key_certificate_chain : ::String, "KeyCertificateChain", required: true

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key whose resource-based policy you want to
    # retrieve.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The resource-based policy attached to the key, in JSON format.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  # Parameter information for key material import using AS2805 key
  # cryptogram format.
  class ImportAs2805KeyCryptogram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cryptographic usage of the key under import.
    member as2805_key_variant : (AWS::PaymentCryptography::As2805KeyVariant | ::String), "As2805KeyVariant", converter: AWS::PaymentCryptography::Converters::As2805KeyVariant, required: true

    # **Required.**
    member key_modes_of_use : AWS::PaymentCryptography::KeyModesOfUse, "KeyModesOfUse", required: true

    # **Required.**
    # The key algorithm of the key under import.
    member key_algorithm : (AWS::PaymentCryptography::KeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyAlgorithm, required: true

    # **Required.**
    # Specified whether the key is exportable. This data is immutable after
    # the key is imported.
    member exportable : ::Bool, "Exportable", required: true

    # **Required.**
    member wrapping_key_identifier : ::String, "WrappingKeyIdentifier", required: true

    # **Required.**
    # The wrapped key cryptogram under import.
    member wrapped_key_cryptogram : ::String, "WrappedKeyCryptogram", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " as2805_key_variant="
      @as2805_key_variant.inspect(io)
      io << ", key_modes_of_use="
      @key_modes_of_use.inspect(io)
      io << ", key_algorithm="
      @key_algorithm.inspect(io)
      io << ", exportable="
      @exportable.inspect(io)
      io << ", wrapping_key_identifier="
      @wrapping_key_identifier.inspect(io)
      io << ", wrapped_key_cryptogram="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Key derivation parameter information for key material import using
  # asymmetric ECDH key exchange method.
  class ImportDiffieHellmanTr31KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the asymmetric ECC key created within Amazon Web
    # Services Payment Cryptography.
    member private_key_identifier : ::String, "PrivateKeyIdentifier", required: true

    # **Required.**
    # The `keyARN` of the CA that signed the `PublicKeyCertificate` for the
    # client's receiving ECC key pair.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    # **Required.**
    # The public key certificate of the client's receiving ECC key pair, in
    # PEM format (base64 encoded), to use for ECDH key derivation.
    member public_key_certificate : ::String, "PublicKeyCertificate", required: true

    # **Required.**
    # The key algorithm of the shared derived ECDH key.
    member derive_key_algorithm : (AWS::PaymentCryptography::SymmetricKeyAlgorithm | ::String), "DeriveKeyAlgorithm", converter: AWS::PaymentCryptography::Converters::SymmetricKeyAlgorithm, required: true

    # **Required.**
    # The key derivation function to use when deriving a key using ECDH.
    member key_derivation_function : (AWS::PaymentCryptography::KeyDerivationFunction | ::String), "KeyDerivationFunction", converter: AWS::PaymentCryptography::Converters::KeyDerivationFunction, required: true

    # **Required.**
    # The hash type to use when deriving a key using ECDH.
    member key_derivation_hash_algorithm : (AWS::PaymentCryptography::KeyDerivationHashAlgorithm | ::String), "KeyDerivationHashAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyDerivationHashAlgorithm, required: true

    # **Required.**
    # The shared information used when deriving a key using ECDH.
    member derivation_data : AWS::PaymentCryptography::DiffieHellmanDerivationData::Type, "DerivationData", converter: AWS::PaymentCryptography::DiffieHellmanDerivationData, required: true

    # **Required.**
    # The ECDH wrapped key block to import.
    member wrapped_key_block : ::String, "WrappedKeyBlock", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " private_key_identifier="
      @private_key_identifier.inspect(io)
      io << ", certificate_authority_public_key_identifier="
      @certificate_authority_public_key_identifier.inspect(io)
      io << ", public_key_certificate="
      @public_key_certificate.inspect(io)
      io << ", derive_key_algorithm="
      @derive_key_algorithm.inspect(io)
      io << ", key_derivation_function="
      @key_derivation_function.inspect(io)
      io << ", key_derivation_hash_algorithm="
      @key_derivation_hash_algorithm.inspect(io)
      io << ", derivation_data="
      @derivation_data.inspect(io)
      io << ", wrapped_key_block="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information for key material import using asymmetric RSA wrap
  # and unwrap key exchange method.
  class ImportKeyCryptogram
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member key_attributes : AWS::PaymentCryptography::KeyAttributes, "KeyAttributes", required: true

    # **Required.**
    # Specifies whether the key is exportable from the service.
    member exportable : ::Bool, "Exportable", required: true

    # **Required.**
    # The RSA wrapped key cryptogram under import.
    member wrapped_key_cryptogram : ::String, "WrappedKeyCryptogram", required: true

    # **Required.**
    # The import token that initiates key import using the asymmetric RSA
    # wrap and unwrap key exchange method into AWS Payment Cryptography. It
    # expires after 30 days. You can use the same import token to import
    # multiple keys to the same service account.
    member import_token : ::String, "ImportToken", required: true

    # The wrapping spec for the wrapped key cryptogram.
    member wrapping_spec : (AWS::PaymentCryptography::WrappingKeySpec | ::String), "WrappingSpec", converter: AWS::PaymentCryptography::Converters::WrappingKeySpec

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_attributes="
      @key_attributes.inspect(io)
      io << ", exportable="
      @exportable.inspect(io)
      io << ", wrapped_key_cryptogram="
      io << "[REDACTED]"
      io << ", import_token="
      @import_token.inspect(io)
      io << ", wrapping_spec="
      @wrapping_spec.inspect(io)
      io << ">"
    end
  end

  class ImportKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key or public key certificate type to use during key material
    # import, for example TR-34 or RootCertificatePublicKey.
    member key_material : AWS::PaymentCryptography::ImportKeyMaterial::Type, "KeyMaterial", converter: AWS::PaymentCryptography::ImportKeyMaterial, required: true

    # The algorithm that Amazon Web Services Payment Cryptography uses to
    # calculate the key check value (KCV). It is used to validate the key
    # integrity.
    #
    # For TDES keys, the KCV is computed by encrypting 8 bytes, each with
    # value of zero, with the key to be checked and retaining the 3 highest
    # order bytes of the encrypted result. For AES keys, the KCV is computed
    # using a CMAC algorithm where the input data is 16 bytes of zero and
    # retaining the 3 highest order bytes of the encrypted result. For HMAC
    # keys, the KCV is computed using the hash selected at key creation on a
    # zero-length message, taking the leftmost 3 bytes.
    member key_check_value_algorithm : (AWS::PaymentCryptography::KeyCheckValueAlgorithm | ::String), "KeyCheckValueAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyCheckValueAlgorithm

    # Specifies whether import key is enabled.
    member enabled : ::Bool, "Enabled"

    # Assigns one or more tags to the Amazon Web Services Payment
    # Cryptography key. Use this parameter to tag a key when it is imported.
    # To tag an existing Amazon Web Services Payment Cryptography key, use
    # the
    # [TagResource](https://docs.aws.amazon.com/payment-cryptography/latest/APIReference/API_TagResource.html)
    # operation.
    #
    # Each tag consists of a tag key and a tag value. Both the tag key and
    # the tag value are required, but the tag value can be an empty (null)
    # string. You can't have more than one tag on an Amazon Web Services
    # Payment Cryptography key with the same tag key. If you specify an
    # existing tag key with a different tag value, Amazon Web Services
    # Payment Cryptography replaces the current tag value with the specified
    # one.
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    #
    # **Note:**
    #
    # Tagging or untagging an Amazon Web Services Payment Cryptography key
    # can allow or deny permission to the key.
    member tags : ::Array(AWS::PaymentCryptography::Tag), "Tags"

    member replication_regions : ::Array(::String), "ReplicationRegions"

    # The comment from the requester explaining the reason for the import.
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    member requester_comment : ::String, "RequesterComment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_material="
      io << "[REDACTED]"
      io << ", key_check_value_algorithm="
      @key_check_value_algorithm.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", replication_regions="
      @replication_regions.inspect(io)
      io << ", requester_comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information for key material import into Amazon Web Services
  # Payment Cryptography using TR-31 or TR-34 or RSA wrap and unwrap key
  # exchange method.
  module ImportKeyMaterial
    module Readers
      define_variant_readers(
        {as_root_certificate_public_key, Variants::RootCertificatePublicKey, AWS::PaymentCryptography::RootCertificatePublicKey},
        {as_trusted_certificate_public_key, Variants::TrustedCertificatePublicKey, AWS::PaymentCryptography::TrustedCertificatePublicKey},
        {as_tr31_key_block, Variants::Tr31KeyBlock, AWS::PaymentCryptography::ImportTr31KeyBlock},
        {as_tr34_key_block, Variants::Tr34KeyBlock, AWS::PaymentCryptography::ImportTr34KeyBlock},
        {as_key_cryptogram, Variants::KeyCryptogram, AWS::PaymentCryptography::ImportKeyCryptogram},
        {as_diffie_hellman_tr31_key_block, Variants::DiffieHellmanTr31KeyBlock, AWS::PaymentCryptography::ImportDiffieHellmanTr31KeyBlock},
        {as_as2805_key_cryptogram, Variants::As2805KeyCryptogram, AWS::PaymentCryptography::ImportAs2805KeyCryptogram},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameter information for root public key certificate import.
      class RootCertificatePublicKey
        getter value : AWS::PaymentCryptography::RootCertificatePublicKey

        def initialize(@value : AWS::PaymentCryptography::RootCertificatePublicKey)
        end

        include Readers
        override_variant_reader(as_root_certificate_public_key, AWS::PaymentCryptography::RootCertificatePublicKey)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::RootCertificatePublicKey.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for trusted public key certificate import.
      class TrustedCertificatePublicKey
        getter value : AWS::PaymentCryptography::TrustedCertificatePublicKey

        def initialize(@value : AWS::PaymentCryptography::TrustedCertificatePublicKey)
        end

        include Readers
        override_variant_reader(as_trusted_certificate_public_key, AWS::PaymentCryptography::TrustedCertificatePublicKey)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::TrustedCertificatePublicKey.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for key material import using symmetric TR-31
      # key exchange method.
      class Tr31KeyBlock
        getter value : AWS::PaymentCryptography::ImportTr31KeyBlock

        def initialize(@value : AWS::PaymentCryptography::ImportTr31KeyBlock)
        end

        include Readers
        override_variant_reader(as_tr31_key_block, AWS::PaymentCryptography::ImportTr31KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ImportTr31KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for key material import using the asymmetric
      # TR-34 key exchange method.
      class Tr34KeyBlock
        getter value : AWS::PaymentCryptography::ImportTr34KeyBlock

        def initialize(@value : AWS::PaymentCryptography::ImportTr34KeyBlock)
        end

        include Readers
        override_variant_reader(as_tr34_key_block, AWS::PaymentCryptography::ImportTr34KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ImportTr34KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for key material import using asymmetric RSA
      # wrap and unwrap key exchange method.
      class KeyCryptogram
        getter value : AWS::PaymentCryptography::ImportKeyCryptogram

        def initialize(@value : AWS::PaymentCryptography::ImportKeyCryptogram)
        end

        include Readers
        override_variant_reader(as_key_cryptogram, AWS::PaymentCryptography::ImportKeyCryptogram)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ImportKeyCryptogram.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Key derivation parameter information for key material import using
      # asymmetric ECDH key exchange method.
      class DiffieHellmanTr31KeyBlock
        getter value : AWS::PaymentCryptography::ImportDiffieHellmanTr31KeyBlock

        def initialize(@value : AWS::PaymentCryptography::ImportDiffieHellmanTr31KeyBlock)
        end

        include Readers
        override_variant_reader(as_diffie_hellman_tr31_key_block, AWS::PaymentCryptography::ImportDiffieHellmanTr31KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ImportDiffieHellmanTr31KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for key material import using AS2805 key
      # cryptogram format.
      class As2805KeyCryptogram
        getter value : AWS::PaymentCryptography::ImportAs2805KeyCryptogram

        def initialize(@value : AWS::PaymentCryptography::ImportAs2805KeyCryptogram)
        end

        include Readers
        override_variant_reader(as_as2805_key_cryptogram, AWS::PaymentCryptography::ImportAs2805KeyCryptogram)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptography::ImportAs2805KeyCryptogram.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RootCertificatePublicKey | Variants::TrustedCertificatePublicKey | Variants::Tr31KeyBlock | Variants::Tr34KeyBlock | Variants::KeyCryptogram | Variants::DiffieHellmanTr31KeyBlock | Variants::As2805KeyCryptogram | Unknown

    define_variant_factories(
      {root_certificate_public_key, RootCertificatePublicKey, AWS::PaymentCryptography::RootCertificatePublicKey},
      {trusted_certificate_public_key, TrustedCertificatePublicKey, AWS::PaymentCryptography::TrustedCertificatePublicKey},
      {tr31_key_block, Tr31KeyBlock, AWS::PaymentCryptography::ImportTr31KeyBlock},
      {tr34_key_block, Tr34KeyBlock, AWS::PaymentCryptography::ImportTr34KeyBlock},
      {key_cryptogram, KeyCryptogram, AWS::PaymentCryptography::ImportKeyCryptogram},
      {diffie_hellman_tr31_key_block, DiffieHellmanTr31KeyBlock, AWS::PaymentCryptography::ImportDiffieHellmanTr31KeyBlock},
      {as2805_key_cryptogram, As2805KeyCryptogram, AWS::PaymentCryptography::ImportAs2805KeyCryptogram},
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
                 when "RootCertificatePublicKey"    then Variants::RootCertificatePublicKey.new(pull)
                 when "TrustedCertificatePublicKey" then Variants::TrustedCertificatePublicKey.new(pull)
                 when "Tr31KeyBlock"                then Variants::Tr31KeyBlock.new(pull)
                 when "Tr34KeyBlock"                then Variants::Tr34KeyBlock.new(pull)
                 when "KeyCryptogram"               then Variants::KeyCryptogram.new(pull)
                 when "DiffieHellmanTr31KeyBlock"   then Variants::DiffieHellmanTr31KeyBlock.new(pull)
                 when "As2805KeyCryptogram"         then Variants::As2805KeyCryptogram.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ImportKeyMaterial",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ImportKeyMaterial",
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
              in Variants::RootCertificatePublicKey    then "RootCertificatePublicKey"
              in Variants::TrustedCertificatePublicKey then "TrustedCertificatePublicKey"
              in Variants::Tr31KeyBlock                then "Tr31KeyBlock"
              in Variants::Tr34KeyBlock                then "Tr34KeyBlock"
              in Variants::KeyCryptogram               then "KeyCryptogram"
              in Variants::DiffieHellmanTr31KeyBlock   then "DiffieHellmanTr31KeyBlock"
              in Variants::As2805KeyCryptogram         then "As2805KeyCryptogram"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptography::ImportKeyMaterial::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptography::ImportKeyMaterial.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptography::ImportKeyMaterial.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptography::ImportKeyMaterial.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptography::ImportKeyMaterial.to_json(__v, json) } }
        end
      end
    end
  end

  class ImportKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key material imported within Amazon Web Services
    # Payment Cryptography.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  # Parameter information for key material import using symmetric TR-31 key
  # exchange method.
  class ImportTr31KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key that will decrypt or unwrap a TR-31 key block
    # during import.
    member wrapping_key_identifier : ::String, "WrappingKeyIdentifier", required: true

    # **Required.**
    # The TR-31 wrapped key block to import.
    member wrapped_key_block : ::String, "WrappedKeyBlock", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wrapping_key_identifier="
      @wrapping_key_identifier.inspect(io)
      io << ", wrapped_key_block="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information for key material import using the asymmetric TR-34
  # key exchange method.
  class ImportTr34KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the certificate chain that signs the signing key
    # certificate during TR-34 key import.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    # **Required.**
    # The public key component in PEM certificate format of the private key
    # that signs the KDH TR-34 WrappedKeyBlock.
    member signing_key_certificate : ::String, "SigningKeyCertificate", required: true

    # **Required.**
    # The TR-34 wrapped key block to import.
    member wrapped_key_block : ::String, "WrappedKeyBlock", required: true

    # **Required.**
    # The key block format to use during key import. The only value allowed
    # is `X9_TR34_2012`.
    member key_block_format : (AWS::PaymentCryptography::Tr34KeyBlockFormat | ::String), "KeyBlockFormat", converter: AWS::PaymentCryptography::Converters::Tr34KeyBlockFormat, required: true

    # The import token that initiates key import using the asymmetric TR-34
    # key exchange method into Amazon Web Services Payment Cryptography. It
    # expires after 30 days. You can use the same import token to import
    # multiple keys to the same service account.
    member import_token : ::String, "ImportToken", default: ""

    # Key Identifier used for unwrapping the import key
    member wrapping_key_identifier : ::String, "WrappingKeyIdentifier"

    # The certificate used to wrap the TR-34 key block.
    member wrapping_key_certificate : ::String, "WrappingKeyCertificate"

    # A random number value that is unique to the TR-34 key block generated
    # using 2 pass. The operation will fail, if a random nonce value is not
    # provided for a TR-34 key block generated using 2 pass.
    member random_nonce : ::String, "RandomNonce"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_authority_public_key_identifier="
      @certificate_authority_public_key_identifier.inspect(io)
      io << ", signing_key_certificate="
      @signing_key_certificate.inspect(io)
      io << ", wrapped_key_block="
      io << "[REDACTED]"
      io << ", key_block_format="
      @key_block_format.inspect(io)
      io << ", import_token="
      @import_token.inspect(io)
      io << ", wrapping_key_identifier="
      @wrapping_key_identifier.inspect(io)
      io << ", wrapping_key_certificate="
      @wrapping_key_certificate.inspect(io)
      io << ", random_nonce="
      @random_nonce.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  #
  # This indicates a server-side error within the Amazon Web Services
  # Payment Cryptography service. If this error persists, contact support
  # for assistance.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Metadata about an Amazon Web Services Payment Cryptography key.
  class Key
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the key.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The role of the key, the algorithm it supports, and the cryptographic
    # operations allowed with the key. This data is immutable after the key
    # is created.
    member key_attributes : AWS::PaymentCryptography::KeyAttributes, "KeyAttributes", required: true

    # **Required.**
    # The key check value (KCV) is used to check if all parties holding a
    # given key have the same key or to detect that a key has changed.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The algorithm that Amazon Web Services Payment Cryptography uses to
    # calculate the key check value (KCV). It is used to validate the key
    # integrity.
    #
    # For TDES keys, the KCV is computed by encrypting 8 bytes, each with
    # value of zero, with the key to be checked and retaining the 3 highest
    # order bytes of the encrypted result. For AES keys, the KCV is computed
    # using a CMAC algorithm where the input data is 16 bytes of zero and
    # retaining the 3 highest order bytes of the encrypted result. For HMAC
    # keys, the KCV is computed using the hash selected at key creation on a
    # zero-length message, taking the leftmost 3 bytes.
    member key_check_value_algorithm : (AWS::PaymentCryptography::KeyCheckValueAlgorithm | ::String), "KeyCheckValueAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyCheckValueAlgorithm, required: true

    # **Required.**
    # Specifies whether the key is enabled.
    member enabled : ::Bool, "Enabled", required: true

    # **Required.**
    # Specifies whether the key is exportable. This data is immutable after
    # the key is created.
    member exportable : ::Bool, "Exportable", required: true

    # **Required.**
    # The state of key that is being created or deleted.
    member key_state : (AWS::PaymentCryptography::KeyState | ::String), "KeyState", converter: AWS::PaymentCryptography::Converters::KeyState, required: true

    # **Required.**
    # The source of the key material. For keys created within Amazon Web
    # Services Payment Cryptography, the value is
    # `AWS_PAYMENT_CRYPTOGRAPHY`. For keys imported into Amazon Web Services
    # Payment Cryptography, the value is `EXTERNAL`.
    member key_origin : (AWS::PaymentCryptography::KeyOrigin | ::String), "KeyOrigin", converter: AWS::PaymentCryptography::Converters::KeyOrigin, required: true

    # **Required.**
    # The date and time when the key was created.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time after which Amazon Web Services Payment Cryptography
    # will start using the key material for cryptographic operations.
    member usage_start_timestamp : ::Time, "UsageStartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date and time after which Amazon Web Services Payment Cryptography
    # will stop using the key material for cryptographic operations.
    member usage_stop_timestamp : ::Time, "UsageStopTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date and time after which Amazon Web Services Payment Cryptography
    # will delete the key. This value is present only when `KeyState` is
    # `DELETE_PENDING` and the key is scheduled for deletion.
    member delete_pending_timestamp : ::Time, "DeletePendingTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date and time after which Amazon Web Services Payment Cryptography
    # will delete the key. This value is present only when when the
    # `KeyState` is `DELETE_COMPLETE` and the Amazon Web Services Payment
    # Cryptography key is deleted.
    member delete_timestamp : ::Time, "DeleteTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The cryptographic usage of an ECDH derived key as deﬁned in section
    # A.5.2 of the TR-31 spec.
    member derive_key_usage : (AWS::PaymentCryptography::DeriveKeyUsage | ::String), "DeriveKeyUsage", converter: AWS::PaymentCryptography::Converters::DeriveKeyUsage

    # Indicates whether this key is a Multi-Region key and its role in the
    # Multi-Region key hierarchy.
    #
    # Multi-Region replication keys allow the same key material to be used
    # across multiple Amazon Web Services Regions. This field specifies
    # whether the key is a Primary Region key (PRK) (which can be replicated
    # to other Amazon Web Services Regions) or a Replica Region key (RRK)
    # (which is a copy of a PRK in another Region). For more information,
    # see [Multi-Region key
    # replication](https://docs.aws.amazon.com/payment-cryptography/latest/userguide/keys-multi-region-replication.html).
    member multi_region_key_type : (AWS::PaymentCryptography::MultiRegionKeyType | ::String), "MultiRegionKeyType", converter: AWS::PaymentCryptography::Converters::MultiRegionKeyType

    member primary_region : ::String, "PrimaryRegion"

    # Information about the replication status of the key across different
    # Amazon Web Services Regions.
    #
    # This field provides details about the current state of key
    # replication, including any status messages or operational information.
    # It helps track the progress and health of key replication operations.
    member replication_status : ::Hash(::String, AWS::PaymentCryptography::ReplicationStatusType), "ReplicationStatus"

    # Indicates whether this key is using the account's default replication
    # regions configuration for [Multi-Region key
    # replication](https://docs.aws.amazon.com/payment-cryptography/latest/userguide/keys-multi-region-replication.html).
    #
    # When set to `true`, the key automatically replicates to the regions
    # specified in the account's default replication settings. When set to
    # `false`, the key has a custom replication configuration that overrides
    # the account defaults.
    member using_default_replication_regions : ::Bool, "UsingDefaultReplicationRegions"

    # The Multi-Party Approval (MPA) status for the key, if applicable.
    member mpa_status : AWS::PaymentCryptography::MpaStatus, "MpaStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyAlgorithm, KeyAlgorithm,
    {Tdes2Key, "TDES_2KEY", ""},
    {Tdes3Key, "TDES_3KEY", ""},
    {Aes128, "AES_128", ""},
    {Aes192, "AES_192", ""},
    {Aes256, "AES_256", ""},
    {HmacSha256, "HMAC_SHA256", ""},
    {HmacSha384, "HMAC_SHA384", ""},
    {HmacSha512, "HMAC_SHA512", ""},
    {HmacSha224, "HMAC_SHA224", ""},
    {Rsa2048, "RSA_2048", ""},
    {Rsa3072, "RSA_3072", ""},
    {Rsa4096, "RSA_4096", ""},
    {EccNistP256, "ECC_NIST_P256", ""},
    {EccNistP384, "ECC_NIST_P384", ""},
    {EccNistP521, "ECC_NIST_P521", ""},
  )

  # The role of the key, the algorithm it supports, and the cryptographic
  # operations allowed with the key. This data is immutable after the key is
  # created.
  class KeyAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cryptographic usage of an Amazon Web Services Payment Cryptography
    # key as deﬁned in section A.5.2 of the TR-31 spec.
    member key_usage : (AWS::PaymentCryptography::KeyUsage | ::String), "KeyUsage", converter: AWS::PaymentCryptography::Converters::KeyUsage, required: true

    # **Required.**
    # The type of Amazon Web Services Payment Cryptography key to create,
    # which determines the classiﬁcation of the cryptographic method and
    # whether Amazon Web Services Payment Cryptography key contains a
    # symmetric key or an asymmetric key pair.
    member key_class : (AWS::PaymentCryptography::KeyClass | ::String), "KeyClass", converter: AWS::PaymentCryptography::Converters::KeyClass, required: true

    # **Required.**
    # The key algorithm to be use during creation of an Amazon Web Services
    # Payment Cryptography key.
    #
    # For symmetric keys, Amazon Web Services Payment Cryptography supports
    # `AES` and `TDES` algorithms. For asymmetric keys, Amazon Web Services
    # Payment Cryptography supports `RSA` and `ECC_NIST` algorithms.
    member key_algorithm : (AWS::PaymentCryptography::KeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyAlgorithm, required: true

    # **Required.**
    # The list of cryptographic operations that you can perform using the
    # key.
    member key_modes_of_use : AWS::PaymentCryptography::KeyModesOfUse, "KeyModesOfUse", required: true

    define_shape_methods
  end

  # Optional metadata for export associated with the key material. This data
  # is signed but transmitted in clear text.
  class KeyBlockHeaders
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member key_modes_of_use : AWS::PaymentCryptography::KeyModesOfUse, "KeyModesOfUse"

    # Specifies subsequent exportability of the key within the key block
    # after it is received by the receiving party. It can be used to further
    # restrict exportability of the key after export from Amazon Web
    # Services Payment Cryptography.
    #
    # When set to `EXPORTABLE`, the key can be subsequently exported by the
    # receiver under a KEK using TR-31 or TR-34 key block export only. When
    # set to `NON_EXPORTABLE`, the key cannot be subsequently exported by
    # the receiver. When set to `SENSITIVE`, the key can be exported by the
    # receiver under a KEK using TR-31, TR-34, RSA wrap and unwrap
    # cryptogram or using a symmetric cryptogram key export method. For
    # further information refer to [ANSI
    # X9.143-2022](https://webstore.ansi.org/standards/ascx9/ansix91432022).
    member key_exportability : (AWS::PaymentCryptography::KeyExportability | ::String), "KeyExportability", converter: AWS::PaymentCryptography::Converters::KeyExportability

    # Parameter used to indicate the version of the key carried in the key
    # block or indicate the value carried in the key block is a component of
    # a key.
    member key_version : ::String, "KeyVersion"

    # Parameter used to indicate the type of optional data in key block
    # headers. Refer to [ANSI
    # X9.143-2022](https://webstore.ansi.org/standards/ascx9/ansix91432022)
    # for information on allowed data type for optional blocks.
    #
    # Optional block character limit is 112 characters. For each optional
    # block, 2 characters are reserved for optional block ID and 2
    # characters reserved for optional block length. More than one optional
    # blocks can be included as long as the combined length does not
    # increase 112 characters.
    member optional_blocks : ::Hash(::String, ::String), "OptionalBlocks"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_modes_of_use="
      @key_modes_of_use.inspect(io)
      io << ", key_exportability="
      @key_exportability.inspect(io)
      io << ", key_version="
      @key_version.inspect(io)
      io << ", optional_blocks="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyCheckValueAlgorithm, KeyCheckValueAlgorithm,
    {Cmac, "CMAC", ""},
    {AnsiX924, "ANSI_X9_24", ""},
    {Hmac, "HMAC", ""},
    {Sha1, "SHA_1", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyClass, KeyClass,
    {SymmetricKey, "SYMMETRIC_KEY", ""},
    {AsymmetricKeyPair, "ASYMMETRIC_KEY_PAIR", ""},
    {PrivateKey, "PRIVATE_KEY", ""},
    {PublicKey, "PUBLIC_KEY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyDerivationFunction, KeyDerivationFunction,
    {NistSp800, "NIST_SP800", ""},
    {AnsiX963, "ANSI_X963", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyDerivationHashAlgorithm, KeyDerivationHashAlgorithm,
    {Sha256, "SHA_256", ""},
    {Sha384, "SHA_384", ""},
    {Sha512, "SHA_512", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyExportability, KeyExportability,
    {Exportable, "EXPORTABLE", ""},
    {NonExportable, "NON_EXPORTABLE", ""},
    {Sensitive, "SENSITIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyMaterialType, KeyMaterialType,
    {Tr34KeyBlock, "TR34_KEY_BLOCK", ""},
    {Tr31KeyBlock, "TR31_KEY_BLOCK", ""},
    {RootPublicKeyCertificate, "ROOT_PUBLIC_KEY_CERTIFICATE", ""},
    {TrustedPublicKeyCertificate, "TRUSTED_PUBLIC_KEY_CERTIFICATE", ""},
    {KeyCryptogram, "KEY_CRYPTOGRAM", ""},
  )

  # The list of cryptographic operations that you can perform using the key.
  # The modes of use are deﬁned in section A.5.3 of the TR-31 spec.
  class KeyModesOfUse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used to encrypt data.
    member encrypt : ::Bool, "Encrypt", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used to decrypt data.
    member decrypt : ::Bool, "Decrypt", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used to wrap other keys.
    member wrap : ::Bool, "Wrap", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used to unwrap other keys.
    member unwrap : ::Bool, "Unwrap", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used to generate and verify other card and PIN verification keys.
    member generate : ::Bool, "Generate", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used for signing.
    member sign : ::Bool, "Sign", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used to verify signatures.
    member verify : ::Bool, "Verify", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key can
    # be used to derive new keys.
    member derive_key : ::Bool, "DeriveKey", default: false

    # Speciﬁes whether an Amazon Web Services Payment Cryptography key has
    # no special restrictions other than the restrictions implied by
    # `KeyUsage`.
    member no_restrictions : ::Bool, "NoRestrictions", default: false

    define_shape_methods
  end

  # Defines the source of a key
  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyOrigin, KeyOrigin,
    {External, "EXTERNAL", ""},
    {AwsPaymentCryptography, "AWS_PAYMENT_CRYPTOGRAPHY", ""},
  )

  # Defines the replication state of a key
  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyReplicationState, KeyReplicationState,
    {InProgress, "IN_PROGRESS", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Synchronized, "SYNCHRONIZED", ""},
  )

  # Defines the state of a key
  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyState, KeyState,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {DeletePending, "DELETE_PENDING", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
  )

  # Metadata about an Amazon Web Services Payment Cryptography key.
  class KeySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the key.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The state of an Amazon Web Services Payment Cryptography that is being
    # created or deleted.
    member key_state : (AWS::PaymentCryptography::KeyState | ::String), "KeyState", converter: AWS::PaymentCryptography::Converters::KeyState, required: true

    # **Required.**
    # The role of the key, the algorithm it supports, and the cryptographic
    # operations allowed with the key. This data is immutable after the key
    # is created.
    member key_attributes : AWS::PaymentCryptography::KeyAttributes, "KeyAttributes", required: true

    # **Required.**
    # The key check value (KCV) is used to check if all parties holding a
    # given key have the same key or to detect that a key has changed.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # Specifies whether the key is exportable. This data is immutable after
    # the key is created.
    member exportable : ::Bool, "Exportable", required: true

    # **Required.**
    # Specifies whether the key is enabled.
    member enabled : ::Bool, "Enabled", required: true

    # Indicates whether this key is a Multi-Region key and its role in the
    # Multi-Region key hierarchy.
    #
    # Multi-Region replication keys allow the same key material to be used
    # across multiple Amazon Web Services Regions. This field specifies
    # whether the key is a Primary Region key (PRK) (which can be replicated
    # to other Amazon Web Services Regions) or a Replica Region key (RRK)
    # (which is a copy of a PRK in another Region). For more information,
    # see [Multi-Region key
    # replication](https://docs.aws.amazon.com/payment-cryptography/latest/userguide/keys-multi-region-replication.html).
    member multi_region_key_type : (AWS::PaymentCryptography::MultiRegionKeyType | ::String), "MultiRegionKeyType", converter: AWS::PaymentCryptography::Converters::MultiRegionKeyType

    member primary_region : ::String, "PrimaryRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::KeyUsage, KeyUsage,
    {Tr31B0BaseDerivationKey, "TR31_B0_BASE_DERIVATION_KEY", ""},
    {Tr31C0CardVerificationKey, "TR31_C0_CARD_VERIFICATION_KEY", ""},
    {Tr31D0SymmetricDataEncryptionKey, "TR31_D0_SYMMETRIC_DATA_ENCRYPTION_KEY", ""},
    {Tr31D1AsymmetricKeyForDataEncryption, "TR31_D1_ASYMMETRIC_KEY_FOR_DATA_ENCRYPTION", ""},
    {Tr31E0EmvMkeyAppCryptograms, "TR31_E0_EMV_MKEY_APP_CRYPTOGRAMS", ""},
    {Tr31E1EmvMkeyConfidentiality, "TR31_E1_EMV_MKEY_CONFIDENTIALITY", ""},
    {Tr31E2EmvMkeyIntegrity, "TR31_E2_EMV_MKEY_INTEGRITY", ""},
    {Tr31E4EmvMkeyDynamicNumbers, "TR31_E4_EMV_MKEY_DYNAMIC_NUMBERS", ""},
    {Tr31E5EmvMkeyCardPersonalization, "TR31_E5_EMV_MKEY_CARD_PERSONALIZATION", ""},
    {Tr31E6EmvMkeyOther, "TR31_E6_EMV_MKEY_OTHER", ""},
    {Tr31K0KeyEncryptionKey, "TR31_K0_KEY_ENCRYPTION_KEY", ""},
    {Tr31K1KeyBlockProtectionKey, "TR31_K1_KEY_BLOCK_PROTECTION_KEY", ""},
    {Tr31K3AsymmetricKeyForKeyAgreement, "TR31_K3_ASYMMETRIC_KEY_FOR_KEY_AGREEMENT", ""},
    {Tr31M0Iso16609MacKey, "TR31_M0_ISO_16609_MAC_KEY", ""},
    {Tr31M3Iso97973MacKey, "TR31_M3_ISO_9797_3_MAC_KEY", ""},
    {Tr31M1Iso97971MacKey, "TR31_M1_ISO_9797_1_MAC_KEY", ""},
    {Tr31M6Iso97975CmacKey, "TR31_M6_ISO_9797_5_CMAC_KEY", ""},
    {Tr31M7HmacKey, "TR31_M7_HMAC_KEY", ""},
    {Tr31P0PinEncryptionKey, "TR31_P0_PIN_ENCRYPTION_KEY", ""},
    {Tr31P1PinGenerationKey, "TR31_P1_PIN_GENERATION_KEY", ""},
    {Tr31S0AsymmetricKeyForDigitalSignature, "TR31_S0_ASYMMETRIC_KEY_FOR_DIGITAL_SIGNATURE", ""},
    {Tr31V1Ibm3624PinVerificationKey, "TR31_V1_IBM3624_PIN_VERIFICATION_KEY", ""},
    {Tr31V2VisaPinVerificationKey, "TR31_V2_VISA_PIN_VERIFICATION_KEY", ""},
    {Tr31K2Tr34AsymmetricKey, "TR31_K2_TR34_ASYMMETRIC_KEY", ""},
    {Tr3111ZkaMasterKey, "TR31_11_ZKA_MASTER_KEY", ""},
  )

  class ListAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `keyARN` for which you want to list all aliases.
    member key_arn : ::String, "KeyArn"

    # Use this parameter in a subsequent request after you receive a
    # response with truncated results. Set it to the value of `NextToken`
    # from the truncated response you just received.
    member next_token : ::String, "NextToken"

    # Use this parameter to specify the maximum number of items to return.
    # When this value is present, Amazon Web Services Payment Cryptography
    # does not return more than the specified number of items, but it might
    # return fewer.
    #
    # This value is optional. If you include a value, it must be between 1
    # and 100, inclusive. If you do not include a value, it defaults to 50.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of aliases. Each alias describes the `KeyArn` contained
    # within.
    member aliases : ::Array(AWS::PaymentCryptography::Alias), "Aliases", required: true

    # The token for the next set of results, or an empty or null value if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key state of the keys you want to list.
    member key_state : (AWS::PaymentCryptography::KeyState | ::String), "KeyState", converter: AWS::PaymentCryptography::Converters::KeyState

    # Use this parameter in a subsequent request after you receive a
    # response with truncated results. Set it to the value of `NextToken`
    # from the truncated response you just received.
    member next_token : ::String, "NextToken"

    # Use this parameter to specify the maximum number of items to return.
    # When this value is present, Amazon Web Services Payment Cryptography
    # does not return more than the specified number of items, but it might
    # return fewer.
    #
    # This value is optional. If you include a value, it must be between 1
    # and 100, inclusive. If you do not include a value, it defaults to 50.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of keys created within the caller's Amazon Web Services
    # account and Amazon Web Services Region.
    member keys : ::Array(AWS::PaymentCryptography::KeySummary), "Keys", required: true

    # The token for the next set of results, or an empty or null value if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key whose tags you are getting.
    member resource_arn : ::String, "ResourceArn", required: true

    # Use this parameter in a subsequent request after you receive a
    # response with truncated results. Set it to the value of `NextToken`
    # from the truncated response you just received.
    member next_token : ::String, "NextToken"

    # Use this parameter to specify the maximum number of items to return.
    # When this value is present, Amazon Web Services Payment Cryptography
    # does not return more than the specified number of items, but it might
    # return fewer.
    #
    # This value is optional. If you include a value, it must be between 1
    # and 100, inclusive. If you do not include a value, it defaults to 50.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of tags associated with a `ResourceArn`. Each tag will list
    # the key-value pair contained within that tag.
    member tags : ::Array(AWS::PaymentCryptography::Tag), "Tags", required: true

    # The token for the next set of results, or an empty or null value if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::MpaOperation, MpaOperation,
    {ImportRootPublicKeyCertificate, "IMPORT_ROOT_PUBLIC_KEY_CERTIFICATE", ""},
  )

  # The status of an MPA session.
  class MpaStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the MPA session.
    member mpa_session_arn : ::String, "MpaSessionArn", required: true

    # **Required.**
    # The current status of the MPA session.
    member status : (AWS::PaymentCryptography::SessionStatus | ::String), "Status", converter: AWS::PaymentCryptography::Converters::SessionStatus, required: true

    # **Required.**
    # The date and time when the MPA session was initiated.
    member initiation_date : ::Time, "InitiationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The message providing additional information about the MPA session
    # status.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # The details of an MPA team association with a protected operation.
  class MpaTeamAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The protected operation associated with the MPA team.
    member action : (AWS::PaymentCryptography::MpaOperation | ::String), "Action", converter: AWS::PaymentCryptography::Converters::MpaOperation, required: true

    # **Required.**
    # The ARN of the MPA team.
    member mpa_team_arn : ::String, "MpaTeamArn", required: true

    # **Required.**
    # The state of the MPA team association.
    member association_state : (AWS::PaymentCryptography::AssociationState | ::String), "AssociationState", converter: AWS::PaymentCryptography::Converters::AssociationState, required: true

    # The MPA session status for the association, if applicable.
    member mpa_status : AWS::PaymentCryptography::MpaStatus, "MpaStatus"

    define_shape_methods
  end

  # Defines the replication type of a key
  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::MultiRegionKeyType, MultiRegionKeyType,
    {Primary, "PRIMARY", ""},
    {Replica, "REPLICA", ""},
  )

  struct PublicPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource-based policy would grant public access to the key.
  #
  # Modify the policy to restrict access to specific principals and resubmit
  # the request.
  class PublicPolicyException < ServiceError
    json_error PublicPolicyExceptionPayload, message: message, message_key: "Message"
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key to attach the resource-based policy to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The resource-based policy to attach to the key, in JSON format.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key that the resource-based policy was attached
    # to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The resource-based policy that was attached to the key.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  # Input parameters for removing replication regions from a specific key.
  class RemoveKeyReplicationRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key identifier (ARN or alias) of the key from which to remove
    # replication regions.
    #
    # This key must exist and have replication enabled in the specified
    # regions.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The list of Amazon Web Services Regions to remove from the key's
    # replication configuration.
    #
    # The key will no longer be available for cryptographic operations in
    # these regions after removal. Ensure no active operations depend on the
    # key in these regions before removal.
    member replication_regions : ::Array(::String), "ReplicationRegions", required: true

    define_shape_methods
  end

  # Output from removing replication regions from a key.
  class RemoveKeyReplicationRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated key metadata after removing the replication regions.
    #
    # This reflects the current state of the key and its updated replication
    # configuration.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  # Represents the replication status information for a key in a replication
  # region for [Multi-Region key
  # replication](https://docs.aws.amazon.com/payment-cryptography/latest/userguide/keys-multi-region-replication.html).
  #
  # This structure contains details about the current state of key
  # replication, including any status messages and operational information
  # about the replication process.
  class ReplicationStatusType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of key replication in this Amazon Web Services
    # Region.
    #
    # This field indicates whether the key replication is in progress,
    # completed successfully, or has encountered an error. Possible values
    # include states such as `SYNCRHONIZED`, `IN_PROGRESS`,
    # `DELETE_IN_PROGRESS`, or `FAILED`. This provides visibility into the
    # replication process for monitoring and troubleshooting purposes.
    member status : (AWS::PaymentCryptography::KeyReplicationState | ::String), "Status", converter: AWS::PaymentCryptography::Converters::KeyReplicationState, required: true

    # A message that provides additional information about the current
    # replication status of the key.
    #
    # This field contains details about any issues or progress updates
    # related to key replication operations. It may include information
    # about replication failures, synchronization status, or other
    # operational details.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the resource that was not found.
    #
    # This field contains the specific resource identifier (such as a key
    # ARN or alias name) that could not be located.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The request was denied due to resource not found.
  #
  # The specified key, alias, or other resource does not exist in your
  # account or region. Verify that the resource identifier is correct and
  # that the resource exists in the expected region.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload
  end

  class RestoreKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key to be restored within Amazon Web Services
    # Payment Cryptography.
    member key_identifier : ::String, "KeyIdentifier", required: true

    define_shape_methods
  end

  class RestoreKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key material of the restored key. The `KeyState` will change to
    # `CREATE_COMPLETE` and value for `DeletePendingTimestamp` gets removed.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  # Parameter information for root public key certificate import.
  class RootCertificatePublicKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The role of the key, the algorithm it supports, and the cryptographic
    # operations allowed with the key. This data is immutable after the root
    # public key is imported.
    member key_attributes : AWS::PaymentCryptography::KeyAttributes, "KeyAttributes", required: true

    # **Required.**
    # Parameter information for root public key certificate import.
    member public_key_certificate : ::String, "PublicKeyCertificate", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This request would cause a service quota to be exceeded.
  #
  # You have reached the maximum number of keys, aliases, or other resources
  # allowed in your account. Review your current usage and consider deleting
  # unused resources or requesting a quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service cannot complete the request.
  #
  # The Amazon Web Services Payment Cryptography service is temporarily
  # unavailable. This is typically a temporary condition - retry your
  # request after a brief delay.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::SessionStatus, SessionStatus,
    {Pending, "PENDING", ""},
    {Approved, "APPROVED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Defines the Algorithm used to generate the certificate signing request
  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::SigningAlgorithmType, SigningAlgorithmType,
    {Sha224, "SHA224", ""},
    {Sha256, "SHA256", ""},
    {Sha384, "SHA384", ""},
    {Sha512, "SHA512", ""},
  )

  class StartKeyUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyArn` of the key.
    member key_identifier : ::String, "KeyIdentifier", required: true

    define_shape_methods
  end

  class StartKeyUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the Amazon Web Services Payment Cryptography key
    # activated for use.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  class StopKeyUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyArn` of the key.
    member key_identifier : ::String, "KeyIdentifier", required: true

    define_shape_methods
  end

  class StopKeyUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key.
    member key : AWS::PaymentCryptography::Key, "Key", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::SymmetricKeyAlgorithm, SymmetricKeyAlgorithm,
    {Tdes2Key, "TDES_2KEY", ""},
    {Tdes3Key, "TDES_3KEY", ""},
    {Aes128, "AES_128", ""},
    {Aes192, "AES_192", ""},
    {Aes256, "AES_256", ""},
    {HmacSha256, "HMAC_SHA256", ""},
    {HmacSha384, "HMAC_SHA384", ""},
    {HmacSha512, "HMAC_SHA512", ""},
    {HmacSha224, "HMAC_SHA224", ""},
  )

  # A structure that contains information about a tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key whose tags are being updated.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # One or more tags. Each tag consists of a tag key and a tag value. The
    # tag value can be an empty (null) string. You can't have more than one
    # tag on an Amazon Web Services Payment Cryptography key with the same
    # tag key. If you specify an existing tag key with a different tag
    # value, Amazon Web Services Payment Cryptography replaces the current
    # tag value with the new one.
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    #
    # To use this parameter, you must have
    # [TagResource](https://docs.aws.amazon.com/payment-cryptography/latest/APIReference/API_TagResource.html)
    # permission in an IAM policy.
    #
    # **Important:**
    #
    # Don't include personal, confidential or sensitive information in this
    # field. This field may be displayed in plaintext in CloudTrail logs and
    # other output.
    member tags : ::Array(AWS::PaymentCryptography::Tag), "Tags", required: true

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

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  #
  # You have exceeded the rate limits for Amazon Web Services Payment
  # Cryptography API calls. Implement exponential backoff and retry logic in
  # your application to handle throttling gracefully.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::Tr34KeyBlockFormat, Tr34KeyBlockFormat,
    {X9Tr342012, "X9_TR34_2012", ""},
  )

  # Parameter information for trusted public key certificate import.
  class TrustedCertificatePublicKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The role of the key, the algorithm it supports, and the cryptographic
    # operations allowed with the key. This data is immutable after a
    # trusted public key is imported.
    member key_attributes : AWS::PaymentCryptography::KeyAttributes, "KeyAttributes", required: true

    # **Required.**
    # Parameter information for trusted public key certificate import.
    member public_key_certificate : ::String, "PublicKeyCertificate", required: true

    # **Required.**
    # The `KeyARN` of the root public key certificate or certificate chain
    # that signs the trusted public key certificate import.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the key whose tags are being removed.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # One or more tag keys. Don't include the tag values.
    #
    # If the Amazon Web Services Payment Cryptography key doesn't have the
    # specified tag key, Amazon Web Services Payment Cryptography doesn't
    # throw an exception or return a response. To confirm that the operation
    # succeeded, use the
    # [ListTagsForResource](https://docs.aws.amazon.com/payment-cryptography/latest/APIReference/API_ListTagsForResource.html)
    # operation.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The alias whose associated key is changing.
    member alias_name : ::String, "AliasName", required: true

    # The `KeyARN` for the key that you are updating or removing from the
    # alias.
    member key_arn : ::String, "KeyArn"

    define_shape_methods
  end

  class UpdateAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The alias name.
    member alias_ : AWS::PaymentCryptography::Alias, "Alias", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to an invalid request error.
  #
  # One or more parameters in your request are invalid. Check the parameter
  # values, formats, and constraints specified in the API documentation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Parameter information for generating a WrappedKeyBlock for key exchange.
  class WrappedKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `KeyARN` of the wrapped key.
    member wrapping_key_arn : ::String, "WrappingKeyArn", required: true

    # **Required.**
    # The key block format of a wrapped key.
    member wrapped_key_material_format : (AWS::PaymentCryptography::WrappedKeyMaterialFormat | ::String), "WrappedKeyMaterialFormat", converter: AWS::PaymentCryptography::Converters::WrappedKeyMaterialFormat, required: true

    # **Required.**
    # Parameter information for generating a wrapped key using TR-31 or
    # TR-34 skey exchange method.
    member key_material : ::String, "KeyMaterial", required: true

    # The key check value (KCV) is used to check if all parties holding a
    # given key have the same key or to detect that a key has changed.
    member key_check_value : ::String, "KeyCheckValue"

    # The algorithm that Amazon Web Services Payment Cryptography uses to
    # calculate the key check value (KCV). It is used to validate the key
    # integrity.
    #
    # For TDES keys, the KCV is computed by encrypting 8 bytes, each with
    # value of zero, with the key to be checked and retaining the 3 highest
    # order bytes of the encrypted result. For AES keys, the KCV is computed
    # using a CMAC algorithm where the input data is 16 bytes of zero and
    # retaining the 3 highest order bytes of the encrypted result. For HMAC
    # keys, the KCV is computed using the hash selected at key creation on a
    # zero-length message, taking the leftmost 3 bytes.
    member key_check_value_algorithm : (AWS::PaymentCryptography::KeyCheckValueAlgorithm | ::String), "KeyCheckValueAlgorithm", converter: AWS::PaymentCryptography::Converters::KeyCheckValueAlgorithm

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wrapping_key_arn="
      @wrapping_key_arn.inspect(io)
      io << ", wrapped_key_material_format="
      @wrapped_key_material_format.inspect(io)
      io << ", key_material="
      io << "[REDACTED]"
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", key_check_value_algorithm="
      @key_check_value_algorithm.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::WrappedKeyMaterialFormat, WrappedKeyMaterialFormat,
    {KeyCryptogram, "KEY_CRYPTOGRAM", ""},
    {Tr31KeyBlock, "TR31_KEY_BLOCK", ""},
    {Tr34KeyBlock, "TR34_KEY_BLOCK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptography::WrappingKeySpec, WrappingKeySpec,
    {RsaOaepSha256, "RSA_OAEP_SHA_256", ""},
    {RsaOaepSha512, "RSA_OAEP_SHA_512", ""},
  )
end
