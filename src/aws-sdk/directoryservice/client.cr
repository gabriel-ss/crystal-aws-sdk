require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::DirectoryService
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("DirectoryService_20150416", "ds", config, sdk_id: "Directory Service")
    end

    # Accepts a directory sharing request that was sent from the directory
    # owner account.
    cbor_operation accept_shared_directory, "AcceptSharedDirectory", ::AWS::DirectoryService::AcceptSharedDirectoryRequest, ::AWS::DirectoryService::AcceptSharedDirectoryResponse,
      errors: [ClientException, DirectoryAlreadySharedException, EntityDoesNotExistException, InvalidParameterException, ServiceException],
      traits: {response_contains_sensitive: true}

    # If the DNS server for your self-managed domain uses a publicly
    # addressable IP address, you must add a CIDR address block to correctly
    # route traffic to and from your Microsoft AD on Amazon Web Services.
    # *AddIpRoutes* adds this address block. You can also use *AddIpRoutes*
    # to facilitate routing traffic that uses public IP ranges from your
    # Microsoft AD on Amazon Web Services to a peer VPC.
    #
    # Before you call *AddIpRoutes*, ensure that all of the required
    # permissions have been explicitly granted through a policy. For details
    # about what permissions are required to run the *AddIpRoutes*
    # operation, see [Directory Service API Permissions: Actions, Resources,
    # and Conditions
    # Reference](http://docs.aws.amazon.com/directoryservice/latest/admin-guide/UsingWithDS_IAM_ResourcePermissions.html).
    cbor_operation add_ip_routes, "AddIpRoutes", ::AWS::DirectoryService::AddIpRoutesRequest, ::AWS::DirectoryService::AddIpRoutesResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityAlreadyExistsException, EntityDoesNotExistException, InvalidParameterException, IpRouteLimitExceededException, ServiceException]

    # Adds two domain controllers in the specified Region for the specified
    # directory.
    cbor_operation add_region, "AddRegion", ::AWS::DirectoryService::AddRegionRequest, ::AWS::DirectoryService::AddRegionResponse,
      errors: [AccessDeniedException, ClientException, DirectoryAlreadyInRegionException, DirectoryDoesNotExistException, DirectoryUnavailableException, EntityDoesNotExistException, InvalidParameterException, RegionLimitExceededException, ServiceException, UnsupportedOperationException]

    # Adds or overwrites one or more tags for the specified directory. Each
    # directory can have a maximum of 50 tags. Each tag consists of a key
    # and optional value. Tag keys must be unique to each resource.
    cbor_operation add_tags_to_resource, "AddTagsToResource", ::AWS::DirectoryService::AddTagsToResourceRequest, ::AWS::DirectoryService::AddTagsToResourceResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException, TagLimitExceededException]

    # Cancels an in-progress schema extension to a Microsoft AD directory.
    # Once a schema extension has started replicating to all domain
    # controllers, the task can no longer be canceled. A schema extension
    # can be canceled during any of the following states; `Initializing`,
    # `CreatingSnapshot`, and `UpdatingSchema`.
    cbor_operation cancel_schema_extension, "CancelSchemaExtension", ::AWS::DirectoryService::CancelSchemaExtensionRequest, ::AWS::DirectoryService::CancelSchemaExtensionResponse,
      errors: [ClientException, EntityDoesNotExistException, ServiceException]

    # Creates an AD Connector to connect to a self-managed directory.
    #
    # Before you call `ConnectDirectory`, ensure that all of the required
    # permissions have been explicitly granted through a policy. For details
    # about what permissions are required to run the `ConnectDirectory`
    # operation, see [Directory Service API Permissions: Actions, Resources,
    # and Conditions
    # Reference](http://docs.aws.amazon.com/directoryservice/latest/admin-guide/UsingWithDS_IAM_ResourcePermissions.html).
    cbor_operation connect_directory, "ConnectDirectory", ::AWS::DirectoryService::ConnectDirectoryRequest, ::AWS::DirectoryService::ConnectDirectoryResponse,
      errors: [ClientException, DirectoryLimitExceededException, InvalidParameterException, ServiceException]

    # Creates an alias for a directory and assigns the alias to the
    # directory. The alias is used to construct the access URL for the
    # directory, such as `http://.awsapps.com`.
    #
    # **Important:**
    #
    # After an alias has been created, it cannot be deleted or reused, so
    # this operation should only be used when absolutely necessary.
    cbor_operation create_alias, "CreateAlias", ::AWS::DirectoryService::CreateAliasRequest, ::AWS::DirectoryService::CreateAliasResponse,
      errors: [ClientException, EntityAlreadyExistsException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Creates an Active Directory computer object in the specified
    # directory.
    cbor_operation create_computer, "CreateComputer", ::AWS::DirectoryService::CreateComputerRequest, ::AWS::DirectoryService::CreateComputerResponse,
      errors: [AuthenticationFailedException, ClientException, DirectoryUnavailableException, EntityAlreadyExistsException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Creates a conditional forwarder associated with your Amazon Web
    # Services directory. Conditional forwarders are required in order to
    # set up a trust relationship with another domain. The conditional
    # forwarder points to the trusted domain.
    cbor_operation create_conditional_forwarder, "CreateConditionalForwarder", ::AWS::DirectoryService::CreateConditionalForwarderRequest, ::AWS::DirectoryService::CreateConditionalForwarderResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityAlreadyExistsException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Creates a Simple AD directory. For more information, see [Simple
    # Active
    # Directory](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/directory_simple_ad.html)
    # in the *Directory Service Admin Guide*.
    #
    # Before you call `CreateDirectory`, ensure that all of the required
    # permissions have been explicitly granted through a policy. For details
    # about what permissions are required to run the `CreateDirectory`
    # operation, see [Directory Service API Permissions: Actions, Resources,
    # and Conditions
    # Reference](http://docs.aws.amazon.com/directoryservice/latest/admin-guide/UsingWithDS_IAM_ResourcePermissions.html).
    cbor_operation create_directory, "CreateDirectory", ::AWS::DirectoryService::CreateDirectoryRequest, ::AWS::DirectoryService::CreateDirectoryResponse,
      errors: [ClientException, DirectoryLimitExceededException, InvalidParameterException, ServiceException]

    # Creates a hybrid directory that connects your self-managed Active
    # Directory (AD) infrastructure and Amazon Web Services.
    #
    # You must have a successful directory assessment using
    # StartADAssessment to validate your environment compatibility before
    # you use this operation.
    #
    # Updates are applied asynchronously. Use DescribeDirectories to monitor
    # the progress of directory creation.
    cbor_operation create_hybrid_ad, "CreateHybridAD", ::AWS::DirectoryService::CreateHybridADRequest, ::AWS::DirectoryService::CreateHybridADResponse,
      errors: [ADAssessmentLimitExceededException, ClientException, DirectoryLimitExceededException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Creates a subscription to forward real-time Directory Service domain
    # controller security logs to the specified Amazon CloudWatch log group
    # in your Amazon Web Services account.
    cbor_operation create_log_subscription, "CreateLogSubscription", ::AWS::DirectoryService::CreateLogSubscriptionRequest, ::AWS::DirectoryService::CreateLogSubscriptionResponse,
      errors: [ClientException, EntityAlreadyExistsException, EntityDoesNotExistException, InsufficientPermissionsException, ServiceException, UnsupportedOperationException]

    # Creates a Microsoft AD directory in the Amazon Web Services Cloud. For
    # more information, see [Managed Microsoft
    # AD](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/directory_microsoft_ad.html)
    # in the *Directory Service Admin Guide*.
    #
    # Before you call *CreateMicrosoftAD*, ensure that all of the required
    # permissions have been explicitly granted through a policy. For details
    # about what permissions are required to run the *CreateMicrosoftAD*
    # operation, see [Directory Service API Permissions: Actions, Resources,
    # and Conditions
    # Reference](http://docs.aws.amazon.com/directoryservice/latest/admin-guide/UsingWithDS_IAM_ResourcePermissions.html).
    cbor_operation create_microsoft_ad, "CreateMicrosoftAD", ::AWS::DirectoryService::CreateMicrosoftADRequest, ::AWS::DirectoryService::CreateMicrosoftADResponse,
      errors: [ClientException, DirectoryLimitExceededException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Creates a snapshot of a Simple AD or Microsoft AD directory in the
    # Amazon Web Services cloud.
    #
    # **Note:**
    #
    # You cannot take snapshots of AD Connector directories.
    cbor_operation create_snapshot, "CreateSnapshot", ::AWS::DirectoryService::CreateSnapshotRequest, ::AWS::DirectoryService::CreateSnapshotResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException, SnapshotLimitExceededException]

    # Directory Service for Microsoft Active Directory allows you to
    # configure trust relationships. For example, you can establish a trust
    # between your Managed Microsoft AD directory, and your existing
    # self-managed Microsoft Active Directory. This would allow you to
    # provide users and groups access to resources in either domain, with a
    # single set of credentials.
    #
    # This action initiates the creation of the Amazon Web Services side of
    # a trust relationship between an Managed Microsoft AD directory and an
    # external domain. You can create either a forest trust or an external
    # trust.
    cbor_operation create_trust, "CreateTrust", ::AWS::DirectoryService::CreateTrustRequest, ::AWS::DirectoryService::CreateTrustResponse,
      errors: [ClientException, EntityAlreadyExistsException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Deletes a directory assessment and all associated data. This operation
    # permanently removes the assessment results, validation reports, and
    # configuration information.
    #
    # You cannot delete system-initiated assessments. You can delete
    # customer-created assessments even if they are in progress.
    cbor_operation delete_ad_assessment, "DeleteADAssessment", ::AWS::DirectoryService::DeleteADAssessmentRequest, ::AWS::DirectoryService::DeleteADAssessmentResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Deletes a conditional forwarder that has been set up for your Amazon
    # Web Services directory.
    cbor_operation delete_conditional_forwarder, "DeleteConditionalForwarder", ::AWS::DirectoryService::DeleteConditionalForwarderRequest, ::AWS::DirectoryService::DeleteConditionalForwarderResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Deletes an Directory Service directory.
    #
    # Before you call `DeleteDirectory`, ensure that all of the required
    # permissions have been explicitly granted through a policy. For details
    # about what permissions are required to run the `DeleteDirectory`
    # operation, see [Directory Service API Permissions: Actions, Resources,
    # and Conditions
    # Reference](http://docs.aws.amazon.com/directoryservice/latest/admin-guide/UsingWithDS_IAM_ResourcePermissions.html).
    cbor_operation delete_directory, "DeleteDirectory", ::AWS::DirectoryService::DeleteDirectoryRequest, ::AWS::DirectoryService::DeleteDirectoryResponse,
      errors: [ClientException, EntityDoesNotExistException, ServiceException]

    # Deletes the specified log subscription.
    cbor_operation delete_log_subscription, "DeleteLogSubscription", ::AWS::DirectoryService::DeleteLogSubscriptionRequest, ::AWS::DirectoryService::DeleteLogSubscriptionResponse,
      errors: [ClientException, EntityDoesNotExistException, ServiceException, UnsupportedOperationException]

    # Deletes a directory snapshot.
    cbor_operation delete_snapshot, "DeleteSnapshot", ::AWS::DirectoryService::DeleteSnapshotRequest, ::AWS::DirectoryService::DeleteSnapshotResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Deletes an existing trust relationship between your Managed Microsoft
    # AD directory and an external domain.
    cbor_operation delete_trust, "DeleteTrust", ::AWS::DirectoryService::DeleteTrustRequest, ::AWS::DirectoryService::DeleteTrustResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Deletes from the system the certificate that was registered for secure
    # LDAP or client certificate authentication.
    cbor_operation deregister_certificate, "DeregisterCertificate", ::AWS::DirectoryService::DeregisterCertificateRequest, ::AWS::DirectoryService::DeregisterCertificateResponse,
      errors: [CertificateDoesNotExistException, CertificateInUseException, ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Removes the specified directory as a publisher to the specified Amazon
    # SNS topic.
    cbor_operation deregister_event_topic, "DeregisterEventTopic", ::AWS::DirectoryService::DeregisterEventTopicRequest, ::AWS::DirectoryService::DeregisterEventTopicResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Retrieves detailed information about a directory assessment, including
    # its current status, validation results, and configuration details. Use
    # this operation to monitor assessment progress and review results.
    cbor_operation describe_ad_assessment, "DescribeADAssessment", ::AWS::DirectoryService::DescribeADAssessmentRequest, ::AWS::DirectoryService::DescribeADAssessmentResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Retrieves detailed information about the certificate authority (CA)
    # enrollment policy for the specified directory. This policy determines
    # how client certificates are automatically enrolled and managed through
    # Amazon Web Services Private Certificate Authority.
    cbor_operation describe_ca_enrollment_policy, "DescribeCAEnrollmentPolicy", ::AWS::DirectoryService::DescribeCAEnrollmentPolicyRequest, ::AWS::DirectoryService::DescribeCAEnrollmentPolicyResponse,
      errors: [ClientException, DirectoryDoesNotExistException, ServiceException, UnsupportedOperationException]

    # Displays information about the certificate registered for secure LDAP
    # or client certificate authentication.
    cbor_operation describe_certificate, "DescribeCertificate", ::AWS::DirectoryService::DescribeCertificateRequest, ::AWS::DirectoryService::DescribeCertificateResponse,
      errors: [CertificateDoesNotExistException, ClientException, DirectoryDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Retrieves information about the type of client authentication for the
    # specified directory, if the type is specified. If no type is
    # specified, information about all client authentication types that are
    # supported for the specified directory is retrieved. Currently, only
    # `SmartCard` is supported.
    cbor_operation describe_client_authentication_settings, "DescribeClientAuthenticationSettings", ::AWS::DirectoryService::DescribeClientAuthenticationSettingsRequest, ::AWS::DirectoryService::DescribeClientAuthenticationSettingsResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Obtains information about the conditional forwarders for this account.
    #
    # If no input parameters are provided for RemoteDomainNames, this
    # request describes all conditional forwarders for the specified
    # directory ID.
    cbor_operation describe_conditional_forwarders, "DescribeConditionalForwarders", ::AWS::DirectoryService::DescribeConditionalForwardersRequest, ::AWS::DirectoryService::DescribeConditionalForwardersResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Obtains information about the directories that belong to this account.
    #
    # You can retrieve information about specific directories by passing the
    # directory identifiers in the `DirectoryIds` parameter. Otherwise, all
    # directories that belong to the current account are returned.
    #
    # This operation supports pagination with the use of the `NextToken`
    # request and response parameters. If more results are available, the
    # `DescribeDirectoriesResult.NextToken` member contains a token that you
    # pass in the next call to DescribeDirectories to retrieve the next set
    # of items.
    #
    # You can also specify a maximum number of return results with the
    # `Limit` parameter.
    cbor_operation describe_directories, "DescribeDirectories", ::AWS::DirectoryService::DescribeDirectoriesRequest, ::AWS::DirectoryService::DescribeDirectoriesResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException],
      traits: {response_contains_sensitive: true}

    # Obtains status of directory data access enablement through the
    # Directory Service Data API for the specified directory.
    cbor_operation describe_directory_data_access, "DescribeDirectoryDataAccess", ::AWS::DirectoryService::DescribeDirectoryDataAccessRequest, ::AWS::DirectoryService::DescribeDirectoryDataAccessResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, ServiceException, UnsupportedOperationException]

    # Provides information about any domain controllers in your directory.
    cbor_operation describe_domain_controllers, "DescribeDomainControllers", ::AWS::DirectoryService::DescribeDomainControllersRequest, ::AWS::DirectoryService::DescribeDomainControllersResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Obtains information about which Amazon SNS topics receive status
    # messages from the specified directory.
    #
    # If no input parameters are provided, such as DirectoryId or TopicName,
    # this request describes all of the associations in the account.
    cbor_operation describe_event_topics, "DescribeEventTopics", ::AWS::DirectoryService::DescribeEventTopicsRequest, ::AWS::DirectoryService::DescribeEventTopicsResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Retrieves information about update activities for a hybrid directory.
    # This operation provides details about configuration changes,
    # administrator account updates, and self-managed instance settings (IDs
    # and DNS IPs).
    cbor_operation describe_hybrid_ad_update, "DescribeHybridADUpdate", ::AWS::DirectoryService::DescribeHybridADUpdateRequest, ::AWS::DirectoryService::DescribeHybridADUpdateResponse,
      errors: [ClientException, DirectoryDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Describes the status of LDAP security for the specified directory.
    cbor_operation describe_ldaps_settings, "DescribeLDAPSSettings", ::AWS::DirectoryService::DescribeLDAPSSettingsRequest, ::AWS::DirectoryService::DescribeLDAPSSettingsResponse,
      errors: [ClientException, DirectoryDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Provides information about the Regions that are configured for
    # multi-Region replication.
    cbor_operation describe_regions, "DescribeRegions", ::AWS::DirectoryService::DescribeRegionsRequest, ::AWS::DirectoryService::DescribeRegionsResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Retrieves information about the configurable settings for the
    # specified directory.
    cbor_operation describe_settings, "DescribeSettings", ::AWS::DirectoryService::DescribeSettingsRequest, ::AWS::DirectoryService::DescribeSettingsResponse,
      errors: [ClientException, DirectoryDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Returns the shared directories in your account.
    cbor_operation describe_shared_directories, "DescribeSharedDirectories", ::AWS::DirectoryService::DescribeSharedDirectoriesRequest, ::AWS::DirectoryService::DescribeSharedDirectoriesResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException],
      traits: {response_contains_sensitive: true}

    # Obtains information about the directory snapshots that belong to this
    # account.
    #
    # This operation supports pagination with the use of the *NextToken*
    # request and response parameters. If more results are available, the
    # *DescribeSnapshots.NextToken* member contains a token that you pass in
    # the next call to DescribeSnapshots to retrieve the next set of items.
    #
    # You can also specify a maximum number of return results with the
    # *Limit* parameter.
    cbor_operation describe_snapshots, "DescribeSnapshots", ::AWS::DirectoryService::DescribeSnapshotsRequest, ::AWS::DirectoryService::DescribeSnapshotsResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException]

    # Obtains information about the trust relationships for this account.
    #
    # If no input parameters are provided, such as DirectoryId or TrustIds,
    # this request describes all the trust relationships belonging to the
    # account.
    cbor_operation describe_trusts, "DescribeTrusts", ::AWS::DirectoryService::DescribeTrustsRequest, ::AWS::DirectoryService::DescribeTrustsResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Describes the updates of a directory for a particular update type.
    cbor_operation describe_update_directory, "DescribeUpdateDirectory", ::AWS::DirectoryService::DescribeUpdateDirectoryRequest, ::AWS::DirectoryService::DescribeUpdateDirectoryResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException]

    # Disables the certificate authority (CA) enrollment policy for the
    # specified directory. This stops automatic certificate enrollment and
    # management for domain-joined clients, but does not affect existing
    # certificates.
    #
    # **Important:**
    #
    # Disabling the CA enrollment policy prevents new certificates from
    # being automatically enrolled, but existing certificates remain valid
    # and functional until they expire.
    cbor_operation disable_ca_enrollment_policy, "DisableCAEnrollmentPolicy", ::AWS::DirectoryService::DisableCAEnrollmentPolicyRequest, ::AWS::DirectoryService::DisableCAEnrollmentPolicyResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, DisableAlreadyInProgressException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Disables alternative client authentication methods for the specified
    # directory.
    cbor_operation disable_client_authentication, "DisableClientAuthentication", ::AWS::DirectoryService::DisableClientAuthenticationRequest, ::AWS::DirectoryService::DisableClientAuthenticationResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, InvalidClientAuthStatusException, ServiceException, UnsupportedOperationException]

    # Deactivates access to directory data via the Directory Service Data
    # API for the specified directory. For more information, see [Directory
    # Service Data API
    # Reference](https://docs.aws.amazon.com/directoryservicedata/latest/DirectoryServiceDataAPIReference/Welcome.html).
    cbor_operation disable_directory_data_access, "DisableDirectoryDataAccess", ::AWS::DirectoryService::DisableDirectoryDataAccessRequest, ::AWS::DirectoryService::DisableDirectoryDataAccessResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, DirectoryInDesiredStateException, DirectoryUnavailableException, ServiceException, UnsupportedOperationException]

    # Deactivates LDAP secure calls for the specified directory.
    cbor_operation disable_ldaps, "DisableLDAPS", ::AWS::DirectoryService::DisableLDAPSRequest, ::AWS::DirectoryService::DisableLDAPSResponse,
      errors: [ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, InvalidLDAPSStatusException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Disables multi-factor authentication (MFA) with the Remote
    # Authentication Dial In User Service (RADIUS) server for an AD
    # Connector or Microsoft AD directory.
    cbor_operation disable_radius, "DisableRadius", ::AWS::DirectoryService::DisableRadiusRequest, ::AWS::DirectoryService::DisableRadiusResponse,
      errors: [ClientException, EntityDoesNotExistException, ServiceException]

    # Disables single-sign on for a directory.
    cbor_operation disable_sso, "DisableSso", ::AWS::DirectoryService::DisableSsoRequest, ::AWS::DirectoryService::DisableSsoResponse,
      errors: [AuthenticationFailedException, ClientException, EntityDoesNotExistException, InsufficientPermissionsException, ServiceException]

    # Enables certificate authority (CA) enrollment policy for the specified
    # directory. This allows domain-joined clients to automatically request
    # and receive certificates from the specified Amazon Web Services
    # Private Certificate Authority.
    #
    # **Note:**
    #
    # Before enabling CA enrollment, ensure that the PCA connector is
    # properly configured and accessible from the directory. The connector
    # must be in an active state and have the necessary permissions.
    cbor_operation enable_ca_enrollment_policy, "EnableCAEnrollmentPolicy", ::AWS::DirectoryService::EnableCAEnrollmentPolicyRequest, ::AWS::DirectoryService::EnableCAEnrollmentPolicyResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, EnableAlreadyInProgressException, EntityAlreadyExistsException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Enables alternative client authentication methods for the specified
    # directory.
    cbor_operation enable_client_authentication, "EnableClientAuthentication", ::AWS::DirectoryService::EnableClientAuthenticationRequest, ::AWS::DirectoryService::EnableClientAuthenticationResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, InvalidClientAuthStatusException, NoAvailableCertificateException, ServiceException, UnsupportedOperationException]

    # Enables access to directory data via the Directory Service Data API
    # for the specified directory. For more information, see [Directory
    # Service Data API
    # Reference](https://docs.aws.amazon.com/directoryservicedata/latest/DirectoryServiceDataAPIReference/Welcome.html).
    cbor_operation enable_directory_data_access, "EnableDirectoryDataAccess", ::AWS::DirectoryService::EnableDirectoryDataAccessRequest, ::AWS::DirectoryService::EnableDirectoryDataAccessResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, DirectoryInDesiredStateException, DirectoryUnavailableException, ServiceException, UnsupportedOperationException]

    # Activates the switch for the specific directory to always use LDAP
    # secure calls.
    cbor_operation enable_ldaps, "EnableLDAPS", ::AWS::DirectoryService::EnableLDAPSRequest, ::AWS::DirectoryService::EnableLDAPSResponse,
      errors: [ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, InvalidLDAPSStatusException, InvalidParameterException, NoAvailableCertificateException, ServiceException, UnsupportedOperationException]

    # Enables multi-factor authentication (MFA) with the Remote
    # Authentication Dial In User Service (RADIUS) server for an AD
    # Connector or Microsoft AD directory.
    cbor_operation enable_radius, "EnableRadius", ::AWS::DirectoryService::EnableRadiusRequest, ::AWS::DirectoryService::EnableRadiusResponse,
      errors: [ClientException, EntityAlreadyExistsException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Enables single sign-on for a directory. Single sign-on allows users in
    # your directory to access certain Amazon Web Services services from a
    # computer joined to the directory without having to enter their
    # credentials separately.
    cbor_operation enable_sso, "EnableSso", ::AWS::DirectoryService::EnableSsoRequest, ::AWS::DirectoryService::EnableSsoResponse,
      errors: [AuthenticationFailedException, ClientException, EntityDoesNotExistException, InsufficientPermissionsException, ServiceException]

    # Obtains directory limit information for the current Region.
    cbor_operation get_directory_limits, "GetDirectoryLimits", ::AWS::DirectoryService::GetDirectoryLimitsRequest, ::AWS::DirectoryService::GetDirectoryLimitsResponse,
      errors: [ClientException, EntityDoesNotExistException, ServiceException]

    # Obtains the manual snapshot limits for a directory.
    cbor_operation get_snapshot_limits, "GetSnapshotLimits", ::AWS::DirectoryService::GetSnapshotLimitsRequest, ::AWS::DirectoryService::GetSnapshotLimitsResponse,
      errors: [ClientException, EntityDoesNotExistException, ServiceException]

    # Retrieves a list of directory assessments for the specified directory
    # or all assessments in your account. Use this operation to monitor
    # assessment status and manage multiple assessments.
    cbor_operation list_ad_assessments, "ListADAssessments", ::AWS::DirectoryService::ListADAssessmentsRequest, ::AWS::DirectoryService::ListADAssessmentsResponse,
      errors: [ClientException, DirectoryDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # For the specified directory, lists all the certificates registered for
    # a secure LDAP or client certificate authentication.
    cbor_operation list_certificates, "ListCertificates", ::AWS::DirectoryService::ListCertificatesRequest, ::AWS::DirectoryService::ListCertificatesResponse,
      errors: [ClientException, DirectoryDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Lists the address blocks that you have added to a directory.
    cbor_operation list_ip_routes, "ListIpRoutes", ::AWS::DirectoryService::ListIpRoutesRequest, ::AWS::DirectoryService::ListIpRoutesResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException]

    # Lists the active log subscriptions for the Amazon Web Services
    # account.
    cbor_operation list_log_subscriptions, "ListLogSubscriptions", ::AWS::DirectoryService::ListLogSubscriptionsRequest, ::AWS::DirectoryService::ListLogSubscriptionsResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, ServiceException]

    # Lists all schema extensions applied to a Microsoft AD Directory.
    cbor_operation list_schema_extensions, "ListSchemaExtensions", ::AWS::DirectoryService::ListSchemaExtensionsRequest, ::AWS::DirectoryService::ListSchemaExtensionsResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, ServiceException]

    # Lists all tags on a directory.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DirectoryService::ListTagsForResourceRequest, ::AWS::DirectoryService::ListTagsForResourceResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidNextTokenException, InvalidParameterException, ServiceException]

    # Registers a certificate for a secure LDAP or client certificate
    # authentication.
    cbor_operation register_certificate, "RegisterCertificate", ::AWS::DirectoryService::RegisterCertificateRequest, ::AWS::DirectoryService::RegisterCertificateResponse,
      errors: [CertificateAlreadyExistsException, CertificateLimitExceededException, ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, InvalidCertificateException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Associates a directory with an Amazon SNS topic. This establishes the
    # directory as a publisher to the specified Amazon SNS topic. You can
    # then receive email or text (SMS) messages when the status of your
    # directory changes. You get notified if your directory goes from an
    # Active status to an Impaired or Inoperable status. You also receive a
    # notification when the directory returns to an Active status.
    cbor_operation register_event_topic, "RegisterEventTopic", ::AWS::DirectoryService::RegisterEventTopicRequest, ::AWS::DirectoryService::RegisterEventTopicResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Rejects a directory sharing request that was sent from the directory
    # owner account.
    cbor_operation reject_shared_directory, "RejectSharedDirectory", ::AWS::DirectoryService::RejectSharedDirectoryRequest, ::AWS::DirectoryService::RejectSharedDirectoryResponse,
      errors: [ClientException, DirectoryAlreadySharedException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Removes IP address blocks from a directory.
    cbor_operation remove_ip_routes, "RemoveIpRoutes", ::AWS::DirectoryService::RemoveIpRoutesRequest, ::AWS::DirectoryService::RemoveIpRoutesResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Stops all replication and removes the domain controllers from the
    # specified Region. You cannot remove the primary Region with this
    # operation. Instead, use the `DeleteDirectory` API.
    cbor_operation remove_region, "RemoveRegion", ::AWS::DirectoryService::RemoveRegionRequest, ::AWS::DirectoryService::RemoveRegionResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, ServiceException, UnsupportedOperationException]

    # Removes tags from a directory.
    cbor_operation remove_tags_from_resource, "RemoveTagsFromResource", ::AWS::DirectoryService::RemoveTagsFromResourceRequest, ::AWS::DirectoryService::RemoveTagsFromResourceResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Resets the password for any user in your Managed Microsoft AD or
    # Simple AD directory. Disabled users will become enabled and can be
    # authenticated following the API call.
    #
    # You can reset the password for any user in your directory with the
    # following exceptions:
    #
    # - For Simple AD, you cannot reset the password for any user that is a
    #   member of either the **Domain Admins** or **Enterprise Admins**
    #   group except for the administrator user.
    # - For Managed Microsoft AD, you can only reset the password for a user
    #   that is in an OU based off of the NetBIOS name that you typed when
    #   you created your directory. For example, you cannot reset the
    #   password for a user in the **Amazon Web Services Reserved** OU. For
    #   more information about the OU structure for an Managed Microsoft AD
    #   directory, see [What Gets
    #   Created](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ms_ad_getting_started_what_gets_created.html)
    #   in the *Directory Service Administration Guide*.
    cbor_operation reset_user_password, "ResetUserPassword", ::AWS::DirectoryService::ResetUserPasswordRequest, ::AWS::DirectoryService::ResetUserPasswordResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityDoesNotExistException, InvalidPasswordException, ServiceException, UnsupportedOperationException, UserDoesNotExistException]

    # Restores a directory using an existing directory snapshot.
    #
    # When you restore a directory from a snapshot, any changes made to the
    # directory after the snapshot date are overwritten.
    #
    # This action returns as soon as the restore operation is initiated. You
    # can monitor the progress of the restore operation by calling the
    # DescribeDirectories operation with the directory identifier. When the
    # **DirectoryDescription.Stage** value changes to `Active`, the restore
    # operation is complete.
    cbor_operation restore_from_snapshot, "RestoreFromSnapshot", ::AWS::DirectoryService::RestoreFromSnapshotRequest, ::AWS::DirectoryService::RestoreFromSnapshotResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Shares a specified directory (`DirectoryId`) in your Amazon Web
    # Services account (directory owner) with another Amazon Web Services
    # account (directory consumer). With this operation you can use your
    # directory from any Amazon Web Services account and from any Amazon VPC
    # within an Amazon Web Services Region.
    #
    # When you share your Managed Microsoft AD directory, Directory Service
    # creates a shared directory in the directory consumer account. This
    # shared directory contains the metadata to provide access to the
    # directory within the directory owner account. The shared directory is
    # visible in all VPCs in the directory consumer account.
    #
    # The `ShareMethod` parameter determines whether the specified directory
    # can be shared between Amazon Web Services accounts inside the same
    # Amazon Web Services organization (`ORGANIZATIONS`). It also determines
    # whether you can share the directory with any other Amazon Web Services
    # account either inside or outside of the organization (`HANDSHAKE`).
    #
    # The `ShareNotes` parameter is only used when `HANDSHAKE` is called,
    # which sends a directory sharing request to the directory consumer.
    cbor_operation share_directory, "ShareDirectory", ::AWS::DirectoryService::ShareDirectoryRequest, ::AWS::DirectoryService::ShareDirectoryResponse,
      errors: [AccessDeniedException, ClientException, DirectoryAlreadySharedException, EntityDoesNotExistException, InvalidParameterException, InvalidTargetException, OrganizationsException, ServiceException, ShareLimitExceededException, UnsupportedOperationException]

    # Initiates a directory assessment to validate your self-managed AD
    # environment for hybrid domain join. The assessment checks
    # compatibility and connectivity of the self-managed AD environment.
    #
    # A directory assessment is automatically created when you create a
    # hybrid directory. There are two types of assessments: `CUSTOMER` and
    # `SYSTEM`. Your Amazon Web Services account has a limit of 100
    # `CUSTOMER` directory assessments.
    #
    # The assessment process typically takes 30 minutes or more to complete.
    # The assessment process is asynchronous and you can monitor it with
    # `DescribeADAssessment`.
    #
    # The `InstanceIds` must have a one-to-one correspondence with
    # `CustomerDnsIps`, meaning that if the IP address for instance
    # i-10243410 is 10.24.34.100 and the IP address for instance i-10243420
    # is 10.24.34.200, then the input arrays must maintain the same order
    # relationship, either [10.24.34.100, 10.24.34.200] paired with
    # [i-10243410, i-10243420] or [10.24.34.200, 10.24.34.100] paired with
    # [i-10243420, i-10243410].
    #
    # Note: You must provide exactly one `DirectoryId` or
    # `AssessmentConfiguration`.
    cbor_operation start_ad_assessment, "StartADAssessment", ::AWS::DirectoryService::StartADAssessmentRequest, ::AWS::DirectoryService::StartADAssessmentResponse,
      errors: [ADAssessmentLimitExceededException, ClientException, DirectoryDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Applies a schema extension to a Microsoft AD directory.
    cbor_operation start_schema_extension, "StartSchemaExtension", ::AWS::DirectoryService::StartSchemaExtensionRequest, ::AWS::DirectoryService::StartSchemaExtensionResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityDoesNotExistException, InvalidParameterException, ServiceException, SnapshotLimitExceededException]

    # Stops the directory sharing between the directory owner and consumer
    # accounts.
    cbor_operation unshare_directory, "UnshareDirectory", ::AWS::DirectoryService::UnshareDirectoryRequest, ::AWS::DirectoryService::UnshareDirectoryResponse,
      errors: [ClientException, DirectoryNotSharedException, EntityDoesNotExistException, InvalidTargetException, ServiceException]

    # Updates a conditional forwarder that has been set up for your Amazon
    # Web Services directory.
    cbor_operation update_conditional_forwarder, "UpdateConditionalForwarder", ::AWS::DirectoryService::UpdateConditionalForwarderRequest, ::AWS::DirectoryService::UpdateConditionalForwarderResponse,
      errors: [ClientException, DirectoryUnavailableException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Updates directory configuration for the specified update type.
    cbor_operation update_directory_setup, "UpdateDirectorySetup", ::AWS::DirectoryService::UpdateDirectorySetupRequest, ::AWS::DirectoryService::UpdateDirectorySetupResponse,
      errors: [AccessDeniedException, ClientException, DirectoryDoesNotExistException, DirectoryInDesiredStateException, DirectoryUnavailableException, InvalidParameterException, ServiceException, SnapshotLimitExceededException, UnsupportedOperationException]

    # Updates the configuration of an existing hybrid directory. You can
    # recover hybrid directory administrator account or modify self-managed
    # instance settings.
    #
    # Updates are applied asynchronously. Use DescribeHybridADUpdate to
    # monitor the progress of configuration changes.
    #
    # The `InstanceIds` must have a one-to-one correspondence with
    # `CustomerDnsIps`, meaning that if the IP address for instance
    # i-10243410 is 10.24.34.100 and the IP address for instance i-10243420
    # is 10.24.34.200, then the input arrays must maintain the same order
    # relationship, either [10.24.34.100, 10.24.34.200] paired with
    # [i-10243410, i-10243420] or [10.24.34.200, 10.24.34.100] paired with
    # [i-10243420, i-10243410].
    #
    # **Note:**
    #
    # You must provide at least one update to
    # UpdateHybridADRequest$HybridAdministratorAccountUpdate or
    # UpdateHybridADRequest$SelfManagedInstancesSettings.
    cbor_operation update_hybrid_ad, "UpdateHybridAD", ::AWS::DirectoryService::UpdateHybridADRequest, ::AWS::DirectoryService::UpdateHybridADResponse,
      errors: [ADAssessmentLimitExceededException, ClientException, DirectoryDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Adds or removes domain controllers to or from the directory. Based on
    # the difference between current value and new value (provided through
    # this API call), domain controllers will be added or removed. It may
    # take up to 45 minutes for any new domain controllers to become fully
    # active once the requested number of domain controllers is updated.
    # During this time, you cannot make another update request.
    cbor_operation update_number_of_domain_controllers, "UpdateNumberOfDomainControllers", ::AWS::DirectoryService::UpdateNumberOfDomainControllersRequest, ::AWS::DirectoryService::UpdateNumberOfDomainControllersResponse,
      errors: [ClientException, DirectoryUnavailableException, DomainControllerLimitExceededException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    # Updates the Remote Authentication Dial In User Service (RADIUS) server
    # information for an AD Connector or Microsoft AD directory.
    cbor_operation update_radius, "UpdateRadius", ::AWS::DirectoryService::UpdateRadiusRequest, ::AWS::DirectoryService::UpdateRadiusResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Updates the configurable settings for the specified directory.
    cbor_operation update_settings, "UpdateSettings", ::AWS::DirectoryService::UpdateSettingsRequest, ::AWS::DirectoryService::UpdateSettingsResponse,
      errors: [ClientException, DirectoryDoesNotExistException, DirectoryUnavailableException, IncompatibleSettingsException, InvalidParameterException, ServiceException, UnsupportedOperationException, UnsupportedSettingsException]

    # Updates the trust that has been set up between your Managed Microsoft
    # AD directory and an self-managed Active Directory.
    cbor_operation update_trust, "UpdateTrust", ::AWS::DirectoryService::UpdateTrustRequest, ::AWS::DirectoryService::UpdateTrustResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException]

    # Directory Service for Microsoft Active Directory allows you to
    # configure and verify trust relationships.
    #
    # This action verifies a trust relationship between your Managed
    # Microsoft AD directory and an external domain.
    cbor_operation verify_trust, "VerifyTrust", ::AWS::DirectoryService::VerifyTrustRequest, ::AWS::DirectoryService::VerifyTrustResponse,
      errors: [ClientException, EntityDoesNotExistException, InvalidParameterException, ServiceException, UnsupportedOperationException]

    def describe_client_authentication_settings_pages(input : DescribeClientAuthenticationSettingsRequest) : ::Iterator(DescribeClientAuthenticationSettingsResponse)
      Paginators::DescribeClientAuthenticationSettings.new(self, input)
    end

    define_kwargs_overload(:describe_client_authentication_settings_pages, DescribeClientAuthenticationSettingsRequest, ::Iterator(DescribeClientAuthenticationSettingsResponse))

    def describe_client_authentication_settings_each_item(input : DescribeClientAuthenticationSettingsRequest) : ::Iterator(ClientAuthenticationSettingInfo)
      describe_client_authentication_settings_pages(input).flat_map do |page|
        page.client_authentication_settings_info || ::Array(ClientAuthenticationSettingInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_client_authentication_settings_each_item, DescribeClientAuthenticationSettingsRequest, ::Iterator(ClientAuthenticationSettingInfo))

    def describe_directories_pages(input : DescribeDirectoriesRequest) : ::Iterator(DescribeDirectoriesResponse)
      Paginators::DescribeDirectories.new(self, input)
    end

    define_kwargs_overload(:describe_directories_pages, DescribeDirectoriesRequest, ::Iterator(DescribeDirectoriesResponse))

    def describe_directories_each_item(input : DescribeDirectoriesRequest) : ::Iterator(DirectoryDescription)
      describe_directories_pages(input).flat_map do |page|
        page.directory_descriptions || ::Array(DirectoryDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_directories_each_item, DescribeDirectoriesRequest, ::Iterator(DirectoryDescription))

    def describe_domain_controllers_pages(input : DescribeDomainControllersRequest) : ::Iterator(DescribeDomainControllersResponse)
      Paginators::DescribeDomainControllers.new(self, input)
    end

    define_kwargs_overload(:describe_domain_controllers_pages, DescribeDomainControllersRequest, ::Iterator(DescribeDomainControllersResponse))

    def describe_domain_controllers_each_item(input : DescribeDomainControllersRequest) : ::Iterator(DomainController)
      describe_domain_controllers_pages(input).flat_map do |page|
        page.domain_controllers || ::Array(DomainController?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_domain_controllers_each_item, DescribeDomainControllersRequest, ::Iterator(DomainController))

    def describe_ldaps_settings_pages(input : DescribeLDAPSSettingsRequest) : ::Iterator(DescribeLDAPSSettingsResponse)
      Paginators::DescribeLDAPSSettings.new(self, input)
    end

    define_kwargs_overload(:describe_ldaps_settings_pages, DescribeLDAPSSettingsRequest, ::Iterator(DescribeLDAPSSettingsResponse))

    def describe_ldaps_settings_each_item(input : DescribeLDAPSSettingsRequest) : ::Iterator(LDAPSSettingInfo)
      describe_ldaps_settings_pages(input).flat_map do |page|
        page.ldaps_settings_info || ::Array(LDAPSSettingInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ldaps_settings_each_item, DescribeLDAPSSettingsRequest, ::Iterator(LDAPSSettingInfo))

    def describe_regions_pages(input : DescribeRegionsRequest) : ::Iterator(DescribeRegionsResponse)
      Paginators::DescribeRegions.new(self, input)
    end

    define_kwargs_overload(:describe_regions_pages, DescribeRegionsRequest, ::Iterator(DescribeRegionsResponse))

    def describe_regions_each_item(input : DescribeRegionsRequest) : ::Iterator(RegionDescription)
      describe_regions_pages(input).flat_map do |page|
        page.regions_description || ::Array(RegionDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_regions_each_item, DescribeRegionsRequest, ::Iterator(RegionDescription))

    def describe_shared_directories_pages(input : DescribeSharedDirectoriesRequest) : ::Iterator(DescribeSharedDirectoriesResponse)
      Paginators::DescribeSharedDirectories.new(self, input)
    end

    define_kwargs_overload(:describe_shared_directories_pages, DescribeSharedDirectoriesRequest, ::Iterator(DescribeSharedDirectoriesResponse))

    def describe_shared_directories_each_item(input : DescribeSharedDirectoriesRequest) : ::Iterator(SharedDirectory)
      describe_shared_directories_pages(input).flat_map do |page|
        page.shared_directories || ::Array(SharedDirectory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_shared_directories_each_item, DescribeSharedDirectoriesRequest, ::Iterator(SharedDirectory))

    def describe_snapshots_pages(input : DescribeSnapshotsRequest) : ::Iterator(DescribeSnapshotsResponse)
      Paginators::DescribeSnapshots.new(self, input)
    end

    define_kwargs_overload(:describe_snapshots_pages, DescribeSnapshotsRequest, ::Iterator(DescribeSnapshotsResponse))

    def describe_snapshots_each_item(input : DescribeSnapshotsRequest) : ::Iterator(Snapshot)
      describe_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(Snapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_snapshots_each_item, DescribeSnapshotsRequest, ::Iterator(Snapshot))

    def describe_trusts_pages(input : DescribeTrustsRequest) : ::Iterator(DescribeTrustsResponse)
      Paginators::DescribeTrusts.new(self, input)
    end

    define_kwargs_overload(:describe_trusts_pages, DescribeTrustsRequest, ::Iterator(DescribeTrustsResponse))

    def describe_trusts_each_item(input : DescribeTrustsRequest) : ::Iterator(Trust)
      describe_trusts_pages(input).flat_map do |page|
        page.trusts || ::Array(Trust?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_trusts_each_item, DescribeTrustsRequest, ::Iterator(Trust))

    def describe_update_directory_pages(input : DescribeUpdateDirectoryRequest) : ::Iterator(DescribeUpdateDirectoryResponse)
      Paginators::DescribeUpdateDirectory.new(self, input)
    end

    define_kwargs_overload(:describe_update_directory_pages, DescribeUpdateDirectoryRequest, ::Iterator(DescribeUpdateDirectoryResponse))

    def describe_update_directory_each_item(input : DescribeUpdateDirectoryRequest) : ::Iterator(UpdateInfoEntry)
      describe_update_directory_pages(input).flat_map do |page|
        page.update_activities || ::Array(UpdateInfoEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_update_directory_each_item, DescribeUpdateDirectoryRequest, ::Iterator(UpdateInfoEntry))

    def list_ad_assessments_pages(input : ListADAssessmentsRequest) : ::Iterator(ListADAssessmentsResponse)
      Paginators::ListADAssessments.new(self, input)
    end

    define_kwargs_overload(:list_ad_assessments_pages, ListADAssessmentsRequest, ::Iterator(ListADAssessmentsResponse))

    def list_ad_assessments_each_item(input : ListADAssessmentsRequest) : ::Iterator(AssessmentSummary)
      list_ad_assessments_pages(input).flat_map do |page|
        page.assessments || ::Array(AssessmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ad_assessments_each_item, ListADAssessmentsRequest, ::Iterator(AssessmentSummary))

    def list_certificates_pages(input : ListCertificatesRequest) : ::Iterator(ListCertificatesResponse)
      Paginators::ListCertificates.new(self, input)
    end

    define_kwargs_overload(:list_certificates_pages, ListCertificatesRequest, ::Iterator(ListCertificatesResponse))

    def list_certificates_each_item(input : ListCertificatesRequest) : ::Iterator(CertificateInfo)
      list_certificates_pages(input).flat_map do |page|
        page.certificates_info || ::Array(CertificateInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_certificates_each_item, ListCertificatesRequest, ::Iterator(CertificateInfo))

    def list_ip_routes_pages(input : ListIpRoutesRequest) : ::Iterator(ListIpRoutesResponse)
      Paginators::ListIpRoutes.new(self, input)
    end

    define_kwargs_overload(:list_ip_routes_pages, ListIpRoutesRequest, ::Iterator(ListIpRoutesResponse))

    def list_ip_routes_each_item(input : ListIpRoutesRequest) : ::Iterator(IpRouteInfo)
      list_ip_routes_pages(input).flat_map do |page|
        page.ip_routes_info || ::Array(IpRouteInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ip_routes_each_item, ListIpRoutesRequest, ::Iterator(IpRouteInfo))

    def list_log_subscriptions_pages(input : ListLogSubscriptionsRequest) : ::Iterator(ListLogSubscriptionsResponse)
      Paginators::ListLogSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_log_subscriptions_pages, ListLogSubscriptionsRequest, ::Iterator(ListLogSubscriptionsResponse))

    def list_log_subscriptions_each_item(input : ListLogSubscriptionsRequest) : ::Iterator(LogSubscription)
      list_log_subscriptions_pages(input).flat_map do |page|
        page.log_subscriptions || ::Array(LogSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_log_subscriptions_each_item, ListLogSubscriptionsRequest, ::Iterator(LogSubscription))

    def list_schema_extensions_pages(input : ListSchemaExtensionsRequest) : ::Iterator(ListSchemaExtensionsResponse)
      Paginators::ListSchemaExtensions.new(self, input)
    end

    define_kwargs_overload(:list_schema_extensions_pages, ListSchemaExtensionsRequest, ::Iterator(ListSchemaExtensionsResponse))

    def list_schema_extensions_each_item(input : ListSchemaExtensionsRequest) : ::Iterator(SchemaExtensionInfo)
      list_schema_extensions_pages(input).flat_map do |page|
        page.schema_extensions_info || ::Array(SchemaExtensionInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schema_extensions_each_item, ListSchemaExtensionsRequest, ::Iterator(SchemaExtensionInfo))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def wait_until_hybrid_ad_updated(input : DescribeHybridADUpdateRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeHybridADUpdateResponse
      AWS::Waiters.poll(
        waiter_name: "HybridADUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 120.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeHybridADUpdateResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_hybrid_ad_update(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.update_activities).try(&.self_managed_instances).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Updated" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.update_activities).try(&.self_managed_instances).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UpdateFailed" }))))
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
      end.as(DescribeHybridADUpdateResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_hybrid_ad_updated, DescribeHybridADUpdateRequest, DescribeHybridADUpdateResponse)
    OPERATIONS = {
      {name: :accept_shared_directory, input: AcceptSharedDirectoryRequest, output: AcceptSharedDirectoryResponse, kind: :request},
      {name: :add_ip_routes, input: AddIpRoutesRequest, output: AddIpRoutesResponse, kind: :request},
      {name: :add_region, input: AddRegionRequest, output: AddRegionResponse, kind: :request},
      {name: :add_tags_to_resource, input: AddTagsToResourceRequest, output: AddTagsToResourceResponse, kind: :request},
      {name: :cancel_schema_extension, input: CancelSchemaExtensionRequest, output: CancelSchemaExtensionResponse, kind: :request},
      {name: :connect_directory, input: ConnectDirectoryRequest, output: ConnectDirectoryResponse, kind: :request},
      {name: :create_alias, input: CreateAliasRequest, output: CreateAliasResponse, kind: :request},
      {name: :create_computer, input: CreateComputerRequest, output: CreateComputerResponse, kind: :request},
      {name: :create_conditional_forwarder, input: CreateConditionalForwarderRequest, output: CreateConditionalForwarderResponse, kind: :request},
      {name: :create_directory, input: CreateDirectoryRequest, output: CreateDirectoryResponse, kind: :request},
      {name: :create_hybrid_ad, input: CreateHybridADRequest, output: CreateHybridADResponse, kind: :request},
      {name: :create_log_subscription, input: CreateLogSubscriptionRequest, output: CreateLogSubscriptionResponse, kind: :request},
      {name: :create_microsoft_ad, input: CreateMicrosoftADRequest, output: CreateMicrosoftADResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotRequest, output: CreateSnapshotResponse, kind: :request},
      {name: :create_trust, input: CreateTrustRequest, output: CreateTrustResponse, kind: :request},
      {name: :delete_ad_assessment, input: DeleteADAssessmentRequest, output: DeleteADAssessmentResponse, kind: :request},
      {name: :delete_conditional_forwarder, input: DeleteConditionalForwarderRequest, output: DeleteConditionalForwarderResponse, kind: :request},
      {name: :delete_directory, input: DeleteDirectoryRequest, output: DeleteDirectoryResponse, kind: :request},
      {name: :delete_log_subscription, input: DeleteLogSubscriptionRequest, output: DeleteLogSubscriptionResponse, kind: :request},
      {name: :delete_snapshot, input: DeleteSnapshotRequest, output: DeleteSnapshotResponse, kind: :request},
      {name: :delete_trust, input: DeleteTrustRequest, output: DeleteTrustResponse, kind: :request},
      {name: :deregister_certificate, input: DeregisterCertificateRequest, output: DeregisterCertificateResponse, kind: :request},
      {name: :deregister_event_topic, input: DeregisterEventTopicRequest, output: DeregisterEventTopicResponse, kind: :request},
      {name: :describe_ad_assessment, input: DescribeADAssessmentRequest, output: DescribeADAssessmentResponse, kind: :request},
      {name: :describe_ca_enrollment_policy, input: DescribeCAEnrollmentPolicyRequest, output: DescribeCAEnrollmentPolicyResponse, kind: :request},
      {name: :describe_certificate, input: DescribeCertificateRequest, output: DescribeCertificateResponse, kind: :request},
      {name: :describe_client_authentication_settings, input: DescribeClientAuthenticationSettingsRequest, output: DescribeClientAuthenticationSettingsResponse, kind: :request},
      {name: :describe_conditional_forwarders, input: DescribeConditionalForwardersRequest, output: DescribeConditionalForwardersResponse, kind: :request},
      {name: :describe_directories, input: DescribeDirectoriesRequest, output: DescribeDirectoriesResponse, kind: :request},
      {name: :describe_directory_data_access, input: DescribeDirectoryDataAccessRequest, output: DescribeDirectoryDataAccessResponse, kind: :request},
      {name: :describe_domain_controllers, input: DescribeDomainControllersRequest, output: DescribeDomainControllersResponse, kind: :request},
      {name: :describe_event_topics, input: DescribeEventTopicsRequest, output: DescribeEventTopicsResponse, kind: :request},
      {name: :describe_hybrid_ad_update, input: DescribeHybridADUpdateRequest, output: DescribeHybridADUpdateResponse, kind: :request},
      {name: :describe_ldaps_settings, input: DescribeLDAPSSettingsRequest, output: DescribeLDAPSSettingsResponse, kind: :request},
      {name: :describe_regions, input: DescribeRegionsRequest, output: DescribeRegionsResponse, kind: :request},
      {name: :describe_settings, input: DescribeSettingsRequest, output: DescribeSettingsResponse, kind: :request},
      {name: :describe_shared_directories, input: DescribeSharedDirectoriesRequest, output: DescribeSharedDirectoriesResponse, kind: :request},
      {name: :describe_snapshots, input: DescribeSnapshotsRequest, output: DescribeSnapshotsResponse, kind: :request},
      {name: :describe_trusts, input: DescribeTrustsRequest, output: DescribeTrustsResponse, kind: :request},
      {name: :describe_update_directory, input: DescribeUpdateDirectoryRequest, output: DescribeUpdateDirectoryResponse, kind: :request},
      {name: :disable_ca_enrollment_policy, input: DisableCAEnrollmentPolicyRequest, output: DisableCAEnrollmentPolicyResponse, kind: :request},
      {name: :disable_client_authentication, input: DisableClientAuthenticationRequest, output: DisableClientAuthenticationResponse, kind: :request},
      {name: :disable_directory_data_access, input: DisableDirectoryDataAccessRequest, output: DisableDirectoryDataAccessResponse, kind: :request},
      {name: :disable_ldaps, input: DisableLDAPSRequest, output: DisableLDAPSResponse, kind: :request},
      {name: :disable_radius, input: DisableRadiusRequest, output: DisableRadiusResponse, kind: :request},
      {name: :disable_sso, input: DisableSsoRequest, output: DisableSsoResponse, kind: :request},
      {name: :enable_ca_enrollment_policy, input: EnableCAEnrollmentPolicyRequest, output: EnableCAEnrollmentPolicyResponse, kind: :request},
      {name: :enable_client_authentication, input: EnableClientAuthenticationRequest, output: EnableClientAuthenticationResponse, kind: :request},
      {name: :enable_directory_data_access, input: EnableDirectoryDataAccessRequest, output: EnableDirectoryDataAccessResponse, kind: :request},
      {name: :enable_ldaps, input: EnableLDAPSRequest, output: EnableLDAPSResponse, kind: :request},
      {name: :enable_radius, input: EnableRadiusRequest, output: EnableRadiusResponse, kind: :request},
      {name: :enable_sso, input: EnableSsoRequest, output: EnableSsoResponse, kind: :request},
      {name: :get_directory_limits, input: GetDirectoryLimitsRequest, output: GetDirectoryLimitsResponse, kind: :request},
      {name: :get_snapshot_limits, input: GetSnapshotLimitsRequest, output: GetSnapshotLimitsResponse, kind: :request},
      {name: :list_ad_assessments, input: ListADAssessmentsRequest, output: ListADAssessmentsResponse, kind: :request},
      {name: :list_certificates, input: ListCertificatesRequest, output: ListCertificatesResponse, kind: :request},
      {name: :list_ip_routes, input: ListIpRoutesRequest, output: ListIpRoutesResponse, kind: :request},
      {name: :list_log_subscriptions, input: ListLogSubscriptionsRequest, output: ListLogSubscriptionsResponse, kind: :request},
      {name: :list_schema_extensions, input: ListSchemaExtensionsRequest, output: ListSchemaExtensionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_certificate, input: RegisterCertificateRequest, output: RegisterCertificateResponse, kind: :request},
      {name: :register_event_topic, input: RegisterEventTopicRequest, output: RegisterEventTopicResponse, kind: :request},
      {name: :reject_shared_directory, input: RejectSharedDirectoryRequest, output: RejectSharedDirectoryResponse, kind: :request},
      {name: :remove_ip_routes, input: RemoveIpRoutesRequest, output: RemoveIpRoutesResponse, kind: :request},
      {name: :remove_region, input: RemoveRegionRequest, output: RemoveRegionResponse, kind: :request},
      {name: :remove_tags_from_resource, input: RemoveTagsFromResourceRequest, output: RemoveTagsFromResourceResponse, kind: :request},
      {name: :reset_user_password, input: ResetUserPasswordRequest, output: ResetUserPasswordResponse, kind: :request},
      {name: :restore_from_snapshot, input: RestoreFromSnapshotRequest, output: RestoreFromSnapshotResponse, kind: :request},
      {name: :share_directory, input: ShareDirectoryRequest, output: ShareDirectoryResponse, kind: :request},
      {name: :start_ad_assessment, input: StartADAssessmentRequest, output: StartADAssessmentResponse, kind: :request},
      {name: :start_schema_extension, input: StartSchemaExtensionRequest, output: StartSchemaExtensionResponse, kind: :request},
      {name: :unshare_directory, input: UnshareDirectoryRequest, output: UnshareDirectoryResponse, kind: :request},
      {name: :update_conditional_forwarder, input: UpdateConditionalForwarderRequest, output: UpdateConditionalForwarderResponse, kind: :request},
      {name: :update_directory_setup, input: UpdateDirectorySetupRequest, output: UpdateDirectorySetupResponse, kind: :request},
      {name: :update_hybrid_ad, input: UpdateHybridADRequest, output: UpdateHybridADResponse, kind: :request},
      {name: :update_number_of_domain_controllers, input: UpdateNumberOfDomainControllersRequest, output: UpdateNumberOfDomainControllersResponse, kind: :request},
      {name: :update_radius, input: UpdateRadiusRequest, output: UpdateRadiusResponse, kind: :request},
      {name: :update_settings, input: UpdateSettingsRequest, output: UpdateSettingsResponse, kind: :request},
      {name: :update_trust, input: UpdateTrustRequest, output: UpdateTrustResponse, kind: :request},
      {name: :verify_trust, input: VerifyTrustRequest, output: VerifyTrustResponse, kind: :request},
    }
  end
end
