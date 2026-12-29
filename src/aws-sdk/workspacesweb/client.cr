require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::WorkSpacesWeb
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("workspaces-web", config, sdk_id: "WorkSpaces Web")
    end

    # Expires an active secure browser session.
    rest_operation expire_session, "ExpireSession", ::AWS::WorkSpacesWeb::ExpireSessionRequest, ::AWS::WorkSpacesWeb::ExpireSessionResponse, "DELETE", "/portals/{portalId}/sessions/{sessionId}", path_shape: "ExpireSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information for a secure browser session.
    rest_operation get_session, "GetSession", ::AWS::WorkSpacesWeb::GetSessionRequest, ::AWS::WorkSpacesWeb::GetSessionResponse, "GET", "/portals/{portalId}/sessions/{sessionId}", path_shape: "GetSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists information for multiple secure browser sessions from a specific
    # portal.
    rest_operation list_sessions, "ListSessions", ::AWS::WorkSpacesWeb::ListSessionsRequest, ::AWS::WorkSpacesWeb::ListSessionsResponse, "GET", "/portals/{portalId}/sessions", path_shape: "ListSessionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::WorkSpacesWeb::ListTagsForResourceRequest, ::AWS::WorkSpacesWeb::ListTagsForResourceResponse, "GET", "/tags/{resourceArn+}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Adds or overwrites one or more tags for the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::WorkSpacesWeb::TagResourceRequest, ::AWS::WorkSpacesWeb::TagResourceResponse, "POST", "/tags/{resourceArn+}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, ValidationException],
      idempotency_token: true

    # Removes one or more tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::WorkSpacesWeb::UntagResourceRequest, ::AWS::WorkSpacesWeb::UntagResourceResponse, "DELETE", "/tags/{resourceArn+}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a browser settings resource that can be associated with a web
    # portal. Once associated with a web portal, browser settings control
    # how the browser will behave once a user starts a streaming session for
    # the web portal.
    rest_operation create_browser_settings, "CreateBrowserSettings", ::AWS::WorkSpacesWeb::CreateBrowserSettingsRequest, ::AWS::WorkSpacesWeb::CreateBrowserSettingsResponse, "POST", "/browserSettings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets browser settings.
    rest_operation get_browser_settings, "GetBrowserSettings", ::AWS::WorkSpacesWeb::GetBrowserSettingsRequest, ::AWS::WorkSpacesWeb::GetBrowserSettingsResponse, "GET", "/browserSettings/{browserSettingsArn+}", path_shape: "GetBrowserSettingsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates browser settings.
    rest_operation update_browser_settings, "UpdateBrowserSettings", ::AWS::WorkSpacesWeb::UpdateBrowserSettingsRequest, ::AWS::WorkSpacesWeb::UpdateBrowserSettingsResponse, "PATCH", "/browserSettings/{browserSettingsArn+}", path_shape: "UpdateBrowserSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes browser settings.
    rest_operation delete_browser_settings, "DeleteBrowserSettings", ::AWS::WorkSpacesWeb::DeleteBrowserSettingsRequest, ::AWS::WorkSpacesWeb::DeleteBrowserSettingsResponse, "DELETE", "/browserSettings/{browserSettingsArn+}", path_shape: "DeleteBrowserSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of browser settings.
    rest_operation list_browser_settings, "ListBrowserSettings", ::AWS::WorkSpacesWeb::ListBrowserSettingsRequest, ::AWS::WorkSpacesWeb::ListBrowserSettingsResponse, "GET", "/browserSettings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a data protection settings resource that can be associated
    # with a web portal.
    rest_operation create_data_protection_settings, "CreateDataProtectionSettings", ::AWS::WorkSpacesWeb::CreateDataProtectionSettingsRequest, ::AWS::WorkSpacesWeb::CreateDataProtectionSettingsResponse, "POST", "/dataProtectionSettings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets the data protection settings.
    rest_operation get_data_protection_settings, "GetDataProtectionSettings", ::AWS::WorkSpacesWeb::GetDataProtectionSettingsRequest, ::AWS::WorkSpacesWeb::GetDataProtectionSettingsResponse, "GET", "/dataProtectionSettings/{dataProtectionSettingsArn+}", path_shape: "GetDataProtectionSettingsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates data protection settings.
    rest_operation update_data_protection_settings, "UpdateDataProtectionSettings", ::AWS::WorkSpacesWeb::UpdateDataProtectionSettingsRequest, ::AWS::WorkSpacesWeb::UpdateDataProtectionSettingsResponse, "PATCH", "/dataProtectionSettings/{dataProtectionSettingsArn+}", path_shape: "UpdateDataProtectionSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes data protection settings.
    rest_operation delete_data_protection_settings, "DeleteDataProtectionSettings", ::AWS::WorkSpacesWeb::DeleteDataProtectionSettingsRequest, ::AWS::WorkSpacesWeb::DeleteDataProtectionSettingsResponse, "DELETE", "/dataProtectionSettings/{dataProtectionSettingsArn+}", path_shape: "DeleteDataProtectionSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of data protection settings.
    rest_operation list_data_protection_settings, "ListDataProtectionSettings", ::AWS::WorkSpacesWeb::ListDataProtectionSettingsRequest, ::AWS::WorkSpacesWeb::ListDataProtectionSettingsResponse, "GET", "/dataProtectionSettings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an identity provider resource that is then associated with a
    # web portal.
    rest_operation create_identity_provider, "CreateIdentityProvider", ::AWS::WorkSpacesWeb::CreateIdentityProviderRequest, ::AWS::WorkSpacesWeb::CreateIdentityProviderResponse, "POST", "/identityProviders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets the identity provider.
    rest_operation get_identity_provider, "GetIdentityProvider", ::AWS::WorkSpacesWeb::GetIdentityProviderRequest, ::AWS::WorkSpacesWeb::GetIdentityProviderResponse, "GET", "/identityProviders/{identityProviderArn+}", path_shape: "GetIdentityProviderRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the identity provider.
    rest_operation update_identity_provider, "UpdateIdentityProvider", ::AWS::WorkSpacesWeb::UpdateIdentityProviderRequest, ::AWS::WorkSpacesWeb::UpdateIdentityProviderResponse, "PATCH", "/identityProviders/{identityProviderArn+}", path_shape: "UpdateIdentityProviderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes the identity provider.
    rest_operation delete_identity_provider, "DeleteIdentityProvider", ::AWS::WorkSpacesWeb::DeleteIdentityProviderRequest, ::AWS::WorkSpacesWeb::DeleteIdentityProviderResponse, "DELETE", "/identityProviders/{identityProviderArn+}", path_shape: "DeleteIdentityProviderRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of identity providers for a specific web portal.
    rest_operation list_identity_providers, "ListIdentityProviders", ::AWS::WorkSpacesWeb::ListIdentityProvidersRequest, ::AWS::WorkSpacesWeb::ListIdentityProvidersResponse, "GET", "/portals/{portalArn+}/identityProviders", path_shape: "ListIdentityProvidersRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an IP access settings resource that can be associated with a
    # web portal.
    rest_operation create_ip_access_settings, "CreateIpAccessSettings", ::AWS::WorkSpacesWeb::CreateIpAccessSettingsRequest, ::AWS::WorkSpacesWeb::CreateIpAccessSettingsResponse, "POST", "/ipAccessSettings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets the IP access settings.
    rest_operation get_ip_access_settings, "GetIpAccessSettings", ::AWS::WorkSpacesWeb::GetIpAccessSettingsRequest, ::AWS::WorkSpacesWeb::GetIpAccessSettingsResponse, "GET", "/ipAccessSettings/{ipAccessSettingsArn+}", path_shape: "GetIpAccessSettingsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates IP access settings.
    rest_operation update_ip_access_settings, "UpdateIpAccessSettings", ::AWS::WorkSpacesWeb::UpdateIpAccessSettingsRequest, ::AWS::WorkSpacesWeb::UpdateIpAccessSettingsResponse, "PATCH", "/ipAccessSettings/{ipAccessSettingsArn+}", path_shape: "UpdateIpAccessSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes IP access settings.
    rest_operation delete_ip_access_settings, "DeleteIpAccessSettings", ::AWS::WorkSpacesWeb::DeleteIpAccessSettingsRequest, ::AWS::WorkSpacesWeb::DeleteIpAccessSettingsResponse, "DELETE", "/ipAccessSettings/{ipAccessSettingsArn+}", path_shape: "DeleteIpAccessSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of IP access settings.
    rest_operation list_ip_access_settings, "ListIpAccessSettings", ::AWS::WorkSpacesWeb::ListIpAccessSettingsRequest, ::AWS::WorkSpacesWeb::ListIpAccessSettingsResponse, "GET", "/ipAccessSettings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a network settings resource that can be associated with a web
    # portal. Once associated with a web portal, network settings define how
    # streaming instances will connect with your specified VPC.
    rest_operation create_network_settings, "CreateNetworkSettings", ::AWS::WorkSpacesWeb::CreateNetworkSettingsRequest, ::AWS::WorkSpacesWeb::CreateNetworkSettingsResponse, "POST", "/networkSettings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets the network settings.
    rest_operation get_network_settings, "GetNetworkSettings", ::AWS::WorkSpacesWeb::GetNetworkSettingsRequest, ::AWS::WorkSpacesWeb::GetNetworkSettingsResponse, "GET", "/networkSettings/{networkSettingsArn+}", path_shape: "GetNetworkSettingsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates network settings.
    rest_operation update_network_settings, "UpdateNetworkSettings", ::AWS::WorkSpacesWeb::UpdateNetworkSettingsRequest, ::AWS::WorkSpacesWeb::UpdateNetworkSettingsResponse, "PATCH", "/networkSettings/{networkSettingsArn+}", path_shape: "UpdateNetworkSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes network settings.
    rest_operation delete_network_settings, "DeleteNetworkSettings", ::AWS::WorkSpacesWeb::DeleteNetworkSettingsRequest, ::AWS::WorkSpacesWeb::DeleteNetworkSettingsResponse, "DELETE", "/networkSettings/{networkSettingsArn+}", path_shape: "DeleteNetworkSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of network settings.
    rest_operation list_network_settings, "ListNetworkSettings", ::AWS::WorkSpacesWeb::ListNetworkSettingsRequest, ::AWS::WorkSpacesWeb::ListNetworkSettingsResponse, "GET", "/networkSettings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a web portal.
    rest_operation create_portal, "CreatePortal", ::AWS::WorkSpacesWeb::CreatePortalRequest, ::AWS::WorkSpacesWeb::CreatePortalResponse, "POST", "/portals",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets the web portal.
    rest_operation get_portal, "GetPortal", ::AWS::WorkSpacesWeb::GetPortalRequest, ::AWS::WorkSpacesWeb::GetPortalResponse, "GET", "/portals/{portalArn+}", path_shape: "GetPortalRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a web portal.
    rest_operation update_portal, "UpdatePortal", ::AWS::WorkSpacesWeb::UpdatePortalRequest, ::AWS::WorkSpacesWeb::UpdatePortalResponse, "PUT", "/portals/{portalArn+}", path_shape: "UpdatePortalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a web portal.
    rest_operation delete_portal, "DeletePortal", ::AWS::WorkSpacesWeb::DeletePortalRequest, ::AWS::WorkSpacesWeb::DeletePortalResponse, "DELETE", "/portals/{portalArn+}", path_shape: "DeletePortalRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list or web portals.
    rest_operation list_portals, "ListPortals", ::AWS::WorkSpacesWeb::ListPortalsRequest, ::AWS::WorkSpacesWeb::ListPortalsResponse, "GET", "/portals",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Associates a browser settings resource with a web portal.
    rest_operation associate_browser_settings, "AssociateBrowserSettings", ::AWS::WorkSpacesWeb::AssociateBrowserSettingsRequest, ::AWS::WorkSpacesWeb::AssociateBrowserSettingsResponse, "PUT", "/portals/{portalArn+}/browserSettings", path_shape: "AssociateBrowserSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a data protection settings resource with a web portal.
    rest_operation associate_data_protection_settings, "AssociateDataProtectionSettings", ::AWS::WorkSpacesWeb::AssociateDataProtectionSettingsRequest, ::AWS::WorkSpacesWeb::AssociateDataProtectionSettingsResponse, "PUT", "/portals/{portalArn+}/dataProtectionSettings", path_shape: "AssociateDataProtectionSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates an IP access settings resource with a web portal.
    rest_operation associate_ip_access_settings, "AssociateIpAccessSettings", ::AWS::WorkSpacesWeb::AssociateIpAccessSettingsRequest, ::AWS::WorkSpacesWeb::AssociateIpAccessSettingsResponse, "PUT", "/portals/{portalArn+}/ipAccessSettings", path_shape: "AssociateIpAccessSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a network settings resource with a web portal.
    rest_operation associate_network_settings, "AssociateNetworkSettings", ::AWS::WorkSpacesWeb::AssociateNetworkSettingsRequest, ::AWS::WorkSpacesWeb::AssociateNetworkSettingsResponse, "PUT", "/portals/{portalArn+}/networkSettings", path_shape: "AssociateNetworkSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a session logger with a portal.
    rest_operation associate_session_logger, "AssociateSessionLogger", ::AWS::WorkSpacesWeb::AssociateSessionLoggerRequest, ::AWS::WorkSpacesWeb::AssociateSessionLoggerResponse, "PUT", "/portals/{portalArn+}/sessionLogger", path_shape: "AssociateSessionLoggerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a trust store with a web portal.
    rest_operation associate_trust_store, "AssociateTrustStore", ::AWS::WorkSpacesWeb::AssociateTrustStoreRequest, ::AWS::WorkSpacesWeb::AssociateTrustStoreResponse, "PUT", "/portals/{portalArn+}/trustStores", path_shape: "AssociateTrustStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a user access logging settings resource with a web portal.
    rest_operation associate_user_access_logging_settings, "AssociateUserAccessLoggingSettings", ::AWS::WorkSpacesWeb::AssociateUserAccessLoggingSettingsRequest, ::AWS::WorkSpacesWeb::AssociateUserAccessLoggingSettingsResponse, "PUT", "/portals/{portalArn+}/userAccessLoggingSettings", path_shape: "AssociateUserAccessLoggingSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a user settings resource with a web portal.
    rest_operation associate_user_settings, "AssociateUserSettings", ::AWS::WorkSpacesWeb::AssociateUserSettingsRequest, ::AWS::WorkSpacesWeb::AssociateUserSettingsResponse, "PUT", "/portals/{portalArn+}/userSettings", path_shape: "AssociateUserSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates browser settings from a web portal.
    rest_operation disassociate_browser_settings, "DisassociateBrowserSettings", ::AWS::WorkSpacesWeb::DisassociateBrowserSettingsRequest, ::AWS::WorkSpacesWeb::DisassociateBrowserSettingsResponse, "DELETE", "/portals/{portalArn+}/browserSettings", path_shape: "DisassociateBrowserSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates data protection settings from a web portal.
    rest_operation disassociate_data_protection_settings, "DisassociateDataProtectionSettings", ::AWS::WorkSpacesWeb::DisassociateDataProtectionSettingsRequest, ::AWS::WorkSpacesWeb::DisassociateDataProtectionSettingsResponse, "DELETE", "/portals/{portalArn+}/dataProtectionSettings", path_shape: "DisassociateDataProtectionSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates IP access settings from a web portal.
    rest_operation disassociate_ip_access_settings, "DisassociateIpAccessSettings", ::AWS::WorkSpacesWeb::DisassociateIpAccessSettingsRequest, ::AWS::WorkSpacesWeb::DisassociateIpAccessSettingsResponse, "DELETE", "/portals/{portalArn+}/ipAccessSettings", path_shape: "DisassociateIpAccessSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates network settings from a web portal.
    rest_operation disassociate_network_settings, "DisassociateNetworkSettings", ::AWS::WorkSpacesWeb::DisassociateNetworkSettingsRequest, ::AWS::WorkSpacesWeb::DisassociateNetworkSettingsResponse, "DELETE", "/portals/{portalArn+}/networkSettings", path_shape: "DisassociateNetworkSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a session logger from a portal.
    rest_operation disassociate_session_logger, "DisassociateSessionLogger", ::AWS::WorkSpacesWeb::DisassociateSessionLoggerRequest, ::AWS::WorkSpacesWeb::DisassociateSessionLoggerResponse, "DELETE", "/portals/{portalArn+}/sessionLogger", path_shape: "DisassociateSessionLoggerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a trust store from a web portal.
    rest_operation disassociate_trust_store, "DisassociateTrustStore", ::AWS::WorkSpacesWeb::DisassociateTrustStoreRequest, ::AWS::WorkSpacesWeb::DisassociateTrustStoreResponse, "DELETE", "/portals/{portalArn+}/trustStores", path_shape: "DisassociateTrustStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates user access logging settings from a web portal.
    rest_operation disassociate_user_access_logging_settings, "DisassociateUserAccessLoggingSettings", ::AWS::WorkSpacesWeb::DisassociateUserAccessLoggingSettingsRequest, ::AWS::WorkSpacesWeb::DisassociateUserAccessLoggingSettingsResponse, "DELETE", "/portals/{portalArn+}/userAccessLoggingSettings", path_shape: "DisassociateUserAccessLoggingSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates user settings from a web portal.
    rest_operation disassociate_user_settings, "DisassociateUserSettings", ::AWS::WorkSpacesWeb::DisassociateUserSettingsRequest, ::AWS::WorkSpacesWeb::DisassociateUserSettingsResponse, "DELETE", "/portals/{portalArn+}/userSettings", path_shape: "DisassociateUserSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the service provider metadata.
    rest_operation get_portal_service_provider_metadata, "GetPortalServiceProviderMetadata", ::AWS::WorkSpacesWeb::GetPortalServiceProviderMetadataRequest, ::AWS::WorkSpacesWeb::GetPortalServiceProviderMetadataResponse, "GET", "/portalIdp/{portalArn+}", path_shape: "GetPortalServiceProviderMetadataRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a session logger.
    rest_operation create_session_logger, "CreateSessionLogger", ::AWS::WorkSpacesWeb::CreateSessionLoggerRequest, ::AWS::WorkSpacesWeb::CreateSessionLoggerResponse, "POST", "/sessionLoggers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets details about a specific session logger resource.
    rest_operation get_session_logger, "GetSessionLogger", ::AWS::WorkSpacesWeb::GetSessionLoggerRequest, ::AWS::WorkSpacesWeb::GetSessionLoggerResponse, "GET", "/sessionLoggers/{sessionLoggerArn+}", path_shape: "GetSessionLoggerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the details of a session logger.
    rest_operation update_session_logger, "UpdateSessionLogger", ::AWS::WorkSpacesWeb::UpdateSessionLoggerRequest, ::AWS::WorkSpacesWeb::UpdateSessionLoggerResponse, "POST", "/sessionLoggers/{sessionLoggerArn+}", path_shape: "UpdateSessionLoggerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a session logger resource.
    rest_operation delete_session_logger, "DeleteSessionLogger", ::AWS::WorkSpacesWeb::DeleteSessionLoggerRequest, ::AWS::WorkSpacesWeb::DeleteSessionLoggerResponse, "DELETE", "/sessionLoggers/{sessionLoggerArn+}", path_shape: "DeleteSessionLoggerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all available session logger resources.
    rest_operation list_session_loggers, "ListSessionLoggers", ::AWS::WorkSpacesWeb::ListSessionLoggersRequest, ::AWS::WorkSpacesWeb::ListSessionLoggersResponse, "GET", "/sessionLoggers",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a trust store that can be associated with a web portal. A
    # trust store contains certificate authority (CA) certificates. Once
    # associated with a web portal, the browser in a streaming session will
    # recognize certificates that have been issued using any of the CAs in
    # the trust store. If your organization has internal websites that use
    # certificates issued by private CAs, you should add the private CA
    # certificate to the trust store.
    rest_operation create_trust_store, "CreateTrustStore", ::AWS::WorkSpacesWeb::CreateTrustStoreRequest, ::AWS::WorkSpacesWeb::CreateTrustStoreResponse, "POST", "/trustStores",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets the trust store.
    rest_operation get_trust_store, "GetTrustStore", ::AWS::WorkSpacesWeb::GetTrustStoreRequest, ::AWS::WorkSpacesWeb::GetTrustStoreResponse, "GET", "/trustStores/{trustStoreArn+}", path_shape: "GetTrustStoreRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the trust store.
    rest_operation update_trust_store, "UpdateTrustStore", ::AWS::WorkSpacesWeb::UpdateTrustStoreRequest, ::AWS::WorkSpacesWeb::UpdateTrustStoreResponse, "PATCH", "/trustStores/{trustStoreArn+}", path_shape: "UpdateTrustStoreRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes the trust store.
    rest_operation delete_trust_store, "DeleteTrustStore", ::AWS::WorkSpacesWeb::DeleteTrustStoreRequest, ::AWS::WorkSpacesWeb::DeleteTrustStoreResponse, "DELETE", "/trustStores/{trustStoreArn+}", path_shape: "DeleteTrustStoreRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of trust stores.
    rest_operation list_trust_stores, "ListTrustStores", ::AWS::WorkSpacesWeb::ListTrustStoresRequest, ::AWS::WorkSpacesWeb::ListTrustStoresResponse, "GET", "/trustStores",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Gets the trust store certificate.
    rest_operation get_trust_store_certificate, "GetTrustStoreCertificate", ::AWS::WorkSpacesWeb::GetTrustStoreCertificateRequest, ::AWS::WorkSpacesWeb::GetTrustStoreCertificateResponse, "GET", "/trustStores/{trustStoreArn+}/certificate", path_shape: "GetTrustStoreCertificateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of trust store certificates.
    rest_operation list_trust_store_certificates, "ListTrustStoreCertificates", ::AWS::WorkSpacesWeb::ListTrustStoreCertificatesRequest, ::AWS::WorkSpacesWeb::ListTrustStoreCertificatesResponse, "GET", "/trustStores/{trustStoreArn+}/certificates", path_shape: "ListTrustStoreCertificatesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a user access logging settings resource that can be associated
    # with a web portal.
    rest_operation create_user_access_logging_settings, "CreateUserAccessLoggingSettings", ::AWS::WorkSpacesWeb::CreateUserAccessLoggingSettingsRequest, ::AWS::WorkSpacesWeb::CreateUserAccessLoggingSettingsResponse, "POST", "/userAccessLoggingSettings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets user access logging settings.
    rest_operation get_user_access_logging_settings, "GetUserAccessLoggingSettings", ::AWS::WorkSpacesWeb::GetUserAccessLoggingSettingsRequest, ::AWS::WorkSpacesWeb::GetUserAccessLoggingSettingsResponse, "GET", "/userAccessLoggingSettings/{userAccessLoggingSettingsArn+}", path_shape: "GetUserAccessLoggingSettingsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the user access logging settings.
    rest_operation update_user_access_logging_settings, "UpdateUserAccessLoggingSettings", ::AWS::WorkSpacesWeb::UpdateUserAccessLoggingSettingsRequest, ::AWS::WorkSpacesWeb::UpdateUserAccessLoggingSettingsResponse, "PATCH", "/userAccessLoggingSettings/{userAccessLoggingSettingsArn+}", path_shape: "UpdateUserAccessLoggingSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes user access logging settings.
    rest_operation delete_user_access_logging_settings, "DeleteUserAccessLoggingSettings", ::AWS::WorkSpacesWeb::DeleteUserAccessLoggingSettingsRequest, ::AWS::WorkSpacesWeb::DeleteUserAccessLoggingSettingsResponse, "DELETE", "/userAccessLoggingSettings/{userAccessLoggingSettingsArn+}", path_shape: "DeleteUserAccessLoggingSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of user access logging settings.
    rest_operation list_user_access_logging_settings, "ListUserAccessLoggingSettings", ::AWS::WorkSpacesWeb::ListUserAccessLoggingSettingsRequest, ::AWS::WorkSpacesWeb::ListUserAccessLoggingSettingsResponse, "GET", "/userAccessLoggingSettings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a user settings resource that can be associated with a web
    # portal. Once associated with a web portal, user settings control how
    # users can transfer data between a streaming session and the their
    # local devices.
    rest_operation create_user_settings, "CreateUserSettings", ::AWS::WorkSpacesWeb::CreateUserSettingsRequest, ::AWS::WorkSpacesWeb::CreateUserSettingsResponse, "POST", "/userSettings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets user settings.
    rest_operation get_user_settings, "GetUserSettings", ::AWS::WorkSpacesWeb::GetUserSettingsRequest, ::AWS::WorkSpacesWeb::GetUserSettingsResponse, "GET", "/userSettings/{userSettingsArn+}", path_shape: "GetUserSettingsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the user settings.
    rest_operation update_user_settings, "UpdateUserSettings", ::AWS::WorkSpacesWeb::UpdateUserSettingsRequest, ::AWS::WorkSpacesWeb::UpdateUserSettingsResponse, "PATCH", "/userSettings/{userSettingsArn+}", path_shape: "UpdateUserSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes user settings.
    rest_operation delete_user_settings, "DeleteUserSettings", ::AWS::WorkSpacesWeb::DeleteUserSettingsRequest, ::AWS::WorkSpacesWeb::DeleteUserSettingsResponse, "DELETE", "/userSettings/{userSettingsArn+}", path_shape: "DeleteUserSettingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of user settings.
    rest_operation list_user_settings, "ListUserSettings", ::AWS::WorkSpacesWeb::ListUserSettingsRequest, ::AWS::WorkSpacesWeb::ListUserSettingsResponse, "GET", "/userSettings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(SessionSummary)
      list_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(SessionSummary))

    def list_browser_settings_pages(input : ListBrowserSettingsRequest) : ::Iterator(ListBrowserSettingsResponse)
      Paginators::ListBrowserSettings.new(self, input)
    end

    define_kwargs_overload(:list_browser_settings_pages, ListBrowserSettingsRequest, ::Iterator(ListBrowserSettingsResponse))

    def list_browser_settings_each_item(input : ListBrowserSettingsRequest) : ::Iterator(BrowserSettingsSummary)
      list_browser_settings_pages(input).flat_map do |page|
        page.browser_settings || ::Array(BrowserSettingsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_browser_settings_each_item, ListBrowserSettingsRequest, ::Iterator(BrowserSettingsSummary))

    def list_data_protection_settings_pages(input : ListDataProtectionSettingsRequest) : ::Iterator(ListDataProtectionSettingsResponse)
      Paginators::ListDataProtectionSettings.new(self, input)
    end

    define_kwargs_overload(:list_data_protection_settings_pages, ListDataProtectionSettingsRequest, ::Iterator(ListDataProtectionSettingsResponse))

    def list_data_protection_settings_each_item(input : ListDataProtectionSettingsRequest) : ::Iterator(DataProtectionSettingsSummary)
      list_data_protection_settings_pages(input).flat_map do |page|
        page.data_protection_settings || ::Array(DataProtectionSettingsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_protection_settings_each_item, ListDataProtectionSettingsRequest, ::Iterator(DataProtectionSettingsSummary))

    def list_identity_providers_pages(input : ListIdentityProvidersRequest) : ::Iterator(ListIdentityProvidersResponse)
      Paginators::ListIdentityProviders.new(self, input)
    end

    define_kwargs_overload(:list_identity_providers_pages, ListIdentityProvidersRequest, ::Iterator(ListIdentityProvidersResponse))

    def list_identity_providers_each_item(input : ListIdentityProvidersRequest) : ::Iterator(IdentityProviderSummary)
      list_identity_providers_pages(input).flat_map do |page|
        page.identity_providers || ::Array(IdentityProviderSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_providers_each_item, ListIdentityProvidersRequest, ::Iterator(IdentityProviderSummary))

    def list_ip_access_settings_pages(input : ListIpAccessSettingsRequest) : ::Iterator(ListIpAccessSettingsResponse)
      Paginators::ListIpAccessSettings.new(self, input)
    end

    define_kwargs_overload(:list_ip_access_settings_pages, ListIpAccessSettingsRequest, ::Iterator(ListIpAccessSettingsResponse))

    def list_ip_access_settings_each_item(input : ListIpAccessSettingsRequest) : ::Iterator(IpAccessSettingsSummary)
      list_ip_access_settings_pages(input).flat_map do |page|
        page.ip_access_settings || ::Array(IpAccessSettingsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ip_access_settings_each_item, ListIpAccessSettingsRequest, ::Iterator(IpAccessSettingsSummary))

    def list_network_settings_pages(input : ListNetworkSettingsRequest) : ::Iterator(ListNetworkSettingsResponse)
      Paginators::ListNetworkSettings.new(self, input)
    end

    define_kwargs_overload(:list_network_settings_pages, ListNetworkSettingsRequest, ::Iterator(ListNetworkSettingsResponse))

    def list_network_settings_each_item(input : ListNetworkSettingsRequest) : ::Iterator(NetworkSettingsSummary)
      list_network_settings_pages(input).flat_map do |page|
        page.network_settings || ::Array(NetworkSettingsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_settings_each_item, ListNetworkSettingsRequest, ::Iterator(NetworkSettingsSummary))

    def list_portals_pages(input : ListPortalsRequest) : ::Iterator(ListPortalsResponse)
      Paginators::ListPortals.new(self, input)
    end

    define_kwargs_overload(:list_portals_pages, ListPortalsRequest, ::Iterator(ListPortalsResponse))

    def list_portals_each_item(input : ListPortalsRequest) : ::Iterator(PortalSummary)
      list_portals_pages(input).flat_map do |page|
        page.portals || ::Array(PortalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_portals_each_item, ListPortalsRequest, ::Iterator(PortalSummary))

    def list_session_loggers_pages(input : ListSessionLoggersRequest) : ::Iterator(ListSessionLoggersResponse)
      Paginators::ListSessionLoggers.new(self, input)
    end

    define_kwargs_overload(:list_session_loggers_pages, ListSessionLoggersRequest, ::Iterator(ListSessionLoggersResponse))

    def list_session_loggers_each_item(input : ListSessionLoggersRequest) : ::Iterator(SessionLoggerSummary)
      list_session_loggers_pages(input).flat_map do |page|
        page.session_loggers || ::Array(SessionLoggerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_session_loggers_each_item, ListSessionLoggersRequest, ::Iterator(SessionLoggerSummary))

    def list_trust_stores_pages(input : ListTrustStoresRequest) : ::Iterator(ListTrustStoresResponse)
      Paginators::ListTrustStores.new(self, input)
    end

    define_kwargs_overload(:list_trust_stores_pages, ListTrustStoresRequest, ::Iterator(ListTrustStoresResponse))

    def list_trust_stores_each_item(input : ListTrustStoresRequest) : ::Iterator(TrustStoreSummary)
      list_trust_stores_pages(input).flat_map do |page|
        page.trust_stores || ::Array(TrustStoreSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trust_stores_each_item, ListTrustStoresRequest, ::Iterator(TrustStoreSummary))

    def list_trust_store_certificates_pages(input : ListTrustStoreCertificatesRequest) : ::Iterator(ListTrustStoreCertificatesResponse)
      Paginators::ListTrustStoreCertificates.new(self, input)
    end

    define_kwargs_overload(:list_trust_store_certificates_pages, ListTrustStoreCertificatesRequest, ::Iterator(ListTrustStoreCertificatesResponse))

    def list_trust_store_certificates_each_item(input : ListTrustStoreCertificatesRequest) : ::Iterator(CertificateSummary)
      list_trust_store_certificates_pages(input).flat_map do |page|
        page.certificate_list || ::Array(CertificateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_trust_store_certificates_each_item, ListTrustStoreCertificatesRequest, ::Iterator(CertificateSummary))

    def list_user_access_logging_settings_pages(input : ListUserAccessLoggingSettingsRequest) : ::Iterator(ListUserAccessLoggingSettingsResponse)
      Paginators::ListUserAccessLoggingSettings.new(self, input)
    end

    define_kwargs_overload(:list_user_access_logging_settings_pages, ListUserAccessLoggingSettingsRequest, ::Iterator(ListUserAccessLoggingSettingsResponse))

    def list_user_access_logging_settings_each_item(input : ListUserAccessLoggingSettingsRequest) : ::Iterator(UserAccessLoggingSettingsSummary)
      list_user_access_logging_settings_pages(input).flat_map do |page|
        page.user_access_logging_settings || ::Array(UserAccessLoggingSettingsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_access_logging_settings_each_item, ListUserAccessLoggingSettingsRequest, ::Iterator(UserAccessLoggingSettingsSummary))

    def list_user_settings_pages(input : ListUserSettingsRequest) : ::Iterator(ListUserSettingsResponse)
      Paginators::ListUserSettings.new(self, input)
    end

    define_kwargs_overload(:list_user_settings_pages, ListUserSettingsRequest, ::Iterator(ListUserSettingsResponse))

    def list_user_settings_each_item(input : ListUserSettingsRequest) : ::Iterator(UserSettingsSummary)
      list_user_settings_pages(input).flat_map do |page|
        page.user_settings || ::Array(UserSettingsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_settings_each_item, ListUserSettingsRequest, ::Iterator(UserSettingsSummary))
    OPERATIONS = {
      {name: :expire_session, input: ExpireSessionRequest, output: ExpireSessionResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_browser_settings, input: CreateBrowserSettingsRequest, output: CreateBrowserSettingsResponse, kind: :request},
      {name: :get_browser_settings, input: GetBrowserSettingsRequest, output: GetBrowserSettingsResponse, kind: :request},
      {name: :update_browser_settings, input: UpdateBrowserSettingsRequest, output: UpdateBrowserSettingsResponse, kind: :request},
      {name: :delete_browser_settings, input: DeleteBrowserSettingsRequest, output: DeleteBrowserSettingsResponse, kind: :request},
      {name: :list_browser_settings, input: ListBrowserSettingsRequest, output: ListBrowserSettingsResponse, kind: :request},
      {name: :create_data_protection_settings, input: CreateDataProtectionSettingsRequest, output: CreateDataProtectionSettingsResponse, kind: :request},
      {name: :get_data_protection_settings, input: GetDataProtectionSettingsRequest, output: GetDataProtectionSettingsResponse, kind: :request},
      {name: :update_data_protection_settings, input: UpdateDataProtectionSettingsRequest, output: UpdateDataProtectionSettingsResponse, kind: :request},
      {name: :delete_data_protection_settings, input: DeleteDataProtectionSettingsRequest, output: DeleteDataProtectionSettingsResponse, kind: :request},
      {name: :list_data_protection_settings, input: ListDataProtectionSettingsRequest, output: ListDataProtectionSettingsResponse, kind: :request},
      {name: :create_identity_provider, input: CreateIdentityProviderRequest, output: CreateIdentityProviderResponse, kind: :request},
      {name: :get_identity_provider, input: GetIdentityProviderRequest, output: GetIdentityProviderResponse, kind: :request},
      {name: :update_identity_provider, input: UpdateIdentityProviderRequest, output: UpdateIdentityProviderResponse, kind: :request},
      {name: :delete_identity_provider, input: DeleteIdentityProviderRequest, output: DeleteIdentityProviderResponse, kind: :request},
      {name: :list_identity_providers, input: ListIdentityProvidersRequest, output: ListIdentityProvidersResponse, kind: :request},
      {name: :create_ip_access_settings, input: CreateIpAccessSettingsRequest, output: CreateIpAccessSettingsResponse, kind: :request},
      {name: :get_ip_access_settings, input: GetIpAccessSettingsRequest, output: GetIpAccessSettingsResponse, kind: :request},
      {name: :update_ip_access_settings, input: UpdateIpAccessSettingsRequest, output: UpdateIpAccessSettingsResponse, kind: :request},
      {name: :delete_ip_access_settings, input: DeleteIpAccessSettingsRequest, output: DeleteIpAccessSettingsResponse, kind: :request},
      {name: :list_ip_access_settings, input: ListIpAccessSettingsRequest, output: ListIpAccessSettingsResponse, kind: :request},
      {name: :create_network_settings, input: CreateNetworkSettingsRequest, output: CreateNetworkSettingsResponse, kind: :request},
      {name: :get_network_settings, input: GetNetworkSettingsRequest, output: GetNetworkSettingsResponse, kind: :request},
      {name: :update_network_settings, input: UpdateNetworkSettingsRequest, output: UpdateNetworkSettingsResponse, kind: :request},
      {name: :delete_network_settings, input: DeleteNetworkSettingsRequest, output: DeleteNetworkSettingsResponse, kind: :request},
      {name: :list_network_settings, input: ListNetworkSettingsRequest, output: ListNetworkSettingsResponse, kind: :request},
      {name: :create_portal, input: CreatePortalRequest, output: CreatePortalResponse, kind: :request},
      {name: :get_portal, input: GetPortalRequest, output: GetPortalResponse, kind: :request},
      {name: :update_portal, input: UpdatePortalRequest, output: UpdatePortalResponse, kind: :request},
      {name: :delete_portal, input: DeletePortalRequest, output: DeletePortalResponse, kind: :request},
      {name: :list_portals, input: ListPortalsRequest, output: ListPortalsResponse, kind: :request},
      {name: :associate_browser_settings, input: AssociateBrowserSettingsRequest, output: AssociateBrowserSettingsResponse, kind: :request},
      {name: :associate_data_protection_settings, input: AssociateDataProtectionSettingsRequest, output: AssociateDataProtectionSettingsResponse, kind: :request},
      {name: :associate_ip_access_settings, input: AssociateIpAccessSettingsRequest, output: AssociateIpAccessSettingsResponse, kind: :request},
      {name: :associate_network_settings, input: AssociateNetworkSettingsRequest, output: AssociateNetworkSettingsResponse, kind: :request},
      {name: :associate_session_logger, input: AssociateSessionLoggerRequest, output: AssociateSessionLoggerResponse, kind: :request},
      {name: :associate_trust_store, input: AssociateTrustStoreRequest, output: AssociateTrustStoreResponse, kind: :request},
      {name: :associate_user_access_logging_settings, input: AssociateUserAccessLoggingSettingsRequest, output: AssociateUserAccessLoggingSettingsResponse, kind: :request},
      {name: :associate_user_settings, input: AssociateUserSettingsRequest, output: AssociateUserSettingsResponse, kind: :request},
      {name: :disassociate_browser_settings, input: DisassociateBrowserSettingsRequest, output: DisassociateBrowserSettingsResponse, kind: :request},
      {name: :disassociate_data_protection_settings, input: DisassociateDataProtectionSettingsRequest, output: DisassociateDataProtectionSettingsResponse, kind: :request},
      {name: :disassociate_ip_access_settings, input: DisassociateIpAccessSettingsRequest, output: DisassociateIpAccessSettingsResponse, kind: :request},
      {name: :disassociate_network_settings, input: DisassociateNetworkSettingsRequest, output: DisassociateNetworkSettingsResponse, kind: :request},
      {name: :disassociate_session_logger, input: DisassociateSessionLoggerRequest, output: DisassociateSessionLoggerResponse, kind: :request},
      {name: :disassociate_trust_store, input: DisassociateTrustStoreRequest, output: DisassociateTrustStoreResponse, kind: :request},
      {name: :disassociate_user_access_logging_settings, input: DisassociateUserAccessLoggingSettingsRequest, output: DisassociateUserAccessLoggingSettingsResponse, kind: :request},
      {name: :disassociate_user_settings, input: DisassociateUserSettingsRequest, output: DisassociateUserSettingsResponse, kind: :request},
      {name: :get_portal_service_provider_metadata, input: GetPortalServiceProviderMetadataRequest, output: GetPortalServiceProviderMetadataResponse, kind: :request},
      {name: :create_session_logger, input: CreateSessionLoggerRequest, output: CreateSessionLoggerResponse, kind: :request},
      {name: :get_session_logger, input: GetSessionLoggerRequest, output: GetSessionLoggerResponse, kind: :request},
      {name: :update_session_logger, input: UpdateSessionLoggerRequest, output: UpdateSessionLoggerResponse, kind: :request},
      {name: :delete_session_logger, input: DeleteSessionLoggerRequest, output: DeleteSessionLoggerResponse, kind: :request},
      {name: :list_session_loggers, input: ListSessionLoggersRequest, output: ListSessionLoggersResponse, kind: :request},
      {name: :create_trust_store, input: CreateTrustStoreRequest, output: CreateTrustStoreResponse, kind: :request},
      {name: :get_trust_store, input: GetTrustStoreRequest, output: GetTrustStoreResponse, kind: :request},
      {name: :update_trust_store, input: UpdateTrustStoreRequest, output: UpdateTrustStoreResponse, kind: :request},
      {name: :delete_trust_store, input: DeleteTrustStoreRequest, output: DeleteTrustStoreResponse, kind: :request},
      {name: :list_trust_stores, input: ListTrustStoresRequest, output: ListTrustStoresResponse, kind: :request},
      {name: :get_trust_store_certificate, input: GetTrustStoreCertificateRequest, output: GetTrustStoreCertificateResponse, kind: :request},
      {name: :list_trust_store_certificates, input: ListTrustStoreCertificatesRequest, output: ListTrustStoreCertificatesResponse, kind: :request},
      {name: :create_user_access_logging_settings, input: CreateUserAccessLoggingSettingsRequest, output: CreateUserAccessLoggingSettingsResponse, kind: :request},
      {name: :get_user_access_logging_settings, input: GetUserAccessLoggingSettingsRequest, output: GetUserAccessLoggingSettingsResponse, kind: :request},
      {name: :update_user_access_logging_settings, input: UpdateUserAccessLoggingSettingsRequest, output: UpdateUserAccessLoggingSettingsResponse, kind: :request},
      {name: :delete_user_access_logging_settings, input: DeleteUserAccessLoggingSettingsRequest, output: DeleteUserAccessLoggingSettingsResponse, kind: :request},
      {name: :list_user_access_logging_settings, input: ListUserAccessLoggingSettingsRequest, output: ListUserAccessLoggingSettingsResponse, kind: :request},
      {name: :create_user_settings, input: CreateUserSettingsRequest, output: CreateUserSettingsResponse, kind: :request},
      {name: :get_user_settings, input: GetUserSettingsRequest, output: GetUserSettingsResponse, kind: :request},
      {name: :update_user_settings, input: UpdateUserSettingsRequest, output: UpdateUserSettingsResponse, kind: :request},
      {name: :delete_user_settings, input: DeleteUserSettingsRequest, output: DeleteUserSettingsResponse, kind: :request},
      {name: :list_user_settings, input: ListUserSettingsRequest, output: ListUserSettingsResponse, kind: :request},
    }
  end
end
