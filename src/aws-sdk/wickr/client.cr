require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Wickr
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("admin.wickr", config, signing_name: "wickr", sdk_id: "Wickr")
    end

    # Creates multiple users in a specified Wickr network. This operation
    # allows you to provision multiple user accounts simultaneously,
    # optionally specifying security groups, and validation requirements for
    # each user.
    #
    # **Note:**
    #
    # `codeValidation`, `inviteCode`, and `inviteCodeTtl` are restricted to
    # networks under preview only.
    rest_operation batch_create_user, "BatchCreateUser", ::AWS::Wickr::BatchCreateUserRequest, ::AWS::Wickr::BatchCreateUserResponse, "POST", "/networks/{networkId}/users", path_shape: "BatchCreateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes multiple users from a specified Wickr network. This operation
    # permanently removes user accounts and their associated data from the
    # network.
    rest_operation batch_delete_user, "BatchDeleteUser", ::AWS::Wickr::BatchDeleteUserRequest, ::AWS::Wickr::BatchDeleteUserResponse, "POST", "/networks/{networkId}/users/batch-delete", path_shape: "BatchDeleteUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Looks up multiple user usernames from their unique username hashes
    # (unames). This operation allows you to retrieve the email addresses
    # associated with a list of username hashes.
    rest_operation batch_lookup_user_uname, "BatchLookupUserUname", ::AWS::Wickr::BatchLookupUserUnameRequest, ::AWS::Wickr::BatchLookupUserUnameResponse, "POST", "/networks/{networkId}/users/uname-lookup", path_shape: "BatchLookupUserUnameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Resends invitation codes to multiple users who have pending
    # invitations in a Wickr network. This operation is useful when users
    # haven't accepted their initial invitations or when invitations have
    # expired.
    rest_operation batch_reinvite_user, "BatchReinviteUser", ::AWS::Wickr::BatchReinviteUserRequest, ::AWS::Wickr::BatchReinviteUserResponse, "PATCH", "/networks/{networkId}/users/re-invite", path_shape: "BatchReinviteUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Resets multiple devices for a specific user in a Wickr network. This
    # operation forces the selected devices to log out and requires users to
    # re-authenticate, which is useful for security purposes or when devices
    # need to be revoked.
    rest_operation batch_reset_devices_for_user, "BatchResetDevicesForUser", ::AWS::Wickr::BatchResetDevicesForUserRequest, ::AWS::Wickr::BatchResetDevicesForUserResponse, "PATCH", "/networks/{networkId}/users/{userId}/devices", path_shape: "BatchResetDevicesForUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Suspends or unsuspends multiple users in a Wickr network. Suspended
    # users cannot access the network until they are unsuspended. This
    # operation is useful for temporarily restricting access without
    # deleting user accounts.
    rest_operation batch_toggle_user_suspend_status, "BatchToggleUserSuspendStatus", ::AWS::Wickr::BatchToggleUserSuspendStatusRequest, ::AWS::Wickr::BatchToggleUserSuspendStatusResponse, "PATCH", "/networks/{networkId}/users/toggleSuspend", path_shape: "BatchToggleUserSuspendStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Creates a new bot in a specified Wickr network. Bots are automated
    # accounts that can send and receive messages, enabling integration with
    # external systems and automation of tasks.
    rest_operation create_bot, "CreateBot", ::AWS::Wickr::CreateBotRequest, ::AWS::Wickr::CreateBotResponse, "POST", "/networks/{networkId}/bots", path_shape: "CreateBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Creates a data retention bot in a Wickr network. Data retention bots
    # are specialized bots that handle message archiving and compliance by
    # capturing and storing messages for regulatory or organizational
    # requirements.
    rest_operation create_data_retention_bot, "CreateDataRetentionBot", ::AWS::Wickr::CreateDataRetentionBotRequest, ::AWS::Wickr::CreateDataRetentionBotResponse, "POST", "/networks/{networkId}/data-retention-bots", path_shape: "CreateDataRetentionBotRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Creates a new challenge password for the data retention bot. This
    # password is used for authentication when the bot connects to the
    # network.
    rest_operation create_data_retention_bot_challenge, "CreateDataRetentionBotChallenge", ::AWS::Wickr::CreateDataRetentionBotChallengeRequest, ::AWS::Wickr::CreateDataRetentionBotChallengeResponse, "POST", "/networks/{networkId}/data-retention-bots/challenge", path_shape: "CreateDataRetentionBotChallengeRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Creates a new security group in a Wickr network. Security groups allow
    # you to organize users and control their permissions, features, and
    # security settings.
    rest_operation create_security_group, "CreateSecurityGroup", ::AWS::Wickr::CreateSecurityGroupRequest, ::AWS::Wickr::CreateSecurityGroupResponse, "POST", "/networks/{networkId}/security-groups", path_shape: "CreateSecurityGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Deletes a bot from a specified Wickr network. This operation
    # permanently removes the bot account and its associated data from the
    # network.
    rest_operation delete_bot, "DeleteBot", ::AWS::Wickr::DeleteBotRequest, ::AWS::Wickr::DeleteBotResponse, "DELETE", "/networks/{networkId}/bots/{botId}", path_shape: "DeleteBotRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Deletes the data retention bot from a Wickr network. This operation
    # permanently removes the bot and all its associated data from the
    # database.
    rest_operation delete_data_retention_bot, "DeleteDataRetentionBot", ::AWS::Wickr::DeleteDataRetentionBotRequest, ::AWS::Wickr::DeleteDataRetentionBotResponse, "DELETE", "/networks/{networkId}/data-retention-bots", path_shape: "DeleteDataRetentionBotRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Deletes a security group from a Wickr network. This operation cannot
    # be performed on the default security group.
    rest_operation delete_security_group, "DeleteSecurityGroup", ::AWS::Wickr::DeleteSecurityGroupRequest, ::AWS::Wickr::DeleteSecurityGroupResponse, "DELETE", "/networks/{networkId}/security-groups/{groupId}", path_shape: "DeleteSecurityGroupRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves detailed information about a specific bot in a Wickr
    # network, including its status, group membership, and authentication
    # details.
    rest_operation get_bot, "GetBot", ::AWS::Wickr::GetBotRequest, ::AWS::Wickr::GetBotResponse, "GET", "/networks/{networkId}/bots/{botId}", path_shape: "GetBotRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves the count of bots in a Wickr network, categorized by their
    # status (pending, active, and total).
    rest_operation get_bots_count, "GetBotsCount", ::AWS::Wickr::GetBotsCountRequest, ::AWS::Wickr::GetBotsCountResponse, "GET", "/networks/{networkId}/bots/count", path_shape: "GetBotsCountRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves information about the data retention bot in a Wickr network,
    # including its status and whether the data retention service is
    # enabled.
    rest_operation get_data_retention_bot, "GetDataRetentionBot", ::AWS::Wickr::GetDataRetentionBotRequest, ::AWS::Wickr::GetDataRetentionBotResponse, "GET", "/networks/{networkId}/data-retention-bots", path_shape: "GetDataRetentionBotRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves historical guest user count data for a Wickr network,
    # showing the number of guest users per billing period over the past 90
    # days.
    rest_operation get_guest_user_history_count, "GetGuestUserHistoryCount", ::AWS::Wickr::GetGuestUserHistoryCountRequest, ::AWS::Wickr::GetGuestUserHistoryCountResponse, "GET", "/networks/{networkId}/guest-users/count", path_shape: "GetGuestUserHistoryCountRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves all network-level settings for a Wickr network, including
    # client metrics, data retention, and other configuration options.
    rest_operation get_network_settings, "GetNetworkSettings", ::AWS::Wickr::GetNetworkSettingsRequest, ::AWS::Wickr::GetNetworkSettingsResponse, "GET", "/networks/{networkId}/settings", path_shape: "GetNetworkSettingsRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves the OpenID Connect (OIDC) configuration for a Wickr network,
    # including SSO settings.
    rest_operation get_oidc_info, "GetOidcInfo", ::AWS::Wickr::GetOidcInfoRequest, ::AWS::Wickr::GetOidcInfoResponse, "GET", "/networks/{networkId}/oidc", path_shape: "GetOidcInfoRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Retrieves the OpenTDF integration configuration for a Wickr network.
    rest_operation get_opentdf_config, "GetOpentdfConfig", ::AWS::Wickr::GetOpentdfConfigRequest, ::AWS::Wickr::GetOpentdfConfigResponse, "GET", "/networks/{networkId}/tdf", path_shape: "GetOpentdfConfigRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Retrieves detailed information about a specific security group in a
    # Wickr network, including its settings, member counts, and
    # configuration.
    rest_operation get_security_group, "GetSecurityGroup", ::AWS::Wickr::GetSecurityGroupRequest, ::AWS::Wickr::GetSecurityGroupResponse, "GET", "/networks/{networkId}/security-groups/{groupId}", path_shape: "GetSecurityGroupRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves the serverless data retention resources configured for a
    # Wickr network, including the Amazon S3 bucket and Amazon Web Services
    # KMS keys.
    rest_operation get_serverless_data_retention_resources, "GetServerlessDataRetentionResources", ::AWS::Wickr::GetServerlessDataRetentionResourcesRequest, ::AWS::Wickr::GetServerlessDataRetentionResourcesResponse, "GET", "/networks/{networkId}/data-retention-bots/serverless/resources", path_shape: "GetServerlessDataRetentionResourcesRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves detailed information about a specific user in a Wickr
    # network, including their profile, status, and activity history.
    rest_operation get_user, "GetUser", ::AWS::Wickr::GetUserRequest, ::AWS::Wickr::GetUserResponse, "GET", "/networks/{networkId}/users/{userId}", path_shape: "GetUserRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Retrieves the count of users in a Wickr network, categorized by their
    # status (pending, active, rejected) and showing how many users can
    # still be added.
    rest_operation get_users_count, "GetUsersCount", ::AWS::Wickr::GetUsersCountRequest, ::AWS::Wickr::GetUsersCountResponse, "GET", "/networks/{networkId}/users/count", path_shape: "GetUsersCountRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves a paginated list of guest users who have been blocked from a
    # Wickr network. You can filter and sort the results.
    rest_operation list_blocked_guest_users, "ListBlockedGuestUsers", ::AWS::Wickr::ListBlockedGuestUsersRequest, ::AWS::Wickr::ListBlockedGuestUsersResponse, "GET", "/networks/{networkId}/guest-users/blocklist", path_shape: "ListBlockedGuestUsersRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves a paginated list of bots in a specified Wickr network. You
    # can filter and sort the results based on various criteria.
    rest_operation list_bots, "ListBots", ::AWS::Wickr::ListBotsRequest, ::AWS::Wickr::ListBotsResponse, "GET", "/networks/{networkId}/bots", path_shape: "ListBotsRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves a paginated list of devices associated with a specific user
    # in a Wickr network. This operation returns information about all
    # devices where the user has logged into Wickr.
    rest_operation list_devices_for_user, "ListDevicesForUser", ::AWS::Wickr::ListDevicesForUserRequest, ::AWS::Wickr::ListDevicesForUserResponse, "GET", "/networks/{networkId}/users/{userId}/devices", path_shape: "ListDevicesForUserRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves a paginated list of guest users who have communicated with
    # your Wickr network. Guest users are external users from federated
    # networks who can communicate with network members.
    rest_operation list_guest_users, "ListGuestUsers", ::AWS::Wickr::ListGuestUsersRequest, ::AWS::Wickr::ListGuestUsersResponse, "GET", "/networks/{networkId}/guest-users", path_shape: "ListGuestUsersRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves a paginated list of security groups in a specified Wickr
    # network. You can sort the results by various criteria.
    rest_operation list_security_groups, "ListSecurityGroups", ::AWS::Wickr::ListSecurityGroupsRequest, ::AWS::Wickr::ListSecurityGroupsResponse, "GET", "/networks/{networkId}/security-groups", path_shape: "ListSecurityGroupsRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves a paginated list of users who belong to a specific security
    # group in a Wickr network.
    rest_operation list_security_group_users, "ListSecurityGroupUsers", ::AWS::Wickr::ListSecurityGroupUsersRequest, ::AWS::Wickr::ListSecurityGroupUsersResponse, "GET", "/networks/{networkId}/security-groups/{groupId}/users", path_shape: "ListSecurityGroupUsersRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Lists the tags associated with a specified Wickr network.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Wickr::ListTagsForResourceRequest, ::AWS::Wickr::ListTagsForResourceResponse, "GET", "/tags/{arn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Retrieves a paginated list of users in a specified Wickr network. You
    # can filter and sort the results based on various criteria such as
    # name, status, or security group membership.
    rest_operation list_users, "ListUsers", ::AWS::Wickr::ListUsersRequest, ::AWS::Wickr::ListUsersResponse, "GET", "/networks/{networkId}/users", path_shape: "ListUsersRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Configures the serverless data retention resources for a Wickr
    # network, including the Amazon S3 bucket and Amazon Web Services KMS
    # key used to store retained data.
    rest_operation put_serverless_data_retention_resources, "PutServerlessDataRetentionResources", ::AWS::Wickr::PutServerlessDataRetentionResourcesRequest, ::AWS::Wickr::PutServerlessDataRetentionResourcesResponse, "PUT", "/networks/{networkId}/data-retention-bots/serverless/resources", path_shape: "PutServerlessDataRetentionResourcesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Registers and saves an OpenID Connect (OIDC) configuration for a Wickr
    # network, enabling Single Sign-On (SSO) authentication through an
    # identity provider.
    rest_operation register_oidc_config, "RegisterOidcConfig", ::AWS::Wickr::RegisterOidcConfigRequest, ::AWS::Wickr::RegisterOidcConfigResponse, "POST", "/networks/{networkId}/oidc/save", path_shape: "RegisterOidcConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Tests an OpenID Connect (OIDC) configuration for a Wickr network by
    # validating the connection to the identity provider and retrieving its
    # supported capabilities.
    rest_operation register_oidc_config_test, "RegisterOidcConfigTest", ::AWS::Wickr::RegisterOidcConfigTestRequest, ::AWS::Wickr::RegisterOidcConfigTestResponse, "POST", "/networks/{networkId}/oidc/test", path_shape: "RegisterOidcConfigTestRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Registers and saves OpenTDF configuration for a Wickr network,
    # enabling attribute-based access control for Wickr through an OpenTDF
    # provider.
    rest_operation register_opentdf_config, "RegisterOpentdfConfig", ::AWS::Wickr::RegisterOpentdfConfigRequest, ::AWS::Wickr::RegisterOpentdfConfigResponse, "POST", "/networks/{networkId}/tdf", path_shape: "RegisterOpentdfConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Registers a Wickr network for serverless data retention by associating
    # the network with a Service Catalog portfolio, and returns the
    # portfolio identifier.
    rest_operation register_serverless_data_retention_portfolio, "RegisterServerlessDataRetentionPortfolio", ::AWS::Wickr::RegisterServerlessDataRetentionPortfolioRequest, ::AWS::Wickr::RegisterServerlessDataRetentionPortfolioResponse, "POST", "/networks/{networkId}/data-retention-bots/serverless/portfolio", path_shape: "RegisterServerlessDataRetentionPortfolioRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Starts the serverless data retention bot device for a Wickr network.
    rest_operation start_serverless_data_retention_bot_device, "StartServerlessDataRetentionBotDevice", ::AWS::Wickr::StartServerlessDataRetentionBotDeviceRequest, ::AWS::Wickr::StartServerlessDataRetentionBotDeviceResponse, "POST", "/networks/{networkId}/data-retention-bots/device/start", path_shape: "StartServerlessDataRetentionBotDeviceRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Stops the data retention bot device for a Wickr network.
    rest_operation stop_data_retention_bot_device, "StopDataRetentionBotDevice", ::AWS::Wickr::StopDataRetentionBotDeviceRequest, ::AWS::Wickr::StopDataRetentionBotDeviceResponse, "POST", "/networks/{networkId}/data-retention-bots/device/stop", path_shape: "StopDataRetentionBotDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Adds or updates tags for a specified Wickr network. If a tag key is
    # already associated with the network, this operation replaces its
    # value.
    rest_operation tag_resource, "TagResource", ::AWS::Wickr::TagResourceRequest, nil, "POST", "/tags/{arn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Removes the specified tag keys from a Wickr network.
    rest_operation untag_resource, "UntagResource", ::AWS::Wickr::UntagResourceRequest, nil, "DELETE", "/tags/{arn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Updates the properties of an existing bot in a Wickr network. This
    # operation allows you to modify the bot's display name, security group,
    # password, or suspension status.
    rest_operation update_bot, "UpdateBot", ::AWS::Wickr::UpdateBotRequest, ::AWS::Wickr::UpdateBotResponse, "PATCH", "/networks/{networkId}/bots/{botId}", path_shape: "UpdateBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Updates the data retention bot settings, allowing you to enable or
    # disable the data retention service, or acknowledge the public key
    # message.
    rest_operation update_data_retention, "UpdateDataRetention", ::AWS::Wickr::UpdateDataRetentionRequest, ::AWS::Wickr::UpdateDataRetentionResponse, "PATCH", "/networks/{networkId}/data-retention-bots", path_shape: "UpdateDataRetentionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Updates the block status of a guest user in a Wickr network. This
    # operation allows you to block or unblock a guest user from accessing
    # the network.
    rest_operation update_guest_user, "UpdateGuestUser", ::AWS::Wickr::UpdateGuestUserRequest, ::AWS::Wickr::UpdateGuestUserResponse, "PATCH", "/networks/{networkId}/guest-users/{usernameHash}", path_shape: "UpdateGuestUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Updates network-level settings for a Wickr network. You can modify
    # settings such as client metrics, data retention, and other
    # network-wide options.
    rest_operation update_network_settings, "UpdateNetworkSettings", ::AWS::Wickr::UpdateNetworkSettingsRequest, ::AWS::Wickr::UpdateNetworkSettingsResponse, "PATCH", "/networks/{networkId}/settings", path_shape: "UpdateNetworkSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Updates the properties of an existing security group in a Wickr
    # network, such as its name or settings.
    rest_operation update_security_group, "UpdateSecurityGroup", ::AWS::Wickr::UpdateSecurityGroupRequest, ::AWS::Wickr::UpdateSecurityGroupResponse, "PATCH", "/networks/{networkId}/security-groups/{groupId}", path_shape: "UpdateSecurityGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Updates the properties of an existing user in a Wickr network. This
    # operation allows you to modify the user's name, password, security
    # group membership, and invite code settings.
    #
    # **Note:**
    #
    # `codeValidation`, `inviteCode`, and `inviteCodeTtl` are restricted to
    # networks under preview only.
    rest_operation update_user, "UpdateUser", ::AWS::Wickr::UpdateUserRequest, ::AWS::Wickr::UpdateUserResponse, "PATCH", "/networks/{networkId}/users", path_shape: "UpdateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      traits: {response_contains_sensitive: true}

    # Creates a new Wickr network with specified access level and
    # configuration. This operation provisions a new communication network
    # for your organization.
    rest_operation create_network, "CreateNetwork", ::AWS::Wickr::CreateNetworkRequest, ::AWS::Wickr::CreateNetworkResponse, "POST", "/networks",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Retrieves detailed information about a specific Wickr network,
    # including its configuration, access level, and status.
    rest_operation get_network, "GetNetwork", ::AWS::Wickr::GetNetworkRequest, ::AWS::Wickr::GetNetworkResponse, "GET", "/networks/{networkId}", path_shape: "GetNetworkRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError]

    # Updates the properties of an existing Wickr network, such as its name
    # or encryption key configuration.
    rest_operation update_network, "UpdateNetwork", ::AWS::Wickr::UpdateNetworkRequest, ::AWS::Wickr::UpdateNetworkResponse, "PATCH", "/networks/{networkId}", path_shape: "UpdateNetworkRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Deletes a Wickr network and all its associated resources, including
    # users, bots, security groups, and settings. This operation is
    # permanent and cannot be undone.
    rest_operation delete_network, "DeleteNetwork", ::AWS::Wickr::DeleteNetworkRequest, ::AWS::Wickr::DeleteNetworkResponse, "DELETE", "/networks/{networkId}", path_shape: "DeleteNetworkRequest",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, ResourceNotFoundError, UnauthorizedError, ValidationError],
      idempotency_token: true

    # Retrieves a paginated list of all Wickr networks associated with your
    # Amazon Web Services account. You can sort the results by network ID or
    # name.
    rest_operation list_networks, "ListNetworks", ::AWS::Wickr::ListNetworksRequest, ::AWS::Wickr::ListNetworksResponse, "GET", "/networks",
      errors: [BadRequestError, ForbiddenError, InternalServerError, RateLimitError, UnauthorizedError, ValidationError]

    def list_blocked_guest_users_pages(input : ListBlockedGuestUsersRequest) : ::Iterator(ListBlockedGuestUsersResponse)
      Paginators::ListBlockedGuestUsers.new(self, input)
    end

    define_kwargs_overload(:list_blocked_guest_users_pages, ListBlockedGuestUsersRequest, ::Iterator(ListBlockedGuestUsersResponse))

    def list_blocked_guest_users_each_item(input : ListBlockedGuestUsersRequest) : ::Iterator(BlockedGuestUser)
      list_blocked_guest_users_pages(input).flat_map do |page|
        page.blocklist || ::Array(BlockedGuestUser?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_blocked_guest_users_each_item, ListBlockedGuestUsersRequest, ::Iterator(BlockedGuestUser))

    def list_bots_pages(input : ListBotsRequest) : ::Iterator(ListBotsResponse)
      Paginators::ListBots.new(self, input)
    end

    define_kwargs_overload(:list_bots_pages, ListBotsRequest, ::Iterator(ListBotsResponse))

    def list_bots_each_item(input : ListBotsRequest) : ::Iterator(Bot)
      list_bots_pages(input).flat_map do |page|
        page.bots || ::Array(Bot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bots_each_item, ListBotsRequest, ::Iterator(Bot))

    def list_devices_for_user_pages(input : ListDevicesForUserRequest) : ::Iterator(ListDevicesForUserResponse)
      Paginators::ListDevicesForUser.new(self, input)
    end

    define_kwargs_overload(:list_devices_for_user_pages, ListDevicesForUserRequest, ::Iterator(ListDevicesForUserResponse))

    def list_devices_for_user_each_item(input : ListDevicesForUserRequest) : ::Iterator(BasicDeviceObject)
      list_devices_for_user_pages(input).flat_map do |page|
        page.devices || ::Array(BasicDeviceObject?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_devices_for_user_each_item, ListDevicesForUserRequest, ::Iterator(BasicDeviceObject))

    def list_guest_users_pages(input : ListGuestUsersRequest) : ::Iterator(ListGuestUsersResponse)
      Paginators::ListGuestUsers.new(self, input)
    end

    define_kwargs_overload(:list_guest_users_pages, ListGuestUsersRequest, ::Iterator(ListGuestUsersResponse))

    def list_guest_users_each_item(input : ListGuestUsersRequest) : ::Iterator(GuestUser)
      list_guest_users_pages(input).flat_map do |page|
        page.guestlist || ::Array(GuestUser?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_guest_users_each_item, ListGuestUsersRequest, ::Iterator(GuestUser))

    def list_security_groups_pages(input : ListSecurityGroupsRequest) : ::Iterator(ListSecurityGroupsResponse)
      Paginators::ListSecurityGroups.new(self, input)
    end

    define_kwargs_overload(:list_security_groups_pages, ListSecurityGroupsRequest, ::Iterator(ListSecurityGroupsResponse))

    def list_security_groups_each_item(input : ListSecurityGroupsRequest) : ::Iterator(SecurityGroup)
      list_security_groups_pages(input).flat_map do |page|
        page.security_groups || ::Array(SecurityGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_groups_each_item, ListSecurityGroupsRequest, ::Iterator(SecurityGroup))

    def list_security_group_users_pages(input : ListSecurityGroupUsersRequest) : ::Iterator(ListSecurityGroupUsersResponse)
      Paginators::ListSecurityGroupUsers.new(self, input)
    end

    define_kwargs_overload(:list_security_group_users_pages, ListSecurityGroupUsersRequest, ::Iterator(ListSecurityGroupUsersResponse))

    def list_security_group_users_each_item(input : ListSecurityGroupUsersRequest) : ::Iterator(User)
      list_security_group_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_security_group_users_each_item, ListSecurityGroupUsersRequest, ::Iterator(User))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(User)
      list_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(User))

    def list_networks_pages(input : ListNetworksRequest) : ::Iterator(ListNetworksResponse)
      Paginators::ListNetworks.new(self, input)
    end

    define_kwargs_overload(:list_networks_pages, ListNetworksRequest, ::Iterator(ListNetworksResponse))

    def list_networks_each_item(input : ListNetworksRequest) : ::Iterator(Network)
      list_networks_pages(input).flat_map do |page|
        page.networks || ::Array(Network?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_networks_each_item, ListNetworksRequest, ::Iterator(Network))
    OPERATIONS = {
      {name: :batch_create_user, input: BatchCreateUserRequest, output: BatchCreateUserResponse, kind: :request},
      {name: :batch_delete_user, input: BatchDeleteUserRequest, output: BatchDeleteUserResponse, kind: :request},
      {name: :batch_lookup_user_uname, input: BatchLookupUserUnameRequest, output: BatchLookupUserUnameResponse, kind: :request},
      {name: :batch_reinvite_user, input: BatchReinviteUserRequest, output: BatchReinviteUserResponse, kind: :request},
      {name: :batch_reset_devices_for_user, input: BatchResetDevicesForUserRequest, output: BatchResetDevicesForUserResponse, kind: :request},
      {name: :batch_toggle_user_suspend_status, input: BatchToggleUserSuspendStatusRequest, output: BatchToggleUserSuspendStatusResponse, kind: :request},
      {name: :create_bot, input: CreateBotRequest, output: CreateBotResponse, kind: :request},
      {name: :create_data_retention_bot, input: CreateDataRetentionBotRequest, output: CreateDataRetentionBotResponse, kind: :request},
      {name: :create_data_retention_bot_challenge, input: CreateDataRetentionBotChallengeRequest, output: CreateDataRetentionBotChallengeResponse, kind: :request},
      {name: :create_security_group, input: CreateSecurityGroupRequest, output: CreateSecurityGroupResponse, kind: :request},
      {name: :delete_bot, input: DeleteBotRequest, output: DeleteBotResponse, kind: :request},
      {name: :delete_data_retention_bot, input: DeleteDataRetentionBotRequest, output: DeleteDataRetentionBotResponse, kind: :request},
      {name: :delete_security_group, input: DeleteSecurityGroupRequest, output: DeleteSecurityGroupResponse, kind: :request},
      {name: :get_bot, input: GetBotRequest, output: GetBotResponse, kind: :request},
      {name: :get_bots_count, input: GetBotsCountRequest, output: GetBotsCountResponse, kind: :request},
      {name: :get_data_retention_bot, input: GetDataRetentionBotRequest, output: GetDataRetentionBotResponse, kind: :request},
      {name: :get_guest_user_history_count, input: GetGuestUserHistoryCountRequest, output: GetGuestUserHistoryCountResponse, kind: :request},
      {name: :get_network_settings, input: GetNetworkSettingsRequest, output: GetNetworkSettingsResponse, kind: :request},
      {name: :get_oidc_info, input: GetOidcInfoRequest, output: GetOidcInfoResponse, kind: :request},
      {name: :get_opentdf_config, input: GetOpentdfConfigRequest, output: GetOpentdfConfigResponse, kind: :request},
      {name: :get_security_group, input: GetSecurityGroupRequest, output: GetSecurityGroupResponse, kind: :request},
      {name: :get_serverless_data_retention_resources, input: GetServerlessDataRetentionResourcesRequest, output: GetServerlessDataRetentionResourcesResponse, kind: :request},
      {name: :get_user, input: GetUserRequest, output: GetUserResponse, kind: :request},
      {name: :get_users_count, input: GetUsersCountRequest, output: GetUsersCountResponse, kind: :request},
      {name: :list_blocked_guest_users, input: ListBlockedGuestUsersRequest, output: ListBlockedGuestUsersResponse, kind: :request},
      {name: :list_bots, input: ListBotsRequest, output: ListBotsResponse, kind: :request},
      {name: :list_devices_for_user, input: ListDevicesForUserRequest, output: ListDevicesForUserResponse, kind: :request},
      {name: :list_guest_users, input: ListGuestUsersRequest, output: ListGuestUsersResponse, kind: :request},
      {name: :list_security_groups, input: ListSecurityGroupsRequest, output: ListSecurityGroupsResponse, kind: :request},
      {name: :list_security_group_users, input: ListSecurityGroupUsersRequest, output: ListSecurityGroupUsersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :put_serverless_data_retention_resources, input: PutServerlessDataRetentionResourcesRequest, output: PutServerlessDataRetentionResourcesResponse, kind: :request},
      {name: :register_oidc_config, input: RegisterOidcConfigRequest, output: RegisterOidcConfigResponse, kind: :request},
      {name: :register_oidc_config_test, input: RegisterOidcConfigTestRequest, output: RegisterOidcConfigTestResponse, kind: :request},
      {name: :register_opentdf_config, input: RegisterOpentdfConfigRequest, output: RegisterOpentdfConfigResponse, kind: :request},
      {name: :register_serverless_data_retention_portfolio, input: RegisterServerlessDataRetentionPortfolioRequest, output: RegisterServerlessDataRetentionPortfolioResponse, kind: :request},
      {name: :start_serverless_data_retention_bot_device, input: StartServerlessDataRetentionBotDeviceRequest, output: StartServerlessDataRetentionBotDeviceResponse, kind: :request},
      {name: :stop_data_retention_bot_device, input: StopDataRetentionBotDeviceRequest, output: StopDataRetentionBotDeviceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_bot, input: UpdateBotRequest, output: UpdateBotResponse, kind: :request},
      {name: :update_data_retention, input: UpdateDataRetentionRequest, output: UpdateDataRetentionResponse, kind: :request},
      {name: :update_guest_user, input: UpdateGuestUserRequest, output: UpdateGuestUserResponse, kind: :request},
      {name: :update_network_settings, input: UpdateNetworkSettingsRequest, output: UpdateNetworkSettingsResponse, kind: :request},
      {name: :update_security_group, input: UpdateSecurityGroupRequest, output: UpdateSecurityGroupResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
      {name: :create_network, input: CreateNetworkRequest, output: CreateNetworkResponse, kind: :request},
      {name: :get_network, input: GetNetworkRequest, output: GetNetworkResponse, kind: :request},
      {name: :update_network, input: UpdateNetworkRequest, output: UpdateNetworkResponse, kind: :request},
      {name: :delete_network, input: DeleteNetworkRequest, output: DeleteNetworkResponse, kind: :request},
      {name: :list_networks, input: ListNetworksRequest, output: ListNetworksResponse, kind: :request},
    }
  end
end
