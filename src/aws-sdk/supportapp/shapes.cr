require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SupportApp
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SupportApp::AccountType, AccountType,
    {Management, "management", ""},
    {Member, "member", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request has a conflict. For example, you might receive this error
  # if you try the following:
  #
  # - Add, update, or delete a Slack channel configuration before you add a
  #   Slack workspace to your Amazon Web Services account.
  # - Add a Slack channel configuration that already exists in your Amazon
  #   Web Services account.
  # - Delete a Slack channel configuration for a live chat channel.
  # - Delete a Slack workspace from your Amazon Web Services account that
  #   has an active live chat channel.
  # - Call the `RegisterSlackWorkspaceForOrganization` API from an Amazon
  #   Web Services account that doesn't belong to an organization.
  # - Call the `RegisterSlackWorkspaceForOrganization` API from a member
  #   account, but the management account hasn't registered that workspace
  #   yet for the organization.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateSlackChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId", required: true

    # **Required.**
    # The channel ID in Slack. This ID identifies a channel within a Slack
    # workspace.
    member channel_id : ::String, "channelId", required: true

    # **Required.**
    # The case severity for a support case that you want to receive
    # notifications.
    #
    # If you specify `high` or `all`, you must specify `true` for at least
    # one of the following parameters:
    #
    # - `notifyOnAddCorrespondenceToCase`
    # - `notifyOnCreateOrReopenCase`
    # - `notifyOnResolveCase`
    #
    # If you specify `none`, the following parameters must be null or
    # `false`:
    #
    # - `notifyOnAddCorrespondenceToCase`
    # - `notifyOnCreateOrReopenCase`
    # - `notifyOnResolveCase`
    #
    # **Note:**
    #
    # If you don't specify these parameters in your request, they default to
    # `false`.
    member notify_on_case_severity : (AWS::SupportApp::NotificationSeverityLevel | ::String), "notifyOnCaseSeverity", converter: AWS::SupportApp::Converters::NotificationSeverityLevel, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that you want to use to
    # perform operations on Amazon Web Services. For more information, see
    # [Managing access to the Amazon Web Services Support
    # App](https://docs.aws.amazon.com/awssupport/latest/user/support-app-permissions.html)
    # in the *Amazon Web Services Support User Guide*.
    member channel_role_arn : ::String, "channelRoleArn", required: true

    # The name of the Slack channel that you configure for the Amazon Web
    # Services Support App.
    member channel_name : ::String, "channelName"

    # Whether you want to get notified when a support case is created or
    # reopened.
    member notify_on_create_or_reopen_case : ::Bool, "notifyOnCreateOrReopenCase"

    # Whether you want to get notified when a support case has a new
    # correspondence.
    member notify_on_add_correspondence_to_case : ::Bool, "notifyOnAddCorrespondenceToCase"

    # Whether you want to get notified when a support case is resolved.
    member notify_on_resolve_case : ::Bool, "notifyOnResolveCase"

    define_shape_methods
  end

  class CreateSlackChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAccountAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeleteAccountAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSlackChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId", required: true

    # **Required.**
    # The channel ID in Slack. This ID identifies a channel within a Slack
    # workspace.
    member channel_id : ::String, "channelId", required: true

    define_shape_methods
  end

  class DeleteSlackChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSlackWorkspaceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId", required: true

    define_shape_methods
  end

  class DeleteSlackWorkspaceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAccountAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An alias or short name for an Amazon Web Services account.
    member account_alias : ::String, "accountAlias"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListSlackChannelConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the results of a search are large, the API only returns a portion
    # of the results and includes a `nextToken` pagination token in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When the API returns the last
    # set of results, the response doesn't include a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSlackChannelConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configurations for a Slack channel.
    member slack_channel_configurations : ::Array(AWS::SupportApp::SlackChannelConfiguration), "slackChannelConfigurations", required: true

    # The point where pagination should resume when the response returns
    # only partial results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSlackWorkspaceConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the results of a search are large, the API only returns a portion
    # of the results and includes a `nextToken` pagination token in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When the API returns the last
    # set of results, the response doesn't include a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSlackWorkspaceConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The point where pagination should resume when the response returns
    # only partial results.
    member next_token : ::String, "nextToken"

    # The configurations for a Slack workspace.
    member slack_workspace_configurations : ::Array(AWS::SupportApp::SlackWorkspaceConfiguration), "slackWorkspaceConfigurations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SupportApp::NotificationSeverityLevel, NotificationSeverityLevel,
    {None, "none", ""},
    {All, "all", ""},
    {High, "high", ""},
  )

  class PutAccountAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An alias or short name for an Amazon Web Services account.
    member account_alias : ::String, "accountAlias", required: true

    define_shape_methods
  end

  class PutAccountAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RegisterSlackWorkspaceForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`. Specify the Slack workspace that you want to
    # use for your organization.
    member team_id : ::String, "teamId", required: true

    define_shape_methods
  end

  class RegisterSlackWorkspaceForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId"

    # The name of the Slack workspace.
    member team_name : ::String, "teamName"

    # Whether the Amazon Web Services account is a management or member
    # account that's part of an organization in Organizations.
    member account_type : (AWS::SupportApp::AccountType | ::String), "accountType", converter: AWS::SupportApp::Converters::AccountType

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource is missing or doesn't exist, such as an account
  # alias, Slack channel configuration, or Slack workspace configuration.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your Service Quotas request exceeds the quota for the service. For
  # example, your Service Quotas request to Amazon Web Services Support App
  # might exceed the maximum number of workspaces or channels per account,
  # or the maximum number of accounts per Slack channel.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The configuration for a Slack channel that you added for your Amazon Web
  # Services account.
  class SlackChannelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId", required: true

    # **Required.**
    # The channel ID in Slack. This ID identifies a channel within a Slack
    # workspace.
    member channel_id : ::String, "channelId", required: true

    # The name of the Slack channel that you configured with the Amazon Web
    # Services Support App for your Amazon Web Services account.
    member channel_name : ::String, "channelName"

    # Whether you want to get notified when a support case is created or
    # reopened.
    member notify_on_create_or_reopen_case : ::Bool, "notifyOnCreateOrReopenCase"

    # Whether you want to get notified when a support case has a new
    # correspondence.
    member notify_on_add_correspondence_to_case : ::Bool, "notifyOnAddCorrespondenceToCase"

    # Whether you want to get notified when a support case is resolved.
    member notify_on_resolve_case : ::Bool, "notifyOnResolveCase"

    # The case severity for a support case that you want to receive
    # notifications.
    member notify_on_case_severity : (AWS::SupportApp::NotificationSeverityLevel | ::String), "notifyOnCaseSeverity", converter: AWS::SupportApp::Converters::NotificationSeverityLevel

    # The Amazon Resource Name (ARN) of an IAM role that you want to use to
    # perform operations on Amazon Web Services. For more information, see
    # [Managing access to the Amazon Web Services Support
    # App](https://docs.aws.amazon.com/awssupport/latest/user/support-app-permissions.html)
    # in the *Amazon Web Services Support User Guide*.
    member channel_role_arn : ::String, "channelRoleArn"

    define_shape_methods
  end

  # The configuration for a Slack workspace that you added to an Amazon Web
  # Services account.
  class SlackWorkspaceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId", required: true

    # The name of the Slack workspace.
    member team_name : ::String, "teamName"

    # Whether to allow member accounts to authorize Slack workspaces. Member
    # accounts must be part of an organization in Organizations.
    member allow_organization_member_account : ::Bool, "allowOrganizationMemberAccount"

    define_shape_methods
  end

  class UpdateSlackChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId", required: true

    # **Required.**
    # The channel ID in Slack. This ID identifies a channel within a Slack
    # workspace.
    member channel_id : ::String, "channelId", required: true

    # The Slack channel name that you want to update.
    member channel_name : ::String, "channelName"

    # Whether you want to get notified when a support case is created or
    # reopened.
    member notify_on_create_or_reopen_case : ::Bool, "notifyOnCreateOrReopenCase"

    # Whether you want to get notified when a support case has a new
    # correspondence.
    member notify_on_add_correspondence_to_case : ::Bool, "notifyOnAddCorrespondenceToCase"

    # Whether you want to get notified when a support case is resolved.
    member notify_on_resolve_case : ::Bool, "notifyOnResolveCase"

    # The case severity for a support case that you want to receive
    # notifications.
    #
    # If you specify `high` or `all`, at least one of the following
    # parameters must be `true`:
    #
    # - `notifyOnAddCorrespondenceToCase`
    # - `notifyOnCreateOrReopenCase`
    # - `notifyOnResolveCase`
    #
    # If you specify `none`, any of the following parameters that you
    # specify in your request must be `false`:
    #
    # - `notifyOnAddCorrespondenceToCase`
    # - `notifyOnCreateOrReopenCase`
    # - `notifyOnResolveCase`
    #
    # **Note:**
    #
    # If you don't specify these parameters in your request, the Amazon Web
    # Services Support App uses the current values by default.
    member notify_on_case_severity : (AWS::SupportApp::NotificationSeverityLevel | ::String), "notifyOnCaseSeverity", converter: AWS::SupportApp::Converters::NotificationSeverityLevel

    # The Amazon Resource Name (ARN) of an IAM role that you want to use to
    # perform operations on Amazon Web Services. For more information, see
    # [Managing access to the Amazon Web Services Support
    # App](https://docs.aws.amazon.com/awssupport/latest/user/support-app-permissions.html)
    # in the *Amazon Web Services Support User Guide*.
    member channel_role_arn : ::String, "channelRoleArn"

    define_shape_methods
  end

  class UpdateSlackChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The team ID in Slack. This ID uniquely identifies a Slack workspace,
    # such as `T012ABCDEFG`.
    member team_id : ::String, "teamId"

    # The channel ID in Slack. This ID identifies a channel within a Slack
    # workspace.
    member channel_id : ::String, "channelId"

    # The name of the Slack channel that you configure for the Amazon Web
    # Services Support App.
    member channel_name : ::String, "channelName"

    # Whether you want to get notified when a support case is created or
    # reopened.
    member notify_on_create_or_reopen_case : ::Bool, "notifyOnCreateOrReopenCase"

    # Whether you want to get notified when a support case has a new
    # correspondence.
    member notify_on_add_correspondence_to_case : ::Bool, "notifyOnAddCorrespondenceToCase"

    # Whether you want to get notified when a support case is resolved.
    member notify_on_resolve_case : ::Bool, "notifyOnResolveCase"

    # The case severity for a support case that you want to receive
    # notifications.
    member notify_on_case_severity : (AWS::SupportApp::NotificationSeverityLevel | ::String), "notifyOnCaseSeverity", converter: AWS::SupportApp::Converters::NotificationSeverityLevel

    # The Amazon Resource Name (ARN) of an IAM role that you want to use to
    # perform operations on Amazon Web Services. For more information, see
    # [Managing access to the Amazon Web Services Support
    # App](https://docs.aws.amazon.com/awssupport/latest/user/support-app-permissions.html)
    # in the *Amazon Web Services Support User Guide*.
    member channel_role_arn : ::String, "channelRoleArn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request input doesn't meet the constraints that the Amazon Web
  # Services Support App specifies.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
