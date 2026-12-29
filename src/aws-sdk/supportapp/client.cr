require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SupportApp
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "supportapp", sdk_id: "Support App")
    end

    # Creates a Slack channel configuration for your Amazon Web Services
    # account.
    #
    # **Note:**
    #
    # - You can add up to 5 Slack workspaces for your account.
    # - You can add up to 20 Slack channels for your account.
    #
    # A Slack channel can have up to 100 Amazon Web Services accounts. This
    # means that only 100 accounts can add the same Slack channel to the
    # Amazon Web Services Support App. We recommend that you only add the
    # accounts that you need to manage support cases for your organization.
    # This can reduce the notifications about case updates that you receive
    # in the Slack channel.
    #
    # **Note:**
    #
    # We recommend that you choose a private Slack channel so that only
    # members in that channel have read and write access to your support
    # cases. Anyone in your Slack channel can create, update, or resolve
    # support cases for your account. Users require an invitation to join
    # private channels.
    rest_operation create_slack_channel_configuration, "CreateSlackChannelConfiguration", ::AWS::SupportApp::CreateSlackChannelConfigurationRequest, ::AWS::SupportApp::CreateSlackChannelConfigurationResponse, "POST", "/control/create-slack-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Deletes an alias for an Amazon Web Services account ID. The alias
    # appears in the Amazon Web Services Support App page of the Amazon Web
    # Services Support Center. The alias also appears in Slack messages from
    # the Amazon Web Services Support App.
    rest_operation delete_account_alias, "DeleteAccountAlias", ::AWS::SupportApp::DeleteAccountAliasRequest, ::AWS::SupportApp::DeleteAccountAliasResponse, "POST", "/control/delete-account-alias",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException]

    # Deletes a Slack channel configuration from your Amazon Web Services
    # account. This operation doesn't delete your Slack channel.
    rest_operation delete_slack_channel_configuration, "DeleteSlackChannelConfiguration", ::AWS::SupportApp::DeleteSlackChannelConfigurationRequest, ::AWS::SupportApp::DeleteSlackChannelConfigurationResponse, "POST", "/control/delete-slack-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a Slack workspace configuration from your Amazon Web Services
    # account. This operation doesn't delete your Slack workspace.
    rest_operation delete_slack_workspace_configuration, "DeleteSlackWorkspaceConfiguration", ::AWS::SupportApp::DeleteSlackWorkspaceConfigurationRequest, ::AWS::SupportApp::DeleteSlackWorkspaceConfigurationResponse, "POST", "/control/delete-slack-workspace-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves the alias from an Amazon Web Services account ID. The alias
    # appears in the Amazon Web Services Support App page of the Amazon Web
    # Services Support Center. The alias also appears in Slack messages from
    # the Amazon Web Services Support App.
    rest_operation get_account_alias, "GetAccountAlias", ::AWS::SupportApp::GetAccountAliasRequest, ::AWS::SupportApp::GetAccountAliasResponse, "POST", "/control/get-account-alias",
      errors: [InternalServerException]

    # Lists the Slack channel configurations for an Amazon Web Services
    # account.
    rest_operation list_slack_channel_configurations, "ListSlackChannelConfigurations", ::AWS::SupportApp::ListSlackChannelConfigurationsRequest, ::AWS::SupportApp::ListSlackChannelConfigurationsResponse, "POST", "/control/list-slack-channel-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException]

    # Lists the Slack workspace configurations for an Amazon Web Services
    # account.
    rest_operation list_slack_workspace_configurations, "ListSlackWorkspaceConfigurations", ::AWS::SupportApp::ListSlackWorkspaceConfigurationsRequest, ::AWS::SupportApp::ListSlackWorkspaceConfigurationsResponse, "POST", "/control/list-slack-workspace-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException]

    # Creates or updates an individual alias for each Amazon Web Services
    # account ID. The alias appears in the Amazon Web Services Support App
    # page of the Amazon Web Services Support Center. The alias also appears
    # in Slack messages from the Amazon Web Services Support App.
    rest_operation put_account_alias, "PutAccountAlias", ::AWS::SupportApp::PutAccountAliasRequest, ::AWS::SupportApp::PutAccountAliasResponse, "POST", "/control/put-account-alias",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Registers a Slack workspace for your Amazon Web Services account. To
    # call this API, your account must be part of an organization in
    # Organizations.
    #
    # If you're the *management account* and you want to register Slack
    # workspaces for your organization, you must complete the following
    # tasks:
    #
    # - Sign in to the [Amazon Web Services Support
    #   Center](https://console.aws.amazon.com/support/app) and authorize
    #   the Slack workspaces where you want your organization to have access
    #   to. See [Authorize a Slack
    #   workspace](https://docs.aws.amazon.com/awssupport/latest/user/authorize-slack-workspace.html)
    #   in the *Amazon Web Services Support User Guide*.
    # - Call the `RegisterSlackWorkspaceForOrganization` API to authorize
    #   each Slack workspace for the organization.
    #
    # After the management account authorizes the Slack workspace, member
    # accounts can call this API to authorize the same Slack workspace for
    # their individual accounts. Member accounts don't need to authorize the
    # Slack workspace manually through the [Amazon Web Services Support
    # Center](https://console.aws.amazon.com/support/app).
    #
    # To use the Amazon Web Services Support App, each account must then
    # complete the following tasks:
    #
    # - Create an Identity and Access Management (IAM) role with the
    #   required permission. For more information, see [Managing access to
    #   the Amazon Web Services Support
    #   App](https://docs.aws.amazon.com/awssupport/latest/user/support-app-permissions.html).
    # - Configure a Slack channel to use the Amazon Web Services Support App
    #   for support cases for that account. For more information, see
    #   [Configuring a Slack
    #   channel](https://docs.aws.amazon.com/awssupport/latest/user/add-your-slack-channel.html).
    rest_operation register_slack_workspace_for_organization, "RegisterSlackWorkspaceForOrganization", ::AWS::SupportApp::RegisterSlackWorkspaceForOrganizationRequest, ::AWS::SupportApp::RegisterSlackWorkspaceForOrganizationResponse, "POST", "/control/register-slack-workspace-for-organization",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates the configuration for a Slack channel, such as case update
    # notifications.
    rest_operation update_slack_channel_configuration, "UpdateSlackChannelConfiguration", ::AWS::SupportApp::UpdateSlackChannelConfigurationRequest, ::AWS::SupportApp::UpdateSlackChannelConfigurationResponse, "POST", "/control/update-slack-channel-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    def list_slack_channel_configurations_pages(input : ListSlackChannelConfigurationsRequest) : ::Iterator(ListSlackChannelConfigurationsResponse)
      Paginators::ListSlackChannelConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_slack_channel_configurations_pages, ListSlackChannelConfigurationsRequest, ::Iterator(ListSlackChannelConfigurationsResponse))

    def list_slack_channel_configurations_each_item(input : ListSlackChannelConfigurationsRequest) : ::Iterator(SlackChannelConfiguration)
      list_slack_channel_configurations_pages(input).flat_map do |page|
        page.slack_channel_configurations || ::Array(SlackChannelConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_slack_channel_configurations_each_item, ListSlackChannelConfigurationsRequest, ::Iterator(SlackChannelConfiguration))

    def list_slack_workspace_configurations_pages(input : ListSlackWorkspaceConfigurationsRequest) : ::Iterator(ListSlackWorkspaceConfigurationsResponse)
      Paginators::ListSlackWorkspaceConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_slack_workspace_configurations_pages, ListSlackWorkspaceConfigurationsRequest, ::Iterator(ListSlackWorkspaceConfigurationsResponse))

    def list_slack_workspace_configurations_each_item(input : ListSlackWorkspaceConfigurationsRequest) : ::Iterator(SlackWorkspaceConfiguration)
      list_slack_workspace_configurations_pages(input).flat_map do |page|
        page.slack_workspace_configurations || ::Array(SlackWorkspaceConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_slack_workspace_configurations_each_item, ListSlackWorkspaceConfigurationsRequest, ::Iterator(SlackWorkspaceConfiguration))
    OPERATIONS = {
      {name: :create_slack_channel_configuration, input: CreateSlackChannelConfigurationRequest, output: CreateSlackChannelConfigurationResponse, kind: :request},
      {name: :delete_account_alias, input: DeleteAccountAliasRequest, output: DeleteAccountAliasResponse, kind: :request},
      {name: :delete_slack_channel_configuration, input: DeleteSlackChannelConfigurationRequest, output: DeleteSlackChannelConfigurationResponse, kind: :request},
      {name: :delete_slack_workspace_configuration, input: DeleteSlackWorkspaceConfigurationRequest, output: DeleteSlackWorkspaceConfigurationResponse, kind: :request},
      {name: :get_account_alias, input: GetAccountAliasRequest, output: GetAccountAliasResponse, kind: :request},
      {name: :list_slack_channel_configurations, input: ListSlackChannelConfigurationsRequest, output: ListSlackChannelConfigurationsResponse, kind: :request},
      {name: :list_slack_workspace_configurations, input: ListSlackWorkspaceConfigurationsRequest, output: ListSlackWorkspaceConfigurationsResponse, kind: :request},
      {name: :put_account_alias, input: PutAccountAliasRequest, output: PutAccountAliasResponse, kind: :request},
      {name: :register_slack_workspace_for_organization, input: RegisterSlackWorkspaceForOrganizationRequest, output: RegisterSlackWorkspaceForOrganizationResponse, kind: :request},
      {name: :update_slack_channel_configuration, input: UpdateSlackChannelConfigurationRequest, output: UpdateSlackChannelConfigurationResponse, kind: :request},
    }
  end
end
