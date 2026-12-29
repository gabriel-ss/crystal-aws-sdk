require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ACMPCA
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("ACMPrivateCA", "acm-pca", config, sdk_id: "ACM PCA")
    end

    # Creates replicas of an `ACTIVE` multi-Region private certificate
    # authority (CA) in up to 20 Amazon Web Services Regions. Call this
    # operation in the Region of the primary CA. Each replica has the same
    # Amazon Resource Name (ARN) as the primary CA, except for the Region,
    # and counts against the CA quota of its Region.
    #
    # If the request is not valid, for example because the primary CA is not
    # `ACTIVE`, the operation returns an error and creates no replicas.
    #
    # Amazon Web Services Private CA processes each Region independently and
    # lists the results under `Successful` or `Failed`. For more information
    # about failure reasons, see `FailedReplica`.
    #
    # To use this operation, you must have the
    # `acm-pca:CreateCertificateAuthorityReplica` permission on the primary
    # CA, and the `acm-pca:CreateCertificateAuthority` permission in each
    # replica Region. If you tag the replicas, you must also have the
    # `acm-pca:TagCertificateAuthority` permission in each replica Region.
    # Amazon Web Services Private CA checks
    # `acm-pca:CreateCertificateAuthorityReplica` once for each replica. If
    # any replica is denied, the whole request is denied and Amazon Web
    # Services Private CA creates no replicas.
    #
    # Amazon Web Services Private CA creates replicas asynchronously. To
    # check the status of each replica, use the
    # `ListCertificateAuthorityReplicas` operation.
    cbor_operation batch_create_certificate_authority_replica, "BatchCreateCertificateAuthorityReplica", ::AWS::ACMPCA::BatchCreateCertificateAuthorityReplicaRequest, ::AWS::ACMPCA::BatchCreateCertificateAuthorityReplicaResponse,
      errors: [InvalidArgsException, InvalidArnException, InvalidStateException, ResourceNotFoundException]

    # Creates a root or subordinate private certificate authority (CA). You
    # must specify the CA configuration, an optional configuration for
    # Online Certificate Status Protocol (OCSP) and/or a certificate
    # revocation list (CRL), the CA type, and an optional idempotency token
    # to avoid accidental creation of multiple CAs. The CA configuration
    # specifies the name of the algorithm and key size to be used to create
    # the CA private key, the type of signing algorithm that the CA uses,
    # and X.500 subject information. The OCSP configuration can optionally
    # specify a custom URL for the OCSP responder. The CRL configuration
    # specifies the CRL expiration period in days (the validity period of
    # the CRL), the Amazon S3 bucket that will contain the CRL, and a CNAME
    # alias for the S3 bucket that is included in certificates issued by the
    # CA. If successful, this action returns the Amazon Resource Name (ARN)
    # of the CA.
    #
    # **Note:**
    #
    # Both Amazon Web Services Private CA and the IAM principal must have
    # permission to write to the S3 bucket that you specify. If the IAM
    # principal making the call does not have permission to write to the
    # bucket, then an exception is thrown. For more information, see [Access
    # policies for CRLs in Amazon
    # S3](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-policies).
    #
    # Amazon Web Services Private CA assets that are stored in Amazon S3 can
    # be protected with encryption. For more information, see [Encrypting
    # Your
    # CRLs](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#crl-encryption).
    cbor_operation create_certificate_authority, "CreateCertificateAuthority", ::AWS::ACMPCA::CreateCertificateAuthorityRequest, ::AWS::ACMPCA::CreateCertificateAuthorityResponse,
      errors: [InvalidArgsException, InvalidPolicyException, InvalidTagException, LimitExceededException]

    # Associates an Amazon Web Services resource with a service-affiliated
    # private certificate authority (CA), authorizing the affiliated Amazon
    # Web Services service to use the CA to issue certificates for that
    # resource. The association is identified by the private CA and the
    # Amazon Resource Name (ARN) of the associated resource. This operation
    # is idempotent; associating a resource that is already associated with
    # the private CA succeeds.
    cbor_operation create_certificate_authority_association, "CreateCertificateAuthorityAssociation", ::AWS::ACMPCA::CreateCertificateAuthorityAssociationRequest, nil, return_type: Nil,
      errors: [ConflictException, InvalidArgsException, InvalidArnException, InvalidStateException, ResourceNotFoundException]

    # Creates an audit report that lists every time that your CA private key
    # is used to issue a certificate. The
    # [IssueCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_IssueCertificate.html)
    # and
    # [RevokeCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_RevokeCertificate.html)
    # actions use the private key.
    #
    # To save the audit report to your designated Amazon S3 bucket, you must
    # create a bucket policy that grants Amazon Web Services Private CA
    # permission to access and write to it. For an example policy, see
    # [Prepare an Amazon S3 bucket for audit
    # reports](https://docs.aws.amazon.com/privateca/latest/userguide/PcaAuditReport.html#s3-access).
    #
    # Amazon Web Services Private CA assets that are stored in Amazon S3 can
    # be protected with encryption. For more information, see [Encrypting
    # Your Audit
    # Reports](https://docs.aws.amazon.com/privateca/latest/userguide/PcaAuditReport.html#audit-report-encryption).
    #
    # **Note:**
    #
    # You can generate a maximum of one report every 30 minutes.
    cbor_operation create_certificate_authority_audit_report, "CreateCertificateAuthorityAuditReport", ::AWS::ACMPCA::CreateCertificateAuthorityAuditReportRequest, ::AWS::ACMPCA::CreateCertificateAuthorityAuditReportResponse,
      errors: [InvalidArgsException, InvalidArnException, InvalidRequestException, InvalidStateException, RequestFailedException, RequestInProgressException, ResourceNotFoundException]

    # Creates a replica of an `ACTIVE` multi-Region private certificate
    # authority (CA) in the Amazon Web Services Region that you specify.
    # Call this operation in the Region of the primary CA. The replica has
    # the same Amazon Resource Name (ARN) as the primary CA, except for the
    # Region, and counts against the CA quota of its Region. If the Region
    # already has a replica, the operation returns a `ConflictException`.
    #
    # Amazon Web Services Private CA creates the replica in its Region with
    # your credentials. To use this operation, you must also have the
    # `acm-pca:CreateCertificateAuthority` permission in the replica Region,
    # and the `acm-pca:TagCertificateAuthority` permission there if you tag
    # the replica.
    #
    # Amazon Web Services Private CA creates replicas asynchronously. To
    # check the status of the replica, use the
    # `ListCertificateAuthorityReplicas` operation.
    cbor_operation create_certificate_authority_replica, "CreateCertificateAuthorityReplica", ::AWS::ACMPCA::CreateCertificateAuthorityReplicaRequest, ::AWS::ACMPCA::CreateCertificateAuthorityReplicaResponse,
      errors: [ConflictException, InvalidArgsException, InvalidArnException, InvalidStateException, InvalidTagException, LimitExceededException, RequestInProgressException, ResourceNotFoundException],
      idempotency_token: true

    # Grants one or more permissions on a private CA to the Certificate
    # Manager (ACM) service principal (`acm.amazonaws.com`). These
    # permissions allow ACM to issue and renew ACM certificates that reside
    # in the same Amazon Web Services account as the CA.
    #
    # You can list current permissions with the
    # [ListPermissions](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListPermissions.html)
    # action and revoke them with the
    # [DeletePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePermission.html)
    # action.
    #
    # **About Permissions**
    #
    # - If the private CA and the certificates it issues reside in the same
    #   account, you can use `CreatePermission` to grant permissions for ACM
    #   to carry out automatic certificate renewals.
    # - For automatic certificate renewal to succeed, the ACM service
    #   principal needs permissions to create, retrieve, and list
    #   certificates.
    # - If the private CA and the ACM certificates reside in different
    #   accounts, then permissions cannot be used to enable automatic
    #   renewals. Instead, the ACM certificate owner must set up a
    #   resource-based policy to enable cross-account issuance and renewals.
    #   For more information, see [Using a Resource Based Policy with Amazon
    #   Web Services Private
    #   CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
    cbor_operation create_permission, "CreatePermission", ::AWS::ACMPCA::CreatePermissionRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidRequestException, InvalidStateException, LimitExceededException, PermissionAlreadyExistsException, RequestFailedException, ResourceNotFoundException]

    # Deletes a private certificate authority (CA). You must provide the
    # Amazon Resource Name (ARN) of the private CA that you want to delete.
    # You can find the ARN by calling the
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # action.
    #
    # **Note:**
    #
    # Deleting a CA will invalidate other CAs and certificates below it in
    # your CA hierarchy.
    #
    # Before you can delete a CA that you have created and activated, you
    # must disable it. To do this, call the
    # [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
    # action and set the **CertificateAuthorityStatus** parameter to
    # `DISABLED`.
    #
    # Additionally, you can delete a CA if you are waiting for it to be
    # created (that is, the status of the CA is `CREATING`). You can also
    # delete it if the CA has been created but you haven't yet imported the
    # signed certificate into Amazon Web Services Private CA (that is, the
    # status of the CA is `PENDING_CERTIFICATE`).
    #
    # When you successfully call
    # [DeleteCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeleteCertificateAuthority.html),
    # the CA's status changes to `DELETED`. However, the CA won't be
    # permanently deleted until the restoration period has passed. By
    # default, if you do not set the `PermanentDeletionTimeInDays`
    # parameter, the CA remains restorable for 30 days. You can set the
    # parameter from 7 to 30 days. The
    # [DescribeCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DescribeCertificateAuthority.html)
    # action returns the time remaining in the restoration window of a
    # private CA in the `DELETED` state. To restore an eligible CA, call the
    # [RestoreCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_RestoreCertificateAuthority.html)
    # action.
    #
    # **Important:**
    #
    # A private CA can be deleted if it is in the `PENDING_CERTIFICATE`,
    # `CREATING`, `EXPIRED`, `DISABLED`, or `FAILED` state. To delete a CA
    # in the `ACTIVE` state, you must first disable it, or else the delete
    # request results in an exception. If you are deleting a private CA in
    # the `PENDING_CERTIFICATE` or `DISABLED` state, you can set the length
    # of its restoration period to 7-30 days. The default is 30. During this
    # time, the status is set to `DELETED` and the CA can be restored. A
    # private CA deleted in the `CREATING` or `FAILED` state has no assigned
    # restoration period and cannot be restored.
    cbor_operation delete_certificate_authority, "DeleteCertificateAuthority", ::AWS::ACMPCA::DeleteCertificateAuthorityRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InvalidArnException, InvalidStateException, ResourceInUseException, ResourceNotFoundException]

    # Removes the association between an Amazon Web Services resource and a
    # service-affiliated private certificate authority (CA). After the
    # association is removed, the affiliated Amazon Web Services service can
    # no longer use the CA to issue certificates for that resource. This
    # operation is idempotent; removing an association that does not exist
    # succeeds.
    cbor_operation delete_certificate_authority_association, "DeleteCertificateAuthorityAssociation", ::AWS::ACMPCA::DeleteCertificateAuthorityAssociationRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidStateException, ResourceNotFoundException]

    # Revokes permissions on a private CA granted to the Certificate Manager
    # (ACM) service principal (acm.amazonaws.com).
    #
    # These permissions allow ACM to issue and renew ACM certificates that
    # reside in the same Amazon Web Services account as the CA. If you
    # revoke these permissions, ACM will no longer renew the affected
    # certificates automatically.
    #
    # Permissions can be granted with the
    # [CreatePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreatePermission.html)
    # action and listed with the
    # [ListPermissions](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListPermissions.html)
    # action.
    #
    # **About Permissions**
    #
    # - If the private CA and the certificates it issues reside in the same
    #   account, you can use `CreatePermission` to grant permissions for ACM
    #   to carry out automatic certificate renewals.
    # - For automatic certificate renewal to succeed, the ACM service
    #   principal needs permissions to create, retrieve, and list
    #   certificates.
    # - If the private CA and the ACM certificates reside in different
    #   accounts, then permissions cannot be used to enable automatic
    #   renewals. Instead, the ACM certificate owner must set up a
    #   resource-based policy to enable cross-account issuance and renewals.
    #   For more information, see [Using a Resource Based Policy with Amazon
    #   Web Services Private
    #   CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
    cbor_operation delete_permission, "DeletePermission", ::AWS::ACMPCA::DeletePermissionRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidStateException, RequestFailedException, ResourceNotFoundException]

    # Deletes the resource-based policy attached to a private CA. Deletion
    # will remove any access that the policy has granted. If there is no
    # policy attached to the private CA, this action will return successful.
    #
    # If you delete a policy that was applied through Amazon Web Services
    # Resource Access Manager (RAM), the CA will be removed from all shares
    # in which it was included.
    #
    # The Certificate Manager Service Linked Role that the policy supports
    # is not affected when you delete the policy.
    #
    # The current policy can be shown with
    # [GetPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetPolicy.html)
    # and updated with
    # [PutPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_PutPolicy.html).
    #
    # **About Policies**
    #
    # - A policy grants access on a private CA to an Amazon Web Services
    #   customer account, to Amazon Web Services Organizations, or to an
    #   Amazon Web Services Organizations unit. Policies are under the
    #   control of a CA administrator. For more information, see [Using a
    #   Resource Based Policy with Amazon Web Services Private
    #   CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
    # - A policy permits a user of Certificate Manager (ACM) to issue ACM
    #   certificates signed by a CA in another account.
    # - For ACM to manage automatic renewal of these certificates, the ACM
    #   user must configure a Service Linked Role (SLR). The SLR allows the
    #   ACM service to assume the identity of the user, subject to
    #   confirmation against the Amazon Web Services Private CA policy. For
    #   more information, see [Using a Service Linked Role with
    #   ACM](https://docs.aws.amazon.com/acm/latest/userguide/acm-slr.html).
    # - Updates made in Amazon Web Services Resource Manager (RAM) are
    #   reflected in policies. For more information, see [Attach a Policy
    #   for Cross-Account
    #   Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).
    cbor_operation delete_policy, "DeletePolicy", ::AWS::ACMPCA::DeletePolicyRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InvalidArnException, InvalidRequestException, InvalidStateException, LockoutPreventedException, RequestFailedException, ResourceNotFoundException]

    # Lists information about your private certificate authority (CA) or one
    # that has been shared with you. You specify the private CA on input by
    # its ARN (Amazon Resource Name). The output contains the status of your
    # CA. This can be any of the following:
    #
    # - `CREATING` - Amazon Web Services Private CA is creating your private
    #   certificate authority.
    # - `PENDING_CERTIFICATE` - The certificate is pending. You must use
    #   your Amazon Web Services Private CA-hosted or on-premises root or
    #   subordinate CA to sign your private CA CSR and then import it into
    #   Amazon Web Services Private CA.
    # - `ACTIVE` - Your private CA is active.
    # - `DISABLED` - Your private CA has been disabled.
    # - `EXPIRED` - Your private CA certificate has expired.
    # - `FAILED` - Your private CA has failed. Your CA can fail because of
    #   problems such a network outage or back-end Amazon Web Services
    #   failure or other errors. A failed CA can never return to the pending
    #   state. You must create a new CA.
    # - `DELETED` - Your private CA is within the restoration period, after
    #   which it is permanently deleted. The length of time remaining in the
    #   CA's restoration period is also included in this action's output.
    cbor_operation describe_certificate_authority, "DescribeCertificateAuthority", ::AWS::ACMPCA::DescribeCertificateAuthorityRequest, ::AWS::ACMPCA::DescribeCertificateAuthorityResponse,
      errors: [InvalidArnException, ResourceNotFoundException]

    # Lists information about a specific audit report created by calling the
    # [CreateCertificateAuthorityAuditReport](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthorityAuditReport.html)
    # action. Audit information is created every time the certificate
    # authority (CA) private key is used. The private key is used when you
    # call the
    # [IssueCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_IssueCertificate.html)
    # action or the
    # [RevokeCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_RevokeCertificate.html)
    # action.
    cbor_operation describe_certificate_authority_audit_report, "DescribeCertificateAuthorityAuditReport", ::AWS::ACMPCA::DescribeCertificateAuthorityAuditReportRequest, ::AWS::ACMPCA::DescribeCertificateAuthorityAuditReportResponse,
      errors: [InvalidArgsException, InvalidArnException, ResourceNotFoundException]

    # Retrieves a certificate from your private CA or one that has been
    # shared with you. The ARN of the certificate is returned when you call
    # the
    # [IssueCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_IssueCertificate.html)
    # action. You must specify both the ARN of your private CA and the ARN
    # of the issued certificate when calling the **GetCertificate** action.
    # You can retrieve the certificate if it is in the **ISSUED**,
    # **EXPIRED**, or **REVOKED** state. You can call the
    # [CreateCertificateAuthorityAuditReport](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthorityAuditReport.html)
    # action to create a report that contains information about all of the
    # certificates issued and revoked by your private CA.
    cbor_operation get_certificate, "GetCertificate", ::AWS::ACMPCA::GetCertificateRequest, ::AWS::ACMPCA::GetCertificateResponse,
      errors: [InvalidArnException, InvalidStateException, RequestFailedException, RequestInProgressException, ResourceNotFoundException]

    # Retrieves the certificate and certificate chain for your private
    # certificate authority (CA) or one that has been shared with you. Both
    # the certificate and the chain are base64 PEM-encoded. The chain does
    # not include the CA certificate. Each certificate in the chain signs
    # the one before it.
    cbor_operation get_certificate_authority_certificate, "GetCertificateAuthorityCertificate", ::AWS::ACMPCA::GetCertificateAuthorityCertificateRequest, ::AWS::ACMPCA::GetCertificateAuthorityCertificateResponse,
      errors: [InvalidArnException, InvalidStateException, ResourceNotFoundException]

    # Retrieves the certificate signing request (CSR) for your private
    # certificate authority (CA). The CSR is created when you call the
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
    # action. Sign the CSR with your Amazon Web Services Private CA-hosted
    # or on-premises root or subordinate CA. Then import the signed
    # certificate back into Amazon Web Services Private CA by calling the
    # [ImportCertificateAuthorityCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ImportCertificateAuthorityCertificate.html)
    # action. The CSR is returned as a base64 PEM-encoded string.
    cbor_operation get_certificate_authority_csr, "GetCertificateAuthorityCsr", ::AWS::ACMPCA::GetCertificateAuthorityCsrRequest, ::AWS::ACMPCA::GetCertificateAuthorityCsrResponse,
      errors: [InvalidArnException, InvalidStateException, RequestFailedException, RequestInProgressException, ResourceNotFoundException]

    # Retrieves the resource-based policy attached to a private CA. If
    # either the private CA resource or the policy cannot be found, this
    # action returns a `ResourceNotFoundException`.
    #
    # The policy can be attached or updated with
    # [PutPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_PutPolicy.html)
    # and removed with
    # [DeletePolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePolicy.html).
    #
    # **About Policies**
    #
    # - A policy grants access on a private CA to an Amazon Web Services
    #   customer account, to Amazon Web Services Organizations, or to an
    #   Amazon Web Services Organizations unit. Policies are under the
    #   control of a CA administrator. For more information, see [Using a
    #   Resource Based Policy with Amazon Web Services Private
    #   CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
    # - A policy permits a user of Certificate Manager (ACM) to issue ACM
    #   certificates signed by a CA in another account.
    # - For ACM to manage automatic renewal of these certificates, the ACM
    #   user must configure a Service Linked Role (SLR). The SLR allows the
    #   ACM service to assume the identity of the user, subject to
    #   confirmation against the Amazon Web Services Private CA policy. For
    #   more information, see [Using a Service Linked Role with
    #   ACM](https://docs.aws.amazon.com/acm/latest/userguide/acm-slr.html).
    # - Updates made in Amazon Web Services Resource Manager (RAM) are
    #   reflected in policies. For more information, see [Attach a Policy
    #   for Cross-Account
    #   Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).
    cbor_operation get_policy, "GetPolicy", ::AWS::ACMPCA::GetPolicyRequest, ::AWS::ACMPCA::GetPolicyResponse,
      errors: [InvalidArnException, InvalidStateException, RequestFailedException, ResourceNotFoundException]

    # Imports a signed private CA certificate into Amazon Web Services
    # Private CA. This action is used when you are using a chain of trust
    # whose root is located outside Amazon Web Services Private CA. Before
    # you can call this action, the following preparations must in place:
    #
    # - In Amazon Web Services Private CA, call the
    #   [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
    #   action to create the private CA that you plan to back with the
    #   imported certificate.
    # - Call the
    #   [GetCertificateAuthorityCsr](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetCertificateAuthorityCsr.html)
    #   action to generate a certificate signing request (CSR).
    # - Sign the CSR using a root or intermediate CA hosted by either an
    #   on-premises PKI hierarchy or by a commercial CA.
    # - Create a certificate chain and copy the signed certificate and the
    #   certificate chain to your working directory.
    #
    # Amazon Web Services Private CA supports three scenarios for installing
    # a CA certificate:
    #
    # - Installing a certificate for a root CA hosted by Amazon Web Services
    #   Private CA.
    # - Installing a subordinate CA certificate whose parent authority is
    #   hosted by Amazon Web Services Private CA.
    # - Installing a subordinate CA certificate whose parent authority is
    #   externally hosted.
    #
    # The following additional requirements apply when you import a CA
    # certificate.
    #
    # - Only a self-signed certificate can be imported as a root CA.
    # - A self-signed certificate cannot be imported as a subordinate CA.
    # - Your certificate chain must not include the private CA certificate
    #   that you are importing.
    # - Your root CA must be the last certificate in your chain. The
    #   subordinate certificate, if any, that your root CA signed must be
    #   next to last. The subordinate certificate signed by the preceding
    #   subordinate CA must come next, and so on until your chain is built.
    # - The chain must be PEM-encoded.
    # - The maximum allowed size of a certificate is 32 KB.
    # - The maximum allowed size of a certificate chain is 2 MB.
    #
    # *Enforcement of Critical Constraints*
    #
    # Amazon Web Services Private CA allows the following extensions to be
    # marked critical in the imported CA certificate or chain.
    #
    # - Authority key identifier
    # - Basic constraints (*must* be marked critical)
    # - Certificate policies
    # - Extended key usage
    # - Inhibit anyPolicy
    # - Issuer alternative name
    # - Key usage
    # - Name constraints
    # - Policy mappings
    # - Subject alternative name
    # - Subject directory attributes
    # - Subject key identifier
    # - Subject information access
    #
    # Amazon Web Services Private CA rejects the following extensions when
    # they are marked critical in an imported CA certificate or chain.
    #
    # - Authority information access
    # - CRL distribution points
    # - Freshest CRL
    # - Policy constraints
    #
    # Amazon Web Services Private Certificate Authority will also reject any
    # other extension marked as critical not contained on the preceding list
    # of allowed extensions.
    cbor_operation import_certificate_authority_certificate, "ImportCertificateAuthorityCertificate", ::AWS::ACMPCA::ImportCertificateAuthorityCertificateRequest, nil, return_type: Nil,
      errors: [CertificateMismatchException, ConcurrentModificationException, InvalidArnException, InvalidRequestException, InvalidStateException, MalformedCertificateException, RequestFailedException, RequestInProgressException, ResourceNotFoundException]

    # Uses your private certificate authority (CA), or one that has been
    # shared with you, to issue a client certificate. This action returns
    # the Amazon Resource Name (ARN) of the certificate. You can retrieve
    # the certificate by calling the
    # [GetCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetCertificate.html)
    # action and specifying the ARN.
    #
    # **Note:**
    #
    # You cannot use the ACM **ListCertificateAuthorities** action to
    # retrieve the ARNs of the certificates that you issue by using Amazon
    # Web Services Private CA.
    cbor_operation issue_certificate, "IssueCertificate", ::AWS::ACMPCA::IssueCertificateRequest, ::AWS::ACMPCA::IssueCertificateResponse,
      errors: [ConflictException, InvalidArgsException, InvalidArnException, InvalidStateException, LimitExceededException, MalformedCSRException, RequestFailedException, RequestInProgressException, ResourceNotFoundException]

    # Lists the private certificate authorities that you created by using
    # the
    # [CreateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthority.html)
    # action.
    cbor_operation list_certificate_authorities, "ListCertificateAuthorities", ::AWS::ACMPCA::ListCertificateAuthoritiesRequest, ::AWS::ACMPCA::ListCertificateAuthoritiesResponse,
      errors: [InvalidNextTokenException]

    # Lists the resource associations for a service-affiliated private
    # certificate authority (CA). Each entry pairs the private CA with an
    # associated Amazon Web Services resource. The results can be paginated.
    cbor_operation list_certificate_authority_associations, "ListCertificateAuthorityAssociations", ::AWS::ACMPCA::ListCertificateAuthorityAssociationsRequest, ::AWS::ACMPCA::ListCertificateAuthorityAssociationsResponse,
      errors: [InvalidArnException, InvalidNextTokenException, ResourceNotFoundException]

    # Lists the replicas of a multi-Region private certificate authority
    # (CA). Call this operation in the Region of the primary CA, and specify
    # the ARN of the primary CA. The response does not include deleted
    # replicas. We recommend using pagination to ensure that the operation
    # returns quickly and successfully. To retrieve additional replicas, use
    # the `NextToken` value from the response in a subsequent request.
    cbor_operation list_certificate_authority_replicas, "ListCertificateAuthorityReplicas", ::AWS::ACMPCA::ListCertificateAuthorityReplicasRequest, ::AWS::ACMPCA::ListCertificateAuthorityReplicasResponse,
      errors: [InvalidArgsException, InvalidArnException, InvalidNextTokenException, ResourceNotFoundException]

    # List all permissions on a private CA, if any, granted to the
    # Certificate Manager (ACM) service principal (acm.amazonaws.com).
    #
    # These permissions allow ACM to issue and renew ACM certificates that
    # reside in the same Amazon Web Services account as the CA.
    #
    # Permissions can be granted with the
    # [CreatePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreatePermission.html)
    # action and revoked with the
    # [DeletePermission](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePermission.html)
    # action.
    #
    # **About Permissions**
    #
    # - If the private CA and the certificates it issues reside in the same
    #   account, you can use `CreatePermission` to grant permissions for ACM
    #   to carry out automatic certificate renewals.
    # - For automatic certificate renewal to succeed, the ACM service
    #   principal needs permissions to create, retrieve, and list
    #   certificates.
    # - If the private CA and the ACM certificates reside in different
    #   accounts, then permissions cannot be used to enable automatic
    #   renewals. Instead, the ACM certificate owner must set up a
    #   resource-based policy to enable cross-account issuance and renewals.
    #   For more information, see [Using a Resource Based Policy with Amazon
    #   Web Services Private
    #   CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
    cbor_operation list_permissions, "ListPermissions", ::AWS::ACMPCA::ListPermissionsRequest, ::AWS::ACMPCA::ListPermissionsResponse,
      errors: [InvalidArnException, InvalidNextTokenException, InvalidStateException, RequestFailedException, ResourceNotFoundException]

    # Lists the tags, if any, that are associated with your private CA or
    # one that has been shared with you. Tags are labels that you can use to
    # identify and organize your CAs. Each tag consists of a key and an
    # optional value. Call the
    # [TagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_TagCertificateAuthority.html)
    # action to add one or more tags to your CA. Call the
    # [UntagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UntagCertificateAuthority.html)
    # action to remove tags.
    cbor_operation list_tags, "ListTags", ::AWS::ACMPCA::ListTagsRequest, ::AWS::ACMPCA::ListTagsResponse,
      errors: [InvalidArnException, InvalidStateException, RequestFailedException, ResourceNotFoundException]

    # Attaches a resource-based policy to a private CA.
    #
    # A policy can also be applied by sharing a private CA through Amazon
    # Web Services Resource Access Manager (RAM). For more information, see
    # [Attach a Policy for Cross-Account
    # Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).
    #
    # The policy can be displayed with
    # [GetPolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_GetPolicy.html)
    # and removed with
    # [DeletePolicy](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeletePolicy.html).
    #
    # **About Policies**
    #
    # - A policy grants access on a private CA to an Amazon Web Services
    #   customer account, to Amazon Web Services Organizations, or to an
    #   Amazon Web Services Organizations unit. Policies are under the
    #   control of a CA administrator. For more information, see [Using a
    #   Resource Based Policy with Amazon Web Services Private
    #   CA](https://docs.aws.amazon.com/privateca/latest/userguide/pca-rbp.html).
    # - A policy permits a user of Certificate Manager (ACM) to issue ACM
    #   certificates signed by a CA in another account.
    # - For ACM to manage automatic renewal of these certificates, the ACM
    #   user must configure a Service Linked Role (SLR). The SLR allows the
    #   ACM service to assume the identity of the user, subject to
    #   confirmation against the Amazon Web Services Private CA policy. For
    #   more information, see [Using a Service Linked Role with
    #   ACM](https://docs.aws.amazon.com/acm/latest/userguide/acm-slr.html).
    # - Updates made in Amazon Web Services Resource Manager (RAM) are
    #   reflected in policies. For more information, see [Attach a Policy
    #   for Cross-Account
    #   Access](https://docs.aws.amazon.com/privateca/latest/userguide/pca-ram.html).
    cbor_operation put_policy, "PutPolicy", ::AWS::ACMPCA::PutPolicyRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InvalidArnException, InvalidPolicyException, InvalidRequestException, InvalidStateException, LockoutPreventedException, RequestFailedException, ResourceNotFoundException]

    # Restores a certificate authority (CA) that is in the `DELETED` state.
    # You can restore a CA during the period that you defined in the
    # **PermanentDeletionTimeInDays** parameter of the
    # [DeleteCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DeleteCertificateAuthority.html)
    # action. Currently, you can specify 7 to 30 days. If you did not
    # specify a **PermanentDeletionTimeInDays** value, by default you can
    # restore the CA at any time in a 30 day period. You can check the time
    # remaining in the restoration period of a private CA in the `DELETED`
    # state by calling the
    # [DescribeCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_DescribeCertificateAuthority.html)
    # or
    # [ListCertificateAuthorities](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListCertificateAuthorities.html)
    # actions. The status of a restored CA is set to its pre-deletion status
    # when the **RestoreCertificateAuthority** action returns. To change its
    # status to `ACTIVE`, call the
    # [UpdateCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UpdateCertificateAuthority.html)
    # action. If the private CA was in the `PENDING_CERTIFICATE` state at
    # deletion, you must use the
    # [ImportCertificateAuthorityCertificate](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ImportCertificateAuthorityCertificate.html)
    # action to import a certificate authority into the private CA before it
    # can be activated. You cannot restore a CA after the restoration period
    # has ended.
    cbor_operation restore_certificate_authority, "RestoreCertificateAuthority", ::AWS::ACMPCA::RestoreCertificateAuthorityRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidStateException, ResourceNotFoundException]

    # Revokes a certificate that was issued inside Amazon Web Services
    # Private CA. If you enable a certificate revocation list (CRL) when you
    # create or update your private CA, information about the revoked
    # certificates will be included in the CRL. Amazon Web Services Private
    # CA writes the CRL to an S3 bucket that you specify. A CRL is typically
    # updated approximately 30 minutes after a certificate is revoked. If
    # for any reason the CRL update fails, Amazon Web Services Private CA
    # attempts makes further attempts every 15 minutes. With Amazon
    # CloudWatch, you can create alarms for the metrics `CRLGenerated` and
    # `MisconfiguredCRLBucket`. For more information, see [Supported
    # CloudWatch
    # Metrics](https://docs.aws.amazon.com/privateca/latest/userguide/PcaCloudWatch.html).
    #
    # **Note:**
    #
    # Both Amazon Web Services Private CA and the IAM principal must have
    # permission to write to the S3 bucket that you specify. If the IAM
    # principal making the call does not have permission to write to the
    # bucket, then an exception is thrown. For more information, see [Access
    # policies for CRLs in Amazon
    # S3](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-policies).
    #
    # Amazon Web Services Private CA also writes revocation information to
    # the audit report. For more information, see
    # [CreateCertificateAuthorityAuditReport](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CreateCertificateAuthorityAuditReport.html).
    #
    # **Note:**
    #
    # You cannot revoke a root CA self-signed certificate.
    cbor_operation revoke_certificate, "RevokeCertificate", ::AWS::ACMPCA::RevokeCertificateRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InvalidArnException, InvalidRequestException, InvalidStateException, LimitExceededException, RequestAlreadyProcessedException, RequestFailedException, RequestInProgressException, ResourceNotFoundException]

    # Adds one or more tags to your private CA. Tags are labels that you can
    # use to identify and organize your Amazon Web Services resources. Each
    # tag consists of a key and an optional value. You specify the private
    # CA on input by its Amazon Resource Name (ARN). You specify the tag by
    # using a key-value pair. You can apply a tag to just one private CA if
    # you want to identify a specific characteristic of that CA, or you can
    # apply the same tag to multiple private CAs if you want to filter for a
    # common relationship among those CAs. To remove one or more tags, use
    # the
    # [UntagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_UntagCertificateAuthority.html)
    # action. Call the
    # [ListTags](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListTags.html)
    # action to see what tags are associated with your CA.
    #
    # **Note:**
    #
    # To attach tags to a private CA during the creation procedure, a CA
    # administrator must first associate an inline IAM policy with the
    # `CreateCertificateAuthority` action and explicitly allow tagging. For
    # more information, see [Attaching tags to a CA at the time of
    # creation](https://docs.aws.amazon.com/privateca/latest/userguide/auth-InlinePolicies.html#policy-tag-ca).
    cbor_operation tag_certificate_authority, "TagCertificateAuthority", ::AWS::ACMPCA::TagCertificateAuthorityRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidStateException, InvalidTagException, ResourceNotFoundException, TooManyTagsException]

    # Remove one or more tags from your private CA. A tag consists of a
    # key-value pair. If you do not specify the value portion of the tag
    # when calling this action, the tag will be removed regardless of value.
    # If you specify a value, the tag is removed only if it is associated
    # with the specified value. To add tags to a private CA, use the
    # [TagCertificateAuthority](https://docs.aws.amazon.com/privateca/latest/APIReference/API_TagCertificateAuthority.html).
    # Call the
    # [ListTags](https://docs.aws.amazon.com/privateca/latest/APIReference/API_ListTags.html)
    # action to see what tags are associated with your CA.
    cbor_operation untag_certificate_authority, "UntagCertificateAuthority", ::AWS::ACMPCA::UntagCertificateAuthorityRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidStateException, InvalidTagException, ResourceNotFoundException]

    # Updates the status or configuration of a private certificate authority
    # (CA). Your private CA must be in the `ACTIVE` or `DISABLED` state
    # before you can update it. You can disable a private CA that is in the
    # `ACTIVE` state or make a CA that is in the `DISABLED` state active
    # again.
    #
    # **Note:**
    #
    # Both Amazon Web Services Private CA and the IAM principal must have
    # permission to write to the S3 bucket that you specify. If the IAM
    # principal making the call does not have permission to write to the
    # bucket, then an exception is thrown. For more information, see [Access
    # policies for CRLs in Amazon
    # S3](https://docs.aws.amazon.com/privateca/latest/userguide/crl-planning.html#s3-policies).
    cbor_operation update_certificate_authority, "UpdateCertificateAuthority", ::AWS::ACMPCA::UpdateCertificateAuthorityRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InvalidArgsException, InvalidArnException, InvalidPolicyException, InvalidStateException, ResourceNotFoundException]

    def list_certificate_authorities_pages(input : ListCertificateAuthoritiesRequest) : ::Iterator(ListCertificateAuthoritiesResponse)
      Paginators::ListCertificateAuthorities.new(self, input)
    end

    define_kwargs_overload(:list_certificate_authorities_pages, ListCertificateAuthoritiesRequest, ::Iterator(ListCertificateAuthoritiesResponse))

    def list_certificate_authorities_each_item(input : ListCertificateAuthoritiesRequest) : ::Iterator(CertificateAuthority)
      list_certificate_authorities_pages(input).flat_map do |page|
        page.certificate_authorities || ::Array(CertificateAuthority?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificate_authorities_each_item, ListCertificateAuthoritiesRequest, ::Iterator(CertificateAuthority))

    def list_certificate_authority_associations_pages(input : ListCertificateAuthorityAssociationsRequest) : ::Iterator(ListCertificateAuthorityAssociationsResponse)
      Paginators::ListCertificateAuthorityAssociations.new(self, input)
    end

    define_kwargs_overload(:list_certificate_authority_associations_pages, ListCertificateAuthorityAssociationsRequest, ::Iterator(ListCertificateAuthorityAssociationsResponse))

    def list_certificate_authority_associations_each_item(input : ListCertificateAuthorityAssociationsRequest) : ::Iterator(Association)
      list_certificate_authority_associations_pages(input).flat_map do |page|
        page.associations || ::Array(Association?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificate_authority_associations_each_item, ListCertificateAuthorityAssociationsRequest, ::Iterator(Association))

    def list_certificate_authority_replicas_pages(input : ListCertificateAuthorityReplicasRequest) : ::Iterator(ListCertificateAuthorityReplicasResponse)
      Paginators::ListCertificateAuthorityReplicas.new(self, input)
    end

    define_kwargs_overload(:list_certificate_authority_replicas_pages, ListCertificateAuthorityReplicasRequest, ::Iterator(ListCertificateAuthorityReplicasResponse))

    def list_certificate_authority_replicas_each_item(input : ListCertificateAuthorityReplicasRequest) : ::Iterator(Replica)
      list_certificate_authority_replicas_pages(input).flat_map do |page|
        page.replicas || ::Array(Replica?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificate_authority_replicas_each_item, ListCertificateAuthorityReplicasRequest, ::Iterator(Replica))

    def list_permissions_pages(input : ListPermissionsRequest) : ::Iterator(ListPermissionsResponse)
      Paginators::ListPermissions.new(self, input)
    end

    define_kwargs_overload(:list_permissions_pages, ListPermissionsRequest, ::Iterator(ListPermissionsResponse))

    def list_permissions_each_item(input : ListPermissionsRequest) : ::Iterator(Permission)
      list_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(Permission?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permissions_each_item, ListPermissionsRequest, ::Iterator(Permission))

    def list_tags_pages(input : ListTagsRequest) : ::Iterator(ListTagsResponse)
      Paginators::ListTags.new(self, input)
    end

    define_kwargs_overload(:list_tags_pages, ListTagsRequest, ::Iterator(ListTagsResponse))

    def list_tags_each_item(input : ListTagsRequest) : ::Iterator(Tag)
      list_tags_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_each_item, ListTagsRequest, ::Iterator(Tag))

    # Wait until a Audit Report is created
    def wait_until_audit_report_created(input : DescribeCertificateAuthorityAuditReportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeCertificateAuthorityAuditReportResponse
      AWS::Waiters.poll(
        waiter_name: "AuditReportCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 180.seconds,
      ) do
        __output : DescribeCertificateAuthorityAuditReportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_certificate_authority_audit_report(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.audit_report_status).try { |__v| __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.audit_report_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "AccessDeniedException"))
          __matched_state = "failure"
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
      end.as(DescribeCertificateAuthorityAuditReportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_audit_report_created, DescribeCertificateAuthorityAuditReportRequest, DescribeCertificateAuthorityAuditReportResponse)

    # Wait until a certificate is issued
    def wait_until_certificate_issued(input : GetCertificateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCertificateResponse
      AWS::Waiters.poll(
        waiter_name: "CertificateIssued",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 60.seconds,
      ) do
        __output : GetCertificateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_certificate(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "RequestInProgressException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "AccessDeniedException"))
          __matched_state = "failure"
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
      end.as(GetCertificateResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_certificate_issued, GetCertificateRequest, GetCertificateResponse)

    # Wait until a Certificate Authority CSR is created
    def wait_until_certificate_authority_csr_created(input : GetCertificateAuthorityCsrRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCertificateAuthorityCsrResponse
      AWS::Waiters.poll(
        waiter_name: "CertificateAuthorityCSRCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 180.seconds,
      ) do
        __output : GetCertificateAuthorityCsrResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_certificate_authority_csr(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && (__succeeded)
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "RequestInProgressException"))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "AccessDeniedException"))
          __matched_state = "failure"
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
      end.as(GetCertificateAuthorityCsrResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_certificate_authority_csr_created, GetCertificateAuthorityCsrRequest, GetCertificateAuthorityCsrResponse)
    OPERATIONS = {
      {name: :batch_create_certificate_authority_replica, input: BatchCreateCertificateAuthorityReplicaRequest, output: BatchCreateCertificateAuthorityReplicaResponse, kind: :request},
      {name: :create_certificate_authority, input: CreateCertificateAuthorityRequest, output: CreateCertificateAuthorityResponse, kind: :request},
      {name: :create_certificate_authority_association, input: CreateCertificateAuthorityAssociationRequest, output: Nil, kind: :request},
      {name: :create_certificate_authority_audit_report, input: CreateCertificateAuthorityAuditReportRequest, output: CreateCertificateAuthorityAuditReportResponse, kind: :request},
      {name: :create_certificate_authority_replica, input: CreateCertificateAuthorityReplicaRequest, output: CreateCertificateAuthorityReplicaResponse, kind: :request},
      {name: :create_permission, input: CreatePermissionRequest, output: Nil, kind: :request},
      {name: :delete_certificate_authority, input: DeleteCertificateAuthorityRequest, output: Nil, kind: :request},
      {name: :delete_certificate_authority_association, input: DeleteCertificateAuthorityAssociationRequest, output: Nil, kind: :request},
      {name: :delete_permission, input: DeletePermissionRequest, output: Nil, kind: :request},
      {name: :delete_policy, input: DeletePolicyRequest, output: Nil, kind: :request},
      {name: :describe_certificate_authority, input: DescribeCertificateAuthorityRequest, output: DescribeCertificateAuthorityResponse, kind: :request},
      {name: :describe_certificate_authority_audit_report, input: DescribeCertificateAuthorityAuditReportRequest, output: DescribeCertificateAuthorityAuditReportResponse, kind: :request},
      {name: :get_certificate, input: GetCertificateRequest, output: GetCertificateResponse, kind: :request},
      {name: :get_certificate_authority_certificate, input: GetCertificateAuthorityCertificateRequest, output: GetCertificateAuthorityCertificateResponse, kind: :request},
      {name: :get_certificate_authority_csr, input: GetCertificateAuthorityCsrRequest, output: GetCertificateAuthorityCsrResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :import_certificate_authority_certificate, input: ImportCertificateAuthorityCertificateRequest, output: Nil, kind: :request},
      {name: :issue_certificate, input: IssueCertificateRequest, output: IssueCertificateResponse, kind: :request},
      {name: :list_certificate_authorities, input: ListCertificateAuthoritiesRequest, output: ListCertificateAuthoritiesResponse, kind: :request},
      {name: :list_certificate_authority_associations, input: ListCertificateAuthorityAssociationsRequest, output: ListCertificateAuthorityAssociationsResponse, kind: :request},
      {name: :list_certificate_authority_replicas, input: ListCertificateAuthorityReplicasRequest, output: ListCertificateAuthorityReplicasResponse, kind: :request},
      {name: :list_permissions, input: ListPermissionsRequest, output: ListPermissionsResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :put_policy, input: PutPolicyRequest, output: Nil, kind: :request},
      {name: :restore_certificate_authority, input: RestoreCertificateAuthorityRequest, output: Nil, kind: :request},
      {name: :revoke_certificate, input: RevokeCertificateRequest, output: Nil, kind: :request},
      {name: :tag_certificate_authority, input: TagCertificateAuthorityRequest, output: Nil, kind: :request},
      {name: :untag_certificate_authority, input: UntagCertificateAuthorityRequest, output: Nil, kind: :request},
      {name: :update_certificate_authority, input: UpdateCertificateAuthorityRequest, output: Nil, kind: :request},
    }
  end
end
