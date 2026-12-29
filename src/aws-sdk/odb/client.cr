require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Odb
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("Odb", "odb", "1.0", config, sdk_id: "odb")
    end

    private RETRYABLE_ERRORS_ACCEPTMARKETPLACEREGISTRATION                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_ASSOCIATEIAMROLETORESOURCE                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DISASSOCIATEIAMROLEFROMRESOURCE                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETOCIONBOARDINGSTATUS                            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_INITIALIZESERVICE                                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASECHARACTERSETS               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEVERSIONS                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTDBSYSTEMSHAPES                                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTFLEXCOMPONENTS                                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTGIMINORVERSIONS                               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTGIVERSIONS                                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTSYSTEMVERSIONS                                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEAUTONOMOUSDATABASEBACKUP                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETAUTONOMOUSDATABASEBACKUP                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEAUTONOMOUSDATABASEBACKUP                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEAUTONOMOUSDATABASEBACKUP                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEBACKUPS                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEAUTONOMOUSDATABASE                          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETAUTONOMOUSDATABASE                             = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEAUTONOMOUSDATABASE                          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEAUTONOMOUSDATABASE                          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASES                           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEAUTONOMOUSDATABASEWALLET                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_FAILOVERAUTONOMOUSDATABASE                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETAUTONOMOUSDATABASEWALLETDETAILS                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASECLONES                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEPEERS                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEREFRESHABLECLONES           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_REBOOTAUTONOMOUSDATABASE                          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_RESTOREAUTONOMOUSDATABASE                         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_SHRINKAUTONOMOUSDATABASE                          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STARTAUTONOMOUSDATABASE                           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STARTAUTONOMOUSDATABASEREFRESH                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STOPAUTONOMOUSDATABASE                            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_SWITCHOVERAUTONOMOUSDATABASE                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATECLOUDAUTONOMOUSVMCLUSTER                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETCLOUDAUTONOMOUSVMCLUSTER                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECLOUDAUTONOMOUSVMCLUSTER                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECLOUDAUTONOMOUSVMCLUSTER                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTCLOUDAUTONOMOUSVMCLUSTERS                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTAUTONOMOUSVIRTUALMACHINES                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATECLOUDEXADATAINFRASTRUCTURE                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETCLOUDEXADATAINFRASTRUCTURE                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECLOUDEXADATAINFRASTRUCTURE                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECLOUDEXADATAINFRASTRUCTURE                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTCLOUDEXADATAINFRASTRUCTURES                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETCLOUDEXADATAINFRASTRUCTUREUNALLOCATEDRESOURCES = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETDBSERVER                                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTDBSERVERS                                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECLOUDEXADATAINFRASTRUCTURESTORAGECAPACITY   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEEXASCALECLOUDEXADATAINFRASTRUCTURE          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATECLOUDVMCLUSTER                              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETCLOUDVMCLUSTER                                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECLOUDVMCLUSTER                              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECLOUDVMCLUSTER                              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTCLOUDVMCLUSTERS                               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_ASSOCIATEVIRTUALMACHINESTOCLOUDVMCLUSTER          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DISASSOCIATEVIRTUALMACHINESFROMCLOUDVMCLUSTER     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETDBNODE                                         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTDBNODES                                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_REBOOTDBNODE                                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STARTDBNODE                                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STOPDBNODE                                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEEXADBVMCLUSTER                              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETEXADBVMCLUSTER                                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEEXADBVMCLUSTER                              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEEXADBVMCLUSTER                              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTEXADBVMCLUSTERS                               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_ASSOCIATEVIRTUALMACHINESTOEXADBVMCLUSTER          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DISASSOCIATEVIRTUALMACHINESFROMEXADBVMCLUSTER     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEEXASCALEDBSTORAGEVAULT                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETEXASCALEDBSTORAGEVAULT                         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEEXASCALEDBSTORAGEVAULT                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEEXASCALEDBSTORAGEVAULT                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTEXASCALEDBSTORAGEVAULTS                       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEODBNETWORK                                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETODBNETWORK                                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEODBNETWORK                                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEODBNETWORK                                  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTODBNETWORKS                                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEODBPEERINGCONNECTION                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETODBPEERINGCONNECTION                           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATEODBPEERINGCONNECTION                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEODBPEERINGCONNECTION                        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTODBPEERINGCONNECTIONS                         = ::Set(::String){"InternalServerException"}
    # Registers the Amazon Web Services Marketplace token for your Amazon
    # Web Services account to activate your Oracle Database@Amazon Web
    # Services subscription.
    json_operation accept_marketplace_registration, "AcceptMarketplaceRegistration", ::AWS::Odb::AcceptMarketplaceRegistrationRequest, ::AWS::Odb::AcceptMarketplaceRegistrationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTMARKETPLACEREGISTRATION}

    # Associates an Amazon Web Services Identity and Access Management (IAM)
    # service role with a specified resource to enable Amazon Web Services
    # service integration.
    json_operation associate_iam_role_to_resource, "AssociateIamRoleToResource", ::AWS::Odb::AssociateIamRoleToResourceRequest, ::AWS::Odb::AssociateIamRoleToResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEIAMROLETORESOURCE}

    # Disassociates an Amazon Web Services Identity and Access Management
    # (IAM) service role from a specified resource to disable Amazon Web
    # Services service integration.
    json_operation disassociate_iam_role_from_resource, "DisassociateIamRoleFromResource", ::AWS::Odb::DisassociateIamRoleFromResourceRequest, ::AWS::Odb::DisassociateIamRoleFromResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEIAMROLEFROMRESOURCE}

    # Returns the tenancy activation link and onboarding status for your
    # Amazon Web Services account.
    json_operation get_oci_onboarding_status, "GetOciOnboardingStatus", ::AWS::Odb::GetOciOnboardingStatusRequest, ::AWS::Odb::GetOciOnboardingStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETOCIONBOARDINGSTATUS}

    # Initializes the ODB service for the first time in an account.
    json_operation initialize_service, "InitializeService", ::AWS::Odb::InitializeServiceRequest, ::AWS::Odb::InitializeServiceResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_INITIALIZESERVICE}

    # Lists the available character sets for Autonomous Databases.
    json_operation list_autonomous_database_character_sets, "ListAutonomousDatabaseCharacterSets", ::AWS::Odb::ListAutonomousDatabaseCharacterSetsRequest, ::AWS::Odb::ListAutonomousDatabaseCharacterSetsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASECHARACTERSETS}

    # Lists the available Oracle Database software versions for Autonomous
    # Databases.
    json_operation list_autonomous_database_versions, "ListAutonomousDatabaseVersions", ::AWS::Odb::ListAutonomousDatabaseVersionsRequest, ::AWS::Odb::ListAutonomousDatabaseVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEVERSIONS}

    # Returns information about the shapes that are available for an Exadata
    # infrastructure.
    json_operation list_db_system_shapes, "ListDbSystemShapes", ::AWS::Odb::ListDbSystemShapesRequest, ::AWS::Odb::ListDbSystemShapesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBSYSTEMSHAPES}

    # Returns information about the flex components that are available for
    # an Exadata infrastructure.
    json_operation list_flex_components, "ListFlexComponents", ::AWS::Odb::ListFlexComponentsRequest, ::AWS::Odb::ListFlexComponentsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFLEXCOMPONENTS}

    # Returns a list of the Oracle Grid Infrastructure (GI) minor versions
    # for the specified major version.
    json_operation list_gi_minor_versions, "ListGiMinorVersions", ::AWS::Odb::ListGiMinorVersionsRequest, ::AWS::Odb::ListGiMinorVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGIMINORVERSIONS}

    # Returns information about Oracle Grid Infrastructure (GI) software
    # versions that are available for a VM cluster for the specified shape.
    json_operation list_gi_versions, "ListGiVersions", ::AWS::Odb::ListGiVersionsRequest, ::AWS::Odb::ListGiVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGIVERSIONS}

    # Returns information about the system versions that are available for a
    # VM cluster for the specified `giVersion` and `shape`.
    json_operation list_system_versions, "ListSystemVersions", ::AWS::Odb::ListSystemVersionsRequest, ::AWS::Odb::ListSystemVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSYSTEMVERSIONS}

    # Returns information about the tags applied to this resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Odb::ListTagsForResourceRequest, ::AWS::Odb::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException]

    # Applies tags to the specified resource.
    json_operation tag_resource, "TagResource", ::AWS::Odb::TagResourceRequest, ::AWS::Odb::TagResourceResponse,
      errors: [ResourceNotFoundException, ServiceQuotaExceededException]

    # Removes tags from the specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::Odb::UntagResourceRequest, ::AWS::Odb::UntagResourceResponse,
      errors: [ResourceNotFoundException]

    # Creates a new backup of the specified Autonomous Database.
    json_operation create_autonomous_database_backup, "CreateAutonomousDatabaseBackup", ::AWS::Odb::CreateAutonomousDatabaseBackupRequest, ::AWS::Odb::CreateAutonomousDatabaseBackupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAUTONOMOUSDATABASEBACKUP},
      idempotency_token: true

    # Gets information about a specific Autonomous Database backup.
    json_operation get_autonomous_database_backup, "GetAutonomousDatabaseBackup", ::AWS::Odb::GetAutonomousDatabaseBackupRequest, ::AWS::Odb::GetAutonomousDatabaseBackupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAUTONOMOUSDATABASEBACKUP}

    # Updates the properties of an Autonomous Database backup.
    json_operation update_autonomous_database_backup, "UpdateAutonomousDatabaseBackup", ::AWS::Odb::UpdateAutonomousDatabaseBackupRequest, ::AWS::Odb::UpdateAutonomousDatabaseBackupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAUTONOMOUSDATABASEBACKUP}

    # Deletes the specified Autonomous Database backup.
    json_operation delete_autonomous_database_backup, "DeleteAutonomousDatabaseBackup", ::AWS::Odb::DeleteAutonomousDatabaseBackupRequest, ::AWS::Odb::DeleteAutonomousDatabaseBackupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAUTONOMOUSDATABASEBACKUP}

    # Lists the backups of the specified Autonomous Database.
    json_operation list_autonomous_database_backups, "ListAutonomousDatabaseBackups", ::AWS::Odb::ListAutonomousDatabaseBackupsRequest, ::AWS::Odb::ListAutonomousDatabaseBackupsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEBACKUPS}

    # Creates a new Autonomous Database.
    json_operation create_autonomous_database, "CreateAutonomousDatabase", ::AWS::Odb::CreateAutonomousDatabaseRequest, ::AWS::Odb::CreateAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAUTONOMOUSDATABASE},
      idempotency_token: true

    # Gets information about a specific Autonomous Database.
    json_operation get_autonomous_database, "GetAutonomousDatabase", ::AWS::Odb::GetAutonomousDatabaseRequest, ::AWS::Odb::GetAutonomousDatabaseResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAUTONOMOUSDATABASE}

    # Updates the properties of an Autonomous Database.
    json_operation update_autonomous_database, "UpdateAutonomousDatabase", ::AWS::Odb::UpdateAutonomousDatabaseRequest, ::AWS::Odb::UpdateAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAUTONOMOUSDATABASE}

    # Deletes the specified Autonomous Database.
    json_operation delete_autonomous_database, "DeleteAutonomousDatabase", ::AWS::Odb::DeleteAutonomousDatabaseRequest, ::AWS::Odb::DeleteAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAUTONOMOUSDATABASE}

    # Returns information about the Autonomous Databases owned by your
    # Amazon Web Services account in the current Amazon Web Services Region.
    json_operation list_autonomous_databases, "ListAutonomousDatabases", ::AWS::Odb::ListAutonomousDatabasesRequest, ::AWS::Odb::ListAutonomousDatabasesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASES}

    # Creates a new wallet for the specified Autonomous Database.
    json_operation create_autonomous_database_wallet, "CreateAutonomousDatabaseWallet", ::AWS::Odb::CreateAutonomousDatabaseWalletRequest, ::AWS::Odb::CreateAutonomousDatabaseWalletResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAUTONOMOUSDATABASEWALLET},
      idempotency_token: true

    # Initiates a failover of the specified Autonomous Database to a standby
    # peer database.
    json_operation failover_autonomous_database, "FailoverAutonomousDatabase", ::AWS::Odb::FailoverAutonomousDatabaseRequest, ::AWS::Odb::FailoverAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_FAILOVERAUTONOMOUSDATABASE}

    # Gets the wallet details for the specified Autonomous Database.
    json_operation get_autonomous_database_wallet_details, "GetAutonomousDatabaseWalletDetails", ::AWS::Odb::GetAutonomousDatabaseWalletDetailsRequest, ::AWS::Odb::GetAutonomousDatabaseWalletDetailsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAUTONOMOUSDATABASEWALLETDETAILS}

    # Lists the clones of the specified Autonomous Database.
    json_operation list_autonomous_database_clones, "ListAutonomousDatabaseClones", ::AWS::Odb::ListAutonomousDatabaseClonesRequest, ::AWS::Odb::ListAutonomousDatabaseClonesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASECLONES}

    # Lists the peer databases of the specified Autonomous Database.
    json_operation list_autonomous_database_peers, "ListAutonomousDatabasePeers", ::AWS::Odb::ListAutonomousDatabasePeersRequest, ::AWS::Odb::ListAutonomousDatabasePeersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEPEERS}

    # Lists the refreshable clones of the specified Autonomous Database.
    json_operation list_autonomous_database_refreshable_clones, "ListAutonomousDatabaseRefreshableClones", ::AWS::Odb::ListAutonomousDatabaseRefreshableClonesRequest, ::AWS::Odb::ListAutonomousDatabaseRefreshableClonesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSDATABASEREFRESHABLECLONES}

    # Reboots the specified Autonomous Database.
    json_operation reboot_autonomous_database, "RebootAutonomousDatabase", ::AWS::Odb::RebootAutonomousDatabaseRequest, ::AWS::Odb::RebootAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REBOOTAUTONOMOUSDATABASE}

    # Restores the specified Autonomous Database to a point in time.
    json_operation restore_autonomous_database, "RestoreAutonomousDatabase", ::AWS::Odb::RestoreAutonomousDatabaseRequest, ::AWS::Odb::RestoreAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTOREAUTONOMOUSDATABASE}

    # Shrinks the storage of the specified Autonomous Database to reclaim
    # unused space.
    json_operation shrink_autonomous_database, "ShrinkAutonomousDatabase", ::AWS::Odb::ShrinkAutonomousDatabaseRequest, ::AWS::Odb::ShrinkAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SHRINKAUTONOMOUSDATABASE}

    # Starts the specified Autonomous Database.
    json_operation start_autonomous_database, "StartAutonomousDatabase", ::AWS::Odb::StartAutonomousDatabaseRequest, ::AWS::Odb::StartAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTAUTONOMOUSDATABASE}

    # Starts a refresh of the specified refreshable clone Autonomous
    # Database with data from its source database. The refresh runs
    # asynchronously. To track its progress, check the `refreshableStatus`
    # of the Autonomous Database.
    json_operation start_autonomous_database_refresh, "StartAutonomousDatabaseRefresh", ::AWS::Odb::StartAutonomousDatabaseRefreshRequest, ::AWS::Odb::StartAutonomousDatabaseRefreshResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTAUTONOMOUSDATABASEREFRESH}

    # Stops the specified Autonomous Database.
    json_operation stop_autonomous_database, "StopAutonomousDatabase", ::AWS::Odb::StopAutonomousDatabaseRequest, ::AWS::Odb::StopAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPAUTONOMOUSDATABASE}

    # Performs a switchover of the specified Autonomous Database to a
    # standby peer database.
    json_operation switchover_autonomous_database, "SwitchoverAutonomousDatabase", ::AWS::Odb::SwitchoverAutonomousDatabaseRequest, ::AWS::Odb::SwitchoverAutonomousDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SWITCHOVERAUTONOMOUSDATABASE}

    # Creates a new Autonomous VM cluster in the specified Exadata
    # infrastructure.
    json_operation create_cloud_autonomous_vm_cluster, "CreateCloudAutonomousVmCluster", ::AWS::Odb::CreateCloudAutonomousVmClusterRequest, ::AWS::Odb::CreateCloudAutonomousVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECLOUDAUTONOMOUSVMCLUSTER},
      idempotency_token: true

    # Gets information about a specific Autonomous VM cluster.
    json_operation get_cloud_autonomous_vm_cluster, "GetCloudAutonomousVmCluster", ::AWS::Odb::GetCloudAutonomousVmClusterRequest, ::AWS::Odb::GetCloudAutonomousVmClusterResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLOUDAUTONOMOUSVMCLUSTER}

    # Updates the properties of the specified Autonomous VM cluster.
    json_operation update_cloud_autonomous_vm_cluster, "UpdateCloudAutonomousVmCluster", ::AWS::Odb::UpdateCloudAutonomousVmClusterRequest, ::AWS::Odb::UpdateCloudAutonomousVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECLOUDAUTONOMOUSVMCLUSTER}

    # Deletes an Autonomous VM cluster.
    json_operation delete_cloud_autonomous_vm_cluster, "DeleteCloudAutonomousVmCluster", ::AWS::Odb::DeleteCloudAutonomousVmClusterRequest, ::AWS::Odb::DeleteCloudAutonomousVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLOUDAUTONOMOUSVMCLUSTER}

    # Lists all Autonomous VM clusters in a specified Cloud Exadata
    # infrastructure.
    json_operation list_cloud_autonomous_vm_clusters, "ListCloudAutonomousVmClusters", ::AWS::Odb::ListCloudAutonomousVmClustersRequest, ::AWS::Odb::ListCloudAutonomousVmClustersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCLOUDAUTONOMOUSVMCLUSTERS}

    # Lists all Autonomous VMs in an Autonomous VM cluster.
    json_operation list_autonomous_virtual_machines, "ListAutonomousVirtualMachines", ::AWS::Odb::ListAutonomousVirtualMachinesRequest, ::AWS::Odb::ListAutonomousVirtualMachinesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAUTONOMOUSVIRTUALMACHINES}

    # Creates an Exadata infrastructure.
    json_operation create_cloud_exadata_infrastructure, "CreateCloudExadataInfrastructure", ::AWS::Odb::CreateCloudExadataInfrastructureRequest, ::AWS::Odb::CreateCloudExadataInfrastructureResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECLOUDEXADATAINFRASTRUCTURE},
      idempotency_token: true

    # Returns information about the specified Exadata infrastructure.
    json_operation get_cloud_exadata_infrastructure, "GetCloudExadataInfrastructure", ::AWS::Odb::GetCloudExadataInfrastructureRequest, ::AWS::Odb::GetCloudExadataInfrastructureResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCLOUDEXADATAINFRASTRUCTURE}

    # Updates the properties of an Exadata infrastructure resource.
    json_operation update_cloud_exadata_infrastructure, "UpdateCloudExadataInfrastructure", ::AWS::Odb::UpdateCloudExadataInfrastructureRequest, ::AWS::Odb::UpdateCloudExadataInfrastructureResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECLOUDEXADATAINFRASTRUCTURE}

    # Deletes the specified Exadata infrastructure. Before you use this
    # operation, make sure to delete all of the VM clusters that are hosted
    # on this Exadata infrastructure.
    json_operation delete_cloud_exadata_infrastructure, "DeleteCloudExadataInfrastructure", ::AWS::Odb::DeleteCloudExadataInfrastructureRequest, ::AWS::Odb::DeleteCloudExadataInfrastructureResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLOUDEXADATAINFRASTRUCTURE}

    # Returns information about the Exadata infrastructures owned by your
    # Amazon Web Services account.
    json_operation list_cloud_exadata_infrastructures, "ListCloudExadataInfrastructures", ::AWS::Odb::ListCloudExadataInfrastructuresRequest, ::AWS::Odb::ListCloudExadataInfrastructuresResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCLOUDEXADATAINFRASTRUCTURES}

    # Retrieves information about unallocated resources in a specified Cloud
    # Exadata Infrastructure.
    json_operation get_cloud_exadata_infrastructure_unallocated_resources, "GetCloudExadataInfrastructureUnallocatedResources", ::AWS::Odb::GetCloudExadataInfrastructureUnallocatedResourcesRequest, ::AWS::Odb::GetCloudExadataInfrastructureUnallocatedResourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCLOUDEXADATAINFRASTRUCTUREUNALLOCATEDRESOURCES}

    # Returns information about the specified database server.
    json_operation get_db_server, "GetDbServer", ::AWS::Odb::GetDbServerRequest, ::AWS::Odb::GetDbServerResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDBSERVER}

    # Returns information about the database servers that belong to the
    # specified Exadata infrastructure.
    json_operation list_db_servers, "ListDbServers", ::AWS::Odb::ListDbServersRequest, ::AWS::Odb::ListDbServersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBSERVERS}

    # Adds storage capacity to the specified Exadata infrastructure.
    json_operation update_cloud_exadata_infrastructure_storage_capacity, "UpdateCloudExadataInfrastructureStorageCapacity", ::AWS::Odb::UpdateCloudExadataInfrastructureStorageCapacityRequest, ::AWS::Odb::UpdateCloudExadataInfrastructureStorageCapacityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECLOUDEXADATAINFRASTRUCTURESTORAGECAPACITY}

    # Configures or updates the Exascale storage on an Exadata
    # infrastructure. After you configure Exascale storage, you can create
    # Exascale storage vaults on the infrastructure and VM clusters that use
    # Exascale storage.
    json_operation update_exascale_cloud_exadata_infrastructure, "UpdateExascaleCloudExadataInfrastructure", ::AWS::Odb::UpdateExascaleCloudExadataInfrastructureRequest, ::AWS::Odb::UpdateExascaleCloudExadataInfrastructureResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEXASCALECLOUDEXADATAINFRASTRUCTURE}

    # Creates a VM cluster on the specified Exadata infrastructure.
    json_operation create_cloud_vm_cluster, "CreateCloudVmCluster", ::AWS::Odb::CreateCloudVmClusterRequest, ::AWS::Odb::CreateCloudVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECLOUDVMCLUSTER},
      idempotency_token: true

    # Returns information about the specified VM cluster.
    json_operation get_cloud_vm_cluster, "GetCloudVmCluster", ::AWS::Odb::GetCloudVmClusterRequest, ::AWS::Odb::GetCloudVmClusterResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCLOUDVMCLUSTER}

    # Updates the properties of the specified VM cluster.
    json_operation update_cloud_vm_cluster, "UpdateCloudVmCluster", ::AWS::Odb::UpdateCloudVmClusterRequest, ::AWS::Odb::UpdateCloudVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECLOUDVMCLUSTER}

    # Deletes the specified VM cluster.
    json_operation delete_cloud_vm_cluster, "DeleteCloudVmCluster", ::AWS::Odb::DeleteCloudVmClusterRequest, ::AWS::Odb::DeleteCloudVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECLOUDVMCLUSTER}

    # Returns information about the VM clusters owned by your Amazon Web
    # Services account or only the ones on the specified Exadata
    # infrastructure.
    json_operation list_cloud_vm_clusters, "ListCloudVmClusters", ::AWS::Odb::ListCloudVmClustersRequest, ::AWS::Odb::ListCloudVmClustersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCLOUDVMCLUSTERS}

    # Adds virtual machines to the specified VM cluster.
    json_operation associate_virtual_machines_to_cloud_vm_cluster, "AssociateVirtualMachinesToCloudVmCluster", ::AWS::Odb::AssociateVirtualMachinesToCloudVmClusterRequest, ::AWS::Odb::AssociateVirtualMachinesToCloudVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEVIRTUALMACHINESTOCLOUDVMCLUSTER}

    # Removes virtual machines from the specified VM cluster.
    json_operation disassociate_virtual_machines_from_cloud_vm_cluster, "DisassociateVirtualMachinesFromCloudVmCluster", ::AWS::Odb::DisassociateVirtualMachinesFromCloudVmClusterRequest, ::AWS::Odb::DisassociateVirtualMachinesFromCloudVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEVIRTUALMACHINESFROMCLOUDVMCLUSTER}

    # Returns information about the specified DB node.
    json_operation get_db_node, "GetDbNode", ::AWS::Odb::GetDbNodeRequest, ::AWS::Odb::GetDbNodeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDBNODE}

    # Returns information about the DB nodes for the specified VM cluster.
    json_operation list_db_nodes, "ListDbNodes", ::AWS::Odb::ListDbNodesRequest, ::AWS::Odb::ListDbNodesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDBNODES}

    # Reboots the specified DB node in a VM cluster.
    json_operation reboot_db_node, "RebootDbNode", ::AWS::Odb::RebootDbNodeRequest, ::AWS::Odb::RebootDbNodeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REBOOTDBNODE}

    # Starts the specified DB node in a VM cluster.
    json_operation start_db_node, "StartDbNode", ::AWS::Odb::StartDbNodeRequest, ::AWS::Odb::StartDbNodeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTDBNODE}

    # Stops the specified DB node in a VM cluster.
    json_operation stop_db_node, "StopDbNode", ::AWS::Odb::StopDbNodeRequest, ::AWS::Odb::StopDbNodeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPDBNODE}

    # Creates an Exascale VM cluster.
    json_operation create_exadb_vm_cluster, "CreateExadbVmCluster", ::AWS::Odb::CreateExadbVmClusterRequest, ::AWS::Odb::CreateExadbVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEEXADBVMCLUSTER},
      idempotency_token: true

    # Returns information about the specified Exascale VM cluster.
    json_operation get_exadb_vm_cluster, "GetExadbVmCluster", ::AWS::Odb::GetExadbVmClusterRequest, ::AWS::Odb::GetExadbVmClusterResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETEXADBVMCLUSTER}

    # Updates the specified Exascale VM cluster.
    json_operation update_exadb_vm_cluster, "UpdateExadbVmCluster", ::AWS::Odb::UpdateExadbVmClusterRequest, ::AWS::Odb::UpdateExadbVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEXADBVMCLUSTER}

    # Deletes the specified Exascale VM cluster.
    json_operation delete_exadb_vm_cluster, "DeleteExadbVmCluster", ::AWS::Odb::DeleteExadbVmClusterRequest, ::AWS::Odb::DeleteExadbVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEXADBVMCLUSTER}

    # Returns information about the Exascale VM clusters owned by your
    # Amazon Web Services account.
    json_operation list_exadb_vm_clusters, "ListExadbVmClusters", ::AWS::Odb::ListExadbVmClustersRequest, ::AWS::Odb::ListExadbVmClustersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEXADBVMCLUSTERS}

    # Adds virtual machines to the specified Exascale VM cluster.
    json_operation associate_virtual_machines_to_exadb_vm_cluster, "AssociateVirtualMachinesToExadbVmCluster", ::AWS::Odb::AssociateVirtualMachinesToExadbVmClusterRequest, ::AWS::Odb::AssociateVirtualMachinesToExadbVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEVIRTUALMACHINESTOEXADBVMCLUSTER}

    # Removes virtual machines from the specified Exascale VM cluster.
    json_operation disassociate_virtual_machines_from_exadb_vm_cluster, "DisassociateVirtualMachinesFromExadbVmCluster", ::AWS::Odb::DisassociateVirtualMachinesFromExadbVmClusterRequest, ::AWS::Odb::DisassociateVirtualMachinesFromExadbVmClusterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEVIRTUALMACHINESFROMEXADBVMCLUSTER}

    # Creates an Exascale storage vault.
    #
    # To create the Exascale storage vault on dedicated Exadata
    # infrastructure, specify `cloudExadataInfrastructureId`.
    json_operation create_exascale_db_storage_vault, "CreateExascaleDbStorageVault", ::AWS::Odb::CreateExascaleDbStorageVaultRequest, ::AWS::Odb::CreateExascaleDbStorageVaultResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEEXASCALEDBSTORAGEVAULT},
      idempotency_token: true

    # Returns information about the specified Exascale storage vault.
    json_operation get_exascale_db_storage_vault, "GetExascaleDbStorageVault", ::AWS::Odb::GetExascaleDbStorageVaultRequest, ::AWS::Odb::GetExascaleDbStorageVaultResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETEXASCALEDBSTORAGEVAULT}

    # Updates the specified Exascale storage vault.
    json_operation update_exascale_db_storage_vault, "UpdateExascaleDbStorageVault", ::AWS::Odb::UpdateExascaleDbStorageVaultRequest, ::AWS::Odb::UpdateExascaleDbStorageVaultResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEXASCALEDBSTORAGEVAULT}

    # Deletes the specified Exascale storage vault.
    json_operation delete_exascale_db_storage_vault, "DeleteExascaleDbStorageVault", ::AWS::Odb::DeleteExascaleDbStorageVaultRequest, ::AWS::Odb::DeleteExascaleDbStorageVaultResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEXASCALEDBSTORAGEVAULT}

    # Returns information about the Exascale storage vaults owned by your
    # Amazon Web Services account.
    json_operation list_exascale_db_storage_vaults, "ListExascaleDbStorageVaults", ::AWS::Odb::ListExascaleDbStorageVaultsRequest, ::AWS::Odb::ListExascaleDbStorageVaultsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEXASCALEDBSTORAGEVAULTS}

    # Creates an ODB network.
    json_operation create_odb_network, "CreateOdbNetwork", ::AWS::Odb::CreateOdbNetworkRequest, ::AWS::Odb::CreateOdbNetworkResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEODBNETWORK},
      idempotency_token: true

    # Returns information about the specified ODB network.
    json_operation get_odb_network, "GetOdbNetwork", ::AWS::Odb::GetOdbNetworkRequest, ::AWS::Odb::GetOdbNetworkResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETODBNETWORK}

    # Updates properties of a specified ODB network.
    json_operation update_odb_network, "UpdateOdbNetwork", ::AWS::Odb::UpdateOdbNetworkRequest, ::AWS::Odb::UpdateOdbNetworkResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEODBNETWORK}

    # Deletes the specified ODB network.
    json_operation delete_odb_network, "DeleteOdbNetwork", ::AWS::Odb::DeleteOdbNetworkRequest, ::AWS::Odb::DeleteOdbNetworkResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEODBNETWORK}

    # Returns information about the ODB networks owned by your Amazon Web
    # Services account.
    json_operation list_odb_networks, "ListOdbNetworks", ::AWS::Odb::ListOdbNetworksRequest, ::AWS::Odb::ListOdbNetworksResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTODBNETWORKS}

    # Creates a peering connection between an ODB network and a VPC.
    #
    # A peering connection enables private connectivity between the networks
    # for application-tier communication.
    json_operation create_odb_peering_connection, "CreateOdbPeeringConnection", ::AWS::Odb::CreateOdbPeeringConnectionRequest, ::AWS::Odb::CreateOdbPeeringConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEODBPEERINGCONNECTION},
      idempotency_token: true

    # Retrieves information about an ODB peering connection.
    json_operation get_odb_peering_connection, "GetOdbPeeringConnection", ::AWS::Odb::GetOdbPeeringConnectionRequest, ::AWS::Odb::GetOdbPeeringConnectionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETODBPEERINGCONNECTION}

    # Modifies the settings of an Oracle Database@Amazon Web Services
    # peering connection. You can update the display name and add or remove
    # CIDR blocks from the peering connection.
    json_operation update_odb_peering_connection, "UpdateOdbPeeringConnection", ::AWS::Odb::UpdateOdbPeeringConnectionRequest, ::AWS::Odb::UpdateOdbPeeringConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEODBPEERINGCONNECTION}

    # Deletes an ODB peering connection.
    #
    # When you delete an ODB peering connection, the underlying VPC peering
    # connection is also deleted.
    json_operation delete_odb_peering_connection, "DeleteOdbPeeringConnection", ::AWS::Odb::DeleteOdbPeeringConnectionRequest, ::AWS::Odb::DeleteOdbPeeringConnectionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEODBPEERINGCONNECTION}

    # Lists all ODB peering connections or those associated with a specific
    # ODB network.
    json_operation list_odb_peering_connections, "ListOdbPeeringConnections", ::AWS::Odb::ListOdbPeeringConnectionsRequest, ::AWS::Odb::ListOdbPeeringConnectionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTODBPEERINGCONNECTIONS}

    def list_autonomous_database_character_sets_pages(input : ListAutonomousDatabaseCharacterSetsRequest) : ::Iterator(ListAutonomousDatabaseCharacterSetsResponse)
      Paginators::ListAutonomousDatabaseCharacterSets.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_database_character_sets_pages, ListAutonomousDatabaseCharacterSetsRequest, ::Iterator(ListAutonomousDatabaseCharacterSetsResponse))

    def list_autonomous_database_character_sets_each_item(input : ListAutonomousDatabaseCharacterSetsRequest) : ::Iterator(AutonomousDatabaseCharacterSetSummary)
      list_autonomous_database_character_sets_pages(input).flat_map do |page|
        page.autonomous_database_character_sets || ::Array(AutonomousDatabaseCharacterSetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_database_character_sets_each_item, ListAutonomousDatabaseCharacterSetsRequest, ::Iterator(AutonomousDatabaseCharacterSetSummary))

    def list_autonomous_database_versions_pages(input : ListAutonomousDatabaseVersionsRequest) : ::Iterator(ListAutonomousDatabaseVersionsResponse)
      Paginators::ListAutonomousDatabaseVersions.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_database_versions_pages, ListAutonomousDatabaseVersionsRequest, ::Iterator(ListAutonomousDatabaseVersionsResponse))

    def list_autonomous_database_versions_each_item(input : ListAutonomousDatabaseVersionsRequest) : ::Iterator(AutonomousDatabaseVersionSummary)
      list_autonomous_database_versions_pages(input).flat_map do |page|
        page.autonomous_database_versions || ::Array(AutonomousDatabaseVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_database_versions_each_item, ListAutonomousDatabaseVersionsRequest, ::Iterator(AutonomousDatabaseVersionSummary))

    def list_db_system_shapes_pages(input : ListDbSystemShapesRequest) : ::Iterator(ListDbSystemShapesResponse)
      Paginators::ListDbSystemShapes.new(self, input)
    end

    define_kwargs_overload(:list_db_system_shapes_pages, ListDbSystemShapesRequest, ::Iterator(ListDbSystemShapesResponse))

    def list_db_system_shapes_each_item(input : ListDbSystemShapesRequest) : ::Iterator(DbSystemShapeSummary)
      list_db_system_shapes_pages(input).flat_map do |page|
        page.db_system_shapes || ::Array(DbSystemShapeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_system_shapes_each_item, ListDbSystemShapesRequest, ::Iterator(DbSystemShapeSummary))

    def list_flex_components_pages(input : ListFlexComponentsRequest) : ::Iterator(ListFlexComponentsResponse)
      Paginators::ListFlexComponents.new(self, input)
    end

    define_kwargs_overload(:list_flex_components_pages, ListFlexComponentsRequest, ::Iterator(ListFlexComponentsResponse))

    def list_flex_components_each_item(input : ListFlexComponentsRequest) : ::Iterator(FlexComponentSummary)
      list_flex_components_pages(input).flat_map do |page|
        page.flex_components || ::Array(FlexComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flex_components_each_item, ListFlexComponentsRequest, ::Iterator(FlexComponentSummary))

    def list_gi_minor_versions_pages(input : ListGiMinorVersionsRequest) : ::Iterator(ListGiMinorVersionsResponse)
      Paginators::ListGiMinorVersions.new(self, input)
    end

    define_kwargs_overload(:list_gi_minor_versions_pages, ListGiMinorVersionsRequest, ::Iterator(ListGiMinorVersionsResponse))

    def list_gi_minor_versions_each_item(input : ListGiMinorVersionsRequest) : ::Iterator(GiMinorVersionSummary)
      list_gi_minor_versions_pages(input).flat_map do |page|
        page.gi_minor_versions || ::Array(GiMinorVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gi_minor_versions_each_item, ListGiMinorVersionsRequest, ::Iterator(GiMinorVersionSummary))

    def list_gi_versions_pages(input : ListGiVersionsRequest) : ::Iterator(ListGiVersionsResponse)
      Paginators::ListGiVersions.new(self, input)
    end

    define_kwargs_overload(:list_gi_versions_pages, ListGiVersionsRequest, ::Iterator(ListGiVersionsResponse))

    def list_gi_versions_each_item(input : ListGiVersionsRequest) : ::Iterator(GiVersionSummary)
      list_gi_versions_pages(input).flat_map do |page|
        page.gi_versions || ::Array(GiVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gi_versions_each_item, ListGiVersionsRequest, ::Iterator(GiVersionSummary))

    def list_system_versions_pages(input : ListSystemVersionsRequest) : ::Iterator(ListSystemVersionsResponse)
      Paginators::ListSystemVersions.new(self, input)
    end

    define_kwargs_overload(:list_system_versions_pages, ListSystemVersionsRequest, ::Iterator(ListSystemVersionsResponse))

    def list_system_versions_each_item(input : ListSystemVersionsRequest) : ::Iterator(SystemVersionSummary)
      list_system_versions_pages(input).flat_map do |page|
        page.system_versions || ::Array(SystemVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_system_versions_each_item, ListSystemVersionsRequest, ::Iterator(SystemVersionSummary))

    def list_autonomous_database_backups_pages(input : ListAutonomousDatabaseBackupsRequest) : ::Iterator(ListAutonomousDatabaseBackupsResponse)
      Paginators::ListAutonomousDatabaseBackups.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_database_backups_pages, ListAutonomousDatabaseBackupsRequest, ::Iterator(ListAutonomousDatabaseBackupsResponse))

    def list_autonomous_database_backups_each_item(input : ListAutonomousDatabaseBackupsRequest) : ::Iterator(AutonomousDatabaseBackupSummary)
      list_autonomous_database_backups_pages(input).flat_map do |page|
        page.autonomous_database_backups || ::Array(AutonomousDatabaseBackupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_database_backups_each_item, ListAutonomousDatabaseBackupsRequest, ::Iterator(AutonomousDatabaseBackupSummary))

    def list_autonomous_databases_pages(input : ListAutonomousDatabasesRequest) : ::Iterator(ListAutonomousDatabasesResponse)
      Paginators::ListAutonomousDatabases.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_databases_pages, ListAutonomousDatabasesRequest, ::Iterator(ListAutonomousDatabasesResponse))

    def list_autonomous_databases_each_item(input : ListAutonomousDatabasesRequest) : ::Iterator(AutonomousDatabaseSummary)
      list_autonomous_databases_pages(input).flat_map do |page|
        page.autonomous_databases || ::Array(AutonomousDatabaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_databases_each_item, ListAutonomousDatabasesRequest, ::Iterator(AutonomousDatabaseSummary))

    def list_autonomous_database_clones_pages(input : ListAutonomousDatabaseClonesRequest) : ::Iterator(ListAutonomousDatabaseClonesResponse)
      Paginators::ListAutonomousDatabaseClones.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_database_clones_pages, ListAutonomousDatabaseClonesRequest, ::Iterator(ListAutonomousDatabaseClonesResponse))

    def list_autonomous_database_clones_each_item(input : ListAutonomousDatabaseClonesRequest) : ::Iterator(AutonomousDatabaseSummary)
      list_autonomous_database_clones_pages(input).flat_map do |page|
        page.autonomous_database_clones || ::Array(AutonomousDatabaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_database_clones_each_item, ListAutonomousDatabaseClonesRequest, ::Iterator(AutonomousDatabaseSummary))

    def list_autonomous_database_peers_pages(input : ListAutonomousDatabasePeersRequest) : ::Iterator(ListAutonomousDatabasePeersResponse)
      Paginators::ListAutonomousDatabasePeers.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_database_peers_pages, ListAutonomousDatabasePeersRequest, ::Iterator(ListAutonomousDatabasePeersResponse))

    def list_autonomous_database_peers_each_item(input : ListAutonomousDatabasePeersRequest) : ::Iterator(AutonomousDatabasePeerSummary)
      list_autonomous_database_peers_pages(input).flat_map do |page|
        page.autonomous_database_peers || ::Array(AutonomousDatabasePeerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_database_peers_each_item, ListAutonomousDatabasePeersRequest, ::Iterator(AutonomousDatabasePeerSummary))

    def list_autonomous_database_refreshable_clones_pages(input : ListAutonomousDatabaseRefreshableClonesRequest) : ::Iterator(ListAutonomousDatabaseRefreshableClonesResponse)
      Paginators::ListAutonomousDatabaseRefreshableClones.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_database_refreshable_clones_pages, ListAutonomousDatabaseRefreshableClonesRequest, ::Iterator(ListAutonomousDatabaseRefreshableClonesResponse))

    def list_autonomous_database_refreshable_clones_each_item(input : ListAutonomousDatabaseRefreshableClonesRequest) : ::Iterator(AutonomousDatabaseRefreshableCloneSummary)
      list_autonomous_database_refreshable_clones_pages(input).flat_map do |page|
        page.autonomous_database_refreshable_clones || ::Array(AutonomousDatabaseRefreshableCloneSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_database_refreshable_clones_each_item, ListAutonomousDatabaseRefreshableClonesRequest, ::Iterator(AutonomousDatabaseRefreshableCloneSummary))

    def list_cloud_autonomous_vm_clusters_pages(input : ListCloudAutonomousVmClustersRequest) : ::Iterator(ListCloudAutonomousVmClustersResponse)
      Paginators::ListCloudAutonomousVmClusters.new(self, input)
    end

    define_kwargs_overload(:list_cloud_autonomous_vm_clusters_pages, ListCloudAutonomousVmClustersRequest, ::Iterator(ListCloudAutonomousVmClustersResponse))

    def list_cloud_autonomous_vm_clusters_each_item(input : ListCloudAutonomousVmClustersRequest) : ::Iterator(CloudAutonomousVmClusterSummary)
      list_cloud_autonomous_vm_clusters_pages(input).flat_map do |page|
        page.cloud_autonomous_vm_clusters || ::Array(CloudAutonomousVmClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_autonomous_vm_clusters_each_item, ListCloudAutonomousVmClustersRequest, ::Iterator(CloudAutonomousVmClusterSummary))

    def list_autonomous_virtual_machines_pages(input : ListAutonomousVirtualMachinesRequest) : ::Iterator(ListAutonomousVirtualMachinesResponse)
      Paginators::ListAutonomousVirtualMachines.new(self, input)
    end

    define_kwargs_overload(:list_autonomous_virtual_machines_pages, ListAutonomousVirtualMachinesRequest, ::Iterator(ListAutonomousVirtualMachinesResponse))

    def list_autonomous_virtual_machines_each_item(input : ListAutonomousVirtualMachinesRequest) : ::Iterator(AutonomousVirtualMachineSummary)
      list_autonomous_virtual_machines_pages(input).flat_map do |page|
        page.autonomous_virtual_machines || ::Array(AutonomousVirtualMachineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autonomous_virtual_machines_each_item, ListAutonomousVirtualMachinesRequest, ::Iterator(AutonomousVirtualMachineSummary))

    def list_cloud_exadata_infrastructures_pages(input : ListCloudExadataInfrastructuresRequest) : ::Iterator(ListCloudExadataInfrastructuresResponse)
      Paginators::ListCloudExadataInfrastructures.new(self, input)
    end

    define_kwargs_overload(:list_cloud_exadata_infrastructures_pages, ListCloudExadataInfrastructuresRequest, ::Iterator(ListCloudExadataInfrastructuresResponse))

    def list_cloud_exadata_infrastructures_each_item(input : ListCloudExadataInfrastructuresRequest) : ::Iterator(CloudExadataInfrastructureSummary)
      list_cloud_exadata_infrastructures_pages(input).flat_map do |page|
        page.cloud_exadata_infrastructures || ::Array(CloudExadataInfrastructureSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_exadata_infrastructures_each_item, ListCloudExadataInfrastructuresRequest, ::Iterator(CloudExadataInfrastructureSummary))

    def list_db_servers_pages(input : ListDbServersRequest) : ::Iterator(ListDbServersResponse)
      Paginators::ListDbServers.new(self, input)
    end

    define_kwargs_overload(:list_db_servers_pages, ListDbServersRequest, ::Iterator(ListDbServersResponse))

    def list_db_servers_each_item(input : ListDbServersRequest) : ::Iterator(DbServerSummary)
      list_db_servers_pages(input).flat_map do |page|
        page.db_servers || ::Array(DbServerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_servers_each_item, ListDbServersRequest, ::Iterator(DbServerSummary))

    def list_cloud_vm_clusters_pages(input : ListCloudVmClustersRequest) : ::Iterator(ListCloudVmClustersResponse)
      Paginators::ListCloudVmClusters.new(self, input)
    end

    define_kwargs_overload(:list_cloud_vm_clusters_pages, ListCloudVmClustersRequest, ::Iterator(ListCloudVmClustersResponse))

    def list_cloud_vm_clusters_each_item(input : ListCloudVmClustersRequest) : ::Iterator(CloudVmClusterSummary)
      list_cloud_vm_clusters_pages(input).flat_map do |page|
        page.cloud_vm_clusters || ::Array(CloudVmClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_vm_clusters_each_item, ListCloudVmClustersRequest, ::Iterator(CloudVmClusterSummary))

    def list_db_nodes_pages(input : ListDbNodesRequest) : ::Iterator(ListDbNodesResponse)
      Paginators::ListDbNodes.new(self, input)
    end

    define_kwargs_overload(:list_db_nodes_pages, ListDbNodesRequest, ::Iterator(ListDbNodesResponse))

    def list_db_nodes_each_item(input : ListDbNodesRequest) : ::Iterator(DbNodeSummary)
      list_db_nodes_pages(input).flat_map do |page|
        page.db_nodes || ::Array(DbNodeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_db_nodes_each_item, ListDbNodesRequest, ::Iterator(DbNodeSummary))

    def list_exadb_vm_clusters_pages(input : ListExadbVmClustersRequest) : ::Iterator(ListExadbVmClustersResponse)
      Paginators::ListExadbVmClusters.new(self, input)
    end

    define_kwargs_overload(:list_exadb_vm_clusters_pages, ListExadbVmClustersRequest, ::Iterator(ListExadbVmClustersResponse))

    def list_exadb_vm_clusters_each_item(input : ListExadbVmClustersRequest) : ::Iterator(ExadbVmClusterSummary)
      list_exadb_vm_clusters_pages(input).flat_map do |page|
        page.exadb_vm_clusters || ::Array(ExadbVmClusterSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exadb_vm_clusters_each_item, ListExadbVmClustersRequest, ::Iterator(ExadbVmClusterSummary))

    def list_exascale_db_storage_vaults_pages(input : ListExascaleDbStorageVaultsRequest) : ::Iterator(ListExascaleDbStorageVaultsResponse)
      Paginators::ListExascaleDbStorageVaults.new(self, input)
    end

    define_kwargs_overload(:list_exascale_db_storage_vaults_pages, ListExascaleDbStorageVaultsRequest, ::Iterator(ListExascaleDbStorageVaultsResponse))

    def list_exascale_db_storage_vaults_each_item(input : ListExascaleDbStorageVaultsRequest) : ::Iterator(ExascaleDbStorageVaultSummary)
      list_exascale_db_storage_vaults_pages(input).flat_map do |page|
        page.exascale_db_storage_vaults || ::Array(ExascaleDbStorageVaultSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exascale_db_storage_vaults_each_item, ListExascaleDbStorageVaultsRequest, ::Iterator(ExascaleDbStorageVaultSummary))

    def list_odb_networks_pages(input : ListOdbNetworksRequest) : ::Iterator(ListOdbNetworksResponse)
      Paginators::ListOdbNetworks.new(self, input)
    end

    define_kwargs_overload(:list_odb_networks_pages, ListOdbNetworksRequest, ::Iterator(ListOdbNetworksResponse))

    def list_odb_networks_each_item(input : ListOdbNetworksRequest) : ::Iterator(OdbNetworkSummary)
      list_odb_networks_pages(input).flat_map do |page|
        page.odb_networks || ::Array(OdbNetworkSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_odb_networks_each_item, ListOdbNetworksRequest, ::Iterator(OdbNetworkSummary))

    def list_odb_peering_connections_pages(input : ListOdbPeeringConnectionsRequest) : ::Iterator(ListOdbPeeringConnectionsResponse)
      Paginators::ListOdbPeeringConnections.new(self, input)
    end

    define_kwargs_overload(:list_odb_peering_connections_pages, ListOdbPeeringConnectionsRequest, ::Iterator(ListOdbPeeringConnectionsResponse))

    def list_odb_peering_connections_each_item(input : ListOdbPeeringConnectionsRequest) : ::Iterator(OdbPeeringConnectionSummary)
      list_odb_peering_connections_pages(input).flat_map do |page|
        page.odb_peering_connections || ::Array(OdbPeeringConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_odb_peering_connections_each_item, ListOdbPeeringConnectionsRequest, ::Iterator(OdbPeeringConnectionSummary))
    OPERATIONS = {
      {name: :accept_marketplace_registration, input: AcceptMarketplaceRegistrationRequest, output: AcceptMarketplaceRegistrationResponse, kind: :request},
      {name: :associate_iam_role_to_resource, input: AssociateIamRoleToResourceRequest, output: AssociateIamRoleToResourceResponse, kind: :request},
      {name: :disassociate_iam_role_from_resource, input: DisassociateIamRoleFromResourceRequest, output: DisassociateIamRoleFromResourceResponse, kind: :request},
      {name: :get_oci_onboarding_status, input: GetOciOnboardingStatusRequest, output: GetOciOnboardingStatusResponse, kind: :request},
      {name: :initialize_service, input: InitializeServiceRequest, output: InitializeServiceResponse, kind: :request},
      {name: :list_autonomous_database_character_sets, input: ListAutonomousDatabaseCharacterSetsRequest, output: ListAutonomousDatabaseCharacterSetsResponse, kind: :request},
      {name: :list_autonomous_database_versions, input: ListAutonomousDatabaseVersionsRequest, output: ListAutonomousDatabaseVersionsResponse, kind: :request},
      {name: :list_db_system_shapes, input: ListDbSystemShapesRequest, output: ListDbSystemShapesResponse, kind: :request},
      {name: :list_flex_components, input: ListFlexComponentsRequest, output: ListFlexComponentsResponse, kind: :request},
      {name: :list_gi_minor_versions, input: ListGiMinorVersionsRequest, output: ListGiMinorVersionsResponse, kind: :request},
      {name: :list_gi_versions, input: ListGiVersionsRequest, output: ListGiVersionsResponse, kind: :request},
      {name: :list_system_versions, input: ListSystemVersionsRequest, output: ListSystemVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_autonomous_database_backup, input: CreateAutonomousDatabaseBackupRequest, output: CreateAutonomousDatabaseBackupResponse, kind: :request},
      {name: :get_autonomous_database_backup, input: GetAutonomousDatabaseBackupRequest, output: GetAutonomousDatabaseBackupResponse, kind: :request},
      {name: :update_autonomous_database_backup, input: UpdateAutonomousDatabaseBackupRequest, output: UpdateAutonomousDatabaseBackupResponse, kind: :request},
      {name: :delete_autonomous_database_backup, input: DeleteAutonomousDatabaseBackupRequest, output: DeleteAutonomousDatabaseBackupResponse, kind: :request},
      {name: :list_autonomous_database_backups, input: ListAutonomousDatabaseBackupsRequest, output: ListAutonomousDatabaseBackupsResponse, kind: :request},
      {name: :create_autonomous_database, input: CreateAutonomousDatabaseRequest, output: CreateAutonomousDatabaseResponse, kind: :request},
      {name: :get_autonomous_database, input: GetAutonomousDatabaseRequest, output: GetAutonomousDatabaseResponse, kind: :request},
      {name: :update_autonomous_database, input: UpdateAutonomousDatabaseRequest, output: UpdateAutonomousDatabaseResponse, kind: :request},
      {name: :delete_autonomous_database, input: DeleteAutonomousDatabaseRequest, output: DeleteAutonomousDatabaseResponse, kind: :request},
      {name: :list_autonomous_databases, input: ListAutonomousDatabasesRequest, output: ListAutonomousDatabasesResponse, kind: :request},
      {name: :create_autonomous_database_wallet, input: CreateAutonomousDatabaseWalletRequest, output: CreateAutonomousDatabaseWalletResponse, kind: :request},
      {name: :failover_autonomous_database, input: FailoverAutonomousDatabaseRequest, output: FailoverAutonomousDatabaseResponse, kind: :request},
      {name: :get_autonomous_database_wallet_details, input: GetAutonomousDatabaseWalletDetailsRequest, output: GetAutonomousDatabaseWalletDetailsResponse, kind: :request},
      {name: :list_autonomous_database_clones, input: ListAutonomousDatabaseClonesRequest, output: ListAutonomousDatabaseClonesResponse, kind: :request},
      {name: :list_autonomous_database_peers, input: ListAutonomousDatabasePeersRequest, output: ListAutonomousDatabasePeersResponse, kind: :request},
      {name: :list_autonomous_database_refreshable_clones, input: ListAutonomousDatabaseRefreshableClonesRequest, output: ListAutonomousDatabaseRefreshableClonesResponse, kind: :request},
      {name: :reboot_autonomous_database, input: RebootAutonomousDatabaseRequest, output: RebootAutonomousDatabaseResponse, kind: :request},
      {name: :restore_autonomous_database, input: RestoreAutonomousDatabaseRequest, output: RestoreAutonomousDatabaseResponse, kind: :request},
      {name: :shrink_autonomous_database, input: ShrinkAutonomousDatabaseRequest, output: ShrinkAutonomousDatabaseResponse, kind: :request},
      {name: :start_autonomous_database, input: StartAutonomousDatabaseRequest, output: StartAutonomousDatabaseResponse, kind: :request},
      {name: :start_autonomous_database_refresh, input: StartAutonomousDatabaseRefreshRequest, output: StartAutonomousDatabaseRefreshResponse, kind: :request},
      {name: :stop_autonomous_database, input: StopAutonomousDatabaseRequest, output: StopAutonomousDatabaseResponse, kind: :request},
      {name: :switchover_autonomous_database, input: SwitchoverAutonomousDatabaseRequest, output: SwitchoverAutonomousDatabaseResponse, kind: :request},
      {name: :create_cloud_autonomous_vm_cluster, input: CreateCloudAutonomousVmClusterRequest, output: CreateCloudAutonomousVmClusterResponse, kind: :request},
      {name: :get_cloud_autonomous_vm_cluster, input: GetCloudAutonomousVmClusterRequest, output: GetCloudAutonomousVmClusterResponse, kind: :request},
      {name: :update_cloud_autonomous_vm_cluster, input: UpdateCloudAutonomousVmClusterRequest, output: UpdateCloudAutonomousVmClusterResponse, kind: :request},
      {name: :delete_cloud_autonomous_vm_cluster, input: DeleteCloudAutonomousVmClusterRequest, output: DeleteCloudAutonomousVmClusterResponse, kind: :request},
      {name: :list_cloud_autonomous_vm_clusters, input: ListCloudAutonomousVmClustersRequest, output: ListCloudAutonomousVmClustersResponse, kind: :request},
      {name: :list_autonomous_virtual_machines, input: ListAutonomousVirtualMachinesRequest, output: ListAutonomousVirtualMachinesResponse, kind: :request},
      {name: :create_cloud_exadata_infrastructure, input: CreateCloudExadataInfrastructureRequest, output: CreateCloudExadataInfrastructureResponse, kind: :request},
      {name: :get_cloud_exadata_infrastructure, input: GetCloudExadataInfrastructureRequest, output: GetCloudExadataInfrastructureResponse, kind: :request},
      {name: :update_cloud_exadata_infrastructure, input: UpdateCloudExadataInfrastructureRequest, output: UpdateCloudExadataInfrastructureResponse, kind: :request},
      {name: :delete_cloud_exadata_infrastructure, input: DeleteCloudExadataInfrastructureRequest, output: DeleteCloudExadataInfrastructureResponse, kind: :request},
      {name: :list_cloud_exadata_infrastructures, input: ListCloudExadataInfrastructuresRequest, output: ListCloudExadataInfrastructuresResponse, kind: :request},
      {name: :get_cloud_exadata_infrastructure_unallocated_resources, input: GetCloudExadataInfrastructureUnallocatedResourcesRequest, output: GetCloudExadataInfrastructureUnallocatedResourcesResponse, kind: :request},
      {name: :get_db_server, input: GetDbServerRequest, output: GetDbServerResponse, kind: :request},
      {name: :list_db_servers, input: ListDbServersRequest, output: ListDbServersResponse, kind: :request},
      {name: :update_cloud_exadata_infrastructure_storage_capacity, input: UpdateCloudExadataInfrastructureStorageCapacityRequest, output: UpdateCloudExadataInfrastructureStorageCapacityResponse, kind: :request},
      {name: :update_exascale_cloud_exadata_infrastructure, input: UpdateExascaleCloudExadataInfrastructureRequest, output: UpdateExascaleCloudExadataInfrastructureResponse, kind: :request},
      {name: :create_cloud_vm_cluster, input: CreateCloudVmClusterRequest, output: CreateCloudVmClusterResponse, kind: :request},
      {name: :get_cloud_vm_cluster, input: GetCloudVmClusterRequest, output: GetCloudVmClusterResponse, kind: :request},
      {name: :update_cloud_vm_cluster, input: UpdateCloudVmClusterRequest, output: UpdateCloudVmClusterResponse, kind: :request},
      {name: :delete_cloud_vm_cluster, input: DeleteCloudVmClusterRequest, output: DeleteCloudVmClusterResponse, kind: :request},
      {name: :list_cloud_vm_clusters, input: ListCloudVmClustersRequest, output: ListCloudVmClustersResponse, kind: :request},
      {name: :associate_virtual_machines_to_cloud_vm_cluster, input: AssociateVirtualMachinesToCloudVmClusterRequest, output: AssociateVirtualMachinesToCloudVmClusterResponse, kind: :request},
      {name: :disassociate_virtual_machines_from_cloud_vm_cluster, input: DisassociateVirtualMachinesFromCloudVmClusterRequest, output: DisassociateVirtualMachinesFromCloudVmClusterResponse, kind: :request},
      {name: :get_db_node, input: GetDbNodeRequest, output: GetDbNodeResponse, kind: :request},
      {name: :list_db_nodes, input: ListDbNodesRequest, output: ListDbNodesResponse, kind: :request},
      {name: :reboot_db_node, input: RebootDbNodeRequest, output: RebootDbNodeResponse, kind: :request},
      {name: :start_db_node, input: StartDbNodeRequest, output: StartDbNodeResponse, kind: :request},
      {name: :stop_db_node, input: StopDbNodeRequest, output: StopDbNodeResponse, kind: :request},
      {name: :create_exadb_vm_cluster, input: CreateExadbVmClusterRequest, output: CreateExadbVmClusterResponse, kind: :request},
      {name: :get_exadb_vm_cluster, input: GetExadbVmClusterRequest, output: GetExadbVmClusterResponse, kind: :request},
      {name: :update_exadb_vm_cluster, input: UpdateExadbVmClusterRequest, output: UpdateExadbVmClusterResponse, kind: :request},
      {name: :delete_exadb_vm_cluster, input: DeleteExadbVmClusterRequest, output: DeleteExadbVmClusterResponse, kind: :request},
      {name: :list_exadb_vm_clusters, input: ListExadbVmClustersRequest, output: ListExadbVmClustersResponse, kind: :request},
      {name: :associate_virtual_machines_to_exadb_vm_cluster, input: AssociateVirtualMachinesToExadbVmClusterRequest, output: AssociateVirtualMachinesToExadbVmClusterResponse, kind: :request},
      {name: :disassociate_virtual_machines_from_exadb_vm_cluster, input: DisassociateVirtualMachinesFromExadbVmClusterRequest, output: DisassociateVirtualMachinesFromExadbVmClusterResponse, kind: :request},
      {name: :create_exascale_db_storage_vault, input: CreateExascaleDbStorageVaultRequest, output: CreateExascaleDbStorageVaultResponse, kind: :request},
      {name: :get_exascale_db_storage_vault, input: GetExascaleDbStorageVaultRequest, output: GetExascaleDbStorageVaultResponse, kind: :request},
      {name: :update_exascale_db_storage_vault, input: UpdateExascaleDbStorageVaultRequest, output: UpdateExascaleDbStorageVaultResponse, kind: :request},
      {name: :delete_exascale_db_storage_vault, input: DeleteExascaleDbStorageVaultRequest, output: DeleteExascaleDbStorageVaultResponse, kind: :request},
      {name: :list_exascale_db_storage_vaults, input: ListExascaleDbStorageVaultsRequest, output: ListExascaleDbStorageVaultsResponse, kind: :request},
      {name: :create_odb_network, input: CreateOdbNetworkRequest, output: CreateOdbNetworkResponse, kind: :request},
      {name: :get_odb_network, input: GetOdbNetworkRequest, output: GetOdbNetworkResponse, kind: :request},
      {name: :update_odb_network, input: UpdateOdbNetworkRequest, output: UpdateOdbNetworkResponse, kind: :request},
      {name: :delete_odb_network, input: DeleteOdbNetworkRequest, output: DeleteOdbNetworkResponse, kind: :request},
      {name: :list_odb_networks, input: ListOdbNetworksRequest, output: ListOdbNetworksResponse, kind: :request},
      {name: :create_odb_peering_connection, input: CreateOdbPeeringConnectionRequest, output: CreateOdbPeeringConnectionResponse, kind: :request},
      {name: :get_odb_peering_connection, input: GetOdbPeeringConnectionRequest, output: GetOdbPeeringConnectionResponse, kind: :request},
      {name: :update_odb_peering_connection, input: UpdateOdbPeeringConnectionRequest, output: UpdateOdbPeeringConnectionResponse, kind: :request},
      {name: :delete_odb_peering_connection, input: DeleteOdbPeeringConnectionRequest, output: DeleteOdbPeeringConnectionResponse, kind: :request},
      {name: :list_odb_peering_connections, input: ListOdbPeeringConnectionsRequest, output: ListOdbPeeringConnectionsResponse, kind: :request},
    }
  end
end
