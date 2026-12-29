require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BackupExternal
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("backup-external", config, sdk_id: "Backup External")
    end

    private RETRYABLE_ERRORS_ASSOCIATEDISK                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEDISK                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPPLIANCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPPLIANCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERESOURCEPROVIDER             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERESOURCEPROVIDER            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPPLIANCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPPLIANCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETENODE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETENODE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCEPROVIDER             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEPROVIDER            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERESOURCETARGET               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCETARGET              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACTIVATIONCREDENTIALS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACTIVATIONCREDENTIALS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAGENTDOWNLOAD                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAGENTDOWNLOAD                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAGENTUPGRADESETTINGS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAGENTUPGRADESETTINGS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPLIANCE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPLIANCE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPPLIANCESIZINGRECOMMENDATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPPLIANCESIZINGRECOMMENDATION  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETNODE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETNODE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPROVIDER                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPROVIDER               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCETARGET                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCETARGET                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPLIANCES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPLIANCES                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDISKS                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDISKS                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNODES                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTNODES                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCEPROVIDERS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCEPROVIDERS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRESOURCETARGETS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRESOURCETARGETS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGS                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTAGENTUPGRADESETTINGS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTAGENTUPGRADESETTINGS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTRESOURCEPROVIDERAGENTUPGRADE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTRESOURCEPROVIDERAGENTUPGRADE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTRESOURCEPROVIDERMIGRATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTRESOURCEPROVIDERMIGRATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTRESOURCEPROVIDERSYNC          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTRESOURCEPROVIDERSYNC         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPPLIANCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPPLIANCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERESOURCEPROVIDER             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERESOURCEPROVIDER            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERESOURCETARGET               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERESOURCETARGET              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_VERIFYNODES                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_VERIFYNODES                       = ::Set(::String){"ThrottlingException"}
    # Associates a disk with the specified appliance node for data or
    # metadata storage.
    rest_operation associate_disk, "AssociateDisk", ::AWS::BackupExternal::AssociateDiskRequest, ::AWS::BackupExternal::AssociateDiskResponse, "POST", "/appliances/appliance/{ApplianceArn}/node/{NodeArn}/associate-disk", path_shape: "AssociateDiskInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEDISK, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEDISK}

    # Creates an appliance with the specified network configuration and
    # returns its activation information.
    rest_operation create_appliance, "CreateAppliance", ::AWS::BackupExternal::CreateApplianceRequest, ::AWS::BackupExternal::CreateApplianceResponse, "POST", "/appliances/appliance",
      body: input.to_json, content_type: "application/json",
      errors: [ServiceQuotaExceededException, AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEAPPLIANCE, throttling_error_codes: THROTTLING_ERRORS_CREATEAPPLIANCE},
      idempotency_token: true

    # Creates a resource provider on the specified appliance with
    # configuration for the provider and its resource targets.
    rest_operation create_resource_provider, "CreateResourceProvider", ::AWS::BackupExternal::CreateResourceProviderRequest, ::AWS::BackupExternal::CreateResourceProviderResponse, "POST", "/resources/providers",
      body: input.to_json, content_type: "application/json",
      errors: [ServiceQuotaExceededException, AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERESOURCEPROVIDER, throttling_error_codes: THROTTLING_ERRORS_CREATERESOURCEPROVIDER},
      idempotency_token: true

    # Deletes the specified appliance.
    rest_operation delete_appliance, "DeleteAppliance", ::AWS::BackupExternal::DeleteApplianceRequest, ::AWS::BackupExternal::DeleteApplianceResponse, "DELETE", "/appliances/appliance/{ApplianceArn}", path_shape: "DeleteApplianceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPPLIANCE, throttling_error_codes: THROTTLING_ERRORS_DELETEAPPLIANCE}

    # Deletes the specified node from an appliance.
    rest_operation delete_node, "DeleteNode", ::AWS::BackupExternal::DeleteNodeRequest, ::AWS::BackupExternal::DeleteNodeResponse, "DELETE", "/appliances/appliance/{ApplianceArn}/node/{NodeArn}", path_shape: "DeleteNodeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETENODE, throttling_error_codes: THROTTLING_ERRORS_DELETENODE}

    # Deletes the specified resource provider.
    rest_operation delete_resource_provider, "DeleteResourceProvider", ::AWS::BackupExternal::DeleteResourceProviderRequest, ::AWS::BackupExternal::DeleteResourceProviderResponse, "DELETE", "/resources/providers/{Arn}", path_shape: "DeleteResourceProviderInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPROVIDER, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEPROVIDER}

    # Deletes the specified resource target.
    rest_operation delete_resource_target, "DeleteResourceTarget", ::AWS::BackupExternal::DeleteResourceTargetRequest, ::AWS::BackupExternal::DeleteResourceTargetResponse, "DELETE", "/resources/targets/{Arn}", path_shape: "DeleteResourceTargetInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCETARGET, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCETARGET}

    # Returns activation credentials and image information for the specified
    # appliance.
    rest_operation get_activation_credentials, "GetActivationCredentials", ::AWS::BackupExternal::GetActivationCredentialsRequest, ::AWS::BackupExternal::GetActivationCredentialsResponse, "GET", "/appliances/activation-credentials/{ApplianceArn}", path_shape: "GetActivationCredentialsInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETACTIVATIONCREDENTIALS, throttling_error_codes: THROTTLING_ERRORS_GETACTIVATIONCREDENTIALS}

    # Returns the agent installer download URL and version for the specified
    # appliance and platform.
    rest_operation get_agent_download, "GetAgentDownload", ::AWS::BackupExternal::GetAgentDownloadRequest, ::AWS::BackupExternal::GetAgentDownloadResponse, "GET", "/appliances/appliance/{ApplianceArn}/agent", path_shape: "GetAgentDownloadInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAGENTDOWNLOAD, throttling_error_codes: THROTTLING_ERRORS_GETAGENTDOWNLOAD}

    # Retrieves the current auto-upgrade settings for an appliance.
    rest_operation get_agent_upgrade_settings, "GetAgentUpgradeSettings", ::AWS::BackupExternal::GetAgentUpgradeSettingsRequest, ::AWS::BackupExternal::GetAgentUpgradeSettingsResponse, "GET", "/appliances/appliance/{ApplianceArn}/agent-upgrade-settings", path_shape: "GetAgentUpgradeSettingsInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAGENTUPGRADESETTINGS, throttling_error_codes: THROTTLING_ERRORS_GETAGENTUPGRADESETTINGS}

    # Returns the configuration and status of the specified appliance. To
    # retrieve the nodes belonging to the appliance, use ListNodes.
    rest_operation get_appliance, "GetAppliance", ::AWS::BackupExternal::GetApplianceRequest, ::AWS::BackupExternal::GetApplianceResponse, "GET", "/appliances/appliance/{ApplianceArn}", path_shape: "GetApplianceInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPLIANCE, throttling_error_codes: THROTTLING_ERRORS_GETAPPLIANCE}

    # Returns appliance sizing recommendations for the specified workloads
    # and projection period.
    rest_operation get_appliance_sizing_recommendation, "GetApplianceSizingRecommendation", ::AWS::BackupExternal::GetApplianceSizingRecommendationRequest, ::AWS::BackupExternal::GetApplianceSizingRecommendationResponse, "POST", "/appliances/sizing-recommendation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPPLIANCESIZINGRECOMMENDATION, throttling_error_codes: THROTTLING_ERRORS_GETAPPLIANCESIZINGRECOMMENDATION}

    # Returns information about the specified appliance node.
    rest_operation get_node, "GetNode", ::AWS::BackupExternal::GetNodeRequest, ::AWS::BackupExternal::GetNodeResponse, "GET", "/appliances/appliance/{ApplianceArn}/node/{NodeArn}", path_shape: "GetNodeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETNODE, throttling_error_codes: THROTTLING_ERRORS_GETNODE}

    # Returns configuration, metadata, and status information for the
    # specified resource provider.
    rest_operation get_resource_provider, "GetResourceProvider", ::AWS::BackupExternal::GetResourceProviderRequest, ::AWS::BackupExternal::GetResourceProviderResponse, "GET", "/resources/providers/{Arn}", path_shape: "GetResourceProviderInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPROVIDER, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPROVIDER}

    # Returns configuration, metadata, and status information for the
    # specified resource target.
    rest_operation get_resource_target, "GetResourceTarget", ::AWS::BackupExternal::GetResourceTargetRequest, ::AWS::BackupExternal::GetResourceTargetResponse, "GET", "/resources/targets/{Arn}", path_shape: "GetResourceTargetInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCETARGET, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCETARGET}

    # Returns a list of appliances. Use the pagination token to retrieve
    # additional results.
    rest_operation list_appliances, "ListAppliances", ::AWS::BackupExternal::ListAppliancesRequest, ::AWS::BackupExternal::ListAppliancesResponse, "GET", "/appliances/appliance",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPLIANCES, throttling_error_codes: THROTTLING_ERRORS_LISTAPPLIANCES}

    # Returns a list of disks attached to the specified appliance node. Use
    # the pagination token to retrieve additional results.
    rest_operation list_disks, "ListDisks", ::AWS::BackupExternal::ListDisksRequest, ::AWS::BackupExternal::ListDisksResponse, "GET", "/appliances/appliance/{ApplianceArn}/node/{NodeArn}/disks", path_shape: "ListDisksInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDISKS, throttling_error_codes: THROTTLING_ERRORS_LISTDISKS}

    # Returns a list of nodes belonging to the specified appliance. Use the
    # pagination token to retrieve additional results.
    rest_operation list_nodes, "ListNodes", ::AWS::BackupExternal::ListNodesRequest, ::AWS::BackupExternal::ListNodesResponse, "GET", "/appliances/appliance/{ApplianceArn}/nodes", path_shape: "ListNodesInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTNODES, throttling_error_codes: THROTTLING_ERRORS_LISTNODES}

    # Returns a list of resource providers, optionally filtered by appliance
    # or provider type. Use the pagination token to retrieve additional
    # results.
    rest_operation list_resource_providers, "ListResourceProviders", ::AWS::BackupExternal::ListResourceProvidersRequest, ::AWS::BackupExternal::ListResourceProvidersResponse, "GET", "/resources/providers",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCEPROVIDERS, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCEPROVIDERS}

    # Returns a list of resource targets, optionally filtered by resource
    # provider or target type. Use the pagination token to retrieve
    # additional results.
    rest_operation list_resource_targets, "ListResourceTargets", ::AWS::BackupExternal::ListResourceTargetsRequest, ::AWS::BackupExternal::ListResourceTargetsResponse, "GET", "/resources/targets",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRESOURCETARGETS, throttling_error_codes: THROTTLING_ERRORS_LISTRESOURCETARGETS}

    # Returns the tags associated with the specified resource.
    rest_operation list_tags, "ListTags", ::AWS::BackupExternal::ListTagsRequest, ::AWS::BackupExternal::ListTagsResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGS, throttling_error_codes: THROTTLING_ERRORS_LISTTAGS}

    # Configures per-appliance daily auto-upgrade settings.
    #
    # When `EnableAutoUpgrade` is true, `StartHourUtc` and `EndHourUtc` are
    # required and define the daily UTC window during which the appliance
    # may be upgraded automatically. The upgrade fires once daily at a
    # random time within the configured window.
    #
    # Validation rules:
    # - If EnableAutoUpgrade=true, StartHourUtc and EndHourUtc MUST both be
    #   provided.
    # - If EnableAutoUpgrade=false, StartHourUtc and EndHourUtc are ignored.
    # - Wrap-around is supported (e.g., StartHourUtc=22, EndHourUtc=4 means
    #   10pm-4am UTC).
    # - Window must be ≥1 hour (StartHourUtc != EndHourUtc).
    rest_operation put_agent_upgrade_settings, "PutAgentUpgradeSettings", ::AWS::BackupExternal::PutAgentUpgradeSettingsRequest, ::AWS::BackupExternal::PutAgentUpgradeSettingsResponse, "PUT", "/appliances/appliance/{ApplianceArn}/agent-upgrade-settings", path_shape: "PutAgentUpgradeSettingsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTAGENTUPGRADESETTINGS, throttling_error_codes: THROTTLING_ERRORS_PUTAGENTUPGRADESETTINGS}

    # Starts an agent upgrade for the specified resource provider. Returns
    # the date and time that the upgrade started.
    rest_operation start_resource_provider_agent_upgrade, "StartResourceProviderAgentUpgrade", ::AWS::BackupExternal::StartResourceProviderAgentUpgradeRequest, ::AWS::BackupExternal::StartResourceProviderAgentUpgradeResponse, "PUT", "/resources/providers/{Arn}/agent-upgrade", path_shape: "StartResourceProviderAgentUpgradeInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTRESOURCEPROVIDERAGENTUPGRADE, throttling_error_codes: THROTTLING_ERRORS_STARTRESOURCEPROVIDERAGENTUPGRADE}

    # Starts migration of the specified resource provider to another
    # appliance. Returns the date and time that migration started.
    rest_operation start_resource_provider_migration, "StartResourceProviderMigration", ::AWS::BackupExternal::StartResourceProviderMigrationRequest, ::AWS::BackupExternal::StartResourceProviderMigrationResponse, "PUT", "/resources/providers/{Arn}/migrate", path_shape: "StartResourceProviderMigrationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTRESOURCEPROVIDERMIGRATION, throttling_error_codes: THROTTLING_ERRORS_STARTRESOURCEPROVIDERMIGRATION}

    # Starts synchronization of the resource targets for the specified
    # resource provider. Returns the date and time that synchronization
    # started.
    rest_operation start_resource_provider_sync, "StartResourceProviderSync", ::AWS::BackupExternal::StartResourceProviderSyncRequest, ::AWS::BackupExternal::StartResourceProviderSyncResponse, "PUT", "/resources/providers/{Arn}/sync", path_shape: "StartResourceProviderSyncInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTRESOURCEPROVIDERSYNC, throttling_error_codes: THROTTLING_ERRORS_STARTRESOURCEPROVIDERSYNC}

    # Adds or updates tags on the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::BackupExternal::TagResourceRequest, ::AWS::BackupExternal::TagResourceResponse, "POST", "/tags/{ResourceArn}/add", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ServiceQuotaExceededException, AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the specified tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::BackupExternal::UntagResourceRequest, ::AWS::BackupExternal::UntagResourceResponse, "POST", "/tags/{ResourceArn}/remove", path_shape: "UntagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates the name, configuration, or operation mode of the specified
    # appliance.
    rest_operation update_appliance, "UpdateAppliance", ::AWS::BackupExternal::UpdateApplianceRequest, ::AWS::BackupExternal::UpdateApplianceResponse, "PATCH", "/appliances/appliance/{ApplianceArn}", path_shape: "UpdateApplianceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPPLIANCE, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPPLIANCE}

    # Updates the configuration of the specified resource provider.
    rest_operation update_resource_provider, "UpdateResourceProvider", ::AWS::BackupExternal::UpdateResourceProviderRequest, ::AWS::BackupExternal::UpdateResourceProviderResponse, "PATCH", "/resources/providers/{Arn}", path_shape: "UpdateResourceProviderInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERESOURCEPROVIDER, throttling_error_codes: THROTTLING_ERRORS_UPDATERESOURCEPROVIDER}

    # Updates the name or backup configuration of the specified resource
    # target.
    rest_operation update_resource_target, "UpdateResourceTarget", ::AWS::BackupExternal::UpdateResourceTargetRequest, ::AWS::BackupExternal::UpdateResourceTargetResponse, "PATCH", "/resources/targets/{Arn}", path_shape: "UpdateResourceTargetInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERESOURCETARGET, throttling_error_codes: THROTTLING_ERRORS_UPDATERESOURCETARGET}

    # Verifies the specified nodes, which must have a status of
    # `PENDING_VERIFICATION`, so that they can be added to the appliance.
    # Returns the updated management status of each node.
    rest_operation verify_nodes, "VerifyNodes", ::AWS::BackupExternal::VerifyNodesRequest, ::AWS::BackupExternal::VerifyNodesResponse, "POST", "/appliances/node/verify-nodes",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_VERIFYNODES, throttling_error_codes: THROTTLING_ERRORS_VERIFYNODES}

    def list_appliances_pages(input : ListAppliancesRequest) : ::Iterator(ListAppliancesResponse)
      Paginators::ListAppliances.new(self, input)
    end

    define_kwargs_overload(:list_appliances_pages, ListAppliancesRequest, ::Iterator(ListAppliancesResponse))

    def list_appliances_each_item(input : ListAppliancesRequest) : ::Iterator(ApplianceListMember)
      list_appliances_pages(input).flat_map do |page|
        page.appliances || ::Array(ApplianceListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_appliances_each_item, ListAppliancesRequest, ::Iterator(ApplianceListMember))

    def list_disks_pages(input : ListDisksRequest) : ::Iterator(ListDisksResponse)
      Paginators::ListDisks.new(self, input)
    end

    define_kwargs_overload(:list_disks_pages, ListDisksRequest, ::Iterator(ListDisksResponse))

    def list_disks_each_item(input : ListDisksRequest) : ::Iterator(ListDisksDiskSummary)
      list_disks_pages(input).flat_map do |page|
        page.disks || ::Array(ListDisksDiskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_disks_each_item, ListDisksRequest, ::Iterator(ListDisksDiskSummary))

    def list_nodes_pages(input : ListNodesRequest) : ::Iterator(ListNodesResponse)
      Paginators::ListNodes.new(self, input)
    end

    define_kwargs_overload(:list_nodes_pages, ListNodesRequest, ::Iterator(ListNodesResponse))

    def list_nodes_each_item(input : ListNodesRequest) : ::Iterator(ApplianceNodeListMember)
      list_nodes_pages(input).flat_map do |page|
        page.nodes || ::Array(ApplianceNodeListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_nodes_each_item, ListNodesRequest, ::Iterator(ApplianceNodeListMember))

    def list_resource_providers_pages(input : ListResourceProvidersRequest) : ::Iterator(ListResourceProvidersResponse)
      Paginators::ListResourceProviders.new(self, input)
    end

    define_kwargs_overload(:list_resource_providers_pages, ListResourceProvidersRequest, ::Iterator(ListResourceProvidersResponse))

    def list_resource_providers_each_item(input : ListResourceProvidersRequest) : ::Iterator(ResourceProviderListItem)
      list_resource_providers_pages(input).flat_map do |page|
        page.items || ::Array(ResourceProviderListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_providers_each_item, ListResourceProvidersRequest, ::Iterator(ResourceProviderListItem))

    def list_resource_targets_pages(input : ListResourceTargetsRequest) : ::Iterator(ListResourceTargetsResponse)
      Paginators::ListResourceTargets.new(self, input)
    end

    define_kwargs_overload(:list_resource_targets_pages, ListResourceTargetsRequest, ::Iterator(ListResourceTargetsResponse))

    def list_resource_targets_each_item(input : ListResourceTargetsRequest) : ::Iterator(ResourceTargetListItem)
      list_resource_targets_pages(input).flat_map do |page|
        page.items || ::Array(ResourceTargetListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_targets_each_item, ListResourceTargetsRequest, ::Iterator(ResourceTargetListItem))
    OPERATIONS = {
      {name: :associate_disk, input: AssociateDiskRequest, output: AssociateDiskResponse, kind: :request},
      {name: :create_appliance, input: CreateApplianceRequest, output: CreateApplianceResponse, kind: :request},
      {name: :create_resource_provider, input: CreateResourceProviderRequest, output: CreateResourceProviderResponse, kind: :request},
      {name: :delete_appliance, input: DeleteApplianceRequest, output: DeleteApplianceResponse, kind: :request},
      {name: :delete_node, input: DeleteNodeRequest, output: DeleteNodeResponse, kind: :request},
      {name: :delete_resource_provider, input: DeleteResourceProviderRequest, output: DeleteResourceProviderResponse, kind: :request},
      {name: :delete_resource_target, input: DeleteResourceTargetRequest, output: DeleteResourceTargetResponse, kind: :request},
      {name: :get_activation_credentials, input: GetActivationCredentialsRequest, output: GetActivationCredentialsResponse, kind: :request},
      {name: :get_agent_download, input: GetAgentDownloadRequest, output: GetAgentDownloadResponse, kind: :request},
      {name: :get_agent_upgrade_settings, input: GetAgentUpgradeSettingsRequest, output: GetAgentUpgradeSettingsResponse, kind: :request},
      {name: :get_appliance, input: GetApplianceRequest, output: GetApplianceResponse, kind: :request},
      {name: :get_appliance_sizing_recommendation, input: GetApplianceSizingRecommendationRequest, output: GetApplianceSizingRecommendationResponse, kind: :request},
      {name: :get_node, input: GetNodeRequest, output: GetNodeResponse, kind: :request},
      {name: :get_resource_provider, input: GetResourceProviderRequest, output: GetResourceProviderResponse, kind: :request},
      {name: :get_resource_target, input: GetResourceTargetRequest, output: GetResourceTargetResponse, kind: :request},
      {name: :list_appliances, input: ListAppliancesRequest, output: ListAppliancesResponse, kind: :request},
      {name: :list_disks, input: ListDisksRequest, output: ListDisksResponse, kind: :request},
      {name: :list_nodes, input: ListNodesRequest, output: ListNodesResponse, kind: :request},
      {name: :list_resource_providers, input: ListResourceProvidersRequest, output: ListResourceProvidersResponse, kind: :request},
      {name: :list_resource_targets, input: ListResourceTargetsRequest, output: ListResourceTargetsResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :put_agent_upgrade_settings, input: PutAgentUpgradeSettingsRequest, output: PutAgentUpgradeSettingsResponse, kind: :request},
      {name: :start_resource_provider_agent_upgrade, input: StartResourceProviderAgentUpgradeRequest, output: StartResourceProviderAgentUpgradeResponse, kind: :request},
      {name: :start_resource_provider_migration, input: StartResourceProviderMigrationRequest, output: StartResourceProviderMigrationResponse, kind: :request},
      {name: :start_resource_provider_sync, input: StartResourceProviderSyncRequest, output: StartResourceProviderSyncResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_appliance, input: UpdateApplianceRequest, output: UpdateApplianceResponse, kind: :request},
      {name: :update_resource_provider, input: UpdateResourceProviderRequest, output: UpdateResourceProviderResponse, kind: :request},
      {name: :update_resource_target, input: UpdateResourceTargetRequest, output: UpdateResourceTargetResponse, kind: :request},
      {name: :verify_nodes, input: VerifyNodesRequest, output: VerifyNodesResponse, kind: :request},
    }
  end
end
