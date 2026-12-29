require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ChimeSDKIdentity
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("identity-chime", config, signing_name: "chime", sdk_id: "Chime SDK Identity")
    end

    # Creates an Amazon Chime SDK messaging `AppInstance` under an AWS
    # account. Only SDK messaging customers use this API.
    # `CreateAppInstance` supports idempotency behavior as described in the
    # AWS API Standard.
    #
    # identity
    rest_operation create_app_instance, "CreateAppInstance", ::AWS::ChimeSDKIdentity::CreateAppInstanceRequest, ::AWS::ChimeSDKIdentity::CreateAppInstanceResponse, "POST", "/app-instances",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Promotes an `AppInstanceUser` or `AppInstanceBot` to an
    # `AppInstanceAdmin`. The promoted entity can perform the following
    # actions.
    #
    # - `ChannelModerator` actions across all channels in the `AppInstance`.
    # - `DeleteChannelMessage` actions.
    #
    # Only an `AppInstanceUser` and `AppInstanceBot` can be promoted to an
    # `AppInstanceAdmin` role.
    rest_operation create_app_instance_admin, "CreateAppInstanceAdmin", ::AWS::ChimeSDKIdentity::CreateAppInstanceAdminRequest, ::AWS::ChimeSDKIdentity::CreateAppInstanceAdminResponse, "POST", "/app-instances/{AppInstanceArn}/admins", path_shape: "CreateAppInstanceAdminRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates a bot under an Amazon Chime `AppInstance`. The request
    # consists of a unique `Configuration` and `Name` for that bot.
    rest_operation create_app_instance_bot, "CreateAppInstanceBot", ::AWS::ChimeSDKIdentity::CreateAppInstanceBotRequest, ::AWS::ChimeSDKIdentity::CreateAppInstanceBotResponse, "POST", "/app-instance-bots",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Creates a user under an Amazon Chime `AppInstance`. The request
    # consists of a unique `appInstanceUserId` and `Name` for that user.
    rest_operation create_app_instance_user, "CreateAppInstanceUser", ::AWS::ChimeSDKIdentity::CreateAppInstanceUserRequest, ::AWS::ChimeSDKIdentity::CreateAppInstanceUserResponse, "POST", "/app-instance-users",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Deletes an `AppInstance` and all associated data asynchronously.
    rest_operation delete_app_instance, "DeleteAppInstance", ::AWS::ChimeSDKIdentity::DeleteAppInstanceRequest, nil, "DELETE", "/app-instances/{AppInstanceArn}", return_type: Nil, path_shape: "DeleteAppInstanceRequest",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Demotes an `AppInstanceAdmin` to an `AppInstanceUser` or
    # `AppInstanceBot`. This action does not delete the user.
    rest_operation delete_app_instance_admin, "DeleteAppInstanceAdmin", ::AWS::ChimeSDKIdentity::DeleteAppInstanceAdminRequest, nil, "DELETE", "/app-instances/{AppInstanceArn}/admins/{AppInstanceAdminArn}", return_type: Nil, path_shape: "DeleteAppInstanceAdminRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes an `AppInstanceBot`.
    rest_operation delete_app_instance_bot, "DeleteAppInstanceBot", ::AWS::ChimeSDKIdentity::DeleteAppInstanceBotRequest, nil, "DELETE", "/app-instance-bots/{AppInstanceBotArn}", return_type: Nil, path_shape: "DeleteAppInstanceBotRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes an `AppInstanceUser`.
    rest_operation delete_app_instance_user, "DeleteAppInstanceUser", ::AWS::ChimeSDKIdentity::DeleteAppInstanceUserRequest, nil, "DELETE", "/app-instance-users/{AppInstanceUserArn}", return_type: Nil, path_shape: "DeleteAppInstanceUserRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deregisters an `AppInstanceUserEndpoint`.
    rest_operation deregister_app_instance_user_endpoint, "DeregisterAppInstanceUserEndpoint", ::AWS::ChimeSDKIdentity::DeregisterAppInstanceUserEndpointRequest, nil, "DELETE", "/app-instance-users/{AppInstanceUserArn}/endpoints/{EndpointId}", return_type: Nil, path_shape: "DeregisterAppInstanceUserEndpointRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Returns the full details of an `AppInstance`.
    rest_operation describe_app_instance, "DescribeAppInstance", ::AWS::ChimeSDKIdentity::DescribeAppInstanceRequest, ::AWS::ChimeSDKIdentity::DescribeAppInstanceResponse, "GET", "/app-instances/{AppInstanceArn}", path_shape: "DescribeAppInstanceRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of an `AppInstanceAdmin`.
    rest_operation describe_app_instance_admin, "DescribeAppInstanceAdmin", ::AWS::ChimeSDKIdentity::DescribeAppInstanceAdminRequest, ::AWS::ChimeSDKIdentity::DescribeAppInstanceAdminResponse, "GET", "/app-instances/{AppInstanceArn}/admins/{AppInstanceAdminArn}", path_shape: "DescribeAppInstanceAdminRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # The `AppInstanceBot's` information.
    rest_operation describe_app_instance_bot, "DescribeAppInstanceBot", ::AWS::ChimeSDKIdentity::DescribeAppInstanceBotRequest, ::AWS::ChimeSDKIdentity::DescribeAppInstanceBotResponse, "GET", "/app-instance-bots/{AppInstanceBotArn}", path_shape: "DescribeAppInstanceBotRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of an `AppInstanceUser`.
    rest_operation describe_app_instance_user, "DescribeAppInstanceUser", ::AWS::ChimeSDKIdentity::DescribeAppInstanceUserRequest, ::AWS::ChimeSDKIdentity::DescribeAppInstanceUserResponse, "GET", "/app-instance-users/{AppInstanceUserArn}", path_shape: "DescribeAppInstanceUserRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of an `AppInstanceUserEndpoint`.
    rest_operation describe_app_instance_user_endpoint, "DescribeAppInstanceUserEndpoint", ::AWS::ChimeSDKIdentity::DescribeAppInstanceUserEndpointRequest, ::AWS::ChimeSDKIdentity::DescribeAppInstanceUserEndpointResponse, "GET", "/app-instance-users/{AppInstanceUserArn}/endpoints/{EndpointId}", path_shape: "DescribeAppInstanceUserEndpointRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets the retention settings for an `AppInstance`.
    rest_operation get_app_instance_retention_settings, "GetAppInstanceRetentionSettings", ::AWS::ChimeSDKIdentity::GetAppInstanceRetentionSettingsRequest, ::AWS::ChimeSDKIdentity::GetAppInstanceRetentionSettingsResponse, "GET", "/app-instances/{AppInstanceArn}/retention-settings", path_shape: "GetAppInstanceRetentionSettingsRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Returns a list of the administrators in the `AppInstance`.
    rest_operation list_app_instance_admins, "ListAppInstanceAdmins", ::AWS::ChimeSDKIdentity::ListAppInstanceAdminsRequest, ::AWS::ChimeSDKIdentity::ListAppInstanceAdminsResponse, "GET", "/app-instances/{AppInstanceArn}/admins", path_shape: "ListAppInstanceAdminsRequest",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all `AppInstanceBots` created under a single `AppInstance`.
    rest_operation list_app_instance_bots, "ListAppInstanceBots", ::AWS::ChimeSDKIdentity::ListAppInstanceBotsRequest, ::AWS::ChimeSDKIdentity::ListAppInstanceBotsResponse, "GET", "/app-instance-bots",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all Amazon Chime `AppInstance`s created under a single AWS
    # account.
    rest_operation list_app_instances, "ListAppInstances", ::AWS::ChimeSDKIdentity::ListAppInstancesRequest, ::AWS::ChimeSDKIdentity::ListAppInstancesResponse, "GET", "/app-instances",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all the `AppInstanceUserEndpoints` created under a single
    # `AppInstanceUser`.
    rest_operation list_app_instance_user_endpoints, "ListAppInstanceUserEndpoints", ::AWS::ChimeSDKIdentity::ListAppInstanceUserEndpointsRequest, ::AWS::ChimeSDKIdentity::ListAppInstanceUserEndpointsResponse, "GET", "/app-instance-users/{AppInstanceUserArn}/endpoints", path_shape: "ListAppInstanceUserEndpointsRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # List all `AppInstanceUsers` created under a single `AppInstance`.
    rest_operation list_app_instance_users, "ListAppInstanceUsers", ::AWS::ChimeSDKIdentity::ListAppInstanceUsersRequest, ::AWS::ChimeSDKIdentity::ListAppInstanceUsersResponse, "GET", "/app-instance-users",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the tags applied to an Amazon Chime SDK identity resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ChimeSDKIdentity::ListTagsForResourceRequest, ::AWS::ChimeSDKIdentity::ListTagsForResourceResponse, "GET", "/tags",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Sets the amount of time in days that a given `AppInstance` retains
    # data.
    rest_operation put_app_instance_retention_settings, "PutAppInstanceRetentionSettings", ::AWS::ChimeSDKIdentity::PutAppInstanceRetentionSettingsRequest, ::AWS::ChimeSDKIdentity::PutAppInstanceRetentionSettingsResponse, "PUT", "/app-instances/{AppInstanceArn}/retention-settings", path_shape: "PutAppInstanceRetentionSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Sets the number of days before the `AppInstanceUser` is automatically
    # deleted.
    #
    # **Note:**
    #
    # A background process deletes expired `AppInstanceUsers` within 6 hours
    # of expiration. Actual deletion times may vary.
    #
    # Expired `AppInstanceUsers` that have not yet been deleted appear as
    # active, and you can update their expiration settings. The system
    # honors the new settings.
    rest_operation put_app_instance_user_expiration_settings, "PutAppInstanceUserExpirationSettings", ::AWS::ChimeSDKIdentity::PutAppInstanceUserExpirationSettingsRequest, ::AWS::ChimeSDKIdentity::PutAppInstanceUserExpirationSettingsResponse, "PUT", "/app-instance-users/{AppInstanceUserArn}/expiration-settings", path_shape: "PutAppInstanceUserExpirationSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Registers an endpoint under an Amazon Chime `AppInstanceUser`. The
    # endpoint receives messages for a user. For push notifications, the
    # endpoint is a mobile device used to receive mobile push notifications
    # for a user.
    rest_operation register_app_instance_user_endpoint, "RegisterAppInstanceUserEndpoint", ::AWS::ChimeSDKIdentity::RegisterAppInstanceUserEndpointRequest, ::AWS::ChimeSDKIdentity::RegisterAppInstanceUserEndpointResponse, "POST", "/app-instance-users/{AppInstanceUserArn}/endpoints", path_shape: "RegisterAppInstanceUserEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Applies the specified tags to the specified Amazon Chime SDK identity
    # resource.
    rest_operation tag_resource, "TagResource", ::AWS::ChimeSDKIdentity::TagResourceRequest, nil, "POST", "/tags?operation=tag-resource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Removes the specified tags from the specified Amazon Chime SDK
    # identity resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ChimeSDKIdentity::UntagResourceRequest, nil, "POST", "/tags?operation=untag-resource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates `AppInstance` metadata.
    rest_operation update_app_instance, "UpdateAppInstance", ::AWS::ChimeSDKIdentity::UpdateAppInstanceRequest, ::AWS::ChimeSDKIdentity::UpdateAppInstanceResponse, "PUT", "/app-instances/{AppInstanceArn}", path_shape: "UpdateAppInstanceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the name and metadata of an `AppInstanceBot`.
    rest_operation update_app_instance_bot, "UpdateAppInstanceBot", ::AWS::ChimeSDKIdentity::UpdateAppInstanceBotRequest, ::AWS::ChimeSDKIdentity::UpdateAppInstanceBotResponse, "PUT", "/app-instance-bots/{AppInstanceBotArn}", path_shape: "UpdateAppInstanceBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the details of an `AppInstanceUser`. You can update names and
    # metadata.
    rest_operation update_app_instance_user, "UpdateAppInstanceUser", ::AWS::ChimeSDKIdentity::UpdateAppInstanceUserRequest, ::AWS::ChimeSDKIdentity::UpdateAppInstanceUserResponse, "PUT", "/app-instance-users/{AppInstanceUserArn}", path_shape: "UpdateAppInstanceUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the details of an `AppInstanceUserEndpoint`. You can update
    # the name and `AllowMessage` values.
    rest_operation update_app_instance_user_endpoint, "UpdateAppInstanceUserEndpoint", ::AWS::ChimeSDKIdentity::UpdateAppInstanceUserEndpointRequest, ::AWS::ChimeSDKIdentity::UpdateAppInstanceUserEndpointResponse, "PUT", "/app-instance-users/{AppInstanceUserArn}/endpoints/{EndpointId}", path_shape: "UpdateAppInstanceUserEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    def list_app_instance_admins_pages(input : ListAppInstanceAdminsRequest) : ::Iterator(ListAppInstanceAdminsResponse)
      Paginators::ListAppInstanceAdmins.new(self, input)
    end

    define_kwargs_overload(:list_app_instance_admins_pages, ListAppInstanceAdminsRequest, ::Iterator(ListAppInstanceAdminsResponse))

    def list_app_instance_admins_each_item(input : ListAppInstanceAdminsRequest) : ::Iterator(AppInstanceAdminSummary)
      list_app_instance_admins_pages(input).flat_map do |page|
        page.app_instance_admins || ::Array(AppInstanceAdminSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_instance_admins_each_item, ListAppInstanceAdminsRequest, ::Iterator(AppInstanceAdminSummary))

    def list_app_instance_bots_pages(input : ListAppInstanceBotsRequest) : ::Iterator(ListAppInstanceBotsResponse)
      Paginators::ListAppInstanceBots.new(self, input)
    end

    define_kwargs_overload(:list_app_instance_bots_pages, ListAppInstanceBotsRequest, ::Iterator(ListAppInstanceBotsResponse))

    def list_app_instance_bots_each_item(input : ListAppInstanceBotsRequest) : ::Iterator(AppInstanceBotSummary)
      list_app_instance_bots_pages(input).flat_map do |page|
        page.app_instance_bots || ::Array(AppInstanceBotSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_instance_bots_each_item, ListAppInstanceBotsRequest, ::Iterator(AppInstanceBotSummary))

    def list_app_instances_pages(input : ListAppInstancesRequest) : ::Iterator(ListAppInstancesResponse)
      Paginators::ListAppInstances.new(self, input)
    end

    define_kwargs_overload(:list_app_instances_pages, ListAppInstancesRequest, ::Iterator(ListAppInstancesResponse))

    def list_app_instances_each_item(input : ListAppInstancesRequest) : ::Iterator(AppInstanceSummary)
      list_app_instances_pages(input).flat_map do |page|
        page.app_instances || ::Array(AppInstanceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_instances_each_item, ListAppInstancesRequest, ::Iterator(AppInstanceSummary))

    def list_app_instance_user_endpoints_pages(input : ListAppInstanceUserEndpointsRequest) : ::Iterator(ListAppInstanceUserEndpointsResponse)
      Paginators::ListAppInstanceUserEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_app_instance_user_endpoints_pages, ListAppInstanceUserEndpointsRequest, ::Iterator(ListAppInstanceUserEndpointsResponse))

    def list_app_instance_user_endpoints_each_item(input : ListAppInstanceUserEndpointsRequest) : ::Iterator(AppInstanceUserEndpointSummary)
      list_app_instance_user_endpoints_pages(input).flat_map do |page|
        page.app_instance_user_endpoints || ::Array(AppInstanceUserEndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_instance_user_endpoints_each_item, ListAppInstanceUserEndpointsRequest, ::Iterator(AppInstanceUserEndpointSummary))

    def list_app_instance_users_pages(input : ListAppInstanceUsersRequest) : ::Iterator(ListAppInstanceUsersResponse)
      Paginators::ListAppInstanceUsers.new(self, input)
    end

    define_kwargs_overload(:list_app_instance_users_pages, ListAppInstanceUsersRequest, ::Iterator(ListAppInstanceUsersResponse))

    def list_app_instance_users_each_item(input : ListAppInstanceUsersRequest) : ::Iterator(AppInstanceUserSummary)
      list_app_instance_users_pages(input).flat_map do |page|
        page.app_instance_users || ::Array(AppInstanceUserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_instance_users_each_item, ListAppInstanceUsersRequest, ::Iterator(AppInstanceUserSummary))
    OPERATIONS = {
      {name: :create_app_instance, input: CreateAppInstanceRequest, output: CreateAppInstanceResponse, kind: :request},
      {name: :create_app_instance_admin, input: CreateAppInstanceAdminRequest, output: CreateAppInstanceAdminResponse, kind: :request},
      {name: :create_app_instance_bot, input: CreateAppInstanceBotRequest, output: CreateAppInstanceBotResponse, kind: :request},
      {name: :create_app_instance_user, input: CreateAppInstanceUserRequest, output: CreateAppInstanceUserResponse, kind: :request},
      {name: :delete_app_instance, input: DeleteAppInstanceRequest, output: Nil, kind: :request},
      {name: :delete_app_instance_admin, input: DeleteAppInstanceAdminRequest, output: Nil, kind: :request},
      {name: :delete_app_instance_bot, input: DeleteAppInstanceBotRequest, output: Nil, kind: :request},
      {name: :delete_app_instance_user, input: DeleteAppInstanceUserRequest, output: Nil, kind: :request},
      {name: :deregister_app_instance_user_endpoint, input: DeregisterAppInstanceUserEndpointRequest, output: Nil, kind: :request},
      {name: :describe_app_instance, input: DescribeAppInstanceRequest, output: DescribeAppInstanceResponse, kind: :request},
      {name: :describe_app_instance_admin, input: DescribeAppInstanceAdminRequest, output: DescribeAppInstanceAdminResponse, kind: :request},
      {name: :describe_app_instance_bot, input: DescribeAppInstanceBotRequest, output: DescribeAppInstanceBotResponse, kind: :request},
      {name: :describe_app_instance_user, input: DescribeAppInstanceUserRequest, output: DescribeAppInstanceUserResponse, kind: :request},
      {name: :describe_app_instance_user_endpoint, input: DescribeAppInstanceUserEndpointRequest, output: DescribeAppInstanceUserEndpointResponse, kind: :request},
      {name: :get_app_instance_retention_settings, input: GetAppInstanceRetentionSettingsRequest, output: GetAppInstanceRetentionSettingsResponse, kind: :request},
      {name: :list_app_instance_admins, input: ListAppInstanceAdminsRequest, output: ListAppInstanceAdminsResponse, kind: :request},
      {name: :list_app_instance_bots, input: ListAppInstanceBotsRequest, output: ListAppInstanceBotsResponse, kind: :request},
      {name: :list_app_instances, input: ListAppInstancesRequest, output: ListAppInstancesResponse, kind: :request},
      {name: :list_app_instance_user_endpoints, input: ListAppInstanceUserEndpointsRequest, output: ListAppInstanceUserEndpointsResponse, kind: :request},
      {name: :list_app_instance_users, input: ListAppInstanceUsersRequest, output: ListAppInstanceUsersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_app_instance_retention_settings, input: PutAppInstanceRetentionSettingsRequest, output: PutAppInstanceRetentionSettingsResponse, kind: :request},
      {name: :put_app_instance_user_expiration_settings, input: PutAppInstanceUserExpirationSettingsRequest, output: PutAppInstanceUserExpirationSettingsResponse, kind: :request},
      {name: :register_app_instance_user_endpoint, input: RegisterAppInstanceUserEndpointRequest, output: RegisterAppInstanceUserEndpointResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_app_instance, input: UpdateAppInstanceRequest, output: UpdateAppInstanceResponse, kind: :request},
      {name: :update_app_instance_bot, input: UpdateAppInstanceBotRequest, output: UpdateAppInstanceBotResponse, kind: :request},
      {name: :update_app_instance_user, input: UpdateAppInstanceUserRequest, output: UpdateAppInstanceUserResponse, kind: :request},
      {name: :update_app_instance_user_endpoint, input: UpdateAppInstanceUserEndpointRequest, output: UpdateAppInstanceUserEndpointResponse, kind: :request},
    }
  end
end
