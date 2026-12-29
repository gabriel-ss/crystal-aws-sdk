require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ACM
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have access required to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The accounts to collect from, selected by account ID, by organizational
  # unit, or both. When Mode is INCLUDE or EXCLUDE, AccountIds or
  # OrganizationalUnitIds must list at least one ID. An empty list counts as
  # absent.
  class AccountScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # How AccountIds and OrganizationalUnitIds are applied.
    member mode : (AWS::ACM::AccountScopeMode | ::String), "Mode", converter: AWS::ACM::Converters::AccountScopeMode, required: true

    # The organizational units to include or exclude.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds"

    # The accounts to include or exclude.
    member account_ids : ::Array(::String), "AccountIds"

    define_shape_methods
  end

  # How the account and organizational unit lists are applied. Values can be
  # added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AccountScopeMode, AccountScopeMode,
    {AllAccounts, "ALL_ACCOUNTS", "Collect from every account in the organization. AccountIds and\nOrganizationalUnitIds must be absent or empty."},
    {Include, "INCLUDE", "Collect only from the listed accounts and organizational units."},
    {Exclude, "EXCLUDE", "Collect from every account except the listed accounts and organizational\nunits."},
  )

  # Which certificates of an ACM certificate a search matches. Values can be
  # added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmCertificateArnMatch, AcmCertificateArnMatch,
    {Current, "CURRENT", "The certificate the ACM certificate holds now."},
    {Any, "ANY", "Every certificate the ACM certificate has held, including the current one\nand ones a renewal or reimport replaced."},
  )

  # An ACM certificate ARN, and which of its certificates to match. An ACM certificate holds one certificate at a time,
  # and a renewal or reimport replaces it.
  # - CURRENT matches the certificate it holds now. This is the one
  #   ListInventoryRelatedResources reports with
  #   AssociationStatus CURRENT.
  # - ANY matches every certificate it has held, including the current one.
  #
  # Both reflect the inventory as of its last update of each certificate. An
  # ARN the inventory has not collected matches nothing.
  class AcmCertificateArnPredicate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the ACM certificate.
    member value : ::String, "Value", required: true

    # **Required.**
    # Which of the ACM certificate's certificates to match.
    member match : (AWS::ACM::AcmCertificateArnMatch | ::String), "Match", converter: AWS::ACM::Converters::AcmCertificateArnMatch, required: true

    define_shape_methods
  end

  # Whether a certificate can be exported. For what each value means, see
  # CertificateExport in the AWS Certificate Manager API Reference. Values
  # can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmCertificateExport, AcmCertificateExport,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Where a certificate's key pair came from. For what each value means, see
  # CertificateKeyPairOrigin in the AWS Certificate Manager API Reference.
  # Values can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmCertificateKeyPairOrigin, AcmCertificateKeyPairOrigin,
    {AwsManaged, "AWS_MANAGED", ""},
    {Acme, "ACME", ""},
    {CustomerProvided, "CUSTOMER_PROVIDED", ""},
  )

  # The service that manages a certificate. For what each value means, see
  # CertificateManagedBy in the AWS Certificate Manager API Reference.
  # Values can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmCertificateManagedBy, AcmCertificateManagedBy,
    {Cloudfront, "CLOUDFRONT", ""},
  )

  # Contains ACM-specific metadata about a certificate.
  class AcmCertificateMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time at which the certificate was requested.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the certificate has been exported.
    member exported : ::Bool, "Exported"

    # The date and time when the certificate was imported. This value exists
    # only when the certificate type is `IMPORTED`.
    member imported_at : ::Time, "ImportedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the certificate is currently in use by an Amazon Web
    # Services service.
    member in_use : ::Bool, "InUse"

    # The time at which the certificate was issued. This value exists only
    # when the certificate type is `AMAZON_ISSUED`.
    member issued_at : ::Time, "IssuedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the certificate is eligible for renewal. At this
    # time, only exported private certificates can be renewed with the
    # RenewCertificate command.
    member renewal_eligibility : (AWS::ACM::RenewalEligibility | ::String), "RenewalEligibility", converter: AWS::ACM::Converters::RenewalEligibility

    # The time at which the certificate was revoked. This value exists only
    # when the certificate status is `REVOKED`.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the certificate.
    #
    # A certificate enters status PENDING_VALIDATION upon being requested,
    # unless it fails for any of the reasons given in the troubleshooting
    # topic [Certificate request
    # fails](https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting-failed.html).
    # ACM makes repeated attempts to validate a certificate for 72 hours and
    # then times out. If a certificate shows status FAILED or
    # VALIDATION_TIMED_OUT, delete the request, correct the issue with [DNS
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/dns-validation.html)
    # or [Email
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/email-validation.html),
    # and try again. If validation succeeds, the certificate enters status
    # ISSUED.
    member status : (AWS::ACM::CertificateStatus | ::String), "Status", converter: AWS::ACM::Converters::CertificateStatus

    # The renewal status of the certificate.
    member renewal_status : (AWS::ACM::RenewalStatus | ::String), "RenewalStatus", converter: AWS::ACM::Converters::RenewalStatus

    # The source of the certificate. For certificates provided by ACM, this
    # value is `AMAZON_ISSUED`. For certificates that you imported with
    # ImportCertificate, this value is `IMPORTED`. ACM does not provide
    # [managed
    # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html)
    # for imported certificates. For more information about the differences
    # between certificates that you import and those that ACM provides, see
    # [Importing
    # Certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *Certificate Manager User Guide*.
    member type_ : (AWS::ACM::CertificateType | ::String), "Type", converter: AWS::ACM::Converters::CertificateType

    # Indicates whether the certificate can be exported.
    member export_option : (AWS::ACM::CertificateExport | ::String), "ExportOption", converter: AWS::ACM::Converters::CertificateExport

    # Identifies the Amazon Web Services service that manages the
    # certificate issued by ACM.
    member managed_by : (AWS::ACM::CertificateManagedBy | ::String), "ManagedBy", converter: AWS::ACM::Converters::CertificateManagedBy

    # Specifies the domain validation method.
    member validation_method : (AWS::ACM::ValidationMethod | ::String), "ValidationMethod", converter: AWS::ACM::Converters::ValidationMethod

    # The origin of the certificate's key pair.
    member certificate_key_pair_origin : (AWS::ACM::CertificateKeyPairOrigin | ::String), "CertificateKeyPairOrigin", converter: AWS::ACM::Converters::CertificateKeyPairOrigin

    # The ARN of the ACME endpoint used to issue the certificate.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The ACME account identifier associated with the certificate.
    member acme_account_id : ::String, "AcmeAccountId"

    # The Extended Key Usage profile of the certificate. This value exists
    # only for Amazon N2 certificates. If `CertificateUsage` was omitted
    # from the request, this value is `CLIENT_AND_SERVER_AUTH`.
    member certificate_usage : (AWS::ACM::CertificateUsage | ::String), "CertificateUsage", converter: AWS::ACM::Converters::CertificateUsage

    # The root hierarchy from which the certificate was issued. This value
    # exists only for Amazon N2 certificates, which have a `Type` of
    # `AMAZON_ISSUED`.
    member root_hierarchy_type : (AWS::ACM::RootHierarchyType | ::String), "RootHierarchyType", converter: AWS::ACM::Converters::RootHierarchyType

    define_shape_methods
  end

  # Filters certificates by ACM metadata.
  module AcmCertificateMetadataFilter
    module Readers
      define_variant_readers(
        {as_status, Variants::Status, (AWS::ACM::CertificateStatus | ::String)},
        {as_renewal_status, Variants::RenewalStatus, (AWS::ACM::RenewalStatus | ::String)},
        {as_type_v, Variants::Type, (AWS::ACM::CertificateType | ::String)},
        {as_in_use, Variants::InUse, ::Bool},
        {as_exported, Variants::Exported, ::Bool},
        {as_export_option, Variants::ExportOption, (AWS::ACM::CertificateExport | ::String)},
        {as_managed_by, Variants::ManagedBy, (AWS::ACM::CertificateManagedBy | ::String)},
        {as_validation_method, Variants::ValidationMethod, (AWS::ACM::ValidationMethod | ::String)},
        {as_certificate_key_pair_origin, Variants::CertificateKeyPairOrigin, (AWS::ACM::CertificateKeyPairOrigin | ::String)},
        {as_acme_endpoint_arn, Variants::AcmeEndpointArn, ::String},
        {as_acme_account_id, Variants::AcmeAccountId, ::String},
        {as_root_hierarchy_type, Variants::RootHierarchyType, (AWS::ACM::RootHierarchyType | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter by certificate status.
      class Status
        getter value : (AWS::ACM::CertificateStatus | ::String)

        def initialize(@value : (AWS::ACM::CertificateStatus | ::String))
        end

        include Readers
        override_variant_reader(as_status, (AWS::ACM::CertificateStatus | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::CertificateStatus.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::CertificateStatus.to_json(value, json)
        end
      end

      # Filter by certificate renewal status.
      class RenewalStatus
        getter value : (AWS::ACM::RenewalStatus | ::String)

        def initialize(@value : (AWS::ACM::RenewalStatus | ::String))
        end

        include Readers
        override_variant_reader(as_renewal_status, (AWS::ACM::RenewalStatus | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::RenewalStatus.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::RenewalStatus.to_json(value, json)
        end
      end

      # Filter by certificate type.
      class Type
        getter value : (AWS::ACM::CertificateType | ::String)

        def initialize(@value : (AWS::ACM::CertificateType | ::String))
        end

        include Readers
        override_variant_reader(as_type_v, (AWS::ACM::CertificateType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::CertificateType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::CertificateType.to_json(value, json)
        end
      end

      # Filter by whether the certificate is in use.
      class InUse
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_in_use, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by whether the certificate has been exported.
      class Exported
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_exported, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by certificate export option.
      class ExportOption
        getter value : (AWS::ACM::CertificateExport | ::String)

        def initialize(@value : (AWS::ACM::CertificateExport | ::String))
        end

        include Readers
        override_variant_reader(as_export_option, (AWS::ACM::CertificateExport | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::CertificateExport.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::CertificateExport.to_json(value, json)
        end
      end

      # Filter by the entity that manages the certificate.
      class ManagedBy
        getter value : (AWS::ACM::CertificateManagedBy | ::String)

        def initialize(@value : (AWS::ACM::CertificateManagedBy | ::String))
        end

        include Readers
        override_variant_reader(as_managed_by, (AWS::ACM::CertificateManagedBy | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::CertificateManagedBy.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::CertificateManagedBy.to_json(value, json)
        end
      end

      # Filter by validation method.
      class ValidationMethod
        getter value : (AWS::ACM::ValidationMethod | ::String)

        def initialize(@value : (AWS::ACM::ValidationMethod | ::String))
        end

        include Readers
        override_variant_reader(as_validation_method, (AWS::ACM::ValidationMethod | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::ValidationMethod.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::ValidationMethod.to_json(value, json)
        end
      end

      # Filter by certificate key pair origin.
      class CertificateKeyPairOrigin
        getter value : (AWS::ACM::CertificateKeyPairOrigin | ::String)

        def initialize(@value : (AWS::ACM::CertificateKeyPairOrigin | ::String))
        end

        include Readers
        override_variant_reader(as_certificate_key_pair_origin, (AWS::ACM::CertificateKeyPairOrigin | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::CertificateKeyPairOrigin.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::CertificateKeyPairOrigin.to_json(value, json)
        end
      end

      # Filter by ACME endpoint ARN.
      class AcmeEndpointArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_acme_endpoint_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by ACME account identifier.
      class AcmeAccountId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_acme_account_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by root hierarchy type. Specify `N2_AMAZON_MANAGED` or
      # `N2_SFG2_AMAZON_MANAGED` to return Amazon N2 certificates.
      class RootHierarchyType
        getter value : (AWS::ACM::RootHierarchyType | ::String)

        def initialize(@value : (AWS::ACM::RootHierarchyType | ::String))
        end

        include Readers
        override_variant_reader(as_root_hierarchy_type, (AWS::ACM::RootHierarchyType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::RootHierarchyType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::RootHierarchyType.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Status | Variants::RenewalStatus | Variants::Type | Variants::InUse | Variants::Exported | Variants::ExportOption | Variants::ManagedBy | Variants::ValidationMethod | Variants::CertificateKeyPairOrigin | Variants::AcmeEndpointArn | Variants::AcmeAccountId | Variants::RootHierarchyType | Unknown

    define_variant_factories(
      {status, Status, (AWS::ACM::CertificateStatus | ::String)},
      {renewal_status, RenewalStatus, (AWS::ACM::RenewalStatus | ::String)},
      {type_v, Type, (AWS::ACM::CertificateType | ::String)},
      {in_use, InUse, ::Bool},
      {exported, Exported, ::Bool},
      {export_option, ExportOption, (AWS::ACM::CertificateExport | ::String)},
      {managed_by, ManagedBy, (AWS::ACM::CertificateManagedBy | ::String)},
      {validation_method, ValidationMethod, (AWS::ACM::ValidationMethod | ::String)},
      {certificate_key_pair_origin, CertificateKeyPairOrigin, (AWS::ACM::CertificateKeyPairOrigin | ::String)},
      {acme_endpoint_arn, AcmeEndpointArn, ::String},
      {acme_account_id, AcmeAccountId, ::String},
      {root_hierarchy_type, RootHierarchyType, (AWS::ACM::RootHierarchyType | ::String)},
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
                 when "Status"                   then Variants::Status.new(pull)
                 when "RenewalStatus"            then Variants::RenewalStatus.new(pull)
                 when "Type"                     then Variants::Type.new(pull)
                 when "InUse"                    then Variants::InUse.new(pull)
                 when "Exported"                 then Variants::Exported.new(pull)
                 when "ExportOption"             then Variants::ExportOption.new(pull)
                 when "ManagedBy"                then Variants::ManagedBy.new(pull)
                 when "ValidationMethod"         then Variants::ValidationMethod.new(pull)
                 when "CertificateKeyPairOrigin" then Variants::CertificateKeyPairOrigin.new(pull)
                 when "AcmeEndpointArn"          then Variants::AcmeEndpointArn.new(pull)
                 when "AcmeAccountId"            then Variants::AcmeAccountId.new(pull)
                 when "RootHierarchyType"        then Variants::RootHierarchyType.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AcmCertificateMetadataFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AcmCertificateMetadataFilter",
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
              in Variants::Status                   then "Status"
              in Variants::RenewalStatus            then "RenewalStatus"
              in Variants::Type                     then "Type"
              in Variants::InUse                    then "InUse"
              in Variants::Exported                 then "Exported"
              in Variants::ExportOption             then "ExportOption"
              in Variants::ManagedBy                then "ManagedBy"
              in Variants::ValidationMethod         then "ValidationMethod"
              in Variants::CertificateKeyPairOrigin then "CertificateKeyPairOrigin"
              in Variants::AcmeEndpointArn          then "AcmeEndpointArn"
              in Variants::AcmeAccountId            then "AcmeAccountId"
              in Variants::RootHierarchyType        then "RootHierarchyType"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::AcmCertificateMetadataFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::AcmCertificateMetadataFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::AcmCertificateMetadataFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::AcmCertificateMetadataFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::AcmCertificateMetadataFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # The certificate options a member operation can set: the Export and
  # ValidationMethod options of the ACM CertificateOptions type. The ACM
  # certificate transparency logging preference is not included. For
  # details, see CertificateOptions in the AWS Certificate Manager API
  # Reference.
  class AcmCertificateOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the certificate can be exported. ACM decides whether this
    # value can change. For details, see CertificateOptions in the AWS
    # Certificate Manager API Reference.
    member export : (AWS::ACM::AcmCertificateExport | ::String), "Export", converter: AWS::ACM::Converters::AcmCertificateExport

    # How ACM validates that the certificate's owner controls its domains.
    member validation_method : (AWS::ACM::AcmValidationMethod | ::String), "ValidationMethod", converter: AWS::ACM::Converters::AcmValidationMethod

    define_shape_methods
  end

  # Where an AWS Certificate Manager (ACM) certificate is in its lifecycle.
  # For what each value means, see CertificateStatus in the AWS Certificate
  # Manager API Reference. Values can be added; clients must accept values
  # they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmCertificateStatus, AcmCertificateStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Issued, "ISSUED", ""},
    {Inactive, "INACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {ValidationTimedOut, "VALIDATION_TIMED_OUT", ""},
    {Revoked, "REVOKED", ""},
    {Failed, "FAILED", ""},
  )

  # How AWS Certificate Manager (ACM) holds a certificate. For what each
  # value means, see CertificateType in the AWS Certificate Manager API
  # Reference. Values can be added; clients must accept values they do not
  # know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmCertificateType, AcmCertificateType,
    {Imported, "IMPORTED", ""},
    {AmazonIssued, "AMAZON_ISSUED", ""},
    {Private, "PRIVATE", ""},
  )

  # Why an AWS Certificate Manager (ACM) renewal failed, as ACM reports it
  # in RenewalSummary.RenewalStatusReason. For what each value means, see
  # FailureReason in the AWS Certificate Manager API Reference. Values can
  # be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmFailureReason, AcmFailureReason,
    {NoAvailableContacts, "NO_AVAILABLE_CONTACTS", ""},
    {AdditionalVerificationRequired, "ADDITIONAL_VERIFICATION_REQUIRED", ""},
    {DomainNotAllowed, "DOMAIN_NOT_ALLOWED", ""},
    {InvalidPublicDomain, "INVALID_PUBLIC_DOMAIN", ""},
    {DomainValidationDenied, "DOMAIN_VALIDATION_DENIED", ""},
    {CaaError, "CAA_ERROR", ""},
    {PcaLimitExceeded, "PCA_LIMIT_EXCEEDED", ""},
    {PcaInvalidArn, "PCA_INVALID_ARN", ""},
    {PcaInvalidState, "PCA_INVALID_STATE", ""},
    {PcaRequestFailed, "PCA_REQUEST_FAILED", ""},
    {PcaNameConstraintsValidation, "PCA_NAME_CONSTRAINTS_VALIDATION", ""},
    {PcaResourceNotFound, "PCA_RESOURCE_NOT_FOUND", ""},
    {PcaInvalidArgs, "PCA_INVALID_ARGS", ""},
    {PcaInvalidDuration, "PCA_INVALID_DURATION", ""},
    {PcaAccessDenied, "PCA_ACCESS_DENIED", ""},
    {SlrNotFound, "SLR_NOT_FOUND", ""},
    {Other, "OTHER", ""},
  )

  # What DescribeCertificate in AWS Certificate Manager (ACM) reported for
  # an ACM certificate when the inventory read it. Members keep the names
  # ACM uses in CertificateDetail. A member is absent when ACM did not
  # report it in that read.
  #
  # Three members are named UpdatedAt. This structure's UpdatedAt is when
  # the inventory read it. RenewalSummary.UpdatedAt and
  # UpdateSummary.UpdatedAt are the times ACM reports for the renewal and
  # the update.
  class AcmMetadataCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When the inventory last read this from ACM, in UTC. This is the
    # inventory's time, not a time ACM reports. The UpdatedAt members of
    # RenewalSummary and UpdateSummary are times ACM reports.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # ACM DomainName: the certificate's primary domain name.
    member domain_name : ::String, "DomainName"

    # ACM Serial: the serial number of the certificate the ACM certificate
    # holds.
    member serial : ::String, "Serial"

    # ACM NotAfter: the end of the validity period of the certificate the
    # ACM certificate holds.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter

    # ACM Status: where the certificate is in its lifecycle. Some values
    # might never appear here, because the inventory records only the
    # certificates it tracks.
    member status : (AWS::ACM::AcmCertificateStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmCertificateStatus

    # ACM Type: how ACM holds the certificate.
    member type_ : (AWS::ACM::AcmCertificateType | ::String), "Type", converter: AWS::ACM::Converters::AcmCertificateType

    # The number of AWS resources in the InUseBy list in ACM for this
    # certificate, when the inventory last read it (see UpdatedAt). For the
    # resources the inventory observed, use ListInventoryUsages. The two can
    # differ.
    member in_use_by_count : ::Int64, "InUseByCount"

    # ACM RenewalEligibility: whether ACM can renew the certificate.
    member renewal_eligibility : (AWS::ACM::AcmRenewalEligibility | ::String), "RenewalEligibility", converter: AWS::ACM::Converters::AcmRenewalEligibility

    # ACM RenewalSummary, without its domain validation details. Present
    # only when ACM reports a renewal.
    member renewal_summary : AWS::ACM::AcmRenewalSummary, "RenewalSummary"

    # ACM Options: the export and validation options.
    member options : AWS::ACM::AcmMetadataCertificateOptions, "Options"

    # ACM UpdateSummary, without its domain validation details. It is the
    # last requested change to the certificate, such as a new validation
    # method. Present only when ACM reports one.
    member update_summary : AWS::ACM::AcmUpdateSummary, "UpdateSummary"

    # ACM CertificateKeyPairOrigin: where the certificate's key pair came
    # from.
    member certificate_key_pair_origin : (AWS::ACM::AcmCertificateKeyPairOrigin | ::String), "CertificateKeyPairOrigin", converter: AWS::ACM::Converters::AcmCertificateKeyPairOrigin

    # ACM ManagedBy: the service that manages the certificate. Absent when
    # no service manages it.
    member managed_by : (AWS::ACM::AcmCertificateManagedBy | ::String), "ManagedBy", converter: AWS::ACM::Converters::AcmCertificateManagedBy

    # ACM CreatedAt: when the certificate was requested from ACM. Absent
    # when ACM did not return it.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # ACM IssuedAt: when ACM issued the certificate. Present only when Type
    # is AMAZON_ISSUED.
    member issued_at : ::Time, "IssuedAt", converter: AWS::JSON::EpochSecondsConverter

    # ACM ImportedAt: when the certificate was imported. Present only when
    # Type is IMPORTED.
    member imported_at : ::Time, "ImportedAt", converter: AWS::JSON::EpochSecondsConverter

    # ACM RevokedAt: when the certificate was revoked. Present only when
    # Status is REVOKED.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # ACM RevocationReason. Present only when Status is REVOKED.
    member revocation_reason : (AWS::ACM::AcmMetadataRevocationReason | ::String), "RevocationReason", converter: AWS::ACM::Converters::AcmMetadataRevocationReason

    # ACM CertificateAuthorityArn: the AWS Private Certificate Authority
    # (AWS Private CA) certificate authority that issued the certificate.
    # Present only when Type is PRIVATE.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # The ACME endpoint ARN the certificate was issued through, when ACM
    # issued it through ACME. Absent otherwise.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The ACME account that requested the certificate, when ACM issued it
    # through ACME. Absent otherwise.
    member acme_account_id : ::String, "AcmeAccountId"

    define_shape_methods
  end

  # Whether a certificate can be exported. For what each value means, see
  # CertificateExport in the AWS Certificate Manager API Reference. Values
  # can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmMetadataCertificateExport, AcmMetadataCertificateExport,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # ACM Options: the certificate's export and validation options.
  class AcmMetadataCertificateOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ACM Export: whether the certificate can be exported.
    member export : (AWS::ACM::AcmMetadataCertificateExport | ::String), "Export", converter: AWS::ACM::Converters::AcmMetadataCertificateExport

    # ACM ValidationMethod: how domain ownership is validated.
    member validation_method : (AWS::ACM::AcmMetadataValidationMethod | ::String), "ValidationMethod", converter: AWS::ACM::Converters::AcmMetadataValidationMethod

    define_shape_methods
  end

  # Why a certificate was revoked. For what each value means, see
  # RevocationReason in the AWS Certificate Manager API Reference. Values
  # can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmMetadataRevocationReason, AcmMetadataRevocationReason,
    {Unspecified, "UNSPECIFIED", ""},
    {KeyCompromise, "KEY_COMPROMISE", ""},
    {CaCompromise, "CA_COMPROMISE", ""},
    {AffiliationChanged, "AFFILIATION_CHANGED", ""},
    {Superceded, "SUPERCEDED", ""},
    {Superseded, "SUPERSEDED", ""},
    {CessationOfOperation, "CESSATION_OF_OPERATION", ""},
    {CertificateHold, "CERTIFICATE_HOLD", ""},
    {RemoveFromCrl, "REMOVE_FROM_CRL", ""},
    {PrivilegeWithdrawn, "PRIVILEGE_WITHDRAWN", ""},
    {AACompromise, "A_A_COMPROMISE", ""},
  )

  # How AWS Certificate Manager (ACM) validates domain ownership. For what
  # each value means, see ValidationMethod in the AWS Certificate Manager
  # API Reference. Values can be added; clients must accept values they do
  # not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmMetadataValidationMethod, AcmMetadataValidationMethod,
    {Email, "EMAIL", ""},
    {Dns, "DNS", ""},
    {Http, "HTTP", ""},
  )

  # Whether AWS Certificate Manager (ACM) can renew a certificate. For what
  # each value means, see RenewalEligibility in the AWS Certificate Manager
  # API Reference. Values can be added; clients must accept values they do
  # not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmRenewalEligibility, AcmRenewalEligibility,
    {Eligible, "ELIGIBLE", ""},
    {Ineligible, "INELIGIBLE", ""},
  )

  # Where an AWS Certificate Manager (ACM) renewal is. For what each value
  # means, see RenewalStatus in the AWS Certificate Manager API Reference.
  # Values can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmRenewalStatus, AcmRenewalStatus,
    {PendingAutoRenewal, "PENDING_AUTO_RENEWAL", ""},
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # ACM RenewalSummary, without its domain validation details.
  class AcmRenewalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ACM RenewalStatus: where the renewal is.
    member renewal_status : (AWS::ACM::AcmRenewalStatus | ::String), "RenewalStatus", converter: AWS::ACM::Converters::AcmRenewalStatus, required: true

    # **Required.**
    # ACM UpdatedAt: when the renewal status last changed, as ACM reports
    # it. This is the time ACM reports, not when the inventory read it.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # ACM RenewalStatusReason: why the renewal failed. Present only when ACM
    # reports one.
    member renewal_status_reason : (AWS::ACM::AcmFailureReason | ::String), "RenewalStatusReason", converter: AWS::ACM::Converters::AcmFailureReason

    define_shape_methods
  end

  # Why a certificate is revoked. For what each value means, see
  # RevocationReason in the AWS Certificate Manager API Reference. Values
  # can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmRevocationReason, AcmRevocationReason,
    {Unspecified, "UNSPECIFIED", ""},
    {KeyCompromise, "KEY_COMPROMISE", ""},
    {CaCompromise, "CA_COMPROMISE", ""},
    {AffiliationChanged, "AFFILIATION_CHANGED", ""},
    {Superceded, "SUPERCEDED", ""},
    {Superseded, "SUPERSEDED", ""},
    {CessationOfOperation, "CESSATION_OF_OPERATION", ""},
    {CertificateHold, "CERTIFICATE_HOLD", ""},
    {RemoveFromCrl, "REMOVE_FROM_CRL", ""},
    {PrivilegeWithdrawn, "PRIVILEGE_WITHDRAWN", ""},
    {AACompromise, "A_A_COMPROMISE", ""},
  )

  # Where an AWS Certificate Manager (ACM) update is. For what each value
  # means, see UpdateStatus in the AWS Certificate Manager API Reference.
  # Values can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmUpdateStatus, AcmUpdateStatus,
    {PendingDomainValidation, "PENDING_DOMAIN_VALIDATION", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # ACM UpdateSummary, without its domain validation details.
  class AcmUpdateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ACM Status: where the update is.
    member status : (AWS::ACM::AcmUpdateStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmUpdateStatus

    # ACM Type: what the update changes.
    member type_ : (AWS::ACM::AcmUpdateType | ::String), "Type", converter: AWS::ACM::Converters::AcmUpdateType

    # ACM RequestedAt: when the update was requested.
    member requested_at : ::Time, "RequestedAt", converter: AWS::JSON::EpochSecondsConverter

    # ACM UpdatedAt: when the update's status last changed, as ACM reports
    # it. This is the time ACM reports, not when the inventory read it.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # What an AWS Certificate Manager (ACM) update changes. For what each
  # value means, see UpdateType in the AWS Certificate Manager API
  # Reference. Values can be added; clients must accept values they do not
  # know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmUpdateType, AcmUpdateType,
    {DomainValidationMethod, "DOMAIN_VALIDATION_METHOD", ""},
  )

  # How AWS Certificate Manager (ACM) validates domain ownership. For what
  # each value means, see ValidationMethod in the AWS Certificate Manager
  # API Reference. Values can be added; clients must accept values they do
  # not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmValidationMethod, AcmValidationMethod,
    {Email, "EMAIL", ""},
    {Dns, "DNS", ""},
    {Http, "HTTP", ""},
  )

  # Contains detailed information about an ACME account.
  class AcmeAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the ACME account.
    member account_url : ::String, "AccountUrl"

    # The thumbprint of the public key associated with the ACME account.
    member public_key_thumbprint : ::String, "PublicKeyThumbprint"

    # The status of the ACME account.
    member status : (AWS::ACM::AcmeAccountStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmeAccountStatus

    # The time at which the ACME account was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the external account binding
    # associated with this ACME account.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn"

    # The contact information for the ACME account.
    member contacts : ::Array(::String), "Contacts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_url="
      @account_url.inspect(io)
      io << ", public_key_thumbprint="
      @public_key_thumbprint.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", acme_external_account_binding_arn="
      @acme_external_account_binding_arn.inspect(io)
      io << ", contacts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmeAccountStatus, AcmeAccountStatus,
    {Valid, "VALID", ""},
    {Deactivated, "DEACTIVATED", ""},
    {Revoked, "REVOKED", ""},
  )

  # Contains summary information about an ACME account.
  class AcmeAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the ACME account.
    member account_url : ::String, "AccountUrl"

    # The thumbprint of the public key associated with the ACME account.
    member public_key_thumbprint : ::String, "PublicKeyThumbprint"

    # The status of the ACME account.
    member status : (AWS::ACM::AcmeAccountStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmeAccountStatus

    # The time at which the ACME account was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the external account binding
    # associated with this ACME account.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn"

    # The contact information for the ACME account.
    member contacts : ::Array(::String), "Contacts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_url="
      @account_url.inspect(io)
      io << ", public_key_thumbprint="
      @public_key_thumbprint.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", acme_external_account_binding_arn="
      @acme_external_account_binding_arn.inspect(io)
      io << ", contacts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmeAuthorizationBehavior, AcmeAuthorizationBehavior,
    {PreApproved, "PRE_APPROVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmeContact, AcmeContact,
    {Required, "REQUIRED", ""},
    {NotRequired, "NOT_REQUIRED", ""},
  )

  # Contains detailed information about an ACME domain validation.
  class AcmeDomainValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the ACME domain validation.
    member acme_domain_validation_arn : ::String, "AcmeDomainValidationArn"

    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The domain name being validated.
    member domain_name : ::String, "DomainName"

    # The type of prevalidation used.
    member prevalidation_type : (AWS::ACM::PrevalidationType | ::String), "PrevalidationType", converter: AWS::ACM::Converters::PrevalidationType

    # Details about the prevalidation configuration.
    member prevalidation_details : AWS::ACM::PrevalidationDetails::Type, "PrevalidationDetails", converter: AWS::ACM::PrevalidationDetails

    # The status of the domain validation.
    member status : (AWS::ACM::AcmeDomainValidationStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmeDomainValidationStatus

    # Details about the failure, if the validation failed.
    member failure_details : AWS::ACM::FailureDetails, "FailureDetails"

    # The time at which the domain validation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the domain validation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmeDomainValidationFailureReason, AcmeDomainValidationFailureReason,
    {AccessDenied, "ACCESS_DENIED", ""},
    {DomainMismatch, "DOMAIN_MISMATCH", ""},
    {DomainNotAllowed, "DOMAIN_NOT_ALLOWED", ""},
    {EndpointNotActive, "ENDPOINT_NOT_ACTIVE", ""},
    {HostedZoneNotFound, "HOSTED_ZONE_NOT_FOUND", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {InvalidChangeBatch, "INVALID_CHANGE_BATCH", ""},
    {InvalidPublicDomain, "INVALID_PUBLIC_DOMAIN", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmeDomainValidationStatus, AcmeDomainValidationStatus,
    {Validating, "VALIDATING", ""},
    {Valid, "VALID", ""},
    {Invalid, "INVALID", ""},
    {Deleting, "DELETING", ""},
  )

  # Contains summary information about an ACME domain validation.
  class AcmeDomainValidationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the ACME domain validation.
    member acme_domain_validation_arn : ::String, "AcmeDomainValidationArn"

    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The domain name being validated.
    member domain_name : ::String, "DomainName"

    # The type of prevalidation used.
    member prevalidation_type : (AWS::ACM::PrevalidationType | ::String), "PrevalidationType", converter: AWS::ACM::Converters::PrevalidationType

    # Details about the prevalidation configuration.
    member prevalidation_details : AWS::ACM::PrevalidationDetails::Type, "PrevalidationDetails", converter: AWS::ACM::PrevalidationDetails

    # The status of the domain validation.
    member status : (AWS::ACM::AcmeDomainValidationStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmeDomainValidationStatus

    # Details about the failure, if the validation failed.
    member failure_details : AWS::ACM::FailureDetails, "FailureDetails"

    # The time at which the domain validation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the domain validation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains detailed information about an ACME endpoint.
  class AcmeEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The URL of the ACME endpoint.
    member endpoint_url : ::String, "EndpointUrl"

    # The status of the ACME endpoint.
    member status : (AWS::ACM::AcmeEndpointStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmeEndpointStatus

    # The reason the ACME endpoint failed, if applicable.
    member failure_reason : ::String, "FailureReason"

    # The authorization behavior of the ACME endpoint.
    member authorization_behavior : (AWS::ACM::AcmeAuthorizationBehavior | ::String), "AuthorizationBehavior", converter: AWS::ACM::Converters::AcmeAuthorizationBehavior

    # Whether ACME clients must provide contact information during account
    # registration.
    member contact : (AWS::ACM::AcmeContact | ::String), "Contact", converter: AWS::ACM::Converters::AcmeContact

    # The certificate authority configuration for the ACME endpoint.
    member certificate_authority : AWS::ACM::CertificateAuthority::Type, "CertificateAuthority", converter: AWS::ACM::CertificateAuthority

    # Tags applied to certificates issued through this ACME endpoint.
    member certificate_tags : ::Array(AWS::ACM::Tag), "CertificateTags"

    # The time at which the ACME endpoint was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the ACME endpoint was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::AcmeEndpointStatus, AcmeEndpointStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains summary information about an ACME endpoint.
  class AcmeEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The URL of the ACME endpoint.
    member endpoint_url : ::String, "EndpointUrl"

    # The status of the ACME endpoint.
    member status : (AWS::ACM::AcmeEndpointStatus | ::String), "Status", converter: AWS::ACM::Converters::AcmeEndpointStatus

    # The reason the ACME endpoint failed, if applicable.
    member failure_reason : ::String, "FailureReason"

    # The authorization behavior of the ACME endpoint.
    member authorization_behavior : (AWS::ACM::AcmeAuthorizationBehavior | ::String), "AuthorizationBehavior", converter: AWS::ACM::Converters::AcmeAuthorizationBehavior

    # Whether ACME clients must provide contact information during account
    # registration.
    member contact : (AWS::ACM::AcmeContact | ::String), "Contact", converter: AWS::ACM::Converters::AcmeContact

    # The certificate authority configuration for the ACME endpoint.
    member certificate_authority : AWS::ACM::CertificateAuthority::Type, "CertificateAuthority", converter: AWS::ACM::CertificateAuthority

    # Tags applied to certificates issued through this ACME endpoint.
    member certificate_tags : ::Array(AWS::ACM::Tag), "CertificateTags"

    # The time at which the ACME endpoint was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the ACME endpoint was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains detailed information about an ACME external account binding.
  class AcmeExternalAccountBinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the ACME external account binding.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn"

    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # external account binding.
    member role_arn : ::String, "RoleArn"

    # The time at which the external account binding expires.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was revoked.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was last used.
    member last_used_at : ::Time, "LastUsedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains summary information about an ACME external account binding.
  class AcmeExternalAccountBindingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the ACME external account binding.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn"

    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # external account binding.
    member role_arn : ::String, "RoleArn"

    # The time at which the external account binding expires.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was revoked.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was last used.
    member last_used_at : ::Time, "LastUsedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the external account binding was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class AddTagsToCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String that contains the ARN of the ACM certificate to which the tag
    # is to be applied. This must be of the form:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # The key-value pair that defines the tag. The tag value is optional.
    member tags : ::Array(AWS::ACM::Tag), "Tags", required: true

    define_shape_methods
  end

  # What a provider reported about a certificate it keeps renewed.
  class AgentAutomationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ACM certificate ARN the provider keeps renewed.
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  # What a provider's discovery scan observed about a served certificate.
  class AgentDiscoveryDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The TCP or UDP port the certificate was observed on.
    member port : ::Int32, "Port", required: true

    # The Server Name Indication (SNI) server name the certificate was
    # served for, when the provider reported one.
    member server_name : ::String, "ServerName"

    define_shape_methods
  end

  # Detail about a usage that a provider reported. Exactly one member is set.
  module AgentUsageDetail
    module Readers
      define_variant_readers(
        {as_discovery, Variants::Discovery, AWS::ACM::AgentDiscoveryDetail},
        {as_automation, Variants::Automation, AWS::ACM::AgentAutomationDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A usage the provider observed while it scanned a host for served
      # certificates.
      class Discovery
        getter value : AWS::ACM::AgentDiscoveryDetail

        def initialize(@value : AWS::ACM::AgentDiscoveryDetail)
        end

        include Readers
        override_variant_reader(as_discovery, AWS::ACM::AgentDiscoveryDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::AgentDiscoveryDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A usage the provider reported while it renewed one configured
      # certificate.
      class Automation
        getter value : AWS::ACM::AgentAutomationDetail

        def initialize(@value : AWS::ACM::AgentAutomationDetail)
        end

        include Readers
        override_variant_reader(as_automation, AWS::ACM::AgentAutomationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::AgentAutomationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Discovery | Variants::Automation | Unknown

    define_variant_factories(
      {discovery, Discovery, AWS::ACM::AgentDiscoveryDetail},
      {automation, Automation, AWS::ACM::AgentAutomationDetail},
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
                 when "Discovery"  then Variants::Discovery.new(pull)
                 when "Automation" then Variants::Automation.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgentUsageDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgentUsageDetail",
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
              in Variants::Discovery  then "Discovery"
              in Variants::Automation then "Automation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::AgentUsageDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::AgentUsageDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::AgentUsageDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::AgentUsageDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::AgentUsageDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines the certificate authority to use for an ACME endpoint.
  module CertificateAuthority
    module Readers
      define_variant_readers(
        {as_public_certificate_authority, Variants::PublicCertificateAuthority, AWS::ACM::PublicCertificateAuthority},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for using a public certificate authority.
      class PublicCertificateAuthority
        getter value : AWS::ACM::PublicCertificateAuthority

        def initialize(@value : AWS::ACM::PublicCertificateAuthority)
        end

        include Readers
        override_variant_reader(as_public_certificate_authority, AWS::ACM::PublicCertificateAuthority)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::PublicCertificateAuthority.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PublicCertificateAuthority | Unknown

    define_variant_factories(
      {public_certificate_authority, PublicCertificateAuthority, AWS::ACM::PublicCertificateAuthority},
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
                 when "PublicCertificateAuthority" then Variants::PublicCertificateAuthority.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CertificateAuthority",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CertificateAuthority",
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
              in Variants::PublicCertificateAuthority then "PublicCertificateAuthority"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::CertificateAuthority::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::CertificateAuthority.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::CertificateAuthority.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::CertificateAuthority.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::CertificateAuthority.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains metadata about an ACM certificate. This structure is returned
  # in the response to a DescribeCertificate request.
  class CertificateDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the certificate. For more
    # information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member certificate_arn : ::String, "CertificateArn"

    # The fully qualified domain name for the certificate, such as
    # www.example.com or example.com.
    member domain_name : ::String, "DomainName"

    # One or more domain names (subject alternative names) included in the
    # certificate. This list contains the domain names that are bound to the
    # public key that is contained in the certificate. The subject
    # alternative names include the canonical domain name (CN) of the
    # certificate and additional domain names that can be used to connect to
    # the website.
    member subject_alternative_names : ::Array(::String), "SubjectAlternativeNames"

    # Identifies the Amazon Web Services service that manages the
    # certificate issued by ACM.
    member managed_by : (AWS::ACM::CertificateManagedBy | ::String), "ManagedBy", converter: AWS::ACM::Converters::CertificateManagedBy

    # Contains information about the initial validation of each domain name
    # that occurs as a result of the RequestCertificate request. This field
    # exists only when the certificate type is `AMAZON_ISSUED`.
    member domain_validation_options : ::Array(AWS::ACM::DomainValidation), "DomainValidationOptions"

    # The serial number of the certificate.
    member serial : ::String, "Serial"

    # The name of the entity that is associated with the public key
    # contained in the certificate.
    member subject : ::String, "Subject"

    # The name of the certificate authority that issued and signed the
    # certificate.
    member issuer : ::String, "Issuer"

    # The time at which the certificate was requested.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the certificate was issued. This value exists only
    # when the certificate type is `AMAZON_ISSUED`.
    member issued_at : ::Time, "IssuedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the certificate was imported. This value exists
    # only when the certificate type is `IMPORTED`.
    member imported_at : ::Time, "ImportedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the certificate.
    #
    # A certificate enters status PENDING_VALIDATION upon being requested,
    # unless it fails for any of the reasons given in the troubleshooting
    # topic [Certificate request
    # fails](https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting-failed.html).
    # ACM makes repeated attempts to validate a certificate for 72 hours and
    # then times out. If a certificate shows status FAILED or
    # VALIDATION_TIMED_OUT, delete the request, correct the issue with [DNS
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/dns-validation.html)
    # or [Email
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/email-validation.html),
    # and try again. If validation succeeds, the certificate enters status
    # ISSUED.
    member status : (AWS::ACM::CertificateStatus | ::String), "Status", converter: AWS::ACM::Converters::CertificateStatus

    # The time at which the certificate was revoked. This value exists only
    # when the certificate status is `REVOKED`.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason the certificate was revoked. This value exists only when
    # the certificate status is `REVOKED`.
    member revocation_reason : (AWS::ACM::RevocationReason | ::String), "RevocationReason", converter: AWS::ACM::Converters::RevocationReason

    # The time before which the certificate is not valid.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter

    # The time after which the certificate is not valid.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter

    # The algorithm that was used to generate the public-private key pair.
    member key_algorithm : (AWS::ACM::KeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::ACM::Converters::KeyAlgorithm

    # The algorithm that was used to sign the certificate.
    member signature_algorithm : ::String, "SignatureAlgorithm"

    # A list of ARNs for the Amazon Web Services resources that are using
    # the certificate. A certificate can be used by multiple Amazon Web
    # Services resources.
    member in_use_by : ::Array(::String), "InUseBy"

    # The reason the certificate request failed. This value exists only when
    # the certificate status is `FAILED`. For more information, see
    # [Certificate Request
    # Failed](https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting.html#troubleshooting-failed)
    # in the *Certificate Manager User Guide*.
    member failure_reason : (AWS::ACM::FailureReason | ::String), "FailureReason", converter: AWS::ACM::Converters::FailureReason

    # The source of the certificate. For certificates provided by ACM, this
    # value is `AMAZON_ISSUED`. For certificates that you imported with
    # ImportCertificate, this value is `IMPORTED`. ACM does not provide
    # [managed
    # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html)
    # for imported certificates. For more information about the differences
    # between certificates that you import and those that ACM provides, see
    # [Importing
    # Certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *Certificate Manager User Guide*.
    member type_ : (AWS::ACM::CertificateType | ::String), "Type", converter: AWS::ACM::Converters::CertificateType

    # Contains information about the status of ACM's [managed
    # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html)
    # for the certificate. This field exists only when the certificate type
    # is `AMAZON_ISSUED`.
    member renewal_summary : AWS::ACM::RenewalSummary, "RenewalSummary"

    # A list of Key Usage X.509 v3 extension objects. Each object is a
    # string value that identifies the purpose of the public key contained
    # in the certificate. Possible extension values include
    # DIGITAL_SIGNATURE, KEY_ENCHIPHERMENT, NON_REPUDIATION, and more.
    member key_usages : ::Array(AWS::ACM::KeyUsage), "KeyUsages"

    # Contains a list of Extended Key Usage X.509 v3 extension objects. Each
    # object specifies a purpose for which the certificate public key can be
    # used and consists of a name and an object identifier (OID).
    member extended_key_usages : ::Array(AWS::ACM::ExtendedKeyUsage), "ExtendedKeyUsages"

    # The Amazon Resource Name (ARN) of the private certificate authority
    # (CA) that issued the certificate. This has the following format:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # Specifies whether the certificate is eligible for renewal. At this
    # time, only exported private certificates can be renewed with the
    # RenewCertificate command.
    member renewal_eligibility : (AWS::ACM::RenewalEligibility | ::String), "RenewalEligibility", converter: AWS::ACM::Converters::RenewalEligibility

    # Contains the certificate options. Certificate transparency logging
    # opt-out is no longer available. ACM records all public certificates
    # other than Amazon N2 certificates in a certificate transparency log.
    member options : AWS::ACM::CertificateOptions, "Options"

    # Contains information about the most recent update to the certificate.
    # This field exists only when the certificate type is `AMAZON_ISSUED`
    # and a certificate update has been requested.
    member update_summary : AWS::ACM::UpdateSummary, "UpdateSummary"

    # The origin of the certificate's key pair.
    member certificate_key_pair_origin : (AWS::ACM::CertificateKeyPairOrigin | ::String), "CertificateKeyPairOrigin", converter: AWS::ACM::Converters::CertificateKeyPairOrigin

    # The ARN of the ACME endpoint used to issue the certificate.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    # The ACME account identifier associated with the certificate.
    member acme_account_id : ::String, "AcmeAccountId"

    # The Extended Key Usage profile of the certificate. This value exists
    # only for Amazon N2 certificates. If `CertificateUsage` was omitted
    # from the request, this value is `CLIENT_AND_SERVER_AUTH`.
    member certificate_usage : (AWS::ACM::CertificateUsage | ::String), "CertificateUsage", converter: AWS::ACM::Converters::CertificateUsage

    # The root hierarchy from which the certificate was issued. This value
    # exists only for Amazon N2 certificates, which have a `Type` of
    # `AMAZON_ISSUED`.
    member root_hierarchy_type : (AWS::ACM::RootHierarchyType | ::String), "RootHierarchyType", converter: AWS::ACM::Converters::RootHierarchyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateExport, CertificateExport,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Defines a filter for searching certificates by ARN, X.509 attributes, or
  # ACM metadata.
  module CertificateFilter
    module Readers
      define_variant_readers(
        {as_certificate_arn, Variants::CertificateArn, ::String},
        {as_x509_attribute_filter, Variants::X509AttributeFilter, AWS::ACM::X509AttributeFilter::Type},
        {as_acm_certificate_metadata_filter, Variants::AcmCertificateMetadataFilter, AWS::ACM::AcmCertificateMetadataFilter::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter by certificate ARN.
      class CertificateArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_certificate_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by X.509 certificate attributes.
      class X509AttributeFilter
        getter value : AWS::ACM::X509AttributeFilter::Type

        def initialize(@value : AWS::ACM::X509AttributeFilter::Type)
        end

        include Readers
        override_variant_reader(as_x509_attribute_filter, AWS::ACM::X509AttributeFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::X509AttributeFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::X509AttributeFilter.to_json(value, json)
        end
      end

      # Filter by ACM certificate metadata.
      class AcmCertificateMetadataFilter
        getter value : AWS::ACM::AcmCertificateMetadataFilter::Type

        def initialize(@value : AWS::ACM::AcmCertificateMetadataFilter::Type)
        end

        include Readers
        override_variant_reader(as_acm_certificate_metadata_filter, AWS::ACM::AcmCertificateMetadataFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::AcmCertificateMetadataFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::AcmCertificateMetadataFilter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::CertificateArn | Variants::X509AttributeFilter | Variants::AcmCertificateMetadataFilter | Unknown

    define_variant_factories(
      {certificate_arn, CertificateArn, ::String},
      {x509_attribute_filter, X509AttributeFilter, AWS::ACM::X509AttributeFilter::Type},
      {acm_certificate_metadata_filter, AcmCertificateMetadataFilter, AWS::ACM::AcmCertificateMetadataFilter::Type},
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
                 when "CertificateArn"               then Variants::CertificateArn.new(pull)
                 when "X509AttributeFilter"          then Variants::X509AttributeFilter.new(pull)
                 when "AcmCertificateMetadataFilter" then Variants::AcmCertificateMetadataFilter.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CertificateFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CertificateFilter",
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
              in Variants::CertificateArn               then "CertificateArn"
              in Variants::X509AttributeFilter          then "X509AttributeFilter"
              in Variants::AcmCertificateMetadataFilter then "AcmCertificateMetadataFilter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::CertificateFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::CertificateFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::CertificateFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::CertificateFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::CertificateFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter statement used to search for certificates. Can contain AND, OR,
  # NOT logical operators or a single filter.
  module CertificateFilterStatement
    module Readers
      define_variant_readers(
        {as_and, Variants::And, ::Array(AWS::ACM::CertificateFilterStatement::Type)},
        {as_or, Variants::Or, ::Array(AWS::ACM::CertificateFilterStatement::Type)},
        {as_not, Variants::Not, AWS::ACM::CertificateFilterStatement::Type},
        {as_filter, Variants::Filter, AWS::ACM::CertificateFilter::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of filter statements that must all be true.
      class And
        getter value : ::Array(AWS::ACM::CertificateFilterStatement::Type)

        def initialize(@value : ::Array(AWS::ACM::CertificateFilterStatement::Type))
        end

        include Readers
        override_variant_reader(as_and, ::Array(AWS::ACM::CertificateFilterStatement::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ACM::CertificateFilterStatement::Type
          pull.read_array { arr << AWS::ACM::CertificateFilterStatement.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::CertificateFilterStatement::JSONArrayConverter.to_json(value, json)
        end
      end

      # A list of filter statements where at least one must be true.
      class Or
        getter value : ::Array(AWS::ACM::CertificateFilterStatement::Type)

        def initialize(@value : ::Array(AWS::ACM::CertificateFilterStatement::Type))
        end

        include Readers
        override_variant_reader(as_or, ::Array(AWS::ACM::CertificateFilterStatement::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ACM::CertificateFilterStatement::Type
          pull.read_array { arr << AWS::ACM::CertificateFilterStatement.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::CertificateFilterStatement::JSONArrayConverter.to_json(value, json)
        end
      end

      # A filter statement that must not be true.
      class Not
        getter value : AWS::ACM::CertificateFilterStatement::Type

        def initialize(@value : AWS::ACM::CertificateFilterStatement::Type)
        end

        include Readers
        override_variant_reader(as_not, AWS::ACM::CertificateFilterStatement::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::CertificateFilterStatement.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::CertificateFilterStatement.to_json(value, json)
        end
      end

      # A single certificate filter.
      class Filter
        getter value : AWS::ACM::CertificateFilter::Type

        def initialize(@value : AWS::ACM::CertificateFilter::Type)
        end

        include Readers
        override_variant_reader(as_filter, AWS::ACM::CertificateFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::CertificateFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::CertificateFilter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::And | Variants::Or | Variants::Not | Variants::Filter | Unknown

    define_variant_factories(
      {and, And, ::Array(AWS::ACM::CertificateFilterStatement::Type)},
      {or, Or, ::Array(AWS::ACM::CertificateFilterStatement::Type)},
      {not, Not, AWS::ACM::CertificateFilterStatement::Type},
      {filter, Filter, AWS::ACM::CertificateFilter::Type},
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
                 when "And"    then Variants::And.new(pull)
                 when "Or"     then Variants::Or.new(pull)
                 when "Not"    then Variants::Not.new(pull)
                 when "Filter" then Variants::Filter.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CertificateFilterStatement",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CertificateFilterStatement",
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
              in Variants::And    then "And"
              in Variants::Or     then "Or"
              in Variants::Not    then "Not"
              in Variants::Filter then "Filter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::CertificateFilterStatement::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::CertificateFilterStatement.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::CertificateFilterStatement.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::CertificateFilterStatement.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::CertificateFilterStatement.to_json(__v, json) } }
        end
      end
    end
  end

  # A certificate's health. A series is the set of certificates that one ACM
  # certificate holds across renewals and reimports. The value is the
  # highest severity among the open findings of the series in which the
  # certificate is a current certificate. Other values say why the
  # certificate has no open findings, or that its findings have not been
  # evaluated yet. Values can be added; clients must accept values they do
  # not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateHealthSeverity, CertificateHealthSeverity,
    {Critical, "CRITICAL", "The highest open finding is critical."},
    {High, "HIGH", "The highest open finding is high."},
    {Medium, "MEDIUM", "The highest open finding is medium."},
    {Low, "LOW", "The highest open finding is low."},
    {Informational, "INFORMATIONAL", "The only open findings are informational."},
    {Healthy, "HEALTHY", "Rules apply to the certificate and it has no open findings."},
    {NotApplicable, "NOT_APPLICABLE", "Findings were evaluated and no rule applies to the certificate, for\nexample because it is not current in any ACM certificate."},
    {NotEvaluated, "NOT_EVALUATED", "No evaluation has run for this certificate yet."},
  )

  # The origin of the certificate's key pair.
  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateKeyPairOrigin, CertificateKeyPairOrigin,
    {AwsManaged, "AWS_MANAGED", ""},
    {Acme, "ACME", ""},
    {CustomerProvided, "CUSTOMER_PROVIDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateManagedBy, CertificateManagedBy,
    {Cloudfront, "CLOUDFRONT", ""},
  )

  # Contains metadata about a certificate. Currently supports ACM certificate
  # metadata.
  module CertificateMetadata
    module Readers
      define_variant_readers(
        {as_acm_certificate_metadata, Variants::AcmCertificateMetadata, AWS::ACM::AcmCertificateMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Metadata for an ACM certificate.
      class AcmCertificateMetadata
        getter value : AWS::ACM::AcmCertificateMetadata

        def initialize(@value : AWS::ACM::AcmCertificateMetadata)
        end

        include Readers
        override_variant_reader(as_acm_certificate_metadata, AWS::ACM::AcmCertificateMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::AcmCertificateMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AcmCertificateMetadata | Unknown

    define_variant_factories(
      {acm_certificate_metadata, AcmCertificateMetadata, AWS::ACM::AcmCertificateMetadata},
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
                 when "AcmCertificateMetadata" then Variants::AcmCertificateMetadata.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CertificateMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CertificateMetadata",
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
              in Variants::AcmCertificateMetadata then "AcmCertificateMetadata"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::CertificateMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::CertificateMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::CertificateMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::CertificateMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::CertificateMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # Structure that contains options for your certificate. You can use this
  # structure to change the domain validation method or specify whether to
  # export your certificate.
  #
  # ACM records all public certificates other than Amazon N2 certificates in
  # a certificate transparency log. For general information, see
  # [Certificate Transparency
  # Logging](https://docs.aws.amazon.com/acm/latest/userguide/acm-concepts.html#concept-transparency).
  #
  # You can export public ACM certificates to use with Amazon Web Services
  # services as well as outside Amazon Web Services Cloud. For more
  # information, see [Certificate Manager exportable public
  # certificate](https://docs.aws.amazon.com/acm/latest/userguide/acm-exportable-certificates.html).
  class CertificateOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated since 12th June 2026.** Certificate transparency logging
    # opt-out is no longer available.
    #
    # This parameter has been deprecated. Certificate transparency logging
    # opt-out is no longer available. ACM records all public certificates
    # other than Amazon N2 certificates in a certificate transparency log.
    member certificate_transparency_logging_preference : (AWS::ACM::CertificateTransparencyLoggingPreference | ::String), "CertificateTransparencyLoggingPreference", converter: AWS::ACM::Converters::CertificateTransparencyLoggingPreference

    # You can opt in to allow the export of your certificates by specifying
    # `ENABLED`. You cannot update the value of `Export` after the the
    # certificate is created.
    member export : (AWS::ACM::CertificateExport | ::String), "Export", converter: AWS::ACM::Converters::CertificateExport

    # The domain validation method for the certificate. To migrate from
    # email to DNS validation, specify `DNS`.
    member validation_method : (AWS::ACM::ValidationMethod | ::String), "ValidationMethod", converter: AWS::ACM::Converters::ValidationMethod

    define_shape_methods
  end

  # Contains information about a certificate returned by the
  # SearchCertificates action. This structure includes the certificate ARN,
  # X.509 attributes, and ACM metadata.
  class CertificateSearchResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the certificate.
    member certificate_arn : ::String, "CertificateArn"

    # X.509 certificate attributes such as subject, issuer, and validity
    # period.
    member x509_attributes : AWS::ACM::X509Attributes, "X509Attributes"

    # ACM-specific metadata about the certificate.
    member certificate_metadata : AWS::ACM::CertificateMetadata::Type, "CertificateMetadata", converter: AWS::ACM::CertificateMetadata

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateStatus, CertificateStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Issued, "ISSUED", ""},
    {Inactive, "INACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {ValidationTimedOut, "VALIDATION_TIMED_OUT", ""},
    {Revoked, "REVOKED", ""},
    {Failed, "FAILED", ""},
  )

  # This structure is returned in the response object of ListCertificates
  # action.
  class CertificateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the certificate. This is of the form:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn"

    # Fully qualified domain name (FQDN), such as www.example.com or
    # example.com, for the certificate.
    member domain_name : ::String, "DomainName"

    # One or more domain names (subject alternative names) included in the
    # certificate. This list contains the domain names that are bound to the
    # public key that is contained in the certificate. The subject
    # alternative names include the canonical domain name (CN) of the
    # certificate and additional domain names that can be used to connect to
    # the website.
    #
    # When called by
    # [ListCertificates](https://docs.aws.amazon.com/acm/latest/APIReference/API_ListCertificates.html),
    # this parameter will only return the first 100 subject alternative
    # names included in the certificate. To display the full list of subject
    # alternative names, use
    # [DescribeCertificate](https://docs.aws.amazon.com/acm/latest/APIReference/API_DescribeCertificate.html).
    member subject_alternative_name_summaries : ::Array(::String), "SubjectAlternativeNameSummaries"

    # When called by
    # [ListCertificates](https://docs.aws.amazon.com/acm/latest/APIReference/API_ListCertificates.html),
    # indicates whether the full list of subject alternative names has been
    # included in the response. If false, the response includes all of the
    # subject alternative names included in the certificate. If true, the
    # response only includes the first 100 subject alternative names
    # included in the certificate. To display the full list of subject
    # alternative names, use
    # [DescribeCertificate](https://docs.aws.amazon.com/acm/latest/APIReference/API_DescribeCertificate.html).
    member has_additional_subject_alternative_names : ::Bool, "HasAdditionalSubjectAlternativeNames"

    # The status of the certificate.
    #
    # A certificate enters status PENDING_VALIDATION upon being requested,
    # unless it fails for any of the reasons given in the troubleshooting
    # topic [Certificate request
    # fails](https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting-failed.html).
    # ACM makes repeated attempts to validate a certificate for 72 hours and
    # then times out. If a certificate shows status FAILED or
    # VALIDATION_TIMED_OUT, delete the request, correct the issue with [DNS
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/dns-validation.html)
    # or [Email
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/email-validation.html),
    # and try again. If validation succeeds, the certificate enters status
    # ISSUED.
    member status : (AWS::ACM::CertificateStatus | ::String), "Status", converter: AWS::ACM::Converters::CertificateStatus

    # The source of the certificate. For certificates provided by ACM, this
    # value is `AMAZON_ISSUED`. For certificates that you imported with
    # ImportCertificate, this value is `IMPORTED`. ACM does not provide
    # [managed
    # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html)
    # for imported certificates. For more information about the differences
    # between certificates that you import and those that ACM provides, see
    # [Importing
    # Certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *Certificate Manager User Guide*.
    member type_ : (AWS::ACM::CertificateType | ::String), "Type", converter: AWS::ACM::Converters::CertificateType

    # The algorithm that was used to generate the public-private key pair.
    member key_algorithm : (AWS::ACM::KeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::ACM::Converters::KeyAlgorithm

    # A list of Key Usage X.509 v3 extension objects. Each object is a
    # string value that identifies the purpose of the public key contained
    # in the certificate. Possible extension values include
    # DIGITAL_SIGNATURE, KEY_ENCHIPHERMENT, NON_REPUDIATION, and more.
    member key_usages : ::Array((AWS::ACM::KeyUsageName | ::String)), "KeyUsages", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::KeyUsageName)

    # Contains a list of Extended Key Usage X.509 v3 extension objects. Each
    # object specifies a purpose for which the certificate public key can be
    # used and consists of a name and an object identifier (OID).
    member extended_key_usages : ::Array((AWS::ACM::ExtendedKeyUsageName | ::String)), "ExtendedKeyUsages", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::ExtendedKeyUsageName)

    # Indicates if export is enabled for the certificate.
    member export_option : (AWS::ACM::CertificateExport | ::String), "ExportOption", converter: AWS::ACM::Converters::CertificateExport

    # Indicates whether the certificate is currently in use by any Amazon
    # Web Services resources.
    member in_use : ::Bool, "InUse"

    # Indicates whether the certificate has been exported.
    member exported : ::Bool, "Exported"

    # Specifies whether the certificate is eligible for renewal. At this
    # time, only exported private certificates can be renewed with the
    # RenewCertificate command.
    member renewal_eligibility : (AWS::ACM::RenewalEligibility | ::String), "RenewalEligibility", converter: AWS::ACM::Converters::RenewalEligibility

    # The time before which the certificate is not valid.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter

    # The time after which the certificate is not valid.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the certificate was requested.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the certificate was issued. This value exists only
    # when the certificate type is `AMAZON_ISSUED`.
    member issued_at : ::Time, "IssuedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the certificate was imported. This value exists
    # only when the certificate type is `IMPORTED`.
    member imported_at : ::Time, "ImportedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the certificate was revoked. This value exists only
    # when the certificate status is `REVOKED`.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # Identifies the Amazon Web Services service that manages the
    # certificate issued by ACM.
    member managed_by : (AWS::ACM::CertificateManagedBy | ::String), "ManagedBy", converter: AWS::ACM::Converters::CertificateManagedBy

    # The origin of the certificate's key pair.
    member certificate_key_pair_origin : (AWS::ACM::CertificateKeyPairOrigin | ::String), "CertificateKeyPairOrigin", converter: AWS::ACM::Converters::CertificateKeyPairOrigin

    # The Extended Key Usage profile of the certificate. This value exists
    # only for Amazon N2 certificates. If `CertificateUsage` was omitted
    # from the request, this value is `CLIENT_AND_SERVER_AUTH`.
    member certificate_usage : (AWS::ACM::CertificateUsage | ::String), "CertificateUsage", converter: AWS::ACM::Converters::CertificateUsage

    # The root hierarchy from which the certificate was issued. This value
    # exists only for Amazon N2 certificates, which have a `Type` of
    # `AMAZON_ISSUED`.
    member root_hierarchy_type : (AWS::ACM::RootHierarchyType | ::String), "RootHierarchyType", converter: AWS::ACM::Converters::RootHierarchyType

    define_shape_methods
  end

  # **Deprecated since 12th June 2026.** Certificate transparency logging
  # opt-out is no longer available.
  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateTransparencyLoggingPreference, CertificateTransparencyLoggingPreference,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateType, CertificateType,
    {Imported, "IMPORTED", ""},
    {AmazonIssued, "AMAZON_ISSUED", ""},
    {Private, "PRIVATE", ""},
  )

  # The Extended Key Usage profile of an Amazon N2 certificate. Valid
  # values:
  #
  # - `CLIENT_AND_SERVER_AUTH` – Authenticates both the client and the
  #   server.
  # - `CLIENT_AUTH_ONLY` – Authenticates only the client.
  ::AWS::Core.define_aws_enum(::AWS::ACM::CertificateUsage, CertificateUsage,
    {ClientAndServerAuth, "CLIENT_AND_SERVER_AUTH", ""},
    {ClientAuthOnly, "CLIENT_AUTH_ONLY", ""},
  )

  # Filters certificates by common name.
  class CommonNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value to match against.
    member value : ::String, "Value", required: true

    # **Required.**
    # The comparison operator to use.
    member comparison_operator : (AWS::ACM::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::ACM::Converters::ComparisonOperator, required: true

    define_shape_methods
  end

  # The comparison operator to use for string filters. Valid values are
  # `CONTAINS` and `EQUALS`.
  ::AWS::Core.define_aws_enum(::AWS::ACM::ComparisonOperator, ComparisonOperator,
    {Contains, "CONTAINS", ""},
    {Equals, "EQUALS", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You are trying to update a resource or configuration that is already
  # being created or updated. Wait for the previous operation to finish and
  # try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAcmeDomainValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member idempotency_token : ::String, "IdempotencyToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    # **Required.**
    # The domain name to validate.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The prevalidation options for the domain.
    member prevalidation_options : AWS::ACM::PrevalidationOptions::Type, "PrevalidationOptions", converter: AWS::ACM::PrevalidationOptions, required: true

    # One or more tags to associate with the domain validation.
    member tags : ::Array(AWS::ACM::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAcmeDomainValidationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created domain validation.
    member acme_domain_validation_arn : ::String, "AcmeDomainValidationArn", required: true

    define_shape_methods
  end

  class CreateAcmeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member idempotency_token : ::String, "IdempotencyToken"

    # **Required.**
    # The authorization behavior for the ACME endpoint.
    member authorization_behavior : (AWS::ACM::AcmeAuthorizationBehavior | ::String), "AuthorizationBehavior", converter: AWS::ACM::Converters::AcmeAuthorizationBehavior, required: true

    # Specifies whether ACME clients must provide contact information during
    # account registration.
    member contact : (AWS::ACM::AcmeContact | ::String), "Contact", converter: AWS::ACM::Converters::AcmeContact

    # **Required.**
    # The type of certificate authority to use for issuing certificates
    # through this ACME endpoint.
    member certificate_authority : AWS::ACM::CertificateAuthority::Type, "CertificateAuthority", converter: AWS::ACM::CertificateAuthority, required: true

    # One or more tags to associate with the ACME endpoint.
    member tags : ::Array(AWS::ACM::Tag), "Tags"

    # Tags to apply to certificates issued through this ACME endpoint.
    member certificate_tags : ::Array(AWS::ACM::Tag), "CertificateTags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAcmeEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn"

    define_shape_methods
  end

  class CreateAcmeExternalAccountBindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member idempotency_token : ::String, "IdempotencyToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to associate with the
    # external account binding.
    member role_arn : ::String, "RoleArn", required: true

    # The expiration configuration for the external account binding.
    member expiration : AWS::ACM::Expiration, "Expiration"

    # One or more tags to associate with the external account binding.
    member tags : ::Array(AWS::ACM::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAcmeExternalAccountBindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created external account binding.
    member external_account_binding : AWS::ACM::AcmeExternalAccountBinding, "ExternalAccountBinding"

    define_shape_methods
  end

  # Defines the X.500 relative distinguished name (RDN).
  class CustomAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the object identifier (OID) of the attribute type of the
    # relative distinguished name (RDN).
    member object_identifier : ::String, "ObjectIdentifier"

    # Specifies the attribute value of relative distinguished name (RDN).
    member value : ::String, "Value"

    define_shape_methods
  end

  class DeleteAcmeDomainValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME domain validation to
    # delete.
    member acme_domain_validation_arn : ::String, "AcmeDomainValidationArn", required: true

    define_shape_methods
  end

  class DeleteAcmeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint to delete.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    define_shape_methods
  end

  class DeleteAcmeExternalAccountBindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME external account binding to
    # delete.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn", required: true

    define_shape_methods
  end

  class DeleteCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String that contains the ARN of the ACM certificate to be deleted.
    # This must be of the form:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class DeleteMemberCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate authority to delete.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # How many days the deleted certificate authority can be restored, 7 to
    # 30. If you omit it, AWS Private Certificate Authority (AWS Private CA)
    # applies its default; see DeleteCertificateAuthority in the AWS Private
    # CA API Reference.
    member permanent_deletion_time_in_days : ::Int32, "PermanentDeletionTimeInDays"

    define_shape_methods
  end

  class DeleteMemberCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMemberCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate to delete.
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class DeleteMemberCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAcmeAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    # **Required.**
    # The URL of the ACME account.
    member account_url : ::String, "AccountUrl", required: true

    define_shape_methods
  end

  class DescribeAcmeAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ACME account details.
    member acme_account : AWS::ACM::AcmeAccount, "AcmeAccount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " acme_account="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAcmeDomainValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME domain validation.
    member acme_domain_validation_arn : ::String, "AcmeDomainValidationArn", required: true

    define_shape_methods
  end

  class DescribeAcmeDomainValidationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ACME domain validation details.
    member acme_domain_validation : AWS::ACM::AcmeDomainValidation, "AcmeDomainValidation"

    define_shape_methods
  end

  class DescribeAcmeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    define_shape_methods
  end

  class DescribeAcmeEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ACME endpoint details.
    member acme_endpoint : AWS::ACM::AcmeEndpoint, "AcmeEndpoint"

    define_shape_methods
  end

  class DescribeAcmeExternalAccountBindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME external account binding.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn", required: true

    define_shape_methods
  end

  class DescribeAcmeExternalAccountBindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The external account binding details.
    member external_account_binding : AWS::ACM::AcmeExternalAccountBinding, "ExternalAccountBinding"

    define_shape_methods
  end

  class DescribeCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACM certificate. The ARN must
    # have the following form:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class DescribeCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata about an ACM certificate.
    member certificate : AWS::ACM::CertificateDetail, "Certificate"

    define_shape_methods
  end

  # Contains X.500 distinguished name information.
  class DistinguishedName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The common name (CN) attribute.
    member common_name : ::String, "CommonName"

    # The domain component attributes.
    member domain_components : ::Array(::String), "DomainComponents"

    # The country (C) attribute.
    member country : ::String, "Country"

    # A list of custom attributes in the distinguished name. Each custom
    # attribute contains an object identifier (OID) and its corresponding
    # value.
    member custom_attributes : ::Array(AWS::ACM::CustomAttribute), "CustomAttributes"

    # The distinguished name qualifier attribute.
    member distinguished_name_qualifier : ::String, "DistinguishedNameQualifier"

    # The generation qualifier attribute.
    member generation_qualifier : ::String, "GenerationQualifier"

    # The given name attribute.
    member given_name : ::String, "GivenName"

    # The initials attribute.
    member initials : ::String, "Initials"

    # The locality (L) attribute.
    member locality : ::String, "Locality"

    # The organization (O) attribute.
    member organization : ::String, "Organization"

    # The organizational unit (OU) attribute.
    member organizational_unit : ::String, "OrganizationalUnit"

    # The pseudonym attribute.
    member pseudonym : ::String, "Pseudonym"

    # The serial number attribute.
    member serial_number : ::String, "SerialNumber"

    # The state or province (ST) attribute.
    member state : ::String, "State"

    # The surname attribute.
    member surname : ::String, "Surname"

    # The title attribute.
    member title : ::String, "Title"

    define_shape_methods
  end

  # Filters certificates by DNS name.
  class DnsNameFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DNS name value to match against.
    member value : ::String, "Value", required: true

    # **Required.**
    # The comparison operator to use.
    member comparison_operator : (AWS::ACM::ComparisonOperator | ::String), "ComparisonOperator", converter: AWS::ACM::Converters::ComparisonOperator, required: true

    define_shape_methods
  end

  # DNS prevalidation details including the resource record for validation.
  class DnsPrevalidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scope of domains covered by this prevalidation.
    member domain_scope : AWS::ACM::DomainScope, "DomainScope"

    # The Route 53 hosted zone ID for DNS validation.
    member hosted_zone_id : ::String, "HostedZoneId"

    # The DNS resource record to create for domain validation.
    member resource_record : AWS::ACM::ResourceRecord, "ResourceRecord"

    define_shape_methods
  end

  # DNS prevalidation options for domain validation.
  class DnsPrevalidationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scope of domains covered by this prevalidation.
    member domain_scope : AWS::ACM::DomainScope, "DomainScope"

    # The Route 53 hosted zone ID for DNS validation.
    member hosted_zone_id : ::String, "HostedZoneId"

    define_shape_methods
  end

  # Contains the CNAME record that you must add to your DNS configuration to
  # validate domain ownership using DNS validation.
  class DnsValidationChallenge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CNAME record that ACM creates for DNS validation. Add this record
    # to your DNS configuration to prove that you own or control the domain.
    member resource_record : AWS::ACM::ResourceRecord, "ResourceRecord"

    define_shape_methods
  end

  # How a domain name is matched. Values can be added; clients must accept
  # values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::DomainMatch, DomainMatch,
    {Equals, "EQUALS", "The name exactly."},
    {InDomain, "IN_DOMAIN", "The name and every name under it."},
    {Contains, "CONTAINS", "Every name that contains the value anywhere. The value must be at least 3\ncharacters."},
  )

  # A domain name and how to match it.
  # - EQUALS matches the name exactly.
  # - IN_DOMAIN matches the name and every name under it, at label
  #   boundaries. For example, example.com matches
  #   www.example.com but not notexample.com.
  # - CONTAINS matches every name that contains the value anywhere. For
  #   example, example matches www.example.com and
  #   notexample.org.
  #
  # An asterisk is always matched literally. For example, *.example.com does
  # not match www.example.com.
  class DomainPredicate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain name, 1 to 253 characters. For CONTAINS, part of a name, 3
    # to 253 characters: letters, digits, hyphens, and dots, optionally
    # after a leading `*.`.
    member value : ::String, "Value", required: true

    # **Required.**
    # How to match the domain name.
    member match : (AWS::ACM::DomainMatch | ::String), "Match", converter: AWS::ACM::Converters::DomainMatch, required: true

    define_shape_methods
  end

  # Specifies the scope of domain validation.
  class DomainScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether validation applies to the exact domain.
    member exact_domain : (AWS::ACM::DomainScopeOption | ::String), "ExactDomain", converter: AWS::ACM::Converters::DomainScopeOption

    # Whether validation applies to subdomains.
    member subdomains : (AWS::ACM::DomainScopeOption | ::String), "Subdomains", converter: AWS::ACM::Converters::DomainScopeOption

    # Whether validation applies to wildcard domains.
    member wildcards : (AWS::ACM::DomainScopeOption | ::String), "Wildcards", converter: AWS::ACM::Converters::DomainScopeOption

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::DomainScopeOption, DomainScopeOption,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::DomainStatus, DomainStatus,
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the validation of each domain name in the
  # certificate.
  class DomainValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A fully qualified domain name (FQDN) in the certificate. For example,
    # `www.example.com` or `example.com`.
    member domain_name : ::String, "DomainName", required: true

    # A list of email addresses that ACM used to send domain validation
    # emails.
    member validation_emails : ::Array(::String), "ValidationEmails"

    # The domain name that ACM used to send domain validation emails.
    member validation_domain : ::String, "ValidationDomain"

    # The validation status of the domain name. This can be one of the
    # following values:
    #
    # - `PENDING_VALIDATION`
    # - SUCCESS
    # - FAILED
    member validation_status : (AWS::ACM::DomainStatus | ::String), "ValidationStatus", converter: AWS::ACM::Converters::DomainStatus

    # Contains the CNAME record that you add to your DNS database for domain
    # validation. For more information, see [Use DNS to Validate Domain
    # Ownership](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-dns.html).
    #
    # **Note:**
    #
    # The CNAME information that you need does not include the name of your
    # domain. If you include your domain name in the DNS database CNAME
    # record, validation fails. For example, if the name is
    # `_a79865eb4cd1a6ab990a45779b4e0b96.yourdomain.com`, only
    # `_a79865eb4cd1a6ab990a45779b4e0b96` must be used.
    member resource_record : AWS::ACM::ResourceRecord, "ResourceRecord"

    # Contains information for HTTP-based domain validation of certificates
    # requested through Amazon CloudFront and issued by ACM. This field
    # exists only when the certificate type is `AMAZON_ISSUED` and the
    # validation method is `HTTP`.
    member http_redirect : AWS::ACM::HttpRedirect, "HttpRedirect"

    # Specifies the domain validation method.
    member validation_method : (AWS::ACM::ValidationMethod | ::String), "ValidationMethod", converter: AWS::ACM::Converters::ValidationMethod

    define_shape_methods
  end

  # Contains information about a domain validation method migration,
  # including the previous validation method and the target validation
  # method.
  class DomainValidationMethodUpdateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The validation method that the certificate was using before the
    # update.
    member from : (AWS::ACM::ValidationMethod | ::String), "From", converter: AWS::ACM::Converters::ValidationMethod

    # The target validation method for the update.
    member to : (AWS::ACM::ValidationMethod | ::String), "To", converter: AWS::ACM::Converters::ValidationMethod

    define_shape_methods
  end

  # Contains information about the domain names that you want ACM to use to
  # send you emails that enable you to validate domain ownership.
  class DomainValidationOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A fully qualified domain name (FQDN) in the certificate request.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The domain name that you want ACM to use to send you validation
    # emails. This domain name is the suffix of the email addresses that you
    # want ACM to use. This must be the same as the `DomainName` value or a
    # superdomain of the `DomainName` value. For example, if you request a
    # certificate for `testing.example.com`, you can specify `example.com`
    # for this value. In that case, ACM sends domain validation emails to
    # the following five addresses:
    #
    # - admin@example.com
    # - administrator@example.com
    # - hostmaster@example.com
    # - postmaster@example.com
    # - webmaster@example.com
    member validation_domain : ::String, "ValidationDomain", required: true

    define_shape_methods
  end

  # Contains per-domain validation information for a certificate. This
  # structure is returned as a member of the
  # ListCertificateDomainValidations response.
  class DomainValidationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified domain name (FQDN) in the certificate for which
    # this validation summary applies.
    member domain_name : ::String, "DomainName", required: true

    # The validation configuration currently in effect for this domain. This
    # reflects the validation method that ACM is currently using to validate
    # domain ownership (for example, email or DNS).
    member active_validation_configuration : AWS::ACM::ValidationConfiguration, "ActiveValidationConfiguration"

    # The validation configuration for a pending validation method
    # migration. This field is present only when a migration is in progress
    # (for example, from email to DNS validation). It contains the target
    # validation method, the current validation status, and the validation
    # challenge details (such as the CNAME record to add to your DNS
    # configuration).
    member requested_validation_configuration : AWS::ACM::ValidationConfiguration, "RequestedValidationConfiguration"

    define_shape_methods
  end

  # Contains the email addresses used for email-based domain validation.
  class EmailValidationChallenge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of email addresses that ACM uses to send domain validation
    # emails.
    member validation_emails : ::Array(::String), "ValidationEmails"

    # The domain name that ACM uses to send validation emails.
    member validation_domain : ::String, "ValidationDomain"

    define_shape_methods
  end

  # Specifies an expiration configuration.
  class Expiration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The numeric value of the expiration.
    member value : ::Int64, "Value", required: true

    # **Required.**
    # The time unit for the expiration value.
    member type_ : (AWS::ACM::TimeType | ::String), "Type", converter: AWS::ACM::Converters::TimeType, required: true

    define_shape_methods
  end

  # Object containing expiration events options associated with an Amazon
  # Web Services account.
  class ExpiryEventsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the number of days prior to certificate expiration when ACM
    # starts generating `EventBridge` events. ACM sends one event per day
    # per certificate until the certificate expires. By default, accounts
    # receive events starting 45 days before certificate expiration.
    member days_before_expiry : ::Int32, "DaysBeforeExpiry"

    define_shape_methods
  end

  class ExportCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An Amazon Resource Name (ARN) of the issued certificate. This must be
    # of the form:
    #
    # `arn:aws:acm:region:account:certificate/12345678-1234-1234-1234-123456789012`
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # Passphrase to associate with the encrypted exported private key.
    #
    # **Note:**
    #
    # When creating your passphrase, you can use any ASCII character except
    # #, $, or %.
    #
    # If you want to later decrypt the private key, you must have the
    # passphrase. You can use the following OpenSSL command to decrypt a
    # private key. After entering the command, you are prompted for the
    # passphrase.
    #
    # `openssl rsa -in encrypted_key.pem -out decrypted_key.pem`
    member passphrase : ::Bytes, "Passphrase", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_arn="
      @certificate_arn.inspect(io)
      io << ", passphrase="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ExportCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base64 PEM-encoded certificate.
    member certificate : ::String, "Certificate"

    # The base64 PEM-encoded certificate chain. This does not include the
    # certificate that you are exporting.
    member certificate_chain : ::String, "CertificateChain"

    # The encrypted private key associated with the public key in the
    # certificate. The key is output in PKCS #8 format and is base64
    # PEM-encoded.
    member private_key : ::String, "PrivateKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate="
      @certificate.inspect(io)
      io << ", certificate_chain="
      @certificate_chain.inspect(io)
      io << ", private_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Extended Key Usage X.509 v3 extension defines one or more purposes
  # for which the public key can be used. This is in addition to or in place
  # of the basic purposes specified by the Key Usage extension.
  class ExtendedKeyUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an Extended Key Usage value.
    member name : (AWS::ACM::ExtendedKeyUsageName | ::String), "Name", converter: AWS::ACM::Converters::ExtendedKeyUsageName

    # An object identifier (OID) for the extension value. OIDs are strings
    # of numbers separated by periods. The following OIDs are defined in RFC
    # 3280 and RFC 5280.
    #
    # - `1.3.6.1.5.5.7.3.1 (TLS_WEB_SERVER_AUTHENTICATION)`
    # - `1.3.6.1.5.5.7.3.2 (TLS_WEB_CLIENT_AUTHENTICATION)`
    # - `1.3.6.1.5.5.7.3.3 (CODE_SIGNING)`
    # - `1.3.6.1.5.5.7.3.4 (EMAIL_PROTECTION)`
    # - `1.3.6.1.5.5.7.3.8 (TIME_STAMPING)`
    # - `1.3.6.1.5.5.7.3.9 (OCSP_SIGNING)`
    # - `1.3.6.1.5.5.7.3.5 (IPSEC_END_SYSTEM)`
    # - `1.3.6.1.5.5.7.3.6 (IPSEC_TUNNEL)`
    # - `1.3.6.1.5.5.7.3.7 (IPSEC_USER)`
    member oid : ::String, "OID"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::ExtendedKeyUsageName, ExtendedKeyUsageName,
    {TlsWebServerAuthentication, "TLS_WEB_SERVER_AUTHENTICATION", ""},
    {TlsWebClientAuthentication, "TLS_WEB_CLIENT_AUTHENTICATION", ""},
    {CodeSigning, "CODE_SIGNING", ""},
    {EmailProtection, "EMAIL_PROTECTION", ""},
    {TimeStamping, "TIME_STAMPING", ""},
    {OcspSigning, "OCSP_SIGNING", ""},
    {IpsecEndSystem, "IPSEC_END_SYSTEM", ""},
    {IpsecTunnel, "IPSEC_TUNNEL", ""},
    {IpsecUser, "IPSEC_USER", ""},
    {Any, "ANY", ""},
    {None, "NONE", ""},
    {Custom, "CUSTOM", ""},
  )

  # Contains details about a failure.
  class FailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason for the failure.
    member reason : (AWS::ACM::AcmeDomainValidationFailureReason | ::String), "Reason", converter: AWS::ACM::Converters::AcmeDomainValidationFailureReason

    # A message describing the failure.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::FailureReason, FailureReason,
    {NoAvailableContacts, "NO_AVAILABLE_CONTACTS", ""},
    {AdditionalVerificationRequired, "ADDITIONAL_VERIFICATION_REQUIRED", ""},
    {DomainNotAllowed, "DOMAIN_NOT_ALLOWED", ""},
    {InvalidPublicDomain, "INVALID_PUBLIC_DOMAIN", ""},
    {DomainValidationDenied, "DOMAIN_VALIDATION_DENIED", ""},
    {CaaError, "CAA_ERROR", ""},
    {PcaLimitExceeded, "PCA_LIMIT_EXCEEDED", ""},
    {PcaInvalidArn, "PCA_INVALID_ARN", ""},
    {PcaInvalidState, "PCA_INVALID_STATE", ""},
    {PcaRequestFailed, "PCA_REQUEST_FAILED", ""},
    {PcaNameConstraintsValidation, "PCA_NAME_CONSTRAINTS_VALIDATION", ""},
    {PcaResourceNotFound, "PCA_RESOURCE_NOT_FOUND", ""},
    {PcaInvalidArgs, "PCA_INVALID_ARGS", ""},
    {PcaInvalidDuration, "PCA_INVALID_DURATION", ""},
    {PcaAccessDenied, "PCA_ACCESS_DENIED", ""},
    {SlrNotFound, "SLR_NOT_FOUND", ""},
    {Other, "OTHER", ""},
  )

  # This structure can be used in the ListCertificates action to filter the
  # output of the certificate list.
  class Filters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify one or more ExtendedKeyUsage extension values.
    member extended_key_usage : ::Array((AWS::ACM::ExtendedKeyUsageName | ::String)), "extendedKeyUsage", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::ExtendedKeyUsageName)

    # Specify one or more KeyUsage extension values.
    member key_usage : ::Array((AWS::ACM::KeyUsageName | ::String)), "keyUsage", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::KeyUsageName)

    # Specify one or more algorithms that can be used to generate key pairs.
    #
    # Default filtering returns only `RSA_1024` and `RSA_2048` certificates
    # that have at least one domain. To return other certificate types,
    # provide the desired type signatures in a comma-separated list. For
    # example, `"keyTypes": ["RSA_2048","RSA_4096"]` returns both `RSA_2048`
    # and `RSA_4096` certificates.
    member key_types : ::Array((AWS::ACM::KeyAlgorithm | ::String)), "keyTypes", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::KeyAlgorithm)

    # Specify `ENABLED` or `DISABLED` to identify certificates that can be
    # exported.
    member export_option : (AWS::ACM::CertificateExport | ::String), "exportOption", converter: AWS::ACM::Converters::CertificateExport

    # Identifies the Amazon Web Services service that manages the
    # certificate issued by ACM.
    member managed_by : (AWS::ACM::CertificateManagedBy | ::String), "managedBy", converter: AWS::ACM::Converters::CertificateManagedBy

    define_shape_methods
  end

  # Counts of a certificate's open findings by severity.
  class FindingCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Open findings of critical severity.
    member critical : ::Int64, "Critical", required: true

    # **Required.**
    # Open findings of high severity.
    member high : ::Int64, "High", required: true

    # **Required.**
    # Open findings of medium severity.
    member medium : ::Int64, "Medium", required: true

    # **Required.**
    # Open findings of low severity.
    member low : ::Int64, "Low", required: true

    # **Required.**
    # Open findings of informational severity.
    member informational : ::Int64, "Informational", required: true

    define_shape_methods
  end

  # Why a rule with more than one cause fired. A series is the set of
  # certificates that one ACM certificate holds across renewals and
  # reimports; its current certificates are the ones it holds now. Only
  # NO_USAGE_EVIDENCE has more than one cause. It returns
  # USAGE_NOT_OBSERVABLE, EXPIRED_NOT_IN_USE, or NOT_IN_USE.
  # NO_VALID_CERTIFICATE, ACM_RENEWAL_OVERDUE, EXPIRING_SOON, and
  # EXPIRED_CERTIFICATE_IN_USE return no reason. Values can be added;
  # clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::FindingReason, FindingReason,
    {UsageNotObservable, "USAGE_NOT_OBSERVABLE", "Returned by NO_USAGE_EVIDENCE. The certificate is imported, issued through\nACME, or exported, so it might be used outside ACM-integrated services,\nwhere the inventory cannot observe its usage."},
    {ExpiredNotInUse, "EXPIRED_NOT_IN_USE", "Returned by NO_USAGE_EVIDENCE. Every current certificate in the series is\nexpired or revoked, and none is in use."},
    {NotInUse, "NOT_IN_USE", "Returned by NO_USAGE_EVIDENCE. The inventory can observe where the\ncertificate is used, and no usage has been observed."},
  )

  # The rule that produced a finding. A series is the set of certificates
  # that one ACM certificate holds across renewals and reimports; its
  # current certificates are the ones it holds now. Values can be added;
  # clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::FindingRuleId, FindingRuleId,
    {NoValidCertificate, "NO_VALID_CERTIFICATE", "Every current certificate in the series is expired or revoked, and the\nseries is in use. If at least one current certificate is valid and a\nresource uses an expired or revoked one, EXPIRED_CERTIFICATE_IN_USE is\nreturned instead."},
    {AcmRenewalOverdue, "ACM_RENEWAL_OVERDUE", "ACM has not renewed the series, and the valid current certificate that\nexpires first is past the point where renewal should have started."},
    {ExpiringSoon, "EXPIRING_SOON", "ACM does not renew the series, because it was imported or issued through\nACME, and the valid current certificate that expires first is within its\nexpiry window. By default, the window is 45 days. For a certificate valid\nless than 141 days, the window is a third of its validity, minus 2 days.\nFor an ACME certificate, the window is at most 25 days. The rule does not\napply to a certificate valid 51 days or less."},
    {NoUsageEvidence, "NO_USAGE_EVIDENCE", "No current certificate in the series has an observed usage."},
    {ExpiredCertificateInUse, "EXPIRED_CERTIFICATE_IN_USE", "A resource uses a current certificate in the series that is expired or\nrevoked. At least one other current certificate in the series is valid.\nMove the resource to a valid certificate. If no current certificate in the\nseries is valid, NO_VALID_CERTIFICATE is returned instead, so the two\nrules never apply to the same series."},
  )

  # What a rule evaluated. Exactly one member is set. Members can be added;
  # clients must accept members they do not know.
  module FindingScope
    module Readers
      define_variant_readers(
        {as_series, Variants::Series, AWS::ACM::SeriesFindingContext},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ACM certificate ARN, account, and Region of the series the rule
      # evaluated. A series is the set of certificates that one ACM
      # certificate holds across renewals and reimports.
      class Series
        getter value : AWS::ACM::SeriesFindingContext

        def initialize(@value : AWS::ACM::SeriesFindingContext)
        end

        include Readers
        override_variant_reader(as_series, AWS::ACM::SeriesFindingContext)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::SeriesFindingContext.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Series | Unknown

    define_variant_factories(
      {series, Series, AWS::ACM::SeriesFindingContext},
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
                 when "Series" then Variants::Series.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FindingScope",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FindingScope",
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
              in Variants::Series then "Series"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::FindingScope::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::FindingScope.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::FindingScope.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::FindingScope.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::FindingScope.to_json(__v, json) } }
        end
      end
    end
  end

  # How severe a finding is. Values can be added; clients must accept values
  # they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::FindingSeverity, FindingSeverity,
    {Critical, "CRITICAL", "Needs action now: the certificate is failing or about to fail."},
    {High, "HIGH", "Serious: the certificate fails soon unless someone acts."},
    {Medium, "MEDIUM", "Should be fixed: left alone, the problem can cause a failure later."},
    {Low, "LOW", "Minor: worth cleaning up."},
    {Informational, "INFORMATIONAL", "Worth knowing; no action needed."},
  )

  # Describes an ASN.1 X.400 `GeneralName` as defined in [RFC
  # 5280](https://datatracker.ietf.org/doc/html/rfc5280). Only one of the
  # following naming options should be provided.
  module GeneralName
    module Readers
      define_variant_readers(
        {as_directory_name, Variants::DirectoryName, AWS::ACM::DistinguishedName},
        {as_dns_name, Variants::DnsName, ::String},
        {as_ip_address, Variants::IpAddress, ::String},
        {as_other_name, Variants::OtherName, AWS::ACM::OtherName},
        {as_registered_id, Variants::RegisteredId, ::String},
        {as_rfc822_name, Variants::Rfc822Name, ::String},
        {as_uniform_resource_identifier, Variants::UniformResourceIdentifier, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about the certificate subject. The `Subject`
      # field in the certificate identifies the entity that owns or controls
      # the public key in the certificate. The entity can be a user, computer,
      # device, or service. The `Subject` must contain an X.500 distinguished
      # name (DN). A DN is a sequence of relative distinguished names (RDNs).
      # The RDNs are separated by commas in the certificate.
      class DirectoryName
        getter value : AWS::ACM::DistinguishedName

        def initialize(@value : AWS::ACM::DistinguishedName)
        end

        include Readers
        override_variant_reader(as_directory_name, AWS::ACM::DistinguishedName)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::DistinguishedName.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents `GeneralName` as a DNS name.
      class DnsName
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_dns_name, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents `GeneralName` as an IPv4 or IPv6 address.
      class IpAddress
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ip_address, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents `GeneralName` using an `OtherName` object.
      class OtherName
        getter value : AWS::ACM::OtherName

        def initialize(@value : AWS::ACM::OtherName)
        end

        include Readers
        override_variant_reader(as_other_name, AWS::ACM::OtherName)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::OtherName.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents `GeneralName` as an object identifier (OID).
      class RegisteredId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_registered_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents `GeneralName` as an [RFC
      # 822](https://datatracker.ietf.org/doc/html/rfc822) email address.
      class Rfc822Name
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_rfc822_name, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Represents `GeneralName` as a URI.
      class UniformResourceIdentifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_uniform_resource_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DirectoryName | Variants::DnsName | Variants::IpAddress | Variants::OtherName | Variants::RegisteredId | Variants::Rfc822Name | Variants::UniformResourceIdentifier | Unknown

    define_variant_factories(
      {directory_name, DirectoryName, AWS::ACM::DistinguishedName},
      {dns_name, DnsName, ::String},
      {ip_address, IpAddress, ::String},
      {other_name, OtherName, AWS::ACM::OtherName},
      {registered_id, RegisteredId, ::String},
      {rfc822_name, Rfc822Name, ::String},
      {uniform_resource_identifier, UniformResourceIdentifier, ::String},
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
                 when "DirectoryName"             then Variants::DirectoryName.new(pull)
                 when "DnsName"                   then Variants::DnsName.new(pull)
                 when "IpAddress"                 then Variants::IpAddress.new(pull)
                 when "OtherName"                 then Variants::OtherName.new(pull)
                 when "RegisteredId"              then Variants::RegisteredId.new(pull)
                 when "Rfc822Name"                then Variants::Rfc822Name.new(pull)
                 when "UniformResourceIdentifier" then Variants::UniformResourceIdentifier.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GeneralName",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GeneralName",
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
              in Variants::DirectoryName             then "DirectoryName"
              in Variants::DnsName                   then "DnsName"
              in Variants::IpAddress                 then "IpAddress"
              in Variants::OtherName                 then "OtherName"
              in Variants::RegisteredId              then "RegisteredId"
              in Variants::Rfc822Name                then "Rfc822Name"
              in Variants::UniformResourceIdentifier then "UniformResourceIdentifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::GeneralName::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::GeneralName.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::GeneralName.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::GeneralName.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::GeneralName.to_json(__v, json) } }
        end
      end
    end
  end

  class GetAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Expiration events configuration options associated with the Amazon Web
    # Services account.
    member expiry_events : AWS::ACM::ExpiryEventsConfiguration, "ExpiryEvents"

    define_shape_methods
  end

  class GetAcmeExternalAccountBindingCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME external account binding.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn", required: true

    define_shape_methods
  end

  class GetAcmeExternalAccountBindingCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key identifier for the external account binding credentials.
    member key_id : ::String, "KeyId"

    # The MAC key for the external account binding credentials.
    member mac_key : ::String, "MacKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_id="
      @key_id.inspect(io)
      io << ", mac_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String that contains a certificate ARN in the following format:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class GetCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ACM-issued certificate corresponding to the ARN specified as
    # input.
    member certificate : ::String, "Certificate"

    # Certificates forming the requested certificate's chain of trust. The
    # chain consists of the certificate of the issuing CA and the
    # intermediate certificates of any other subordinate CAs.
    member certificate_chain : ::String, "CertificateChain"

    define_shape_methods
  end

  class GetInventoryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetInventoryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization's inventory configuration.
    member configuration : AWS::ACM::InventoryConfiguration, "Configuration", required: true

    define_shape_methods
  end

  class GetInventoryInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The aggregates to return, 0 to 25 entries. CertificateCount is always
    # returned and needs no entry, so an empty list returns CertificateCount
    # with an empty Aggregates list. Each aggregate can appear at most once.
    # A repeated aggregate, or an aggregate the service does not support,
    # returns ValidationException.
    member requested_aggregates : ::Array(AWS::ACM::InventoryAggregateRequest::Type), "RequestedAggregates", converter: AWS::ACM::InventoryAggregateRequest::JSONArrayConverter, required: true

    define_shape_methods
  end

  class GetInventoryInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of certificates in the organization's inventory.
    member certificate_count : ::Int64, "CertificateCount", required: true

    # **Required.**
    # One result for each requested aggregate, in request order.
    member aggregates : ::Array(AWS::ACM::InventoryAggregateResult), "Aggregates", required: true

    # When CertificateCount was last recomputed, in UTC. Absent when the
    # organization's counts have not been computed yet.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information for HTTP-based domain validation of certificates
  # requested through Amazon CloudFront and issued by ACM. This field exists
  # only when the certificate type is `AMAZON_ISSUED` and the validation
  # method is `HTTP`.
  class HttpRedirect
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL including the domain to be validated. The certificate
    # authority sends `GET` requests here during validation.
    member redirect_from : ::String, "RedirectFrom"

    # The URL hosting the validation token. `RedirectFrom` must return this
    # content or redirect here.
    member redirect_to : ::String, "RedirectTo"

    define_shape_methods
  end

  class ImportCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of an imported certificate to replace. To import a new certificate,
    # omit this field.
    member certificate_arn : ::String, "CertificateArn"

    # **Required.**
    # The certificate to import.
    member certificate : ::Bytes, "Certificate", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The private key that matches the public key in the certificate.
    member private_key : ::Bytes, "PrivateKey", converter: AWS::JSON::Base64Converter, required: true

    # The PEM encoded certificate chain.
    member certificate_chain : ::Bytes, "CertificateChain", converter: AWS::JSON::Base64Converter

    # One or more resource tags to associate with the imported certificate.
    #
    # Note: You cannot apply tags when reimporting a certificate.
    member tags : ::Array(AWS::ACM::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_arn="
      @certificate_arn.inspect(io)
      io << ", certificate="
      @certificate.inspect(io)
      io << ", private_key="
      io << "[REDACTED]"
      io << ", certificate_chain="
      @certificate_chain.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class ImportCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the imported certificate.
    member certificate_arn : ::String, "CertificateArn"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidArgsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more of request parameters specified is not valid.
  class InvalidArgsException < ServiceError
    json_error InvalidArgsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested Amazon Resource Name (ARN) does not refer to an existing
  # resource.
  class InvalidArnException < ServiceError
    json_error InvalidArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidDomainValidationOptionsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more values in the DomainValidationOption structure is incorrect.
  class InvalidDomainValidationOptionsException < ServiceError
    json_error InvalidDomainValidationOptionsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An input parameter was invalid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Processing has reached an invalid state.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTagExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One or both of the values that make up the key-value pair is not valid.
  # For example, you cannot specify a tag value that begins with `aws:`.
  class InvalidTagException < ServiceError
    json_error InvalidTagExceptionPayload, message: message, message_key: "message"
  end

  # The aggregates GetInventoryInsights can return. Values can be added;
  # clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryAggregate, InventoryAggregate,
    {ExpiryWindow, "EXPIRY_WINDOW", "Groups certificates by fixed expiry windows. Each window counts whole days\nfrom the result's UpdatedAt to NotAfter, rounded down. The windows are:\nexpired, 0 to 7, 8 to 30, 31 to 60, 61 to 90, and 91 or more."},
    {IssuanceType, "ISSUANCE_TYPE", "Groups certificates by X509Details.IssuanceType."},
    {Region, "REGION", "Groups certificates by Region code."},
    {InUse, "IN_USE", "Groups certificates by usage presence. Value is \"true\" for certificates\nwith at least one observed usage, and \"false\" for certificates with none."},
    {KeyAlgorithm, "KEY_ALGORITHM", "Groups certificates by X509Details.KeyAlgorithm. A key algorithm without\nits own InventoryKeyAlgorithm value counts under OTHER."},
    {HighestFindingSeverity, "HIGHEST_FINDING_SEVERITY", "Groups certificates by InventoryCertificate.HighestFindingSeverity. Each\ngroup's Value is the CertificateHealthSeverity value. The NOT_EVALUATED\ngroup counts the certificates whose findings have not been evaluated yet.\nThis is CertificateCount minus the evaluated groups. Like every ranked\ngroup, it is omitted when its count is 0."},
  )

  # A group in an aggregate result. For EXPIRY_WINDOW, Value is absent, and
  # MinDays and MaxDays bound the window. The expired group has MaxDays -1
  # and no MinDays. The 91 or more group has MinDays 91 and no MaxDays. For
  # ranked aggregates, MinDays and MaxDays are absent.
  class InventoryAggregateGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of certificates in the group.
    member count : ::Int64, "Count", required: true

    # The group key for a ranked aggregate:
    # - ISSUANCE_TYPE: the IssuanceType value.
    # - REGION: the Region code.
    # - IN_USE: "true" or "false".
    # - KEY_ALGORITHM: the InventoryKeyAlgorithm value.
    # - HIGHEST_FINDING_SEVERITY: the CertificateHealthSeverity value.
    #
    # Absent for EXPIRY_WINDOW. Clients must accept values they do not know.
    # 1 to 256 characters.
    member value : ::String, "Value"

    # Inclusive lower bound, in whole days remaining. Absent on the expired
    # EXPIRY_WINDOW group, which has MaxDays -1.
    member min_days : ::Int32, "MinDays"

    # Inclusive upper bound, in whole days remaining. On the expired
    # EXPIRY_WINDOW group, it is -1. This means the certificate had already
    # expired: its NotAfter is before the result's UpdatedAt. That group has
    # no MinDays. -1 is the only negative value. Absent on the 91 or more
    # group.
    member max_days : ::Int32, "MaxDays"

    define_shape_methods
  end

  # Selects one aggregate and carries its options. Only HighestFindingSeverity takes options. Each member returns the
  # InventoryAggregateResult with the matching Aggregate:
  # - ExpiryWindow: EXPIRY_WINDOW
  # - IssuanceType: ISSUANCE_TYPE
  # - Region: REGION
  # - InUse: IN_USE
  # - KeyAlgorithm: KEY_ALGORITHM
  # - HighestFindingSeverity: HIGHEST_FINDING_SEVERITY
  module InventoryAggregateRequest
    module Readers
      define_variant_readers(
        {as_expiry_window, Variants::ExpiryWindow, AWS::ACM::InventoryExpiryWindowOptions},
        {as_issuance_type, Variants::IssuanceType, AWS::ACM::InventoryIssuanceTypeOptions},
        {as_region, Variants::Region, AWS::ACM::InventoryRegionOptions},
        {as_in_use, Variants::InUse, AWS::ACM::InventoryInUseOptions},
        {as_key_algorithm, Variants::KeyAlgorithm, AWS::ACM::InventoryKeyAlgorithmOptions},
        {as_highest_finding_severity, Variants::HighestFindingSeverity, AWS::ACM::InventoryHighestFindingSeverityOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Requests expiry-window groups.
      class ExpiryWindow
        getter value : AWS::ACM::InventoryExpiryWindowOptions

        def initialize(@value : AWS::ACM::InventoryExpiryWindowOptions)
        end

        include Readers
        override_variant_reader(as_expiry_window, AWS::ACM::InventoryExpiryWindowOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryExpiryWindowOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Requests issuance-type groups.
      class IssuanceType
        getter value : AWS::ACM::InventoryIssuanceTypeOptions

        def initialize(@value : AWS::ACM::InventoryIssuanceTypeOptions)
        end

        include Readers
        override_variant_reader(as_issuance_type, AWS::ACM::InventoryIssuanceTypeOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryIssuanceTypeOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Requests Region groups.
      class Region
        getter value : AWS::ACM::InventoryRegionOptions

        def initialize(@value : AWS::ACM::InventoryRegionOptions)
        end

        include Readers
        override_variant_reader(as_region, AWS::ACM::InventoryRegionOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryRegionOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Requests usage-presence groups.
      class InUse
        getter value : AWS::ACM::InventoryInUseOptions

        def initialize(@value : AWS::ACM::InventoryInUseOptions)
        end

        include Readers
        override_variant_reader(as_in_use, AWS::ACM::InventoryInUseOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryInUseOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Requests key-algorithm groups.
      class KeyAlgorithm
        getter value : AWS::ACM::InventoryKeyAlgorithmOptions

        def initialize(@value : AWS::ACM::InventoryKeyAlgorithmOptions)
        end

        include Readers
        override_variant_reader(as_key_algorithm, AWS::ACM::InventoryKeyAlgorithmOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryKeyAlgorithmOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Requests groups by the highest severity among each certificate's open
      # findings. Certificates whose findings have not been evaluated are
      # counted in a NOT_EVALUATED group, so the groups sum to
      # CertificateCount.
      class HighestFindingSeverity
        getter value : AWS::ACM::InventoryHighestFindingSeverityOptions

        def initialize(@value : AWS::ACM::InventoryHighestFindingSeverityOptions)
        end

        include Readers
        override_variant_reader(as_highest_finding_severity, AWS::ACM::InventoryHighestFindingSeverityOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryHighestFindingSeverityOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ExpiryWindow | Variants::IssuanceType | Variants::Region | Variants::InUse | Variants::KeyAlgorithm | Variants::HighestFindingSeverity | Unknown

    define_variant_factories(
      {expiry_window, ExpiryWindow, AWS::ACM::InventoryExpiryWindowOptions},
      {issuance_type, IssuanceType, AWS::ACM::InventoryIssuanceTypeOptions},
      {region, Region, AWS::ACM::InventoryRegionOptions},
      {in_use, InUse, AWS::ACM::InventoryInUseOptions},
      {key_algorithm, KeyAlgorithm, AWS::ACM::InventoryKeyAlgorithmOptions},
      {highest_finding_severity, HighestFindingSeverity, AWS::ACM::InventoryHighestFindingSeverityOptions},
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
                 when "ExpiryWindow"           then Variants::ExpiryWindow.new(pull)
                 when "IssuanceType"           then Variants::IssuanceType.new(pull)
                 when "Region"                 then Variants::Region.new(pull)
                 when "InUse"                  then Variants::InUse.new(pull)
                 when "KeyAlgorithm"           then Variants::KeyAlgorithm.new(pull)
                 when "HighestFindingSeverity" then Variants::HighestFindingSeverity.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InventoryAggregateRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InventoryAggregateRequest",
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
              in Variants::ExpiryWindow           then "ExpiryWindow"
              in Variants::IssuanceType           then "IssuanceType"
              in Variants::Region                 then "Region"
              in Variants::InUse                  then "InUse"
              in Variants::KeyAlgorithm           then "KeyAlgorithm"
              in Variants::HighestFindingSeverity then "HighestFindingSeverity"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::InventoryAggregateRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::InventoryAggregateRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::InventoryAggregateRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::InventoryAggregateRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::InventoryAggregateRequest.to_json(__v, json) } }
        end
      end
    end
  end

  # One requested aggregate and its groups.
  #
  # EXPIRY_WINDOW always returns its six fixed groups, including groups with
  # a count of 0. They are ordered from expired to 91 or more days.
  #
  # ISSUANCE_TYPE, REGION, IN_USE, KEY_ALGORITHM, and
  # HIGHEST_FINDING_SEVERITY are ranked aggregates. A ranked aggregate omits
  # groups with a count of 0. It orders groups by Count, descending, and
  # then by Value, ascending. It returns at most 100 groups, and OtherCount
  # carries the remainder.
  class InventoryAggregateResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The aggregate this result reports.
    member aggregate : (AWS::ACM::InventoryAggregate | ::String), "Aggregate", converter: AWS::ACM::Converters::InventoryAggregate, required: true

    # **Required.**
    # COMPLETE results include Groups; FAILED results omit them.
    member status : (AWS::ACM::InventoryAggregateStatus | ::String), "Status", converter: AWS::ACM::Converters::InventoryAggregateStatus, required: true

    # When this aggregate's counts were last recomputed, in UTC.
    # EXPIRY_WINDOW measures days remaining from this time. Absent when
    # Status is FAILED, or when the organization's counts have not been
    # computed yet.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Present only when Status is COMPLETE. Can be empty for a ranked
    # aggregate.
    member groups : ::Array(AWS::ACM::InventoryAggregateGroup), "Groups"

    # The total count of certificates in ranked groups beyond the 100
    # returned. Absent when every group was returned.
    member other_count : ::Int64, "OtherCount"

    # The severity groups of each certificate type. Present only on a
    # COMPLETE HIGHEST_FINDING_SEVERITY result requested with GroupBy
    # CERTIFICATE_TYPE. Groups still holds the severity groups of all
    # certificate types. A certificate type with no certificates is omitted.
    # The rest are ordered alphabetically by CertificateType value.
    member certificate_type_groups : ::Array(AWS::ACM::InventoryCertificateTypeGroup), "CertificateTypeGroups"

    define_shape_methods
  end

  # Whether an aggregate result holds counts. Values can be added; clients
  # must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryAggregateStatus, InventoryAggregateStatus,
    {Complete, "COMPLETE", "The aggregate was computed, and Groups holds the result."},
    {Failed, "FAILED", "The precomputed data for this aggregate is not ready, so Groups and\nUpdatedAt are absent. For example, EXPIRY_WINDOW is FAILED before its\ncounts are first computed, and when its latest computation is more than 48\nhours old. HIGHEST_FINDING_SEVERITY with GroupBy is FAILED until the\norganization's per-type counts have first been computed. Other aggregates\nin the same response are not affected. Retry later."},
  )

  # Whether an ACM certificate still holds a certificate. Values can be
  # added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryAssociationStatus, InventoryAssociationStatus,
    {Current, "CURRENT", "The ACM certificate holds this certificate now."},
    {Replaced, "REPLACED", "A renewal or reimport replaced this certificate in the ACM certificate."},
  )

  # One certificate observed in the organization's accounts. This is a
  # record of what was observed, not an AWS resource.
  class InventoryCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certificate's identifier in the inventory.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The kind of certificate.
    member material_type : (AWS::ACM::MaterialType | ::String), "MaterialType", converter: AWS::ACM::Converters::MaterialType, required: true

    # **Required.**
    # When the certificate is valid.
    member validity : AWS::ACM::ValidityWindow, "Validity", required: true

    # **Required.**
    # Who or what the certificate identifies.
    member identity : AWS::ACM::InventoryCertificateIdentity, "Identity", required: true

    # **Required.**
    # How many places the certificate was observed in use, counted when the
    # certificate was last collected. It can lag the TotalCount of
    # ListInventoryUsages. It can also differ from InUseByCount in a related
    # ACM certificate's metadata. InUseByCount is the length of the InUseBy
    # list in ACM when the inventory last read it, not what the inventory
    # observed.
    member usage_count : ::Int64, "UsageCount", required: true

    # Counts of open findings by severity. Absent until findings have been
    # evaluated for this certificate.
    member finding_counts : AWS::ACM::FindingCounts, "FindingCounts"

    # Details of an X.509 certificate. Present when MaterialType is
    # X509_CERTIFICATE.
    member x509_details : AWS::ACM::InventoryX509Details, "X509Details"

    # The certificate's health. CRITICAL to INFORMATIONAL is the highest
    # severity among the open findings of the series in which the
    # certificate is a current certificate. HEALTHY means rules apply and
    # none has an open finding. NOT_APPLICABLE means no rule applies to the
    # certificate. NOT_EVALUATED means its findings have not been evaluated
    # yet. SearchInventory returns it for every certificate.
    member highest_finding_severity : (AWS::ACM::CertificateHealthSeverity | ::String), "HighestFindingSeverity", converter: AWS::ACM::Converters::CertificateHealthSeverity

    # How many related resources the certificate has. These are the ACM
    # certificates, AWS Private Certificate Authority (AWS Private CA)
    # certificates, and AWS Private CA certificate authorities that
    # ListInventoryRelatedResources lists for it. It is a whole number, 0 or
    # more, with no upper bound. 0 means the certificate has none. It is
    # counted each time the inventory updates the certificate, so it can lag
    # the TotalCount of ListInventoryRelatedResources until the next update.
    # Absent when it has not been counted for this certificate.
    member related_resource_count : ::Int64, "RelatedResourceCount"

    define_shape_methods
  end

  # Who or what a certificate identifies.
  class InventoryCertificateIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names the certificate identifies, such as its DNS subject
    # alternative names. Holds at most the first 100 names.
    # HasAdditionalIdentifiers says whether there are more. For every name,
    # see SubjectAlternativeNames in the certificate's X509Details.
    member identifiers : ::Array(::String), "Identifiers", required: true

    # The subject distinguished name. Absent for a certificate without a
    # subject.
    member subject : ::String, "Subject"

    # Whether the certificate has more identifiers than are returned in
    # Identifiers. If true, only the first 100 are returned. If false,
    # Identifiers holds them all.
    member has_additional_identifiers : ::Bool, "HasAdditionalIdentifiers"

    define_shape_methods
  end

  # What kind of certificate a certificate is, for grouping counts. A
  # certificate has exactly one type. If more than one type applies, the
  # first in this order takes precedence: IMPORTED, ACME, PUBLIC_TLS,
  # PRIVATE_TLS, then OTHER. For example, a certificate exported from ACM
  # and imported again is IMPORTED. An ACME-managed ACM certificate is ACME,
  # never PUBLIC_TLS. Values can be added; clients must accept values they
  # do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryCertificateType, InventoryCertificateType,
    {PublicTls, "PUBLIC_TLS", "A publicly trusted certificate that ACM issued."},
    {PrivateTls, "PRIVATE_TLS", "A privately trusted certificate that ACM issued from AWS Private\nCertificate Authority (AWS Private CA)."},
    {Acme, "ACME", "A certificate that ACM issued and manages through Automatic Certificate\nManagement Environment (ACME)."},
    {Imported, "IMPORTED", "A certificate imported into ACM."},
    {Other, "OTHER", "Any other certificate, such as one that AWS Private CA issued outside ACM,\nor one that is held in neither ACM nor AWS Private CA."},
  )

  # The HIGHEST_FINDING_SEVERITY groups of one certificate type. They are
  # ranked like the aggregate's own groups. Groups with a count of 0 are
  # omitted, and the rest are ordered by Count, descending, and then by
  # Value, ascending. The NOT_EVALUATED group counts this type's
  # certificates whose findings have not been evaluated yet. This is
  # CertificateCount minus the type's evaluated groups, so the groups sum to
  # CertificateCount.
  class InventoryCertificateTypeGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certificate type these groups count.
    member certificate_type : (AWS::ACM::InventoryCertificateType | ::String), "CertificateType", converter: AWS::ACM::Converters::InventoryCertificateType, required: true

    # **Required.**
    # The number of certificates of this type in the organization's
    # inventory, evaluated or not. It comes from the same precomputed counts
    # as GetInventoryInsightsOutput.CertificateCount.
    member certificate_count : ::Int64, "CertificateCount", required: true

    # **Required.**
    # The severity groups of this certificate type, with the
    # CertificateHealthSeverity value as each group's Value.
    member groups : ::Array(AWS::ACM::InventoryAggregateGroup), "Groups", required: true

    define_shape_methods
  end

  # The organization's inventory configuration.
  class InventoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Regions collected from.
    member regional_scope : AWS::ACM::RegionalScope, "RegionalScope", required: true

    # **Required.**
    # The accounts collected from.
    member account_scope : AWS::ACM::AccountScope, "AccountScope", required: true

    # **Required.**
    # How many days inventory data is kept.
    member data_retention_days : ::Int32, "DataRetentionDays", required: true

    # **Required.**
    # Whether collection is on. After a DISABLED request while the
    # organization has an ACM plan, Status stays ENABLED until the plan ends
    # at the end of the billing period.
    member status : (AWS::ACM::InventoryStatus | ::String), "Status", converter: AWS::ACM::Converters::InventoryStatus, required: true

    # **Required.**
    # How far setup of the current configuration has progressed in the
    # organization's accounts.
    member provisioning_status : (AWS::ACM::ProvisioningStatus | ::String), "ProvisioningStatus", converter: AWS::ACM::Converters::ProvisioningStatus, required: true

    # **Required.**
    # The home Region: the Region where the configuration is managed. It is
    # the Region of the first PutInventoryConfiguration call.
    member home_region : ::String, "HomeRegion", required: true

    # **Required.**
    # The state of Certificate actions for organizations. Certificate
    # actions are the operations that act on certificates and certificate
    # authorities in the organization's member accounts, such as
    # RenewMemberCertificate. Status is DISABLED until certificate actions
    # are first turned on.
    member lifecycle_management : AWS::ACM::LifecycleManagementConfiguration, "LifecycleManagement", required: true

    # **Required.**
    # Certificate expiry notifications as stored. Until they are configured,
    # Enabled is false, LeadTimeDays is 7, and Frequency is ONCE.
    member expiry_notification : AWS::ACM::InventoryExpiryNotification, "ExpiryNotification", required: true

    # Why setup failed. Present only when ProvisioningStatus is FAILED.
    member provisioning_status_reason : AWS::ACM::ProvisioningStatusReason, "ProvisioningStatusReason"

    # The latest verification or delivery outcome for ExpiryNotification.
    # Absent while inventory Status is DISABLED or notifications are off.
    member last_delivery_status : AWS::ACM::InventoryNotificationDeliveryStatus, "LastDeliveryStatus"

    # The organization's ACM plan. Present while the organization has a plan
    # or one is being applied, and while a scheduled change is pending.
    # Absent when the organization has no plan. Only
    # GetInventoryConfiguration returns it. PutInventoryConfiguration never
    # does.
    member inventory_tier_configuration : AWS::ACM::InventoryTierConfiguration, "InventoryTierConfiguration"

    define_shape_methods
  end

  # Certificate expiry notifications for the organization. A notification is
  # sent at the chosen Frequency for each certificate that is not expired or
  # revoked and whose NotAfter is within LeadTimeDays.
  #
  # With Enabled true, the topic must be a standard (non-FIFO) Amazon SNS
  # topic in the management account and the home Region. It must also be in
  # the partition of the endpoint you call. PutInventoryConfiguration checks
  # only the ARN. Each save with Enabled true verifies the topic again after
  # the call returns. Nothing is delivered until LastDeliveryStatus is
  # VERIFIED.
  #
  # Notifications are sent only while inventory Status is ENABLED. The
  # setting is returned as saved.
  class InventoryExpiryNotification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether notifications are sent. Defaults to false. When true, Channel
    # and TopicArn are required.
    member enabled : ::Bool, "Enabled"

    # Where notifications are delivered. Set together with TopicArn.
    member channel : (AWS::ACM::InventoryNotificationChannel | ::String), "Channel", converter: AWS::ACM::Converters::InventoryNotificationChannel

    # The Amazon SNS topic to publish to. Set together with Channel.
    member topic_arn : ::String, "TopicArn"

    # Days before NotAfter that notifications start: 7, 30, 60, or 90.
    # Defaults to 7.
    member lead_time_days : ::Int32, "LeadTimeDays"

    # How often a notification is sent for a certificate within
    # LeadTimeDays. Defaults to ONCE.
    member frequency : (AWS::ACM::InventoryNotificationFrequency | ::String), "Frequency", converter: AWS::ACM::Converters::InventoryNotificationFrequency

    define_shape_methods
  end

  # Options for the EXPIRY_WINDOW aggregate. This aggregate has no options.
  class InventoryExpiryWindowOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # One condition on a certificate. Set exactly one member.
  module InventoryFilterPredicate
    module Readers
      define_variant_readers(
        {as_identifier, Variants::Identifier, ::String},
        {as_material_type, Variants::MaterialType, (AWS::ACM::MaterialType | ::String)},
        {as_account_id, Variants::AccountId, ::String},
        {as_region, Variants::Region, ::String},
        {as_issuance_type, Variants::IssuanceType, (AWS::ACM::IssuanceType | ::String)},
        {as_key_algorithm, Variants::KeyAlgorithm, (AWS::ACM::InventoryKeyAlgorithm | ::String)},
        {as_usage_status, Variants::UsageStatus, (AWS::ACM::InventoryUsageStatus | ::String)},
        {as_issuer, Variants::Issuer, ::String},
        {as_domain, Variants::Domain, AWS::ACM::DomainPredicate},
        {as_not_after, Variants::NotAfter, AWS::ACM::InventoryTimeRange},
        {as_related_resource_type, Variants::RelatedResourceType, (AWS::ACM::RelatedResourceType | ::String)},
        {as_highest_finding_severity, Variants::HighestFindingSeverity, (AWS::ACM::CertificateHealthSeverity | ::String)},
        {as_acm_certificate_arn, Variants::AcmCertificateArn, AWS::ACM::AcmCertificateArnPredicate},
        {as_pca_certificate_arn, Variants::PcaCertificateArn, ::String},
        {as_pca_certificate_authority_arn, Variants::PcaCertificateAuthorityArn, AWS::ACM::PrivateCaCertificateAuthorityArnPredicate},
        {as_issuer_words, Variants::IssuerWords, ::String},
        {as_signature_algorithm, Variants::SignatureAlgorithm, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Matches one certificate by its identifier. Used alone, it looks up a
      # single certificate.
      class Identifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches the certificate's material type.
      class MaterialType
        getter value : (AWS::ACM::MaterialType | ::String)

        def initialize(@value : (AWS::ACM::MaterialType | ::String))
        end

        include Readers
        override_variant_reader(as_material_type, (AWS::ACM::MaterialType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::MaterialType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::MaterialType.to_json(value, json)
        end
      end

      # Matches certificates with a related resource in this account. An
      # account outside the organization matches nothing. When you combine it
      # with Region, the account and the Region can come from different
      # related resources.
      class AccountId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_account_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches certificates with a related resource in this Region. When you
      # combine it with AccountId, the account and the Region can come from
      # different related resources.
      class Region
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_region, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches the certificate's X509Details.IssuanceType, not the issuance
      # type of a related resource.
      class IssuanceType
        getter value : (AWS::ACM::IssuanceType | ::String)

        def initialize(@value : (AWS::ACM::IssuanceType | ::String))
        end

        include Readers
        override_variant_reader(as_issuance_type, (AWS::ACM::IssuanceType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::IssuanceType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::IssuanceType.to_json(value, json)
        end
      end

      # Matches the certificate's key algorithm.
      class KeyAlgorithm
        getter value : (AWS::ACM::InventoryKeyAlgorithm | ::String)

        def initialize(@value : (AWS::ACM::InventoryKeyAlgorithm | ::String))
        end

        include Readers
        override_variant_reader(as_key_algorithm, (AWS::ACM::InventoryKeyAlgorithm | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::InventoryKeyAlgorithm.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::InventoryKeyAlgorithm.to_json(value, json)
        end
      end

      # IN_USE matches certificates observed in use; NOT_IN_USE matches
      # certificates with no observed usages.
      class UsageStatus
        getter value : (AWS::ACM::InventoryUsageStatus | ::String)

        def initialize(@value : (AWS::ACM::InventoryUsageStatus | ::String))
        end

        include Readers
        override_variant_reader(as_usage_status, (AWS::ACM::InventoryUsageStatus | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::InventoryUsageStatus.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::InventoryUsageStatus.to_json(value, json)
        end
      end

      # Matches the certificate's X509Details.Issuer distinguished name
      # exactly, including case. It does not match a certificate authority
      # ARN. To match part of the name, use IssuerWords.
      class Issuer
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_issuer, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches the certificate's DNS subject alternative names and subject
      # common name, without regard to case.
      class Domain
        getter value : AWS::ACM::DomainPredicate

        def initialize(@value : AWS::ACM::DomainPredicate)
        end

        include Readers
        override_variant_reader(as_domain, AWS::ACM::DomainPredicate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::DomainPredicate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches certificates whose NotAfter falls in the range.
      class NotAfter
        getter value : AWS::ACM::InventoryTimeRange

        def initialize(@value : AWS::ACM::InventoryTimeRange)
        end

        include Readers
        override_variant_reader(as_not_after, AWS::ACM::InventoryTimeRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryTimeRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches certificates with a related resource of this type. Usage
      # targets, such as load balancers, are not related resources.
      class RelatedResourceType
        getter value : (AWS::ACM::RelatedResourceType | ::String)

        def initialize(@value : (AWS::ACM::RelatedResourceType | ::String))
        end

        include Readers
        override_variant_reader(as_related_resource_type, (AWS::ACM::RelatedResourceType | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::RelatedResourceType.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::RelatedResourceType.to_json(value, json)
        end
      end

      # Matches the certificate's HighestFindingSeverity. NOT_EVALUATED
      # matches exactly the certificates whose findings have not been
      # evaluated yet.
      class HighestFindingSeverity
        getter value : (AWS::ACM::CertificateHealthSeverity | ::String)

        def initialize(@value : (AWS::ACM::CertificateHealthSeverity | ::String))
        end

        include Readers
        override_variant_reader(as_highest_finding_severity, (AWS::ACM::CertificateHealthSeverity | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::CertificateHealthSeverity.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::CertificateHealthSeverity.to_json(value, json)
        end
      end

      # Matches certificates by the ARN of a related ACM certificate. It can
      # match the certificate the ACM certificate holds now, or every
      # certificate it has held. The ARN is compared exactly, case included,
      # as ACM reports it.
      class AcmCertificateArn
        getter value : AWS::ACM::AcmCertificateArnPredicate

        def initialize(@value : AWS::ACM::AcmCertificateArnPredicate)
        end

        include Readers
        override_variant_reader(as_acm_certificate_arn, AWS::ACM::AcmCertificateArnPredicate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::AcmCertificateArnPredicate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches the certificate that AWS Private Certificate Authority (AWS
      # Private CA) issued with this certificate ARN. The ARN is compared
      # exactly, case included, as AWS Private CA reports it.
      class PcaCertificateArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_pca_certificate_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches certificates by the ARN of a related AWS Private CA
      # certificate authority. It can match the certificates the certificate
      # authority issued, or its own certificate. The ARN is compared exactly,
      # case included, as AWS Private CA reports it.
      class PcaCertificateAuthorityArn
        getter value : AWS::ACM::PrivateCaCertificateAuthorityArnPredicate

        def initialize(@value : AWS::ACM::PrivateCaCertificateAuthorityArnPredicate)
        end

        include Readers
        override_variant_reader(as_pca_certificate_authority_arn, AWS::ACM::PrivateCaCertificateAuthorityArnPredicate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::PrivateCaCertificateAuthorityArnPredicate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches certificates whose X509Details.Issuer distinguished name
      # contains every word of the value. Words can be in any order, and case
      # does not matter.
      #
      # Words are split the same way the inventory splits the issuer name: at
      # spaces and at punctuation, such as commas, equals signs, and hyphens.
      # Letters joined by a period, a colon, or an apostrophe stay one word,
      # such as example.com, x:y, or l'exemple. Each Chinese, Japanese, or
      # Korean (CJK) ideograph is a separate word.
      #
      # Each word must match a whole word of the name. For example, amazon rsa
      # and O=Amazon both match CN=Amazon RSA 2048 M03,O=Amazon,C=US, but amaz
      # does not.
      #
      # The value must hold at least one letter or digit, and at most 64
      # words. The IssuerWords values of one filter can hold at most 512 words
      # in total. Some characters, such as emoji, symbols, and ideographs,
      # each count as one word toward these limits. IssuerWords does not match
      # a certificate authority ARN.
      class IssuerWords
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_issuer_words, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Matches the certificate's X509Details.SignatureAlgorithm, such as
      # SHA256WITHRSA. The value is a free string, not a closed list. It is
      # compared in uppercase as a whole value, so sha256WithRSA matches
      # SHA256WITHRSA, but SHA256 matches nothing. Leading and trailing
      # whitespace is ignored. A certificate with no recorded signature
      # algorithm matches no value.
      class SignatureAlgorithm
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_signature_algorithm, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Identifier | Variants::MaterialType | Variants::AccountId | Variants::Region | Variants::IssuanceType | Variants::KeyAlgorithm | Variants::UsageStatus | Variants::Issuer | Variants::Domain | Variants::NotAfter | Variants::RelatedResourceType | Variants::HighestFindingSeverity | Variants::AcmCertificateArn | Variants::PcaCertificateArn | Variants::PcaCertificateAuthorityArn | Variants::IssuerWords | Variants::SignatureAlgorithm | Unknown

    define_variant_factories(
      {identifier, Identifier, ::String},
      {material_type, MaterialType, (AWS::ACM::MaterialType | ::String)},
      {account_id, AccountId, ::String},
      {region, Region, ::String},
      {issuance_type, IssuanceType, (AWS::ACM::IssuanceType | ::String)},
      {key_algorithm, KeyAlgorithm, (AWS::ACM::InventoryKeyAlgorithm | ::String)},
      {usage_status, UsageStatus, (AWS::ACM::InventoryUsageStatus | ::String)},
      {issuer, Issuer, ::String},
      {domain, Domain, AWS::ACM::DomainPredicate},
      {not_after, NotAfter, AWS::ACM::InventoryTimeRange},
      {related_resource_type, RelatedResourceType, (AWS::ACM::RelatedResourceType | ::String)},
      {highest_finding_severity, HighestFindingSeverity, (AWS::ACM::CertificateHealthSeverity | ::String)},
      {acm_certificate_arn, AcmCertificateArn, AWS::ACM::AcmCertificateArnPredicate},
      {pca_certificate_arn, PcaCertificateArn, ::String},
      {pca_certificate_authority_arn, PcaCertificateAuthorityArn, AWS::ACM::PrivateCaCertificateAuthorityArnPredicate},
      {issuer_words, IssuerWords, ::String},
      {signature_algorithm, SignatureAlgorithm, ::String},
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
                 when "Identifier"                 then Variants::Identifier.new(pull)
                 when "MaterialType"               then Variants::MaterialType.new(pull)
                 when "AccountId"                  then Variants::AccountId.new(pull)
                 when "Region"                     then Variants::Region.new(pull)
                 when "IssuanceType"               then Variants::IssuanceType.new(pull)
                 when "KeyAlgorithm"               then Variants::KeyAlgorithm.new(pull)
                 when "UsageStatus"                then Variants::UsageStatus.new(pull)
                 when "Issuer"                     then Variants::Issuer.new(pull)
                 when "Domain"                     then Variants::Domain.new(pull)
                 when "NotAfter"                   then Variants::NotAfter.new(pull)
                 when "RelatedResourceType"        then Variants::RelatedResourceType.new(pull)
                 when "HighestFindingSeverity"     then Variants::HighestFindingSeverity.new(pull)
                 when "AcmCertificateArn"          then Variants::AcmCertificateArn.new(pull)
                 when "PcaCertificateArn"          then Variants::PcaCertificateArn.new(pull)
                 when "PcaCertificateAuthorityArn" then Variants::PcaCertificateAuthorityArn.new(pull)
                 when "IssuerWords"                then Variants::IssuerWords.new(pull)
                 when "SignatureAlgorithm"         then Variants::SignatureAlgorithm.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InventoryFilterPredicate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InventoryFilterPredicate",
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
              in Variants::Identifier                 then "Identifier"
              in Variants::MaterialType               then "MaterialType"
              in Variants::AccountId                  then "AccountId"
              in Variants::Region                     then "Region"
              in Variants::IssuanceType               then "IssuanceType"
              in Variants::KeyAlgorithm               then "KeyAlgorithm"
              in Variants::UsageStatus                then "UsageStatus"
              in Variants::Issuer                     then "Issuer"
              in Variants::Domain                     then "Domain"
              in Variants::NotAfter                   then "NotAfter"
              in Variants::RelatedResourceType        then "RelatedResourceType"
              in Variants::HighestFindingSeverity     then "HighestFindingSeverity"
              in Variants::AcmCertificateArn          then "AcmCertificateArn"
              in Variants::PcaCertificateArn          then "PcaCertificateArn"
              in Variants::PcaCertificateAuthorityArn then "PcaCertificateAuthorityArn"
              in Variants::IssuerWords                then "IssuerWords"
              in Variants::SignatureAlgorithm         then "SignatureAlgorithm"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::InventoryFilterPredicate::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::InventoryFilterPredicate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::InventoryFilterPredicate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::InventoryFilterPredicate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::InventoryFilterPredicate.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter: one predicate, or And, Or, or Not over other statements. Set
  # exactly one member. An And or Or list holds 1 to 15 statements. Statements
  # nest at most 3 levels deep, and a filter holds at most 20 predicates in
  # total. The request's Filter is level 1. Each statement inside an And, Or,
  # or Not is one level deeper. For example, an And of Not statements that
  # each hold a predicate is 3 levels deep.
  module InventoryFilterStatement
    module Readers
      define_variant_readers(
        {as_and, Variants::And, ::Array(AWS::ACM::InventoryFilterStatement::Type)},
        {as_or, Variants::Or, ::Array(AWS::ACM::InventoryFilterStatement::Type)},
        {as_not, Variants::Not, AWS::ACM::InventoryFilterStatement::Type},
        {as_filter, Variants::Filter, AWS::ACM::InventoryFilterPredicate::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Matches certificates that match every statement.
      class And
        getter value : ::Array(AWS::ACM::InventoryFilterStatement::Type)

        def initialize(@value : ::Array(AWS::ACM::InventoryFilterStatement::Type))
        end

        include Readers
        override_variant_reader(as_and, ::Array(AWS::ACM::InventoryFilterStatement::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ACM::InventoryFilterStatement::Type
          pull.read_array { arr << AWS::ACM::InventoryFilterStatement.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::InventoryFilterStatement::JSONArrayConverter.to_json(value, json)
        end
      end

      # Matches certificates that match at least one statement.
      class Or
        getter value : ::Array(AWS::ACM::InventoryFilterStatement::Type)

        def initialize(@value : ::Array(AWS::ACM::InventoryFilterStatement::Type))
        end

        include Readers
        override_variant_reader(as_or, ::Array(AWS::ACM::InventoryFilterStatement::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::ACM::InventoryFilterStatement::Type
          pull.read_array { arr << AWS::ACM::InventoryFilterStatement.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::InventoryFilterStatement::JSONArrayConverter.to_json(value, json)
        end
      end

      # Matches certificates that do not match the statement.
      class Not
        getter value : AWS::ACM::InventoryFilterStatement::Type

        def initialize(@value : AWS::ACM::InventoryFilterStatement::Type)
        end

        include Readers
        override_variant_reader(as_not, AWS::ACM::InventoryFilterStatement::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryFilterStatement.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::InventoryFilterStatement.to_json(value, json)
        end
      end

      # Matches certificates that match the predicate.
      class Filter
        getter value : AWS::ACM::InventoryFilterPredicate::Type

        def initialize(@value : AWS::ACM::InventoryFilterPredicate::Type)
        end

        include Readers
        override_variant_reader(as_filter, AWS::ACM::InventoryFilterPredicate::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::InventoryFilterPredicate.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::InventoryFilterPredicate.to_json(value, json)
        end
      end
    end

    alias Type = Variants::And | Variants::Or | Variants::Not | Variants::Filter | Unknown

    define_variant_factories(
      {and, And, ::Array(AWS::ACM::InventoryFilterStatement::Type)},
      {or, Or, ::Array(AWS::ACM::InventoryFilterStatement::Type)},
      {not, Not, AWS::ACM::InventoryFilterStatement::Type},
      {filter, Filter, AWS::ACM::InventoryFilterPredicate::Type},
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
                 when "And"    then Variants::And.new(pull)
                 when "Or"     then Variants::Or.new(pull)
                 when "Not"    then Variants::Not.new(pull)
                 when "Filter" then Variants::Filter.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InventoryFilterStatement",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InventoryFilterStatement",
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
              in Variants::And    then "And"
              in Variants::Or     then "Or"
              in Variants::Not    then "Not"
              in Variants::Filter then "Filter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::InventoryFilterStatement::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::InventoryFilterStatement.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::InventoryFilterStatement.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::InventoryFilterStatement.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::InventoryFilterStatement.to_json(__v, json) } }
        end
      end
    end
  end

  # One open finding: a problem a rule found in what it evaluated. Only open
  # findings are returned, so a finding has no status.
  class InventoryFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the finding. It stays the same for the same rule and the
    # same evaluated subject, across evaluations and pages. Use it to
    # recognize a finding that is returned again. It is opaque: do not parse
    # it or build one.
    member finding_id : ::String, "FindingId", required: true

    # **Required.**
    # The identifier of the certificate whose findings were requested.
    member certificate_identifier : ::String, "CertificateIdentifier", required: true

    # **Required.**
    # The rule that produced the finding.
    member rule_id : (AWS::ACM::FindingRuleId | ::String), "RuleId", converter: AWS::ACM::Converters::FindingRuleId, required: true

    # **Required.**
    # How severe the finding is.
    member severity : (AWS::ACM::FindingSeverity | ::String), "Severity", converter: AWS::ACM::Converters::FindingSeverity, required: true

    # **Required.**
    # What the rule evaluated.
    member scope : AWS::ACM::FindingScope::Type, "Scope", converter: AWS::ACM::FindingScope, required: true

    # **Required.**
    # When the finding was opened or its content last changed, to the
    # second. A change in severity counts as a change in content. Evaluating
    # an unchanged finding again does not change this time.
    member evaluated_at : ::Time, "EvaluatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Why the rule fired, for a rule with more than one cause. FindingReason
    # lists which rules return which reasons. Absent for a rule with one
    # cause.
    member reason : (AWS::ACM::FindingReason | ::String), "Reason", converter: AWS::ACM::Converters::FindingReason

    # What the rule requires, up to 1,024 characters. Absent when the rule
    # does not describe it.
    member expected : ::String, "Expected"

    # What the rule found, up to 1,024 characters. Absent when the rule does
    # not describe it.
    member actual : ::String, "Actual"

    # How to resolve the finding, up to 1,024 characters. Absent when the
    # rule does not describe it.
    member remediation : ::String, "Remediation"

    define_shape_methods
  end

  # The second breakdown a HIGHEST_FINDING_SEVERITY aggregate can return.
  # Values can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryHighestFindingSeverityGroupBy, InventoryHighestFindingSeverityGroupBy,
    {CertificateType, "CERTIFICATE_TYPE", "Breaks the severity groups down by InventoryCertificateType."},
  )

  # Options for the HIGHEST_FINDING_SEVERITY aggregate.
  class InventoryHighestFindingSeverityOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Adds a second breakdown to the result. CERTIFICATE_TYPE returns the
    # severity groups of each certificate type, in CertificateTypeGroups.
    # These come from the same precomputed counts as Groups. The result is
    # FAILED until the organization's per-type counts have first been
    # computed. If you omit it, the result has only the severity groups.
    member group_by : (AWS::ACM::InventoryHighestFindingSeverityGroupBy | ::String), "GroupBy", converter: AWS::ACM::Converters::InventoryHighestFindingSeverityGroupBy

    define_shape_methods
  end

  # Options for the IN_USE aggregate. This aggregate has no options.
  class InventoryInUseOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Options for the ISSUANCE_TYPE aggregate. This aggregate has no options.
  class InventoryIssuanceTypeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The algorithm of a certificate's public key. Values can be added;
  # clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryKeyAlgorithm, InventoryKeyAlgorithm,
    {Rsa1024, "RSA_1024", "RSA with a 1024-bit key."},
    {Rsa2048, "RSA_2048", "RSA with a 2048-bit key."},
    {Rsa3072, "RSA_3072", "RSA with a 3072-bit key."},
    {Rsa4096, "RSA_4096", "RSA with a 4096-bit key."},
    {EcPrime256V1, "EC_prime256v1", "Elliptic curve P-256 (prime256v1)."},
    {EcSecp384R1, "EC_secp384r1", "Elliptic curve P-384 (secp384r1)."},
    {EcSecp521R1, "EC_secp521r1", "Elliptic curve P-521 (secp521r1)."},
    {Ed25519, "ED25519", "EdDSA with the Ed25519 curve."},
    {Ed448, "ED448", "EdDSA with the Ed448 curve."},
    {Other, "OTHER", "A key algorithm that has no value of its own in this list."},
  )

  # Options for the KEY_ALGORITHM aggregate. This aggregate has no options.
  class InventoryKeyAlgorithmOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Where expiry notifications are delivered. Values can be added; clients
  # must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryNotificationChannel, InventoryNotificationChannel,
    {Sns, "SNS", "An Amazon SNS topic."},
  )

  # The latest verification or delivery outcome for the configured topic.
  class InventoryNotificationDeliveryStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The latest outcome.
    member status : (AWS::ACM::InventoryNotificationDeliveryStatusCode | ::String), "Status", converter: AWS::ACM::Converters::InventoryNotificationDeliveryStatusCode, required: true

    # When Status last changed. Can be absent while PENDING_VERIFICATION.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Why verification or delivery failed. Present only for
    # VERIFICATION_FAILED and DELIVERY_FAILED.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The verification or delivery outcome for the configured topic. Values
  # can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryNotificationDeliveryStatusCode, InventoryNotificationDeliveryStatusCode,
    {PendingVerification, "PENDING_VERIFICATION", "The topic has not been verified since the latest save with Enabled true.\nNothing is delivered."},
    {Verified, "VERIFIED", "The topic accepted a verification message. Notifications are delivered."},
    {VerificationFailed, "VERIFICATION_FAILED", "The topic rejected the verification message, for example because its\npolicy or key policy does not allow AWS Certificate Manager to publish.\nNothing is delivered."},
    {Delivered, "DELIVERED", "The latest notification was delivered."},
    {DeliveryFailed, "DELIVERY_FAILED", "The latest notification could not be delivered. The configuration is kept."},
  )

  # How often a notification is sent for a certificate within LeadTimeDays.
  # Values can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryNotificationFrequency, InventoryNotificationFrequency,
    {Once, "ONCE", "One notification per certificate."},
    {Daily, "DAILY", "One notification per certificate each day."},
    {Weekly, "WEEKLY", "One notification per certificate each week."},
  )

  # Options for the REGION aggregate. This aggregate has no options.
  class InventoryRegionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An AWS Certificate Manager or AWS Private Certificate Authority (AWS
  # Private CA) resource that a certificate maps to.
  class InventoryRelatedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the resource.
    member resource_type : (AWS::ACM::RelatedResourceType | ::String), "ResourceType", converter: AWS::ACM::Converters::RelatedResourceType, required: true

    # **Required.**
    # The resource's ARN.
    member resource_arn : ::String, "ResourceArn", required: true

    # How AWS Certificate Manager holds the certificate. Present only for
    # ACM_CERTIFICATE.
    member issuance_type : (AWS::ACM::IssuanceType | ::String), "IssuanceType", converter: AWS::ACM::Converters::IssuanceType

    # Whether the ACM certificate still holds this certificate. Present only
    # for ACM_CERTIFICATE.
    member association_status : (AWS::ACM::InventoryAssociationStatus | ::String), "AssociationStatus", converter: AWS::ACM::Converters::InventoryAssociationStatus

    # What AWS Certificate Manager (ACM) or AWS Private Certificate
    # Authority (AWS Private CA) reported for the resource named by
    # ResourceArn, when the inventory last read it. The metadata's UpdatedAt
    # says when.
    #
    # It describes that resource, not necessarily this certificate. After a
    # renewal or reimport (AssociationStatus REPLACED), an ACM certificate's
    # metadata describes the certificate it holds now.
    #
    # It is a stored copy, not a live read, and can be as old as the
    # inventory's last read of the resource. Before you act on it, read ACM
    # or AWS Private CA in the owning account. Absent when the inventory
    # holds no read of the resource. Always absent for PCA_CERTIFICATE.
    member metadata : AWS::ACM::InventoryRelatedResourceMetadata::Type, "Metadata", converter: AWS::ACM::InventoryRelatedResourceMetadata

    define_shape_methods
  end

  # Metadata for a related resource. Exactly one member is set. The service sets the member that matches the resource's
  # ResourceType:
  # - AcmCertificate for ACM_CERTIFICATE.
  # - PcaCertificateAuthority for PCA_CERTIFICATE_AUTHORITY.
  #
  # Members can be added; clients must accept members they do not know.
  module InventoryRelatedResourceMetadata
    module Readers
      define_variant_readers(
        {as_acm_certificate, Variants::AcmCertificate, AWS::ACM::AcmMetadataCertificate},
        {as_pca_certificate_authority, Variants::PcaCertificateAuthority, AWS::ACM::PrivateCaMetadataCertificateAuthority},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Metadata of an ACM_CERTIFICATE, from ACM DescribeCertificate.
      class AcmCertificate
        getter value : AWS::ACM::AcmMetadataCertificate

        def initialize(@value : AWS::ACM::AcmMetadataCertificate)
        end

        include Readers
        override_variant_reader(as_acm_certificate, AWS::ACM::AcmMetadataCertificate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::AcmMetadataCertificate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata of a PCA_CERTIFICATE_AUTHORITY, from AWS Private Certificate
      # Authority (AWS Private CA) DescribeCertificateAuthority.
      class PcaCertificateAuthority
        getter value : AWS::ACM::PrivateCaMetadataCertificateAuthority

        def initialize(@value : AWS::ACM::PrivateCaMetadataCertificateAuthority)
        end

        include Readers
        override_variant_reader(as_pca_certificate_authority, AWS::ACM::PrivateCaMetadataCertificateAuthority)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::PrivateCaMetadataCertificateAuthority.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AcmCertificate | Variants::PcaCertificateAuthority | Unknown

    define_variant_factories(
      {acm_certificate, AcmCertificate, AWS::ACM::AcmMetadataCertificate},
      {pca_certificate_authority, PcaCertificateAuthority, AWS::ACM::PrivateCaMetadataCertificateAuthority},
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
                 when "AcmCertificate"          then Variants::AcmCertificate.new(pull)
                 when "PcaCertificateAuthority" then Variants::PcaCertificateAuthority.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InventoryRelatedResourceMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InventoryRelatedResourceMetadata",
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
              in Variants::AcmCertificate          then "AcmCertificate"
              in Variants::PcaCertificateAuthority then "PcaCertificateAuthority"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::InventoryRelatedResourceMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::InventoryRelatedResourceMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::InventoryRelatedResourceMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::InventoryRelatedResourceMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::InventoryRelatedResourceMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # The direction search results are sorted in. Values can be added; clients
  # must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventorySortOrder, InventorySortOrder,
    {Ascending, "ASCENDING", "Smallest or earliest first."},
    {Descending, "DESCENDING", "Largest or latest first."},
  )

  # Whether collection is on. Values can be added; clients must accept
  # values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryStatus, InventoryStatus,
    {Enabled, "ENABLED", "Collection is on."},
    {Disabled, "DISABLED", "Collection is off, and the configuration is kept. If the organization has\nan ACM plan, a DISABLED request keeps collection on until the plan ends at\nthe end of the billing period. Status stays ENABLED until then."},
  )

  # An AWS Certificate Manager (ACM) plan. This API calls the ACM plan the
  # inventory tier. An organization with no ACM plan has no
  # InventoryTierConfiguration. Values can be added; clients must accept
  # values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryTier, InventoryTier,
    {Essentials, "ESSENTIALS", "The Essentials plan."},
    {Pro, "PRO", "The Pro plan."},
  )

  # The organization's ACM plan, whether it is in effect yet, and any
  # scheduled change to it.
  class InventoryTierConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The plan in effect, or, while Status is PENDING, the plan being
    # applied.
    member tier : (AWS::ACM::InventoryTier | ::String), "Tier", converter: AWS::ACM::Converters::InventoryTier, required: true

    # **Required.**
    # PENDING while a requested plan is not yet in effect, usually for a few
    # seconds after PutInventoryConfiguration. ACTIVE after the plan takes
    # effect. A scheduled downgrade or end of the plan shows as ACTIVE with
    # a ScheduledChange.
    member status : (AWS::ACM::InventoryTierStatus | ::String), "Status", converter: AWS::ACM::Converters::InventoryTierStatus, required: true

    # A change that is scheduled but not yet in effect: a move to a lower
    # plan, or the end of the plan. Absent when no change is scheduled.
    member scheduled_change : AWS::ACM::InventoryTierScheduledChange, "ScheduledChange"

    define_shape_methods
  end

  # A scheduled change to the ACM plan: a move to a lower plan, or the end
  # of the plan. A move to a higher plan takes effect immediately, so it is
  # never scheduled.
  class InventoryTierScheduledChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When the change takes effect.
    member effective_at : ::Time, "EffectiveAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The lower plan that takes effect. Absent when the plan ends with no
    # plan to follow.
    member tier : (AWS::ACM::InventoryTier | ::String), "Tier", converter: AWS::ACM::Converters::InventoryTier

    define_shape_methods
  end

  # Whether a requested ACM plan is in effect. Values can be added; clients
  # must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryTierStatus, InventoryTierStatus,
    {Pending, "PENDING", "The plan was requested and is not yet in effect."},
    {Active, "ACTIVE", "The plan is in effect."},
  )

  # A time range that includes After and excludes Before. Set at least one
  # of them.
  class InventoryTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start of the range, included.
    member after : ::Time, "After", converter: AWS::JSON::EpochSecondsConverter

    # The end of the range, excluded. Must be later than After.
    member before : ::Time, "Before", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # One place where a certificate was observed in use. This is a record of
  # what was observed, not an AWS resource.
  class InventoryUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the certificate in use.
    member certificate_identifier : ::String, "CertificateIdentifier", required: true

    # **Required.**
    # Where the certificate is used.
    member target : AWS::ACM::UsageTarget::Type, "Target", converter: AWS::ACM::UsageTarget, required: true

    # **Required.**
    # When the certificate was last observed at the target, to the second.
    member last_observed_at : ::Time, "LastObservedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The account that holds the target. Absent when it is not known.
    member account_id : ::String, "AccountId"

    # The Region of the target. Absent for a global resource, such as an
    # Amazon CloudFront distribution, and when it is not known.
    member region : ::String, "Region"

    # Detail about a usage that a provider reported. Absent for a usage that
    # AWS Certificate Manager (ACM) reports.
    member agent_reported : AWS::ACM::AgentUsageDetail::Type, "AgentReported", converter: AWS::ACM::AgentUsageDetail

    define_shape_methods
  end

  # Whether a certificate was observed in use, as counted when it was last
  # collected. Values can be added; clients must accept values they do not
  # know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::InventoryUsageStatus, InventoryUsageStatus,
    {InUse, "IN_USE", "Observed in use at least once."},
    {NotInUse, "NOT_IN_USE", "No observed usages."},
  )

  # Details of an X.509 certificate.
  class InventoryX509Details
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The issuer distinguished name, exactly as in the certificate.
    member issuer : ::String, "Issuer", required: true

    # **Required.**
    # The serial number. Its format is not guaranteed: compare it, but do
    # not parse it. Its format can differ from the format ACM or AWS Private
    # CA reports for the same certificate.
    member serial_number : ::String, "SerialNumber", required: true

    # **Required.**
    # The start of the validity period.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the validity period.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The subject alternative names.
    member subject_alternative_names : ::Array(::String), "SubjectAlternativeNames", required: true

    # **Required.**
    # The algorithm of the certificate's public key.
    member key_algorithm : (AWS::ACM::InventoryKeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::ACM::Converters::InventoryKeyAlgorithm, required: true

    # **Required.**
    # How the certificate was issued or brought into AWS.
    member issuance_type : (AWS::ACM::IssuanceType | ::String), "IssuanceType", converter: AWS::ACM::Converters::IssuanceType, required: true

    # The algorithm the issuer used to sign the certificate, as read from
    # the certificate, such as SHA256WITHRSA or SHA384WITHECDSA. The values
    # are not a closed list. Certificates from any issuer can use any
    # signature algorithm, and new algorithms are added over time. Absent
    # when the algorithm was not recorded.
    member signature_algorithm : ::String, "SignatureAlgorithm"

    # The size of the public key in bits.
    member key_size_bits : ::Int32, "KeySizeBits"

    define_shape_methods
  end

  # How a certificate was issued or brought into AWS. Values can be added;
  # clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::IssuanceType, IssuanceType,
    {AmazonIssued, "AMAZON_ISSUED", "Issued by AWS Certificate Manager."},
    {PrivateCaIssued, "PRIVATE_CA_ISSUED", "Issued by AWS Certificate Manager (ACM) from a certificate authority in\nAWS Private Certificate Authority (AWS Private CA). ACM manages and renews\nit."},
    {Imported, "IMPORTED", "Issued elsewhere and imported into AWS Certificate Manager (ACM)."},
    {External, "EXTERNAL", "Issued elsewhere and observed in use, without being held in AWS\nCertificate Manager (ACM)."},
    {PrivateCaDirect, "PRIVATE_CA_DIRECT", "Issued by a certificate authority in AWS Private CA without ACM, such as\nthrough the AWS Private CA IssueCertificate operation. ACM does not manage\nor renew it."},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::KeyAlgorithm, KeyAlgorithm,
    {Rsa1024, "RSA_1024", ""},
    {Rsa2048, "RSA_2048", ""},
    {Rsa3072, "RSA_3072", ""},
    {Rsa4096, "RSA_4096", ""},
    {EcPrime256v1, "EC_prime256v1", ""},
    {EcSecp384r1, "EC_secp384r1", ""},
    {EcSecp521r1, "EC_secp521r1", ""},
  )

  # The Key Usage X.509 v3 extension defines the purpose of the public key
  # contained in the certificate.
  class KeyUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string value that contains a Key Usage extension name.
    member name : (AWS::ACM::KeyUsageName | ::String), "Name", converter: AWS::ACM::Converters::KeyUsageName

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::KeyUsageName, KeyUsageName,
    {DigitalSignature, "DIGITAL_SIGNATURE", ""},
    {NonRepudation, "NON_REPUDIATION", ""},
    {KeyEncipherment, "KEY_ENCIPHERMENT", ""},
    {DataEncipherment, "DATA_ENCIPHERMENT", ""},
    {KeyAgreement, "KEY_AGREEMENT", ""},
    {CertificateSigning, "CERTIFICATE_SIGNING", ""},
    {CrlSigning, "CRL_SIGNING", ""},
    {EnchiperOnly, "ENCIPHER_ONLY", ""},
    {DecipherOnly, "DECIPHER_ONLY", ""},
    {Any, "ANY", ""},
    {Custom, "CUSTOM", ""},
  )

  # Turns Certificate actions for organizations on or off. Certificate
  # actions are the operations that act on certificates and certificate
  # authorities in the organization's member accounts. To turn them on,
  # inventory Status must be ENABLED. Turning them on starts setting up the
  # access the service needs in every member account. Setup requires AWS
  # Organizations trusted access; if it is off, setup fails and
  # LifecycleManagement.ProvisioningStatus is FAILED.
  class LifecycleManagement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ENABLED turns Certificate actions for organizations on. DISABLED turns
    # them off.
    member status : (AWS::ACM::LifecycleManagementStatus | ::String), "Status", converter: AWS::ACM::Converters::LifecycleManagementStatus, required: true

    define_shape_methods
  end

  # Whether Certificate actions for organizations are on, and how far their
  # setup has progressed. Certificate actions are the operations that act on
  # certificates and certificate authorities in the organization's member
  # accounts, such as RenewMemberCertificate.
  class LifecycleManagementConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether Certificate actions for organizations are on. Certificate
    # actions are the operations that act on certificates and certificate
    # authorities in the organization's member accounts, such as
    # RenewMemberCertificate. DISABLED until they are first turned on.
    member status : (AWS::ACM::LifecycleManagementStatus | ::String), "Status", converter: AWS::ACM::Converters::LifecycleManagementStatus, required: true

    # **Required.**
    # How far setup of Certificate actions for organizations has progressed
    # in the organization's member accounts.
    member provisioning_status : (AWS::ACM::ProvisioningStatus | ::String), "ProvisioningStatus", converter: AWS::ACM::Converters::ProvisioningStatus, required: true

    # Why setup failed. Present only when ProvisioningStatus is FAILED.
    member provisioning_status_reason : AWS::ACM::ProvisioningStatusReason, "ProvisioningStatusReason"

    define_shape_methods
  end

  # Whether Certificate actions for organizations are on. Certificate
  # actions are the operations that act on certificates and certificate
  # authorities in the organization's member accounts, such as
  # RenewMemberCertificate. Values can be added; clients must accept values
  # they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::LifecycleManagementStatus, LifecycleManagementStatus,
    {Enabled, "ENABLED", "Certificate actions are on."},
    {Disabled, "DISABLED", "Certificate actions are off."},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An ACM quota has been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListAcmeAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token for pagination.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    define_shape_methods
  end

  class ListAcmeAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ACME accounts.
    member acme_accounts : ::Array(AWS::ACM::AcmeAccountSummary), "AcmeAccounts"

    # A token for pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " acme_accounts="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAcmeDomainValidationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token for pagination.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    define_shape_methods
  end

  class ListAcmeDomainValidationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of domain validations.
    member acme_domain_validations : ::Array(AWS::ACM::AcmeDomainValidationSummary), "AcmeDomainValidations"

    # A token for pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAcmeEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token for pagination.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAcmeEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of ACME endpoints.
    member acme_endpoints : ::Array(AWS::ACM::AcmeEndpointSummary), "AcmeEndpoints"

    # A token for pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAcmeExternalAccountBindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token for pagination.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    define_shape_methods
  end

  class ListAcmeExternalAccountBindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of external account bindings.
    member external_account_bindings : ::Array(AWS::ACM::AcmeExternalAccountBindingSummary), "ExternalAccountBindings"

    # A token for pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCertificateDomainValidationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the certificate for which to list
    # domain validation summaries.
    member certificate_arn : ::String, "CertificateArn", required: true

    # A token returned by a previous call to
    # `ListCertificateDomainValidations`. If the number of results exceeds
    # `MaxItems`, use this token to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of domain validation summaries to return. If you
    # don't specify a value, the default is 1000.
    member max_items : ::Int32, "MaxItems"

    define_shape_methods
  end

  class ListCertificateDomainValidationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of DomainValidationSummary objects, one for each domain on the
    # certificate. Each object contains the domain name and its active and
    # requested validation configurations.
    member domain_validation_summary_list : ::Array(AWS::ACM::DomainValidationSummary), "DomainValidationSummaryList"

    # If the number of results exceeds `MaxItems`, this token is included in
    # the response. Use this token in a subsequent
    # `ListCertificateDomainValidations` request to retrieve the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter the certificate list by status value.
    member certificate_statuses : ::Array((AWS::ACM::CertificateStatus | ::String)), "CertificateStatuses", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::CertificateStatus)

    # Filter the certificate list by certificate key pair origin. Specify
    # one or more `CertificateKeyPairOrigin` values. Default filtering
    # returns only certificates with key pair origin of `AWS_MANAGED` and
    # `CUSTOMER_PROVIDED`.
    member certificate_key_pair_origins : ::Array((AWS::ACM::CertificateKeyPairOrigin | ::String)), "CertificateKeyPairOrigins", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::CertificateKeyPairOrigin)

    # Filter the certificate list by root hierarchy type. Specify one or
    # more `RootHierarchyType` values. By default, this action does not
    # return certificates with a `RootHierarchyType` of `N2_AMAZON_MANAGED`
    # or `N2_SFG2_AMAZON_MANAGED`. To list only Amazon N2 certificates,
    # specify one or both of these values in the `RootHierarchyTypes`
    # filter.
    member root_hierarchy_types : ::Array((AWS::ACM::RootHierarchyType | ::String)), "RootHierarchyTypes", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::RootHierarchyType)

    # Filter the certificate list. For more information, see the Filters
    # structure.
    member includes : AWS::ACM::Filters, "Includes"

    # Use this parameter only when paginating results and only in a
    # subsequent request after you receive a response with truncated
    # results. Set it to the value of `NextToken` from the response you just
    # received.
    member next_token : ::String, "NextToken"

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response. If additional items exist
    # beyond the number you specify, the `NextToken` element is sent in the
    # response. Use this `NextToken` value in a subsequent request to
    # retrieve additional items.
    member max_items : ::Int32, "MaxItems"

    # Specifies the field to sort results by. If you specify `SortBy`, you
    # must also specify `SortOrder`.
    member sort_by : (AWS::ACM::SortBy | ::String), "SortBy", converter: AWS::ACM::Converters::SortBy

    # Specifies the order of sorted results. If you specify `SortOrder`, you
    # must also specify `SortBy`.
    member sort_order : (AWS::ACM::SortOrder | ::String), "SortOrder", converter: AWS::ACM::Converters::SortOrder

    define_shape_methods
  end

  class ListCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When the list is truncated, this value is present and contains the
    # value to use for the `NextToken` parameter in a subsequent pagination
    # request.
    member next_token : ::String, "NextToken"

    # A list of ACM certificates.
    member certificate_summary_list : ::Array(AWS::ACM::CertificateSummary), "CertificateSummaryList"

    define_shape_methods
  end

  class ListInventoryFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the certificate whose findings to list, as
    # SearchInventory returns it.
    member certificate_identifier : ::String, "CertificateIdentifier", required: true

    # Return only findings of this severity. Omit it to return findings of
    # every severity.
    member severity : (AWS::ACM::FindingSeverity | ::String), "Severity", converter: AWS::ACM::Converters::FindingSeverity

    # The maximum number of findings to return, 1 to 100. Defaults to 25.
    member max_results : ::Int32, "MaxResults"

    # The NextToken from the previous response, to read the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInventoryFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The findings on this page. They are sorted by severity, highest first,
    # then by RuleId in alphabetical order, then in an order unique to each
    # finding. A later page can start with findings that changed since the
    # first page was returned. A changed finding that sorts before the
    # position the NextToken records is returned again once, with its new
    # values.
    member findings : ::Array(AWS::ACM::InventoryFinding), "Findings", required: true

    # **Required.**
    # The certificate's health, as SearchInventory reports it. It is the
    # highest severity among the certificate's open findings, HEALTHY, or
    # NOT_APPLICABLE. It is NOT_EVALUATED when the certificate's findings
    # have not been evaluated yet.
    member highest_finding_severity : (AWS::ACM::CertificateHealthSeverity | ::String), "HighestFindingSeverity", converter: AWS::ACM::Converters::CertificateHealthSeverity, required: true

    # **Required.**
    # How many findings match in total, not only on this page. Counted when
    # each page is read, so it can change between pages if the inventory
    # changes.
    member total_count : ::Int64, "TotalCount", required: true

    # **Required.**
    # Whether TotalCount is exact or a lower bound.
    member total_count_relation : (AWS::ACM::TotalCountRelation | ::String), "TotalCountRelation", converter: AWS::ACM::Converters::TotalCountRelation, required: true

    # Pass this value as NextToken to read the next page. Absent on the last
    # page. The token is opaque; do not parse or build one. A later page
    # also returns any finding that changed after the first page was
    # returned.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInventoryRelatedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the certificate whose related resources to list, as
    # SearchInventory returns it.
    member certificate_identifier : ::String, "CertificateIdentifier", required: true

    # The maximum number of related resources to return, 1 to 100. Defaults
    # to 25.
    member max_results : ::Int32, "MaxResults"

    # The NextToken from the previous response, to read the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInventoryRelatedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The related resources on this page, sorted by ResourceArn in ascending
    # order.
    member related_resources : ::Array(AWS::ACM::InventoryRelatedResource), "RelatedResources", required: true

    # **Required.**
    # How many related resources the certificate has in total, not only on
    # this page. Counted when each page is read, so it can change between
    # pages if the inventory changes.
    member total_count : ::Int64, "TotalCount", required: true

    # **Required.**
    # Whether TotalCount is exact or a lower bound.
    member total_count_relation : (AWS::ACM::TotalCountRelation | ::String), "TotalCountRelation", converter: AWS::ACM::Converters::TotalCountRelation, required: true

    # Pass this value as NextToken to read the next page. Absent on the last
    # page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInventoryUsagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the certificate whose usages to list, as
    # SearchInventory returns it.
    member certificate_identifier : ::String, "CertificateIdentifier", required: true

    # The maximum number of usages to return, 1 to 100. Defaults to 25.
    member max_results : ::Int32, "MaxResults"

    # The NextToken from the previous response, to read the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInventoryUsagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The usages on this page, sorted by target in ascending order.
    member usages : ::Array(AWS::ACM::InventoryUsage), "Usages", required: true

    # **Required.**
    # How many usages the certificate has in total, not only on this page.
    # Counted when each page is read, so it can change between pages if the
    # inventory changes.
    member total_count : ::Int64, "TotalCount", required: true

    # **Required.**
    # Whether TotalCount is exact or a lower bound.
    member total_count_relation : (AWS::ACM::TotalCountRelation | ::String), "TotalCountRelation", converter: AWS::ACM::Converters::TotalCountRelation, required: true

    # Pass this value as NextToken to read the next page. Absent on the last
    # page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String that contains the ARN of the ACM certificate for which you want
    # to list the tags. This must have the following form:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class ListTagsForCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value pairs that define the applied tags.
    member tags : ::Array(AWS::ACM::Tag), "Tags"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the ACM resource for which to list tags.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Array(AWS::ACM::Tag), "Tags"

    define_shape_methods
  end

  # The kind of certificate material. Values can be added; clients must
  # accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::MaterialType, MaterialType,
    {X509Certificate, "X509_CERTIFICATE", "An X.509 certificate."},
  )

  # Defines a custom ASN.1 X.400 `GeneralName` using an object identifier
  # (OID) and value. For more information, see NIST's definition of [Object
  # Identifier
  # (OID)](https://csrc.nist.gov/glossary/term/Object_Identifier).
  class OtherName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies an OID.
    member object_identifier : ::String, "ObjectIdentifier"

    # Specifies an OID value.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Contains details about the prevalidation configuration.
  module PrevalidationDetails
    module Readers
      define_variant_readers(
        {as_dns_prevalidation, Variants::DnsPrevalidation, AWS::ACM::DnsPrevalidationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # DNS-based prevalidation details.
      class DnsPrevalidation
        getter value : AWS::ACM::DnsPrevalidationDetails

        def initialize(@value : AWS::ACM::DnsPrevalidationDetails)
        end

        include Readers
        override_variant_reader(as_dns_prevalidation, AWS::ACM::DnsPrevalidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::DnsPrevalidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DnsPrevalidation | Unknown

    define_variant_factories(
      {dns_prevalidation, DnsPrevalidation, AWS::ACM::DnsPrevalidationDetails},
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
                 when "DnsPrevalidation" then Variants::DnsPrevalidation.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrevalidationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrevalidationDetails",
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
              in Variants::DnsPrevalidation then "DnsPrevalidation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::PrevalidationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::PrevalidationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::PrevalidationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::PrevalidationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::PrevalidationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies prevalidation options for domain validation.
  module PrevalidationOptions
    module Readers
      define_variant_readers(
        {as_dns_prevalidation, Variants::DnsPrevalidation, AWS::ACM::DnsPrevalidationOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # DNS-based prevalidation options.
      class DnsPrevalidation
        getter value : AWS::ACM::DnsPrevalidationOptions

        def initialize(@value : AWS::ACM::DnsPrevalidationOptions)
        end

        include Readers
        override_variant_reader(as_dns_prevalidation, AWS::ACM::DnsPrevalidationOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::DnsPrevalidationOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DnsPrevalidation | Unknown

    define_variant_factories(
      {dns_prevalidation, DnsPrevalidation, AWS::ACM::DnsPrevalidationOptions},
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
                 when "DnsPrevalidation" then Variants::DnsPrevalidation.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrevalidationOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrevalidationOptions",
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
              in Variants::DnsPrevalidation then "DnsPrevalidation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::PrevalidationOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::PrevalidationOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::PrevalidationOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::PrevalidationOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::PrevalidationOptions.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::PrevalidationType, PrevalidationType,
    {DnsPrevalidation, "DNS_PREVALIDATION", "**Deprecated since 2026-12-16.** This value is deprecated. Use DNS instead."},
    {Dns, "DNS", ""},
  )

  # An AWS Private Certificate Authority (AWS Private CA) certificate
  # authority ARN and how certificates relate to it. ISSUED_BY matches the
  # certificates the certificate authority issued. CA_CERTIFICATE matches
  # the certificate authority's own certificate. Both reflect the inventory
  # as of its last update of each certificate. An ARN the inventory has not
  # collected matches nothing.
  class PrivateCaCertificateAuthorityArnPredicate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the AWS Private CA certificate authority.
    member value : ::String, "Value", required: true

    # **Required.**
    # How a matching certificate relates to the certificate authority.
    member relationship : (AWS::ACM::PrivateCaCertificateAuthorityRelationship | ::String), "Relationship", converter: AWS::ACM::Converters::PrivateCaCertificateAuthorityRelationship, required: true

    define_shape_methods
  end

  # How a certificate relates to an AWS Private Certificate Authority (AWS
  # Private CA) certificate authority. Values can be added; clients must
  # accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaCertificateAuthorityRelationship, PrivateCaCertificateAuthorityRelationship,
    {IssuedBy, "ISSUED_BY", "The certificate authority issued the certificate."},
    {CaCertificate, "CA_CERTIFICATE", "The certificate is the certificate authority's own certificate."},
  )

  # The status of a certificate authority. For what each value means, see
  # CertificateAuthorityStatus in the AWS Private Certificate Authority API
  # Reference. Values can be added; clients must accept values they do not
  # know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaCertificateAuthorityStatus, PrivateCaCertificateAuthorityStatus,
    {Creating, "CREATING", ""},
    {PendingCertificate, "PENDING_CERTIFICATE", ""},
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
    {Disabled, "DISABLED", ""},
    {Expired, "EXPIRED", ""},
    {Failed, "FAILED", ""},
  )

  # Whether a certificate authority is a root or a subordinate. For what
  # each value means, see CertificateAuthorityType in the AWS Private
  # Certificate Authority API Reference. Values can be added; clients must
  # accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaCertificateAuthorityType, PrivateCaCertificateAuthorityType,
    {Root, "ROOT", ""},
    {Subordinate, "SUBORDINATE", ""},
  )

  # What certificates a certificate authority issues. For what each value
  # means, see CertificateAuthorityUsageMode in the AWS Private Certificate
  # Authority API Reference. Values can be added; clients must accept values
  # they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaCertificateAuthorityUsageMode, PrivateCaCertificateAuthorityUsageMode,
    {GeneralPurpose, "GENERAL_PURPOSE", ""},
    {ShortLivedCertificate, "SHORT_LIVED_CERTIFICATE", ""},
  )

  # A certificate authority's certificate revocation list (CRL), as in the
  # CrlConfiguration type of AWS Private Certificate Authority (AWS Private
  # CA). For details, see CrlConfiguration in the AWS Private CA API
  # Reference. AWS Private CA writes CRLs to the Amazon S3 bucket named by
  # S3BucketName in its own CrlConfiguration, which you set with AWS Private
  # CA in the member account.
  class PrivateCaCrlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether the certificate authority publishes a CRL.
    member enabled : ::Bool, "Enabled", required: true

    # How many days a published CRL is valid, 1 to 5,000.
    member expiration_in_days : ::Int32, "ExpirationInDays"

    # A DNS name that certificates name as the CRL distribution point in
    # place of the Amazon S3 bucket's name.
    member custom_cname : ::String, "CustomCname"

    # Who can read the CRL object in the Amazon S3 bucket.
    member s3_object_acl : (AWS::ACM::PrivateCaS3ObjectAcl | ::String), "S3ObjectAcl", converter: AWS::ACM::Converters::PrivateCaS3ObjectAcl

    # Whether certificates the certificate authority issues name the CRL
    # distribution point.
    member crl_distribution_point_extension_configuration : AWS::ACM::PrivateCaCrlDistributionPointExtensionConfiguration, "CrlDistributionPointExtensionConfiguration"

    # Whether the certificate authority publishes one complete CRL or
    # partitioned CRLs.
    member crl_type : (AWS::ACM::PrivateCaCrlType | ::String), "CrlType", converter: AWS::ACM::Converters::PrivateCaCrlType

    # The path of the CRL in the Amazon S3 bucket.
    member custom_path : ::String, "CustomPath"

    define_shape_methods
  end

  # Whether issued certificates name the CRL distribution point, as in the
  # CrlDistributionPointExtensionConfiguration type of AWS Private
  # Certificate Authority (AWS Private CA).
  class PrivateCaCrlDistributionPointExtensionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When true, certificates the certificate authority issues leave out the
    # CRL distribution point extension.
    member omit_extension : ::Bool, "OmitExtension", required: true

    define_shape_methods
  end

  # Whether a certificate authority publishes one CRL or several. For what
  # each value means, see CrlType in the AWS Private Certificate Authority
  # API Reference. Values can be added; clients must accept values they do
  # not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaCrlType, PrivateCaCrlType,
    {Complete, "COMPLETE", ""},
    {Partitioned, "PARTITIONED", ""},
  )

  # How a certificate authority's private key is stored. For what each value
  # means, see KeyStorageSecurityStandard in the AWS Private Certificate
  # Authority API Reference. Values can be added; clients must accept values
  # they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaKeyStorageSecurityStandard, PrivateCaKeyStorageSecurityStandard,
    {Fips1402Level2OrHigher, "FIPS_140_2_LEVEL_2_OR_HIGHER", ""},
    {Fips1402Level3OrHigher, "FIPS_140_2_LEVEL_3_OR_HIGHER", ""},
    {CcpcLevel1OrHigher, "CCPC_LEVEL_1_OR_HIGHER", ""},
  )

  # What AWS Private Certificate Authority (AWS Private CA)
  # DescribeCertificateAuthority reported for a certificate authority when
  # the inventory read it. Members keep the names AWS Private CA uses in
  # CertificateAuthority. A member is absent when AWS Private CA did not
  # report it in that read.
  class PrivateCaMetadataCertificateAuthority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When the inventory last read this from AWS Private CA, in UTC. This is
    # the inventory's time, not a time AWS Private CA reports.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # AWS Private CA Status: where the certificate authority is in its
    # lifecycle. Some values might never appear here, because the inventory
    # records only the certificate authorities it tracks.
    member status : (AWS::ACM::PrivateCaMetadataCertificateAuthorityStatus | ::String), "Status", converter: AWS::ACM::Converters::PrivateCaMetadataCertificateAuthorityStatus

    # AWS Private CA Type: root or subordinate.
    member type_ : (AWS::ACM::PrivateCaCertificateAuthorityType | ::String), "Type", converter: AWS::ACM::Converters::PrivateCaCertificateAuthorityType

    # AWS Private CA UsageMode: what certificates the certificate authority
    # issues.
    member usage_mode : (AWS::ACM::PrivateCaCertificateAuthorityUsageMode | ::String), "UsageMode", converter: AWS::ACM::Converters::PrivateCaCertificateAuthorityUsageMode

    # AWS Private CA KeyStorageSecurityStandard: how the certificate
    # authority's private key is stored.
    member key_storage_security_standard : (AWS::ACM::PrivateCaKeyStorageSecurityStandard | ::String), "KeyStorageSecurityStandard", converter: AWS::ACM::Converters::PrivateCaKeyStorageSecurityStandard

    # AWS Private CA Serial: the serial number of the certificate
    # authority's certificate, as AWS Private CA reports it.
    member serial : ::String, "Serial"

    # AWS Private CA NotBefore: the start of the validity period of the
    # certificate authority's certificate.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter

    # AWS Private CA NotAfter: the end of the validity period of the
    # certificate authority's certificate.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter

    # AWS Private CA CreatedAt: when the certificate authority was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # AWS Private CA LastStateChangeAt: when the certificate authority's
    # Status last changed.
    member last_state_change_at : ::Time, "LastStateChangeAt", converter: AWS::JSON::EpochSecondsConverter

    # AWS Private CA RestorableUntil: until when a deleted certificate
    # authority can be restored. Present only when Status is DELETED.
    member restorable_until : ::Time, "RestorableUntil", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Where a certificate authority is in its lifecycle. For what each value
  # means, see CertificateAuthorityStatus in the AWS Private Certificate
  # Authority API Reference. Values can be added; clients must accept values
  # they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaMetadataCertificateAuthorityStatus, PrivateCaMetadataCertificateAuthorityStatus,
    {Creating, "CREATING", ""},
    {PendingCertificate, "PENDING_CERTIFICATE", ""},
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
    {Disabled, "DISABLED", ""},
    {Expired, "EXPIRED", ""},
    {Failed, "FAILED", ""},
  )

  # A certificate authority's Online Certificate Status Protocol (OCSP)
  # support, as in the OcspConfiguration type of AWS Private Certificate
  # Authority (AWS Private CA). For details, see OcspConfiguration in the
  # AWS Private CA API Reference.
  class PrivateCaOcspConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether the certificate authority answers OCSP requests.
    member enabled : ::Bool, "Enabled", required: true

    # A DNS name that certificates name as the OCSP responder in place of
    # the AWS Private CA endpoint.
    member ocsp_custom_cname : ::String, "OcspCustomCname"

    define_shape_methods
  end

  # How a certificate authority publishes revocation information, as in the
  # RevocationConfiguration type of AWS Private Certificate Authority (AWS
  # Private CA). For details, see RevocationConfiguration in the AWS Private
  # CA API Reference.
  class PrivateCaRevocationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificate revocation list (CRL) the certificate authority
    # maintains, if any.
    member crl_configuration : AWS::ACM::PrivateCaCrlConfiguration, "CrlConfiguration"

    # The Online Certificate Status Protocol (OCSP) support the certificate
    # authority provides, if any.
    member ocsp_configuration : AWS::ACM::PrivateCaOcspConfiguration, "OcspConfiguration"

    define_shape_methods
  end

  # Why a certificate is revoked. For what each value means, see
  # RevocationReason in the AWS Private Certificate Authority API Reference.
  # Values can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaRevocationReason, PrivateCaRevocationReason,
    {Unspecified, "UNSPECIFIED", ""},
    {KeyCompromise, "KEY_COMPROMISE", ""},
    {CertificateAuthorityCompromise, "CERTIFICATE_AUTHORITY_COMPROMISE", ""},
    {AffiliationChanged, "AFFILIATION_CHANGED", ""},
    {Superseded, "SUPERSEDED", ""},
    {CessationOfOperation, "CESSATION_OF_OPERATION", ""},
    {PrivilegeWithdrawn, "PRIVILEGE_WITHDRAWN", ""},
    {AACompromise, "A_A_COMPROMISE", ""},
  )

  # Who can read the CRL object in its Amazon S3 bucket. For what each value
  # means, see S3ObjectAcl in the AWS Private Certificate Authority API
  # Reference. Values can be added; clients must accept values they do not
  # know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::PrivateCaS3ObjectAcl, PrivateCaS3ObjectAcl,
    {PublicRead, "PUBLIC_READ", ""},
    {BucketOwnerFullControl, "BUCKET_OWNER_FULL_CONTROL", ""},
  )

  # How far setup of a feature has progressed across the organization's
  # accounts. Values can be added; clients must accept values they do not
  # know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::ProvisioningStatus, ProvisioningStatus,
    {Enabling, "ENABLING", "The feature is being set up in the organization's accounts."},
    {Enabled, "ENABLED", "The feature is set up in every account in scope."},
    {Disabling, "DISABLING", "The feature is being removed from the organization's accounts."},
    {Disabled, "DISABLED", "The feature is not set up."},
    {Failed, "FAILED", "Setup or removal stopped. ProvisioningStatusReason says why."},
  )

  # Why provisioning failed.
  class ProvisioningStatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cause, as a code.
    member code : (AWS::ACM::ProvisioningStatusReasonCode | ::String), "Code", converter: AWS::ACM::Converters::ProvisioningStatusReasonCode, required: true

    # The cause and what to do about it, for a person to read.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The cause of a provisioning failure. Values can be added; clients must
  # accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::ProvisioningStatusReasonCode, ProvisioningStatusReasonCode,
    {TrustedAccessDisabled, "TRUSTED_ACCESS_DISABLED", "AWS Organizations trusted access for AWS Certificate Manager is turned\noff."},
    {InternalFailure, "INTERNAL_FAILURE", "Setup or removal stopped for a reason that has no code of its own. The\nmessage describes the cause. For example, a requested opt-in Region is not\nenabled in the management account or the delegated administrator account.\nThe message then names that account and each Region that is not enabled.\nAfter the account enables those Regions, call PutInventoryConfiguration\nagain with Status ENABLED to retry setup."},
  )

  # Configuration for a public certificate authority.
  class PublicCertificateAuthority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key algorithms allowed for certificates issued by this certificate
    # authority.
    member allowed_key_algorithms : ::Array((AWS::ACM::PublicKeyAlgorithm | ::String)), "AllowedKeyAlgorithms", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::PublicKeyAlgorithm)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::PublicKeyAlgorithm, PublicKeyAlgorithm,
    {Rsa2048, "RSA_2048", ""},
    {EcPrime256V1, "EC_prime256v1", ""},
    {EcSecp384R1, "EC_secp384r1", ""},
  )

  class PutAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies expiration events associated with an account.
    member expiry_events : AWS::ACM::ExpiryEventsConfiguration, "ExpiryEvents"

    # **Required.**
    # Customer-chosen string used to distinguish between calls to
    # `PutAccountConfiguration`. Idempotency tokens time out after one hour.
    # If you call `PutAccountConfiguration` multiple times with the same
    # unexpired idempotency token, ACM treats it as the same request and
    # returns the original result. If you change the idempotency token for
    # each call, ACM treats each call as a new request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods
  end

  class PutInventoryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Regions to collect from.
    member regional_scope : AWS::ACM::RegionalScope, "RegionalScope", required: true

    # **Required.**
    # The accounts to collect from.
    member account_scope : AWS::ACM::AccountScope, "AccountScope", required: true

    # How many days inventory data is kept, 90 to 365. When omitted,
    # retention is set to 90 days, even if a different value is stored.
    member data_retention_days : ::Int32, "DataRetentionDays"

    # **Required.**
    # ENABLED turns collection on. DISABLED turns collection off and keeps
    # an existing configuration.
    #
    # If the organization has an ACM plan, DISABLED instead ends the plan at
    # the end of the billing period. Collection stays on until then, and the
    # configuration's Status stays ENABLED. To see when the plan ends, read
    # InventoryTierConfiguration.ScheduledChange with
    # GetInventoryConfiguration. Certificate actions for organizations still
    # turn off immediately. Without a plan, DISABLED turns collection off
    # immediately.
    #
    # DISABLED cannot create the organization's first configuration.
    member status : (AWS::ACM::InventoryStatus | ::String), "Status", converter: AWS::ACM::Converters::InventoryStatus, required: true

    # Turns Certificate actions for organizations on or off. Certificate
    # actions are the operations that act on certificates and certificate
    # authorities in the organization's member accounts, such as
    # RenewMemberCertificate. Omit it to keep the stored value.
    member lifecycle_management : AWS::ACM::LifecycleManagement, "LifecycleManagement"

    # Certificate expiry notifications. Omit it to keep the stored setting.
    # Set Enabled to false to turn notifications off. Members you leave out
    # of ExpiryNotification take their defaults.
    member expiry_notification : AWS::ACM::InventoryExpiryNotification, "ExpiryNotification"

    # The organization's ACM plan: Essentials or Pro. This API calls the ACM
    # plan the inventory tier. Omit it to keep the current plan. With Status
    # ENABLED, this is the plan to subscribe to. While the organization has
    # no plan, such as on the first call, a call with Status ENABLED must
    # name one. Otherwise, it returns ValidationException. With Status
    # DISABLED, it is ignored, and the plan ends at the end of the billing
    # period.
    #
    # Only the organization's management account can start, change, or end
    # the plan. A delegated administrator call that would do so returns
    # AccessDeniedException, even when its IAM policy allows the action.
    # PutInventoryConfiguration never returns the plan.
    #
    # A template or script that always sends the same plan undoes a plan set
    # another way. For example, it changes an upgrade made in the console
    # back to the plan it sends. To leave the plan as it is, omit
    # InventoryTier.
    member inventory_tier : (AWS::ACM::InventoryTier | ::String), "InventoryTier", converter: AWS::ACM::Converters::InventoryTier

    define_shape_methods
  end

  class PutInventoryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration as stored.
    member configuration : AWS::ACM::InventoryConfiguration, "Configuration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::RecordType, RecordType,
    {Cname, "CNAME", ""},
  )

  # The Regions to collect from.
  class RegionalScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # How the Regions list is applied.
    member mode : (AWS::ACM::RegionalScopeMode | ::String), "Mode", converter: AWS::ACM::Converters::RegionalScopeMode, required: true

    # The Regions to include or exclude. Required when Mode is INCLUDE or
    # EXCLUDE, and not allowed when Mode is ALL_REGIONS.
    member regions : ::Array(::String), "Regions"

    define_shape_methods
  end

  # How the Regions list is applied. Values can be added; clients must
  # accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::RegionalScopeMode, RegionalScopeMode,
    {AllRegions, "ALL_REGIONS", "Collect from every Region. Regions must be absent."},
    {Include, "INCLUDE", "Collect only from the listed Regions."},
    {Exclude, "EXCLUDE", "Collect from every Region except the listed ones."},
  )

  # The type of an AWS Certificate Manager (ACM) or AWS Private Certificate
  # Authority (AWS Private CA) resource that a certificate maps to. Values
  # can be added; clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::RelatedResourceType, RelatedResourceType,
    {AcmCertificate, "ACM_CERTIFICATE", "A certificate in AWS Certificate Manager (ACM)."},
    {PcaCertificate, "PCA_CERTIFICATE", "A certificate that AWS Private CA issued."},
    {PcaCertificateAuthority, "PCA_CERTIFICATE_AUTHORITY", "A certificate authority in AWS Private CA."},
  )

  class RemoveTagsFromCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String that contains the ARN of the ACM Certificate with one or more
    # tags that you want to remove. This must be of the form:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # The key-value pair that defines the tag to remove.
    member tags : ::Array(AWS::ACM::Tag), "Tags", required: true

    define_shape_methods
  end

  class RenewCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String that contains the ARN of the ACM certificate to be renewed.
    # This must be of the form:
    #
    # `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html).
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class RenewMemberCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate to renew.
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class RenewMemberCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::RenewalEligibility, RenewalEligibility,
    {Eligible, "ELIGIBLE", ""},
    {Ineligible, "INELIGIBLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::RenewalStatus, RenewalStatus,
    {PendingAutoRenewal, "PENDING_AUTO_RENEWAL", ""},
    {PendingValidation, "PENDING_VALIDATION", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the status of ACM's [managed
  # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html)
  # for the certificate. This structure exists only when the certificate
  # type is `AMAZON_ISSUED`.
  class RenewalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of ACM's [managed
    # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html)
    # of the certificate.
    member renewal_status : (AWS::ACM::RenewalStatus | ::String), "RenewalStatus", converter: AWS::ACM::Converters::RenewalStatus, required: true

    # **Required.**
    # Contains information about the validation of each domain name in the
    # certificate, as it pertains to ACM's [managed
    # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html).
    # This is different from the initial validation that occurs as a result
    # of the RequestCertificate request. This field exists only when the
    # certificate type is `AMAZON_ISSUED`.
    member domain_validation_options : ::Array(AWS::ACM::DomainValidation), "DomainValidationOptions", required: true

    # **Required.**
    # The time at which the renewal summary was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason that a renewal request was unsuccessful.
    member renewal_status_reason : (AWS::ACM::FailureReason | ::String), "RenewalStatusReason", converter: AWS::ACM::Converters::FailureReason

    define_shape_methods
  end

  class RequestCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Fully qualified domain name (FQDN), such as www.example.com, that you
    # want to secure with an ACM certificate. Use an asterisk (*) to create
    # a wildcard certificate that protects several sites in the same domain.
    # For example, *.example.com protects www.example.com, site.example.com,
    # and images.example.com.
    #
    # In compliance with [RFC
    # 5280](https://datatracker.ietf.org/doc/html/rfc5280), the length of
    # the domain name (technically, the Common Name) that you provide cannot
    # exceed 64 octets (characters), including periods. To add a longer
    # domain name, specify it in the Subject Alternative Name field, which
    # supports names up to 253 octets in length.
    member domain_name : ::String, "DomainName", required: true

    # The method you want to use if you are requesting a public certificate
    # to validate that you own or control domain. You can [validate with
    # DNS](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-dns.html)
    # or [validate with
    # email](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-email.html).
    # We recommend that you use DNS validation.
    member validation_method : (AWS::ACM::ValidationMethod | ::String), "ValidationMethod", converter: AWS::ACM::Converters::ValidationMethod

    # Additional FQDNs to be included in the Subject Alternative Name
    # extension of the ACM certificate. For example, add the name
    # www.example.net to a certificate for which the `DomainName` field is
    # www.example.com if users can reach your site by using either name. The
    # maximum number of domain names that you can add to an ACM certificate
    # is 100. However, the initial quota is 10 domain names. If you need
    # more than 10 names, you must request a quota increase. For more
    # information, see
    # [Quotas](https://docs.aws.amazon.com/acm/latest/userguide/acm-limits.html).
    #
    # The maximum length of a SAN DNS name is 253 octets. The name is made
    # up of multiple labels separated by periods. No label can be longer
    # than 63 octets. Consider the following examples:
    #
    # - `(63 octets).(63 octets).(63 octets).(61 octets)` is legal because
    #   the total length is 253 octets (63+1+63+1+63+1+61) and no label
    #   exceeds 63 octets.
    # - `(64 octets).(63 octets).(63 octets).(61 octets)` is not legal
    #   because the total length exceeds 253 octets (64+1+63+1+63+1+61) and
    #   the first label exceeds 63 octets.
    # - `(63 octets).(63 octets).(63 octets).(62 octets)` is not legal
    #   because the total length of the DNS name (63+1+63+1+63+1+62) exceeds
    #   253 octets.
    member subject_alternative_names : ::Array(::String), "SubjectAlternativeNames"

    # Customer chosen string that can be used to distinguish between calls
    # to `RequestCertificate`. Idempotency tokens time out after one hour.
    # Therefore, if you call `RequestCertificate` multiple times with the
    # same idempotency token within one hour, ACM recognizes that you are
    # requesting only one certificate and will issue only one. If you change
    # the idempotency token for each call, ACM recognizes that you are
    # requesting multiple certificates.
    member idempotency_token : ::String, "IdempotencyToken"

    # The domain name that you want ACM to use to send you emails so that
    # you can validate domain ownership.
    member domain_validation_options : ::Array(AWS::ACM::DomainValidationOption), "DomainValidationOptions"

    # You can use this parameter to specify whether to export your
    # certificate.
    #
    # Certificate transparency logging opt-out is no longer available. ACM
    # records all public certificates other than Amazon N2 certificates in a
    # certificate transparency log. For more information, see [Certificate
    # Transparency
    # Logging](https://docs.aws.amazon.com/acm/latest/userguide/acm-concepts.html#concept-transparency).
    #
    # You can export public ACM certificates to use with Amazon Web Services
    # services as well as outside the Amazon Web Services Cloud. For more
    # information, see [Certificate Manager exportable public
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/acm-exportable-certificates.html).
    member options : AWS::ACM::CertificateOptions, "Options"

    # The Amazon Resource Name (ARN) of the private certificate authority
    # (CA) that will be used to issue the certificate. If you do not provide
    # an ARN and you are trying to request a private certificate, ACM will
    # attempt to issue a public certificate. For more information about
    # private CAs, see the [Amazon Web Services Private Certificate
    # Authority](https://docs.aws.amazon.com/privateca/latest/userguide/PcaWelcome.html)
    # user guide. The ARN must have the following form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # One or more resource tags to associate with the certificate.
    member tags : ::Array(AWS::ACM::Tag), "Tags"

    # Specifies the algorithm of the public and private key pair that your
    # certificate uses to encrypt data. RSA is the default key algorithm for
    # ACM certificates. Elliptic Curve Digital Signature Algorithm (ECDSA)
    # keys are smaller, offering security comparable to RSA keys but with
    # greater computing efficiency. However, ECDSA is not supported by all
    # network clients. Some Amazon Web Services services may require RSA
    # keys, or only support ECDSA keys of a particular size, while others
    # allow the use of either RSA and ECDSA keys to ensure that
    # compatibility is not broken. Check the requirements for the Amazon Web
    # Services service where you plan to deploy your certificate. For more
    # information about selecting an algorithm, see [Key
    # algorithms](https://docs.aws.amazon.com/acm/latest/userguide/acm-certificate-characteristics.html#algorithms-term).
    #
    # **Note:**
    #
    # Algorithms supported for an ACM certificate request include:
    #
    # - `RSA_2048`
    # - `EC_prime256v1`
    # - `EC_secp384r1`
    #
    # Other listed algorithms are for imported certificates only.
    #
    # **Note:**
    #
    # When you request a private PKI certificate signed by a CA from Amazon
    # Web Services Private CA, the specified signing algorithm family (RSA
    # or ECDSA) must match the algorithm family of the CA's secret key.
    #
    # Default: RSA_2048
    member key_algorithm : (AWS::ACM::KeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::ACM::Converters::KeyAlgorithm

    # Identifies the Amazon Web Services service that manages the
    # certificate issued by ACM.
    member managed_by : (AWS::ACM::CertificateManagedBy | ::String), "ManagedBy", converter: AWS::ACM::Converters::CertificateManagedBy

    # The Extended Key Usage profile of the certificate. You can specify
    # this parameter only when `RootHierarchyType` is `N2_AMAZON_MANAGED` or
    # `N2_SFG2_AMAZON_MANAGED`. If you specify `CertificateUsage` with any
    # other root hierarchy type, or without `RootHierarchyType`, the request
    # fails with a `ValidationException`.
    #
    # - `CLIENT_AND_SERVER_AUTH` authenticates both the client and the
    #   server. Valid for both N2 root hierarchy types.
    # - `CLIENT_AUTH_ONLY` authenticates only the client. Valid only for
    #   `N2_AMAZON_MANAGED`.
    #
    # Default: CLIENT_AND_SERVER_AUTH
    member certificate_usage : (AWS::ACM::CertificateUsage | ::String), "CertificateUsage", converter: AWS::ACM::Converters::CertificateUsage

    # The root hierarchy from which ACM issues the certificate. Specify one
    # of the following values to request an Amazon N2 certificate:
    #
    # - `N2_AMAZON_MANAGED` – An Amazon N2 certificate that chains to an
    #   Amazon N2 root. The maximum validity period, which is also the
    #   default, is 395 days.
    # - `N2_SFG2_AMAZON_MANAGED` – An Amazon N2 certificate that chains to
    #   an Amazon N2 root cross-signed by Starfield G2. The maximum validity
    #   period, which is also the default, is 98 days.
    #
    # You cannot specify `RootHierarchyType` together with
    # `CertificateAuthorityArn`.
    #
    # If you omit this parameter, ACM issues a standard public certificate.
    # A request that specifies any value other than `N2_AMAZON_MANAGED` or
    # `N2_SFG2_AMAZON_MANAGED` fails with a `ValidationException`.
    #
    # An Amazon N2 certificate request must specify a `ValidationMethod` of
    # `DNS`. Amazon N2 certificates are not recorded in a certificate
    # transparency log.
    #
    # A request for a validity period longer than the maximum fails with a
    # `ValidationException`.
    #
    # **Note:**
    #
    # Algorithms supported for an N2 certificate request include:
    #
    # - `RSA_2048`
    # - `EC_prime256v1`
    # - `EC_secp384r1`
    member root_hierarchy_type : (AWS::ACM::RootHierarchyType | ::String), "RootHierarchyType", converter: AWS::ACM::Converters::RootHierarchyType

    define_shape_methods
  end

  class RequestCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # String that contains the ARN of the issued certificate. This must be
    # of the form:
    #
    # `arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    member certificate_arn : ::String, "CertificateArn"

    define_shape_methods
  end

  struct RequestInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate request is in process and the certificate in your
  # account has not yet been issued.
  class RequestInProgressException < ServiceError
    json_error RequestInProgressExceptionPayload, message: message, message_key: "message"
  end

  class ResendValidationEmailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String that contains the ARN of the requested certificate. The
    # certificate ARN is generated and returned by the RequestCertificate
    # action as soon as the request is made. By default, using this
    # parameter causes email to be sent to all top-level domains you
    # specified in the certificate request. The ARN must be of the form:
    #
    # `arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # The fully qualified domain name (FQDN) of the certificate that needs
    # to be validated.
    member domain : ::String, "Domain", required: true

    # **Required.**
    # The base validation domain that will act as the suffix of the email
    # addresses that are used to send the emails. This must be the same as
    # the `Domain` value or a superdomain of the `Domain` value. For
    # example, if you requested a certificate for
    # `site.subdomain.example.com` and specify a **ValidationDomain** of
    # `subdomain.example.com`, ACM sends email to the the following five
    # addresses:
    #
    # - admin@subdomain.example.com
    # - administrator@subdomain.example.com
    # - hostmaster@subdomain.example.com
    # - postmaster@subdomain.example.com
    # - webmaster@subdomain.example.com
    member validation_domain : ::String, "ValidationDomain", required: true

    define_shape_methods
  end

  # A target without an ARN, named by its type and identifier.
  class ResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the target.
    member resource_type : (AWS::ACM::UsageTargetResourceType | ::String), "ResourceType", converter: AWS::ACM::Converters::UsageTargetResourceType, required: true

    # **Required.**
    # The target's identifier, such as a host name.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate is in use by another Amazon Web Services service in the
  # caller's account. Remove the association and try again.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified certificate cannot be found in the caller's account or the
  # caller's account cannot be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains a DNS record value that you can use to validate ownership or
  # control of a domain. This is used by the DescribeCertificate action.
  class ResourceRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the DNS record to create in your domain. This is supplied
    # by ACM.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of DNS record. Currently this can be `CNAME`.
    member type_ : (AWS::ACM::RecordType | ::String), "Type", converter: AWS::ACM::Converters::RecordType, required: true

    # **Required.**
    # The value of the CNAME record to add to your DNS database. This is
    # supplied by ACM.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class RestoreMemberCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate authority to restore.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class RestoreMemberCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::RevocationReason, RevocationReason,
    {Unspecified, "UNSPECIFIED", ""},
    {KeyCompromise, "KEY_COMPROMISE", ""},
    {CaCompromise, "CA_COMPROMISE", ""},
    {AffiliationChanged, "AFFILIATION_CHANGED", ""},
    {Superceded, "SUPERCEDED", ""},
    {Superseded, "SUPERSEDED", ""},
    {CessationOfOperation, "CESSATION_OF_OPERATION", ""},
    {CertificateHold, "CERTIFICATE_HOLD", ""},
    {RemoveFromCrl, "REMOVE_FROM_CRL", ""},
    {PrivilegeWithdrawn, "PRIVILEGE_WITHDRAWN", ""},
    {AACompromise, "A_A_COMPROMISE", ""},
  )

  class RevokeAcmeAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    # **Required.**
    # The URL of the ACME account to revoke.
    member account_url : ::String, "AccountUrl", required: true

    define_shape_methods
  end

  class RevokeAcmeExternalAccountBindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME external account binding to
    # revoke.
    member acme_external_account_binding_arn : ::String, "AcmeExternalAccountBindingArn", required: true

    define_shape_methods
  end

  class RevokeCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the public or private certificate
    # that will be revoked. The ARN must have the following form:
    #
    # `arn:aws:acm:region:account:certificate/12345678-1234-1234-1234-123456789012`
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # Specifies why you revoked the certificate.
    member revocation_reason : (AWS::ACM::RevocationReason | ::String), "RevocationReason", converter: AWS::ACM::Converters::RevocationReason, required: true

    define_shape_methods
  end

  class RevokeCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the public or private certificate
    # that was revoked.
    member certificate_arn : ::String, "CertificateArn"

    define_shape_methods
  end

  class RevokeMemberCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate to revoke.
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # Why the certificate is revoked.
    member revocation_reason : (AWS::ACM::AcmRevocationReason | ::String), "RevocationReason", converter: AWS::ACM::Converters::AcmRevocationReason, required: true

    define_shape_methods
  end

  class RevokeMemberCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the revoked certificate, as ACM returns it.
    member certificate_arn : ::String, "CertificateArn"

    define_shape_methods
  end

  class RevokeMemberIssuedCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate authority that issued the certificate.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The serial number of the certificate to revoke.
    member certificate_serial : ::String, "CertificateSerial", required: true

    # **Required.**
    # Why the certificate is revoked.
    member revocation_reason : (AWS::ACM::PrivateCaRevocationReason | ::String), "RevocationReason", converter: AWS::ACM::Converters::PrivateCaRevocationReason, required: true

    define_shape_methods
  end

  class RevokeMemberIssuedCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The root hierarchy from which a certificate is issued. Valid values:
  #
  # - `N2_AMAZON_MANAGED` – An Amazon N2 certificate that chains to an
  #   Amazon N2 root.
  # - `N2_SFG2_AMAZON_MANAGED` – An Amazon N2 certificate that chains to
  #   an Amazon N2 root cross-signed by Starfield G2.
  ::AWS::Core.define_aws_enum(::AWS::ACM::RootHierarchyType, RootHierarchyType,
    {N2AmazonManaged, "N2_AMAZON_MANAGED", ""},
    {N2Sfg2AmazonManaged, "N2_SFG2_AMAZON_MANAGED", ""},
  )

  class SearchCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A filter statement that defines the search criteria. You can combine
    # multiple filters using AND, OR, and NOT logical operators to create
    # complex queries.
    member filter_statement : AWS::ACM::CertificateFilterStatement::Type, "FilterStatement", converter: AWS::ACM::CertificateFilterStatement

    # The maximum number of results to return in the response. Default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter only when paginating results and only in a
    # subsequent request after you receive a response with truncated
    # results. Set it to the value of `NextToken` from the response you just
    # received.
    member next_token : ::String, "NextToken"

    # Specifies the field to sort results by. Valid values are CREATED_AT,
    # NOT_AFTER, STATUS, RENEWAL_STATUS, EXPORTED, IN_USE, NOT_BEFORE,
    # KEY_ALGORITHM, TYPE, CERTIFICATE_ARN, COMMON_NAME, REVOKED_AT,
    # RENEWAL_ELIGIBILITY, ISSUED_AT, MANAGED_BY, EXPORT_OPTION,
    # VALIDATION_METHOD, and IMPORTED_AT.
    member sort_by : (AWS::ACM::SearchCertificatesSortBy | ::String), "SortBy", converter: AWS::ACM::Converters::SearchCertificatesSortBy

    # Specifies the order of sorted results. Valid values are ASCENDING or
    # DESCENDING.
    member sort_order : (AWS::ACM::SearchCertificatesSortOrder | ::String), "SortOrder", converter: AWS::ACM::Converters::SearchCertificatesSortOrder

    define_shape_methods
  end

  class SearchCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of certificate search results containing certificate ARNs,
    # X.509 attributes, and ACM metadata.
    member results : ::Array(AWS::ACM::CertificateSearchResult), "Results"

    # When the list is truncated, this value is present and contains the
    # value to use for the `NextToken` parameter in a subsequent pagination
    # request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The field to sort search results by.
  ::AWS::Core.define_aws_enum(::AWS::ACM::SearchCertificatesSortBy, SearchCertificatesSortBy,
    {CreatedAt, "CREATED_AT", ""},
    {NotAfter, "NOT_AFTER", ""},
    {Status, "STATUS", ""},
    {RenewalStatus, "RENEWAL_STATUS", ""},
    {Exported, "EXPORTED", ""},
    {InUse, "IN_USE", ""},
    {NotBefore, "NOT_BEFORE", ""},
    {KeyAlgorithm, "KEY_ALGORITHM", ""},
    {Type, "TYPE", ""},
    {CertificateArn, "CERTIFICATE_ARN", ""},
    {CommonName, "COMMON_NAME", ""},
    {RevokedAt, "REVOKED_AT", ""},
    {RenewalEligibility, "RENEWAL_ELIGIBILITY", ""},
    {IssuedAt, "ISSUED_AT", ""},
    {ManagedBy, "MANAGED_BY", ""},
    {ExportOption, "EXPORT_OPTION", ""},
    {ValidationMethod, "VALIDATION_METHOD", ""},
    {ImportedAt, "IMPORTED_AT", ""},
    {AcmeEndpointArn, "ACME_ENDPOINT_ARN", ""},
    {AcmeAccountId, "ACME_ACCOUNT_ID", ""},
    {CertificateKeyPairOrigin, "CERTIFICATE_KEY_PAIR_ORIGIN", ""},
  )

  # The order to sort search results.
  ::AWS::Core.define_aws_enum(::AWS::ACM::SearchCertificatesSortOrder, SearchCertificatesSortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  class SearchInventoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Which certificates to return. Omit it to return every certificate.
    member filter : AWS::ACM::InventoryFilterStatement::Type, "Filter", converter: AWS::ACM::InventoryFilterStatement

    # The field to sort by. Defaults to NOT_AFTER.
    member sort_by : (AWS::ACM::SortField | ::String), "SortBy", converter: AWS::ACM::Converters::SortField

    # The sort direction. Defaults to DESCENDING.
    member sort_order : (AWS::ACM::InventorySortOrder | ::String), "SortOrder", converter: AWS::ACM::Converters::InventorySortOrder

    # The maximum number of certificates to return, 1 to 100. Defaults to
    # 25.
    member max_results : ::Int32, "MaxResults"

    # The NextToken from the previous response, to read the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SearchInventoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certificates on this page, in the requested order.
    member certificates : ::Array(AWS::ACM::InventoryCertificate), "Certificates", required: true

    # **Required.**
    # How many certificates match the filter in total, not only on this
    # page. Counted when each page is read, so it can change between pages
    # if the inventory changes.
    member total_count : ::Int64, "TotalCount", required: true

    # **Required.**
    # Whether TotalCount is exact or a lower bound.
    member total_count_relation : (AWS::ACM::TotalCountRelation | ::String), "TotalCountRelation", converter: AWS::ACM::Converters::TotalCountRelation, required: true

    # Pass this value as NextToken to read the next page. Absent on the last
    # page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The ACM certificate a finding was evaluated on.
  class SeriesFindingContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the ACM certificate.
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # The account that holds the ACM certificate.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The Region of the ACM certificate.
    member region : ::String, "Region", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A service quota has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::SortBy, SortBy,
    {CreatedAt, "CREATED_AT", ""},
  )

  # The field search results are sorted by. Values can be added; clients
  # must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::SortField, SortField,
    {NotAfter, "NOT_AFTER", "The end of the validity period."},
    {NotBefore, "NOT_BEFORE", "The start of the validity period."},
    {UsageCount, "USAGE_COUNT", "The number of observed usages."},
    {Subject, "SUBJECT", "The subject distinguished name, compared character by character as stored.\nCertificates without a subject sort last."},
    {HighestFindingSeverity, "HIGHEST_FINDING_SEVERITY", "HighestFindingSeverity, in severity order. Descending order is CRITICAL,\nHIGH, MEDIUM, LOW, INFORMATIONAL, HEALTHY, NOT_APPLICABLE, then\nNOT_EVALUATED. Ascending order is the reverse. NOT_EVALUATED ranks below\nevery evaluated severity, so it sorts last when descending and first when\nascending."},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACM::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Filters certificates by subject alternative name attributes.
  module SubjectAlternativeNameFilter
    module Readers
      define_variant_readers(
        {as_dns_name, Variants::DnsName, AWS::ACM::DnsNameFilter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter by DNS name in subject alternative names.
      class DnsName
        getter value : AWS::ACM::DnsNameFilter

        def initialize(@value : AWS::ACM::DnsNameFilter)
        end

        include Readers
        override_variant_reader(as_dns_name, AWS::ACM::DnsNameFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::DnsNameFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DnsName | Unknown

    define_variant_factories(
      {dns_name, DnsName, AWS::ACM::DnsNameFilter},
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
                 when "DnsName" then Variants::DnsName.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SubjectAlternativeNameFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SubjectAlternativeNameFilter",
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
              in Variants::DnsName then "DnsName"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::SubjectAlternativeNameFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::SubjectAlternativeNameFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::SubjectAlternativeNameFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::SubjectAlternativeNameFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::SubjectAlternativeNameFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Filters certificates by subject attributes.
  module SubjectFilter
    module Readers
      define_variant_readers(
        {as_common_name, Variants::CommonName, AWS::ACM::CommonNameFilter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter by common name in the subject.
      class CommonName
        getter value : AWS::ACM::CommonNameFilter

        def initialize(@value : AWS::ACM::CommonNameFilter)
        end

        include Readers
        override_variant_reader(as_common_name, AWS::ACM::CommonNameFilter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::CommonNameFilter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CommonName | Unknown

    define_variant_factories(
      {common_name, CommonName, AWS::ACM::CommonNameFilter},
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
                 when "CommonName" then Variants::CommonName.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SubjectFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SubjectFilter",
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
              in Variants::CommonName then "CommonName"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::SubjectFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::SubjectFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::SubjectFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::SubjectFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::SubjectFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A key-value pair that identifies or specifies metadata about an ACM
  # resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # The value of the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct TagPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A specified tag did not comply with an existing tag policy and was
  # rejected.
  class TagPolicyException < ServiceError
    json_error TagPolicyExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the ACM resource to which the tag is to be applied.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The key-value pair that defines the tag to apply.
    member tags : ::Array(AWS::ACM::Tag), "Tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # One or more reasons why the request was throttled.
    member throttling_reasons : ::Array(AWS::ACM::ThrottlingReason), "throttlingReasons"

    define_shape_methods
  end

  # The request was denied because it exceeded a quota.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A description of why a request was throttled.
  class ThrottlingReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of why a request was throttled.
    member reason : ::String, "reason"

    # The resource that causes the request to be throttled.
    member resource : ::String, "resource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::TimeType, TimeType,
    {Minutes, "MINUTES", ""},
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
  )

  # Specifies a time range for filtering certificates.
  class TimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start of the time range. This value is inclusive.
    member start : ::Time, "Start", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time range. This value is inclusive.
    member end_ : ::Time, "End", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request contains too many tags. Try the request again with fewer
  # tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # Whether a total count is exact or a lower bound. Values can be added;
  # clients must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::TotalCountRelation, TotalCountRelation,
    {Exact, "EXACT", "The count is exact."},
    {AtLeast, "AT_LEAST", "The count is a lower bound: at least this many match."},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the ACM resource from which the tag is to be removed.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The key of each tag to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UpdateAcmeDomainValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME domain validation to
    # update.
    member acme_domain_validation_arn : ::String, "AcmeDomainValidationArn", required: true

    # The updated prevalidation options.
    member prevalidation_options : AWS::ACM::PrevalidationOptions::Type, "PrevalidationOptions", converter: AWS::ACM::PrevalidationOptions

    define_shape_methods
  end

  class UpdateAcmeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ACME endpoint to update.
    member acme_endpoint_arn : ::String, "AcmeEndpointArn", required: true

    # The updated authorization behavior.
    member authorization_behavior : (AWS::ACM::AcmeAuthorizationBehavior | ::String), "AuthorizationBehavior", converter: AWS::ACM::Converters::AcmeAuthorizationBehavior

    # The updated contact requirement.
    member contact : (AWS::ACM::AcmeContact | ::String), "Contact", converter: AWS::ACM::Converters::AcmeContact

    # The updated certificate authority configuration.
    member certificate_authority : AWS::ACM::CertificateAuthority::Type, "CertificateAuthority", converter: AWS::ACM::CertificateAuthority

    define_shape_methods
  end

  class UpdateCertificateOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the requested certificate to update. This must be of the form:
    #
    # `arn:aws:acm:us-east-1:account:certificate/12345678-1234-1234-1234-123456789012`
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # Use to update the options for your certificate. Currently, you can
    # change the domain validation method or specify whether to export your
    # certificate. For more information about migrating from email to DNS
    # validation, see [Migrate from email to DNS
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/email-to-dns-migration.html).
    member options : AWS::ACM::CertificateOptions, "Options", required: true

    define_shape_methods
  end

  class UpdateMemberCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate authority to update.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # The status to set. If you omit it, the status is unchanged. AWS
    # Private Certificate Authority (AWS Private CA) decides which values it
    # accepts; see UpdateCertificateAuthority in the AWS Private CA API
    # Reference.
    member status : (AWS::ACM::PrivateCaCertificateAuthorityStatus | ::String), "Status", converter: AWS::ACM::Converters::PrivateCaCertificateAuthorityStatus

    # The revocation configuration to set. If you omit it, the configuration
    # is unchanged.
    member revocation_configuration : AWS::ACM::PrivateCaRevocationConfiguration, "RevocationConfiguration"

    define_shape_methods
  end

  class UpdateMemberCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMemberCertificateOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the certificate to update.
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # The options to set. Set at least one. An option you omit is not sent
    # to ACM, so it is unchanged.
    member options : AWS::ACM::AcmCertificateOptions, "Options", required: true

    define_shape_methods
  end

  class UpdateMemberCertificateOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The status of a certificate update. Possible values:
  #
  # - `PENDING_DOMAIN_VALIDATION` – The update is waiting for domain
  #   validation to complete.
  # - `SUCCESS` – The update completed successfully.
  # - `FAILED` – The update failed.
  ::AWS::Core.define_aws_enum(::AWS::ACM::UpdateStatus, UpdateStatus,
    {PendingDomainValidation, "PENDING_DOMAIN_VALIDATION", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about the most recent certificate update, such as a
  # domain validation method migration. This structure is returned as part
  # of the CertificateDetail response from DescribeCertificate.
  class UpdateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the certificate update. The following are valid values:
    #
    # - `PENDING_DOMAIN_VALIDATION` – The certificate update is waiting
    #   for domain ownership validation to complete.
    # - `SUCCESS` – The certificate was updated successfully.
    # - `FAILED` – The certificate update failed.
    member status : (AWS::ACM::UpdateStatus | ::String), "Status", converter: AWS::ACM::Converters::UpdateStatus

    # The type of update that was requested for the certificate. The
    # following are valid values:
    #
    # - `DOMAIN_VALIDATION_METHOD` – The update changes the domain
    #   validation method for the certificate.
    member type_ : (AWS::ACM::UpdateType | ::String), "Type", converter: AWS::ACM::Converters::UpdateType

    # Contains information about a domain validation method migration,
    # including the previous and target validation methods.
    member domain_validation_method_update_summary : AWS::ACM::DomainValidationMethodUpdateSummary, "DomainValidationMethodUpdateSummary"

    # The time at which the certificate update was requested.
    member requested_at : ::Time, "RequestedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the certificate update status was last changed.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The type of certificate update. Valid values:
  #
  # - `DOMAIN_VALIDATION_METHOD` – A change to the domain validation
  #   method for the certificate.
  ::AWS::Core.define_aws_enum(::AWS::ACM::UpdateType, UpdateType,
    {DomainValidationMethod, "DOMAIN_VALIDATION_METHOD", ""},
  )

  # Where a certificate is used. Exactly one member is set.
  module UsageTarget
    module Readers
      define_variant_readers(
        {as_arn, Variants::Arn, ::String},
        {as_resource_identifier, Variants::ResourceIdentifier, AWS::ACM::ResourceIdentifier},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the resource the certificate is attached to, such as a load
      # balancer.
      class Arn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The type and identifier of a target that has no ARN.
      class ResourceIdentifier
        getter value : AWS::ACM::ResourceIdentifier

        def initialize(@value : AWS::ACM::ResourceIdentifier)
        end

        include Readers
        override_variant_reader(as_resource_identifier, AWS::ACM::ResourceIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::ResourceIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Arn | Variants::ResourceIdentifier | Unknown

    define_variant_factories(
      {arn, Arn, ::String},
      {resource_identifier, ResourceIdentifier, AWS::ACM::ResourceIdentifier},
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
                 when "Arn"                then Variants::Arn.new(pull)
                 when "ResourceIdentifier" then Variants::ResourceIdentifier.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UsageTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UsageTarget",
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
              in Variants::Arn                then "Arn"
              in Variants::ResourceIdentifier then "ResourceIdentifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::UsageTarget::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::UsageTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::UsageTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::UsageTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::UsageTarget.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of a usage target that has no ARN. Values can be added; clients
  # must accept values they do not know.
  ::AWS::Core.define_aws_enum(::AWS::ACM::UsageTargetResourceType, UsageTargetResourceType,
    {Host, "HOST", "A host, named by its host name."},
    {EksPod, "EKS_POD", "A Kubernetes pod in an Amazon EKS cluster. Value is\nnamespace/pod-name/pod-UID."},
  )

  # Contains the challenge details that you use to prove domain ownership.
  # Only one member is set, depending on the validation method.
  module ValidationChallenge
    module Readers
      define_variant_readers(
        {as_email_validation_challenge, Variants::EmailValidationChallenge, AWS::ACM::EmailValidationChallenge},
        {as_dns_validation_challenge, Variants::DnsValidationChallenge, AWS::ACM::DnsValidationChallenge},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class EmailValidationChallenge
        getter value : AWS::ACM::EmailValidationChallenge

        def initialize(@value : AWS::ACM::EmailValidationChallenge)
        end

        include Readers
        override_variant_reader(as_email_validation_challenge, AWS::ACM::EmailValidationChallenge)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::EmailValidationChallenge.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class DnsValidationChallenge
        getter value : AWS::ACM::DnsValidationChallenge

        def initialize(@value : AWS::ACM::DnsValidationChallenge)
        end

        include Readers
        override_variant_reader(as_dns_validation_challenge, AWS::ACM::DnsValidationChallenge)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::DnsValidationChallenge.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EmailValidationChallenge | Variants::DnsValidationChallenge | Unknown

    define_variant_factories(
      {email_validation_challenge, EmailValidationChallenge, AWS::ACM::EmailValidationChallenge},
      {dns_validation_challenge, DnsValidationChallenge, AWS::ACM::DnsValidationChallenge},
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
                 when "EmailValidationChallenge" then Variants::EmailValidationChallenge.new(pull)
                 when "DnsValidationChallenge"   then Variants::DnsValidationChallenge.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ValidationChallenge",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ValidationChallenge",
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
              in Variants::EmailValidationChallenge then "EmailValidationChallenge"
              in Variants::DnsValidationChallenge   then "DnsValidationChallenge"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::ValidationChallenge::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::ValidationChallenge.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::ValidationChallenge.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::ValidationChallenge.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::ValidationChallenge.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the validation method, validation status, and validation
  # challenge details for a domain. This structure appears in
  # DomainValidationSummary as both the active and requested validation
  # configuration.
  class ValidationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The validation method for this configuration. Valid values:
    #
    # - `DNS` – Validation using a CNAME record added to your DNS
    #   configuration.
    # - `EMAIL` – Validation using an approval email sent to domain
    #   contacts.
    # - `HTTP` – Validation using an HTTP resource placed on your web
    #   server.
    member validation_method : (AWS::ACM::ValidationMethod | ::String), "ValidationMethod", converter: AWS::ACM::Converters::ValidationMethod

    # The validation challenge details for this configuration. The structure
    # varies by validation method: for DNS validation, contains a
    # `DnsValidationChallenge` with the CNAME record to add; for email
    # validation, contains an `EmailValidationChallenge` with the validation
    # email addresses.
    member validation_challenge : AWS::ACM::ValidationChallenge::Type, "ValidationChallenge", converter: AWS::ACM::ValidationChallenge

    # The validation status for this domain. Valid values:
    #
    # - `PENDING_VALIDATION` – The domain is waiting for validation to
    #   complete.
    # - `SUCCESS` – Validation completed successfully.
    # - `FAILED` – Validation failed.
    member validation_status : (AWS::ACM::DomainStatus | ::String), "ValidationStatus", converter: AWS::ACM::Converters::DomainStatus

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The supplied input failed to satisfy constraints of an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ACM::ValidationMethod, ValidationMethod,
    {Email, "EMAIL", ""},
    {Dns, "DNS", ""},
    {Http, "HTTP", ""},
  )

  # When a certificate is valid.
  class ValidityWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start of the validity period.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the validity period.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Filters certificates by X.509 attributes.
  module X509AttributeFilter
    module Readers
      define_variant_readers(
        {as_subject, Variants::Subject, AWS::ACM::SubjectFilter::Type},
        {as_subject_alternative_name, Variants::SubjectAlternativeName, AWS::ACM::SubjectAlternativeNameFilter::Type},
        {as_extended_key_usage, Variants::ExtendedKeyUsage, (AWS::ACM::ExtendedKeyUsageName | ::String)},
        {as_key_usage, Variants::KeyUsage, (AWS::ACM::KeyUsageName | ::String)},
        {as_key_algorithm, Variants::KeyAlgorithm, (AWS::ACM::KeyAlgorithm | ::String)},
        {as_serial_number, Variants::SerialNumber, ::String},
        {as_not_after, Variants::NotAfter, AWS::ACM::TimestampRange},
        {as_not_before, Variants::NotBefore, AWS::ACM::TimestampRange},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter by certificate subject.
      class Subject
        getter value : AWS::ACM::SubjectFilter::Type

        def initialize(@value : AWS::ACM::SubjectFilter::Type)
        end

        include Readers
        override_variant_reader(as_subject, AWS::ACM::SubjectFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::SubjectFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::SubjectFilter.to_json(value, json)
        end
      end

      # Filter by subject alternative names.
      class SubjectAlternativeName
        getter value : AWS::ACM::SubjectAlternativeNameFilter::Type

        def initialize(@value : AWS::ACM::SubjectAlternativeNameFilter::Type)
        end

        include Readers
        override_variant_reader(as_subject_alternative_name, AWS::ACM::SubjectAlternativeNameFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::SubjectAlternativeNameFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::SubjectAlternativeNameFilter.to_json(value, json)
        end
      end

      # Filter by extended key usage.
      class ExtendedKeyUsage
        getter value : (AWS::ACM::ExtendedKeyUsageName | ::String)

        def initialize(@value : (AWS::ACM::ExtendedKeyUsageName | ::String))
        end

        include Readers
        override_variant_reader(as_extended_key_usage, (AWS::ACM::ExtendedKeyUsageName | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::ExtendedKeyUsageName.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::ExtendedKeyUsageName.to_json(value, json)
        end
      end

      # Filter by key usage.
      class KeyUsage
        getter value : (AWS::ACM::KeyUsageName | ::String)

        def initialize(@value : (AWS::ACM::KeyUsageName | ::String))
        end

        include Readers
        override_variant_reader(as_key_usage, (AWS::ACM::KeyUsageName | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::KeyUsageName.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::KeyUsageName.to_json(value, json)
        end
      end

      # Filter by key algorithm.
      class KeyAlgorithm
        getter value : (AWS::ACM::KeyAlgorithm | ::String)

        def initialize(@value : (AWS::ACM::KeyAlgorithm | ::String))
        end

        include Readers
        override_variant_reader(as_key_algorithm, (AWS::ACM::KeyAlgorithm | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::Converters::KeyAlgorithm.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ACM::Converters::KeyAlgorithm.to_json(value, json)
        end
      end

      # Filter by serial number.
      class SerialNumber
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_serial_number, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by certificate expiration date. The start date is inclusive.
      class NotAfter
        getter value : AWS::ACM::TimestampRange

        def initialize(@value : AWS::ACM::TimestampRange)
        end

        include Readers
        override_variant_reader(as_not_after, AWS::ACM::TimestampRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::TimestampRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter by certificate validity start date. The start date is
      # inclusive.
      class NotBefore
        getter value : AWS::ACM::TimestampRange

        def initialize(@value : AWS::ACM::TimestampRange)
        end

        include Readers
        override_variant_reader(as_not_before, AWS::ACM::TimestampRange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ACM::TimestampRange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Subject | Variants::SubjectAlternativeName | Variants::ExtendedKeyUsage | Variants::KeyUsage | Variants::KeyAlgorithm | Variants::SerialNumber | Variants::NotAfter | Variants::NotBefore | Unknown

    define_variant_factories(
      {subject, Subject, AWS::ACM::SubjectFilter::Type},
      {subject_alternative_name, SubjectAlternativeName, AWS::ACM::SubjectAlternativeNameFilter::Type},
      {extended_key_usage, ExtendedKeyUsage, (AWS::ACM::ExtendedKeyUsageName | ::String)},
      {key_usage, KeyUsage, (AWS::ACM::KeyUsageName | ::String)},
      {key_algorithm, KeyAlgorithm, (AWS::ACM::KeyAlgorithm | ::String)},
      {serial_number, SerialNumber, ::String},
      {not_after, NotAfter, AWS::ACM::TimestampRange},
      {not_before, NotBefore, AWS::ACM::TimestampRange},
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
                 when "Subject"                then Variants::Subject.new(pull)
                 when "SubjectAlternativeName" then Variants::SubjectAlternativeName.new(pull)
                 when "ExtendedKeyUsage"       then Variants::ExtendedKeyUsage.new(pull)
                 when "KeyUsage"               then Variants::KeyUsage.new(pull)
                 when "KeyAlgorithm"           then Variants::KeyAlgorithm.new(pull)
                 when "SerialNumber"           then Variants::SerialNumber.new(pull)
                 when "NotAfter"               then Variants::NotAfter.new(pull)
                 when "NotBefore"              then Variants::NotBefore.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "X509AttributeFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "X509AttributeFilter",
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
              in Variants::Subject                then "Subject"
              in Variants::SubjectAlternativeName then "SubjectAlternativeName"
              in Variants::ExtendedKeyUsage       then "ExtendedKeyUsage"
              in Variants::KeyUsage               then "KeyUsage"
              in Variants::KeyAlgorithm           then "KeyAlgorithm"
              in Variants::SerialNumber           then "SerialNumber"
              in Variants::NotAfter               then "NotAfter"
              in Variants::NotBefore              then "NotBefore"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ACM::X509AttributeFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::ACM::X509AttributeFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ACM::X509AttributeFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ACM::X509AttributeFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ACM::X509AttributeFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains X.509 certificate attributes extracted from the certificate.
  class X509Attributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The distinguished name of the certificate issuer.
    member issuer : AWS::ACM::DistinguishedName, "Issuer"

    # The distinguished name of the certificate subject.
    member subject : AWS::ACM::DistinguishedName, "Subject"

    # One or more domain names (subject alternative names) included in the
    # certificate. This list contains the domain names that are bound to the
    # public key that is contained in the certificate. The subject
    # alternative names include the canonical domain name (CN) of the
    # certificate and additional domain names that can be used to connect to
    # the website.
    member subject_alternative_names : ::Array(AWS::ACM::GeneralName::Type), "SubjectAlternativeNames", converter: AWS::ACM::GeneralName::JSONArrayConverter

    # Contains a list of Extended Key Usage X.509 v3 extension objects. Each
    # object specifies a purpose for which the certificate public key can be
    # used and consists of a name and an object identifier (OID).
    member extended_key_usages : ::Array((AWS::ACM::ExtendedKeyUsageName | ::String)), "ExtendedKeyUsages", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::ExtendedKeyUsageName)

    # The algorithm that was used to generate the public-private key pair.
    member key_algorithm : (AWS::ACM::KeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::ACM::Converters::KeyAlgorithm

    # A list of Key Usage X.509 v3 extension objects. Each object is a
    # string value that identifies the purpose of the public key contained
    # in the certificate. Possible extension values include
    # DIGITAL_SIGNATURE, KEY_ENCHIPHERMENT, NON_REPUDIATION, and more.
    member key_usages : ::Array((AWS::ACM::KeyUsageName | ::String)), "KeyUsages", converter: ::JSON::ArrayConverter(AWS::ACM::Converters::KeyUsageName)

    # The serial number assigned by the certificate authority.
    member serial_number : ::String, "SerialNumber"

    # The time after which the certificate is not valid.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter

    # The time before which the certificate is not valid.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end
end
