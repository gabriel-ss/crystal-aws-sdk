require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RedshiftServerless
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("RedshiftServerless", "redshift-serverless", "1.1", config, sdk_id: "Redshift Serverless")
    end

    private RETRYABLE_ERRORS_CREATECUSTOMDOMAINASSOCIATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEROLEASSOCIATION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECUSTOMDOMAINASSOCIATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEROLEASSOCIATION           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCREDENTIALS                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETCUSTOMDOMAINASSOCIATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETIDENTITYCENTERAUTHTOKEN      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETTRACK                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCUSTOMDOMAINASSOCIATIONS    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTROLEASSOCIATIONS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTRACKS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECUSTOMDOMAINASSOCIATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENDPOINTACCESS            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEENDPOINTACCESS            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETENDPOINTACCESS               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTENDPOINTACCESS              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEENDPOINTACCESS            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETEXPRESSCONFIGURATION         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEEXPRESSCONFIGURATION      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTMANAGEDWORKGROUPS           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETNAMESPACE                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATENAMESPACE                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETENAMESPACE                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATENAMESPACE                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTNAMESPACES                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATELAKEHOUSECONFIGURATION    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CONVERTRECOVERYPOINTTOSNAPSHOT  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETRECOVERYPOINT                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTRECOVERYPOINTS              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_RESTOREFROMRECOVERYPOINT        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_RESTORETABLEFROMRECOVERYPOINT   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATERESERVATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESERVATION                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESERVATIONOFFERING          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESERVATIONOFFERINGS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESERVATIONS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESCHEDULEDACTION           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETESCHEDULEDACTION           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETSCHEDULEDACTION              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTSCHEDULEDACTIONS            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATESCHEDULEDACTION           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATESNAPSHOT                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATESNAPSHOTCOPYCONFIGURATION = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETESNAPSHOT                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETESNAPSHOTCOPYCONFIGURATION = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETSNAPSHOT                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTSNAPSHOTCOPYCONFIGURATIONS  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTSNAPSHOTS                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_RESTOREFROMSNAPSHOT             = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_RESTORETABLEFROMSNAPSHOT        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATESNAPSHOT                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATESNAPSHOTCOPYCONFIGURATION = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEUSAGELIMIT                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEUSAGELIMIT                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETUSAGELIMIT                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTUSAGELIMITS                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEUSAGELIMIT                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETWORKGROUP                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEWORKGROUP                 = ::Set(::String){"InsufficientCapacityException", "InternalServerException"}
    private RETRYABLE_ERRORS_DELETEWORKGROUP                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEWORKGROUP                 = ::Set(::String){"InsufficientCapacityException", "InternalServerException"}
    private RETRYABLE_ERRORS_LISTWORKGROUPS                  = ::Set(::String){"InternalServerException"}
    # Creates a custom domain association for Amazon Redshift Serverless.
    json_operation create_custom_domain_association, "CreateCustomDomainAssociation", ::AWS::RedshiftServerless::CreateCustomDomainAssociationRequest, ::AWS::RedshiftServerless::CreateCustomDomainAssociationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECUSTOMDOMAINASSOCIATION}

    # Associates an IAM principal with an Amazon Redshift system-defined
    # role on Amazon Redshift Serverless with express configuration. When
    # the principal connects to the regional endpoint, its database user
    # gets the associated system-defined role for monitoring, operational,
    # or administrative tasks. A role association doesn't give access to
    # your data. You must also have separate permissions to obtain
    # credentials and connect to the regional endpoint. To associate
    # multiple principals or role types, submit a separate request for each
    # association. You can associate up to 10 principals with each role
    # type.
    json_operation create_role_association, "CreateRoleAssociation", ::AWS::RedshiftServerless::CreateRoleAssociationRequest, ::AWS::RedshiftServerless::CreateRoleAssociationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEROLEASSOCIATION}

    # Deletes a custom domain association for Amazon Redshift Serverless.
    json_operation delete_custom_domain_association, "DeleteCustomDomainAssociation", ::AWS::RedshiftServerless::DeleteCustomDomainAssociationRequest, ::AWS::RedshiftServerless::DeleteCustomDomainAssociationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECUSTOMDOMAINASSOCIATION}

    # Deletes the specified resource policy.
    json_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::RedshiftServerless::DeleteResourcePolicyRequest, ::AWS::RedshiftServerless::DeleteResourcePolicyResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY}

    # Removes the association, if it exists, between an IAM principal and an
    # Amazon Redshift system-defined role on Amazon Redshift Serverless with
    # express configuration. This operation is idempotent. If the
    # association doesn't exist, the request still succeeds.
    json_operation delete_role_association, "DeleteRoleAssociation", ::AWS::RedshiftServerless::DeleteRoleAssociationRequest, ::AWS::RedshiftServerless::DeleteRoleAssociationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEROLEASSOCIATION}

    # Returns a database user name and temporary password with temporary
    # authorization to log in to Amazon Redshift Serverless.
    #
    # By default, the temporary credentials expire in 900 seconds. You can
    # optionally specify a duration between 900 seconds (15 minutes) and
    # 3600 seconds (60 minutes).
    #
    # The Identity and Access Management (IAM) user or role that runs
    # GetCredentials must have an IAM policy attached that allows access to
    # all necessary actions and resources.
    #
    # If the `DbName` parameter is specified, the IAM policy must allow
    # access to the resource dbname for the specified database name.
    json_operation get_credentials, "GetCredentials", ::AWS::RedshiftServerless::GetCredentialsRequest, ::AWS::RedshiftServerless::GetCredentialsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCREDENTIALS}

    # Gets information about a specific custom domain association.
    json_operation get_custom_domain_association, "GetCustomDomainAssociation", ::AWS::RedshiftServerless::GetCustomDomainAssociationRequest, ::AWS::RedshiftServerless::GetCustomDomainAssociationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCUSTOMDOMAINASSOCIATION}

    # Returns an Identity Center authentication token for accessing Amazon
    # Redshift Serverless workgroups.
    #
    # The token provides secure access to data within the specified
    # workgroups using Identity Center identity propagation. The token
    # expires after a specified duration and must be refreshed for continued
    # access.
    #
    # The Identity and Access Management (IAM) user or role that runs
    # GetIdentityCenterAuthToken must have appropriate permissions to access
    # the specified workgroups and Identity Center integration must be
    # configured for the workgroups.
    json_operation get_identity_center_auth_token, "GetIdentityCenterAuthToken", ::AWS::RedshiftServerless::GetIdentityCenterAuthTokenRequest, ::AWS::RedshiftServerless::GetIdentityCenterAuthTokenResponse,
      errors: [AccessDeniedException, ConflictException, DryRunException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETIDENTITYCENTERAUTHTOKEN}

    # Returns a resource policy.
    json_operation get_resource_policy, "GetResourcePolicy", ::AWS::RedshiftServerless::GetResourcePolicyRequest, ::AWS::RedshiftServerless::GetResourcePolicyResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY}

    # Get the Redshift Serverless version for a specified track.
    json_operation get_track, "GetTrack", ::AWS::RedshiftServerless::GetTrackRequest, ::AWS::RedshiftServerless::GetTrackResponse,
      errors: [AccessDeniedException, ConflictException, DryRunException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTRACK}

    # Lists custom domain associations for Amazon Redshift Serverless.
    json_operation list_custom_domain_associations, "ListCustomDomainAssociations", ::AWS::RedshiftServerless::ListCustomDomainAssociationsRequest, ::AWS::RedshiftServerless::ListCustomDomainAssociationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidPaginationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCUSTOMDOMAINASSOCIATIONS}

    # Returns the role associations on Amazon Redshift Serverless with
    # express configuration, grouped by role type. The response isn't
    # paginated: it contains at most five role types with up to 10
    # principals each.
    json_operation list_role_associations, "ListRoleAssociations", ::AWS::RedshiftServerless::ListRoleAssociationsRequest, ::AWS::RedshiftServerless::ListRoleAssociationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTROLEASSOCIATIONS}

    # Lists the tags assigned to a resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::RedshiftServerless::ListTagsForResourceRequest, ::AWS::RedshiftServerless::ListTagsForResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # List the Amazon Redshift Serverless versions.
    json_operation list_tracks, "ListTracks", ::AWS::RedshiftServerless::ListTracksRequest, ::AWS::RedshiftServerless::ListTracksResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidPaginationException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTRACKS}

    # Creates or updates a resource policy. Currently, you can use policies
    # to share snapshots across Amazon Web Services accounts.
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::RedshiftServerless::PutResourcePolicyRequest, ::AWS::RedshiftServerless::PutResourcePolicyResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY}

    # Assigns one or more tags to a resource.
    json_operation tag_resource, "TagResource", ::AWS::RedshiftServerless::TagResourceRequest, ::AWS::RedshiftServerless::TagResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes a tag or set of tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::RedshiftServerless::UntagResourceRequest, ::AWS::RedshiftServerless::UntagResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Updates an Amazon Redshift Serverless certificate associated with a
    # custom domain.
    json_operation update_custom_domain_association, "UpdateCustomDomainAssociation", ::AWS::RedshiftServerless::UpdateCustomDomainAssociationRequest, ::AWS::RedshiftServerless::UpdateCustomDomainAssociationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECUSTOMDOMAINASSOCIATION}

    # Creates an Amazon Redshift Serverless managed VPC endpoint.
    json_operation create_endpoint_access, "CreateEndpointAccess", ::AWS::RedshiftServerless::CreateEndpointAccessRequest, ::AWS::RedshiftServerless::CreateEndpointAccessResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENDPOINTACCESS}

    # Deletes an Amazon Redshift Serverless managed VPC endpoint.
    json_operation delete_endpoint_access, "DeleteEndpointAccess", ::AWS::RedshiftServerless::DeleteEndpointAccessRequest, ::AWS::RedshiftServerless::DeleteEndpointAccessResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENDPOINTACCESS}

    # Returns information, such as the name, about a VPC endpoint.
    json_operation get_endpoint_access, "GetEndpointAccess", ::AWS::RedshiftServerless::GetEndpointAccessRequest, ::AWS::RedshiftServerless::GetEndpointAccessResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENDPOINTACCESS}

    # Returns an array of `EndpointAccess` objects and relevant information.
    json_operation list_endpoint_access, "ListEndpointAccess", ::AWS::RedshiftServerless::ListEndpointAccessRequest, ::AWS::RedshiftServerless::ListEndpointAccessResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENDPOINTACCESS}

    # Updates an Amazon Redshift Serverless managed endpoint.
    json_operation update_endpoint_access, "UpdateEndpointAccess", ::AWS::RedshiftServerless::UpdateEndpointAccessRequest, ::AWS::RedshiftServerless::UpdateEndpointAccessResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENDPOINTACCESS}

    # Returns the configuration of Amazon Redshift Serverless with express
    # configuration. The first call in an Amazon Web Services account and
    # Amazon Web Services Region activates Amazon Redshift Serverless with
    # express configuration in that Region. To use this operation, you must
    # have the `redshift-serverless:GetExpressConfiguration` permission, and
    # the `iam:CreateServiceLinkedRole` permission if the account doesn't
    # already have the Amazon Redshift service-linked role.
    json_operation get_express_configuration, "GetExpressConfiguration", ::AWS::RedshiftServerless::GetExpressConfigurationRequest, ::AWS::RedshiftServerless::GetExpressConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETEXPRESSCONFIGURATION}

    # Updates the configuration of Amazon Redshift Serverless with express
    # configuration. Each request can update only one of `configParameters`,
    # `maxCapacity`, or `loggingConfiguration`.
    json_operation update_express_configuration, "UpdateExpressConfiguration", ::AWS::RedshiftServerless::UpdateExpressConfigurationRequest, ::AWS::RedshiftServerless::UpdateExpressConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEXPRESSCONFIGURATION}

    # Returns information about a list of specified managed workgroups in
    # your account.
    json_operation list_managed_workgroups, "ListManagedWorkgroups", ::AWS::RedshiftServerless::ListManagedWorkgroupsRequest, ::AWS::RedshiftServerless::ListManagedWorkgroupsResponse,
      errors: [AccessDeniedException, InternalServerException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDWORKGROUPS}

    # Returns information about a namespace in Amazon Redshift Serverless.
    json_operation get_namespace, "GetNamespace", ::AWS::RedshiftServerless::GetNamespaceRequest, ::AWS::RedshiftServerless::GetNamespaceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETNAMESPACE}

    # Updates a namespace with the specified settings. Unless required, you
    # can't update multiple parameters in one request. For example, you must
    # specify both `adminUsername` and `adminUserPassword` to update either
    # field, but you can't update both `kmsKeyId` and `logExports` in a
    # single request.
    #
    # Similarly, an S3 Tables log-publishing update (a request where
    # `logDestinationType` is `s3table`) cannot be combined with any other
    # namespace configuration change and must be submitted as its own
    # request.
    json_operation update_namespace, "UpdateNamespace", ::AWS::RedshiftServerless::UpdateNamespaceRequest, ::AWS::RedshiftServerless::UpdateNamespaceResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATENAMESPACE}

    # Deletes a namespace from Amazon Redshift Serverless. Before you delete
    # the namespace, you can create a final snapshot that has all of the
    # data within the namespace.
    json_operation delete_namespace, "DeleteNamespace", ::AWS::RedshiftServerless::DeleteNamespaceRequest, ::AWS::RedshiftServerless::DeleteNamespaceResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETENAMESPACE}

    # Creates a namespace in Amazon Redshift Serverless.
    json_operation create_namespace, "CreateNamespace", ::AWS::RedshiftServerless::CreateNamespaceRequest, ::AWS::RedshiftServerless::CreateNamespaceResponse,
      errors: [ConflictException, InternalServerException, TooManyTagsException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATENAMESPACE}

    # Returns information about a list of specified namespaces.
    json_operation list_namespaces, "ListNamespaces", ::AWS::RedshiftServerless::ListNamespacesRequest, ::AWS::RedshiftServerless::ListNamespacesResponse,
      errors: [InternalServerException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTNAMESPACES}

    # Modifies the lakehouse configuration for a namespace. This operation
    # allows you to manage Amazon Redshift federated permissions and Amazon
    # Web Services IAM Identity Center trusted identity propagation.
    json_operation update_lakehouse_configuration, "UpdateLakehouseConfiguration", ::AWS::RedshiftServerless::UpdateLakehouseConfigurationRequest, ::AWS::RedshiftServerless::UpdateLakehouseConfigurationResponse,
      errors: [ConflictException, DryRunException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELAKEHOUSECONFIGURATION}

    # Converts a recovery point to a snapshot. For more information about
    # recovery points and snapshots, see [Working with snapshots and
    # recovery
    # points](https://docs.aws.amazon.com/redshift/latest/mgmt/serverless-snapshots-recovery-points.html).
    json_operation convert_recovery_point_to_snapshot, "ConvertRecoveryPointToSnapshot", ::AWS::RedshiftServerless::ConvertRecoveryPointToSnapshotRequest, ::AWS::RedshiftServerless::ConvertRecoveryPointToSnapshotResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CONVERTRECOVERYPOINTTOSNAPSHOT}

    # Returns information about a recovery point.
    json_operation get_recovery_point, "GetRecoveryPoint", ::AWS::RedshiftServerless::GetRecoveryPointRequest, ::AWS::RedshiftServerless::GetRecoveryPointResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRECOVERYPOINT}

    # Returns an array of recovery points.
    json_operation list_recovery_points, "ListRecoveryPoints", ::AWS::RedshiftServerless::ListRecoveryPointsRequest, ::AWS::RedshiftServerless::ListRecoveryPointsResponse,
      errors: [InternalServerException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRECOVERYPOINTS}

    # Restore the data from a recovery point.
    json_operation restore_from_recovery_point, "RestoreFromRecoveryPoint", ::AWS::RedshiftServerless::RestoreFromRecoveryPointRequest, ::AWS::RedshiftServerless::RestoreFromRecoveryPointResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_RESTOREFROMRECOVERYPOINT}

    # Restores a table from a recovery point to your Amazon Redshift
    # Serverless instance. You can't use this operation to restore tables
    # with interleaved sort keys.
    json_operation restore_table_from_recovery_point, "RestoreTableFromRecoveryPoint", ::AWS::RedshiftServerless::RestoreTableFromRecoveryPointRequest, ::AWS::RedshiftServerless::RestoreTableFromRecoveryPointResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTORETABLEFROMRECOVERYPOINT}

    # Creates an Amazon Redshift Serverless reservation, which gives you the
    # option to commit to a specified number of Redshift Processing Units
    # (RPUs) for a year at a discount from Serverless on-demand (OD) rates.
    json_operation create_reservation, "CreateReservation", ::AWS::RedshiftServerless::CreateReservationRequest, ::AWS::RedshiftServerless::CreateReservationResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERESERVATION},
      idempotency_token: true

    # Gets an Amazon Redshift Serverless reservation. A reservation gives
    # you the option to commit to a specified number of Redshift Processing
    # Units (RPUs) for a year at a discount from Serverless on-demand (OD)
    # rates.
    json_operation get_reservation, "GetReservation", ::AWS::RedshiftServerless::GetReservationRequest, ::AWS::RedshiftServerless::GetReservationResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESERVATION}

    # Returns the reservation offering. The offering determines the payment
    # schedule for the reservation.
    json_operation get_reservation_offering, "GetReservationOffering", ::AWS::RedshiftServerless::GetReservationOfferingRequest, ::AWS::RedshiftServerless::GetReservationOfferingResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESERVATIONOFFERING}

    # Returns the current reservation offerings in your account.
    json_operation list_reservation_offerings, "ListReservationOfferings", ::AWS::RedshiftServerless::ListReservationOfferingsRequest, ::AWS::RedshiftServerless::ListReservationOfferingsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESERVATIONOFFERINGS}

    # Returns a list of Reservation objects.
    json_operation list_reservations, "ListReservations", ::AWS::RedshiftServerless::ListReservationsRequest, ::AWS::RedshiftServerless::ListReservationsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESERVATIONS}

    # Creates a scheduled action. A scheduled action contains a schedule and
    # an Amazon Redshift API action. For example, you can create a schedule
    # of when to run the `CreateSnapshot` API operation.
    json_operation create_scheduled_action, "CreateScheduledAction", ::AWS::RedshiftServerless::CreateScheduledActionRequest, ::AWS::RedshiftServerless::CreateScheduledActionResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCHEDULEDACTION}

    # Deletes a scheduled action.
    json_operation delete_scheduled_action, "DeleteScheduledAction", ::AWS::RedshiftServerless::DeleteScheduledActionRequest, ::AWS::RedshiftServerless::DeleteScheduledActionResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESCHEDULEDACTION}

    # Returns information about a scheduled action.
    json_operation get_scheduled_action, "GetScheduledAction", ::AWS::RedshiftServerless::GetScheduledActionRequest, ::AWS::RedshiftServerless::GetScheduledActionResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSCHEDULEDACTION}

    # Returns a list of scheduled actions. You can use the flags to filter
    # the list of returned scheduled actions.
    json_operation list_scheduled_actions, "ListScheduledActions", ::AWS::RedshiftServerless::ListScheduledActionsRequest, ::AWS::RedshiftServerless::ListScheduledActionsResponse,
      errors: [InternalServerException, InvalidPaginationException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCHEDULEDACTIONS}

    # Updates a scheduled action.
    json_operation update_scheduled_action, "UpdateScheduledAction", ::AWS::RedshiftServerless::UpdateScheduledActionRequest, ::AWS::RedshiftServerless::UpdateScheduledActionResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESCHEDULEDACTION}

    # Creates a snapshot of all databases in a namespace. For more
    # information about snapshots, see [Working with snapshots and recovery
    # points](https://docs.aws.amazon.com/redshift/latest/mgmt/serverless-snapshots-recovery-points.html).
    json_operation create_snapshot, "CreateSnapshot", ::AWS::RedshiftServerless::CreateSnapshotRequest, ::AWS::RedshiftServerless::CreateSnapshotResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESNAPSHOT}

    # Creates a snapshot copy configuration that lets you copy snapshots to
    # another Amazon Web Services Region.
    json_operation create_snapshot_copy_configuration, "CreateSnapshotCopyConfiguration", ::AWS::RedshiftServerless::CreateSnapshotCopyConfigurationRequest, ::AWS::RedshiftServerless::CreateSnapshotCopyConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESNAPSHOTCOPYCONFIGURATION}

    # Deletes a snapshot from Amazon Redshift Serverless.
    json_operation delete_snapshot, "DeleteSnapshot", ::AWS::RedshiftServerless::DeleteSnapshotRequest, ::AWS::RedshiftServerless::DeleteSnapshotResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESNAPSHOT}

    # Deletes a snapshot copy configuration
    json_operation delete_snapshot_copy_configuration, "DeleteSnapshotCopyConfiguration", ::AWS::RedshiftServerless::DeleteSnapshotCopyConfigurationRequest, ::AWS::RedshiftServerless::DeleteSnapshotCopyConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESNAPSHOTCOPYCONFIGURATION}

    # Returns information about a specific snapshot.
    json_operation get_snapshot, "GetSnapshot", ::AWS::RedshiftServerless::GetSnapshotRequest, ::AWS::RedshiftServerless::GetSnapshotResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSNAPSHOT}

    # Returns information about a `TableRestoreStatus` object.
    json_operation get_table_restore_status, "GetTableRestoreStatus", ::AWS::RedshiftServerless::GetTableRestoreStatusRequest, ::AWS::RedshiftServerless::GetTableRestoreStatusResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Returns a list of snapshot copy configurations.
    json_operation list_snapshot_copy_configurations, "ListSnapshotCopyConfigurations", ::AWS::RedshiftServerless::ListSnapshotCopyConfigurationsRequest, ::AWS::RedshiftServerless::ListSnapshotCopyConfigurationsResponse,
      errors: [ConflictException, InternalServerException, InvalidPaginationException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSNAPSHOTCOPYCONFIGURATIONS}

    # Returns a list of snapshots.
    json_operation list_snapshots, "ListSnapshots", ::AWS::RedshiftServerless::ListSnapshotsRequest, ::AWS::RedshiftServerless::ListSnapshotsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSNAPSHOTS}

    # Returns information about an array of `TableRestoreStatus` objects.
    json_operation list_table_restore_status, "ListTableRestoreStatus", ::AWS::RedshiftServerless::ListTableRestoreStatusRequest, ::AWS::RedshiftServerless::ListTableRestoreStatusResponse,
      errors: [InvalidPaginationException, ResourceNotFoundException, ValidationException]

    # Restores a namespace from a snapshot.
    json_operation restore_from_snapshot, "RestoreFromSnapshot", ::AWS::RedshiftServerless::RestoreFromSnapshotRequest, ::AWS::RedshiftServerless::RestoreFromSnapshotResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_RESTOREFROMSNAPSHOT}

    # Restores a table from a snapshot to your Amazon Redshift Serverless
    # instance. You can't use this operation to restore tables with
    # [interleaved sort
    # keys](https://docs.aws.amazon.com/redshift/latest/dg/t_Sorting_data.html#t_Sorting_data-interleaved).
    json_operation restore_table_from_snapshot, "RestoreTableFromSnapshot", ::AWS::RedshiftServerless::RestoreTableFromSnapshotRequest, ::AWS::RedshiftServerless::RestoreTableFromSnapshotResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTORETABLEFROMSNAPSHOT}

    # Updates a snapshot.
    json_operation update_snapshot, "UpdateSnapshot", ::AWS::RedshiftServerless::UpdateSnapshotRequest, ::AWS::RedshiftServerless::UpdateSnapshotResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESNAPSHOT}

    # Updates a snapshot copy configuration.
    json_operation update_snapshot_copy_configuration, "UpdateSnapshotCopyConfiguration", ::AWS::RedshiftServerless::UpdateSnapshotCopyConfigurationRequest, ::AWS::RedshiftServerless::UpdateSnapshotCopyConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESNAPSHOTCOPYCONFIGURATION}

    # Creates a usage limit for a specified Amazon Redshift Serverless usage
    # type. The usage limit is identified by the returned usage limit
    # identifier.
    json_operation create_usage_limit, "CreateUsageLimit", ::AWS::RedshiftServerless::CreateUsageLimitRequest, ::AWS::RedshiftServerless::CreateUsageLimitResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEUSAGELIMIT}

    # Deletes a usage limit from Amazon Redshift Serverless.
    json_operation delete_usage_limit, "DeleteUsageLimit", ::AWS::RedshiftServerless::DeleteUsageLimitRequest, ::AWS::RedshiftServerless::DeleteUsageLimitResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEUSAGELIMIT}

    # Returns information about a usage limit.
    json_operation get_usage_limit, "GetUsageLimit", ::AWS::RedshiftServerless::GetUsageLimitRequest, ::AWS::RedshiftServerless::GetUsageLimitResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETUSAGELIMIT}

    # Lists all usage limits within Amazon Redshift Serverless.
    json_operation list_usage_limits, "ListUsageLimits", ::AWS::RedshiftServerless::ListUsageLimitsRequest, ::AWS::RedshiftServerless::ListUsageLimitsResponse,
      errors: [ConflictException, InternalServerException, InvalidPaginationException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTUSAGELIMITS}

    # Update a usage limit in Amazon Redshift Serverless. You can't update
    # the usage type or period of a usage limit.
    json_operation update_usage_limit, "UpdateUsageLimit", ::AWS::RedshiftServerless::UpdateUsageLimitRequest, ::AWS::RedshiftServerless::UpdateUsageLimitResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEUSAGELIMIT}

    # Returns information about a specific workgroup.
    json_operation get_workgroup, "GetWorkgroup", ::AWS::RedshiftServerless::GetWorkgroupRequest, ::AWS::RedshiftServerless::GetWorkgroupResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWORKGROUP}

    # Updates a workgroup with the specified configuration settings. You
    # can't update multiple parameters in one request. For example, you can
    # update `baseCapacity` or `port` in a single request, but you can't
    # update both in the same request.
    #
    # VPC Block Public Access (BPA) enables you to block resources in VPCs
    # and subnets that you own in a Region from reaching or being reached
    # from the internet through internet gateways and egress-only internet
    # gateways. If a workgroup is in an account with VPC BPA turned on, the
    # following capabilities are blocked:
    #
    # - Creating a public access workgroup
    # - Modifying a private workgroup to public
    # - Adding a subnet with VPC BPA turned on to the workgroup when the
    #   workgroup is public
    #
    # For more information about VPC BPA, see [Block public access to VPCs
    # and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    json_operation update_workgroup, "UpdateWorkgroup", ::AWS::RedshiftServerless::UpdateWorkgroupRequest, ::AWS::RedshiftServerless::UpdateWorkgroupResponse,
      errors: [ConflictException, InsufficientCapacityException, InternalServerException, Ipv6CidrBlockNotFoundException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKGROUP}

    # Deletes a workgroup.
    json_operation delete_workgroup, "DeleteWorkgroup", ::AWS::RedshiftServerless::DeleteWorkgroupRequest, ::AWS::RedshiftServerless::DeleteWorkgroupResponse,
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKGROUP}

    # Creates an workgroup in Amazon Redshift Serverless.
    #
    # VPC Block Public Access (BPA) enables you to block resources in VPCs
    # and subnets that you own in a Region from reaching or being reached
    # from the internet through internet gateways and egress-only internet
    # gateways. If a workgroup is in an account with VPC BPA turned on, the
    # following capabilities are blocked:
    #
    # - Creating a public access workgroup
    # - Modifying a private workgroup to public
    # - Adding a subnet with VPC BPA turned on to the workgroup when the
    #   workgroup is public
    #
    # For more information about VPC BPA, see [Block public access to VPCs
    # and
    # subnets](https://docs.aws.amazon.com/vpc/latest/userguide/security-vpc-bpa.html)
    # in the *Amazon VPC User Guide*.
    json_operation create_workgroup, "CreateWorkgroup", ::AWS::RedshiftServerless::CreateWorkgroupRequest, ::AWS::RedshiftServerless::CreateWorkgroupResponse,
      errors: [ConflictException, InsufficientCapacityException, InternalServerException, Ipv6CidrBlockNotFoundException, ResourceNotFoundException, TooManyTagsException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKGROUP}

    # Returns information about a list of specified workgroups.
    json_operation list_workgroups, "ListWorkgroups", ::AWS::RedshiftServerless::ListWorkgroupsRequest, ::AWS::RedshiftServerless::ListWorkgroupsResponse,
      errors: [InternalServerException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKGROUPS}

    def list_custom_domain_associations_pages(input : ListCustomDomainAssociationsRequest) : ::Iterator(ListCustomDomainAssociationsResponse)
      Paginators::ListCustomDomainAssociations.new(self, input)
    end

    define_kwargs_overload(:list_custom_domain_associations_pages, ListCustomDomainAssociationsRequest, ::Iterator(ListCustomDomainAssociationsResponse))

    def list_custom_domain_associations_each_item(input : ListCustomDomainAssociationsRequest) : ::Iterator(Association)
      list_custom_domain_associations_pages(input).flat_map do |page|
        page.associations || ::Array(Association?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_domain_associations_each_item, ListCustomDomainAssociationsRequest, ::Iterator(Association))

    def list_tracks_pages(input : ListTracksRequest) : ::Iterator(ListTracksResponse)
      Paginators::ListTracks.new(self, input)
    end

    define_kwargs_overload(:list_tracks_pages, ListTracksRequest, ::Iterator(ListTracksResponse))

    def list_tracks_each_item(input : ListTracksRequest) : ::Iterator(ServerlessTrack)
      list_tracks_pages(input).flat_map do |page|
        page.tracks || ::Array(ServerlessTrack?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tracks_each_item, ListTracksRequest, ::Iterator(ServerlessTrack))

    def list_endpoint_access_pages(input : ListEndpointAccessRequest) : ::Iterator(ListEndpointAccessResponse)
      Paginators::ListEndpointAccess.new(self, input)
    end

    define_kwargs_overload(:list_endpoint_access_pages, ListEndpointAccessRequest, ::Iterator(ListEndpointAccessResponse))

    def list_endpoint_access_each_item(input : ListEndpointAccessRequest) : ::Iterator(EndpointAccess)
      list_endpoint_access_pages(input).flat_map do |page|
        page.endpoints || ::Array(EndpointAccess?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_endpoint_access_each_item, ListEndpointAccessRequest, ::Iterator(EndpointAccess))

    def list_managed_workgroups_pages(input : ListManagedWorkgroupsRequest) : ::Iterator(ListManagedWorkgroupsResponse)
      Paginators::ListManagedWorkgroups.new(self, input)
    end

    define_kwargs_overload(:list_managed_workgroups_pages, ListManagedWorkgroupsRequest, ::Iterator(ListManagedWorkgroupsResponse))

    def list_managed_workgroups_each_item(input : ListManagedWorkgroupsRequest) : ::Iterator(ManagedWorkgroupListItem)
      list_managed_workgroups_pages(input).flat_map do |page|
        page.managed_workgroups || ::Array(ManagedWorkgroupListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_workgroups_each_item, ListManagedWorkgroupsRequest, ::Iterator(ManagedWorkgroupListItem))

    def list_namespaces_pages(input : ListNamespacesRequest) : ::Iterator(ListNamespacesResponse)
      Paginators::ListNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_namespaces_pages, ListNamespacesRequest, ::Iterator(ListNamespacesResponse))

    def list_namespaces_each_item(input : ListNamespacesRequest) : ::Iterator(Namespace)
      list_namespaces_pages(input).flat_map do |page|
        page.namespaces || ::Array(Namespace?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_namespaces_each_item, ListNamespacesRequest, ::Iterator(Namespace))

    def list_recovery_points_pages(input : ListRecoveryPointsRequest) : ::Iterator(ListRecoveryPointsResponse)
      Paginators::ListRecoveryPoints.new(self, input)
    end

    define_kwargs_overload(:list_recovery_points_pages, ListRecoveryPointsRequest, ::Iterator(ListRecoveryPointsResponse))

    def list_recovery_points_each_item(input : ListRecoveryPointsRequest) : ::Iterator(RecoveryPoint)
      list_recovery_points_pages(input).flat_map do |page|
        page.recovery_points || ::Array(RecoveryPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recovery_points_each_item, ListRecoveryPointsRequest, ::Iterator(RecoveryPoint))

    def list_reservation_offerings_pages(input : ListReservationOfferingsRequest) : ::Iterator(ListReservationOfferingsResponse)
      Paginators::ListReservationOfferings.new(self, input)
    end

    define_kwargs_overload(:list_reservation_offerings_pages, ListReservationOfferingsRequest, ::Iterator(ListReservationOfferingsResponse))

    def list_reservation_offerings_each_item(input : ListReservationOfferingsRequest) : ::Iterator(ReservationOffering)
      list_reservation_offerings_pages(input).flat_map do |page|
        page.reservation_offerings_list || ::Array(ReservationOffering?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reservation_offerings_each_item, ListReservationOfferingsRequest, ::Iterator(ReservationOffering))

    def list_reservations_pages(input : ListReservationsRequest) : ::Iterator(ListReservationsResponse)
      Paginators::ListReservations.new(self, input)
    end

    define_kwargs_overload(:list_reservations_pages, ListReservationsRequest, ::Iterator(ListReservationsResponse))

    def list_reservations_each_item(input : ListReservationsRequest) : ::Iterator(Reservation)
      list_reservations_pages(input).flat_map do |page|
        page.reservations_list || ::Array(Reservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reservations_each_item, ListReservationsRequest, ::Iterator(Reservation))

    def list_scheduled_actions_pages(input : ListScheduledActionsRequest) : ::Iterator(ListScheduledActionsResponse)
      Paginators::ListScheduledActions.new(self, input)
    end

    define_kwargs_overload(:list_scheduled_actions_pages, ListScheduledActionsRequest, ::Iterator(ListScheduledActionsResponse))

    def list_scheduled_actions_each_item(input : ListScheduledActionsRequest) : ::Iterator(ScheduledActionAssociation)
      list_scheduled_actions_pages(input).flat_map do |page|
        page.scheduled_actions || ::Array(ScheduledActionAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scheduled_actions_each_item, ListScheduledActionsRequest, ::Iterator(ScheduledActionAssociation))

    def list_snapshot_copy_configurations_pages(input : ListSnapshotCopyConfigurationsRequest) : ::Iterator(ListSnapshotCopyConfigurationsResponse)
      Paginators::ListSnapshotCopyConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_snapshot_copy_configurations_pages, ListSnapshotCopyConfigurationsRequest, ::Iterator(ListSnapshotCopyConfigurationsResponse))

    def list_snapshot_copy_configurations_each_item(input : ListSnapshotCopyConfigurationsRequest) : ::Iterator(SnapshotCopyConfiguration)
      list_snapshot_copy_configurations_pages(input).flat_map do |page|
        page.snapshot_copy_configurations || ::Array(SnapshotCopyConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_snapshot_copy_configurations_each_item, ListSnapshotCopyConfigurationsRequest, ::Iterator(SnapshotCopyConfiguration))

    def list_snapshots_pages(input : ListSnapshotsRequest) : ::Iterator(ListSnapshotsResponse)
      Paginators::ListSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_snapshots_pages, ListSnapshotsRequest, ::Iterator(ListSnapshotsResponse))

    def list_snapshots_each_item(input : ListSnapshotsRequest) : ::Iterator(Snapshot)
      list_snapshots_pages(input).flat_map do |page|
        page.snapshots || ::Array(Snapshot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_snapshots_each_item, ListSnapshotsRequest, ::Iterator(Snapshot))

    def list_table_restore_status_pages(input : ListTableRestoreStatusRequest) : ::Iterator(ListTableRestoreStatusResponse)
      Paginators::ListTableRestoreStatus.new(self, input)
    end

    define_kwargs_overload(:list_table_restore_status_pages, ListTableRestoreStatusRequest, ::Iterator(ListTableRestoreStatusResponse))

    def list_table_restore_status_each_item(input : ListTableRestoreStatusRequest) : ::Iterator(TableRestoreStatus)
      list_table_restore_status_pages(input).flat_map do |page|
        page.table_restore_statuses || ::Array(TableRestoreStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_table_restore_status_each_item, ListTableRestoreStatusRequest, ::Iterator(TableRestoreStatus))

    def list_usage_limits_pages(input : ListUsageLimitsRequest) : ::Iterator(ListUsageLimitsResponse)
      Paginators::ListUsageLimits.new(self, input)
    end

    define_kwargs_overload(:list_usage_limits_pages, ListUsageLimitsRequest, ::Iterator(ListUsageLimitsResponse))

    def list_usage_limits_each_item(input : ListUsageLimitsRequest) : ::Iterator(UsageLimit)
      list_usage_limits_pages(input).flat_map do |page|
        page.usage_limits || ::Array(UsageLimit?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_usage_limits_each_item, ListUsageLimitsRequest, ::Iterator(UsageLimit))

    def list_workgroups_pages(input : ListWorkgroupsRequest) : ::Iterator(ListWorkgroupsResponse)
      Paginators::ListWorkgroups.new(self, input)
    end

    define_kwargs_overload(:list_workgroups_pages, ListWorkgroupsRequest, ::Iterator(ListWorkgroupsResponse))

    def list_workgroups_each_item(input : ListWorkgroupsRequest) : ::Iterator(Workgroup)
      list_workgroups_pages(input).flat_map do |page|
        page.workgroups || ::Array(Workgroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workgroups_each_item, ListWorkgroupsRequest, ::Iterator(Workgroup))
    OPERATIONS = {
      {name: :create_custom_domain_association, input: CreateCustomDomainAssociationRequest, output: CreateCustomDomainAssociationResponse, kind: :request},
      {name: :create_role_association, input: CreateRoleAssociationRequest, output: CreateRoleAssociationResponse, kind: :request},
      {name: :delete_custom_domain_association, input: DeleteCustomDomainAssociationRequest, output: DeleteCustomDomainAssociationResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_role_association, input: DeleteRoleAssociationRequest, output: DeleteRoleAssociationResponse, kind: :request},
      {name: :get_credentials, input: GetCredentialsRequest, output: GetCredentialsResponse, kind: :request},
      {name: :get_custom_domain_association, input: GetCustomDomainAssociationRequest, output: GetCustomDomainAssociationResponse, kind: :request},
      {name: :get_identity_center_auth_token, input: GetIdentityCenterAuthTokenRequest, output: GetIdentityCenterAuthTokenResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_track, input: GetTrackRequest, output: GetTrackResponse, kind: :request},
      {name: :list_custom_domain_associations, input: ListCustomDomainAssociationsRequest, output: ListCustomDomainAssociationsResponse, kind: :request},
      {name: :list_role_associations, input: ListRoleAssociationsRequest, output: ListRoleAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tracks, input: ListTracksRequest, output: ListTracksResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_custom_domain_association, input: UpdateCustomDomainAssociationRequest, output: UpdateCustomDomainAssociationResponse, kind: :request},
      {name: :create_endpoint_access, input: CreateEndpointAccessRequest, output: CreateEndpointAccessResponse, kind: :request},
      {name: :delete_endpoint_access, input: DeleteEndpointAccessRequest, output: DeleteEndpointAccessResponse, kind: :request},
      {name: :get_endpoint_access, input: GetEndpointAccessRequest, output: GetEndpointAccessResponse, kind: :request},
      {name: :list_endpoint_access, input: ListEndpointAccessRequest, output: ListEndpointAccessResponse, kind: :request},
      {name: :update_endpoint_access, input: UpdateEndpointAccessRequest, output: UpdateEndpointAccessResponse, kind: :request},
      {name: :get_express_configuration, input: GetExpressConfigurationRequest, output: GetExpressConfigurationResponse, kind: :request},
      {name: :update_express_configuration, input: UpdateExpressConfigurationRequest, output: UpdateExpressConfigurationResponse, kind: :request},
      {name: :list_managed_workgroups, input: ListManagedWorkgroupsRequest, output: ListManagedWorkgroupsResponse, kind: :request},
      {name: :get_namespace, input: GetNamespaceRequest, output: GetNamespaceResponse, kind: :request},
      {name: :update_namespace, input: UpdateNamespaceRequest, output: UpdateNamespaceResponse, kind: :request},
      {name: :delete_namespace, input: DeleteNamespaceRequest, output: DeleteNamespaceResponse, kind: :request},
      {name: :create_namespace, input: CreateNamespaceRequest, output: CreateNamespaceResponse, kind: :request},
      {name: :list_namespaces, input: ListNamespacesRequest, output: ListNamespacesResponse, kind: :request},
      {name: :update_lakehouse_configuration, input: UpdateLakehouseConfigurationRequest, output: UpdateLakehouseConfigurationResponse, kind: :request},
      {name: :convert_recovery_point_to_snapshot, input: ConvertRecoveryPointToSnapshotRequest, output: ConvertRecoveryPointToSnapshotResponse, kind: :request},
      {name: :get_recovery_point, input: GetRecoveryPointRequest, output: GetRecoveryPointResponse, kind: :request},
      {name: :list_recovery_points, input: ListRecoveryPointsRequest, output: ListRecoveryPointsResponse, kind: :request},
      {name: :restore_from_recovery_point, input: RestoreFromRecoveryPointRequest, output: RestoreFromRecoveryPointResponse, kind: :request},
      {name: :restore_table_from_recovery_point, input: RestoreTableFromRecoveryPointRequest, output: RestoreTableFromRecoveryPointResponse, kind: :request},
      {name: :create_reservation, input: CreateReservationRequest, output: CreateReservationResponse, kind: :request},
      {name: :get_reservation, input: GetReservationRequest, output: GetReservationResponse, kind: :request},
      {name: :get_reservation_offering, input: GetReservationOfferingRequest, output: GetReservationOfferingResponse, kind: :request},
      {name: :list_reservation_offerings, input: ListReservationOfferingsRequest, output: ListReservationOfferingsResponse, kind: :request},
      {name: :list_reservations, input: ListReservationsRequest, output: ListReservationsResponse, kind: :request},
      {name: :create_scheduled_action, input: CreateScheduledActionRequest, output: CreateScheduledActionResponse, kind: :request},
      {name: :delete_scheduled_action, input: DeleteScheduledActionRequest, output: DeleteScheduledActionResponse, kind: :request},
      {name: :get_scheduled_action, input: GetScheduledActionRequest, output: GetScheduledActionResponse, kind: :request},
      {name: :list_scheduled_actions, input: ListScheduledActionsRequest, output: ListScheduledActionsResponse, kind: :request},
      {name: :update_scheduled_action, input: UpdateScheduledActionRequest, output: UpdateScheduledActionResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotRequest, output: CreateSnapshotResponse, kind: :request},
      {name: :create_snapshot_copy_configuration, input: CreateSnapshotCopyConfigurationRequest, output: CreateSnapshotCopyConfigurationResponse, kind: :request},
      {name: :delete_snapshot, input: DeleteSnapshotRequest, output: DeleteSnapshotResponse, kind: :request},
      {name: :delete_snapshot_copy_configuration, input: DeleteSnapshotCopyConfigurationRequest, output: DeleteSnapshotCopyConfigurationResponse, kind: :request},
      {name: :get_snapshot, input: GetSnapshotRequest, output: GetSnapshotResponse, kind: :request},
      {name: :get_table_restore_status, input: GetTableRestoreStatusRequest, output: GetTableRestoreStatusResponse, kind: :request},
      {name: :list_snapshot_copy_configurations, input: ListSnapshotCopyConfigurationsRequest, output: ListSnapshotCopyConfigurationsResponse, kind: :request},
      {name: :list_snapshots, input: ListSnapshotsRequest, output: ListSnapshotsResponse, kind: :request},
      {name: :list_table_restore_status, input: ListTableRestoreStatusRequest, output: ListTableRestoreStatusResponse, kind: :request},
      {name: :restore_from_snapshot, input: RestoreFromSnapshotRequest, output: RestoreFromSnapshotResponse, kind: :request},
      {name: :restore_table_from_snapshot, input: RestoreTableFromSnapshotRequest, output: RestoreTableFromSnapshotResponse, kind: :request},
      {name: :update_snapshot, input: UpdateSnapshotRequest, output: UpdateSnapshotResponse, kind: :request},
      {name: :update_snapshot_copy_configuration, input: UpdateSnapshotCopyConfigurationRequest, output: UpdateSnapshotCopyConfigurationResponse, kind: :request},
      {name: :create_usage_limit, input: CreateUsageLimitRequest, output: CreateUsageLimitResponse, kind: :request},
      {name: :delete_usage_limit, input: DeleteUsageLimitRequest, output: DeleteUsageLimitResponse, kind: :request},
      {name: :get_usage_limit, input: GetUsageLimitRequest, output: GetUsageLimitResponse, kind: :request},
      {name: :list_usage_limits, input: ListUsageLimitsRequest, output: ListUsageLimitsResponse, kind: :request},
      {name: :update_usage_limit, input: UpdateUsageLimitRequest, output: UpdateUsageLimitResponse, kind: :request},
      {name: :get_workgroup, input: GetWorkgroupRequest, output: GetWorkgroupResponse, kind: :request},
      {name: :update_workgroup, input: UpdateWorkgroupRequest, output: UpdateWorkgroupResponse, kind: :request},
      {name: :delete_workgroup, input: DeleteWorkgroupRequest, output: DeleteWorkgroupResponse, kind: :request},
      {name: :create_workgroup, input: CreateWorkgroupRequest, output: CreateWorkgroupResponse, kind: :request},
      {name: :list_workgroups, input: ListWorkgroupsRequest, output: ListWorkgroupsResponse, kind: :request},
    }
  end
end
