require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Chatbot
  # Preferences related to AWS Chatbot usage in the calling AWS account.
  class AccountPreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    # Turns on training data collection.
    #
    # This helps improve the AWS Chatbot experience by allowing AWS Chatbot
    # to store and use your customer information, such as AWS Chatbot
    # configurations, notifications, user inputs, AWS Chatbot generated
    # responses, and interaction data. This data helps us to continuously
    # improve and develop Artificial Intelligence (AI) technologies. Your
    # data is not shared with any third parties and is protected using
    # sophisticated controls to prevent unauthorized access and misuse. AWS
    # Chatbot does not store or use interactions in chat channels with
    # Amazon Q for training AI technologies for AWS Chatbot.
    member training_data_collection_enabled : ::Bool, "TrainingDataCollectionEnabled"

    define_shape_methods
  end

  class AssociateToConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource Amazon Resource Name (ARN) to link.
    member resource : ::String, "Resource", required: true

    # **Required.**
    # The channel configuration to associate with the resource.
    member chat_configuration : ::String, "ChatConfiguration", required: true

    define_shape_methods
  end

  class AssociateToConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A listing of an association with a channel configuration.
  class AssociationListing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource (for example, a custom
    # action).
    member resource : ::String, "Resource", required: true

    define_shape_methods
  end

  # An AWS Chatbot configuration for Amazon Chime.
  class ChimeWebhookConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the webhook. We recommend using the convention
    # `RoomName/WebhookName`.
    #
    # For more information, see [Tutorial: Get started with Amazon
    # Chime](https://docs.aws.amazon.com/chatbot/latest/adminguide/chime-setup.html)
    # in the *AWS Chatbot Administrator Guide*.
    member webhook_description : ::String, "WebhookDescription", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ChimeWebhookConfiguration.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the SNS topics that deliver
    # notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns", required: true

    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName"

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    # Either `ENABLED` or `DISABLED`. The resource returns `DISABLED` if the
    # organization's AWS Chatbot policy has explicitly denied that
    # configuration. 	 For example, if Amazon Chime is disabled.
    member state : ::String, "State"

    # Provided if State is `DISABLED`. Provides context as to why the
    # resource is disabled.
    member state_reason : ::String, "StateReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " webhook_description="
      io << "[REDACTED]"
      io << ", chat_configuration_arn="
      @chat_configuration_arn.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ">"
    end
  end

  # A Microsoft Teams team that is authorized with AWS Chatbot.
  class ConfiguredTeam
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Microsoft Teams tenant.
    member tenant_id : ::String, "TenantId", required: true

    # **Required.**
    # The ID of the Microsoft Teams authorized with AWS Chatbot.
    #
    # To get the team ID, you must perform the initial authorization flow
    # with Microsoft Teams in the AWS Chatbot console. Then you can copy and
    # paste the team ID from the console. For more information, see [Step 1:
    # Configure a Microsoft Teams
    # client](https://docs.aws.amazon.com/chatbot/latest/adminguide/teams-setup.html#teams-client-setup)
    # in the *AWS Chatbot Administrator Guide*.
    member team_id : ::String, "TeamId", required: true

    # The name of the Microsoft Teams Team.
    member team_name : ::String, "TeamName"

    # Either `ENABLED` or `DISABLED`. The resource returns `DISABLED` if the
    # organization's AWS Chatbot policy has explicitly denied that
    # configuration. 	 For example, if Amazon Chime is disabled.
    member state : ::String, "State"

    # Provided if State is `DISABLED`. Provides context as to why the
    # resource is disabled.
    member state_reason : ::String, "StateReason"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was an issue processing your request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  struct CreateChimeWebhookConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class CreateChimeWebhookConfigurationException < ServiceError
    json_error CreateChimeWebhookConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class CreateChimeWebhookConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A description of the webhook. We recommend using the convention
    # `RoomName/WebhookName`.
    #
    # For more information, see [Tutorial: Get started with Amazon
    # Chime](https://docs.aws.amazon.com/chatbot/latest/adminguide/chime-setup.html)
    # in the *AWS Chatbot Administrator Guide*.
    member webhook_description : ::String, "WebhookDescription", required: true

    # **Required.**
    # The URL for the Amazon Chime webhook.
    member webhook_url : ::String, "WebhookUrl", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the SNS topics that deliver
    # notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns", required: true

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName", required: true

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " webhook_description="
      io << "[REDACTED]"
      io << ", webhook_url="
      io << "[REDACTED]"
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateChimeWebhookConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Chime webhook configuration.
    member webhook_configuration : AWS::Chatbot::ChimeWebhookConfiguration, "WebhookConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " webhook_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCustomActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The definition of the command to run when invoked as an alias or as an
    # action button.
    member definition : AWS::Chatbot::CustomActionDefinition, "Definition", required: true

    # The name used to invoke this action in a chat channel. For example,
    # `@aws run my-alias`.
    member alias_name : ::String, "AliasName"

    # Defines when this custom action button should be attached to a
    # notification.
    member attachments : ::Array(AWS::Chatbot::CustomActionAttachment), "Attachments"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the SDK.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the custom action. This name is included in the Amazon
    # Resource Name (ARN).
    member action_name : ::String, "ActionName", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully defined ARN of the custom action.
    member custom_action_arn : ::String, "CustomActionArn", required: true

    define_shape_methods
  end

  struct CreateSlackChannelConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class CreateSlackChannelConfigurationException < ServiceError
    json_error CreateSlackChannelConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class CreateSlackChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Slack workspace authorized with AWS Chatbot.
    member slack_team_id : ::String, "SlackTeamId", required: true

    # **Required.**
    # The ID of the Slack channel.
    #
    # To get this ID, open Slack, right click on the channel name in the
    # left pane, then choose Copy Link. The channel ID is the 9-character
    # string at the end of the URL. For example, ABCBBLZZZ.
    member slack_channel_id : ::String, "SlackChannelId", required: true

    # The name of the Slack channel.
    member slack_channel_name : ::String, "SlackChannelName"

    # The Amazon Resource Names (ARNs) of the SNS topics that deliver
    # notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns"

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName", required: true

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # The list of IAM policy ARNs that are applied as channel guardrails.
    # The AWS managed `AdministratorAccess` policy is applied by default if
    # this is not set.
    member guardrail_policy_arns : ::Array(::String), "GuardrailPolicyArns"

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " slack_team_id="
      @slack_team_id.inspect(io)
      io << ", slack_channel_id="
      @slack_channel_id.inspect(io)
      io << ", slack_channel_name="
      io << "[REDACTED]"
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", guardrail_policy_arns="
      @guardrail_policy_arns.inspect(io)
      io << ", user_authorization_required="
      @user_authorization_required.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateSlackChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for a Slack channel configured with AWS Chatbot.
    member channel_configuration : AWS::Chatbot::SlackChannelConfiguration, "ChannelConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct CreateTeamsChannelConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class CreateTeamsChannelConfigurationException < ServiceError
    json_error CreateTeamsChannelConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class CreateTeamsChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Microsoft Teams channel.
    member channel_id : ::String, "ChannelId", required: true

    # The name of the Microsoft Teams channel.
    member channel_name : ::String, "ChannelName"

    # **Required.**
    # The ID of the Microsoft Teams authorized with AWS Chatbot.
    #
    # To get the team ID, you must perform the initial authorization flow
    # with Microsoft Teams in the AWS Chatbot console. Then you can copy and
    # paste the team ID from the console. For more information, see [Step 1:
    # Configure a Microsoft Teams
    # client](https://docs.aws.amazon.com/chatbot/latest/adminguide/teams-setup.html#teams-client-setup)
    # in the *AWS Chatbot Administrator Guide*.
    member team_id : ::String, "TeamId", required: true

    # The name of the Microsoft Teams Team.
    member team_name : ::String, "TeamName"

    # **Required.**
    # The ID of the Microsoft Teams tenant.
    member tenant_id : ::String, "TenantId", required: true

    # The Amazon Resource Names (ARNs) of the SNS topics that deliver
    # notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns"

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName", required: true

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # The list of IAM policy ARNs that are applied as channel guardrails.
    # The AWS managed `AdministratorAccess` policy is applied by default if
    # this is not set.
    member guardrail_policy_arns : ::Array(::String), "GuardrailPolicyArns"

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_id="
      @channel_id.inspect(io)
      io << ", channel_name="
      io << "[REDACTED]"
      io << ", team_id="
      @team_id.inspect(io)
      io << ", team_name="
      io << "[REDACTED]"
      io << ", tenant_id="
      @tenant_id.inspect(io)
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", guardrail_policy_arns="
      @guardrail_policy_arns.inspect(io)
      io << ", user_authorization_required="
      @user_authorization_required.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateTeamsChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for a Microsoft Teams channel configured with AWS
    # Chatbot.
    member channel_configuration : AWS::Chatbot::TeamsChannelConfiguration, "ChannelConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a parameterized command that can be invoked as an alias or as
  # a notification button in the chat client.
  class CustomAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully defined Amazon Resource Name (ARN) of the custom action.
    member custom_action_arn : ::String, "CustomActionArn", required: true

    # **Required.**
    # The definition of the command to run when invoked an alias or as an
    # action button.
    member definition : AWS::Chatbot::CustomActionDefinition, "Definition", required: true

    # The name used to invoke this action in the chat channel. For example,
    # `@aws run my-alias`.
    member alias_name : ::String, "AliasName"

    # Defines when this custom action button should be attached to a
    # notification.
    member attachments : ::Array(AWS::Chatbot::CustomActionAttachment), "Attachments"

    # The name of the custom action that is included in the ARN.
    member action_name : ::String, "ActionName"

    define_shape_methods
  end

  # Defines when a custom action button should be attached to a
  # notification.
  class CustomActionAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of notification that the custom action should be attached to.
    member notification_type : ::String, "NotificationType"

    # The text of the button that appears on the notification.
    member button_text : ::String, "ButtonText"

    # The criteria for when a button should be shown based on values in the
    # notification.
    member criteria : ::Array(AWS::Chatbot::CustomActionAttachmentCriteria), "Criteria"

    # The variables to extract from the notification.
    member variables : ::Hash(::String, ::String), "Variables"

    define_shape_methods
  end

  # A criteria for when a button should be shown based on values in the
  # notification
  class CustomActionAttachmentCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operation to perform on the named variable.
    member operator : (AWS::Chatbot::CustomActionAttachmentCriteriaOperator | ::String), "Operator", converter: AWS::Chatbot::Converters::CustomActionAttachmentCriteriaOperator, required: true

    # **Required.**
    # The name of the variable to operate on.
    member variable_name : ::String, "VariableName", required: true

    # A value that is compared with the actual value of the variable based
    # on the behavior of the operator.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Chatbot::CustomActionAttachmentCriteriaOperator, CustomActionAttachmentCriteriaOperator,
    {HasValue, "HAS_VALUE", ""},
    {Equals, "EQUALS", ""},
  )

  # The definition of the command to run when invoked as an alias or as an
  # action button.
  class CustomActionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The command string to run which may include variables by prefixing
    # with a dollar sign ($).
    member command_text : ::String, "CommandText", required: true

    define_shape_methods
  end

  struct DeleteChimeWebhookConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DeleteChimeWebhookConfigurationException < ServiceError
    json_error DeleteChimeWebhookConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteChimeWebhookConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the ChimeWebhookConfiguration to
    # delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteChimeWebhookConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCustomActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fully defined ARN of the custom action.
    member custom_action_arn : ::String, "CustomActionArn", required: true

    define_shape_methods
  end

  class DeleteCustomActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DeleteMicrosoftTeamsUserIdentityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DeleteMicrosoftTeamsUserIdentityException < ServiceError
    json_error DeleteMicrosoftTeamsUserIdentityExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteMicrosoftTeamsUserIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the MicrosoftTeamsChannelConfiguration associated with the
    # user identity to delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # The Microsoft Teams user ID.
    member user_id : ::String, "UserId", required: true

    define_shape_methods
  end

  class DeleteMicrosoftTeamsUserIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DeleteSlackChannelConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DeleteSlackChannelConfigurationException < ServiceError
    json_error DeleteSlackChannelConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteSlackChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the SlackChannelConfiguration to
    # delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteSlackChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DeleteSlackUserIdentityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DeleteSlackUserIdentityException < ServiceError
    json_error DeleteSlackUserIdentityExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteSlackUserIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the SlackChannelConfiguration associated with the user
    # identity to delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # The ID of the Slack workspace authorized with AWS Chatbot.
    member slack_team_id : ::String, "SlackTeamId", required: true

    # **Required.**
    # The ID of the user in Slack
    member slack_user_id : ::String, "SlackUserId", required: true

    define_shape_methods
  end

  class DeleteSlackUserIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DeleteSlackWorkspaceAuthorizationFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an issue deleting your Slack workspace.
  class DeleteSlackWorkspaceAuthorizationFault < ServiceError
    json_error DeleteSlackWorkspaceAuthorizationFaultPayload, message: message, message_key: "Message"
  end

  class DeleteSlackWorkspaceAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Slack workspace authorized with AWS Chatbot.
    member slack_team_id : ::String, "SlackTeamId", required: true

    define_shape_methods
  end

  class DeleteSlackWorkspaceAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DeleteTeamsChannelConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DeleteTeamsChannelConfigurationException < ServiceError
    json_error DeleteTeamsChannelConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteTeamsChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # MicrosoftTeamsChannelConfiguration associated with the user identity
    # to delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteTeamsChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DeleteTeamsConfiguredTeamExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DeleteTeamsConfiguredTeamException < ServiceError
    json_error DeleteTeamsConfiguredTeamExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteTeamsConfiguredTeamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Microsoft Teams team authorized with AWS Chatbot.
    #
    # To get the team ID, you must perform the initial authorization flow
    # with Microsoft Teams in the AWS Chatbot console. Then you can copy and
    # paste the team ID from the console. For more information, see [Step 1:
    # Configure a Microsoft Teams
    # client](https://docs.aws.amazon.com/chatbot/latest/adminguide/teams-setup.html#teams-client-setup)
    # in the *AWS Chatbot Administrator Guide*.
    member team_id : ::String, "TeamId", required: true

    define_shape_methods
  end

  class DeleteTeamsConfiguredTeamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DescribeChimeWebhookConfigurationsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DescribeChimeWebhookConfigurationsException < ServiceError
    json_error DescribeChimeWebhookConfigurationsExceptionPayload, message: message, message_key: "Message"
  end

  class DescribeChimeWebhookConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # An optional Amazon Resource Name (ARN) of a ChimeWebhookConfiguration
    # to describe.
    member chat_configuration_arn : ::String, "ChatConfigurationArn"

    define_shape_methods
  end

  class DescribeChimeWebhookConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # A list of Amazon Chime webhooks associated with the account.
    member webhook_configurations : ::Array(AWS::Chatbot::ChimeWebhookConfiguration), "WebhookConfigurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", webhook_configurations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct DescribeSlackChannelConfigurationsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DescribeSlackChannelConfigurationsException < ServiceError
    json_error DescribeSlackChannelConfigurationsExceptionPayload, message: message, message_key: "Message"
  end

  class DescribeSlackChannelConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # An optional Amazon Resource Name (ARN) of a SlackChannelConfiguration
    # to describe.
    member chat_configuration_arn : ::String, "ChatConfigurationArn"

    define_shape_methods
  end

  class DescribeSlackChannelConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # A list of Slack channel configurations.
    member slack_channel_configurations : ::Array(AWS::Chatbot::SlackChannelConfiguration), "SlackChannelConfigurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", slack_channel_configurations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct DescribeSlackUserIdentitiesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DescribeSlackUserIdentitiesException < ServiceError
    json_error DescribeSlackUserIdentitiesExceptionPayload, message: message, message_key: "Message"
  end

  class DescribeSlackUserIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the SlackChannelConfiguration
    # associated with the user identities to describe.
    member chat_configuration_arn : ::String, "ChatConfigurationArn"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeSlackUserIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Slack User Identities.
    member slack_user_identities : ::Array(AWS::Chatbot::SlackUserIdentity), "SlackUserIdentities"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct DescribeSlackWorkspacesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class DescribeSlackWorkspacesException < ServiceError
    json_error DescribeSlackWorkspacesExceptionPayload, message: message, message_key: "Message"
  end

  class DescribeSlackWorkspacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSlackWorkspacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Slack workspaces registered with AWS Chatbot.
    member slack_workspaces : ::Array(AWS::Chatbot::SlackWorkspace), "SlackWorkspaces"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DisassociateFromConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource (for example, a custom action) Amazon Resource Name (ARN)
    # to unlink.
    member resource : ::String, "Resource", required: true

    # **Required.**
    # The channel configuration the resource is being disassociated from.
    member chat_configuration : ::String, "ChatConfiguration", required: true

    define_shape_methods
  end

  class DisassociateFromConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct GetAccountPreferencesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class GetAccountPreferencesException < ServiceError
    json_error GetAccountPreferencesExceptionPayload, message: message, message_key: "Message"
  end

  class GetAccountPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The preferences related to AWS Chatbot usage in the calling AWS
    # account.
    member account_preferences : AWS::Chatbot::AccountPreferences, "AccountPreferences"

    define_shape_methods
  end

  class GetCustomActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Returns the fully defined Amazon Resource Name (ARN) of the custom
    # action.
    member custom_action_arn : ::String, "CustomActionArn", required: true

    define_shape_methods
  end

  class GetCustomActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the custom action.
    member custom_action : AWS::Chatbot::CustomAction, "CustomAction"

    define_shape_methods
  end

  struct GetTeamsChannelConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class GetTeamsChannelConfigurationException < ServiceError
    json_error GetTeamsChannelConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class GetTeamsChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # MicrosoftTeamsChannelConfiguration to retrieve.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    define_shape_methods
  end

  class GetTeamsChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for a Microsoft Teams channel configured with AWS
    # Chatbot.
    member channel_configuration : AWS::Chatbot::TeamsChannelConfiguration, "ChannelConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServiceErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Unexpected error during processing of request.
  class InternalServiceError < ServiceError
    json_error InternalServiceErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request input doesn't meet the constraints required by AWS Chatbot.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request input doesn't meet the constraints required by AWS Chatbot.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded a service limit for AWS Chatbot.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The channel configuration to list associations for.
    member chat_configuration : ::String, "ChatConfiguration", required: true

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resources associated with this channel configuration.
    member associations : ::Array(AWS::Chatbot::AssociationListing), "Associations", required: true

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of custom actions.
    member custom_actions : ::Array(::String), "CustomActions", required: true

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ListMicrosoftTeamsConfiguredTeamsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class ListMicrosoftTeamsConfiguredTeamsException < ServiceError
    json_error ListMicrosoftTeamsConfiguredTeamsExceptionPayload, message: message, message_key: "Message"
  end

  class ListMicrosoftTeamsConfiguredTeamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMicrosoftTeamsConfiguredTeamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of teams in Microsoft Teams that are configured with AWS
    # Chatbot.
    member configured_teams : ::Array(AWS::Chatbot::ConfiguredTeam), "ConfiguredTeams"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ListMicrosoftTeamsUserIdentitiesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class ListMicrosoftTeamsUserIdentitiesException < ServiceError
    json_error ListMicrosoftTeamsUserIdentitiesExceptionPayload, message: message, message_key: "Message"
  end

  class ListMicrosoftTeamsUserIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the
    # MicrosoftTeamsChannelConfiguration associated with the user identities
    # to list.
    member chat_configuration_arn : ::String, "ChatConfigurationArn"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMicrosoftTeamsUserIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # User level permissions associated to a channel configuration.
    member teams_user_identities : ::Array(AWS::Chatbot::TeamsUserIdentity), "TeamsUserIdentities"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to list tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Key-value pairs that are assigned to a resource, usually for the
    # purpose of grouping and searching for items. Tags are metadata that
    # you define.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    define_shape_methods
  end

  struct ListTeamsChannelConfigurationsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class ListTeamsChannelConfigurationsException < ServiceError
    json_error ListTeamsChannelConfigurationsExceptionPayload, message: message, message_key: "Message"
  end

  class ListTeamsChannelConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to include in the response. If more
    # results exist than the specified MaxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "MaxResults"

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # The ID of the Microsoft Teams authorized with AWS Chatbot.
    #
    # To get the team ID, you must perform the initial authorization flow
    # with Microsoft Teams in the AWS Chatbot console. Then you can copy and
    # paste the team ID from the console. For more information, see [Step 1:
    # Configure a Microsoft Teams
    # client](https://docs.aws.amazon.com/chatbot/latest/adminguide/teams-setup.html#teams-client-setup)
    # in the *AWS Chatbot Administrator Guide*.
    member team_id : ::String, "TeamId"

    define_shape_methods
  end

  class ListTeamsChannelConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional token returned from a prior request. Use this token for
    # pagination of results from this action. If this parameter is
    # specified, the response includes only results beyond the token, up to
    # the value specified by MaxResults.
    member next_token : ::String, "NextToken"

    # A list of AWS Chatbot channel configurations for Microsoft Teams.
    member team_channel_configurations : ::Array(AWS::Chatbot::TeamsChannelConfiguration), "TeamChannelConfigurations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", team_channel_configurations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We were unable to find the resource for your request
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # An AWS Chatbot configuration for Slack.
  class SlackChannelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the Slack workspace.
    member slack_team_name : ::String, "SlackTeamName", required: true

    # **Required.**
    # The ID of the Slack workspace authorized with Amazon Chime.
    member slack_team_id : ::String, "SlackTeamId", required: true

    # **Required.**
    # The ID of the Slack channel.
    #
    # To get this ID, open Slack, right click on the channel name in the
    # left pane, then choose Copy Link. The channel ID is the 9-character
    # string at the end of the URL. For example, ABCBBLZZZ.
    member slack_channel_id : ::String, "SlackChannelId", required: true

    # **Required.**
    # The name of the Slack channel.
    member slack_channel_name : ::String, "SlackChannelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the SlackChannelConfiguration.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The ARNs of the SNS topics that deliver notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns", required: true

    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName"

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # The list of IAM policy ARNs that are applied as channel guardrails.
    # The AWS managed `AdministratorAccess` policy is applied by default if
    # this is not set.
    member guardrail_policy_arns : ::Array(::String), "GuardrailPolicyArns"

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    # Either `ENABLED` or `DISABLED`. The resource returns `DISABLED` if the
    # organization's AWS Chatbot policy has explicitly denied that
    # configuration. 	 For example, if Amazon Chime is disabled.
    member state : ::String, "State"

    # Provided if State is `DISABLED`. Provides context as to why the
    # resource is disabled.
    member state_reason : ::String, "StateReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " slack_team_name="
      @slack_team_name.inspect(io)
      io << ", slack_team_id="
      @slack_team_id.inspect(io)
      io << ", slack_channel_id="
      @slack_channel_id.inspect(io)
      io << ", slack_channel_name="
      io << "[REDACTED]"
      io << ", chat_configuration_arn="
      @chat_configuration_arn.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", guardrail_policy_arns="
      @guardrail_policy_arns.inspect(io)
      io << ", user_authorization_required="
      @user_authorization_required.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ">"
    end
  end

  # Identifes a user level permission for a channel configuration.
  class SlackUserIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the SlackChannelConfiguration
    # associated with the user identity to delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # The ID of the Slack workspace authorized with AWS Chatbot.
    member slack_team_id : ::String, "SlackTeamId", required: true

    # **Required.**
    # The ID of the user in Slack
    member slack_user_id : ::String, "SlackUserId", required: true

    # The AWS user identity ARN used to associate a Slack user ID with an
    # IAM Role.
    member aws_user_identity : ::String, "AwsUserIdentity"

    define_shape_methods
  end

  # A Slack workspace.
  class SlackWorkspace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Slack workspace authorized with AWS Chatbot.
    member slack_team_id : ::String, "SlackTeamId", required: true

    # **Required.**
    # The name of the Slack workspace.
    member slack_team_name : ::String, "SlackTeamName", required: true

    # Either `ENABLED` or `DISABLED`. The resource returns `DISABLED` if the
    # organization's AWS Chatbot policy has explicitly denied that
    # configuration. 	 For example, if Amazon Chime is disabled.
    member state : ::String, "State"

    # Provided if State is `DISABLED`. Provides context as to why the
    # resource is disabled.
    member state_reason : ::String, "StateReason"

    define_shape_methods
  end

  # A key-value pair. A tag consists of a tag key and a tag value. Tag keys
  # and tag values are both required, but tag values can be empty (null)
  # strings.
  #
  # **Important:**
  #
  # Do not include confidential or sensitive information in this field.
  #
  # For more information, see [User-Defined Tag
  # Restrictions](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/allocation-tag-restrictions.html)
  # in the *AWS Billing and Cost Management User Guide*.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the tag.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # The value of the tag.
    member tag_value : ::String, "TagValue", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the configuration.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tags to apply to the configuration.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An AWS Chatbot configuration for Microsoft Teams.
  class TeamsChannelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Microsoft Teams channel.
    member channel_id : ::String, "ChannelId", required: true

    # **Required.**
    # The ID of the Microsoft Teams authorized with AWS Chatbot.
    #
    # To get the team ID, you must perform the initial authorization flow
    # with Microsoft Teams in the AWS Chatbot console. Then you can copy and
    # paste the team ID from the console. For more information, see [Step 1:
    # Configure a Microsoft Teams
    # client](https://docs.aws.amazon.com/chatbot/latest/adminguide/teams-setup.html#teams-client-setup)
    # in the *AWS Chatbot Administrator Guide*.
    member team_id : ::String, "TeamId", required: true

    # **Required.**
    # The ID of the Microsoft Teams tenant.
    member tenant_id : ::String, "TenantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # MicrosoftTeamsChannelConfiguration associated with the user identity
    # to delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the SNS topics that deliver
    # notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns", required: true

    # The name of the Microsoft Teams channel.
    member channel_name : ::String, "ChannelName"

    # The name of the Microsoft Teams Team.
    member team_name : ::String, "TeamName"

    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName"

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # The list of IAM policy ARNs that are applied as channel guardrails.
    # The AWS managed `AdministratorAccess` policy is applied by default if
    # this is not set.
    member guardrail_policy_arns : ::Array(::String), "GuardrailPolicyArns"

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(AWS::Chatbot::Tag), "Tags"

    # Either `ENABLED` or `DISABLED`. The resource returns `DISABLED` if the
    # organization's AWS Chatbot policy has explicitly denied that
    # configuration. 	 For example, if Amazon Chime is disabled.
    member state : ::String, "State"

    # Provided if State is `DISABLED`. Provides context as to why the
    # resource is disabled.
    member state_reason : ::String, "StateReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_id="
      @channel_id.inspect(io)
      io << ", team_id="
      @team_id.inspect(io)
      io << ", tenant_id="
      @tenant_id.inspect(io)
      io << ", chat_configuration_arn="
      @chat_configuration_arn.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", channel_name="
      io << "[REDACTED]"
      io << ", team_name="
      io << "[REDACTED]"
      io << ", configuration_name="
      @configuration_name.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", guardrail_policy_arns="
      @guardrail_policy_arns.inspect(io)
      io << ", user_authorization_required="
      @user_authorization_required.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ">"
    end
  end

  # Identifes a user level permission for a channel configuration.
  class TeamsUserIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # MicrosoftTeamsChannelConfiguration associated with the user identity
    # to delete.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # The ID of the Microsoft Teams authorized with AWS Chatbot.
    #
    # To get the team ID, you must perform the initial authorization flow
    # with Microsoft Teams in the AWS Chatbot console. Then you can copy and
    # paste the team ID from the console. For more information, see [Step 1:
    # Configure a Microsoft Teams
    # client](https://docs.aws.amazon.com/chatbot/latest/adminguide/teams-setup.html#teams-client-setup)
    # in the *AWS Chatbot Administrator Guide*.
    member team_id : ::String, "TeamId", required: true

    # The Microsoft Teams user ID.
    member user_id : ::String, "UserId"

    # The AWS user identity ARN used to associate a Microsoft Teams user
    # Identity with an IAM Role.
    member aws_user_identity : ::String, "AwsUserIdentity"

    # The ID of the Microsoft Teams channel.
    member teams_channel_id : ::String, "TeamsChannelId"

    # The ID of the Microsoft Teams tenant.
    member teams_tenant_id : ::String, "TeamsTenantId"

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The supplied list of tags contains too many tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because it doesn't have valid credentials for
  # the target resource.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the resource that will have the tag removed. An Amazon
    # Resource Name (ARN) is an identifier for a specific AWS resource, such
    # as a server, user, or role.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # TagKeys are key-value pairs assigned to ARNs that can be used to group
    # and search for resources by type. This metadata can be attached to
    # resources for any purpose.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct UpdateAccountPreferencesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class UpdateAccountPreferencesException < ServiceError
    json_error UpdateAccountPreferencesExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateAccountPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    # Turns on training data collection.
    #
    # This helps improve the AWS Chatbot experience by allowing AWS Chatbot
    # to store and use your customer information, such as AWS Chatbot
    # configurations, notifications, user inputs, AWS Chatbot generated
    # responses, and interaction data. This data helps us to continuously
    # improve and develop Artificial Intelligence (AI) technologies. Your
    # data is not shared with any third parties and is protected using
    # sophisticated controls to prevent unauthorized access and misuse. AWS
    # Chatbot does not store or use interactions in chat channels with
    # Amazon Q for training AI technologies for AWS Chatbot.
    member training_data_collection_enabled : ::Bool, "TrainingDataCollectionEnabled"

    define_shape_methods
  end

  class UpdateAccountPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Preferences related to AWS Chatbot usage in the calling AWS account.
    member account_preferences : AWS::Chatbot::AccountPreferences, "AccountPreferences"

    define_shape_methods
  end

  struct UpdateChimeWebhookConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class UpdateChimeWebhookConfigurationException < ServiceError
    json_error UpdateChimeWebhookConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateChimeWebhookConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the ChimeWebhookConfiguration to
    # update.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # A description of the webhook. We recommend using the convention
    # `RoomName/WebhookName`.
    #
    # For more information, see [Tutorial: Get started with Amazon
    # Chime](https://docs.aws.amazon.com/chatbot/latest/adminguide/chime-setup.html)
    # in the *AWS Chatbot Administrator Guide*.
    member webhook_description : ::String, "WebhookDescription"

    # The URL for the Amazon Chime webhook.
    member webhook_url : ::String, "WebhookUrl"

    # The ARNs of the SNS topics that deliver notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns"

    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " chat_configuration_arn="
      @chat_configuration_arn.inspect(io)
      io << ", webhook_description="
      io << "[REDACTED]"
      io << ", webhook_url="
      io << "[REDACTED]"
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ">"
    end
  end

  class UpdateChimeWebhookConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A Amazon Chime webhook configuration.
    member webhook_configuration : AWS::Chatbot::ChimeWebhookConfiguration, "WebhookConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " webhook_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCustomActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fully defined Amazon Resource Name (ARN) of the custom action.
    member custom_action_arn : ::String, "CustomActionArn", required: true

    # **Required.**
    # The definition of the command to run when invoked as an alias or as an
    # action button.
    member definition : AWS::Chatbot::CustomActionDefinition, "Definition", required: true

    # The name used to invoke this action in the chat channel. For example,
    # `@aws run my-alias`.
    member alias_name : ::String, "AliasName"

    # Defines when this custom action button should be attached to a
    # notification.
    member attachments : ::Array(AWS::Chatbot::CustomActionAttachment), "Attachments"

    define_shape_methods
  end

  class UpdateCustomActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully defined ARN of the custom action.
    member custom_action_arn : ::String, "CustomActionArn", required: true

    define_shape_methods
  end

  struct UpdateSlackChannelConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class UpdateSlackChannelConfigurationException < ServiceError
    json_error UpdateSlackChannelConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateSlackChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the SlackChannelConfiguration to
    # update.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # The ID of the Slack channel.
    #
    # To get this ID, open Slack, right click on the channel name in the
    # left pane, then choose Copy Link. The channel ID is the 9-character
    # string at the end of the URL. For example, ABCBBLZZZ.
    member slack_channel_id : ::String, "SlackChannelId", required: true

    # The name of the Slack channel.
    member slack_channel_name : ::String, "SlackChannelName"

    # The Amazon Resource Names (ARNs) of the SNS topics that deliver
    # notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns"

    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # The list of IAM policy ARNs that are applied as channel guardrails.
    # The AWS managed `AdministratorAccess` policy is applied by default if
    # this is not set.
    member guardrail_policy_arns : ::Array(::String), "GuardrailPolicyArns"

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " chat_configuration_arn="
      @chat_configuration_arn.inspect(io)
      io << ", slack_channel_id="
      @slack_channel_id.inspect(io)
      io << ", slack_channel_name="
      io << "[REDACTED]"
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", guardrail_policy_arns="
      @guardrail_policy_arns.inspect(io)
      io << ", user_authorization_required="
      @user_authorization_required.inspect(io)
      io << ">"
    end
  end

  class UpdateSlackChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for a Slack channel configured with AWS Chatbot.
    member channel_configuration : AWS::Chatbot::SlackChannelConfiguration, "ChannelConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct UpdateTeamsChannelConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can’t process your request right now because of a server issue. Try
  # again later.
  class UpdateTeamsChannelConfigurationException < ServiceError
    json_error UpdateTeamsChannelConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateTeamsChannelConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the TeamsChannelConfiguration to
    # update.
    member chat_configuration_arn : ::String, "ChatConfigurationArn", required: true

    # **Required.**
    # The ID of the Microsoft Teams channel.
    member channel_id : ::String, "ChannelId", required: true

    # The name of the Microsoft Teams channel.
    member channel_name : ::String, "ChannelName"

    # The Amazon Resource Names (ARNs) of the SNS topics that deliver
    # notifications to AWS Chatbot.
    member sns_topic_arns : ::Array(::String), "SnsTopicArns"

    # A user-defined role that AWS Chatbot assumes. This is not the
    # service-linked role.
    #
    # For more information, see [IAM policies for AWS
    # Chatbot](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-iam-policies.html)
    # in the *AWS Chatbot Administrator Guide*.
    member iam_role_arn : ::String, "IamRoleArn"

    # Logging levels include `ERROR`, `INFO`, or `NONE`.
    member logging_level : ::String, "LoggingLevel"

    # The list of IAM policy ARNs that are applied as channel guardrails.
    # The AWS managed `AdministratorAccess` policy is applied by default if
    # this is not set.
    member guardrail_policy_arns : ::Array(::String), "GuardrailPolicyArns"

    # Enables use of a user role requirement in your chat configuration.
    member user_authorization_required : ::Bool, "UserAuthorizationRequired"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " chat_configuration_arn="
      @chat_configuration_arn.inspect(io)
      io << ", channel_id="
      @channel_id.inspect(io)
      io << ", channel_name="
      io << "[REDACTED]"
      io << ", sns_topic_arns="
      @sns_topic_arns.inspect(io)
      io << ", iam_role_arn="
      @iam_role_arn.inspect(io)
      io << ", logging_level="
      @logging_level.inspect(io)
      io << ", guardrail_policy_arns="
      @guardrail_policy_arns.inspect(io)
      io << ", user_authorization_required="
      @user_authorization_required.inspect(io)
      io << ">"
    end
  end

  class UpdateTeamsChannelConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for a Microsoft Teams channel configured with AWS
    # Chatbot.
    member channel_configuration : AWS::Chatbot::TeamsChannelConfiguration, "ChannelConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
