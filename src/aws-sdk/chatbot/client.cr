require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Chatbot
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("chatbot", config, sdk_id: "chatbot")
    end

    # Links a resource (for example, a custom action) to a channel
    # configuration.
    rest_operation associate_to_configuration, "AssociateToConfiguration", ::AWS::Chatbot::AssociateToConfigurationRequest, ::AWS::Chatbot::AssociateToConfigurationResponse, "POST", "/associate-to-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, InvalidRequestException, UnauthorizedException]

    # Creates an AWS Chatbot configuration for Amazon Chime.
    rest_operation create_chime_webhook_configuration, "CreateChimeWebhookConfiguration", ::AWS::Chatbot::CreateChimeWebhookConfigurationRequest, ::AWS::Chatbot::CreateChimeWebhookConfigurationResponse, "POST", "/create-chime-webhook-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, CreateChimeWebhookConfigurationException, InvalidParameterException, InvalidRequestException, LimitExceededException],
      traits: {response_contains_sensitive: true}

    # Creates an AWS Chatbot configuration for Microsoft Teams.
    rest_operation create_microsoft_teams_channel_configuration, "CreateMicrosoftTeamsChannelConfiguration", ::AWS::Chatbot::CreateTeamsChannelConfigurationRequest, ::AWS::Chatbot::CreateTeamsChannelConfigurationResponse, "POST", "/create-ms-teams-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, CreateTeamsChannelConfigurationException, InvalidParameterException, InvalidRequestException, LimitExceededException],
      traits: {response_contains_sensitive: true}

    # Creates an AWS Chatbot confugration for Slack.
    rest_operation create_slack_channel_configuration, "CreateSlackChannelConfiguration", ::AWS::Chatbot::CreateSlackChannelConfigurationRequest, ::AWS::Chatbot::CreateSlackChannelConfigurationResponse, "POST", "/create-slack-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, CreateSlackChannelConfigurationException, InvalidParameterException, InvalidRequestException, LimitExceededException],
      traits: {response_contains_sensitive: true}

    # Deletes a Amazon Chime webhook configuration for AWS Chatbot.
    rest_operation delete_chime_webhook_configuration, "DeleteChimeWebhookConfiguration", ::AWS::Chatbot::DeleteChimeWebhookConfigurationRequest, ::AWS::Chatbot::DeleteChimeWebhookConfigurationResponse, "POST", "/delete-chime-webhook-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [DeleteChimeWebhookConfigurationException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException]

    # Deletes a Microsoft Teams channel configuration for AWS Chatbot
    rest_operation delete_microsoft_teams_channel_configuration, "DeleteMicrosoftTeamsChannelConfiguration", ::AWS::Chatbot::DeleteTeamsChannelConfigurationRequest, ::AWS::Chatbot::DeleteTeamsChannelConfigurationResponse, "POST", "/delete-ms-teams-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [DeleteTeamsChannelConfigurationException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException]

    # Deletes the Microsoft Teams team authorization allowing for channels
    # to be configured in that Microsoft Teams team. Note that the Microsoft
    # Teams team must have no channels configured to remove it.
    rest_operation delete_microsoft_teams_configured_team, "DeleteMicrosoftTeamsConfiguredTeam", ::AWS::Chatbot::DeleteTeamsConfiguredTeamRequest, ::AWS::Chatbot::DeleteTeamsConfiguredTeamResponse, "POST", "/delete-ms-teams-configured-teams",
      body: input.to_json, content_type: "application/json",
      errors: [DeleteTeamsConfiguredTeamException, InvalidParameterException]

    # Identifes a user level permission for a channel configuration.
    rest_operation delete_microsoft_teams_user_identity, "DeleteMicrosoftTeamsUserIdentity", ::AWS::Chatbot::DeleteMicrosoftTeamsUserIdentityRequest, ::AWS::Chatbot::DeleteMicrosoftTeamsUserIdentityResponse, "POST", "/delete-ms-teams-user-identity",
      body: input.to_json, content_type: "application/json",
      errors: [DeleteMicrosoftTeamsUserIdentityException, InvalidParameterException, ResourceNotFoundException]

    # Deletes a Slack channel configuration for AWS Chatbot
    rest_operation delete_slack_channel_configuration, "DeleteSlackChannelConfiguration", ::AWS::Chatbot::DeleteSlackChannelConfigurationRequest, ::AWS::Chatbot::DeleteSlackChannelConfigurationResponse, "POST", "/delete-slack-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [DeleteSlackChannelConfigurationException, InvalidParameterException, InvalidRequestException, ResourceNotFoundException]

    # Deletes a user level permission for a Slack channel configuration.
    rest_operation delete_slack_user_identity, "DeleteSlackUserIdentity", ::AWS::Chatbot::DeleteSlackUserIdentityRequest, ::AWS::Chatbot::DeleteSlackUserIdentityResponse, "POST", "/delete-slack-user-identity",
      body: input.to_json, content_type: "application/json",
      errors: [DeleteSlackUserIdentityException, InvalidParameterException, ResourceNotFoundException]

    # Deletes the Slack workspace authorization that allows channels to be
    # configured in that workspace. This requires all configured channels in
    # the workspace to be deleted.
    rest_operation delete_slack_workspace_authorization, "DeleteSlackWorkspaceAuthorization", ::AWS::Chatbot::DeleteSlackWorkspaceAuthorizationRequest, ::AWS::Chatbot::DeleteSlackWorkspaceAuthorizationResponse, "POST", "/delete-slack-workspace-authorization",
      body: input.to_json, content_type: "application/json",
      errors: [DeleteSlackWorkspaceAuthorizationFault, InvalidParameterException]

    # Lists Amazon Chime webhook configurations optionally filtered by
    # ChatConfigurationArn
    rest_operation describe_chime_webhook_configurations, "DescribeChimeWebhookConfigurations", ::AWS::Chatbot::DescribeChimeWebhookConfigurationsRequest, ::AWS::Chatbot::DescribeChimeWebhookConfigurationsResponse, "POST", "/describe-chime-webhook-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [DescribeChimeWebhookConfigurationsException, InvalidParameterException, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # Lists Slack channel configurations optionally filtered by
    # ChatConfigurationArn
    rest_operation describe_slack_channel_configurations, "DescribeSlackChannelConfigurations", ::AWS::Chatbot::DescribeSlackChannelConfigurationsRequest, ::AWS::Chatbot::DescribeSlackChannelConfigurationsResponse, "POST", "/describe-slack-channel-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [DescribeSlackChannelConfigurationsException, InvalidParameterException, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # Lists all Slack user identities with a mapped role.
    rest_operation describe_slack_user_identities, "DescribeSlackUserIdentities", ::AWS::Chatbot::DescribeSlackUserIdentitiesRequest, ::AWS::Chatbot::DescribeSlackUserIdentitiesResponse, "POST", "/describe-slack-user-identities",
      body: input.to_json, content_type: "application/json",
      errors: [DescribeSlackUserIdentitiesException, InvalidParameterException, InvalidRequestException]

    # List all authorized Slack workspaces connected to the AWS Account
    # onboarded with AWS Chatbot.
    rest_operation describe_slack_workspaces, "DescribeSlackWorkspaces", ::AWS::Chatbot::DescribeSlackWorkspacesRequest, ::AWS::Chatbot::DescribeSlackWorkspacesResponse, "POST", "/describe-slack-workspaces",
      body: input.to_json, content_type: "application/json",
      errors: [DescribeSlackWorkspacesException, InvalidParameterException, InvalidRequestException]

    # Unlink a resource, for example a custom action, from a channel
    # configuration.
    rest_operation disassociate_from_configuration, "DisassociateFromConfiguration", ::AWS::Chatbot::DisassociateFromConfigurationRequest, ::AWS::Chatbot::DisassociateFromConfigurationResponse, "POST", "/disassociate-from-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, InvalidRequestException, UnauthorizedException]

    # Returns AWS Chatbot account preferences.
    rest_operation get_account_preferences, "GetAccountPreferences", ::AWS::Chatbot::GetAccountPreferencesRequest, ::AWS::Chatbot::GetAccountPreferencesResponse, "POST", "/get-account-preferences",
      errors: [GetAccountPreferencesException, InvalidRequestException]

    # Returns a Microsoft Teams channel configuration in an AWS account.
    rest_operation get_microsoft_teams_channel_configuration, "GetMicrosoftTeamsChannelConfiguration", ::AWS::Chatbot::GetTeamsChannelConfigurationRequest, ::AWS::Chatbot::GetTeamsChannelConfigurationResponse, "POST", "/get-ms-teams-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [GetTeamsChannelConfigurationException, InvalidParameterException, InvalidRequestException],
      traits: {response_contains_sensitive: true}

    # Lists resources associated with a channel configuration.
    rest_operation list_associations, "ListAssociations", ::AWS::Chatbot::ListAssociationsRequest, ::AWS::Chatbot::ListAssociationsResponse, "POST", "/list-associations",
      body: input.to_json, content_type: "application/json"

    # Lists all AWS Chatbot Microsoft Teams channel configurations in an AWS
    # account.
    rest_operation list_microsoft_teams_channel_configurations, "ListMicrosoftTeamsChannelConfigurations", ::AWS::Chatbot::ListTeamsChannelConfigurationsRequest, ::AWS::Chatbot::ListTeamsChannelConfigurationsResponse, "POST", "/list-ms-teams-channel-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ListTeamsChannelConfigurationsException],
      traits: {response_contains_sensitive: true}

    # Lists all authorized Microsoft Teams for an AWS Account
    rest_operation list_microsoft_teams_configured_teams, "ListMicrosoftTeamsConfiguredTeams", ::AWS::Chatbot::ListMicrosoftTeamsConfiguredTeamsRequest, ::AWS::Chatbot::ListMicrosoftTeamsConfiguredTeamsResponse, "POST", "/list-ms-teams-configured-teams",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ListMicrosoftTeamsConfiguredTeamsException]

    # A list all Microsoft Teams user identities with a mapped role.
    rest_operation list_microsoft_teams_user_identities, "ListMicrosoftTeamsUserIdentities", ::AWS::Chatbot::ListMicrosoftTeamsUserIdentitiesRequest, ::AWS::Chatbot::ListMicrosoftTeamsUserIdentitiesResponse, "POST", "/list-ms-teams-user-identities",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ListMicrosoftTeamsUserIdentitiesException]

    # Lists all of the tags associated with the Amazon Resource Name (ARN)
    # that you specify. The resource can be a user, server, or role.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Chatbot::ListTagsForResourceRequest, ::AWS::Chatbot::ListTagsForResourceResponse, "POST", "/list-tags-for-resource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, ResourceNotFoundException, ServiceUnavailableException]

    # Attaches a key-value pair to a resource, as identified by its Amazon
    # Resource Name (ARN). Resources are users, servers, roles, and other
    # entities.
    rest_operation tag_resource, "TagResource", ::AWS::Chatbot::TagResourceRequest, ::AWS::Chatbot::TagResourceResponse, "POST", "/tag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, ResourceNotFoundException, ServiceUnavailableException, TooManyTagsException]

    # Detaches a key-value pair from a resource, as identified by its Amazon
    # Resource Name (ARN). Resources are users, servers, roles, and other
    # entities.
    rest_operation untag_resource, "UntagResource", ::AWS::Chatbot::UntagResourceRequest, ::AWS::Chatbot::UntagResourceResponse, "POST", "/untag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, ResourceNotFoundException, ServiceUnavailableException]

    # Updates AWS Chatbot account preferences.
    rest_operation update_account_preferences, "UpdateAccountPreferences", ::AWS::Chatbot::UpdateAccountPreferencesRequest, ::AWS::Chatbot::UpdateAccountPreferencesResponse, "POST", "/update-account-preferences",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, UpdateAccountPreferencesException]

    # Updates a Amazon Chime webhook configuration.
    rest_operation update_chime_webhook_configuration, "UpdateChimeWebhookConfiguration", ::AWS::Chatbot::UpdateChimeWebhookConfigurationRequest, ::AWS::Chatbot::UpdateChimeWebhookConfigurationResponse, "POST", "/update-chime-webhook-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, UpdateChimeWebhookConfigurationException],
      traits: {response_contains_sensitive: true}

    # Updates an Microsoft Teams channel configuration.
    rest_operation update_microsoft_teams_channel_configuration, "UpdateMicrosoftTeamsChannelConfiguration", ::AWS::Chatbot::UpdateTeamsChannelConfigurationRequest, ::AWS::Chatbot::UpdateTeamsChannelConfigurationResponse, "POST", "/update-ms-teams-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, UpdateTeamsChannelConfigurationException],
      traits: {response_contains_sensitive: true}

    # Updates a Slack channel configuration.
    rest_operation update_slack_channel_configuration, "UpdateSlackChannelConfiguration", ::AWS::Chatbot::UpdateSlackChannelConfigurationRequest, ::AWS::Chatbot::UpdateSlackChannelConfigurationResponse, "POST", "/update-slack-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterException, InvalidRequestException, ResourceNotFoundException, UpdateSlackChannelConfigurationException],
      traits: {response_contains_sensitive: true}

    # Creates a custom action that can be invoked as an alias or as a button
    # on a notification.
    rest_operation create_custom_action, "CreateCustomAction", ::AWS::Chatbot::CreateCustomActionRequest, ::AWS::Chatbot::CreateCustomActionResponse, "POST", "/create-custom-action",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServiceError, InvalidRequestException, LimitExceededException, UnauthorizedException],
      idempotency_token: true

    # Returns a custom action.
    rest_operation get_custom_action, "GetCustomAction", ::AWS::Chatbot::GetCustomActionRequest, ::AWS::Chatbot::GetCustomActionResponse, "POST", "/get-custom-action",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, UnauthorizedException]

    # Updates a custom action.
    rest_operation update_custom_action, "UpdateCustomAction", ::AWS::Chatbot::UpdateCustomActionRequest, ::AWS::Chatbot::UpdateCustomActionResponse, "POST", "/update-custom-action",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, UnauthorizedException]

    # Deletes a custom action.
    rest_operation delete_custom_action, "DeleteCustomAction", ::AWS::Chatbot::DeleteCustomActionRequest, ::AWS::Chatbot::DeleteCustomActionResponse, "POST", "/delete-custom-action",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, InvalidRequestException, ResourceNotFoundException, UnauthorizedException]

    # Lists custom actions defined in this account.
    rest_operation list_custom_actions, "ListCustomActions", ::AWS::Chatbot::ListCustomActionsRequest, ::AWS::Chatbot::ListCustomActionsResponse, "POST", "/list-custom-actions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceError, InvalidRequestException, UnauthorizedException]

    def describe_chime_webhook_configurations_pages(input : DescribeChimeWebhookConfigurationsRequest) : ::Iterator(DescribeChimeWebhookConfigurationsResponse)
      Paginators::DescribeChimeWebhookConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_chime_webhook_configurations_pages, DescribeChimeWebhookConfigurationsRequest, ::Iterator(DescribeChimeWebhookConfigurationsResponse))

    def describe_chime_webhook_configurations_each_item(input : DescribeChimeWebhookConfigurationsRequest) : ::Iterator(ChimeWebhookConfiguration)
      describe_chime_webhook_configurations_pages(input).flat_map do |page|
        page.webhook_configurations || ::Array(ChimeWebhookConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_chime_webhook_configurations_each_item, DescribeChimeWebhookConfigurationsRequest, ::Iterator(ChimeWebhookConfiguration))

    def describe_slack_channel_configurations_pages(input : DescribeSlackChannelConfigurationsRequest) : ::Iterator(DescribeSlackChannelConfigurationsResponse)
      Paginators::DescribeSlackChannelConfigurations.new(self, input)
    end

    define_kwargs_overload(:describe_slack_channel_configurations_pages, DescribeSlackChannelConfigurationsRequest, ::Iterator(DescribeSlackChannelConfigurationsResponse))

    def describe_slack_channel_configurations_each_item(input : DescribeSlackChannelConfigurationsRequest) : ::Iterator(SlackChannelConfiguration)
      describe_slack_channel_configurations_pages(input).flat_map do |page|
        page.slack_channel_configurations || ::Array(SlackChannelConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_slack_channel_configurations_each_item, DescribeSlackChannelConfigurationsRequest, ::Iterator(SlackChannelConfiguration))

    def describe_slack_user_identities_pages(input : DescribeSlackUserIdentitiesRequest) : ::Iterator(DescribeSlackUserIdentitiesResponse)
      Paginators::DescribeSlackUserIdentities.new(self, input)
    end

    define_kwargs_overload(:describe_slack_user_identities_pages, DescribeSlackUserIdentitiesRequest, ::Iterator(DescribeSlackUserIdentitiesResponse))

    def describe_slack_user_identities_each_item(input : DescribeSlackUserIdentitiesRequest) : ::Iterator(SlackUserIdentity)
      describe_slack_user_identities_pages(input).flat_map do |page|
        page.slack_user_identities || ::Array(SlackUserIdentity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_slack_user_identities_each_item, DescribeSlackUserIdentitiesRequest, ::Iterator(SlackUserIdentity))

    def describe_slack_workspaces_pages(input : DescribeSlackWorkspacesRequest) : ::Iterator(DescribeSlackWorkspacesResponse)
      Paginators::DescribeSlackWorkspaces.new(self, input)
    end

    define_kwargs_overload(:describe_slack_workspaces_pages, DescribeSlackWorkspacesRequest, ::Iterator(DescribeSlackWorkspacesResponse))

    def describe_slack_workspaces_each_item(input : DescribeSlackWorkspacesRequest) : ::Iterator(SlackWorkspace)
      describe_slack_workspaces_pages(input).flat_map do |page|
        page.slack_workspaces || ::Array(SlackWorkspace?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_slack_workspaces_each_item, DescribeSlackWorkspacesRequest, ::Iterator(SlackWorkspace))

    def list_associations_pages(input : ListAssociationsRequest) : ::Iterator(ListAssociationsResponse)
      Paginators::ListAssociations.new(self, input)
    end

    define_kwargs_overload(:list_associations_pages, ListAssociationsRequest, ::Iterator(ListAssociationsResponse))

    def list_associations_each_item(input : ListAssociationsRequest) : ::Iterator(AssociationListing)
      list_associations_pages(input).flat_map do |page|
        page.associations || ::Array(AssociationListing?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associations_each_item, ListAssociationsRequest, ::Iterator(AssociationListing))

    def list_microsoft_teams_channel_configurations_pages(input : ListTeamsChannelConfigurationsRequest) : ::Iterator(ListTeamsChannelConfigurationsResponse)
      Paginators::ListMicrosoftTeamsChannelConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_microsoft_teams_channel_configurations_pages, ListTeamsChannelConfigurationsRequest, ::Iterator(ListTeamsChannelConfigurationsResponse))

    def list_microsoft_teams_channel_configurations_each_item(input : ListTeamsChannelConfigurationsRequest) : ::Iterator(TeamsChannelConfiguration)
      list_microsoft_teams_channel_configurations_pages(input).flat_map do |page|
        page.team_channel_configurations || ::Array(TeamsChannelConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_microsoft_teams_channel_configurations_each_item, ListTeamsChannelConfigurationsRequest, ::Iterator(TeamsChannelConfiguration))

    def list_microsoft_teams_configured_teams_pages(input : ListMicrosoftTeamsConfiguredTeamsRequest) : ::Iterator(ListMicrosoftTeamsConfiguredTeamsResponse)
      Paginators::ListMicrosoftTeamsConfiguredTeams.new(self, input)
    end

    define_kwargs_overload(:list_microsoft_teams_configured_teams_pages, ListMicrosoftTeamsConfiguredTeamsRequest, ::Iterator(ListMicrosoftTeamsConfiguredTeamsResponse))

    def list_microsoft_teams_configured_teams_each_item(input : ListMicrosoftTeamsConfiguredTeamsRequest) : ::Iterator(ConfiguredTeam)
      list_microsoft_teams_configured_teams_pages(input).flat_map do |page|
        page.configured_teams || ::Array(ConfiguredTeam?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_microsoft_teams_configured_teams_each_item, ListMicrosoftTeamsConfiguredTeamsRequest, ::Iterator(ConfiguredTeam))

    def list_microsoft_teams_user_identities_pages(input : ListMicrosoftTeamsUserIdentitiesRequest) : ::Iterator(ListMicrosoftTeamsUserIdentitiesResponse)
      Paginators::ListMicrosoftTeamsUserIdentities.new(self, input)
    end

    define_kwargs_overload(:list_microsoft_teams_user_identities_pages, ListMicrosoftTeamsUserIdentitiesRequest, ::Iterator(ListMicrosoftTeamsUserIdentitiesResponse))

    def list_microsoft_teams_user_identities_each_item(input : ListMicrosoftTeamsUserIdentitiesRequest) : ::Iterator(TeamsUserIdentity)
      list_microsoft_teams_user_identities_pages(input).flat_map do |page|
        page.teams_user_identities || ::Array(TeamsUserIdentity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_microsoft_teams_user_identities_each_item, ListMicrosoftTeamsUserIdentitiesRequest, ::Iterator(TeamsUserIdentity))

    def list_custom_actions_pages(input : ListCustomActionsRequest) : ::Iterator(ListCustomActionsResponse)
      Paginators::ListCustomActions.new(self, input)
    end

    define_kwargs_overload(:list_custom_actions_pages, ListCustomActionsRequest, ::Iterator(ListCustomActionsResponse))

    def list_custom_actions_each_item(input : ListCustomActionsRequest) : ::Iterator(::String)
      list_custom_actions_pages(input).flat_map do |page|
        page.custom_actions || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_actions_each_item, ListCustomActionsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :associate_to_configuration, input: AssociateToConfigurationRequest, output: AssociateToConfigurationResponse, kind: :request},
      {name: :create_chime_webhook_configuration, input: CreateChimeWebhookConfigurationRequest, output: CreateChimeWebhookConfigurationResponse, kind: :request},
      {name: :create_microsoft_teams_channel_configuration, input: CreateTeamsChannelConfigurationRequest, output: CreateTeamsChannelConfigurationResponse, kind: :request},
      {name: :create_slack_channel_configuration, input: CreateSlackChannelConfigurationRequest, output: CreateSlackChannelConfigurationResponse, kind: :request},
      {name: :delete_chime_webhook_configuration, input: DeleteChimeWebhookConfigurationRequest, output: DeleteChimeWebhookConfigurationResponse, kind: :request},
      {name: :delete_microsoft_teams_channel_configuration, input: DeleteTeamsChannelConfigurationRequest, output: DeleteTeamsChannelConfigurationResponse, kind: :request},
      {name: :delete_microsoft_teams_configured_team, input: DeleteTeamsConfiguredTeamRequest, output: DeleteTeamsConfiguredTeamResponse, kind: :request},
      {name: :delete_microsoft_teams_user_identity, input: DeleteMicrosoftTeamsUserIdentityRequest, output: DeleteMicrosoftTeamsUserIdentityResponse, kind: :request},
      {name: :delete_slack_channel_configuration, input: DeleteSlackChannelConfigurationRequest, output: DeleteSlackChannelConfigurationResponse, kind: :request},
      {name: :delete_slack_user_identity, input: DeleteSlackUserIdentityRequest, output: DeleteSlackUserIdentityResponse, kind: :request},
      {name: :delete_slack_workspace_authorization, input: DeleteSlackWorkspaceAuthorizationRequest, output: DeleteSlackWorkspaceAuthorizationResponse, kind: :request},
      {name: :describe_chime_webhook_configurations, input: DescribeChimeWebhookConfigurationsRequest, output: DescribeChimeWebhookConfigurationsResponse, kind: :request},
      {name: :describe_slack_channel_configurations, input: DescribeSlackChannelConfigurationsRequest, output: DescribeSlackChannelConfigurationsResponse, kind: :request},
      {name: :describe_slack_user_identities, input: DescribeSlackUserIdentitiesRequest, output: DescribeSlackUserIdentitiesResponse, kind: :request},
      {name: :describe_slack_workspaces, input: DescribeSlackWorkspacesRequest, output: DescribeSlackWorkspacesResponse, kind: :request},
      {name: :disassociate_from_configuration, input: DisassociateFromConfigurationRequest, output: DisassociateFromConfigurationResponse, kind: :request},
      {name: :get_account_preferences, input: GetAccountPreferencesRequest, output: GetAccountPreferencesResponse, kind: :request},
      {name: :get_microsoft_teams_channel_configuration, input: GetTeamsChannelConfigurationRequest, output: GetTeamsChannelConfigurationResponse, kind: :request},
      {name: :list_associations, input: ListAssociationsRequest, output: ListAssociationsResponse, kind: :request},
      {name: :list_microsoft_teams_channel_configurations, input: ListTeamsChannelConfigurationsRequest, output: ListTeamsChannelConfigurationsResponse, kind: :request},
      {name: :list_microsoft_teams_configured_teams, input: ListMicrosoftTeamsConfiguredTeamsRequest, output: ListMicrosoftTeamsConfiguredTeamsResponse, kind: :request},
      {name: :list_microsoft_teams_user_identities, input: ListMicrosoftTeamsUserIdentitiesRequest, output: ListMicrosoftTeamsUserIdentitiesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_account_preferences, input: UpdateAccountPreferencesRequest, output: UpdateAccountPreferencesResponse, kind: :request},
      {name: :update_chime_webhook_configuration, input: UpdateChimeWebhookConfigurationRequest, output: UpdateChimeWebhookConfigurationResponse, kind: :request},
      {name: :update_microsoft_teams_channel_configuration, input: UpdateTeamsChannelConfigurationRequest, output: UpdateTeamsChannelConfigurationResponse, kind: :request},
      {name: :update_slack_channel_configuration, input: UpdateSlackChannelConfigurationRequest, output: UpdateSlackChannelConfigurationResponse, kind: :request},
      {name: :create_custom_action, input: CreateCustomActionRequest, output: CreateCustomActionResponse, kind: :request},
      {name: :get_custom_action, input: GetCustomActionRequest, output: GetCustomActionResponse, kind: :request},
      {name: :update_custom_action, input: UpdateCustomActionRequest, output: UpdateCustomActionResponse, kind: :request},
      {name: :delete_custom_action, input: DeleteCustomActionRequest, output: DeleteCustomActionResponse, kind: :request},
      {name: :list_custom_actions, input: ListCustomActionsRequest, output: ListCustomActionsResponse, kind: :request},
    }
  end
end
