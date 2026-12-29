require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ACMPCA
  # Contains information about the certificate subject. The `Subject` field
  # in the certificate identifies the entity that owns or controls the
  # public key in the certificate. The entity can be a user, computer,
  # device, or service. The `Subject`must contain an X.500 distinguished
  # name (DN). A DN is a sequence of relative distinguished names (RDNs).
  # The RDNs are separated by commas in the certificate.
  class ASN1Subject
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Two-digit code that specifies the country in which the certificate
    # subject located.
    member country : ::String, "Country"

    # Legal name of the organization with which the certificate subject is
    # affiliated.
    member organization : ::String, "Organization"

    # A subdivision or unit of the organization (such as sales or finance)
    # with which the certificate subject is affiliated.
    member organizational_unit : ::String, "OrganizationalUnit"

    # Disambiguating information for the certificate subject.
    member distinguished_name_qualifier : ::String, "DistinguishedNameQualifier"

    # State in which the subject of the certificate is located.
    member state : ::String, "State"

    # For CA and end-entity certificates in a private PKI, the common name
    # (CN) can be any string within the length limit.
    #
    # Note: In publicly trusted certificates, the common name must be a
    # fully qualified domain name (FQDN) associated with the certificate
    # subject.
    member common_name : ::String, "CommonName"

    # The certificate serial number.
    member serial_number : ::String, "SerialNumber"

    # The locality (such as a city or town) in which the certificate subject
    # is located.
    member locality : ::String, "Locality"

    # A title such as Mr. or Ms., which is pre-pended to the name to refer
    # formally to the certificate subject.
    member title : ::String, "Title"

    # Family name. In the US and the UK, for example, the surname of an
    # individual is ordered last. In Asian cultures the surname is typically
    # ordered first.
    member surname : ::String, "Surname"

    # First name.
    member given_name : ::String, "GivenName"

    # Concatenation that typically contains the first letter of the
    # **GivenName**, the first letter of the middle name if one exists, and
    # the first letter of the **Surname**.
    member initials : ::String, "Initials"

    # Typically a shortened version of a longer **GivenName**. For example,
    # Jonathan is often shortened to John. Elizabeth is often shortened to
    # Beth, Liz, or Eliza.
    member pseudonym : ::String, "Pseudonym"

    # Typically a qualifier appended to the name of an individual. Examples
    # include Jr. for junior, Sr. for senior, and III for third.
    member generation_qualifier : ::String, "GenerationQualifier"

    # Contains a sequence of one or more X.500 relative distinguished names
    # (RDNs), each of which consists of an object identifier (OID) and a
    # value. For more information, see NIST’s definition of [Object
    # Identifier
    # (OID)](https://csrc.nist.gov/glossary/term/Object_Identifier).
    #
    # **Note:**
    #
    # Custom attributes cannot be used in combination with standard
    # attributes.
    member custom_attributes : ::Array(AWS::ACMPCA::CustomAttribute), "CustomAttributes"

    define_shape_methods
  end

  # Provides access information used by the `authorityInfoAccess` and
  # `subjectInfoAccess` extensions described in [RFC
  # 5280](https://datatracker.ietf.org/doc/html/rfc5280).
  class AccessDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type and format of `AccessDescription` information.
    member access_method : AWS::ACMPCA::AccessMethod, "AccessMethod", required: true

    # **Required.**
    # The location of `AccessDescription` information.
    member access_location : AWS::ACMPCA::GeneralName, "AccessLocation", required: true

    define_shape_methods
  end

  # Describes the type and format of extension access. Only one of
  # `CustomObjectIdentifier` or `AccessMethodType` may be provided.
  # Providing both results in `InvalidArgsException`.
  class AccessMethod
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object identifier (OID) specifying the `AccessMethod`. The OID must
    # satisfy the regular expression shown below. For more information, see
    # NIST's definition of [Object Identifier
    # (OID)](https://csrc.nist.gov/glossary/term/Object_Identifier).
    member custom_object_identifier : ::String, "CustomObjectIdentifier"

    # Specifies the `AccessMethod`.
    member access_method_type : (AWS::ACMPCA::AccessMethodType | ::String), "AccessMethodType", converter: AWS::ACMPCA::Converters::AccessMethodType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::AccessMethodType, AccessMethodType,
    {CaRepository, "CA_REPOSITORY", ""},
    {ResourcePkiManifest, "RESOURCE_PKI_MANIFEST", ""},
    {ResourcePkiNotify, "RESOURCE_PKI_NOTIFY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::ActionType, ActionType,
    {IssueCertificate, "IssueCertificate", ""},
    {GetCertificate, "GetCertificate", ""},
    {ListPermissions, "ListPermissions", ""},
    {CreateCertificateAuthorityAssociation, "CreateCertificateAuthorityAssociation", ""},
    {DescribeCertificateAuthority, "DescribeCertificateAuthority", ""},
    {GetCertificateAuthorityCertificate, "GetCertificateAuthorityCertificate", ""},
    {DeleteCertificateAuthorityAssociation, "DeleteCertificateAuthorityAssociation", ""},
  )

  # Contains X.509 certificate information to be placed in an issued
  # certificate. An `APIPassthrough` or `APICSRPassthrough` template variant
  # must be selected, or else this parameter is ignored.
  #
  # If conflicting or duplicate certificate information is supplied from
  # other sources, Amazon Web Services Private CA applies [order of
  # operation
  # rules](https://docs.aws.amazon.com/privateca/latest/userguide/UsingTemplates.html#template-order-of-operations)
  # to determine what information is used.
  class ApiPassthrough
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies X.509 extension information for a certificate.
    member extensions : AWS::ACMPCA::Extensions, "Extensions"

    member subject : AWS::ACMPCA::ASN1Subject, "Subject"

    define_shape_methods
  end

  # Represents an association between a service-affiliated private
  # certificate authority (CA) and an Amazon Web Services resource. The
  # affiliated Amazon Web Services service uses the private CA to issue
  # certificates for the associated resource.
  class Association
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the service-affiliated private CA.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # The Amazon Resource Name (ARN) of the Amazon Web Services resource
    # associated with the private CA.
    member associated_resource_arn : ::String, "AssociatedResourceArn"

    # The date and time at which the association was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::AuditReportResponseFormat, AuditReportResponseFormat,
    {Json, "JSON", ""},
    {Csv, "CSV", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::AuditReportStatus, AuditReportStatus,
    {Creating, "CREATING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  class BatchCreateCertificateAuthorityReplicaRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the primary CA to replicate. This
    # must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The replicas to create, one entry for each replica Region. You can
    # specify up to 20 entries.
    member replicas : ::Array(AWS::ACMPCA::BatchCreateCertificateAuthorityReplicaRequestEntry), "Replicas", required: true

    define_shape_methods
  end

  # Describes a replica to create in a
  # [BatchCreateCertificateAuthorityReplica](https://docs.aws.amazon.com/privateca/latest/APIReference/API_BatchCreateCertificateAuthorityReplica.html)
  # request.
  class BatchCreateCertificateAuthorityReplicaRequestEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Web Services Region in which to create the replica. Specify
    # a Region other than the Region of the primary CA. If the Region is an
    # opt-in Region, you must enable it for your account first.
    member replica_region : ::String, "ReplicaRegion", required: true

    # **Required.**
    # A unique, case-sensitive string that ensures the
    # `BatchCreateCertificateAuthorityReplica` request for this Region
    # completes no more than one time. If this token matches a previous
    # request, Amazon Web Services Private CA returns the same replica
    # instead of creating another one.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    # The key-value pairs to attach to the replica. You can attach up to 50
    # tags to a private CA. Amazon Web Services Private CA doesn't copy the
    # tags of the primary CA to the replica.
    member tags : ::Array(AWS::ACMPCA::Tag), "Tags"

    define_shape_methods
  end

  class BatchCreateCertificateAuthorityReplicaResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The replicas that Amazon Web Services Private CA started to create. A
    # new replica has the status `CREATING`. If you retry an entry with the
    # same idempotency token, Amazon Web Services Private CA returns the
    # replica from the original request.
    member successful : ::Array(AWS::ACMPCA::Replica), "Successful"

    # The replica Regions where the request failed, with the reason for each
    # failure.
    member failed : ::Array(AWS::ACMPCA::FailedReplica), "Failed"

    define_shape_methods
  end

  # Contains information about your private certificate authority (CA). Your
  # private CA can issue and revoke X.509 digital certificates. Digital
  # certificates verify that the entity named in the certificate **Subject**
  # field owns or controls the public key contained in the **Subject Public
  # Key Info** field. Call the
  # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
  # action to create your private CA. You must then call the
  # [GetCertificateAuthorityCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetCertificateAuthorityCertificate.html)
  # action to retrieve a private CA certificate signing request (CSR). Sign
  # the CSR with your Amazon Web Services Private CA-hosted or on-premises
  # root or subordinate CA certificate. Call the
  # [ImportCertificateAuthorityCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ImportCertificateAuthorityCertificate.html)
  # action to import the signed certificate into Certificate Manager (ACM).
  class CertificateAuthority
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Amazon Resource Name (ARN) for your private certificate authority
    # (CA). The format is `12345678-1234-1234-1234-123456789012`.
    member arn : ::String, "Arn"

    # The Amazon Web Services account ID that owns the certificate
    # authority.
    member owner_account : ::String, "OwnerAccount"

    # Date and time at which your private CA was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Date and time at which your private CA was last updated.
    member last_state_change_at : ::Time, "LastStateChangeAt", converter: AWS::JSON::EpochSecondsConverter

    # Type of your private CA.
    member type_ : (AWS::ACMPCA::CertificateAuthorityType | ::String), "Type", converter: AWS::ACMPCA::Converters::CertificateAuthorityType

    # Serial number of your private CA.
    member serial : ::String, "Serial"

    # Status of your private CA.
    member status : (AWS::ACMPCA::CertificateAuthorityStatus | ::String), "Status", converter: AWS::ACMPCA::Converters::CertificateAuthorityStatus

    # Date and time before which your private CA certificate is not valid.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter

    # Date and time after which your private CA certificate is not valid.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter

    # Reason the request to create your private CA failed.
    member failure_reason : (AWS::ACMPCA::FailureReason | ::String), "FailureReason", converter: AWS::ACMPCA::Converters::FailureReason

    # Your private CA configuration.
    member certificate_authority_configuration : AWS::ACMPCA::CertificateAuthorityConfiguration, "CertificateAuthorityConfiguration"

    # Information about the Online Certificate Status Protocol (OCSP)
    # configuration or certificate revocation list (CRL) created and
    # maintained by your private CA.
    member revocation_configuration : AWS::ACMPCA::RevocationConfiguration, "RevocationConfiguration"

    # The period during which a deleted CA can be restored. For more
    # information, see the `PermanentDeletionTimeInDays` parameter of the
    # [DeleteCertificateAuthorityRequest](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeleteCertificateAuthorityRequest.html)
    # action.
    member restorable_until : ::Time, "RestorableUntil", converter: AWS::JSON::EpochSecondsConverter

    # Defines a cryptographic key management compliance standard for
    # handling and protecting CA keys.
    #
    # Default: FIPS_140_2_LEVEL_3_OR_HIGHER
    #
    # **Note:**
    #
    # Starting January 26, 2023, Amazon Web Services Private CA protects all
    # CA private keys in non-China regions using hardware security modules
    # (HSMs) that comply with FIPS PUB 140-2 Level 3.
    #
    # For information about security standard support in different Amazon
    # Web Services Regions, see [Storage and security compliance of Amazon
    # Web Services Private CA private
    # keys](https://docs.aws.amazon.com/privateca/latest/userguide/data-protection.html#private-keys).
    member key_storage_security_standard : (AWS::ACMPCA::KeyStorageSecurityStandard | ::String), "KeyStorageSecurityStandard", converter: AWS::ACMPCA::Converters::KeyStorageSecurityStandard

    # Specifies whether the CA issues general-purpose certificates that
    # typically require a revocation mechanism, short-lived certificates
    # that might omit revocation because they expire quickly, or
    # certificates that only an affiliated Amazon Web Services service can
    # issue. Short-lived certificate validity is limited to seven days. For
    # `SERVICE_AFFILIATED`, you must also specify `ServiceAffiliation`.
    #
    # You can't change the usage mode after you create the CA.
    #
    # The default value is GENERAL_PURPOSE.
    member usage_mode : (AWS::ACMPCA::CertificateAuthorityUsageMode | ::String), "UsageMode", converter: AWS::ACMPCA::Converters::CertificateAuthorityUsageMode

    # Service-affiliation details for the CA. Present only when the CA is
    # service-affiliated.
    member service_affiliation : AWS::ACMPCA::ServiceAffiliation, "ServiceAffiliation"

    # The multi-Region configuration of the private CA. This field is
    # present only when the private CA is the primary or a replica of a
    # multi-Region CA.
    member multi_region_configuration : AWS::ACMPCA::MultiRegionConfiguration, "MultiRegionConfiguration"

    define_shape_methods
  end

  # Contains configuration information for your private certificate
  # authority (CA). This includes information about the class of public key
  # algorithm and the key pair that your private CA creates when it issues a
  # certificate. It also includes the signature algorithm that it uses when
  # issuing certificates, and its X.500 distinguished name. You must specify
  # this information when you call the
  # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
  # action.
  class CertificateAuthorityConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Type of the public key algorithm and size, in bits, of the key pair
    # that your CA creates when it issues a certificate. When you create a
    # subordinate CA, you must use a key algorithm supported by the parent
    # CA.
    member key_algorithm : (AWS::ACMPCA::KeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::ACMPCA::Converters::KeyAlgorithm, required: true

    # **Required.**
    # Name of the algorithm your private CA uses to sign certificate
    # requests.
    #
    # This parameter should not be confused with the `SigningAlgorithm`
    # parameter of the `IssueCertificate` API action, which is used to sign
    # certificates when they are issued.
    member signing_algorithm : (AWS::ACMPCA::SigningAlgorithm | ::String), "SigningAlgorithm", converter: AWS::ACMPCA::Converters::SigningAlgorithm, required: true

    # **Required.**
    # Structure that contains X.500 distinguished name information for your
    # private CA.
    member subject : AWS::ACMPCA::ASN1Subject, "Subject", required: true

    # Specifies information to be added to the extension section of the
    # certificate signing request (CSR).
    member csr_extensions : AWS::ACMPCA::CsrExtensions, "CsrExtensions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::CertificateAuthorityStatus, CertificateAuthorityStatus,
    {Creating, "CREATING", ""},
    {PendingCertificate, "PENDING_CERTIFICATE", ""},
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
    {Disabled, "DISABLED", ""},
    {Expired, "EXPIRED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::CertificateAuthorityType, CertificateAuthorityType,
    {Root, "ROOT", ""},
    {Subordinate, "SUBORDINATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::CertificateAuthorityUsageMode, CertificateAuthorityUsageMode,
    {GeneralPurpose, "GENERAL_PURPOSE", ""},
    {ShortLivedCertificate, "SHORT_LIVED_CERTIFICATE", ""},
    {ServiceAffiliated, "SERVICE_AFFILIATED", "Only the Amazon Web Services service that the CA is affiliated with can\nissue certificates from it, on behalf of its resources."},
  )

  struct CertificateMismatchExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate authority certificate you are importing does not comply
  # with conditions specified in the certificate that signed it.
  class CertificateMismatchException < ServiceError
    cbor_error CertificateMismatchExceptionPayload, message: message
  end

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A previous update to your private CA is still ongoing.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource involved in the conflict.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The request was rejected because it conflicts with the current state of
  # the specified resource.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateCertificateAuthorityAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the service-affiliated private CA to
    # associate the resource with.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource to
    # associate with the private CA.
    member associated_resource_arn : ::String, "AssociatedResourceArn", required: true

    define_shape_methods
  end

  class CreateCertificateAuthorityAuditReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the CA to be audited. This is of the
    # form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The name of the S3 bucket that will contain the audit report.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # **Required.**
    # The format in which to create the report. This can be either **JSON**
    # or **CSV**.
    member audit_report_response_format : (AWS::ACMPCA::AuditReportResponseFormat | ::String), "AuditReportResponseFormat", converter: AWS::ACMPCA::Converters::AuditReportResponseFormat, required: true

    define_shape_methods
  end

  class CreateCertificateAuthorityAuditReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An alphanumeric string that contains a report identifier.
    member audit_report_id : ::String, "AuditReportId"

    # The **key** that uniquely identifies the report file in your S3
    # bucket.
    member s3_key : ::String, "S3Key"

    define_shape_methods
  end

  class CreateCertificateAuthorityReplicaRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the primary CA to replicate. This
    # must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The Amazon Web Services Region in which to create the replica. Specify
    # a Region other than the Region of the primary CA. If the Region is an
    # opt-in Region, you must enable it for your account first.
    member replica_region : ::String, "ReplicaRegion", required: true

    # The key-value pairs to attach to the replica. You can attach up to 50
    # tags to a private CA. Amazon Web Services Private CA doesn't copy the
    # tags of the primary CA to the replica.
    member tags : ::Array(AWS::ACMPCA::Tag), "Tags"

    # A unique, case-sensitive string that ensures the request completes no
    # more than one time. If this token matches a previous request, Amazon
    # Web Services Private CA returns the same replica instead of creating
    # another one.
    #
    # If you don't specify an idempotency token, the Amazon Web Services SDK
    # generates one for you.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCertificateAuthorityReplicaResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The replica that Amazon Web Services Private CA started to create. A
    # new replica has the status `CREATING`. If you retry the request with
    # the same idempotency token, Amazon Web Services Private CA returns the
    # replica from the original request.
    member replica : AWS::ACMPCA::Replica, "Replica"

    define_shape_methods
  end

  class CreateCertificateAuthorityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name and bit size of the private key algorithm, the name of the
    # signing algorithm, and X.500 certificate subject information.
    member certificate_authority_configuration : AWS::ACMPCA::CertificateAuthorityConfiguration, "CertificateAuthorityConfiguration", required: true

    # Contains information to enable support for Online Certificate Status
    # Protocol (OCSP), certificate revocation list (CRL), both protocols, or
    # neither. By default, both certificate validation mechanisms are
    # disabled.
    #
    # The following requirements apply to revocation configurations.
    #
    # - A configuration disabling CRLs or OCSP must contain only the
    #   `Enabled=False` parameter, and will fail if other parameters such as
    #   `CustomCname` or `ExpirationInDays` are included.
    # - In a CRL configuration, the `S3BucketName` parameter must conform to
    #   [Amazon S3 bucket naming
    #   rules](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html).
    # - A configuration containing a custom Canonical Name (CNAME) parameter
    #   for CRLs or OCSP must conform to
    #   [RFC2396](https://www.ietf.org/rfc/rfc2396.txt) restrictions on the
    #   use of special characters in a CNAME.
    # - In a CRL or OCSP configuration, the value of a CNAME parameter must
    #   not include a protocol prefix such as "http://" or "https://".
    #
    # For more information, see the
    # [OcspConfiguration](https://docs.aws.amazon.com/privateca/latest/APIReference/API_OcspConfiguration.html)
    # and
    # [CrlConfiguration](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CrlConfiguration.html)
    # types.
    member revocation_configuration : AWS::ACMPCA::RevocationConfiguration, "RevocationConfiguration"

    # **Required.**
    # The type of the certificate authority.
    member certificate_authority_type : (AWS::ACMPCA::CertificateAuthorityType | ::String), "CertificateAuthorityType", converter: AWS::ACMPCA::Converters::CertificateAuthorityType, required: true

    # Custom string that can be used to distinguish between calls to the
    # **CreateCertificateAuthority** action. Idempotency tokens for
    # **CreateCertificateAuthority** time out after five minutes. Therefore,
    # if you call **CreateCertificateAuthority** multiple times with the
    # same idempotency token within five minutes, Amazon Web Services
    # Private CA recognizes that you are requesting only certificate
    # authority and will issue only one. If you change the idempotency token
    # for each call, Amazon Web Services Private CA recognizes that you are
    # requesting multiple certificate authorities.
    member idempotency_token : ::String, "IdempotencyToken"

    # Specifies a cryptographic key management compliance standard for
    # handling and protecting CA keys.
    #
    # Default: FIPS_140_2_LEVEL_3_OR_HIGHER
    #
    # **Note:**
    #
    # Some Amazon Web Services Regions don't support the default value. When
    # you create a CA in these Regions, you must use
    # `CCPC_LEVEL_1_OR_HIGHER` for the `KeyStorageSecurityStandard`
    # parameter. If you don't, the operation returns an
    # `InvalidArgsException` with this message: "A certificate authority
    # cannot be created in this region with the specified security
    # standard."
    #
    # For information about security standard support in different Amazon
    # Web Services Regions, see [Storage and security compliance of Amazon
    # Web Services Private CA private
    # keys](https://docs.aws.amazon.com/privateca/latest/userguide/data-protection.html#private-keys).
    member key_storage_security_standard : (AWS::ACMPCA::KeyStorageSecurityStandard | ::String), "KeyStorageSecurityStandard", converter: AWS::ACMPCA::Converters::KeyStorageSecurityStandard

    # Key-value pairs that will be attached to the new private CA. You can
    # associate up to 50 tags with a private CA. For information using tags
    # with IAM to manage permissions, see [Controlling Access Using IAM
    # Tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_iam-tags.html).
    member tags : ::Array(AWS::ACMPCA::Tag), "Tags"

    # Specifies whether the CA issues general-purpose certificates that
    # typically require a revocation mechanism, short-lived certificates
    # that might omit revocation because they expire quickly, or
    # certificates that only an affiliated Amazon Web Services service can
    # issue. Short-lived certificate validity is limited to seven days. For
    # `SERVICE_AFFILIATED`, you must also specify `ServiceAffiliation`.
    #
    # You can't change the usage mode after you create the CA.
    #
    # The default value is GENERAL_PURPOSE.
    member usage_mode : (AWS::ACMPCA::CertificateAuthorityUsageMode | ::String), "UsageMode", converter: AWS::ACMPCA::Converters::CertificateAuthorityUsageMode

    # Specifies the Amazon Web Services service that can issue certificates
    # from the new private CA. Specify this parameter when you set
    # `UsageMode` to `SERVICE_AFFILIATED`. You can't change the service
    # affiliation after you create the CA.
    member service_affiliation : AWS::ACMPCA::ServiceAffiliation, "ServiceAffiliation"

    define_shape_methods
  end

  class CreateCertificateAuthorityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If successful, the Amazon Resource Name (ARN) of the certificate
    # authority (CA). This is of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    define_shape_methods
  end

  class CreatePermissionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the CA that grants the permissions.
    # You can find the ARN by calling the
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # action. This must have the following form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The Amazon Web Services service or identity that receives the
    # permission. At this time, the only valid principal is
    # `acm.amazonaws.com`.
    member principal : ::String, "Principal", required: true

    # The ID of the calling account.
    member source_account : ::String, "SourceAccount"

    # **Required.**
    # The actions that the specified Amazon Web Services service principal
    # can use. These include `IssueCertificate`, `GetCertificate`, and
    # `ListPermissions`.
    member actions : ::Array((AWS::ACMPCA::ActionType | ::String)), "Actions", converter: ::JSON::ArrayConverter(AWS::ACMPCA::Converters::ActionType), required: true

    define_shape_methods
  end

  # Contains configuration information for a certificate revocation list
  # (CRL). Your private certificate authority (CA) creates base CRLs. Delta
  # CRLs are not supported. You can enable CRLs for your new or an existing
  # private CA by setting the **Enabled** parameter to `true`. Your private
  # CA writes CRLs to an S3 bucket that you specify in the **S3BucketName**
  # parameter. You can hide the name of your bucket by specifying a value
  # for the **CustomCname** parameter. Your private CA by default copies the
  # CNAME or the S3 bucket name to the **CRL Distribution Points** extension
  # of each certificate it issues. If you want to configure this default
  # behavior to be something different, you can set the
  # **CrlDistributionPointExtensionConfiguration** parameter. Your S3 bucket
  # policy must give write permission to Amazon Web Services Private CA.
  #
  # Amazon Web Services Private CA assets that are stored in Amazon S3 can
  # be protected with encryption. For more information, see [Encrypting Your
  # CRLs](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#crl-encryption).
  #
  # Your private CA uses the value in the **ExpirationInDays** parameter to
  # calculate the **nextUpdate** field in the CRL. The CRL is refreshed
  # prior to a certificate's expiration date or when a certificate is
  # revoked. When a certificate is revoked, it appears in the CRL until the
  # certificate expires, and then in one additional CRL after expiration,
  # and it always appears in the audit report.
  #
  # A CRL is typically updated approximately 30 minutes after a certificate
  # is revoked. If for any reason a CRL update fails, Amazon Web Services
  # Private CA makes further attempts every 15 minutes.
  #
  # CRLs contain the following fields:
  #
  # - **Version**: The current version number defined in RFC 5280 is V2. The
  #   integer value is 0x1.
  # - **Signature Algorithm**: The name of the algorithm used to sign the
  #   CRL.
  # - **Issuer**: The X.500 distinguished name of your private CA that
  #   issued the CRL.
  # - **Last Update**: The issue date and time of this CRL.
  # - **Next Update**: The day and time by which the next CRL will be
  #   issued.
  # - **Revoked Certificates**: List of revoked certificates. Each list item
  #   contains the following information. **Serial Number**: The serial
  #   number, in hexadecimal format, of the revoked certificate.
  # - **Revocation Date**: Date and time the certificate was revoked.
  # - **CRL Entry Extensions**: Optional extensions for the CRL entry.
  #   **X509v3 CRL Reason Code**: Reason the certificate was revoked.
  #
  # **CRL Extensions**: Optional extensions for the CRL.
  #
  # - **X509v3 Authority Key Identifier**: Identifies the public key
  #   associated with the private key used to sign the certificate.
  # - **X509v3 CRL Number:**: Decimal sequence number for the CRL.
  #
  # **Signature Algorithm**: Algorithm used by your private CA to sign the
  # CRL.
  #
  # **Signature Value**: Signature computed over the CRL.
  #
  # Certificate revocation lists created by Amazon Web Services Private CA
  # are DER-encoded. You can use the following OpenSSL command to list a
  # CRL.
  #
  # `openssl crl -inform DER -text -in crl_path -noout`
  #
  # For more information, see [Planning a certificate revocation list
  # (CRL)](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html)
  # in the *Amazon Web Services Private Certificate Authority User Guide*
  class CrlConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Boolean value that specifies whether certificate revocation lists
    # (CRLs) are enabled. You can use this value to enable certificate
    # revocation for a new CA when you call the
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
    # action or for an existing CA when you call the
    # [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
    # action.
    member enabled : ::Bool, "Enabled", required: true

    # Validity period of the CRL in days.
    member expiration_in_days : ::Int32, "ExpirationInDays"

    # Name inserted into the certificate **CRL Distribution Points**
    # extension that enables the use of an alias for the CRL distribution
    # point. Use this value if you don't want the name of your S3 bucket to
    # be public.
    #
    # **Note:**
    #
    # The content of a Canonical Name (CNAME) record must conform to
    # [RFC2396](https://www.ietf.org/rfc/rfc2396.txt) restrictions on the
    # use of special characters in URIs. Additionally, the value of the
    # CNAME must not include a protocol prefix such as "http://" or
    # "https://".
    member custom_cname : ::String, "CustomCname"

    # Name of the S3 bucket that contains the CRL. If you do not provide a
    # value for the **CustomCname** argument, the name of your S3 bucket is
    # placed into the **CRL Distribution Points** extension of the issued
    # certificate. You can change the name of your bucket by calling the
    # [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
    # operation. You must specify a [bucket
    # policy](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-policies)
    # that allows Amazon Web Services Private CA to write the CRL to your
    # bucket.
    #
    # **Note:**
    #
    # The `S3BucketName` parameter must conform to the [S3 bucket naming
    # rules](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html).
    member s3_bucket_name : ::String, "S3BucketName"

    # Determines whether the CRL will be publicly readable or privately held
    # in the CRL Amazon S3 bucket. If you choose PUBLIC_READ, the CRL will
    # be accessible over the public internet. If you choose
    # BUCKET_OWNER_FULL_CONTROL, only the owner of the CRL S3 bucket can
    # access the CRL, and your PKI clients may need an alternative method of
    # access.
    #
    # If no value is specified, the default is `PUBLIC_READ`.
    #
    # *Note:* This default can cause CA creation to fail in some
    # circumstances. If you have have enabled the Block Public Access (BPA)
    # feature in your S3 account, then you must specify the value of this
    # parameter as `BUCKET_OWNER_FULL_CONTROL`, and not doing so results in
    # an error. If you have disabled BPA in S3, then you can specify either
    # `BUCKET_OWNER_FULL_CONTROL` or `PUBLIC_READ` as the value.
    #
    # For more information, see [Blocking public access to the S3
    # bucket](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-bpa).
    member s3_object_acl : (AWS::ACMPCA::S3ObjectAcl | ::String), "S3ObjectAcl", converter: AWS::ACMPCA::Converters::S3ObjectAcl

    # Configures the behavior of the CRL Distribution Point extension for
    # certificates issued by your certificate authority. If this field is
    # not provided, then the CRl Distribution Point Extension will be
    # present and contain the default CRL URL.
    member crl_distribution_point_extension_configuration : AWS::ACMPCA::CrlDistributionPointExtensionConfiguration, "CrlDistributionPointExtensionConfiguration"

    # Specifies whether to create a complete or partitioned CRL. This
    # setting determines the maximum number of certificates that the
    # certificate authority can issue and revoke. For more information, see
    # [Amazon Web Services Private CA
    # quotas](https://docs.aws.amazon.com/general/latest/gr/pca.html#limits_pca).
    #
    # - `COMPLETE` - The default setting. Amazon Web Services Private CA
    #   maintains a single CRL ﬁle for all unexpired certiﬁcates issued
    #   by a CA that have been revoked for any reason. Each certiﬁcate
    #   that Amazon Web Services Private CA issues is bound to a speciﬁc
    #   CRL through its CRL distribution point (CDP) extension, deﬁned in
    #   [RFC
    #   5280](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.9).
    # - `PARTITIONED` - Compared to complete CRLs, partitioned CRLs
    #   dramatically increase the number of certiﬁcates your private CA
    #   can issue. When using partitioned CRLs, you must validate that the
    #   CRL's associated issuing distribution point (IDP) URI matches the
    #   certiﬁcate's CDP URI to ensure the right CRL has been fetched.
    #   Amazon Web Services Private CA marks the IDP extension as critical,
    #   which your client must be able to process.
    member crl_type : (AWS::ACMPCA::CrlType | ::String), "CrlType", converter: AWS::ACMPCA::Converters::CrlType

    # Designates a custom ﬁle path in S3 for CRL(s). For example,
    # `http:/// /.crl`.
    member custom_path : ::String, "CustomPath"

    define_shape_methods
  end

  # Contains configuration information for the default behavior of the CRL
  # Distribution Point (CDP) extension in certificates issued by your CA.
  # This extension contains a link to download the CRL, so you can check
  # whether a certificate has been revoked. To choose whether you want this
  # extension omitted or not in certificates issued by your CA, you can set
  # the **OmitExtension** parameter.
  class CrlDistributionPointExtensionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Configures whether the CRL Distribution Point extension should be
    # populated with the default URL to the CRL. If set to `true`, then the
    # CDP extension will not be present in any certificates issued by that
    # CA unless otherwise specified through CSR or API passthrough.
    #
    # **Note:**
    #
    # Only set this if you have another way to distribute the CRL
    # Distribution Points for certificates issued by your CA, such as the
    # Matter Distributed Compliance Ledger
    #
    # This configuration cannot be enabled with a custom CNAME set.
    member omit_extension : ::Bool, "OmitExtension", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::CrlType, CrlType,
    {Complete, "COMPLETE", ""},
    {Partitioned, "PARTITIONED", ""},
  )

  # Describes the certificate extensions to be added to the certificate
  # signing request (CSR).
  class CsrExtensions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the purpose of the certificate and of the key contained in
    # the certificate.
    member key_usage : AWS::ACMPCA::KeyUsage, "KeyUsage"

    # For CA certificates, provides a path to additional information
    # pertaining to the CA, such as revocation and policy. For more
    # information, see [Subject Information
    # Access](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.2.2)
    # in RFC 5280.
    member subject_information_access : ::Array(AWS::ACMPCA::AccessDescription), "SubjectInformationAccess"

    define_shape_methods
  end

  # Defines the X.500 relative distinguished name (RDN).
  class CustomAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the object identifier (OID) of the attribute type of the
    # relative distinguished name (RDN).
    member object_identifier : ::String, "ObjectIdentifier", required: true

    # **Required.**
    # Specifies the attribute value of relative distinguished name (RDN).
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Specifies the X.509 extension information for a certificate.
  #
  # Extensions present in `CustomExtensions` follow the `ApiPassthrough`
  # [template
  # rules](https://docs.aws.amazon.com/privateca/latest/userguide/UsingTemplates.html#template-order-of-operations).
  class CustomExtension
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the object identifier (OID) of the X.509 extension. For more
    # information, see the [Global OID reference
    # database.](https://oidref.com/2.5.29)
    member object_identifier : ::String, "ObjectIdentifier", required: true

    # **Required.**
    # Specifies the base64-encoded value of the X.509 extension.
    member value : ::String, "Value", required: true

    # Specifies the critical flag of the X.509 extension.
    member critical : ::Bool, "Critical"

    define_shape_methods
  end

  class DeleteCertificateAuthorityAssociationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the service-affiliated private CA
    # whose association you want to remove.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the associated Amazon Web Services
    # resource to remove.
    member associated_resource_arn : ::String, "AssociatedResourceArn", required: true

    define_shape_methods
  end

  class DeleteCertificateAuthorityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html).
    # This must have the following form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # The number of days to make a CA restorable after it has been deleted.
    # This can be anywhere from 7 to 30 days, with 30 being the default.
    member permanent_deletion_time_in_days : ::Int32, "PermanentDeletionTimeInDays"

    define_shape_methods
  end

  class DeletePermissionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the private CA that issued the
    # permissions. You can find the CA's ARN by calling the
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # action. This must have the following form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The Amazon Web Services service or identity that will have its CA
    # permissions revoked. At this time, the only valid service principal is
    # `acm.amazonaws.com`
    member principal : ::String, "Principal", required: true

    # The Amazon Web Services account that calls this action.
    member source_account : ::String, "SourceAccount"

    define_shape_methods
  end

  class DeletePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the private CA that will have its
    # policy deleted. You can find the CA's ARN by calling the
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # action. The ARN value must have the form
    # `arn:aws:acm-pca:region:account:certificate-authority/01234567-89ab-cdef-0123-0123456789ab`.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DescribeCertificateAuthorityAuditReportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the private CA. This must be of the
    # form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The report ID returned by calling the
    # [CreateCertificateAuthorityAuditReport](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthorityAuditReport.html)
    # action.
    member audit_report_id : ::String, "AuditReportId", required: true

    define_shape_methods
  end

  class DescribeCertificateAuthorityAuditReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether report creation is in progress, has succeeded, or
    # has failed.
    member audit_report_status : (AWS::ACMPCA::AuditReportStatus | ::String), "AuditReportStatus", converter: AWS::ACMPCA::Converters::AuditReportStatus

    # Name of the S3 bucket that contains the report.
    member s3_bucket_name : ::String, "S3BucketName"

    # S3 **key** that uniquely identifies the report file in your S3 bucket.
    member s3_key : ::String, "S3Key"

    # The date and time at which the report was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeCertificateAuthorityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html).
    # This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class DescribeCertificateAuthorityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A
    # [CertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CertificateAuthority.html)
    # structure that contains information about your private CA.
    member certificate_authority : AWS::ACMPCA::CertificateAuthority, "CertificateAuthority"

    define_shape_methods
  end

  # Describes an Electronic Data Interchange (EDI) entity as described in as
  # defined in [Subject Alternative
  # Name](https://datatracker.ietf.org/doc/html/rfc5280) in RFC 5280.
  class EdiPartyName
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the party name.
    member party_name : ::String, "PartyName", required: true

    # Specifies the name assigner.
    member name_assigner : ::String, "NameAssigner"

    define_shape_methods
  end

  # Specifies additional purposes for which the certified public key may be
  # used other than basic purposes indicated in the `KeyUsage` extension.
  class ExtendedKeyUsage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies a standard `ExtendedKeyUsage` as defined as in [RFC
    # 5280](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.12).
    member extended_key_usage_type : (AWS::ACMPCA::ExtendedKeyUsageType | ::String), "ExtendedKeyUsageType", converter: AWS::ACMPCA::Converters::ExtendedKeyUsageType

    # Specifies a custom `ExtendedKeyUsage` with an object identifier (OID).
    member extended_key_usage_object_identifier : ::String, "ExtendedKeyUsageObjectIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::ExtendedKeyUsageType, ExtendedKeyUsageType,
    {ServerAuth, "SERVER_AUTH", ""},
    {ClientAuth, "CLIENT_AUTH", ""},
    {CodeSigning, "CODE_SIGNING", ""},
    {EmailProtection, "EMAIL_PROTECTION", ""},
    {TimeStamping, "TIME_STAMPING", ""},
    {OcspSigning, "OCSP_SIGNING", ""},
    {SmartCardLogin, "SMART_CARD_LOGIN", ""},
    {DocumentSigning, "DOCUMENT_SIGNING", ""},
    {CertificateTransparency, "CERTIFICATE_TRANSPARENCY", ""},
  )

  # Contains X.509 extension information for a certificate.
  class Extensions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains a sequence of one or more policy information terms, each of
    # which consists of an object identifier (OID) and optional qualifiers.
    # For more information, see NIST's definition of [Object Identifier
    # (OID)](https://csrc.nist.gov/glossary/term/Object_Identifier).
    #
    # In an end-entity certificate, these terms indicate the policy under
    # which the certificate was issued and the purposes for which it may be
    # used. In a CA certificate, these terms limit the set of policies for
    # certification paths that include this certificate.
    member certificate_policies : ::Array(AWS::ACMPCA::PolicyInformation), "CertificatePolicies"

    # Specifies additional purposes for which the certified public key may
    # be used other than basic purposes indicated in the `KeyUsage`
    # extension.
    member extended_key_usage : ::Array(AWS::ACMPCA::ExtendedKeyUsage), "ExtendedKeyUsage"

    member key_usage : AWS::ACMPCA::KeyUsage, "KeyUsage"

    # The subject alternative name extension allows identities to be bound
    # to the subject of the certificate. These identities may be included in
    # addition to or in place of the identity in the subject field of the
    # certificate.
    member subject_alternative_names : ::Array(AWS::ACMPCA::GeneralName), "SubjectAlternativeNames"

    # Contains a sequence of one or more X.509 extensions, each of which
    # consists of an object identifier (OID), a base64-encoded value, and
    # the critical flag. For more information, see the [Global OID reference
    # database.](https://oidref.com/2.5.29)
    member custom_extensions : ::Array(AWS::ACMPCA::CustomExtension), "CustomExtensions"

    define_shape_methods
  end

  # Describes a replica Region where a
  # [BatchCreateCertificateAuthorityReplica](https://docs.aws.amazon.com/privateca/latest/APIReference/API_BatchCreateCertificateAuthorityReplica.html)
  # request failed.
  class FailedReplica
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The replica Region where the request failed.
    member region : ::String, "Region", required: true

    # **Required.**
    # The reason Amazon Web Services Private CA could not create the
    # replica. Valid values:
    #
    # - `CONFLICT` – The Region already has a replica of the CA. You don't
    #   need to retry this Region.
    # - `INVALID_TAG` – A tag for the replica is not valid. Fix the tag,
    #   and then retry the Region.
    # - `LIMIT_EXCEEDED` – The Region is at its quota for CAs. Delete a CA
    #   in the Region or request a quota increase, and then retry the
    #   Region.
    # - `OTHER` – The request failed for another reason. For details, see
    #   `Message`.
    # - `REQUEST_IN_PROGRESS` – An earlier request with the same
    #   idempotency token hasn't finished. Retry the Region later.
    # - `REQUEST_TIMED_OUT` – The request for the Region didn't finish in
    #   time. Retry the Region.
    member failure_reason : (AWS::ACMPCA::ReplicaFailureReason | ::String), "FailureReason", converter: AWS::ACMPCA::Converters::ReplicaFailureReason, required: true

    # **Required.**
    # A description of the failure.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::FailureReason, FailureReason,
    {RequestTimedOut, "REQUEST_TIMED_OUT", ""},
    {UnsupportedAlgorithm, "UNSUPPORTED_ALGORITHM", ""},
    {Other, "OTHER", ""},
  )

  # Describes an ASN.1 X.400 `GeneralName` as defined in [RFC
  # 5280](https://datatracker.ietf.org/doc/html/rfc5280). Only one of the
  # following naming options should be provided. Providing more than one
  # option results in an `InvalidArgsException` error.
  class GeneralName
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Represents `GeneralName` using an `OtherName` object.
    member other_name : AWS::ACMPCA::OtherName, "OtherName"

    # Represents `GeneralName` as an [RFC
    # 822](https://datatracker.ietf.org/doc/html/rfc822) email address.
    member rfc822_name : ::String, "Rfc822Name"

    # Represents `GeneralName` as a DNS name.
    member dns_name : ::String, "DnsName"

    member directory_name : AWS::ACMPCA::ASN1Subject, "DirectoryName"

    # Represents `GeneralName` as an `EdiPartyName` object.
    member edi_party_name : AWS::ACMPCA::EdiPartyName, "EdiPartyName"

    # Represents `GeneralName` as a URI.
    member uniform_resource_identifier : ::String, "UniformResourceIdentifier"

    # Represents `GeneralName` as an IPv4 or IPv6 address.
    member ip_address : ::String, "IpAddress"

    # Represents `GeneralName` as an object identifier (OID).
    member registered_id : ::String, "RegisteredId"

    define_shape_methods
  end

  class GetCertificateAuthorityCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of your private CA. This is of the
    # form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class GetCertificateAuthorityCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Base64-encoded certificate authority (CA) certificate.
    member certificate : ::String, "Certificate"

    # Base64-encoded certificate chain that includes any intermediate
    # certificates and chains up to root certificate that you used to sign
    # your private CA certificate. The chain does not include your private
    # CA certificate. If this is a root CA, the value will be null.
    member certificate_chain : ::String, "CertificateChain"

    define_shape_methods
  end

  class GetCertificateAuthorityCsrRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called the
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
    # action. This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class GetCertificateAuthorityCsrResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The base64 PEM-encoded certificate signing request (CSR) for your
    # private CA certificate.
    member csr : ::String, "Csr"

    define_shape_methods
  end

  class GetCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html).
    # This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The ARN of the issued certificate. The ARN contains the certificate
    # serial number and must be in the following form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012/certificate/286535153982981100925020015808220737245`
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  class GetCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The base64 PEM-encoded certificate specified by the `CertificateArn`
    # parameter.
    member certificate : ::String, "Certificate"

    # The base64 PEM-encoded certificate chain that chains up to the root CA
    # certificate that you used to sign your private CA certificate.
    member certificate_chain : ::String, "CertificateChain"

    define_shape_methods
  end

  class GetPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the private CA that will have its
    # policy retrieved. You can find the CA's ARN by calling the
    # ListCertificateAuthorities action.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The policy attached to the private CA as a JSON document.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class ImportCertificateAuthorityCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html).
    # This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The PEM-encoded certificate for a private CA. This may be a
    # self-signed certificate in the case of a root CA, or it may be signed
    # by another CA that you control.
    member certificate : ::Bytes, "Certificate", converter: AWS::JSON::Base64Converter, required: true

    # A PEM-encoded file that contains all of your certificates, other than
    # the certificate you're importing, chaining up to your root CA. Your
    # Amazon Web Services Private CA-hosted or on-premises root certificate
    # is the last in the chain, and each certificate in the chain signs the
    # one preceding.
    #
    # This parameter must be supplied when you import a subordinate CA. When
    # you import a root CA, there is no chain.
    member certificate_chain : ::Bytes, "CertificateChain", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  struct InvalidArgsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more of the specified arguments was not valid.
  class InvalidArgsException < ServiceError
    cbor_error InvalidArgsExceptionPayload, message: message
  end

  struct InvalidArnExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested Amazon Resource Name (ARN) does not refer to an existing
  # resource.
  class InvalidArnException < ServiceError
    cbor_error InvalidArnExceptionPayload, message: message
  end

  struct InvalidNextTokenExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The token specified in the `NextToken` argument is not valid. Use the
  # token returned from your previous call to
  # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html).
  class InvalidNextTokenException < ServiceError
    cbor_error InvalidNextTokenExceptionPayload, message: message
  end

  struct InvalidPolicyExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource policy is invalid or is missing a required statement. For
  # general information about IAM policy and statement structure, see
  # [Overview of JSON
  # Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#access_policies-json).
  class InvalidPolicyException < ServiceError
    cbor_error InvalidPolicyExceptionPayload, message: message
  end

  struct InvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request action cannot be performed or is prohibited.
  class InvalidRequestException < ServiceError
    cbor_error InvalidRequestExceptionPayload, message: message
  end

  struct InvalidStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The state of the private CA does not allow this action to occur.
  class InvalidStateException < ServiceError
    cbor_error InvalidStateExceptionPayload, message: message
  end

  struct InvalidTagExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The tag associated with the CA is not valid. The invalid argument is
  # contained in the message field.
  class InvalidTagException < ServiceError
    cbor_error InvalidTagExceptionPayload, message: message
  end

  class IssueCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies X.509 certificate information to be included in the issued
    # certificate. An `APIPassthrough` or `APICSRPassthrough` template
    # variant must be selected, or else this parameter is ignored. For more
    # information about using these templates, see [Understanding
    # Certificate
    # Templates](https://docs.aws.amazon.com/privateca/latest/userguide/UsingTemplates.html).
    #
    # If conflicting or duplicate certificate information is supplied during
    # certificate issuance, Amazon Web Services Private CA applies [order of
    # operation
    # rules](https://docs.aws.amazon.com/privateca/latest/userguide/UsingTemplates.html#template-order-of-operations)
    # to determine what information is used.
    member api_passthrough : AWS::ACMPCA::ApiPassthrough, "ApiPassthrough"

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html).
    # This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # The certificate signing request (CSR) for the certificate you want to
    # issue. As an example, you can use the following OpenSSL command to
    # create the CSR and a 2048 bit RSA private key.
    #
    # `openssl req -new -newkey rsa:2048 -days 365 -keyout
    # private/test_cert_priv_key.pem -out csr/test_cert_.csr`
    #
    # If you have a configuration file, you can then use the following
    # OpenSSL command. The `usr_cert` block in the configuration file
    # contains your X509 version 3 extensions.
    #
    # `openssl req -new -config openssl_rsa.cnf -extensions usr_cert -newkey
    # rsa:2048 -days 365 -keyout private/test_cert_priv_key.pem -out
    # csr/test_cert_.csr`
    #
    # Note: A CSR must provide either a *subject name* or a *subject
    # alternative name* or the request will be rejected.
    member csr : ::Bytes, "Csr", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The name of the algorithm that will be used to sign the certificate to
    # be issued.
    #
    # This parameter should not be confused with the `SigningAlgorithm`
    # parameter used to sign a CSR in the `CreateCertificateAuthority`
    # action.
    #
    # **Note:**
    #
    # The specified signing algorithm family (RSA or ECDSA) must match the
    # algorithm family of the CA's secret key.
    member signing_algorithm : (AWS::ACMPCA::SigningAlgorithm | ::String), "SigningAlgorithm", converter: AWS::ACMPCA::Converters::SigningAlgorithm, required: true

    # Specifies a custom configuration template to use when issuing a
    # certificate. If this parameter is not provided, Amazon Web Services
    # Private CA defaults to the `EndEntityCertificate/V1` template. For CA
    # certificates, you should choose the shortest path length that meets
    # your needs. The path length is indicated by the PathLen*N* portion of
    # the ARN, where *N* is the [CA
    # depth](https://docs.aws.amazon.com/privateca/latest/userguide/PcaTerms.html#terms-cadepth).
    #
    # Note: The CA depth configured on a subordinate CA certificate must not
    # exceed the limit set by its parents in the CA hierarchy.
    #
    # For a list of `TemplateArn` values supported by Amazon Web Services
    # Private CA, see [Understanding Certificate
    # Templates](https://docs.aws.amazon.com/privateca/latest/userguide/UsingTemplates.html).
    member template_arn : ::String, "TemplateArn"

    # **Required.**
    # Information describing the end of the validity period of the
    # certificate. This parameter sets the “Not After” date for the
    # certificate.
    #
    # Certificate validity is the period of time during which a certificate
    # is valid. Validity can be expressed as an explicit date and time when
    # the certificate expires, or as a span of time after issuance, stated
    # in days, months, or years. For more information, see
    # [Validity](https://datatracker.ietf.org/doc/html/rfc5280#section-4.1.2.5)
    # in RFC 5280.
    #
    # This value is unaffected when `ValidityNotBefore` is also specified.
    # For example, if `Validity` is set to 20 days in the future, the
    # certificate will expire 20 days from issuance time regardless of the
    # `ValidityNotBefore` value.
    #
    # The end of the validity period configured on a certificate must not
    # exceed the limit set on its parents in the CA hierarchy.
    member validity : AWS::ACMPCA::Validity, "Validity", required: true

    # Information describing the start of the validity period of the
    # certificate. This parameter sets the “Not Before" date for the
    # certificate.
    #
    # By default, when issuing a certificate, Amazon Web Services Private CA
    # sets the "Not Before" date to the issuance time minus 60 minutes. This
    # compensates for clock inconsistencies across computer systems. The
    # `ValidityNotBefore` parameter can be used to customize the “Not
    # Before” value.
    #
    # Unlike the `Validity` parameter, the `ValidityNotBefore` parameter is
    # optional.
    #
    # The `ValidityNotBefore` value is expressed as an explicit date and
    # time, using the `Validity` type value `ABSOLUTE`. For more
    # information, see
    # [Validity](https://docs.aws.amazon.com/privateca/latest/APIReference/API_Validity.html)
    # in this API reference and
    # [Validity](https://datatracker.ietf.org/doc/html/rfc5280#section-4.1.2.5)
    # in RFC 5280.
    member validity_not_before : AWS::ACMPCA::Validity, "ValidityNotBefore"

    # Alphanumeric string that can be used to distinguish between calls to
    # the **IssueCertificate** action. Idempotency tokens for
    # **IssueCertificate** time out after five minutes. Therefore, if you
    # call **IssueCertificate** multiple times with the same idempotency
    # token within five minutes, Amazon Web Services Private CA recognizes
    # that you are requesting only one certificate and will issue only one.
    # If you change the idempotency token for each call, Amazon Web Services
    # Private CA recognizes that you are requesting multiple certificates.
    member idempotency_token : ::String, "IdempotencyToken"

    # Specifies what the response contains. With `ARN`, the default, the
    # response contains only the ARN of the issued certificate. With
    # `CERTIFICATE`, the response also contains the issued certificate and
    # its certificate chain. To use `CERTIFICATE`, you must have the
    # `acm-pca:GetCertificate` permission on the private CA.
    member return_values : (AWS::ACMPCA::IssueCertificateReturnValue | ::String), "ReturnValues", converter: AWS::ACMPCA::Converters::IssueCertificateReturnValue

    define_shape_methods
  end

  class IssueCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the issued certificate and the
    # certificate serial number. This is of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012/certificate/286535153982981100925020015808220737245`
    member certificate_arn : ::String, "CertificateArn"

    # The base64 PEM-encoded issued certificate. This field is present only
    # when the `ReturnValues` parameter is `CERTIFICATE`.
    member certificate : ::String, "Certificate"

    # The base64 PEM-encoded certificate chain that chains up to the root CA
    # certificate. This field is present only when the `ReturnValues`
    # parameter is `CERTIFICATE`.
    member certificate_chain : ::String, "CertificateChain"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::IssueCertificateReturnValue, IssueCertificateReturnValue,
    {Arn, "ARN", ""},
    {Certificate, "CERTIFICATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::KeyAlgorithm, KeyAlgorithm,
    {Rsa2048, "RSA_2048", ""},
    {Rsa3072, "RSA_3072", ""},
    {Rsa4096, "RSA_4096", ""},
    {EcPrime256v1, "EC_prime256v1", ""},
    {EcSecp384r1, "EC_secp384r1", ""},
    {EcSecp521r1, "EC_secp521r1", ""},
    {MlDsa44, "ML_DSA_44", ""},
    {MlDsa65, "ML_DSA_65", ""},
    {MlDsa87, "ML_DSA_87", ""},
    {Sm2, "SM2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::KeyStorageSecurityStandard, KeyStorageSecurityStandard,
    {Fips1402Level2OrHigher, "FIPS_140_2_LEVEL_2_OR_HIGHER", ""},
    {Fips1402Level3OrHigher, "FIPS_140_2_LEVEL_3_OR_HIGHER", ""},
    {CcpcLevel1OrHigher, "CCPC_LEVEL_1_OR_HIGHER", ""},
  )

  # Defines one or more purposes for which the key contained in the
  # certificate can be used. Default value for each option is false.
  class KeyUsage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Key can be used for digital signing.
    member digital_signature : ::Bool, "DigitalSignature", default: false

    # Key can be used for non-repudiation.
    member non_repudiation : ::Bool, "NonRepudiation", default: false

    # Key can be used to encipher data.
    member key_encipherment : ::Bool, "KeyEncipherment", default: false

    # Key can be used to decipher data.
    member data_encipherment : ::Bool, "DataEncipherment", default: false

    # Key can be used in a key-agreement protocol.
    member key_agreement : ::Bool, "KeyAgreement", default: false

    # Key can be used to sign certificates.
    member key_cert_sign : ::Bool, "KeyCertSign", default: false

    # Key can be used to sign CRLs.
    member crl_sign : ::Bool, "CRLSign", default: false

    # Key can be used only to encipher data.
    member encipher_only : ::Bool, "EncipherOnly", default: false

    # Key can be used only to decipher data.
    member decipher_only : ::Bool, "DecipherOnly", default: false

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An Amazon Web Services Private CA quota has been exceeded. See the
  # exception message returned to determine the quota that was exceeded.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListCertificateAuthoritiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response on each page. If additional
    # items exist beyond the number you specify, the `NextToken` element is
    # sent in the response. Use this `NextToken` value in a subsequent
    # request to retrieve additional items.
    #
    # Although the maximum value is 1000, the action only returns a maximum
    # of 100 items.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken"

    # Use this parameter to filter the returned set of certificate
    # authorities based on their owner. The default is SELF.
    member resource_owner : (AWS::ACMPCA::ResourceOwner | ::String), "ResourceOwner", converter: AWS::ACMPCA::Converters::ResourceOwner

    define_shape_methods
  end

  class ListCertificateAuthoritiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When the list is truncated, this value is present and should be used
    # for the `NextToken` parameter in a subsequent pagination request.
    member next_token : ::String, "NextToken"

    # Summary information about each certificate authority you have created.
    member certificate_authorities : ::Array(AWS::ACMPCA::CertificateAuthority), "CertificateAuthorities"

    define_shape_methods
  end

  class ListCertificateAuthorityAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Use this parameter when paginating results to specify the maximum
    # number of associations to return in the response on each page. If
    # additional associations exist beyond the number you specify, the
    # `NextToken` element is sent in the response. Use this `NextToken`
    # value in a subsequent request to retrieve additional associations.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the service-affiliated private CA
    # whose associations you want to list.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class ListCertificateAuthorityAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When the list is truncated, this value is present and should be used
    # for the `NextToken` parameter in a subsequent pagination request.
    member next_token : ::String, "NextToken"

    # Summary information about each Amazon Web Services resource associated
    # with the private CA.
    member associations : ::Array(AWS::ACMPCA::Association), "Associations"

    # Service-affiliation details for the CA whose associations are listed.
    # Present only when the CA is service-affiliated.
    member service_affiliation : AWS::ACMPCA::ServiceAffiliation, "ServiceAffiliation"

    define_shape_methods
  end

  class ListCertificateAuthorityReplicasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of replicas to return on each page. If more
    # replicas exist, the response includes a `NextToken` value that you can
    # use in a subsequent request to retrieve them.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of the `NextToken` parameter from the response you just
    # received.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the primary CA whose replicas you
    # want to list. This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class ListCertificateAuthorityReplicasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When the list is truncated, the response includes this value. To
    # retrieve the next page, pass it as the `NextToken` parameter in a
    # subsequent request.
    member next_token : ::String, "NextToken"

    # Summary information about each replica of the primary CA.
    member replicas : ::Array(AWS::ACMPCA::Replica), "Replicas"

    define_shape_methods
  end

  class ListPermissionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When paginating results, use this parameter to specify the maximum
    # number of items to return in the response. If additional items exist
    # beyond the number you specify, the **NextToken** element is sent in
    # the response. Use this **NextToken** value in a subsequent request to
    # retrieve additional items.
    member max_results : ::Int32, "MaxResults"

    # When paginating results, use this parameter in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of **NextToken** from the response you just received.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Number (ARN) of the private CA to inspect. You can
    # find the ARN by calling the
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # action. This must be of the form:
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    # You can get a private CA's ARN by running the
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # action.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class ListPermissionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When the list is truncated, this value is present and should be used
    # for the **NextToken** parameter in a subsequent pagination request.
    member next_token : ::String, "NextToken"

    # Summary information about each permission assigned by the specified
    # private CA, including the action enabled, the policy provided, and the
    # time of creation.
    member permissions : ::Array(AWS::ACMPCA::Permission), "Permissions"

    define_shape_methods
  end

  class ListTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Use this parameter when paginating results to specify the maximum
    # number of items to return in the response. If additional items exist
    # beyond the number you specify, the **NextToken** element is sent in
    # the response. Use this **NextToken** value in a subsequent request to
    # retrieve additional items.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter when paginating results in a subsequent request
    # after you receive a response with truncated results. Set it to the
    # value of **NextToken** from the response you just received.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called the
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
    # action. This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  class ListTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When the list is truncated, this value is present and should be used
    # for the **NextToken** parameter in a subsequent pagination request.
    member next_token : ::String, "NextToken"

    # The tags associated with your private CA.
    member tags : ::Array(AWS::ACMPCA::Tag), "Tags"

    define_shape_methods
  end

  struct LockoutPreventedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The current action was prevented because it would lock the caller out
  # from performing subsequent actions. Verify that the specified parameters
  # would not result in the caller being denied access to the resource.
  class LockoutPreventedException < ServiceError
    cbor_error LockoutPreventedExceptionPayload, message: message
  end

  struct MalformedCSRExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate signing request is invalid.
  class MalformedCSRException < ServiceError
    cbor_error MalformedCSRExceptionPayload, message: message
  end

  struct MalformedCertificateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more fields in the certificate are invalid.
  class MalformedCertificateException < ServiceError
    cbor_error MalformedCertificateExceptionPayload, message: message
  end

  # Contains information about the role of a private CA in a multi-Region
  # CA.
  class MultiRegionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Whether the private CA is the primary (`PRIMARY`) or a replica
    # (`REPLICA`) of a multi-Region CA.
    member multi_region_type : (AWS::ACMPCA::MultiRegionType | ::String), "MultiRegionType", converter: AWS::ACMPCA::Converters::MultiRegionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::MultiRegionType, MultiRegionType,
    {Primary, "PRIMARY", ""},
    {Replica, "REPLICA", ""},
  )

  # Contains information to enable and configure Online Certificate Status
  # Protocol (OCSP) for validating certificate revocation status.
  #
  # When you revoke a certificate, OCSP responses may take up to 60 minutes
  # to reflect the new status.
  class OcspConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Flag enabling use of the Online Certificate Status Protocol (OCSP) for
    # validating certificate revocation status.
    member enabled : ::Bool, "Enabled", required: true

    # By default, Amazon Web Services Private CA injects an Amazon Web
    # Services domain into certificates being validated by the Online
    # Certificate Status Protocol (OCSP). A customer can alternatively use
    # this object to define a CNAME specifying a customized OCSP domain.
    #
    # **Note:**
    #
    # The content of a Canonical Name (CNAME) record must conform to
    # [RFC2396](https://www.ietf.org/rfc/rfc2396.txt) restrictions on the
    # use of special characters in URIs. Additionally, the value of the
    # CNAME must not include a protocol prefix such as "http://" or
    # "https://".
    #
    # For more information, see [Customizing Online Certificate Status
    # Protocol
    # (OCSP)](https://docs.aws.amazon.com/privateca/latest/userguide/ocsp-customize.html)
    # in the *Amazon Web Services Private Certificate Authority User Guide*.
    member ocsp_custom_cname : ::String, "OcspCustomCname"

    define_shape_methods
  end

  # Defines a custom ASN.1 X.400 `GeneralName` using an object identifier
  # (OID) and value. The OID must satisfy the regular expression shown
  # below. For more information, see NIST's definition of [Object Identifier
  # (OID)](https://csrc.nist.gov/glossary/term/Object_Identifier).
  class OtherName
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies an OID.
    member type_id : ::String, "TypeId", required: true

    # **Required.**
    # Specifies an OID value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Permissions designate which private CA actions can be performed by an
  # Amazon Web Services service or entity. In order for ACM to automatically
  # renew private certificates, you must give the ACM service principal all
  # available permissions (`IssueCertificate`, `GetCertificate`, and
  # `ListPermissions`). Permissions can be assigned with the
  # [CreatePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreatePermission.html)
  # action, removed with the
  # [DeletePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePermission.html)
  # action, and listed with the
  # [ListPermissions](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListPermissions.html)
  # action.
  class Permission
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the private CA from which the
    # permission was issued.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    # The time at which the permission was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services service or entity that holds the permission.
    # At this time, the only valid principal is `acm.amazonaws.com`.
    member principal : ::String, "Principal"

    # The ID of the account that assigned the permission.
    member source_account : ::String, "SourceAccount"

    # The private CA actions that can be performed by the designated Amazon
    # Web Services service.
    member actions : ::Array((AWS::ACMPCA::ActionType | ::String)), "Actions", converter: ::JSON::ArrayConverter(AWS::ACMPCA::Converters::ActionType)

    # The name of the policy that is associated with the permission.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  struct PermissionAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The designated permission has already been given to the user.
  class PermissionAlreadyExistsException < ServiceError
    cbor_error PermissionAlreadyExistsExceptionPayload, message: message
  end

  # Defines the X.509 `CertificatePolicies` extension.
  class PolicyInformation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the object identifier (OID) of the certificate policy under
    # which the certificate was issued. For more information, see NIST's
    # definition of [Object Identifier
    # (OID)](https://csrc.nist.gov/glossary/term/Object_Identifier).
    member cert_policy_id : ::String, "CertPolicyId", required: true

    # Modifies the given `CertPolicyId` with a qualifier. Amazon Web
    # Services Private CA supports the certification practice statement
    # (CPS) qualifier.
    member policy_qualifiers : ::Array(AWS::ACMPCA::PolicyQualifierInfo), "PolicyQualifiers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::PolicyQualifierId, PolicyQualifierId,
    {Cps, "CPS", ""},
  )

  # Modifies the `CertPolicyId` of a `PolicyInformation` object with a
  # qualifier. Amazon Web Services Private CA supports the certification
  # practice statement (CPS) qualifier.
  class PolicyQualifierInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Identifies the qualifier modifying a `CertPolicyId`.
    member policy_qualifier_id : (AWS::ACMPCA::PolicyQualifierId | ::String), "PolicyQualifierId", converter: AWS::ACMPCA::Converters::PolicyQualifierId, required: true

    # **Required.**
    # Defines the qualifier type. Amazon Web Services Private CA supports
    # the use of a URI for a CPS qualifier in this field.
    member qualifier : AWS::ACMPCA::Qualifier, "Qualifier", required: true

    define_shape_methods
  end

  class PutPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the private CA to associate with
    # the policy. The ARN of the CA can be found by calling the
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # action.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The path and file name of a JSON-formatted IAM policy to attach to the
    # specified private CA resource. If this policy does not contain all
    # required statements or if it includes any statement that is not
    # allowed, the `PutPolicy` action returns an `InvalidPolicyException`.
    # For information about IAM policy and statement structure, see
    # [Overview of JSON
    # Policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#access_policies-json).
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  # Defines a `PolicyInformation` qualifier. Amazon Web Services Private CA
  # supports the [certification practice statement (CPS)
  # qualifier](https://datatracker.ietf.org/doc/html/rfc5280#section-4.2.1.4)
  # defined in RFC 5280.
  class Qualifier
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Contains a pointer to a certification practice statement (CPS)
    # published by the CA.
    member cps_uri : ::String, "CpsUri", required: true

    define_shape_methods
  end

  # Contains information about a replica of a multi-Region private
  # certificate authority (CA).
  class Replica
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the replica.
    member arn : ::String, "Arn"

    # The Amazon Web Services Region of the replica.
    member region : ::String, "Region"

    # The status of the replica. Valid values:
    #
    # - `CREATING` – Amazon Web Services Private CA is creating the
    #   replica.
    # - `ACTIVE` – The replica is active.
    # - `DISABLED` – The replica is disabled.
    # - `FAILED` – Amazon Web Services Private CA could not create the
    #   replica. For the cause, see `FailureReason`.
    member status : (AWS::ACMPCA::CertificateAuthorityStatus | ::String), "Status", converter: AWS::ACMPCA::Converters::CertificateAuthorityStatus

    # The reason Amazon Web Services Private CA could not create the
    # replica.
    member failure_reason : (AWS::ACMPCA::FailureReason | ::String), "FailureReason", converter: AWS::ACMPCA::Converters::FailureReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::ReplicaFailureReason, ReplicaFailureReason,
    {RequestTimedOut, "REQUEST_TIMED_OUT", ""},
    {LimitExceeded, "LIMIT_EXCEEDED", ""},
    {InvalidTag, "INVALID_TAG", ""},
    {Conflict, "CONFLICT", ""},
    {RequestInProgress, "REQUEST_IN_PROGRESS", ""},
    {Other, "OTHER", ""},
  )

  struct RequestAlreadyProcessedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request has already been completed.
  class RequestAlreadyProcessedException < ServiceError
    cbor_error RequestAlreadyProcessedExceptionPayload, message: message
  end

  struct RequestFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request has failed for an unspecified reason.
  class RequestFailedException < ServiceError
    cbor_error RequestFailedExceptionPayload, message: message
  end

  struct RequestInProgressExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request is already in progress.
  class RequestInProgressException < ServiceError
    cbor_error RequestInProgressExceptionPayload, message: message
  end

  struct ResourceInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource can not be deleted or modified because it is
  # currently in use.
  class ResourceInUseException < ServiceError
    cbor_error ResourceInUseExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A resource such as a private CA, S3 bucket, certificate, audit report,
  # or policy cannot be found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::ResourceOwner, ResourceOwner,
    {Self, "SELF", ""},
    {OtherAccounts, "OTHER_ACCOUNTS", ""},
  )

  class RestoreCertificateAuthorityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called the
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
    # action. This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    define_shape_methods
  end

  # Certificate revocation information used by the
  # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
  # and
  # [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
  # actions. Your private certificate authority (CA) can configure Online
  # Certificate Status Protocol (OCSP) support and/or maintain a certificate
  # revocation list (CRL). OCSP returns validation information about
  # certificates as requested by clients, and a CRL contains an updated list
  # of certificates revoked by your CA. For more information, see
  # [RevokeCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_RevokeCertificate.html)
  # and [Setting up a certificate revocation
  # method](https://docs.aws.amazon.com/privateca/latest/userguide/revocation-setup.html)
  # in the *Amazon Web Services Private Certificate Authority User Guide*.
  class RevocationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Configuration of the certificate revocation list (CRL), if any,
    # maintained by your private CA. A CRL is typically updated
    # approximately 30 minutes after a certificate is revoked. If for any
    # reason a CRL update fails, Amazon Web Services Private CA makes
    # further attempts every 15 minutes.
    member crl_configuration : AWS::ACMPCA::CrlConfiguration, "CrlConfiguration"

    # Configuration of Online Certificate Status Protocol (OCSP) support, if
    # any, maintained by your private CA. When you revoke a certificate,
    # OCSP responses may take up to 60 minutes to reflect the new status.
    member ocsp_configuration : AWS::ACMPCA::OcspConfiguration, "OcspConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::RevocationReason, RevocationReason,
    {Unspecified, "UNSPECIFIED", ""},
    {KeyCompromise, "KEY_COMPROMISE", ""},
    {CertificateAuthorityCompromise, "CERTIFICATE_AUTHORITY_COMPROMISE", ""},
    {AffiliationChanged, "AFFILIATION_CHANGED", ""},
    {Superseded, "SUPERSEDED", ""},
    {CessationOfOperation, "CESSATION_OF_OPERATION", ""},
    {PrivilegeWithdrawn, "PRIVILEGE_WITHDRAWN", ""},
    {AACompromise, "A_A_COMPROMISE", ""},
  )

  class RevokeCertificateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Amazon Resource Name (ARN) of the private CA that issued the
    # certificate to be revoked. This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # Serial number of the certificate to be revoked. This must be in
    # hexadecimal format. You can retrieve the serial number by calling
    # [GetCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetCertificate.html)
    # with the Amazon Resource Name (ARN) of the certificate you want and
    # the ARN of your private CA. The **GetCertificate** action retrieves
    # the certificate in the PEM format. You can use the following OpenSSL
    # command to list the certificate in text format and copy the
    # hexadecimal serial number.
    #
    # `openssl x509 -in file_path -text -noout`
    #
    # You can also copy the serial number from the console or use the
    # [DescribeCertificate](https://docs.aws.amazon.com/acm/latest/APIReference/API_DescribeCertificate.html)
    # action in the *Certificate Manager API Reference*.
    member certificate_serial : ::String, "CertificateSerial", required: true

    # **Required.**
    # Specifies why you revoked the certificate.
    member revocation_reason : (AWS::ACMPCA::RevocationReason | ::String), "RevocationReason", converter: AWS::ACMPCA::Converters::RevocationReason, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::S3ObjectAcl, S3ObjectAcl,
    {PublicRead, "PUBLIC_READ", ""},
    {BucketOwnerFullControl, "BUCKET_OWNER_FULL_CONTROL", ""},
  )

  # Contains service-affiliation details, such as the affiliated Amazon Web
  # Services service code, for a service-affiliated private certificate
  # authority (CA). Only the Amazon Web Services service that the CA is
  # affiliated with can issue certificates from it. This field is present
  # only for service-affiliated CAs.
  class ServiceAffiliation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A code identifying the Amazon Web Services service that the private CA
    # is affiliated with.
    member service_affiliation_code : ::String, "ServiceAffiliationCode", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::SigningAlgorithm, SigningAlgorithm,
    {Sha256Withecdsa, "SHA256WITHECDSA", ""},
    {Sha384Withecdsa, "SHA384WITHECDSA", ""},
    {Sha512Withecdsa, "SHA512WITHECDSA", ""},
    {Sha256Withrsa, "SHA256WITHRSA", ""},
    {Sha384Withrsa, "SHA384WITHRSA", ""},
    {Sha512Withrsa, "SHA512WITHRSA", ""},
    {Sha256WithrsaPss, "SHA256WITHRSA_PSS", ""},
    {Sha384WithrsaPss, "SHA384WITHRSA_PSS", ""},
    {Sha512WithrsaPss, "SHA512WITHRSA_PSS", ""},
    {Sm3Withsm2, "SM3WITHSM2", ""},
    {MlDsa44, "ML_DSA_44", ""},
    {MlDsa65, "ML_DSA_65", ""},
    {MlDsa87, "ML_DSA_87", ""},
  )

  # Tags are labels that you can use to identify and organize your private
  # CAs. Each tag consists of a key and an optional value. You can associate
  # up to 50 tags with a private CA. To add one or more tags to a private
  # CA, call the
  # [TagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_TagCertificateAuthority.html)
  # action. To remove a tag, call the
  # [UntagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UntagCertificateAuthority.html)
  # action.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Key (name) of the tag.
    member key : ::String, "Key", required: true

    # Value of the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagCertificateAuthorityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html).
    # This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # List of tags to be associated with the CA.
    member tags : ::Array(AWS::ACMPCA::Tag), "Tags", required: true

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # You can associate up to 50 tags with a private CA. Exception information
  # is contained in the exception message field.
  class TooManyTagsException < ServiceError
    cbor_error TooManyTagsExceptionPayload, message: message
  end

  class UntagCertificateAuthorityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that was returned when you called
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html).
    # This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # **Required.**
    # List of tags to be removed from the CA.
    member tags : ::Array(AWS::ACMPCA::Tag), "Tags", required: true

    define_shape_methods
  end

  class UpdateCertificateAuthorityRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Amazon Resource Name (ARN) of the private CA that issued the
    # certificate to be revoked. This must be of the form:
    #
    # `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    member certificate_authority_arn : ::String, "CertificateAuthorityArn", required: true

    # Contains information to enable support for Online Certificate Status
    # Protocol (OCSP), certificate revocation list (CRL), both protocols, or
    # neither. If you don't supply this parameter, existing capibilites
    # remain unchanged. For more information, see the
    # [OcspConfiguration](https://docs.aws.amazon.com/privateca/latest/APIReference/API_OcspConfiguration.html)
    # and
    # [CrlConfiguration](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CrlConfiguration.html)
    # types.
    #
    # The following requirements apply to revocation configurations.
    #
    # - A configuration disabling CRLs or OCSP must contain only the
    #   `Enabled=False` parameter, and will fail if other parameters such as
    #   `CustomCname` or `ExpirationInDays` are included.
    # - In a CRL configuration, the `S3BucketName` parameter must conform to
    #   [Amazon S3 bucket naming
    #   rules](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html).
    # - A configuration containing a custom Canonical Name (CNAME) parameter
    #   for CRLs or OCSP must conform to
    #   [RFC2396](https://www.ietf.org/rfc/rfc2396.txt) restrictions on the
    #   use of special characters in a CNAME.
    # - In a CRL or OCSP configuration, the value of a CNAME parameter must
    #   not include a protocol prefix such as "http://" or "https://".
    #
    # **Important:**
    #
    # If you update the `S3BucketName` of
    # [CrlConfiguration](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CrlConfiguration.html),
    # you can break revocation for existing certificates. In other words, if
    # you call
    # [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
    # to update the CRL configuration's S3 bucket name, Amazon Web Services
    # Private CA only writes CRLs to the new S3 bucket. Certificates issued
    # prior to this point will have the old S3 bucket name in your CRL
    # Distribution Point (CDP) extension, essentially breaking revocation.
    # If you must update the S3 bucket, you'll need to reissue old
    # certificates to keep the revocation working. Alternatively, you can
    # use a
    # [CustomCname](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CrlConfiguration.html#privateca-Type-CrlConfiguration-CustomCname)
    # in your CRL configuration if you might need to change the S3 bucket
    # name in the future.
    member revocation_configuration : AWS::ACMPCA::RevocationConfiguration, "RevocationConfiguration"

    # Status of your private CA.
    member status : (AWS::ACMPCA::CertificateAuthorityStatus | ::String), "Status", converter: AWS::ACMPCA::Converters::CertificateAuthorityStatus

    define_shape_methods
  end

  # Validity specifies the period of time during which a certificate is
  # valid. Validity can be expressed as an explicit date and time when the
  # validity of a certificate starts or expires, or as a span of time after
  # issuance, stated in days, months, or years. For more information, see
  # [Validity](https://tools.ietf.org/html/rfc5280#section-4.1.2.5) in RFC
  # 5280.
  #
  # Amazon Web Services Private CA API consumes the `Validity` data type
  # differently in two distinct parameters of the `IssueCertificate` action.
  # The required parameter `IssueCertificate`:`Validity` specifies the end
  # of a certificate's validity period. The optional parameter
  # `IssueCertificate`:`ValidityNotBefore` specifies a customized starting
  # time for the validity period.
  class Validity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A long integer interpreted according to the value of `Type`, below.
    member value : ::Int64, "Value", required: true

    # **Required.**
    # Determines how *Amazon Web Services Private CA* interprets the `Value`
    # parameter, an integer. Supported validity types include those listed
    # below. Type definitions with values include a sample input value and
    # the resulting output.
    #
    # `END_DATE`: The specific date and time when the certificate will
    # expire, expressed using UTCTime (YYMMDDHHMMSS) or GeneralizedTime
    # (YYYYMMDDHHMMSS) format. When UTCTime is used, if the year field (YY)
    # is greater than or equal to 50, the year is interpreted as 19YY. If
    # the year field is less than 50, the year is interpreted as 20YY.
    #
    # - Sample input value: 491231235959 (UTCTime format)
    # - Output expiration date/time: 12/31/2049 23:59:59
    #
    # `ABSOLUTE`: The specific date and time when the validity of a
    # certificate will start or expire, expressed in seconds since the Unix
    # Epoch.
    #
    # - Sample input value: 2524608000
    # - Output expiration date/time: 01/01/2050 00:00:00
    #
    # `DAYS`, `MONTHS`, `YEARS`: The relative time from the moment of
    # issuance until the certificate will expire, expressed in days, months,
    # or years.
    #
    # Example if `DAYS`, issued on 10/12/2020 at 12:34:54 UTC:
    #
    # - Sample input value: 90
    # - Output expiration date: 01/10/2020 12:34:54 UTC
    #
    # The minimum validity duration for a certificate using relative time
    # (`DAYS`) is one day. The minimum validity for a certificate using
    # absolute time (`ABSOLUTE` or `END_DATE`) is one second.
    member type_ : (AWS::ACMPCA::ValidityPeriodType | ::String), "Type", converter: AWS::ACMPCA::Converters::ValidityPeriodType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ACMPCA::ValidityPeriodType, ValidityPeriodType,
    {EndDate, "END_DATE", ""},
    {Absolute, "ABSOLUTE", ""},
    {Days, "DAYS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
  )
end
