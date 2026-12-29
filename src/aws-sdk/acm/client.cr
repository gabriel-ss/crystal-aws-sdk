require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ACM
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CertificateManager", "acm", "1.1", config, sdk_id: "ACM")
    end

    private RETRYABLE_ERRORS_CREATEACMEDOMAINVALIDATION               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEACMEENDPOINT                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEACMEEXTERNALACCOUNTBINDING         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEACMEDOMAINVALIDATION               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEACMEENDPOINT                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEACMEEXTERNALACCOUNTBINDING         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEMEMBERCERTIFICATE                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEMEMBERCERTIFICATEAUTHORITY         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBEACMEACCOUNT                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBEACMEDOMAINVALIDATION             = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBEACMEENDPOINT                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBEACMEEXTERNALACCOUNTBINDING       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETACMEEXTERNALACCOUNTBINDINGCREDENTIALS = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETINVENTORYCONFIGURATION                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETINVENTORYINSIGHTS                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTACMEACCOUNTS                         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTACMEDOMAINVALIDATIONS                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTACMEENDPOINTS                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTACMEEXTERNALACCOUNTBINDINGS          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTINVENTORYFINDINGS                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTINVENTORYRELATEDRESOURCES            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTINVENTORYUSAGES                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_PUTINVENTORYCONFIGURATION                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_RENEWMEMBERCERTIFICATE                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_RESTOREMEMBERCERTIFICATEAUTHORITY        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_REVOKEACMEACCOUNT                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_REVOKEACMEEXTERNALACCOUNTBINDING         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_REVOKEMEMBERCERTIFICATE                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_REVOKEMEMBERISSUEDCERTIFICATE            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_SEARCHINVENTORY                          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEACMEDOMAINVALIDATION               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEACMEENDPOINT                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEMEMBERCERTIFICATEAUTHORITY         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEMEMBERCERTIFICATEOPTIONS           = ::Set(::String){"InternalServerException"}
    # Adds one or more tags to an ACM certificate. Tags are labels that you
    # can use to identify and organize your Amazon Web Services resources.
    # Each tag consists of a `key` and an optional `value`. You specify the
    # certificate on input by its Amazon Resource Name (ARN). You specify
    # the tag by using a key-value pair.
    #
    # **Note:**
    #
    # This action applies only to the `certificate` resource type. For all
    # other ACM resource types, use TagResource instead.
    #
    # You can apply a tag to just one certificate if you want to identify a
    # specific characteristic of that certificate, or you can apply the same
    # tag to multiple certificates if you want to filter for a common
    # relationship among those certificates. Similarly, you can apply the
    # same tag to multiple resources if you want to specify a relationship
    # among those resources. For example, you can add the same tag to an ACM
    # certificate and an Elastic Load Balancing load balancer to indicate
    # that they are both used by the same website. For more information, see
    # [Tagging ACM
    # certificates](https://docs.aws.amazon.com/acm/latest/userguide/tags.html).
    #
    # To remove one or more tags, use the RemoveTagsFromCertificate action.
    # To view all of the tags that have been applied to the certificate, use
    # the ListTagsForCertificate action.
    json_operation add_tags_to_certificate, "AddTagsToCertificate", ::AWS::ACM::AddTagsToCertificateRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidParameterException, InvalidTagException, ResourceNotFoundException, TagPolicyException, ThrottlingException, TooManyTagsException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Creates a domain validation for an ACME endpoint. Domain validations
    # authorize the endpoint to issue certificates for specified domain
    # names. You configure prevalidation to prove domain ownership.
    json_operation create_acme_domain_validation, "CreateAcmeDomainValidation", ::AWS::ACM::CreateAcmeDomainValidationRequest, ::AWS::ACM::CreateAcmeDomainValidationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACMEDOMAINVALIDATION},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME"),
      idempotency_token: true

    # Creates an ACME endpoint, which is a managed ACME server with a unique
    # endpoint URL. After creation, ACME clients can use the endpoint URL to
    # automate certificate issuance using the ACME protocol.
    json_operation create_acme_endpoint, "CreateAcmeEndpoint", ::AWS::ACM::CreateAcmeEndpointRequest, ::AWS::ACM::CreateAcmeEndpointResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACMEENDPOINT},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME"),
      idempotency_token: true

    # Creates an external account binding (EAB) for an ACME endpoint. An EAB
    # provides credentials that authorize an ACME client to register an
    # account with the endpoint. Each EAB is associated with an IAM role
    # that controls what certificate operations the ACME client can perform.
    json_operation create_acme_external_account_binding, "CreateAcmeExternalAccountBinding", ::AWS::ACM::CreateAcmeExternalAccountBindingRequest, ::AWS::ACM::CreateAcmeExternalAccountBindingResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACMEEXTERNALACCOUNTBINDING},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME"),
      idempotency_token: true

    # Deletes a domain validation. After deletion, the ACME endpoint can no
    # longer issue certificates for the associated domain.
    json_operation delete_acme_domain_validation, "DeleteAcmeDomainValidation", ::AWS::ACM::DeleteAcmeDomainValidationRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACMEDOMAINVALIDATION},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Deletes an ACME endpoint. After deletion, the endpoint URL is no
    # longer accessible and ACME clients cannot issue certificates through
    # it. Any existing external account bindings and domain validations
    # associated with the endpoint are also deleted.
    json_operation delete_acme_endpoint, "DeleteAcmeEndpoint", ::AWS::ACM::DeleteAcmeEndpointRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACMEENDPOINT},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Deletes an external account binding. Previously fetched credentials
    # for this binding will no longer be usable for account registration. A
    # deleted binding cannot be recovered.
    json_operation delete_acme_external_account_binding, "DeleteAcmeExternalAccountBinding", ::AWS::ACM::DeleteAcmeExternalAccountBindingRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEACMEEXTERNALACCOUNTBINDING},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Deletes a certificate and its associated private key. If this action
    # succeeds, the certificate is not available for use by Amazon Web
    # Services services integrated with ACM. Deleting a certificate is
    # eventually consistent. The may be a short delay before the certificate
    # no longer appears in the list that can be displayed by calling the
    # ListCertificates action or be retrieved by calling the GetCertificate
    # action.
    #
    # **Note:**
    #
    # You cannot delete an ACM certificate that is being used by another
    # Amazon Web Services service. To delete a certificate that is in use,
    # you must first remove the certificate association using the console or
    # the CLI for the associated service.
    #
    # Deleting a certificate issued by a private certificate authority (CA)
    # has no effect on the CA. You will continue to be charged for the CA
    # until it is deleted. For more information, see [Deleting Your Private
    # CA](https://docs.aws.amazon.com/privateca/latest/userguide/PCADeleteCA.html)
    # in the *Private Certificate Authority User Guide*.
    #
    # You cannot delete a certificate with a `CertificateKeyPairOrigin` of
    # `ACME`. ACM automatically deletes these certificates 1 year after they
    # expire.
    #
    # Deleting a certificate issued by a private certificate authority (CA)
    # has no effect on the CA. You will continue to be charged for the CA
    # until it is deleted. For more information, see [Deleting your private
    # CA](https://docs.aws.amazon.com/privateca/latest/userguide/PCADeleteCA.html)
    # in the *Amazon Web Services Private Certificate Authority User Guide*.
    json_operation delete_certificate, "DeleteCertificate", ::AWS::ACM::DeleteCertificateRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InvalidArnException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Deletes an AWS Certificate Manager (ACM) certificate in a member
    # account of the caller's organization. ACM applies the rules of its
    # DeleteCertificate operation, including when it cannot delete a
    # certificate. For details, see DeleteCertificate in the AWS Certificate
    # Manager API Reference.
    #
    # The caller must be the organization's management account or its
    # delegated administrator, Certificate actions for organizations must be
    # on, and the call must be made in the organization's home Region. For
    # every check and error, see RenewMemberCertificate.
    json_operation delete_member_certificate, "DeleteMemberCertificate", ::AWS::ACM::DeleteMemberCertificateRequest, ::AWS::ACM::DeleteMemberCertificateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMEMBERCERTIFICATE},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Deletes a private certificate authority (CA) in a member account of
    # the caller's organization. AWS Private Certificate Authority (AWS
    # Private CA) applies the rules of its DeleteCertificateAuthority
    # operation, including which CA states can be deleted and how long a
    # deleted CA can be restored. For details, see
    # DeleteCertificateAuthority in the AWS Private CA API Reference.
    #
    # The caller must be the organization's management account or its
    # delegated administrator, Certificate actions for organizations must be
    # on, and the call must be made in the organization's home Region. For
    # every check and error, see UpdateMemberCertificateAuthority.
    json_operation delete_member_certificate_authority, "DeleteMemberCertificateAuthority", ::AWS::ACM::DeleteMemberCertificateAuthorityRequest, ::AWS::ACM::DeleteMemberCertificateAuthorityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMEMBERCERTIFICATEAUTHORITY},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Returns detailed metadata about the specified ACME account, including
    # its status, public key thumbprint, and associated external account
    # binding.
    json_operation describe_acme_account, "DescribeAcmeAccount", ::AWS::ACM::DescribeAcmeAccountRequest, ::AWS::ACM::DescribeAcmeAccountResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEACMEACCOUNT},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Returns detailed metadata about the specified domain validation,
    # including its status, domain scope, and DNS resource records required
    # for validation.
    json_operation describe_acme_domain_validation, "DescribeAcmeDomainValidation", ::AWS::ACM::DescribeAcmeDomainValidationRequest, ::AWS::ACM::DescribeAcmeDomainValidationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEACMEDOMAINVALIDATION},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Returns detailed metadata about the specified ACME endpoint, including
    # its status, URL, authorization behavior, and certificate authority
    # configuration.
    json_operation describe_acme_endpoint, "DescribeAcmeEndpoint", ::AWS::ACM::DescribeAcmeEndpointRequest, ::AWS::ACM::DescribeAcmeEndpointResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEACMEENDPOINT},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Returns detailed metadata about the specified external account
    # binding, including the associated IAM role, expiration time, and usage
    # history.
    json_operation describe_acme_external_account_binding, "DescribeAcmeExternalAccountBinding", ::AWS::ACM::DescribeAcmeExternalAccountBindingRequest, ::AWS::ACM::DescribeAcmeExternalAccountBindingResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEACMEEXTERNALACCOUNTBINDING},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Returns detailed metadata about the specified ACM certificate.
    #
    # If you have just created a certificate using the `RequestCertificate`
    # action, there is a delay of several seconds before you can retrieve
    # information about it.
    json_operation describe_certificate, "DescribeCertificate", ::AWS::ACM::DescribeCertificateRequest, ::AWS::ACM::DescribeCertificateResponse,
      errors: [InvalidArnException, ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Exports a private certificate issued by a private certificate
    # authority (CA) or a public certificate for use anywhere. The exported
    # file contains the certificate, the certificate chain, and the
    # encrypted private key associated with the public key that is embedded
    # in the certificate. For security, you must assign a passphrase for the
    # private key when exporting it.
    #
    # For information about exporting and formatting a certificate using the
    # ACM console or CLI, see [Export a private
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/export-private.html)
    # and [Export a public
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/export-public-certificate).
    #
    # **Note:**
    #
    # ACM public certificates created prior to June 17, 2025 cannot be
    # exported.
    json_operation export_certificate, "ExportCertificate", ::AWS::ACM::ExportCertificateRequest, ::AWS::ACM::ExportCertificateResponse,
      errors: [InvalidArnException, RequestInProgressException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Returns the account configuration options associated with an Amazon
    # Web Services account.
    json_operation get_account_configuration, "GetAccountConfiguration", nil, ::AWS::ACM::GetAccountConfigurationResponse,
      errors: [AccessDeniedException, ThrottlingException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Retrieves the key ID and MAC key credentials for an external account
    # binding. These credentials are used by ACME clients during account
    # registration to bind to the endpoint.
    json_operation get_acme_external_account_binding_credentials, "GetAcmeExternalAccountBindingCredentials", ::AWS::ACM::GetAcmeExternalAccountBindingCredentialsRequest, ::AWS::ACM::GetAcmeExternalAccountBindingCredentialsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETACMEEXTERNALACCOUNTBINDINGCREDENTIALS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Retrieves a certificate and its certificate chain. The certificate may
    # be either a public or private certificate issued using the ACM
    # `RequestCertificate` action, or a certificate imported into ACM using
    # the `ImportCertificate` action. The chain consists of the certificate
    # of the issuing CA and the intermediate certificates of any other
    # subordinate CAs. All of the certificates are base64 encoded. You can
    # use
    # [OpenSSL](https://wiki.openssl.org/index.php/Command_Line_Utilities)
    # to decode the certificates and inspect individual fields.
    json_operation get_certificate, "GetCertificate", ::AWS::ACM::GetCertificateRequest, ::AWS::ACM::GetCertificateResponse,
      errors: [InvalidArnException, RequestInProgressException, ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Returns the organization's configuration for Certificate inventory for
    # organizations. The certificate inventory is the set of certificates
    # observed in the organization's accounts. The configuration says which
    # Regions and accounts are collected, how long data is kept, and whether
    # collection is on. It also shows how far setup has progressed, the
    # organization's AWS Certificate Manager (ACM) plan (Essentials or Pro),
    # and whether Certificate actions for organizations are on. Certificate
    # actions are the operations that act on certificates and certificate
    # authorities in the organization's member accounts.
    #
    # The caller must be the organization's management account or its
    # delegated administrator. If the caller's account is not in an
    # organization, or the caller is neither of these accounts, the
    # operation returns AccessDeniedException. The message names the unmet
    # condition. Before the first PutInventoryConfiguration call, the
    # operation returns ResourceNotFoundException.
    json_operation get_inventory_configuration, "GetInventoryConfiguration", ::AWS::ACM::GetInventoryConfigurationRequest, ::AWS::ACM::GetInventoryConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINVENTORYCONFIGURATION},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Returns certificate counts from Certificate inventory for
    # organizations, broken down by the requested aggregates. The
    # certificate inventory is the set of certificates observed in the
    # organization's accounts. An aggregate groups the count by one
    # property, such as Region or key algorithm. Every aggregate except
    # EXPIRY_WINDOW is ranked: it lists groups largest first and omits empty
    # groups.
    #
    # The counts are precomputed, so the response and each aggregate result
    # carry their own UpdatedAt, which can be earlier than the request. For
    # a count under any other filter, use SearchInventory, whose TotalCount
    # is computed at query time.
    #
    # Each aggregate is computed on its own, so one aggregate can be FAILED
    # while the others are COMPLETE. Before the first
    # PutInventoryConfiguration call, and while ProvisioningStatus is
    # ENABLING, the counts might not be computed yet. Until they are,
    # CertificateCount is 0 and UpdatedAt is absent. Ranked aggregates are
    # COMPLETE with an empty Groups list. EXPIRY_WINDOW is FAILED until the
    # first daily EXPIRY_WINDOW computation has run. While Status is
    # DISABLED, retained data is served until retention removes it.
    #
    # The caller must be the organization's management account or its
    # delegated administrator. If the caller's account is not in an
    # organization, or the caller is neither of these accounts, the
    # operation returns AccessDeniedException. The message names the unmet
    # condition. GetInventoryInsights does not return
    # ResourceNotFoundException. Before the first PutInventoryConfiguration
    # call, only the management account can call it; a delegated
    # administrator receives AccessDeniedException.
    #
    # A repeated aggregate returns ValidationException. An entry that
    # selects no aggregate, or more than one, also returns
    # ValidationException.
    json_operation get_inventory_insights, "GetInventoryInsights", ::AWS::ACM::GetInventoryInsightsRequest, ::AWS::ACM::GetInventoryInsightsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINVENTORYINSIGHTS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Imports a certificate into Certificate Manager (ACM) to use with
    # services that are integrated with ACM. Note that [integrated
    # services](https://docs.aws.amazon.com/acm/latest/userguide/acm-services.html)
    # allow only certificate types and keys they support to be associated
    # with their resources. Further, their support differs depending on
    # whether the certificate is imported into IAM or into ACM. For more
    # information, see the documentation for each service. For more
    # information about importing certificates into ACM, see [Importing
    # Certificates](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *Certificate Manager User Guide*.
    #
    # **Note:**
    #
    # ACM does not provide [managed
    # renewal](https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html)
    # for certificates that you import.
    #
    # Note the following guidelines when importing third party certificates:
    #
    # - You must enter the private key that matches the certificate you are
    #   importing.
    # - The private key must be unencrypted. You cannot import a private key
    #   that is protected by a password or a passphrase.
    # - The private key must be no larger than 5 KB (5,120 bytes).
    # - The certificate, private key, and certificate chain must be
    #   PEM-encoded.
    # - The current time must be between the `Not Before` and `Not After`
    #   certificate fields.
    # - The `Issuer` field must not be empty.
    # - The OCSP authority URL, if present, must not exceed 1000 characters.
    # - To import a new certificate, omit the `CertificateArn` argument.
    #   Include this argument only when you want to replace a previously
    #   imported certificate.
    # - When you import a certificate by using the CLI, you must specify the
    #   certificate, the certificate chain, and the private key by their
    #   file names preceded by `fileb://`. For example, you can specify a
    #   certificate saved in the `C:\temp` folder as
    #   `fileb://C:\temp\certificate_to_import.pem`. If you are making an
    #   HTTP or HTTPS Query request, include these arguments as BLOBs.
    # - When you import a certificate by using an SDK, you must specify the
    #   certificate, the certificate chain, and the private key files in the
    #   manner required by the programming language you're using.
    # - The cryptographic algorithm of an imported certificate must match
    #   the algorithm of the signing CA. For example, if the signing CA key
    #   type is RSA, then the certificate key type must also be RSA.
    #
    # This operation returns the [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the imported certificate.
    json_operation import_certificate, "ImportCertificate", ::AWS::ACM::ImportCertificateRequest, ::AWS::ACM::ImportCertificateResponse,
      errors: [ConflictException, InvalidArnException, InvalidParameterException, InvalidTagException, LimitExceededException, ResourceNotFoundException, TagPolicyException, TooManyTagsException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Retrieves a list of ACME accounts registered with the specified ACME
    # endpoint. ACME accounts are created when clients use external account
    # binding credentials to register.
    json_operation list_acme_accounts, "ListAcmeAccounts", ::AWS::ACM::ListAcmeAccountsRequest, ::AWS::ACM::ListAcmeAccountsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTACMEACCOUNTS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Retrieves a list of domain validations for the specified ACME
    # endpoint.
    json_operation list_acme_domain_validations, "ListAcmeDomainValidations", ::AWS::ACM::ListAcmeDomainValidationsRequest, ::AWS::ACM::ListAcmeDomainValidationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACMEDOMAINVALIDATIONS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Retrieves a list of ACME endpoints in your account. Use this operation
    # to view all configured ACME endpoints and their current status.
    json_operation list_acme_endpoints, "ListAcmeEndpoints", ::AWS::ACM::ListAcmeEndpointsRequest, ::AWS::ACM::ListAcmeEndpointsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACMEENDPOINTS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Retrieves a list of external account bindings for the specified ACME
    # endpoint.
    json_operation list_acme_external_account_bindings, "ListAcmeExternalAccountBindings", ::AWS::ACM::ListAcmeExternalAccountBindingsRequest, ::AWS::ACM::ListAcmeExternalAccountBindingsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACMEEXTERNALACCOUNTBINDINGS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Returns per-domain validation summaries for an ACM certificate. Each
    # summary includes the domain name, the active validation configuration,
    # and the requested validation configuration when a validation method
    # migration is in progress. You can use the results to monitor the
    # progress of an email-to-DNS validation migration and to retrieve the
    # CNAME records required for DNS validation.
    json_operation list_certificate_domain_validations, "ListCertificateDomainValidations", ::AWS::ACM::ListCertificateDomainValidationsRequest, ::AWS::ACM::ListCertificateDomainValidationsResponse,
      errors: [AccessDeniedException, InvalidArgsException, ResourceNotFoundException, ThrottlingException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Retrieves a list of certificate ARNs and domain names. You can request
    # that only certificates that match a specific status be listed. You can
    # also filter by specific attributes of the certificate. Default
    # filtering returns only `RSA_2048` certificates. For more information,
    # see Filters.
    #
    # **Note:**
    #
    # By default, this action does not return certificates with a
    # `CertificateKeyPairOrigin` of `ACME`. To include ACME certificates,
    # specify `ACME` in the `CertificateKeyPairOrigins` filter.
    #
    # **Note:**
    #
    # By default, this action does not return certificates with a
    # `RootHierarchyType` of `N2_AMAZON_MANAGED` or
    # `N2_SFG2_AMAZON_MANAGED`. To list only Amazon N2 certificates, specify
    # one or both of these values in the `RootHierarchyTypes` filter.
    json_operation list_certificates, "ListCertificates", ::AWS::ACM::ListCertificatesRequest, ::AWS::ACM::ListCertificatesResponse,
      errors: [InvalidArgsException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Lists the open findings for one certificate. Returns one page of
    # findings and the total number of findings.
    #
    # A finding says that a certificate series has a problem you can fix,
    # and how severe it is. A series is the set of certificates that one AWS
    # Certificate Manager (ACM) certificate holds across renewals and
    # reimports. A certificate's findings are the open findings of every
    # series in which it is a current certificate. A rule that passes or
    # does not apply produces no finding, so a certificate with no problems
    # returns an empty list.
    #
    # Findings are sorted by severity, highest first, and then by RuleId in
    # alphabetical order. Ties are broken in a fixed order that is unique to
    # each finding, so paging returns every finding at least once. A finding
    # can change while you page, for example when its severity rises. Then
    # it is returned again, with its new values, at the top of a later page.
    # Its FindingId does not change, so you can replace the copy you already
    # have.
    #
    # To read the next page, repeat the request with the NextToken from the
    # previous response. Keep the same CertificateIdentifier and Severity. A
    # NextToken from a request with a different CertificateIdentifier or
    # Severity returns ValidationException.
    #
    # Every response also reports the certificate's HighestFindingSeverity.
    # It is NOT_EVALUATED until the certificate's findings have been
    # evaluated.
    #
    # The caller must be the organization's management account or its
    # delegated administrator. If the caller's account is not in an
    # organization, or the caller is neither of these accounts, the
    # operation returns AccessDeniedException. The message names the unmet
    # condition.
    #
    # The operation returns ResourceNotFoundException in two cases, each with its own message:
    # - The inventory is not configured: no PutInventoryConfiguration call
    #   has run.
    # - The inventory has no certificate with the identifier.
    #
    # Do not match on the message to tell the cases apart.
    # GetInventoryConfiguration says whether the inventory is configured.
    #
    # Before the first PutInventoryConfiguration call, only the management
    # account can call it; a delegated administrator receives
    # AccessDeniedException.
    json_operation list_inventory_findings, "ListInventoryFindings", ::AWS::ACM::ListInventoryFindingsRequest, ::AWS::ACM::ListInventoryFindingsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINVENTORYFINDINGS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Lists the resources that one certificate maps to: AWS Certificate
    # Manager certificates, AWS Private Certificate Authority (AWS Private
    # CA) certificates, and AWS Private CA certificate authorities. Returns
    # one page of related resources and the total number of related
    # resources.
    #
    # Related resources are sorted by ResourceArn, in ascending order. To
    # read the next page, repeat the request with the NextToken from the
    # previous response and the same CertificateIdentifier. A NextToken from
    # a request for a different certificate returns ValidationException.
    #
    # The caller must be the organization's management account or its
    # delegated administrator. If the caller's account is not in an
    # organization, or the caller is neither of these accounts, the
    # operation returns AccessDeniedException. The message names the unmet
    # condition.
    #
    # The operation returns ResourceNotFoundException before the first
    # PutInventoryConfiguration call. Until then, only the management
    # account can call it; a delegated administrator receives
    # AccessDeniedException. It also returns ResourceNotFoundException when
    # the inventory has no certificate with the identifier.
    json_operation list_inventory_related_resources, "ListInventoryRelatedResources", ::AWS::ACM::ListInventoryRelatedResourcesRequest, ::AWS::ACM::ListInventoryRelatedResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINVENTORYRELATEDRESOURCES},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Lists the places where one certificate was observed in use, such as
    # load balancers and Amazon CloudFront distributions. Returns one page
    # of usages and the total number of usages.
    #
    # Usages are sorted by target, in ascending order. To read the next
    # page, repeat the request with the NextToken from the previous response
    # and the same CertificateIdentifier. A NextToken from a request for a
    # different certificate returns ValidationException.
    #
    # The caller must be the organization's management account or its
    # delegated administrator. If the caller's account is not in an
    # organization, or the caller is neither of these accounts, the
    # operation returns AccessDeniedException. The message names the unmet
    # condition.
    #
    # The operation returns ResourceNotFoundException before the first
    # PutInventoryConfiguration call. Until then, only the management
    # account can call it; a delegated administrator receives
    # AccessDeniedException. It also returns ResourceNotFoundException when
    # the inventory has no certificate with the identifier.
    json_operation list_inventory_usages, "ListInventoryUsages", ::AWS::ACM::ListInventoryUsagesRequest, ::AWS::ACM::ListInventoryUsagesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINVENTORYUSAGES},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Lists the tags that have been applied to the ACM certificate. Use the
    # certificate's Amazon Resource Name (ARN) to specify the certificate.
    # To add a tag to an ACM certificate, use the AddTagsToCertificate
    # action. To delete a tag, use the RemoveTagsFromCertificate action.
    #
    # **Note:**
    #
    # This action applies only to the `certificate` resource type. For all
    # other ACM resource types, use ListTagsForResource instead.
    json_operation list_tags_for_certificate, "ListTagsForCertificate", ::AWS::ACM::ListTagsForCertificateRequest, ::AWS::ACM::ListTagsForCertificateResponse,
      errors: [InvalidArnException, ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Lists the tags associated with an ACM resource.
    #
    # **Note:**
    #
    # Use this action for all ACM resource types except the `certificate`
    # resource type. For certificate resources, use ListTagsForCertificate
    # instead.
    #
    # To add one or more tags, use the TagResource action. To remove one or
    # more tags, use the UntagResource action.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ACM::ListTagsForResourceRequest, ::AWS::ACM::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Adds or modifies account-level configurations in ACM.
    #
    # The supported configuration option is `DaysBeforeExpiry`. This option
    # specifies the number of days prior to certificate expiration when ACM
    # starts generating `EventBridge` events. ACM sends one event per day
    # per certificate until the certificate expires. By default, accounts
    # receive events starting 45 days before certificate expiration.
    json_operation put_account_configuration, "PutAccountConfiguration", ::AWS::ACM::PutAccountConfigurationRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Sets the organization's configuration for Certificate inventory for
    # organizations, and returns it. The certificate inventory is the set of
    # certificates observed in the organization's accounts.
    #
    # The first call with Status ENABLED creates the configuration. The
    # Region of that call becomes the home Region, and later calls must be
    # made there. Setup in the organization's accounts continues after the
    # call returns. To follow it, read ProvisioningStatus with
    # GetInventoryConfiguration.
    #
    # The caller must be the organization's management account or its
    # delegated administrator in AWS Organizations. Otherwise, the operation
    # returns AccessDeniedException. The first call starts the
    # organization's AWS Certificate Manager (ACM) plan (Essentials or Pro),
    # so only the management account can make it. A delegated administrator
    # can make later calls as soon as it is registered.
    #
    # The call does not require that AWS Organizations trusted access is on,
    # that all features are enabled in the organization, or that a delegated
    # administrator is registered. Setup requires them. If a requirement is
    # not met, GetInventoryConfiguration shows ProvisioningStatus FAILED,
    # with a reason code and a message.
    #
    # The operation returns ConflictException for these calls:
    # - A first call with Status DISABLED.
    # - A call from a Region other than the home Region.
    # - A call while a previous change is still being set up, unless it
    #   repeats the stored configuration.
    #
    # DataRetentionDays is not kept when you omit it. A call without it sets
    # retention to 90 days, even if a different value is stored.
    #
    # LifecycleManagement turns Certificate actions for organizations on or
    # off. Certificate actions are the operations that act on certificates
    # and certificate authorities in the organization's member accounts.
    # Omit LifecycleManagement to keep the stored value. The first call can
    # turn certificate actions on, and no registered delegated administrator
    # is needed. Status DISABLED also turns certificate actions off. Turning
    # them on while Status is DISABLED returns ValidationException. To
    # follow setup in the member accounts, read
    # LifecycleManagement.ProvisioningStatus with GetInventoryConfiguration.
    #
    # ExpiryNotification sets certificate expiry notifications. Omit it to
    # keep the stored setting, or set Enabled to false to turn notifications
    # off. With Enabled true, Channel and TopicArn are required. The topic
    # must be a standard (non-FIFO) Amazon SNS topic in the management
    # account and the home Region. It must also be in the partition of the
    # endpoint you call. Otherwise, the operation returns
    # ValidationException. Each save with Enabled true verifies the topic
    # again after the call returns. To follow it, read LastDeliveryStatus
    # with GetInventoryConfiguration.
    #
    # A call that repeats the stored configuration returns it, even while a
    # previous change is still being set up. To retry a failed setup, repeat
    # the call with Status ENABLED after ProvisioningStatus is FAILED. With
    # ExpiryNotification Enabled true, a repeated call also verifies the
    # topic again.
    #
    # InventoryTier names the organization's ACM plan: Essentials or Pro. It
    # is optional. Omit it to keep the current plan. While the organization
    # has no plan, such as on the first call, a call with Status ENABLED
    # must name one. Otherwise, it returns ValidationException. With Status
    # ENABLED, the named plan is the plan to subscribe to. The first plan
    # and a higher plan take effect immediately. A lower plan takes effect
    # at the end of the billing period.
    #
    # With Status DISABLED, InventoryTier is ignored. Certificate actions
    # turn off immediately. The plan ends at the end of the billing period,
    # and collection stays on until then. Repeating the DISABLED call before
    # then does not change the plan again. If the organization has no plan,
    # a DISABLED call turns collection off immediately.
    #
    # Until the plan ends, a Status ENABLED call that omits InventoryTier
    # leaves the end in place. To read the scheduled end, use
    # InventoryTierConfiguration.ScheduledChange in
    # GetInventoryConfiguration. A call that names the ending plan returns
    # ConflictException. A call that names the other plan replaces the
    # scheduled end with that plan. A scheduled downgrade cannot be taken
    # back either. While one is scheduled, a call that names the plan in
    # effect returns ConflictException.
    #
    # Only the management account can start, change, or end the plan. A
    # delegated administrator call that would do so returns
    # AccessDeniedException. A delegated administrator call succeeds when it
    # omits InventoryTier or names the plan last requested. While the plan
    # is scheduled to end, there is no requested plan, so a delegated
    # administrator call that names any plan returns AccessDeniedException.
    # The response does not include the plan. Read
    # InventoryTierConfiguration with GetInventoryConfiguration, which can
    # take a few seconds to show a change.
    json_operation put_inventory_configuration, "PutInventoryConfiguration", ::AWS::ACM::PutInventoryConfigurationRequest, ::AWS::ACM::PutInventoryConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTINVENTORYCONFIGURATION},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Remove one or more tags from an ACM certificate. A tag consists of a
    # key-value pair. If you do not specify the value portion of the tag
    # when calling this function, the tag will be removed regardless of
    # value. If you specify a value, the tag is removed only if it is
    # associated with the specified value.
    #
    # **Note:**
    #
    # This action applies only to the `certificate` resource type. For all
    # other ACM resource types, use UntagResource instead.
    #
    # To add tags to a certificate, use the AddTagsToCertificate action. To
    # view all of the tags that have been applied to a specific ACM
    # certificate, use the ListTagsForCertificate action.
    json_operation remove_tags_from_certificate, "RemoveTagsFromCertificate", ::AWS::ACM::RemoveTagsFromCertificateRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidParameterException, InvalidTagException, ResourceNotFoundException, TagPolicyException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Renews an [eligible ACM
    # certificate](https://docs.aws.amazon.com/acm/latest/userguide/managed-renewal.html).
    # In order to renew your Amazon Web Services Private CA certificates
    # with ACM, you must first [grant the ACM service principal permission
    # to do
    # so](https://docs.aws.amazon.com/privateca/latest/userguide/assign-permissions.html#PcaPermissions).
    # For more information, see [Testing Managed
    # Renewal](https://docs.aws.amazon.com/acm/latest/userguide/managed-renewal.html)
    # in the ACM User Guide.
    json_operation renew_certificate, "RenewCertificate", ::AWS::ACM::RenewCertificateRequest, nil, return_type: Nil,
      errors: [InvalidArnException, RequestInProgressException, ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Renews an AWS Certificate Manager (ACM) certificate in a member
    # account of the caller's organization. ACM applies the rules of its
    # RenewCertificate operation, including which certificates it can renew.
    # For details, see RenewCertificate in the AWS Certificate Manager API
    # Reference.
    #
    # The caller must be the organization's management account or its delegated administrator. The operation acts in the
    # member account and Region that the certificate ARN names. It returns AccessDeniedException in these cases, and,
    # except where noted, the message names the unmet condition:
    # - The caller's account is not in an organization, or the organization
    #   is not active in AWS Certificate Manager.
    # - The caller is neither the management account nor the delegated
    #   administrator.
    # - The certificate is in the caller's own account. Call the ACM
    #   operation in that account instead.
    # - The organization has no certificate inventory configuration.
    # - Certificate actions for organizations are turned off. Certificate
    #   actions are the operations that act on
    #   certificates and certificate authorities in member accounts. Turn them on with LifecycleManagement in
    #   PutInventoryConfiguration.
    # - The certificate's Region is outside the RegionalScope of the
    #   configuration.
    # - The certificate's account is not an active member of the
    #   organization, or is outside the AccountScope of the
    #   configuration.
    # - The Regions enabled for the certificate's account are not recorded
    #   yet.
    # - AWS Certificate Manager is not authorized to act in the
    #   certificate's account, because the account is not in the
    #   organization or access setup there has not finished.
    #
    # If member operations are not available in the Region you call, the
    # operation returns AccessDeniedException with the message Unauthorized,
    # before any of the checks above. An ARN that is malformed, does not
    # name an ACM certificate, is in another partition, or names an unknown
    # Region also returns AccessDeniedException with the message
    # Unauthorized. A call outside the organization's home Region returns
    # ResourceNotFoundException, and the message names the home Region. A
    # certificate ARN whose Region is not enabled for its account, or where
    # ACM is not available, returns ValidationException. A certificate ARN
    # that is too long for the operation to act on, even within the length
    # limit of CertificateArn, also returns ValidationException.
    #
    # Errors that ACM returns in the member account are returned as these errors:
    # - ResourceNotFoundException: ACM did not find the certificate.
    # - ConflictException: ACM reports a conflict, such as a certificate
    #   state that does not allow the change.
    # - ValidationException: ACM rejects the request, or reports that a
    #   quota is reached.
    # - ThrottlingException: ACM throttles the call.
    #
    # Any other error returns InternalServerException.
    json_operation renew_member_certificate, "RenewMemberCertificate", ::AWS::ACM::RenewMemberCertificateRequest, ::AWS::ACM::RenewMemberCertificateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RENEWMEMBERCERTIFICATE},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Requests an ACM certificate for use with other Amazon Web Services
    # services. To request an ACM certificate, you must specify a fully
    # qualified domain name (FQDN) in the `DomainName` parameter. You can
    # also specify additional FQDNs in the `SubjectAlternativeNames`
    # parameter.
    #
    # If you are requesting a private certificate, domain validation is not
    # required. If you are requesting a public certificate, each domain name
    # that you specify must be validated to verify that you own or control
    # the domain. You can use [DNS
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-dns.html)
    # or [email
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-email.html).
    # We recommend that you use DNS validation.
    #
    # **Note:**
    #
    # ACM behavior differs from the [RFC
    # 6125](https://datatracker.ietf.org/doc/html/rfc6125#appendix-B.2)
    # specification of the certificate validation process. ACM first checks
    # for a Subject Alternative Name, and, if it finds one, ignores the
    # common name (CN).
    #
    # After successful completion of the `RequestCertificate` action, there
    # is a delay of several seconds before you can retrieve information
    # about the new certificate.
    json_operation request_certificate, "RequestCertificate", ::AWS::ACM::RequestCertificateRequest, ::AWS::ACM::RequestCertificateResponse,
      errors: [InvalidArnException, InvalidDomainValidationOptionsException, InvalidParameterException, InvalidTagException, LimitExceededException, TagPolicyException, TooManyTagsException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Resends the email that requests domain ownership validation. The
    # domain owner or an authorized representative must approve the ACM
    # certificate before it can be issued. The certificate can be approved
    # by clicking a link in the mail to navigate to the Amazon certificate
    # approval website and then clicking **I Approve**. However, the
    # validation email can be blocked by spam filters. Therefore, if you do
    # not receive the original mail, you can request that the mail be resent
    # within 72 hours of requesting the ACM certificate. If more than 72
    # hours have elapsed since your original request or since your last
    # attempt to resend validation mail, you must request a new certificate.
    # For more information about setting up your contact email addresses,
    # see [Configure Email for your
    # Domain](https://docs.aws.amazon.com/acm/latest/userguide/setup-email.html).
    json_operation resend_validation_email, "ResendValidationEmail", ::AWS::ACM::ResendValidationEmailRequest, nil, return_type: Nil,
      errors: [InvalidArnException, InvalidDomainValidationOptionsException, InvalidStateException, ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Restores a deleted private certificate authority (CA) in a member
    # account of the caller's organization. AWS Private Certificate
    # Authority (AWS Private CA) applies the rules of its
    # RestoreCertificateAuthority operation, including which CAs can be
    # restored and until when. For details, see RestoreCertificateAuthority
    # in the AWS Private CA API Reference.
    #
    # The caller must be the organization's management account or its
    # delegated administrator, Certificate actions for organizations must be
    # on, and the call must be made in the organization's home Region. For
    # every check and error, see UpdateMemberCertificateAuthority.
    json_operation restore_member_certificate_authority, "RestoreMemberCertificateAuthority", ::AWS::ACM::RestoreMemberCertificateAuthorityRequest, ::AWS::ACM::RestoreMemberCertificateAuthorityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTOREMEMBERCERTIFICATEAUTHORITY},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Revokes an ACME account, preventing it from requesting or revoking
    # certificates. This operation is irreversible.
    json_operation revoke_acme_account, "RevokeAcmeAccount", ::AWS::ACM::RevokeAcmeAccountRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKEACMEACCOUNT},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Revokes an external account binding, preventing new ACME accounts from
    # being registered using this binding. Existing ACME accounts that were
    # previously registered using the binding are not affected and must be
    # revoked separately.
    json_operation revoke_acme_external_account_binding, "RevokeAcmeExternalAccountBinding", ::AWS::ACM::RevokeAcmeExternalAccountBindingRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKEACMEEXTERNALACCOUNTBINDING},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Revokes a public ACM certificate. You can only revoke certificates
    # that have been previously exported.
    #
    # **Important:**
    #
    # Once a certificate is revoked, you cannot reuse the certificate.
    # Revoking a certificate is permanent.
    json_operation revoke_certificate, "RevokeCertificate", ::AWS::ACM::RevokeCertificateRequest, ::AWS::ACM::RevokeCertificateResponse,
      errors: [AccessDeniedException, ConflictException, InvalidArnException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Revokes an AWS Certificate Manager (ACM) certificate in a member
    # account of the caller's organization, and returns the ARN of the
    # revoked certificate. ACM applies the rules of its RevokeCertificate
    # operation, including which certificates it can revoke. For details,
    # see RevokeCertificate in the AWS Certificate Manager API Reference.
    #
    # The caller must be the organization's management account or its
    # delegated administrator, Certificate actions for organizations must be
    # on, and the call must be made in the organization's home Region. For
    # every check and error, see RenewMemberCertificate.
    json_operation revoke_member_certificate, "RevokeMemberCertificate", ::AWS::ACM::RevokeMemberCertificateRequest, ::AWS::ACM::RevokeMemberCertificateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKEMEMBERCERTIFICATE},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Revokes a certificate that a private certificate authority (CA) in a
    # member account of the caller's organization issued. AWS Private
    # Certificate Authority (AWS Private CA) applies the rules of its
    # RevokeCertificate operation, including which certificates it can
    # revoke. For details, see RevokeCertificate in the AWS Private CA API
    # Reference.
    #
    # The caller must be the organization's management account or its
    # delegated administrator, Certificate actions for organizations must be
    # on, and the call must be made in the organization's home Region. For
    # every check and error, see UpdateMemberCertificateAuthority.
    json_operation revoke_member_issued_certificate, "RevokeMemberIssuedCertificate", ::AWS::ACM::RevokeMemberIssuedCertificateRequest, ::AWS::ACM::RevokeMemberIssuedCertificateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKEMEMBERISSUEDCERTIFICATE},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Retrieves a list of certificates matching search criteria. You can
    # filter certificates by X.509 attributes and ACM specific properties
    # like certificate status, type and renewal eligibility. This operation
    # provides more flexible filtering than ListCertificates by supporting
    # complex filter statements.
    json_operation search_certificates, "SearchCertificates", ::AWS::ACM::SearchCertificatesRequest, ::AWS::ACM::SearchCertificatesResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Searches Certificate inventory for organizations and returns one page
    # of certificates, with the number that match. The certificate inventory
    # is the set of certificates observed in the organization's accounts.
    #
    # Filter combines typed predicates with And, Or, and Not. Omit it to search every certificate. These limits apply:
    # - An And or Or list holds 1 to 15 statements.
    # - Statements nest at most 3 levels deep. Filter itself is level 1, and
    #   each statement inside an And, Or, or Not is
    #   one level deeper. For example, an And of Not statements that each hold a predicate is 3 levels deep.
    # - A filter holds at most 20 predicates in total.
    #
    # Results are sorted by NotAfter, latest first, unless SortBy and
    # SortOrder say otherwise. To read the next page, repeat the request
    # with the NextToken from the previous response. Keep the same Filter,
    # SortBy, and SortOrder. A NextToken from a search with a different
    # Filter, SortBy, or SortOrder returns ValidationException.
    #
    # The caller must be the organization's management account or its
    # delegated administrator. If the caller's account is not in an
    # organization, or the caller is neither of these accounts, the
    # operation returns AccessDeniedException. The message names the unmet
    # condition. Before the first PutInventoryConfiguration call, the
    # operation returns ResourceNotFoundException. Until then, only the
    # management account can call it; a delegated administrator receives
    # AccessDeniedException.
    json_operation search_inventory, "SearchInventory", ::AWS::ACM::SearchInventoryRequest, ::AWS::ACM::SearchInventoryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHINVENTORY},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Adds one or more tags to an ACM resource. Tags are labels that you can
    # use to identify and organize your Amazon Web Services resources. Each
    # tag consists of a `key` and an optional `value`.
    #
    # **Note:**
    #
    # Use this action for all ACM resource types except the `certificate`
    # resource type. For certificate resources, use AddTagsToCertificate
    # instead.
    #
    # To remove one or more tags, use the UntagResource action. To view all
    # of the tags that have been applied to a resource, use the
    # ListTagsForResource action.
    json_operation tag_resource, "TagResource", ::AWS::ACM::TagResourceRequest, nil, return_type: Nil,
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Removes one or more tags from an ACM resource.
    #
    # **Note:**
    #
    # Use this action for all ACM resource types except the `certificate`
    # resource type. For certificate resources, use
    # RemoveTagsFromCertificate instead.
    #
    # To add one or more tags, use the TagResource action. To view all of
    # the tags that have been applied to a resource, use the
    # ListTagsForResource action.
    json_operation untag_resource, "UntagResource", ::AWS::ACM::UntagResourceRequest, nil, return_type: Nil,
      errors: [ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Updates the prevalidation configuration of an existing domain
    # validation.
    json_operation update_acme_domain_validation, "UpdateAcmeDomainValidation", ::AWS::ACM::UpdateAcmeDomainValidationRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACMEDOMAINVALIDATION},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Updates the configuration of an existing ACME endpoint. You can change
    # the authorization behavior, contact requirement, or certificate
    # authority settings.
    json_operation update_acme_endpoint, "UpdateAcmeEndpoint", ::AWS::ACM::UpdateAcmeEndpointRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACMEENDPOINT},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-ACME")

    # Updates certificate options. You can use this operation to change the
    # domain validation method or specify whether to export your
    # certificate. For more information, see [Migrate from email to DNS
    # validation](https://docs.aws.amazon.com/acm/latest/userguide/email-to-dns-migration.html)
    # and [Certificate Manager Exportable Managed
    # Certificates](https://docs.aws.amazon.com/acm/latest/userguide/acm-exportable-certificates.html).
    json_operation update_certificate_options, "UpdateCertificateOptions", ::AWS::ACM::UpdateCertificateOptionsRequest, nil, return_type: Nil,
      errors: [ConflictException, InvalidArnException, InvalidStateException, LimitExceededException, ResourceNotFoundException, ValidationException],
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM")

    # Updates the status or the revocation configuration of a private
    # certificate authority (CA) in a member account of the caller's
    # organization. AWS Private Certificate Authority (AWS Private CA)
    # applies the rules of its UpdateCertificateAuthority operation,
    # including which status changes and revocation settings it accepts. For
    # details, see UpdateCertificateAuthority in the AWS Private CA API
    # Reference.
    #
    # A parameter you omit is not sent to AWS Private CA, so that setting is
    # unchanged. AWS Private CA writes CRLs to the Amazon S3 bucket named by
    # S3BucketName in its own CrlConfiguration, which you set with AWS
    # Private CA in the member account.
    #
    # The caller must be the organization's management account or its delegated administrator. The operation acts in the
    # member account and Region that the certificate authority ARN names. It returns AccessDeniedException in these cases,
    # and, except where noted, the message names the unmet condition:
    # - The caller's account is not in an organization, or the organization
    #   is not active in AWS Certificate Manager.
    # - The caller is neither the management account nor the delegated
    #   administrator.
    # - The certificate authority is in the caller's own account. Call the
    #   AWS Private CA operation in that account
    #   instead.
    # - The organization has no certificate inventory configuration.
    # - Certificate actions for organizations are turned off. Certificate
    #   actions are the operations that act on
    #   certificates and certificate authorities in member accounts. Turn them on with LifecycleManagement in
    #   PutInventoryConfiguration.
    # - The certificate authority's Region is outside the RegionalScope of
    #   the configuration.
    # - The certificate authority's account is not an active member of the
    #   organization, or is outside the AccountScope of
    #   the configuration.
    # - The Regions enabled for the certificate authority's account are not
    #   recorded yet.
    # - AWS Certificate Manager is not authorized to act in the certificate
    #   authority's account, because the account is
    #   not in the organization or access setup there has not finished.
    #
    # If member operations are not available in the Region you call, the
    # operation returns AccessDeniedException with the message Unauthorized,
    # before any of the checks above. An ARN that is malformed, does not
    # name an AWS Private CA certificate authority, is in another partition,
    # or names an unknown Region also returns AccessDeniedException with the
    # message Unauthorized. A call outside the organization's home Region
    # returns ResourceNotFoundException, and the message names the home
    # Region. A certificate authority ARN whose Region is not enabled for
    # its account, or where AWS Private CA is not available, returns
    # ValidationException. A certificate authority ARN that is too long for
    # the operation to act on, even within the length limit of
    # CertificateAuthorityArn, also returns ValidationException.
    #
    # Errors that AWS Private CA returns in the member account are returned as these errors:
    # - ResourceNotFoundException: AWS Private CA did not find the
    #   certificate authority.
    # - ConflictException: AWS Private CA reports a conflict, such as a
    #   certificate authority state that does not allow
    #   the change.
    # - ValidationException: AWS Private CA rejects the request, or reports
    #   that a quota is reached.
    # - ThrottlingException: AWS Private CA throttles the call.
    #
    # Any other error returns InternalServerException.
    json_operation update_member_certificate_authority, "UpdateMemberCertificateAuthority", ::AWS::ACM::UpdateMemberCertificateAuthorityRequest, ::AWS::ACM::UpdateMemberCertificateAuthorityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMEMBERCERTIFICATEAUTHORITY},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    # Updates the options of an AWS Certificate Manager (ACM) certificate in
    # a member account of the caller's organization. ACM applies the rules
    # of its UpdateCertificateOptions operation, including which options can
    # change after a certificate is created. For details, see
    # UpdateCertificateOptions in the AWS Certificate Manager API Reference.
    #
    # An option you omit is not sent to ACM, so it is unchanged. A request
    # that sets neither Export nor ValidationMethod returns
    # ValidationException.
    #
    # The caller must be the organization's management account or its
    # delegated administrator, Certificate actions for organizations must be
    # on, and the call must be made in the organization's home Region. For
    # every check and error, see RenewMemberCertificate.
    json_operation update_member_certificate_options, "UpdateMemberCertificateOptions", ::AWS::ACM::UpdateMemberCertificateOptionsRequest, ::AWS::ACM::UpdateMemberCertificateOptionsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMEMBERCERTIFICATEOPTIONS},
      static_endpoint_params: ::AWS::ACM::Client::EndpointParams.new(service_type: "ACM-INVENTORY")

    def list_acme_accounts_pages(input : ListAcmeAccountsRequest) : ::Iterator(ListAcmeAccountsResponse)
      Paginators::ListAcmeAccounts.new(self, input)
    end

    define_kwargs_overload(:list_acme_accounts_pages, ListAcmeAccountsRequest, ::Iterator(ListAcmeAccountsResponse))

    def list_acme_accounts_each_item(input : ListAcmeAccountsRequest) : ::Iterator(AcmeAccountSummary)
      list_acme_accounts_pages(input).flat_map do |page|
        page.acme_accounts || ::Array(AcmeAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_acme_accounts_each_item, ListAcmeAccountsRequest, ::Iterator(AcmeAccountSummary))

    def list_acme_domain_validations_pages(input : ListAcmeDomainValidationsRequest) : ::Iterator(ListAcmeDomainValidationsResponse)
      Paginators::ListAcmeDomainValidations.new(self, input)
    end

    define_kwargs_overload(:list_acme_domain_validations_pages, ListAcmeDomainValidationsRequest, ::Iterator(ListAcmeDomainValidationsResponse))

    def list_acme_domain_validations_each_item(input : ListAcmeDomainValidationsRequest) : ::Iterator(AcmeDomainValidationSummary)
      list_acme_domain_validations_pages(input).flat_map do |page|
        page.acme_domain_validations || ::Array(AcmeDomainValidationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_acme_domain_validations_each_item, ListAcmeDomainValidationsRequest, ::Iterator(AcmeDomainValidationSummary))

    def list_acme_endpoints_pages(input : ListAcmeEndpointsRequest) : ::Iterator(ListAcmeEndpointsResponse)
      Paginators::ListAcmeEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_acme_endpoints_pages, ListAcmeEndpointsRequest, ::Iterator(ListAcmeEndpointsResponse))

    def list_acme_endpoints_each_item(input : ListAcmeEndpointsRequest) : ::Iterator(AcmeEndpointSummary)
      list_acme_endpoints_pages(input).flat_map do |page|
        page.acme_endpoints || ::Array(AcmeEndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_acme_endpoints_each_item, ListAcmeEndpointsRequest, ::Iterator(AcmeEndpointSummary))

    def list_acme_external_account_bindings_pages(input : ListAcmeExternalAccountBindingsRequest) : ::Iterator(ListAcmeExternalAccountBindingsResponse)
      Paginators::ListAcmeExternalAccountBindings.new(self, input)
    end

    define_kwargs_overload(:list_acme_external_account_bindings_pages, ListAcmeExternalAccountBindingsRequest, ::Iterator(ListAcmeExternalAccountBindingsResponse))

    def list_acme_external_account_bindings_each_item(input : ListAcmeExternalAccountBindingsRequest) : ::Iterator(AcmeExternalAccountBindingSummary)
      list_acme_external_account_bindings_pages(input).flat_map do |page|
        page.external_account_bindings || ::Array(AcmeExternalAccountBindingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_acme_external_account_bindings_each_item, ListAcmeExternalAccountBindingsRequest, ::Iterator(AcmeExternalAccountBindingSummary))

    def list_certificate_domain_validations_pages(input : ListCertificateDomainValidationsRequest) : ::Iterator(ListCertificateDomainValidationsResponse)
      Paginators::ListCertificateDomainValidations.new(self, input)
    end

    define_kwargs_overload(:list_certificate_domain_validations_pages, ListCertificateDomainValidationsRequest, ::Iterator(ListCertificateDomainValidationsResponse))

    def list_certificate_domain_validations_each_item(input : ListCertificateDomainValidationsRequest) : ::Iterator(DomainValidationSummary)
      list_certificate_domain_validations_pages(input).flat_map do |page|
        page.domain_validation_summary_list || ::Array(DomainValidationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificate_domain_validations_each_item, ListCertificateDomainValidationsRequest, ::Iterator(DomainValidationSummary))

    def list_certificates_pages(input : ListCertificatesRequest) : ::Iterator(ListCertificatesResponse)
      Paginators::ListCertificates.new(self, input)
    end

    define_kwargs_overload(:list_certificates_pages, ListCertificatesRequest, ::Iterator(ListCertificatesResponse))

    def list_certificates_each_item(input : ListCertificatesRequest) : ::Iterator(CertificateSummary)
      list_certificates_pages(input).flat_map do |page|
        page.certificate_summary_list || ::Array(CertificateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificates_each_item, ListCertificatesRequest, ::Iterator(CertificateSummary))

    def list_inventory_findings_pages(input : ListInventoryFindingsRequest) : ::Iterator(ListInventoryFindingsResponse)
      Paginators::ListInventoryFindings.new(self, input)
    end

    define_kwargs_overload(:list_inventory_findings_pages, ListInventoryFindingsRequest, ::Iterator(ListInventoryFindingsResponse))

    def list_inventory_findings_each_item(input : ListInventoryFindingsRequest) : ::Iterator(InventoryFinding)
      list_inventory_findings_pages(input).flat_map do |page|
        page.findings || ::Array(InventoryFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inventory_findings_each_item, ListInventoryFindingsRequest, ::Iterator(InventoryFinding))

    def list_inventory_related_resources_pages(input : ListInventoryRelatedResourcesRequest) : ::Iterator(ListInventoryRelatedResourcesResponse)
      Paginators::ListInventoryRelatedResources.new(self, input)
    end

    define_kwargs_overload(:list_inventory_related_resources_pages, ListInventoryRelatedResourcesRequest, ::Iterator(ListInventoryRelatedResourcesResponse))

    def list_inventory_related_resources_each_item(input : ListInventoryRelatedResourcesRequest) : ::Iterator(InventoryRelatedResource)
      list_inventory_related_resources_pages(input).flat_map do |page|
        page.related_resources || ::Array(InventoryRelatedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inventory_related_resources_each_item, ListInventoryRelatedResourcesRequest, ::Iterator(InventoryRelatedResource))

    def list_inventory_usages_pages(input : ListInventoryUsagesRequest) : ::Iterator(ListInventoryUsagesResponse)
      Paginators::ListInventoryUsages.new(self, input)
    end

    define_kwargs_overload(:list_inventory_usages_pages, ListInventoryUsagesRequest, ::Iterator(ListInventoryUsagesResponse))

    def list_inventory_usages_each_item(input : ListInventoryUsagesRequest) : ::Iterator(InventoryUsage)
      list_inventory_usages_pages(input).flat_map do |page|
        page.usages || ::Array(InventoryUsage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inventory_usages_each_item, ListInventoryUsagesRequest, ::Iterator(InventoryUsage))

    def search_certificates_pages(input : SearchCertificatesRequest) : ::Iterator(SearchCertificatesResponse)
      Paginators::SearchCertificates.new(self, input)
    end

    define_kwargs_overload(:search_certificates_pages, SearchCertificatesRequest, ::Iterator(SearchCertificatesResponse))

    def search_certificates_each_item(input : SearchCertificatesRequest) : ::Iterator(CertificateSearchResult)
      search_certificates_pages(input).flat_map do |page|
        page.results || ::Array(CertificateSearchResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_certificates_each_item, SearchCertificatesRequest, ::Iterator(CertificateSearchResult))

    def search_inventory_pages(input : SearchInventoryRequest) : ::Iterator(SearchInventoryResponse)
      Paginators::SearchInventory.new(self, input)
    end

    define_kwargs_overload(:search_inventory_pages, SearchInventoryRequest, ::Iterator(SearchInventoryResponse))

    def search_inventory_each_item(input : SearchInventoryRequest) : ::Iterator(InventoryCertificate)
      search_inventory_pages(input).flat_map do |page|
        page.certificates || ::Array(InventoryCertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_inventory_each_item, SearchInventoryRequest, ::Iterator(InventoryCertificate))

    # Wait until an ACME domain validation reaches a terminal validation
    # state.
    def wait_until_acme_domain_validation_validated(input : DescribeAcmeDomainValidationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAcmeDomainValidationResponse
      AWS::Waiters.poll(
        waiter_name: "AcmeDomainValidationValidated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 300.seconds,
      ) do
        __output : DescribeAcmeDomainValidationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_acme_domain_validation(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_domain_validation).try(&.status).try { |__v| __v.to_s == "VALID" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_domain_validation).try(&.status).try { |__v| __v.to_s == "INVALID" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_domain_validation).try(&.status).try { |__v| __v.to_s == "VALIDATING" }))))
          __matched_state = "retry"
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
      end.as(DescribeAcmeDomainValidationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_acme_domain_validation_validated, DescribeAcmeDomainValidationRequest, DescribeAcmeDomainValidationResponse)

    # Wait until an ACME domain validation has been deleted.
    def wait_until_acme_domain_validation_deleted(input : DescribeAcmeDomainValidationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "AcmeDomainValidationDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 300.seconds,
      ) do
        __output : DescribeAcmeDomainValidationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_acme_domain_validation(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_domain_validation).try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_acme_domain_validation_deleted, DescribeAcmeDomainValidationRequest, ::Nil)

    # Wait until an ACME endpoint has finished provisioning and is ACTIVE.
    def wait_until_acme_endpoint_active(input : DescribeAcmeEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAcmeEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "AcmeEndpointActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 300.seconds,
      ) do
        __output : DescribeAcmeEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_acme_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_endpoint).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_endpoint).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_endpoint).try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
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
      end.as(DescribeAcmeEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_acme_endpoint_active, DescribeAcmeEndpointRequest, DescribeAcmeEndpointResponse)

    # Wait until an ACME endpoint has been deleted.
    def wait_until_acme_endpoint_deleted(input : DescribeAcmeEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "AcmeEndpointDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 300.seconds,
      ) do
        __output : DescribeAcmeEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_acme_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.acme_endpoint).try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_acme_endpoint_deleted, DescribeAcmeEndpointRequest, ::Nil)

    def wait_until_certificate_validated(input : DescribeCertificateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeCertificateResponse
      AWS::Waiters.poll(
        waiter_name: "CertificateValidated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 60.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeCertificateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_certificate(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.certificate).try(&.domain_validation_options).try(&.map { |__el| __el.try(&.validation_status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.certificate).try(&.domain_validation_options).try(&.map { |__el| __el.try(&.validation_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "PENDING_VALIDATION" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.certificate).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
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
      end.as(DescribeCertificateResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_certificate_validated, DescribeCertificateRequest, DescribeCertificateResponse)
    OPERATIONS = {
      {name: :add_tags_to_certificate, input: AddTagsToCertificateRequest, output: Nil, kind: :request},
      {name: :create_acme_domain_validation, input: CreateAcmeDomainValidationRequest, output: CreateAcmeDomainValidationResponse, kind: :request},
      {name: :create_acme_endpoint, input: CreateAcmeEndpointRequest, output: CreateAcmeEndpointResponse, kind: :request},
      {name: :create_acme_external_account_binding, input: CreateAcmeExternalAccountBindingRequest, output: CreateAcmeExternalAccountBindingResponse, kind: :request},
      {name: :delete_acme_domain_validation, input: DeleteAcmeDomainValidationRequest, output: Nil, kind: :request},
      {name: :delete_acme_endpoint, input: DeleteAcmeEndpointRequest, output: Nil, kind: :request},
      {name: :delete_acme_external_account_binding, input: DeleteAcmeExternalAccountBindingRequest, output: Nil, kind: :request},
      {name: :delete_certificate, input: DeleteCertificateRequest, output: Nil, kind: :request},
      {name: :delete_member_certificate, input: DeleteMemberCertificateRequest, output: DeleteMemberCertificateResponse, kind: :request},
      {name: :delete_member_certificate_authority, input: DeleteMemberCertificateAuthorityRequest, output: DeleteMemberCertificateAuthorityResponse, kind: :request},
      {name: :describe_acme_account, input: DescribeAcmeAccountRequest, output: DescribeAcmeAccountResponse, kind: :request},
      {name: :describe_acme_domain_validation, input: DescribeAcmeDomainValidationRequest, output: DescribeAcmeDomainValidationResponse, kind: :request},
      {name: :describe_acme_endpoint, input: DescribeAcmeEndpointRequest, output: DescribeAcmeEndpointResponse, kind: :request},
      {name: :describe_acme_external_account_binding, input: DescribeAcmeExternalAccountBindingRequest, output: DescribeAcmeExternalAccountBindingResponse, kind: :request},
      {name: :describe_certificate, input: DescribeCertificateRequest, output: DescribeCertificateResponse, kind: :request},
      {name: :export_certificate, input: ExportCertificateRequest, output: ExportCertificateResponse, kind: :request},
      {name: :get_account_configuration, input: ::Nil, output: GetAccountConfigurationResponse, kind: :unit_input},
      {name: :get_acme_external_account_binding_credentials, input: GetAcmeExternalAccountBindingCredentialsRequest, output: GetAcmeExternalAccountBindingCredentialsResponse, kind: :request},
      {name: :get_certificate, input: GetCertificateRequest, output: GetCertificateResponse, kind: :request},
      {name: :get_inventory_configuration, input: GetInventoryConfigurationRequest, output: GetInventoryConfigurationResponse, kind: :request},
      {name: :get_inventory_insights, input: GetInventoryInsightsRequest, output: GetInventoryInsightsResponse, kind: :request},
      {name: :import_certificate, input: ImportCertificateRequest, output: ImportCertificateResponse, kind: :request},
      {name: :list_acme_accounts, input: ListAcmeAccountsRequest, output: ListAcmeAccountsResponse, kind: :request},
      {name: :list_acme_domain_validations, input: ListAcmeDomainValidationsRequest, output: ListAcmeDomainValidationsResponse, kind: :request},
      {name: :list_acme_endpoints, input: ListAcmeEndpointsRequest, output: ListAcmeEndpointsResponse, kind: :request},
      {name: :list_acme_external_account_bindings, input: ListAcmeExternalAccountBindingsRequest, output: ListAcmeExternalAccountBindingsResponse, kind: :request},
      {name: :list_certificate_domain_validations, input: ListCertificateDomainValidationsRequest, output: ListCertificateDomainValidationsResponse, kind: :request},
      {name: :list_certificates, input: ListCertificatesRequest, output: ListCertificatesResponse, kind: :request},
      {name: :list_inventory_findings, input: ListInventoryFindingsRequest, output: ListInventoryFindingsResponse, kind: :request},
      {name: :list_inventory_related_resources, input: ListInventoryRelatedResourcesRequest, output: ListInventoryRelatedResourcesResponse, kind: :request},
      {name: :list_inventory_usages, input: ListInventoryUsagesRequest, output: ListInventoryUsagesResponse, kind: :request},
      {name: :list_tags_for_certificate, input: ListTagsForCertificateRequest, output: ListTagsForCertificateResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_account_configuration, input: PutAccountConfigurationRequest, output: Nil, kind: :request},
      {name: :put_inventory_configuration, input: PutInventoryConfigurationRequest, output: PutInventoryConfigurationResponse, kind: :request},
      {name: :remove_tags_from_certificate, input: RemoveTagsFromCertificateRequest, output: Nil, kind: :request},
      {name: :renew_certificate, input: RenewCertificateRequest, output: Nil, kind: :request},
      {name: :renew_member_certificate, input: RenewMemberCertificateRequest, output: RenewMemberCertificateResponse, kind: :request},
      {name: :request_certificate, input: RequestCertificateRequest, output: RequestCertificateResponse, kind: :request},
      {name: :resend_validation_email, input: ResendValidationEmailRequest, output: Nil, kind: :request},
      {name: :restore_member_certificate_authority, input: RestoreMemberCertificateAuthorityRequest, output: RestoreMemberCertificateAuthorityResponse, kind: :request},
      {name: :revoke_acme_account, input: RevokeAcmeAccountRequest, output: Nil, kind: :request},
      {name: :revoke_acme_external_account_binding, input: RevokeAcmeExternalAccountBindingRequest, output: Nil, kind: :request},
      {name: :revoke_certificate, input: RevokeCertificateRequest, output: RevokeCertificateResponse, kind: :request},
      {name: :revoke_member_certificate, input: RevokeMemberCertificateRequest, output: RevokeMemberCertificateResponse, kind: :request},
      {name: :revoke_member_issued_certificate, input: RevokeMemberIssuedCertificateRequest, output: RevokeMemberIssuedCertificateResponse, kind: :request},
      {name: :search_certificates, input: SearchCertificatesRequest, output: SearchCertificatesResponse, kind: :request},
      {name: :search_inventory, input: SearchInventoryRequest, output: SearchInventoryResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_acme_domain_validation, input: UpdateAcmeDomainValidationRequest, output: Nil, kind: :request},
      {name: :update_acme_endpoint, input: UpdateAcmeEndpointRequest, output: Nil, kind: :request},
      {name: :update_certificate_options, input: UpdateCertificateOptionsRequest, output: Nil, kind: :request},
      {name: :update_member_certificate_authority, input: UpdateMemberCertificateAuthorityRequest, output: UpdateMemberCertificateAuthorityResponse, kind: :request},
      {name: :update_member_certificate_options, input: UpdateMemberCertificateOptionsRequest, output: UpdateMemberCertificateOptionsResponse, kind: :request},
    }
  end
end
