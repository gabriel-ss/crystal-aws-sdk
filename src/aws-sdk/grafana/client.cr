require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Grafana
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "grafana", sdk_id: "grafana")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTVERSIONS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKSPACEAPIKEY              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKSPACEAPIKEY              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEWORKSPACEAUTHENTICATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKSPACEAUTHENTICATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEWORKSPACECONFIGURATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKSPACECONFIGURATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATELICENSE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATELICENSE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPERMISSIONS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPERMISSIONS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKSPACESERVICEACCOUNT      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKSPACESERVICEACCOUNT      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKSPACESERVICEACCOUNTS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKSPACESERVICEACCOUNTTOKEN = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKSPACESERVICEACCOUNTTOKEN = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKSPACESERVICEACCOUNTTOKENS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWORKSPACE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEWORKSPACE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWORKSPACE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWORKSPACE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWORKSPACES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # The `ListTagsForResource` operation returns the tags that are
    # associated with the Amazon Managed Service for Grafana resource
    # specified by the `resourceArn`. Currently, the only resource that can
    # be tagged is a workspace.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Grafana::ListTagsForResourceRequest, ::AWS::Grafana::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Lists available versions of Grafana. These are available when calling
    # `CreateWorkspace`. Optionally, include a workspace to list the
    # versions to which it can be upgraded.
    rest_operation list_versions, "ListVersions", ::AWS::Grafana::ListVersionsRequest, ::AWS::Grafana::ListVersionsResponse, "GET", "/versions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTVERSIONS}

    # The `TagResource` operation associates tags with an Amazon Managed
    # Grafana resource. Currently, the only resource that can be tagged is
    # workspaces.
    #
    # If you specify a new tag key for the resource, this tag is appended to
    # the list of tags associated with the resource. If you specify a tag
    # key that is already associated with the resource, the new tag value
    # that you specify replaces the previous value for that tag.
    rest_operation tag_resource, "TagResource", ::AWS::Grafana::TagResourceRequest, ::AWS::Grafana::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # The `UntagResource` operation removes the association of the tag with
    # the Amazon Managed Grafana resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Grafana::UntagResourceRequest, ::AWS::Grafana::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a Grafana API key for the workspace. This key can be used to
    # authenticate requests sent to the workspace's HTTP API. See for
    # available APIs and example requests.
    #
    # **Note:**
    #
    # In workspaces compatible with Grafana version 9 or above, use
    # workspace service accounts instead of API keys. API keys will be
    # removed in a future release.
    rest_operation create_workspace_api_key, "CreateWorkspaceApiKey", ::AWS::Grafana::CreateWorkspaceApiKeyRequest, ::AWS::Grafana::CreateWorkspaceApiKeyResponse, "POST", "/workspaces/{workspaceId}/apikeys", path_shape: "CreateWorkspaceApiKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKSPACEAPIKEY}

    # Deletes a Grafana API key for the workspace.
    #
    # **Note:**
    #
    # In workspaces compatible with Grafana version 9 or above, use
    # workspace service accounts instead of API keys. API keys will be
    # removed in a future release.
    rest_operation delete_workspace_api_key, "DeleteWorkspaceApiKey", ::AWS::Grafana::DeleteWorkspaceApiKeyRequest, ::AWS::Grafana::DeleteWorkspaceApiKeyResponse, "DELETE", "/workspaces/{workspaceId}/apikeys/{keyName}", path_shape: "DeleteWorkspaceApiKeyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKSPACEAPIKEY}

    # Displays information about the authentication methods used in one
    # Amazon Managed Grafana workspace.
    rest_operation describe_workspace_authentication, "DescribeWorkspaceAuthentication", ::AWS::Grafana::DescribeWorkspaceAuthenticationRequest, ::AWS::Grafana::DescribeWorkspaceAuthenticationResponse, "GET", "/workspaces/{workspaceId}/authentication", path_shape: "DescribeWorkspaceAuthenticationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEWORKSPACEAUTHENTICATION}

    # Use this operation to define the identity provider (IdP) that this
    # workspace authenticates users from, using SAML. You can also map SAML
    # assertion attributes to workspace user information and define which
    # groups in the assertion attribute are to have the `Admin` and `Editor`
    # roles in the workspace.
    #
    # **Note:**
    #
    # Changes to the authentication method for a workspace may take a few
    # minutes to take effect.
    rest_operation update_workspace_authentication, "UpdateWorkspaceAuthentication", ::AWS::Grafana::UpdateWorkspaceAuthenticationRequest, ::AWS::Grafana::UpdateWorkspaceAuthenticationResponse, "POST", "/workspaces/{workspaceId}/authentication", path_shape: "UpdateWorkspaceAuthenticationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKSPACEAUTHENTICATION}

    # Gets the current configuration string for the given workspace.
    rest_operation describe_workspace_configuration, "DescribeWorkspaceConfiguration", ::AWS::Grafana::DescribeWorkspaceConfigurationRequest, ::AWS::Grafana::DescribeWorkspaceConfigurationResponse, "GET", "/workspaces/{workspaceId}/configuration", path_shape: "DescribeWorkspaceConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEWORKSPACECONFIGURATION}

    # Updates the configuration string for the given workspace
    rest_operation update_workspace_configuration, "UpdateWorkspaceConfiguration", ::AWS::Grafana::UpdateWorkspaceConfigurationRequest, ::AWS::Grafana::UpdateWorkspaceConfigurationResponse, "PUT", "/workspaces/{workspaceId}/configuration", path_shape: "UpdateWorkspaceConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKSPACECONFIGURATION}

    # Assigns a Grafana Enterprise license to a workspace. To upgrade, you
    # must use `ENTERPRISE` for the `licenseType`, and pass in a valid
    # Grafana Labs token for the `grafanaToken`. Upgrading to Grafana
    # Enterprise incurs additional fees. For more information, see [Upgrade
    # a workspace to Grafana
    # Enterprise](https://docs.aws.amazon.com/grafana/latest/userguide/upgrade-to-Grafana-Enterprise.html).
    rest_operation associate_license, "AssociateLicense", ::AWS::Grafana::AssociateLicenseRequest, ::AWS::Grafana::AssociateLicenseResponse, "POST", "/workspaces/{workspaceId}/licenses/{licenseType}", path_shape: "AssociateLicenseRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATELICENSE}

    # Removes the Grafana Enterprise license from a workspace.
    rest_operation disassociate_license, "DisassociateLicense", ::AWS::Grafana::DisassociateLicenseRequest, ::AWS::Grafana::DisassociateLicenseResponse, "DELETE", "/workspaces/{workspaceId}/licenses/{licenseType}", path_shape: "DisassociateLicenseRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATELICENSE}

    # Lists the users and groups who have the Grafana `Admin` and `Editor`
    # roles in this workspace. If you use this operation without specifying
    # `userId` or `groupId`, the operation returns the roles of all users
    # and groups. If you specify a `userId` or a `groupId`, only the roles
    # for that user or group are returned. If you do this, you can specify
    # only one `userId` or one `groupId`.
    rest_operation list_permissions, "ListPermissions", ::AWS::Grafana::ListPermissionsRequest, ::AWS::Grafana::ListPermissionsResponse, "GET", "/workspaces/{workspaceId}/permissions", path_shape: "ListPermissionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPERMISSIONS}

    # Updates which users in a workspace have the Grafana `Admin` or
    # `Editor` roles.
    rest_operation update_permissions, "UpdatePermissions", ::AWS::Grafana::UpdatePermissionsRequest, ::AWS::Grafana::UpdatePermissionsResponse, "PATCH", "/workspaces/{workspaceId}/permissions", path_shape: "UpdatePermissionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPERMISSIONS}

    # Creates a service account for the workspace. A service account can be
    # used to call Grafana HTTP APIs, and run automated workloads. After
    # creating the service account with the correct `GrafanaRole` for your
    # use case, use `CreateWorkspaceServiceAccountToken` to create a token
    # that can be used to authenticate and authorize Grafana HTTP API calls.
    #
    # You can only create service accounts for workspaces that are
    # compatible with Grafana version 9 and above.
    #
    # **Note:**
    #
    # For more information about service accounts, see [Service
    # accounts](https://docs.aws.amazon.com/grafana/latest/userguide/service-accounts.html)
    # in the *Amazon Managed Grafana User Guide*.
    #
    # For more information about the Grafana HTTP APIs, see [Using Grafana
    # HTTP
    # APIs](https://docs.aws.amazon.com/grafana/latest/userguide/Using-Grafana-APIs.html)
    # in the *Amazon Managed Grafana User Guide*.
    rest_operation create_workspace_service_account, "CreateWorkspaceServiceAccount", ::AWS::Grafana::CreateWorkspaceServiceAccountRequest, ::AWS::Grafana::CreateWorkspaceServiceAccountResponse, "POST", "/workspaces/{workspaceId}/serviceaccounts", path_shape: "CreateWorkspaceServiceAccountRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKSPACESERVICEACCOUNT}

    # Deletes a workspace service account from the workspace.
    #
    # This will delete any tokens created for the service account, as well.
    # If the tokens are currently in use, the will fail to authenticate /
    # authorize after they are deleted.
    #
    # Service accounts are only available for workspaces that are compatible
    # with Grafana version 9 and above.
    rest_operation delete_workspace_service_account, "DeleteWorkspaceServiceAccount", ::AWS::Grafana::DeleteWorkspaceServiceAccountRequest, ::AWS::Grafana::DeleteWorkspaceServiceAccountResponse, "DELETE", "/workspaces/{workspaceId}/serviceaccounts/{serviceAccountId}", path_shape: "DeleteWorkspaceServiceAccountRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKSPACESERVICEACCOUNT}

    # Returns a list of service accounts for a workspace.
    #
    # Service accounts are only available for workspaces that are compatible
    # with Grafana version 9 and above.
    rest_operation list_workspace_service_accounts, "ListWorkspaceServiceAccounts", ::AWS::Grafana::ListWorkspaceServiceAccountsRequest, ::AWS::Grafana::ListWorkspaceServiceAccountsResponse, "GET", "/workspaces/{workspaceId}/serviceaccounts", path_shape: "ListWorkspaceServiceAccountsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKSPACESERVICEACCOUNTS}

    # Creates a token that can be used to authenticate and authorize Grafana
    # HTTP API operations for the given [workspace service
    # account](https://docs.aws.amazon.com/grafana/latest/userguide/service-accounts.html).
    # The service account acts as a user for the API operations, and defines
    # the permissions that are used by the API.
    #
    # **Important:**
    #
    # When you create the service account token, you will receive a key that
    # is used when calling Grafana APIs. Do not lose this key, as it will
    # not be retrievable again.
    #
    # If you do lose the key, you can delete the token and recreate it to
    # receive a new key. This will disable the initial key.
    #
    # Service accounts are only available for workspaces that are compatible
    # with Grafana version 9 and above.
    rest_operation create_workspace_service_account_token, "CreateWorkspaceServiceAccountToken", ::AWS::Grafana::CreateWorkspaceServiceAccountTokenRequest, ::AWS::Grafana::CreateWorkspaceServiceAccountTokenResponse, "POST", "/workspaces/{workspaceId}/serviceaccounts/{serviceAccountId}/tokens", path_shape: "CreateWorkspaceServiceAccountTokenRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKSPACESERVICEACCOUNTTOKEN}

    # Deletes a token for the workspace service account.
    #
    # This will disable the key associated with the token. If any automation
    # is currently using the key, it will no longer be authenticated or
    # authorized to perform actions with the Grafana HTTP APIs.
    #
    # Service accounts are only available for workspaces that are compatible
    # with Grafana version 9 and above.
    rest_operation delete_workspace_service_account_token, "DeleteWorkspaceServiceAccountToken", ::AWS::Grafana::DeleteWorkspaceServiceAccountTokenRequest, ::AWS::Grafana::DeleteWorkspaceServiceAccountTokenResponse, "DELETE", "/workspaces/{workspaceId}/serviceaccounts/{serviceAccountId}/tokens/{tokenId}", path_shape: "DeleteWorkspaceServiceAccountTokenRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKSPACESERVICEACCOUNTTOKEN}

    # Returns a list of tokens for a workspace service account.
    #
    # **Note:**
    #
    # This does not return the key for each token. You cannot access keys
    # after they are created. To create a new key, delete the token and
    # recreate it.
    #
    # Service accounts are only available for workspaces that are compatible
    # with Grafana version 9 and above.
    rest_operation list_workspace_service_account_tokens, "ListWorkspaceServiceAccountTokens", ::AWS::Grafana::ListWorkspaceServiceAccountTokensRequest, ::AWS::Grafana::ListWorkspaceServiceAccountTokensResponse, "GET", "/workspaces/{workspaceId}/serviceaccounts/{serviceAccountId}/tokens", path_shape: "ListWorkspaceServiceAccountTokensRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWORKSPACESERVICEACCOUNTTOKENS}

    # Creates a *workspace*. In a workspace, you can create Grafana
    # dashboards and visualizations to analyze your metrics, logs, and
    # traces. You don't have to build, package, or deploy any hardware to
    # run the Grafana server.
    #
    # Don't use `CreateWorkspace` to modify an existing workspace. Instead,
    # use
    # [UpdateWorkspace](https://docs.aws.amazon.com/grafana/latest/APIReference/API_UpdateWorkspace.html).
    rest_operation create_workspace, "CreateWorkspace", ::AWS::Grafana::CreateWorkspaceRequest, ::AWS::Grafana::CreateWorkspaceResponse, "POST", "/workspaces",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEWORKSPACE},
      idempotency_token: true

    # Displays information about one Amazon Managed Grafana workspace.
    rest_operation describe_workspace, "DescribeWorkspace", ::AWS::Grafana::DescribeWorkspaceRequest, ::AWS::Grafana::DescribeWorkspaceResponse, "GET", "/workspaces/{workspaceId}", path_shape: "DescribeWorkspaceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEWORKSPACE}

    # Modifies an existing Amazon Managed Grafana workspace. If you use this
    # operation and omit any optional parameters, the existing values of
    # those parameters are not changed.
    #
    # To modify the user authentication methods that the workspace uses,
    # such as SAML or IAM Identity Center, use
    # [UpdateWorkspaceAuthentication](https://docs.aws.amazon.com/grafana/latest/APIReference/API_UpdateWorkspaceAuthentication.html).
    #
    # To modify which users in the workspace have the `Admin` and `Editor`
    # Grafana roles, use
    # [UpdatePermissions](https://docs.aws.amazon.com/grafana/latest/APIReference/API_UpdatePermissions.html).
    rest_operation update_workspace, "UpdateWorkspace", ::AWS::Grafana::UpdateWorkspaceRequest, ::AWS::Grafana::UpdateWorkspaceResponse, "PUT", "/workspaces/{workspaceId}", path_shape: "UpdateWorkspaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEWORKSPACE}

    # Deletes an Amazon Managed Grafana workspace.
    rest_operation delete_workspace, "DeleteWorkspace", ::AWS::Grafana::DeleteWorkspaceRequest, ::AWS::Grafana::DeleteWorkspaceResponse, "DELETE", "/workspaces/{workspaceId}", path_shape: "DeleteWorkspaceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEWORKSPACE}

    # Returns a list of Amazon Managed Grafana workspaces in the account,
    # with some information about each workspace. For more complete
    # information about one workspace, use
    # [DescribeWorkspace](https://docs.aws.amazon.com/grafana/latest/APIReference/API_DescribeWorkspace.html).
    rest_operation list_workspaces, "ListWorkspaces", ::AWS::Grafana::ListWorkspacesRequest, ::AWS::Grafana::ListWorkspacesResponse, "GET", "/workspaces",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTWORKSPACES}

    def list_versions_pages(input : ListVersionsRequest) : ::Iterator(ListVersionsResponse)
      Paginators::ListVersions.new(self, input)
    end

    define_kwargs_overload(:list_versions_pages, ListVersionsRequest, ::Iterator(ListVersionsResponse))

    def list_versions_each_item(input : ListVersionsRequest) : ::Iterator(::String)
      list_versions_pages(input).flat_map do |page|
        page.grafana_versions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_versions_each_item, ListVersionsRequest, ::Iterator(::String))

    def list_permissions_pages(input : ListPermissionsRequest) : ::Iterator(ListPermissionsResponse)
      Paginators::ListPermissions.new(self, input)
    end

    define_kwargs_overload(:list_permissions_pages, ListPermissionsRequest, ::Iterator(ListPermissionsResponse))

    def list_permissions_each_item(input : ListPermissionsRequest) : ::Iterator(PermissionEntry)
      list_permissions_pages(input).flat_map do |page|
        page.permissions || ::Array(PermissionEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_permissions_each_item, ListPermissionsRequest, ::Iterator(PermissionEntry))

    def list_workspace_service_accounts_pages(input : ListWorkspaceServiceAccountsRequest) : ::Iterator(ListWorkspaceServiceAccountsResponse)
      Paginators::ListWorkspaceServiceAccounts.new(self, input)
    end

    define_kwargs_overload(:list_workspace_service_accounts_pages, ListWorkspaceServiceAccountsRequest, ::Iterator(ListWorkspaceServiceAccountsResponse))

    def list_workspace_service_accounts_each_item(input : ListWorkspaceServiceAccountsRequest) : ::Iterator(ServiceAccountSummary)
      list_workspace_service_accounts_pages(input).flat_map do |page|
        page.service_accounts || ::Array(ServiceAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspace_service_accounts_each_item, ListWorkspaceServiceAccountsRequest, ::Iterator(ServiceAccountSummary))

    def list_workspace_service_account_tokens_pages(input : ListWorkspaceServiceAccountTokensRequest) : ::Iterator(ListWorkspaceServiceAccountTokensResponse)
      Paginators::ListWorkspaceServiceAccountTokens.new(self, input)
    end

    define_kwargs_overload(:list_workspace_service_account_tokens_pages, ListWorkspaceServiceAccountTokensRequest, ::Iterator(ListWorkspaceServiceAccountTokensResponse))

    def list_workspace_service_account_tokens_each_item(input : ListWorkspaceServiceAccountTokensRequest) : ::Iterator(ServiceAccountTokenSummary)
      list_workspace_service_account_tokens_pages(input).flat_map do |page|
        page.service_account_tokens || ::Array(ServiceAccountTokenSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspace_service_account_tokens_each_item, ListWorkspaceServiceAccountTokensRequest, ::Iterator(ServiceAccountTokenSummary))

    def list_workspaces_pages(input : ListWorkspacesRequest) : ::Iterator(ListWorkspacesResponse)
      Paginators::ListWorkspaces.new(self, input)
    end

    define_kwargs_overload(:list_workspaces_pages, ListWorkspacesRequest, ::Iterator(ListWorkspacesResponse))

    def list_workspaces_each_item(input : ListWorkspacesRequest) : ::Iterator(WorkspaceSummary)
      list_workspaces_pages(input).flat_map do |page|
        page.workspaces || ::Array(WorkspaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspaces_each_item, ListWorkspacesRequest, ::Iterator(WorkspaceSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_versions, input: ListVersionsRequest, output: ListVersionsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_workspace_api_key, input: CreateWorkspaceApiKeyRequest, output: CreateWorkspaceApiKeyResponse, kind: :request},
      {name: :delete_workspace_api_key, input: DeleteWorkspaceApiKeyRequest, output: DeleteWorkspaceApiKeyResponse, kind: :request},
      {name: :describe_workspace_authentication, input: DescribeWorkspaceAuthenticationRequest, output: DescribeWorkspaceAuthenticationResponse, kind: :request},
      {name: :update_workspace_authentication, input: UpdateWorkspaceAuthenticationRequest, output: UpdateWorkspaceAuthenticationResponse, kind: :request},
      {name: :describe_workspace_configuration, input: DescribeWorkspaceConfigurationRequest, output: DescribeWorkspaceConfigurationResponse, kind: :request},
      {name: :update_workspace_configuration, input: UpdateWorkspaceConfigurationRequest, output: UpdateWorkspaceConfigurationResponse, kind: :request},
      {name: :associate_license, input: AssociateLicenseRequest, output: AssociateLicenseResponse, kind: :request},
      {name: :disassociate_license, input: DisassociateLicenseRequest, output: DisassociateLicenseResponse, kind: :request},
      {name: :list_permissions, input: ListPermissionsRequest, output: ListPermissionsResponse, kind: :request},
      {name: :update_permissions, input: UpdatePermissionsRequest, output: UpdatePermissionsResponse, kind: :request},
      {name: :create_workspace_service_account, input: CreateWorkspaceServiceAccountRequest, output: CreateWorkspaceServiceAccountResponse, kind: :request},
      {name: :delete_workspace_service_account, input: DeleteWorkspaceServiceAccountRequest, output: DeleteWorkspaceServiceAccountResponse, kind: :request},
      {name: :list_workspace_service_accounts, input: ListWorkspaceServiceAccountsRequest, output: ListWorkspaceServiceAccountsResponse, kind: :request},
      {name: :create_workspace_service_account_token, input: CreateWorkspaceServiceAccountTokenRequest, output: CreateWorkspaceServiceAccountTokenResponse, kind: :request},
      {name: :delete_workspace_service_account_token, input: DeleteWorkspaceServiceAccountTokenRequest, output: DeleteWorkspaceServiceAccountTokenResponse, kind: :request},
      {name: :list_workspace_service_account_tokens, input: ListWorkspaceServiceAccountTokensRequest, output: ListWorkspaceServiceAccountTokensResponse, kind: :request},
      {name: :create_workspace, input: CreateWorkspaceRequest, output: CreateWorkspaceResponse, kind: :request},
      {name: :describe_workspace, input: DescribeWorkspaceRequest, output: DescribeWorkspaceResponse, kind: :request},
      {name: :update_workspace, input: UpdateWorkspaceRequest, output: UpdateWorkspaceResponse, kind: :request},
      {name: :delete_workspace, input: DeleteWorkspaceRequest, output: DeleteWorkspaceResponse, kind: :request},
      {name: :list_workspaces, input: ListWorkspacesRequest, output: ListWorkspacesResponse, kind: :request},
    }
  end
end
