require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AmplifyGen3
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "amplifygen3", sdk_id: "AmplifyGen3")
    end

    private RETRYABLE_ERRORS_DELETEGITCONNECTION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEGITCONNECTION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEIDENTITYPROVIDERCONFIG        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEIDENTITYPROVIDERCONFIG       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLEACCESSCONTROL                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLEACCESSCONTROL               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLEACCESSCONTROL                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ENABLEACCESSCONTROL                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSCONTROL                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSCONTROL                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPIKEY                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPIKEY                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFILE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFILE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFOLDER                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFOLDER                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETIDENTITYPROVIDERCONFIG           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETIDENTITYPROVIDERCONFIG          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESTOREWINDOW                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESTOREWINDOW                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSCONTROLS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSCONTROLS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPIKEYS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPIKEYS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINASSOCIATIONSFORACCOUNT    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDOMAINASSOCIATIONSFORACCOUNT   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGITBRANCHES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGITBRANCHES                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGITCONNECTIONS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGITCONNECTIONS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINTEGRATIONTYPES                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINTEGRATIONTYPES               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPLANVIOLATIONS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPLANVIOLATIONS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREPOSITORIES                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREPOSITORIES                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTIDENTITYPROVIDERCONFIG           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTIDENTITYPROVIDERCONFIG          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESETCACHE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESETCACHE                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESTOREBRANCH                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESTOREBRANCH                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REVOKEAPIKEY                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REVOKEAPIKEY                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ROTATEIDENTITYPROVIDERSECRET        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ROTATEIDENTITYPROVIDERSECRET       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTAUTHORIZATIONFLOW              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTAUTHORIZATIONFLOW             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCACHEREVALIDATION              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTCACHEREVALIDATION             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCESSCONTROL                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCESSCONTROL                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPP                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPP                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEAPP                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEAPP                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEAPP                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEAPP                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTAPPS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTAPPS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTFORKPULLREQUESTDEPLOYMENT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACCEPTFORKPULLREQUESTDEPLOYMENT    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEAPP                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEAPP                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBACKENDFROMAPP                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEBACKENDFROMAPP               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEPLOYMENTSFORAPP               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEPLOYMENTSFORAPP              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESUMEBACKEND                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESUMEBACKEND                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAINASSOCIATION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDOMAINASSOCIATION               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDOMAINASSOCIATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDOMAINASSOCIATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAINASSOCIATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDOMAINASSOCIATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINASSOCIATIONSFORAPP        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDOMAINASSOCIATIONSFORAPP       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDOMAINASSOCIATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDOMAINASSOCIATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAINCONNECTURL                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDOMAINCONNECTURL                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENT                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENT                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENVIRONMENT                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENVIRONMENT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENT                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEENVIRONMENT                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEENVIRONMENT                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEENVIRONMENTVARIABLES          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEENVIRONMENTVARIABLES         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDEPLOYMENTSFORENVIRONMENT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDEPLOYMENTSFORENVIRONMENT      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENVIRONMENTVARIABLES            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENVIRONMENTVARIABLES           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTENVIRONMENTVARIABLES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTENVIRONMENTVARIABLES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETALIAS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETALIAS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEALIASROUTING                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEALIASROUTING                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEALIAS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEALIAS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTALIASES                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTALIASES                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELGRADUALROLLOUT                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELGRADUALROLLOUT               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBRANCH                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBRANCH                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBRANCH                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEBRANCH                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBRANCHES                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBRANCHES                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDEPLOYMENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDEPLOYMENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDEPLOYMENT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDEPLOYMENT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDEPLOYMENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDEPLOYMENT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINTEGRATIONCONFIGURATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINTEGRATIONCONFIGURATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEINTEGRATIONCONFIGURATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEINTEGRATIONCONFIGURATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINTEGRATIONCONFIGURATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEINTEGRATIONCONFIGURATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINTEGRATIONCONFIGURATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEINTEGRATIONCONFIGURATION     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINTEGRATIONCONFIGURATIONS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINTEGRATIONCONFIGURATIONS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINTEGRATIONCONNECTION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEINTEGRATIONCONNECTION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINTEGRATIONCONNECTION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINTEGRATIONCONNECTION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINTEGRATIONCONNECTION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEINTEGRATIONCONNECTION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINTEGRATIONCONNECTIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINTEGRATIONCONNECTIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETNETWORKCONNECTOR                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETNETWORKCONNECTOR                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATENETWORKCONNECTOR              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATENETWORKCONNECTOR             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETENETWORKCONNECTOR              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETENETWORKCONNECTOR             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNETWORKCONNECTORS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTNETWORKCONNECTORS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATENETWORKCONNECTOR              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATENETWORKCONNECTOR             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENVIRONMENTSFORNETWORKCONNECTOR  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENVIRONMENTSFORNETWORKCONNECTOR = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESOURCEUPLOAD                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESOURCEUPLOAD                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSOURCEUPLOAD                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSOURCEUPLOAD                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESOURCEUPLOAD                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESOURCEUPLOAD                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSOURCEUPLOADS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSOURCEUPLOADS                  = ::Set(::String){"ThrottlingException"}
    # Deletes a Git connection, so that the service can no longer access
    # repositories through it. This operation doesn't remove the app
    # installation or authorization from your Git provider account. To
    # remove them, use your Git provider's settings. If the connection
    # doesn't exist, the operation succeeds and does nothing.
    rest_operation delete_git_connection, "DeleteGitConnection", ::AWS::AmplifyGen3::DeleteGitConnectionRequest, nil, "DELETE", "/git-connections/connections", return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGITCONNECTION, throttling_error_codes: THROTTLING_ERRORS_DELETEGITCONNECTION}

    # Deletes the identity provider configuration for a Gen 3 app.
    rest_operation delete_identity_provider_config, "DeleteIdentityProviderConfig", ::AWS::AmplifyGen3::DeleteIdentityProviderConfigRequest, ::AWS::AmplifyGen3::DeleteIdentityProviderConfigResponse, "DELETE", "/apps/{AppName}/identity-provider-config", path_shape: "DeleteIdentityProviderConfigRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEIDENTITYPROVIDERCONFIG, throttling_error_codes: THROTTLING_ERRORS_DELETEIDENTITYPROVIDERCONFIG}

    # Disables access control for an environment of a Gen 3 app.
    rest_operation disable_access_control, "DisableAccessControl", ::AWS::AmplifyGen3::DisableAccessControlRequest, ::AWS::AmplifyGen3::DisableAccessControlResponse, "DELETE", "/apps/{AppName}/environments/{EnvironmentName}/access-control", path_shape: "DisableAccessControlRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLEACCESSCONTROL, throttling_error_codes: THROTTLING_ERRORS_DISABLEACCESSCONTROL}

    # Enables access control for an environment of a Gen 3 app so that only
    # authorized users can access it.
    rest_operation enable_access_control, "EnableAccessControl", ::AWS::AmplifyGen3::EnableAccessControlRequest, ::AWS::AmplifyGen3::EnableAccessControlResponse, "POST", "/apps/{AppName}/environments/{EnvironmentName}/access-control", path_shape: "EnableAccessControlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLEACCESSCONTROL, throttling_error_codes: THROTTLING_ERRORS_ENABLEACCESSCONTROL}

    # Retrieves the access control configuration for an environment of a Gen
    # 3 app.
    rest_operation get_access_control, "GetAccessControl", ::AWS::AmplifyGen3::GetAccessControlRequest, ::AWS::AmplifyGen3::GetAccessControlResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/access-control", path_shape: "GetAccessControlRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSCONTROL, throttling_error_codes: THROTTLING_ERRORS_GETACCESSCONTROL}

    # Returns an API key for a branch, including the key value. The key
    # value is a credential. Store it securely and don't log it.
    rest_operation get_api_key, "GetApiKey", ::AWS::AmplifyGen3::GetApiKeyRequest, ::AWS::AmplifyGen3::GetApiKeyResponse, "GET", "/branches/api-keys/{ApiKeyId}", path_shape: "GetApiKeyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAPIKEY, throttling_error_codes: THROTTLING_ERRORS_GETAPIKEY}

    # Gets the contents of a file from a repository branch. Files can be up
    # to 1 MiB. The AWS Management Console uses this operation when you
    # create an app from a repository. To view files in detail, use your Git
    # provider.
    rest_operation get_file, "GetFile", ::AWS::AmplifyGen3::GetFileRequest, ::AWS::AmplifyGen3::GetFileResponse, "GET", "/git-connections/file",
      errors: [AccessDeniedException, GitConnectionDisconnectedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFILE, throttling_error_codes: THROTTLING_ERRORS_GETFILE}

    # Lists the files and subfolders directly inside a folder of a
    # repository branch. The AWS Management Console uses this operation when
    # you create an app from a repository. To browse a repository in detail,
    # use your Git provider.
    rest_operation get_folder, "GetFolder", ::AWS::AmplifyGen3::GetFolderRequest, ::AWS::AmplifyGen3::GetFolderResponse, "GET", "/git-connections/folder",
      errors: [AccessDeniedException, GitConnectionDisconnectedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFOLDER, throttling_error_codes: THROTTLING_ERRORS_GETFOLDER}

    # Retrieves the identity provider configuration for a Gen 3 app.
    rest_operation get_identity_provider_config, "GetIdentityProviderConfig", ::AWS::AmplifyGen3::GetIdentityProviderConfigRequest, ::AWS::AmplifyGen3::GetIdentityProviderConfigResponse, "GET", "/apps/{AppName}/identity-provider-config", path_shape: "GetIdentityProviderConfigRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETIDENTITYPROVIDERCONFIG, throttling_error_codes: THROTTLING_ERRORS_GETIDENTITYPROVIDERCONFIG}

    # Returns the point-in-time restore window for the production branch.
    # The window is the range of times that you can specify in a
    # RestoreBranch request. The latest restorable time advances
    # continuously. If no restore window is available yet, for example
    # because the production branch has no completed deployment, the
    # response omits both times.
    rest_operation get_restore_window, "GetRestoreWindow", ::AWS::AmplifyGen3::GetRestoreWindowRequest, ::AWS::AmplifyGen3::GetRestoreWindowResponse, "GET", "/branches/restore-window",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESTOREWINDOW, throttling_error_codes: THROTTLING_ERRORS_GETRESTOREWINDOW}

    # Returns a list of the access control configurations for a Gen 3 app.
    rest_operation list_access_controls, "ListAccessControls", ::AWS::AmplifyGen3::ListAccessControlsRequest, ::AWS::AmplifyGen3::ListAccessControlsResponse, "GET", "/apps/{AppName}/access-controls", path_shape: "ListAccessControlsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSCONTROLS, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSCONTROLS}

    # Returns a list of the API keys for a branch. The response includes
    # only the metadata for each key, not the key value. To get the value of
    # a key, use GetApiKey.
    rest_operation list_api_keys, "ListApiKeys", ::AWS::AmplifyGen3::ListApiKeysRequest, ::AWS::AmplifyGen3::ListApiKeysResponse, "GET", "/branches/api-keys",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPIKEYS, throttling_error_codes: THROTTLING_ERRORS_LISTAPIKEYS}

    # Returns a list of the domain associations for all Gen 3 apps in the
    # account.
    rest_operation list_domain_associations_for_account, "ListDomainAssociationsForAccount", ::AWS::AmplifyGen3::ListDomainAssociationsForAccountRequest, ::AWS::AmplifyGen3::ListDomainAssociationsForAccountResponse, "GET", "/domains",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINASSOCIATIONSFORACCOUNT, throttling_error_codes: THROTTLING_ERRORS_LISTDOMAINASSOCIATIONSFORACCOUNT}

    # Lists the branches of a repository. The AWS Management Console uses
    # this operation to show the branches that you can choose from when you
    # create an app.
    rest_operation list_git_branches, "ListGitBranches", ::AWS::AmplifyGen3::ListGitBranchesRequest, ::AWS::AmplifyGen3::ListGitBranchesResponse, "GET", "/git-connections/git-branches",
      errors: [AccessDeniedException, GitConnectionDisconnectedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGITBRANCHES, throttling_error_codes: THROTTLING_ERRORS_LISTGITBRANCHES}

    # Lists the GitHub and GitLab accounts that are connected to your AWS
    # account in this Region.
    rest_operation list_git_connections, "ListGitConnections", ::AWS::AmplifyGen3::ListGitConnectionsRequest, ::AWS::AmplifyGen3::ListGitConnectionsResponse, "GET", "/git-connections/connections",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGITCONNECTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTGITCONNECTIONS}

    # Returns a list of the available integrations.
    rest_operation list_integration_types, "ListIntegrationTypes", ::AWS::AmplifyGen3::ListIntegrationTypesRequest, ::AWS::AmplifyGen3::ListIntegrationTypesResponse, "GET", "/integration-types",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINTEGRATIONTYPES, throttling_error_codes: THROTTLING_ERRORS_LISTINTEGRATIONTYPES}

    # List the violations preventing an account to change flat rate plans.
    # An empty list means the account already fits the target plan. If you
    # allow the ListPlanViolations permission for your account, any
    # requestor can see all project names that violate a downgrade from all
    # Regions.
    rest_operation list_plan_violations, "ListPlanViolations", ::AWS::AmplifyGen3::ListPlanViolationsRequest, ::AWS::AmplifyGen3::ListPlanViolationsResponse, "GET", "/violations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPLANVIOLATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTPLANVIOLATIONS}

    # Lists the repositories that a Git connection can access. For GitHub,
    # these are the repositories that you granted to the app installation.
    # For GitLab, these are the projects that you're a member of, with the
    # most recently active first. The AWS Management Console uses this
    # operation to show the repositories that you can choose from when you
    # create an app.
    rest_operation list_repositories, "ListRepositories", ::AWS::AmplifyGen3::ListRepositoriesRequest, ::AWS::AmplifyGen3::ListRepositoriesResponse, "GET", "/git-connections/repositories",
      errors: [AccessDeniedException, GitConnectionDisconnectedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREPOSITORIES, throttling_error_codes: THROTTLING_ERRORS_LISTREPOSITORIES}

    # Returns the tags for an Amplify resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AmplifyGen3::ListTagsForResourceRequest, ::AWS::AmplifyGen3::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Updates the identity provider configuration for a Gen 3 app.
    rest_operation put_identity_provider_config, "PutIdentityProviderConfig", ::AWS::AmplifyGen3::PutIdentityProviderConfigRequest, ::AWS::AmplifyGen3::PutIdentityProviderConfigResponse, "PUT", "/apps/{AppName}/identity-provider-config", path_shape: "PutIdentityProviderConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTIDENTITYPROVIDERCONFIG, throttling_error_codes: THROTTLING_ERRORS_PUTIDENTITYPROVIDERCONFIG}

    # Removes cached content for a deployment of an environment by cache
    # tag.
    rest_operation reset_cache, "ResetCache", ::AWS::AmplifyGen3::ResetCacheRequest, ::AWS::AmplifyGen3::ResetCacheResponse, "POST", "/runtime/reset-cache",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESETCACHE, throttling_error_codes: THROTTLING_ERRORS_RESETCACHE}

    # Restores the data of the production branch to a point in time in a new
    # branch of the Production environment. The production branch isn't
    # changed, and no deployment uses the new branch. The name of the new
    # branch is production- followed by the restore time in seconds since
    # the epoch. The restore runs asynchronously. To connect to the new
    # branch, call GetBranch with the returned branch ARN until it returns a
    # DatabaseConnection. When you no longer need the branch, delete it with
    # DeleteBranch. A request to restore to the same time as an earlier
    # request returns the branch that the earlier request created.
    rest_operation restore_branch, "RestoreBranch", ::AWS::AmplifyGen3::RestoreBranchRequest, ::AWS::AmplifyGen3::RestoreBranchResponse, "POST", "/branches/restore",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESTOREBRANCH, throttling_error_codes: THROTTLING_ERRORS_RESTOREBRANCH}

    # Revokes an API key for a branch. A revoked key has a status of
    # INACTIVE and is rejected. You can't reactivate a revoked key, and
    # Amplify doesn't create a replacement key. Revoking a key that is
    # already revoked succeeds and leaves the key INACTIVE.
    rest_operation revoke_api_key, "RevokeApiKey", ::AWS::AmplifyGen3::RevokeApiKeyRequest, ::AWS::AmplifyGen3::RevokeApiKeyResponse, "POST", "/branches/api-keys/{ApiKeyId}/revoke", path_shape: "RevokeApiKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REVOKEAPIKEY, throttling_error_codes: THROTTLING_ERRORS_REVOKEAPIKEY}

    # Rotates the client secret for the identity provider configuration of a
    # Gen 3 app.
    rest_operation rotate_identity_provider_secret, "RotateIdentityProviderSecret", ::AWS::AmplifyGen3::RotateIdentityProviderSecretRequest, ::AWS::AmplifyGen3::RotateIdentityProviderSecretResponse, "PATCH", "/apps/{AppName}/identity-provider-config/secret", path_shape: "RotateIdentityProviderSecretRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ROTATEIDENTITYPROVIDERSECRET, throttling_error_codes: THROTTLING_ERRORS_ROTATEIDENTITYPROVIDERSECRET}

    # Starts connecting a GitHub or GitLab account to your AWS account. The
    # returned URL opens the Git provider page where you sign in and grant
    # access. The AWS Management Console uses this operation when you
    # connect a Git provider account.
    rest_operation start_authorization_flow, "StartAuthorizationFlow", ::AWS::AmplifyGen3::StartAuthorizationFlowRequest, ::AWS::AmplifyGen3::StartAuthorizationFlowResponse, "POST", "/git-connections/authorization/start",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTAUTHORIZATIONFLOW, throttling_error_codes: THROTTLING_ERRORS_STARTAUTHORIZATIONFLOW}

    # Revalidates cached content for a deployment of an environment by cache
    # tag.
    rest_operation start_cache_revalidation, "StartCacheRevalidation", ::AWS::AmplifyGen3::StartCacheRevalidationRequest, ::AWS::AmplifyGen3::StartCacheRevalidationResponse, "POST", "/runtime/start-cache-revalidation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCACHEREVALIDATION, throttling_error_codes: THROTTLING_ERRORS_STARTCACHEREVALIDATION}

    # Adds tags to an Amplify resource.
    rest_operation tag_resource, "TagResource", ::AWS::AmplifyGen3::TagResourceRequest, ::AWS::AmplifyGen3::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from an Amplify resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AmplifyGen3::UntagResourceRequest, ::AWS::AmplifyGen3::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates the access control configuration for an environment of a Gen 3
    # app.
    rest_operation update_access_control, "UpdateAccessControl", ::AWS::AmplifyGen3::UpdateAccessControlRequest, ::AWS::AmplifyGen3::UpdateAccessControlResponse, "PATCH", "/apps/{AppName}/environments/{EnvironmentName}/access-control", path_shape: "UpdateAccessControlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCESSCONTROL, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCESSCONTROL}

    # Retrieves a Gen 3 app.
    rest_operation get_app, "GetApp", ::AWS::AmplifyGen3::GetAppRequest, ::AWS::AmplifyGen3::GetAppResponse, "GET", "/apps/{AppName}", path_shape: "GetAppRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETAPP, throttling_error_codes: THROTTLING_ERRORS_GETAPP}

    # Updates a Gen 3 app.
    rest_operation update_app, "UpdateApp", ::AWS::AmplifyGen3::UpdateAppRequest, ::AWS::AmplifyGen3::UpdateAppResponse, "PATCH", "/apps/{AppName}", path_shape: "UpdateAppRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEAPP, throttling_error_codes: THROTTLING_ERRORS_UPDATEAPP}

    # Deletes a Gen 3 app.
    rest_operation delete_app, "DeleteApp", ::AWS::AmplifyGen3::DeleteAppRequest, ::AWS::AmplifyGen3::DeleteAppResponse, "DELETE", "/apps/{AppName}", path_shape: "DeleteAppRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEAPP, throttling_error_codes: THROTTLING_ERRORS_DELETEAPP}

    # Returns a list of the existing Gen 3 apps.
    rest_operation list_apps, "ListApps", ::AWS::AmplifyGen3::ListAppsRequest, ::AWS::AmplifyGen3::ListAppsResponse, "GET", "/apps",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTAPPS, throttling_error_codes: THROTTLING_ERRORS_LISTAPPS}

    # Accepts a deployment for a specific commit from a forked-repository
    # pull request. Each commit must be accepted before it can be deployed
    # to a preview environment.
    rest_operation accept_fork_pull_request_deployment, "AcceptForkPullRequestDeployment", ::AWS::AmplifyGen3::AcceptForkPullRequestDeploymentRequest, ::AWS::AmplifyGen3::AcceptForkPullRequestDeploymentResponse, "POST", "/apps/{AppName}/fork-pr-authorizations", path_shape: "AcceptForkPullRequestDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTFORKPULLREQUESTDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_ACCEPTFORKPULLREQUESTDEPLOYMENT}

    # Creates a new Amplify Gen 3 app.
    rest_operation create_app, "CreateApp", ::AWS::AmplifyGen3::CreateAppRequest, ::AWS::AmplifyGen3::CreateAppResponse, "POST", "/apps",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEAPP, throttling_error_codes: THROTTLING_ERRORS_CREATEAPP}

    # Removes the backend from an app. The app remains as a frontend-only
    # app. The request returns after the backend is detached from the app,
    # and the backend and its branches are deleted asynchronously. This
    # permanently deletes the backend's data. If the app has no backend, the
    # request succeeds.
    rest_operation delete_backend_from_app, "DeleteBackendFromApp", ::AWS::AmplifyGen3::DeleteBackendFromAppRequest, ::AWS::AmplifyGen3::DeleteBackendFromAppResponse, "DELETE", "/apps/{AppName}/backend", path_shape: "DeleteBackendFromAppRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBACKENDFROMAPP, throttling_error_codes: THROTTLING_ERRORS_DELETEBACKENDFROMAPP}

    # Returns a list of the deployments for a Gen 3 app.
    rest_operation list_deployments_for_app, "ListDeploymentsForApp", ::AWS::AmplifyGen3::ListDeploymentsForAppRequest, ::AWS::AmplifyGen3::ListDeploymentsForAppResponse, "GET", "/apps/{AppName}/deployments", path_shape: "ListDeploymentsForAppRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEPLOYMENTSFORAPP, throttling_error_codes: THROTTLING_ERRORS_LISTDEPLOYMENTSFORAPP}

    # Resumes the paused backend of an app by restoring its database from a
    # snapshot. The resume runs asynchronously. Call GetApp until the
    # backend status is READY. You can resume only a backend that is PAUSED
    # or PAUSING. For any other status, the request fails with a
    # ConflictException. The operation isn't idempotent: repeating the
    # request after the backend is RESUMING or READY fails with a
    # ConflictException. A backend that was paused because a database
    # reached its storage limit can't be resumed until the plan covers the
    # size of the database or the database is deleted. A backend that used
    # its plan's monthly allowance can't be resumed until the plan is
    # upgraded or the allowance resets at the start of the next month (UTC).
    # In both cases, the request fails with a ConflictException. If the
    # account already has the maximum number of backends and the resume
    # needs a new backend, the request fails with a
    # ServiceQuotaExceededException.
    rest_operation resume_backend, "ResumeBackend", ::AWS::AmplifyGen3::ResumeBackendRequest, ::AWS::AmplifyGen3::ResumeBackendResponse, "POST", "/apps/{AppName}/backend/resume", path_shape: "ResumeBackendRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESUMEBACKEND, throttling_error_codes: THROTTLING_ERRORS_RESUMEBACKEND}

    # Retrieves a domain association for a Gen 3 app.
    rest_operation get_domain_association, "GetDomainAssociation", ::AWS::AmplifyGen3::GetDomainAssociationRequest, ::AWS::AmplifyGen3::GetDomainAssociationResponse, "GET", "/apps/{AppName}/domains/{DomainName}", path_shape: "GetDomainAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAINASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_GETDOMAINASSOCIATION}

    # Updates a domain association for a Gen 3 app.
    rest_operation update_domain_association, "UpdateDomainAssociation", ::AWS::AmplifyGen3::UpdateDomainAssociationRequest, ::AWS::AmplifyGen3::UpdateDomainAssociationResponse, "PATCH", "/apps/{AppName}/domains/{DomainName}", path_shape: "UpdateDomainAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDOMAINASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEDOMAINASSOCIATION}

    # Deletes a domain association for a Gen 3 app.
    rest_operation delete_domain_association, "DeleteDomainAssociation", ::AWS::AmplifyGen3::DeleteDomainAssociationRequest, ::AWS::AmplifyGen3::DeleteDomainAssociationResponse, "DELETE", "/apps/{AppName}/domains/{DomainName}", path_shape: "DeleteDomainAssociationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAINASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_DELETEDOMAINASSOCIATION}

    # Returns a list of the domain associations for a Gen 3 app.
    rest_operation list_domain_associations_for_app, "ListDomainAssociationsForApp", ::AWS::AmplifyGen3::ListDomainAssociationsForAppRequest, ::AWS::AmplifyGen3::ListDomainAssociationsForAppResponse, "GET", "/apps/{AppName}/domains", path_shape: "ListDomainAssociationsForAppRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINASSOCIATIONSFORAPP, throttling_error_codes: THROTTLING_ERRORS_LISTDOMAINASSOCIATIONSFORAPP}

    # Creates a domain association that connects a custom domain to a Gen 3
    # app.
    rest_operation create_domain_association, "CreateDomainAssociation", ::AWS::AmplifyGen3::CreateDomainAssociationRequest, ::AWS::AmplifyGen3::CreateDomainAssociationResponse, "POST", "/apps/{AppName}/domains", path_shape: "CreateDomainAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDOMAINASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_CREATEDOMAINASSOCIATION}

    # Retrieves a signed URL you can use to configure DNS for a custom
    # domain through a supported registrar.
    rest_operation get_domain_connect_url, "GetDomainConnectUrl", ::AWS::AmplifyGen3::GetDomainConnectUrlRequest, ::AWS::AmplifyGen3::GetDomainConnectUrlResponse, "GET", "/apps/{AppName}/domains/{DomainName}/domain-connect", path_shape: "GetDomainConnectUrlRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAINCONNECTURL, throttling_error_codes: THROTTLING_ERRORS_GETDOMAINCONNECTURL}

    # Retrieves an environment for a Gen 3 app.
    rest_operation get_environment, "GetEnvironment", ::AWS::AmplifyGen3::GetEnvironmentRequest, ::AWS::AmplifyGen3::GetEnvironmentResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}", path_shape: "GetEnvironmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENT}

    # Updates an environment for a Gen 3 app.
    rest_operation update_environment, "UpdateEnvironment", ::AWS::AmplifyGen3::UpdateEnvironmentRequest, ::AWS::AmplifyGen3::UpdateEnvironmentResponse, "PATCH", "/apps/{AppName}/environments/{EnvironmentName}", path_shape: "UpdateEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEENVIRONMENT}

    # Deletes an environment for a Gen 3 app.
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::AmplifyGen3::DeleteEnvironmentRequest, ::AWS::AmplifyGen3::DeleteEnvironmentResponse, "DELETE", "/apps/{AppName}/environments/{EnvironmentName}", path_shape: "DeleteEnvironmentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENT}

    # Returns a list of the environments for a Gen 3 app.
    rest_operation list_environments, "ListEnvironments", ::AWS::AmplifyGen3::ListEnvironmentsRequest, ::AWS::AmplifyGen3::ListEnvironmentsResponse, "GET", "/apps/{AppName}/environments", path_shape: "ListEnvironmentsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTS}

    # Creates an environment for a Gen 3 app.
    rest_operation create_environment, "CreateEnvironment", ::AWS::AmplifyGen3::CreateEnvironmentRequest, ::AWS::AmplifyGen3::CreateEnvironmentResponse, "POST", "/apps/{AppName}/environments", path_shape: "CreateEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEENVIRONMENT}

    # Deletes environment variables for an environment of a Gen 3 app.
    rest_operation delete_environment_variables, "DeleteEnvironmentVariables", ::AWS::AmplifyGen3::DeleteEnvironmentVariablesRequest, ::AWS::AmplifyGen3::DeleteEnvironmentVariablesResponse, "DELETE", "/apps/{AppName}/environments/{EnvironmentName}/environment-variables", path_shape: "DeleteEnvironmentVariablesRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEENVIRONMENTVARIABLES, throttling_error_codes: THROTTLING_ERRORS_DELETEENVIRONMENTVARIABLES}

    # Returns a list of the deployments for an environment of a Gen 3 app.
    rest_operation list_deployments_for_environment, "ListDeploymentsForEnvironment", ::AWS::AmplifyGen3::ListDeploymentsForEnvironmentRequest, ::AWS::AmplifyGen3::ListDeploymentsForEnvironmentResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/deployments", path_shape: "ListDeploymentsForEnvironmentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDEPLOYMENTSFORENVIRONMENT, throttling_error_codes: THROTTLING_ERRORS_LISTDEPLOYMENTSFORENVIRONMENT}

    # Returns a list of the environment variables for an environment of a
    # Gen 3 app.
    rest_operation list_environment_variables, "ListEnvironmentVariables", ::AWS::AmplifyGen3::ListEnvironmentVariablesRequest, ::AWS::AmplifyGen3::ListEnvironmentVariablesResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/environment-variables", path_shape: "ListEnvironmentVariablesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTENVIRONMENTVARIABLES, throttling_error_codes: THROTTLING_ERRORS_LISTENVIRONMENTVARIABLES}

    # Updates environment variables for an environment of a Gen 3 app.
    rest_operation put_environment_variables, "PutEnvironmentVariables", ::AWS::AmplifyGen3::PutEnvironmentVariablesRequest, ::AWS::AmplifyGen3::PutEnvironmentVariablesResponse, "PUT", "/apps/{AppName}/environments/{EnvironmentName}/environment-variables", path_shape: "PutEnvironmentVariablesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTENVIRONMENTVARIABLES, throttling_error_codes: THROTTLING_ERRORS_PUTENVIRONMENTVARIABLES}

    # Retrieves an alias for an environment of a Gen 3 app.
    rest_operation get_alias, "GetAlias", ::AWS::AmplifyGen3::GetAliasRequest, ::AWS::AmplifyGen3::GetAliasResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}", path_shape: "GetAliasRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETALIAS, throttling_error_codes: THROTTLING_ERRORS_GETALIAS}

    # Updates the traffic routing for an alias of an environment.
    rest_operation update_alias_routing, "UpdateAliasRouting", ::AWS::AmplifyGen3::UpdateAliasRoutingRequest, ::AWS::AmplifyGen3::UpdateAliasRoutingResponse, "PATCH", "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}", path_shape: "UpdateAliasRoutingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEALIASROUTING, throttling_error_codes: THROTTLING_ERRORS_UPDATEALIASROUTING}

    # Deletes an alias for an environment of a Gen 3 app.
    rest_operation delete_alias, "DeleteAlias", ::AWS::AmplifyGen3::DeleteAliasRequest, ::AWS::AmplifyGen3::DeleteAliasResponse, "DELETE", "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}", path_shape: "DeleteAliasRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEALIAS, throttling_error_codes: THROTTLING_ERRORS_DELETEALIAS}

    # Returns a list of the aliases for an environment of a Gen 3 app.
    rest_operation list_aliases, "ListAliases", ::AWS::AmplifyGen3::ListAliasesRequest, ::AWS::AmplifyGen3::ListAliasesResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/aliases", path_shape: "ListAliasesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTALIASES, throttling_error_codes: THROTTLING_ERRORS_LISTALIASES}

    # Cancels an in-progress gradual rollout for an alias of an environment
    # and returns traffic to the previous deployment.
    rest_operation cancel_gradual_rollout, "CancelGradualRollout", ::AWS::AmplifyGen3::CancelGradualRolloutRequest, ::AWS::AmplifyGen3::CancelGradualRolloutResponse, "POST", "/apps/{AppName}/environments/{EnvironmentName}/aliases/{AliasName}/rollout/cancel", path_shape: "CancelGradualRolloutRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELGRADUALROLLOUT, throttling_error_codes: THROTTLING_ERRORS_CANCELGRADUALROLLOUT}

    # Returns information about a branch of an environment.
    rest_operation get_branch, "GetBranch", ::AWS::AmplifyGen3::GetBranchRequest, ::AWS::AmplifyGen3::GetBranchResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/branches/{BranchName}", path_shape: "GetBranchRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBRANCH, throttling_error_codes: THROTTLING_ERRORS_GETBRANCH}

    # Deletes a branch of an environment and its data. The deletion happens
    # asynchronously. You can't delete the production branch. You can delete
    # other branches even while deployments use them.
    rest_operation delete_branch, "DeleteBranch", ::AWS::AmplifyGen3::DeleteBranchRequest, ::AWS::AmplifyGen3::DeleteBranchResponse, "DELETE", "/apps/{AppName}/environments/{EnvironmentName}/branches/{BranchName}", path_shape: "DeleteBranchRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBRANCH, throttling_error_codes: THROTTLING_ERRORS_DELETEBRANCH}

    # Returns a list of the branches for an environment.
    rest_operation list_branches, "ListBranches", ::AWS::AmplifyGen3::ListBranchesRequest, ::AWS::AmplifyGen3::ListBranchesResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/branches", path_shape: "ListBranchesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBRANCHES, throttling_error_codes: THROTTLING_ERRORS_LISTBRANCHES}

    # Creates a deployment for an environment of a Gen 3 app.
    rest_operation create_deployment, "CreateDeployment", ::AWS::AmplifyGen3::CreateDeploymentRequest, ::AWS::AmplifyGen3::CreateDeploymentResponse, "POST", "/apps/{AppName}/environments/{EnvironmentName}/deployments", path_shape: "CreateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, RoleNotAssumableException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEDEPLOYMENT}

    # Retrieves a deployment for an environment of a Gen 3 app.
    rest_operation get_deployment, "GetDeployment", ::AWS::AmplifyGen3::GetDeploymentRequest, ::AWS::AmplifyGen3::GetDeploymentResponse, "GET", "/apps/{AppName}/environments/{EnvironmentName}/deployments/{DeploymentId}", path_shape: "GetDeploymentRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_GETDEPLOYMENT}

    # Deletes a deployment for an environment of a Gen 3 app.
    rest_operation delete_deployment, "DeleteDeployment", ::AWS::AmplifyGen3::DeleteDeploymentRequest, ::AWS::AmplifyGen3::DeleteDeploymentResponse, "DELETE", "/apps/{AppName}/environments/{EnvironmentName}/deployments/{DeploymentId}", path_shape: "DeleteDeploymentRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDEPLOYMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEDEPLOYMENT}

    # Retrieves an integration configuration.
    rest_operation get_integration_configuration, "GetIntegrationConfiguration", ::AWS::AmplifyGen3::GetIntegrationConfigurationRequest, ::AWS::AmplifyGen3::GetIntegrationConfigurationResponse, "GET", "/integration-configurations/{IntegrationName}", path_shape: "GetIntegrationConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETINTEGRATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETINTEGRATIONCONFIGURATION}

    # Updates an integration configuration.
    rest_operation update_integration_configuration, "UpdateIntegrationConfiguration", ::AWS::AmplifyGen3::UpdateIntegrationConfigurationRequest, ::AWS::AmplifyGen3::UpdateIntegrationConfigurationResponse, "PATCH", "/integration-configurations/{IntegrationName}", path_shape: "UpdateIntegrationConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEINTEGRATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEINTEGRATIONCONFIGURATION}

    # Deletes an integration configuration.
    rest_operation delete_integration_configuration, "DeleteIntegrationConfiguration", ::AWS::AmplifyGen3::DeleteIntegrationConfigurationRequest, ::AWS::AmplifyGen3::DeleteIntegrationConfigurationResponse, "DELETE", "/integration-configurations/{IntegrationName}", path_shape: "DeleteIntegrationConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINTEGRATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETEINTEGRATIONCONFIGURATION}

    # Creates an integration configuration that makes an external resource
    # available to app environments. Amplify Gen 3 handles IAM permissions
    # and credential management automatically, so there are no role
    # assumptions in your application code.
    rest_operation create_integration_configuration, "CreateIntegrationConfiguration", ::AWS::AmplifyGen3::CreateIntegrationConfigurationRequest, ::AWS::AmplifyGen3::CreateIntegrationConfigurationResponse, "POST", "/integration-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINTEGRATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATEINTEGRATIONCONFIGURATION}

    # Returns a list of the integration configurations in the account.
    rest_operation list_integration_configurations, "ListIntegrationConfigurations", ::AWS::AmplifyGen3::ListIntegrationConfigurationsRequest, ::AWS::AmplifyGen3::ListIntegrationConfigurationsResponse, "GET", "/integration-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTINTEGRATIONCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTINTEGRATIONCONFIGURATIONS}

    # Creates a connection between an integration configuration and an
    # environment.
    rest_operation create_integration_connection, "CreateIntegrationConnection", ::AWS::AmplifyGen3::CreateIntegrationConnectionRequest, ::AWS::AmplifyGen3::CreateIntegrationConnectionResponse, "POST", "/integration-connections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINTEGRATIONCONNECTION, throttling_error_codes: THROTTLING_ERRORS_CREATEINTEGRATIONCONNECTION}

    # Retrieves an integration connection.
    rest_operation get_integration_connection, "GetIntegrationConnection", ::AWS::AmplifyGen3::GetIntegrationConnectionRequest, ::AWS::AmplifyGen3::GetIntegrationConnectionResponse, "GET", "/integration-connections/{ConnectionId}", path_shape: "GetIntegrationConnectionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINTEGRATIONCONNECTION, throttling_error_codes: THROTTLING_ERRORS_GETINTEGRATIONCONNECTION}

    # Deletes an integration connection.
    rest_operation delete_integration_connection, "DeleteIntegrationConnection", ::AWS::AmplifyGen3::DeleteIntegrationConnectionRequest, ::AWS::AmplifyGen3::DeleteIntegrationConnectionResponse, "DELETE", "/integration-connections/{ConnectionId}", path_shape: "DeleteIntegrationConnectionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINTEGRATIONCONNECTION, throttling_error_codes: THROTTLING_ERRORS_DELETEINTEGRATIONCONNECTION}

    # Returns a list of the integration connections.
    rest_operation list_integration_connections, "ListIntegrationConnections", ::AWS::AmplifyGen3::ListIntegrationConnectionsRequest, ::AWS::AmplifyGen3::ListIntegrationConnectionsResponse, "GET", "/integration-connections",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINTEGRATIONCONNECTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTINTEGRATIONCONNECTIONS}

    # Retrieves a network connector.
    rest_operation get_network_connector, "GetNetworkConnector", ::AWS::AmplifyGen3::GetNetworkConnectorRequest, ::AWS::AmplifyGen3::GetNetworkConnectorResponse, "GET", "/network-connectors/{NetworkConnectorName}", path_shape: "GetNetworkConnectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETNETWORKCONNECTOR, throttling_error_codes: THROTTLING_ERRORS_GETNETWORKCONNECTOR}

    # Updates a network connector.
    rest_operation update_network_connector, "UpdateNetworkConnector", ::AWS::AmplifyGen3::UpdateNetworkConnectorRequest, ::AWS::AmplifyGen3::UpdateNetworkConnectorResponse, "PATCH", "/network-connectors/{NetworkConnectorName}", path_shape: "UpdateNetworkConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATENETWORKCONNECTOR, throttling_error_codes: THROTTLING_ERRORS_UPDATENETWORKCONNECTOR}

    # Deletes a network connector.
    rest_operation delete_network_connector, "DeleteNetworkConnector", ::AWS::AmplifyGen3::DeleteNetworkConnectorRequest, ::AWS::AmplifyGen3::DeleteNetworkConnectorResponse, "DELETE", "/network-connectors/{NetworkConnectorName}", path_shape: "DeleteNetworkConnectorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETENETWORKCONNECTOR, throttling_error_codes: THROTTLING_ERRORS_DELETENETWORKCONNECTOR}

    # Returns a list of the network connectors.
    rest_operation list_network_connectors, "ListNetworkConnectors", ::AWS::AmplifyGen3::ListNetworkConnectorsRequest, ::AWS::AmplifyGen3::ListNetworkConnectorsResponse, "GET", "/network-connectors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTNETWORKCONNECTORS, throttling_error_codes: THROTTLING_ERRORS_LISTNETWORKCONNECTORS}

    # Creates a network connector that provides a Gen 3 app with access to a
    # virtual private cloud (VPC).
    rest_operation create_network_connector, "CreateNetworkConnector", ::AWS::AmplifyGen3::CreateNetworkConnectorRequest, ::AWS::AmplifyGen3::CreateNetworkConnectorResponse, "POST", "/network-connectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATENETWORKCONNECTOR, throttling_error_codes: THROTTLING_ERRORS_CREATENETWORKCONNECTOR}

    # Returns a list of the environments that have a network connector.
    rest_operation get_environments_for_network_connector, "GetEnvironmentsForNetworkConnector", ::AWS::AmplifyGen3::GetEnvironmentsForNetworkConnectorRequest, ::AWS::AmplifyGen3::GetEnvironmentsForNetworkConnectorResponse, "GET", "/network-connectors/{NetworkConnectorName}/environments", path_shape: "GetEnvironmentsForNetworkConnectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENVIRONMENTSFORNETWORKCONNECTOR, throttling_error_codes: THROTTLING_ERRORS_GETENVIRONMENTSFORNETWORKCONNECTOR}

    # Creates a source upload and returns a presigned URL for uploading
    # application source artifacts from .zip files.
    rest_operation create_source_upload, "CreateSourceUpload", ::AWS::AmplifyGen3::CreateSourceUploadRequest, ::AWS::AmplifyGen3::CreateSourceUploadResponse, "POST", "/source-uploads",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATESOURCEUPLOAD, throttling_error_codes: THROTTLING_ERRORS_CREATESOURCEUPLOAD}

    # Retrieves a source upload.
    rest_operation get_source_upload, "GetSourceUpload", ::AWS::AmplifyGen3::GetSourceUploadRequest, ::AWS::AmplifyGen3::GetSourceUploadResponse, "GET", "/source-uploads/{SourceUploadId}", path_shape: "GetSourceUploadRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSOURCEUPLOAD, throttling_error_codes: THROTTLING_ERRORS_GETSOURCEUPLOAD}

    # Deletes a source upload.
    rest_operation delete_source_upload, "DeleteSourceUpload", ::AWS::AmplifyGen3::DeleteSourceUploadRequest, nil, "DELETE", "/source-uploads/{SourceUploadId}", return_type: Nil, path_shape: "DeleteSourceUploadRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESOURCEUPLOAD, throttling_error_codes: THROTTLING_ERRORS_DELETESOURCEUPLOAD}

    # Returns a list of the source uploads in the account.
    rest_operation list_source_uploads, "ListSourceUploads", ::AWS::AmplifyGen3::ListSourceUploadsRequest, ::AWS::AmplifyGen3::ListSourceUploadsResponse, "GET", "/source-uploads",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSOURCEUPLOADS, throttling_error_codes: THROTTLING_ERRORS_LISTSOURCEUPLOADS}

    def list_access_controls_pages(input : ListAccessControlsRequest) : ::Iterator(ListAccessControlsResponse)
      Paginators::ListAccessControls.new(self, input)
    end

    define_kwargs_overload(:list_access_controls_pages, ListAccessControlsRequest, ::Iterator(ListAccessControlsResponse))

    def list_access_controls_each_item(input : ListAccessControlsRequest) : ::Iterator(AccessControlSummary)
      list_access_controls_pages(input).flat_map do |page|
        page.access_controls || ::Array(AccessControlSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_controls_each_item, ListAccessControlsRequest, ::Iterator(AccessControlSummary))

    def list_api_keys_pages(input : ListApiKeysRequest) : ::Iterator(ListApiKeysResponse)
      Paginators::ListApiKeys.new(self, input)
    end

    define_kwargs_overload(:list_api_keys_pages, ListApiKeysRequest, ::Iterator(ListApiKeysResponse))

    def list_api_keys_each_item(input : ListApiKeysRequest) : ::Iterator(ApiKeySummary)
      list_api_keys_pages(input).flat_map do |page|
        page.api_keys || ::Array(ApiKeySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_api_keys_each_item, ListApiKeysRequest, ::Iterator(ApiKeySummary))

    def list_domain_associations_for_account_pages(input : ListDomainAssociationsForAccountRequest) : ::Iterator(ListDomainAssociationsForAccountResponse)
      Paginators::ListDomainAssociationsForAccount.new(self, input)
    end

    define_kwargs_overload(:list_domain_associations_for_account_pages, ListDomainAssociationsForAccountRequest, ::Iterator(ListDomainAssociationsForAccountResponse))

    def list_domain_associations_for_account_each_item(input : ListDomainAssociationsForAccountRequest) : ::Iterator(DomainAssociationAccountSummary)
      list_domain_associations_for_account_pages(input).flat_map do |page|
        page.domain_associations || ::Array(DomainAssociationAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_associations_for_account_each_item, ListDomainAssociationsForAccountRequest, ::Iterator(DomainAssociationAccountSummary))

    def list_git_branches_pages(input : ListGitBranchesRequest) : ::Iterator(ListGitBranchesResponse)
      Paginators::ListGitBranches.new(self, input)
    end

    define_kwargs_overload(:list_git_branches_pages, ListGitBranchesRequest, ::Iterator(ListGitBranchesResponse))

    def list_git_branches_each_item(input : ListGitBranchesRequest) : ::Iterator(GitBranchSummary)
      list_git_branches_pages(input).flat_map do |page|
        page.branches || ::Array(GitBranchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_git_branches_each_item, ListGitBranchesRequest, ::Iterator(GitBranchSummary))

    def list_git_connections_pages(input : ListGitConnectionsRequest) : ::Iterator(ListGitConnectionsResponse)
      Paginators::ListGitConnections.new(self, input)
    end

    define_kwargs_overload(:list_git_connections_pages, ListGitConnectionsRequest, ::Iterator(ListGitConnectionsResponse))

    def list_git_connections_each_item(input : ListGitConnectionsRequest) : ::Iterator(GitConnectionSummary)
      list_git_connections_pages(input).flat_map do |page|
        page.git_connections || ::Array(GitConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_git_connections_each_item, ListGitConnectionsRequest, ::Iterator(GitConnectionSummary))

    def list_integration_types_pages(input : ListIntegrationTypesRequest) : ::Iterator(ListIntegrationTypesResponse)
      Paginators::ListIntegrationTypes.new(self, input)
    end

    define_kwargs_overload(:list_integration_types_pages, ListIntegrationTypesRequest, ::Iterator(ListIntegrationTypesResponse))

    def list_integration_types_each_item(input : ListIntegrationTypesRequest) : ::Iterator(IntegrationType)
      list_integration_types_pages(input).flat_map do |page|
        page.integration_types || ::Array(IntegrationType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integration_types_each_item, ListIntegrationTypesRequest, ::Iterator(IntegrationType))

    def list_plan_violations_pages(input : ListPlanViolationsRequest) : ::Iterator(ListPlanViolationsResponse)
      Paginators::ListPlanViolations.new(self, input)
    end

    define_kwargs_overload(:list_plan_violations_pages, ListPlanViolationsRequest, ::Iterator(ListPlanViolationsResponse))

    def list_plan_violations_each_item(input : ListPlanViolationsRequest) : ::Iterator(PlanViolation)
      list_plan_violations_pages(input).flat_map do |page|
        page.violations || ::Array(PlanViolation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plan_violations_each_item, ListPlanViolationsRequest, ::Iterator(PlanViolation))

    def list_repositories_pages(input : ListRepositoriesRequest) : ::Iterator(ListRepositoriesResponse)
      Paginators::ListRepositories.new(self, input)
    end

    define_kwargs_overload(:list_repositories_pages, ListRepositoriesRequest, ::Iterator(ListRepositoriesResponse))

    def list_repositories_each_item(input : ListRepositoriesRequest) : ::Iterator(RepositorySummary)
      list_repositories_pages(input).flat_map do |page|
        page.repositories || ::Array(RepositorySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_repositories_each_item, ListRepositoriesRequest, ::Iterator(RepositorySummary))

    def list_apps_pages(input : ListAppsRequest) : ::Iterator(ListAppsResponse)
      Paginators::ListApps.new(self, input)
    end

    define_kwargs_overload(:list_apps_pages, ListAppsRequest, ::Iterator(ListAppsResponse))

    def list_apps_each_item(input : ListAppsRequest) : ::Iterator(AppSummary)
      list_apps_pages(input).flat_map do |page|
        page.apps || ::Array(AppSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apps_each_item, ListAppsRequest, ::Iterator(AppSummary))

    def list_deployments_for_app_pages(input : ListDeploymentsForAppRequest) : ::Iterator(ListDeploymentsForAppResponse)
      Paginators::ListDeploymentsForApp.new(self, input)
    end

    define_kwargs_overload(:list_deployments_for_app_pages, ListDeploymentsForAppRequest, ::Iterator(ListDeploymentsForAppResponse))

    def list_deployments_for_app_each_item(input : ListDeploymentsForAppRequest) : ::Iterator(DeploymentSummary)
      list_deployments_for_app_pages(input).flat_map do |page|
        page.deployments || ::Array(DeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_for_app_each_item, ListDeploymentsForAppRequest, ::Iterator(DeploymentSummary))

    def list_domain_associations_for_app_pages(input : ListDomainAssociationsForAppRequest) : ::Iterator(ListDomainAssociationsForAppResponse)
      Paginators::ListDomainAssociationsForApp.new(self, input)
    end

    define_kwargs_overload(:list_domain_associations_for_app_pages, ListDomainAssociationsForAppRequest, ::Iterator(ListDomainAssociationsForAppResponse))

    def list_domain_associations_for_app_each_item(input : ListDomainAssociationsForAppRequest) : ::Iterator(DomainAssociationSummary)
      list_domain_associations_for_app_pages(input).flat_map do |page|
        page.domain_associations || ::Array(DomainAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_associations_for_app_each_item, ListDomainAssociationsForAppRequest, ::Iterator(DomainAssociationSummary))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(EnvironmentSummary)
      list_environments_pages(input).flat_map do |page|
        page.environments || ::Array(EnvironmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(EnvironmentSummary))

    def list_deployments_for_environment_pages(input : ListDeploymentsForEnvironmentRequest) : ::Iterator(ListDeploymentsForEnvironmentResponse)
      Paginators::ListDeploymentsForEnvironment.new(self, input)
    end

    define_kwargs_overload(:list_deployments_for_environment_pages, ListDeploymentsForEnvironmentRequest, ::Iterator(ListDeploymentsForEnvironmentResponse))

    def list_deployments_for_environment_each_item(input : ListDeploymentsForEnvironmentRequest) : ::Iterator(DeploymentSummary)
      list_deployments_for_environment_pages(input).flat_map do |page|
        page.deployments || ::Array(DeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_for_environment_each_item, ListDeploymentsForEnvironmentRequest, ::Iterator(DeploymentSummary))

    def list_environment_variables_pages(input : ListEnvironmentVariablesRequest) : ::Iterator(ListEnvironmentVariablesResponse)
      Paginators::ListEnvironmentVariables.new(self, input)
    end

    define_kwargs_overload(:list_environment_variables_pages, ListEnvironmentVariablesRequest, ::Iterator(ListEnvironmentVariablesResponse))

    def list_environment_variables_each_item(input : ListEnvironmentVariablesRequest) : ::Iterator(EnvironmentVariableOutput)
      list_environment_variables_pages(input).flat_map do |page|
        page.environment_variables || ::Array(EnvironmentVariableOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environment_variables_each_item, ListEnvironmentVariablesRequest, ::Iterator(EnvironmentVariableOutput))

    def list_aliases_pages(input : ListAliasesRequest) : ::Iterator(ListAliasesResponse)
      Paginators::ListAliases.new(self, input)
    end

    define_kwargs_overload(:list_aliases_pages, ListAliasesRequest, ::Iterator(ListAliasesResponse))

    def list_aliases_each_item(input : ListAliasesRequest) : ::Iterator(AliasSummary)
      list_aliases_pages(input).flat_map do |page|
        page.aliases || ::Array(AliasSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aliases_each_item, ListAliasesRequest, ::Iterator(AliasSummary))

    def list_branches_pages(input : ListBranchesRequest) : ::Iterator(ListBranchesResponse)
      Paginators::ListBranches.new(self, input)
    end

    define_kwargs_overload(:list_branches_pages, ListBranchesRequest, ::Iterator(ListBranchesResponse))

    def list_branches_each_item(input : ListBranchesRequest) : ::Iterator(BranchSummary)
      list_branches_pages(input).flat_map do |page|
        page.branches || ::Array(BranchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_branches_each_item, ListBranchesRequest, ::Iterator(BranchSummary))

    def list_integration_configurations_pages(input : ListIntegrationConfigurationsRequest) : ::Iterator(ListIntegrationConfigurationsResponse)
      Paginators::ListIntegrationConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_integration_configurations_pages, ListIntegrationConfigurationsRequest, ::Iterator(ListIntegrationConfigurationsResponse))

    def list_integration_configurations_each_item(input : ListIntegrationConfigurationsRequest) : ::Iterator(IntegrationConfigurationSummary)
      list_integration_configurations_pages(input).flat_map do |page|
        page.integration_configurations || ::Array(IntegrationConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integration_configurations_each_item, ListIntegrationConfigurationsRequest, ::Iterator(IntegrationConfigurationSummary))

    def list_integration_connections_pages(input : ListIntegrationConnectionsRequest) : ::Iterator(ListIntegrationConnectionsResponse)
      Paginators::ListIntegrationConnections.new(self, input)
    end

    define_kwargs_overload(:list_integration_connections_pages, ListIntegrationConnectionsRequest, ::Iterator(ListIntegrationConnectionsResponse))

    def list_integration_connections_each_item(input : ListIntegrationConnectionsRequest) : ::Iterator(IntegrationConnectionSummary)
      list_integration_connections_pages(input).flat_map do |page|
        page.integration_connections || ::Array(IntegrationConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_integration_connections_each_item, ListIntegrationConnectionsRequest, ::Iterator(IntegrationConnectionSummary))

    def list_network_connectors_pages(input : ListNetworkConnectorsRequest) : ::Iterator(ListNetworkConnectorsResponse)
      Paginators::ListNetworkConnectors.new(self, input)
    end

    define_kwargs_overload(:list_network_connectors_pages, ListNetworkConnectorsRequest, ::Iterator(ListNetworkConnectorsResponse))

    def list_network_connectors_each_item(input : ListNetworkConnectorsRequest) : ::Iterator(NetworkConnectorSummary)
      list_network_connectors_pages(input).flat_map do |page|
        page.network_connectors || ::Array(NetworkConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_connectors_each_item, ListNetworkConnectorsRequest, ::Iterator(NetworkConnectorSummary))

    def get_environments_for_network_connector_pages(input : GetEnvironmentsForNetworkConnectorRequest) : ::Iterator(GetEnvironmentsForNetworkConnectorResponse)
      Paginators::GetEnvironmentsForNetworkConnector.new(self, input)
    end

    define_kwargs_overload(:get_environments_for_network_connector_pages, GetEnvironmentsForNetworkConnectorRequest, ::Iterator(GetEnvironmentsForNetworkConnectorResponse))

    def get_environments_for_network_connector_each_item(input : GetEnvironmentsForNetworkConnectorRequest) : ::Iterator(ConnectorReferenceSummary)
      get_environments_for_network_connector_pages(input).flat_map do |page|
        page.connector_references || ::Array(ConnectorReferenceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_environments_for_network_connector_each_item, GetEnvironmentsForNetworkConnectorRequest, ::Iterator(ConnectorReferenceSummary))

    def list_source_uploads_pages(input : ListSourceUploadsRequest) : ::Iterator(ListSourceUploadsResponse)
      Paginators::ListSourceUploads.new(self, input)
    end

    define_kwargs_overload(:list_source_uploads_pages, ListSourceUploadsRequest, ::Iterator(ListSourceUploadsResponse))

    def list_source_uploads_each_item(input : ListSourceUploadsRequest) : ::Iterator(SourceUploadSummary)
      list_source_uploads_pages(input).flat_map do |page|
        page.source_uploads || ::Array(SourceUploadSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_uploads_each_item, ListSourceUploadsRequest, ::Iterator(SourceUploadSummary))
    OPERATIONS = {
      {name: :delete_git_connection, input: DeleteGitConnectionRequest, output: Nil, kind: :request},
      {name: :delete_identity_provider_config, input: DeleteIdentityProviderConfigRequest, output: DeleteIdentityProviderConfigResponse, kind: :request},
      {name: :disable_access_control, input: DisableAccessControlRequest, output: DisableAccessControlResponse, kind: :request},
      {name: :enable_access_control, input: EnableAccessControlRequest, output: EnableAccessControlResponse, kind: :request},
      {name: :get_access_control, input: GetAccessControlRequest, output: GetAccessControlResponse, kind: :request},
      {name: :get_api_key, input: GetApiKeyRequest, output: GetApiKeyResponse, kind: :request},
      {name: :get_file, input: GetFileRequest, output: GetFileResponse, kind: :request},
      {name: :get_folder, input: GetFolderRequest, output: GetFolderResponse, kind: :request},
      {name: :get_identity_provider_config, input: GetIdentityProviderConfigRequest, output: GetIdentityProviderConfigResponse, kind: :request},
      {name: :get_restore_window, input: GetRestoreWindowRequest, output: GetRestoreWindowResponse, kind: :request},
      {name: :list_access_controls, input: ListAccessControlsRequest, output: ListAccessControlsResponse, kind: :request},
      {name: :list_api_keys, input: ListApiKeysRequest, output: ListApiKeysResponse, kind: :request},
      {name: :list_domain_associations_for_account, input: ListDomainAssociationsForAccountRequest, output: ListDomainAssociationsForAccountResponse, kind: :request},
      {name: :list_git_branches, input: ListGitBranchesRequest, output: ListGitBranchesResponse, kind: :request},
      {name: :list_git_connections, input: ListGitConnectionsRequest, output: ListGitConnectionsResponse, kind: :request},
      {name: :list_integration_types, input: ListIntegrationTypesRequest, output: ListIntegrationTypesResponse, kind: :request},
      {name: :list_plan_violations, input: ListPlanViolationsRequest, output: ListPlanViolationsResponse, kind: :request},
      {name: :list_repositories, input: ListRepositoriesRequest, output: ListRepositoriesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_identity_provider_config, input: PutIdentityProviderConfigRequest, output: PutIdentityProviderConfigResponse, kind: :request},
      {name: :reset_cache, input: ResetCacheRequest, output: ResetCacheResponse, kind: :request},
      {name: :restore_branch, input: RestoreBranchRequest, output: RestoreBranchResponse, kind: :request},
      {name: :revoke_api_key, input: RevokeApiKeyRequest, output: RevokeApiKeyResponse, kind: :request},
      {name: :rotate_identity_provider_secret, input: RotateIdentityProviderSecretRequest, output: RotateIdentityProviderSecretResponse, kind: :request},
      {name: :start_authorization_flow, input: StartAuthorizationFlowRequest, output: StartAuthorizationFlowResponse, kind: :request},
      {name: :start_cache_revalidation, input: StartCacheRevalidationRequest, output: StartCacheRevalidationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_access_control, input: UpdateAccessControlRequest, output: UpdateAccessControlResponse, kind: :request},
      {name: :get_app, input: GetAppRequest, output: GetAppResponse, kind: :request},
      {name: :update_app, input: UpdateAppRequest, output: UpdateAppResponse, kind: :request},
      {name: :delete_app, input: DeleteAppRequest, output: DeleteAppResponse, kind: :request},
      {name: :list_apps, input: ListAppsRequest, output: ListAppsResponse, kind: :request},
      {name: :accept_fork_pull_request_deployment, input: AcceptForkPullRequestDeploymentRequest, output: AcceptForkPullRequestDeploymentResponse, kind: :request},
      {name: :create_app, input: CreateAppRequest, output: CreateAppResponse, kind: :request},
      {name: :delete_backend_from_app, input: DeleteBackendFromAppRequest, output: DeleteBackendFromAppResponse, kind: :request},
      {name: :list_deployments_for_app, input: ListDeploymentsForAppRequest, output: ListDeploymentsForAppResponse, kind: :request},
      {name: :resume_backend, input: ResumeBackendRequest, output: ResumeBackendResponse, kind: :request},
      {name: :get_domain_association, input: GetDomainAssociationRequest, output: GetDomainAssociationResponse, kind: :request},
      {name: :update_domain_association, input: UpdateDomainAssociationRequest, output: UpdateDomainAssociationResponse, kind: :request},
      {name: :delete_domain_association, input: DeleteDomainAssociationRequest, output: DeleteDomainAssociationResponse, kind: :request},
      {name: :list_domain_associations_for_app, input: ListDomainAssociationsForAppRequest, output: ListDomainAssociationsForAppResponse, kind: :request},
      {name: :create_domain_association, input: CreateDomainAssociationRequest, output: CreateDomainAssociationResponse, kind: :request},
      {name: :get_domain_connect_url, input: GetDomainConnectUrlRequest, output: GetDomainConnectUrlResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :delete_environment_variables, input: DeleteEnvironmentVariablesRequest, output: DeleteEnvironmentVariablesResponse, kind: :request},
      {name: :list_deployments_for_environment, input: ListDeploymentsForEnvironmentRequest, output: ListDeploymentsForEnvironmentResponse, kind: :request},
      {name: :list_environment_variables, input: ListEnvironmentVariablesRequest, output: ListEnvironmentVariablesResponse, kind: :request},
      {name: :put_environment_variables, input: PutEnvironmentVariablesRequest, output: PutEnvironmentVariablesResponse, kind: :request},
      {name: :get_alias, input: GetAliasRequest, output: GetAliasResponse, kind: :request},
      {name: :update_alias_routing, input: UpdateAliasRoutingRequest, output: UpdateAliasRoutingResponse, kind: :request},
      {name: :delete_alias, input: DeleteAliasRequest, output: DeleteAliasResponse, kind: :request},
      {name: :list_aliases, input: ListAliasesRequest, output: ListAliasesResponse, kind: :request},
      {name: :cancel_gradual_rollout, input: CancelGradualRolloutRequest, output: CancelGradualRolloutResponse, kind: :request},
      {name: :get_branch, input: GetBranchRequest, output: GetBranchResponse, kind: :request},
      {name: :delete_branch, input: DeleteBranchRequest, output: DeleteBranchResponse, kind: :request},
      {name: :list_branches, input: ListBranchesRequest, output: ListBranchesResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: GetDeploymentResponse, kind: :request},
      {name: :delete_deployment, input: DeleteDeploymentRequest, output: DeleteDeploymentResponse, kind: :request},
      {name: :get_integration_configuration, input: GetIntegrationConfigurationRequest, output: GetIntegrationConfigurationResponse, kind: :request},
      {name: :update_integration_configuration, input: UpdateIntegrationConfigurationRequest, output: UpdateIntegrationConfigurationResponse, kind: :request},
      {name: :delete_integration_configuration, input: DeleteIntegrationConfigurationRequest, output: DeleteIntegrationConfigurationResponse, kind: :request},
      {name: :create_integration_configuration, input: CreateIntegrationConfigurationRequest, output: CreateIntegrationConfigurationResponse, kind: :request},
      {name: :list_integration_configurations, input: ListIntegrationConfigurationsRequest, output: ListIntegrationConfigurationsResponse, kind: :request},
      {name: :create_integration_connection, input: CreateIntegrationConnectionRequest, output: CreateIntegrationConnectionResponse, kind: :request},
      {name: :get_integration_connection, input: GetIntegrationConnectionRequest, output: GetIntegrationConnectionResponse, kind: :request},
      {name: :delete_integration_connection, input: DeleteIntegrationConnectionRequest, output: DeleteIntegrationConnectionResponse, kind: :request},
      {name: :list_integration_connections, input: ListIntegrationConnectionsRequest, output: ListIntegrationConnectionsResponse, kind: :request},
      {name: :get_network_connector, input: GetNetworkConnectorRequest, output: GetNetworkConnectorResponse, kind: :request},
      {name: :update_network_connector, input: UpdateNetworkConnectorRequest, output: UpdateNetworkConnectorResponse, kind: :request},
      {name: :delete_network_connector, input: DeleteNetworkConnectorRequest, output: DeleteNetworkConnectorResponse, kind: :request},
      {name: :list_network_connectors, input: ListNetworkConnectorsRequest, output: ListNetworkConnectorsResponse, kind: :request},
      {name: :create_network_connector, input: CreateNetworkConnectorRequest, output: CreateNetworkConnectorResponse, kind: :request},
      {name: :get_environments_for_network_connector, input: GetEnvironmentsForNetworkConnectorRequest, output: GetEnvironmentsForNetworkConnectorResponse, kind: :request},
      {name: :create_source_upload, input: CreateSourceUploadRequest, output: CreateSourceUploadResponse, kind: :request},
      {name: :get_source_upload, input: GetSourceUploadRequest, output: GetSourceUploadResponse, kind: :request},
      {name: :delete_source_upload, input: DeleteSourceUploadRequest, output: Nil, kind: :request},
      {name: :list_source_uploads, input: ListSourceUploadsRequest, output: ListSourceUploadsResponse, kind: :request},
    }
  end
end
