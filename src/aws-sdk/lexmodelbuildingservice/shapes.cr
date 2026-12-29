require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LexModelBuildingService
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your IAM user or role does not have permission to call the Amazon Lex V2
  # APIs required to migrate your bot.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is not well formed. For example, a value is invalid or a
  # required field is missing. Check the field values, and try again.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about a bot alias.
  class BotAliasMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot alias.
    member name : ::String, "name"

    # A description of the bot alias.
    member description : ::String, "description"

    # The version of the Amazon Lex bot to which the alias points.
    member bot_version : ::String, "botVersion"

    # The name of the bot to which the alias points.
    member bot_name : ::String, "botName"

    # The date that the bot alias was updated. When you create a resource,
    # the creation date and last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the bot alias was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # Checksum of the bot alias.
    member checksum : ::String, "checksum"

    # Settings that determine how Amazon Lex uses conversation logs for the
    # alias.
    member conversation_logs : AWS::LexModelBuildingService::ConversationLogsResponse, "conversationLogs"

    define_shape_methods
  end

  # Represents an association between an Amazon Lex bot and an external
  # messaging platform.
  class BotChannelAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the association between the bot and the channel.
    member name : ::String, "name"

    # A text description of the association you are creating.
    member description : ::String, "description"

    # An alias pointing to the specific version of the Amazon Lex bot to
    # which this association is being made.
    member bot_alias : ::String, "botAlias"

    # The name of the Amazon Lex bot to which this association is being
    # made.
    #
    # **Note:**
    #
    # Currently, Amazon Lex supports associations with Facebook and Slack,
    # and Twilio.
    member bot_name : ::String, "botName"

    # The date that the association between the Amazon Lex bot and the
    # channel was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the type of association by indicating the type of channel
    # being established between the Amazon Lex bot and the external
    # messaging platform.
    member type_ : (AWS::LexModelBuildingService::ChannelType | ::String), "type", converter: AWS::LexModelBuildingService::Converters::ChannelType

    # Provides information necessary to communicate with the messaging
    # platform.
    member bot_configuration : ::Hash(::String, ::String), "botConfiguration"

    # The status of the bot channel.
    #
    # - `CREATED` - The channel has been created and is ready for use.
    # - `IN_PROGRESS` - Channel creation is in progress.
    # - `FAILED` - There was an error creating the channel. For information
    #   about the reason for the failure, see the `failureReason` field.
    member status : (AWS::LexModelBuildingService::ChannelStatus | ::String), "status", converter: AWS::LexModelBuildingService::Converters::ChannelStatus

    # If `status` is `FAILED`, Amazon Lex provides the reason that it failed
    # to create the association.
    member failure_reason : ::String, "failureReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", bot_alias="
      @bot_alias.inspect(io)
      io << ", bot_name="
      @bot_name.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", bot_configuration="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ">"
    end
  end

  # Provides information about a bot. .
  class BotMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot.
    member name : ::String, "name"

    # A description of the bot.
    member description : ::String, "description"

    # The status of the bot.
    member status : (AWS::LexModelBuildingService::Status | ::String), "status", converter: AWS::LexModelBuildingService::Converters::Status

    # The date that the bot was updated. When you create a bot, the creation
    # date and last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the bot was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the bot. For a new bot, the version is always
    # `$LATEST`.
    member version : ::String, "version"

    define_shape_methods
  end

  # Provides metadata for a built-in intent.
  class BuiltinIntentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the built-in intent. To find the signature for
    # an intent, see [Standard Built-in
    # Intents](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/standard-intents)
    # in the *Alexa Skills Kit*.
    member signature : ::String, "signature"

    # A list of identifiers for the locales that the intent supports.
    member supported_locales : ::Array((AWS::LexModelBuildingService::Locale | ::String)), "supportedLocales", converter: ::JSON::ArrayConverter(AWS::LexModelBuildingService::Converters::Locale)

    define_shape_methods
  end

  # Provides information about a slot used in a built-in intent.
  class BuiltinIntentSlot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the slots defined for the intent.
    member name : ::String, "name"

    define_shape_methods
  end

  # Provides information about a built in slot type.
  class BuiltinSlotTypeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the built-in slot type. To find the signature
    # for a slot type, see [Slot Type
    # Reference](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/slot-type-reference)
    # in the *Alexa Skills Kit*.
    member signature : ::String, "signature"

    # A list of target locales for the slot.
    member supported_locales : ::Array((AWS::LexModelBuildingService::Locale | ::String)), "supportedLocales", converter: ::JSON::ArrayConverter(AWS::LexModelBuildingService::Converters::Locale)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ChannelStatus, ChannelStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Created, "CREATED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ChannelType, ChannelType,
    {Facebook, "Facebook", ""},
    {Slack, "Slack", ""},
    {TwilioSms, "Twilio-Sms", ""},
    {Kik, "Kik", ""},
  )

  # Specifies a Lambda function that verifies requests to a bot or fulfills
  # the user's request to a bot..
  class CodeHook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function.
    member uri : ::String, "uri", required: true

    # **Required.**
    # The version of the request-response that you want Amazon Lex to use to
    # invoke your Lambda function. For more information, see using-lambda.
    member message_version : ::String, "messageVersion", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a conflict processing the request. Try your request again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ContentType, ContentType,
    {PlainText, "PlainText", ""},
    {Ssml, "SSML", ""},
    {CustomPayload, "CustomPayload", ""},
  )

  # Provides the settings needed for conversation logs.
  class ConversationLogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The settings for your conversation logs. You can log the conversation
    # text, conversation audio, or both.
    member log_settings : ::Array(AWS::LexModelBuildingService::LogSettingsRequest), "logSettings", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role with permission to write
    # to your CloudWatch Logs for text logs and your S3 bucket for audio
    # logs. If audio encryption is enabled, this role also provides access
    # permission for the AWS KMS key used for encrypting audio logs. For
    # more information, see [Creating an IAM Role and Policy for
    # Conversation
    # Logs](https://docs.aws.amazon.com/lex/latest/dg/conversation-logs-role-and-policy.html).
    member iam_role_arn : ::String, "iamRoleArn", required: true

    define_shape_methods
  end

  # Contains information about conversation log settings.
  class ConversationLogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The settings for your conversation logs. You can log text, audio, or
    # both.
    member log_settings : ::Array(AWS::LexModelBuildingService::LogSettingsResponse), "logSettings"

    # The Amazon Resource Name (ARN) of the IAM role used to write your logs
    # to CloudWatch Logs or an S3 bucket.
    member iam_role_arn : ::String, "iamRoleArn"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class CreateBotVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot that you want to create a new version of. The name
    # is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # Identifies a specific revision of the `$LATEST` version of the bot. If
    # you specify a checksum and the `$LATEST` version of the bot has a
    # different checksum, a `PreconditionFailedException` exception is
    # returned and Amazon Lex doesn't publish a new version. If you don't
    # specify a checksum, Amazon Lex publishes the `$LATEST` version.
    member checksum : ::String, "checksum"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class CreateBotVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot.
    member name : ::String, "name"

    # A description of the bot.
    member description : ::String, "description"

    # An array of `Intent` objects. For more information, see PutBot.
    member intents : ::Array(AWS::LexModelBuildingService::Intent), "intents"

    # The message that Amazon Lex uses when it doesn't understand the user's
    # request. For more information, see PutBot.
    member clarification_prompt : AWS::LexModelBuildingService::Prompt, "clarificationPrompt"

    # The message that Amazon Lex uses to cancel a conversation. For more
    # information, see PutBot.
    member abort_statement : AWS::LexModelBuildingService::Statement, "abortStatement"

    # When you send a request to create or update a bot, Amazon Lex sets the
    # `status` response element to `BUILDING`. After Amazon Lex builds the
    # bot, it sets `status` to `READY`. If Amazon Lex can't build the bot,
    # it sets `status` to `FAILED`. Amazon Lex returns the reason for the
    # failure in the `failureReason` response element.
    member status : (AWS::LexModelBuildingService::Status | ::String), "status", converter: AWS::LexModelBuildingService::Converters::Status

    # If `status` is `FAILED`, Amazon Lex provides the reason that it failed
    # to build the bot.
    member failure_reason : ::String, "failureReason"

    # The date when the `$LATEST` version of this bot was updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the bot version was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The maximum time in seconds that Amazon Lex retains the data gathered
    # in a conversation. For more information, see PutBot.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # The Amazon Polly voice ID that Amazon Lex uses for voice interactions
    # with the user.
    member voice_id : ::String, "voiceId"

    # Checksum identifying the version of the bot that was created.
    member checksum : ::String, "checksum"

    # The version of the bot.
    member version : ::String, "version"

    # Specifies the target locale for the bot.
    member locale : (AWS::LexModelBuildingService::Locale | ::String), "locale", converter: AWS::LexModelBuildingService::Converters::Locale

    # For each Amazon Lex bot created with the Amazon Lex Model Building
    # Service, you must specify whether your use of Amazon Lex is related to
    # a website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to the
    # Children's Online Privacy Protection Act (COPPA) by specifying `true`
    # or `false` in the `childDirected` field. By specifying `true` in the
    # `childDirected` field, you confirm that your use of Amazon Lex **is**
    # related to a website, program, or other application that is directed
    # or targeted, in whole or in part, to children under age 13 and subject
    # to COPPA. By specifying `false` in the `childDirected` field, you
    # confirm that your use of Amazon Lex **is not** related to a website,
    # program, or other application that is directed or targeted, in whole
    # or in part, to children under age 13 and subject to COPPA. You may not
    # specify a default value for the `childDirected` field that does not
    # accurately reflect whether your use of Amazon Lex is related to a
    # website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to COPPA.
    #
    # If your use of Amazon Lex relates to a website, program, or other
    # application that is directed in whole or in part, to children under
    # age 13, you must obtain any required verifiable parental consent under
    # COPPA. For information regarding the use of Amazon Lex in connection
    # with websites, programs, or other applications that are directed or
    # targeted, in whole or in part, to children under age 13, see the
    # [Amazon Lex FAQ.](https://aws.amazon.com/lex/faqs#data-security)
    member child_directed : ::Bool, "childDirected"

    # Indicates whether the bot uses accuracy improvements. `true` indicates
    # that the bot is using the improvements, otherwise, `false`.
    member enable_model_improvements : ::Bool, "enableModelImprovements"

    # Indicates whether utterances entered by the user should be sent to
    # Amazon Comprehend for sentiment analysis.
    member detect_sentiment : ::Bool, "detectSentiment"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class CreateIntentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent that you want to create a new version of. The
    # name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # Checksum of the `$LATEST` version of the intent that should be used to
    # create the new version. If you specify a checksum and the `$LATEST`
    # version of the intent has a different checksum, Amazon Lex returns a
    # `PreconditionFailedException` exception and doesn't publish a new
    # version. If you don't specify a checksum, Amazon Lex publishes the
    # `$LATEST` version.
    member checksum : ::String, "checksum"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class CreateIntentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the intent.
    member name : ::String, "name"

    # A description of the intent.
    member description : ::String, "description"

    # An array of slot types that defines the information required to
    # fulfill the intent.
    member slots : ::Array(AWS::LexModelBuildingService::Slot), "slots"

    # An array of sample utterances configured for the intent.
    member sample_utterances : ::Array(::String), "sampleUtterances"

    # If defined, the prompt that Amazon Lex uses to confirm the user's
    # intent before fulfilling it.
    member confirmation_prompt : AWS::LexModelBuildingService::Prompt, "confirmationPrompt"

    # If the user answers "no" to the question defined in
    # `confirmationPrompt`, Amazon Lex responds with this statement to
    # acknowledge that the intent was canceled.
    member rejection_statement : AWS::LexModelBuildingService::Statement, "rejectionStatement"

    # If defined, Amazon Lex uses this prompt to solicit additional user
    # activity after the intent is fulfilled.
    member follow_up_prompt : AWS::LexModelBuildingService::FollowUpPrompt, "followUpPrompt"

    # After the Lambda function specified in the `fulfillmentActivity` field
    # fulfills the intent, Amazon Lex conveys this statement to the user.
    member conclusion_statement : AWS::LexModelBuildingService::Statement, "conclusionStatement"

    # If defined, Amazon Lex invokes this Lambda function for each user
    # input.
    member dialog_code_hook : AWS::LexModelBuildingService::CodeHook, "dialogCodeHook"

    # Describes how the intent is fulfilled.
    member fulfillment_activity : AWS::LexModelBuildingService::FulfillmentActivity, "fulfillmentActivity"

    # A unique identifier for a built-in intent.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # The date that the intent was updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the intent was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version number assigned to the new version of the intent.
    member version : ::String, "version"

    # Checksum of the intent version created.
    member checksum : ::String, "checksum"

    # Configuration information, if any, for connecting an Amazon Kendra
    # index with the `AMAZON.KendraSearchIntent` intent.
    member kendra_configuration : AWS::LexModelBuildingService::KendraConfiguration, "kendraConfiguration"

    # An array of `InputContext` objects that lists the contexts that must
    # be active for Amazon Lex to choose the intent in a conversation with
    # the user.
    member input_contexts : ::Array(AWS::LexModelBuildingService::InputContext), "inputContexts"

    # An array of `OutputContext` objects that lists the contexts that the
    # intent activates when the intent is fulfilled.
    member output_contexts : ::Array(AWS::LexModelBuildingService::OutputContext), "outputContexts"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class CreateSlotTypeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot type that you want to create a new version for.
    # The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # Checksum for the `$LATEST` version of the slot type that you want to
    # publish. If you specify a checksum and the `$LATEST` version of the
    # slot type has a different checksum, Amazon Lex returns a
    # `PreconditionFailedException` exception and doesn't publish the new
    # version. If you don't specify a checksum, Amazon Lex publishes the
    # `$LATEST` version.
    member checksum : ::String, "checksum"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class CreateSlotTypeVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the slot type.
    member name : ::String, "name"

    # A description of the slot type.
    member description : ::String, "description"

    # A list of `EnumerationValue` objects that defines the values that the
    # slot type can take.
    member enumeration_values : ::Array(AWS::LexModelBuildingService::EnumerationValue), "enumerationValues"

    # The date that the slot type was updated. When you create a resource,
    # the creation date and last update date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the slot type was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version assigned to the new slot type version.
    member version : ::String, "version"

    # Checksum of the `$LATEST` version of the slot type.
    member checksum : ::String, "checksum"

    # The strategy that Amazon Lex uses to determine the value of the slot.
    # For more information, see PutSlotType.
    member value_selection_strategy : (AWS::LexModelBuildingService::SlotValueSelectionStrategy | ::String), "valueSelectionStrategy", converter: AWS::LexModelBuildingService::Converters::SlotValueSelectionStrategy

    # The built-in slot type used a the parent of the slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # Configuration information that extends the parent built-in slot type.
    member slot_type_configurations : ::Array(AWS::LexModelBuildingService::SlotTypeConfiguration), "slotTypeConfigurations"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteBotAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the alias to delete. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The name of the bot that the alias points to.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteBotChannelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the association. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The name of the Amazon Lex bot.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # An alias that points to the specific version of the Amazon Lex bot to
    # which this association is being made.
    member bot_alias : ::String, "botAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "botAlias"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteBotVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The version of the bot to delete. You cannot delete the `$LATEST`
    # version of the bot. To delete the `$LATEST` version, use the DeleteBot
    # operation.
    member version : ::String, "version", ignore_serialize: true, required: true, http: {location: :label, wire: "version"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteIntentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The version of the intent to delete. You cannot delete the `$LATEST`
    # version of the intent. To delete the `$LATEST` version, use the
    # DeleteIntent operation.
    member version : ::String, "version", ignore_serialize: true, required: true, http: {location: :label, wire: "version"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteSlotTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot type. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteSlotTypeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot type.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The version of the slot type to delete. You cannot delete the
    # `$LATEST` version of the slot type. To delete the `$LATEST` version,
    # use the DeleteSlotType operation.
    member version : ::String, "version", ignore_serialize: true, required: true, http: {location: :label, wire: "version"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class DeleteUtterancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot that stored the utterances.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # The unique identifier for the user that made the utterances. This is
    # the user ID that was sent in the
    # [PostContent](http://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostContent.html)
    # or
    # [PostText](http://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostText.html)
    # operation request that contained the utterance.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::Destination, Destination,
    {CloudwatchLogs, "CLOUDWATCH_LOGS", ""},
    {S3, "S3", ""},
  )

  # Each slot type can have a set of values. Each enumeration value
  # represents a value the slot type can take.
  #
  # For example, a pizza ordering bot could have a slot type that specifies
  # the type of crust that the pizza should have. The slot type could
  # include the values
  #
  # - thick
  # - thin
  # - stuffed
  class EnumerationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the slot type.
    member value : ::String, "value", required: true

    # Additional values related to the slot type value.
    member synonyms : ::Array(::String), "synonyms"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ExportStatus, ExportStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ExportType, ExportType,
    {AlexaSkillsKit, "ALEXA_SKILLS_KIT", ""},
    {Lex, "LEX", ""},
  )

  # A prompt for additional activity after an intent is fulfilled. For
  # example, after the `OrderPizza` intent is fulfilled, you might prompt
  # the user to find out whether the user wants to order drinks.
  class FollowUpPrompt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Prompts for information from the user.
    member prompt : AWS::LexModelBuildingService::Prompt, "prompt", required: true

    # **Required.**
    # If the user answers "no" to the question defined in the `prompt`
    # field, Amazon Lex responds with this statement to acknowledge that the
    # intent was canceled.
    member rejection_statement : AWS::LexModelBuildingService::Statement, "rejectionStatement", required: true

    define_shape_methods
  end

  # Describes how the intent is fulfilled after the user provides all of the
  # information required for the intent. You can provide a Lambda function
  # to process the intent, or you can return the intent information to the
  # client application. We recommend that you use a Lambda function so that
  # the relevant logic lives in the Cloud and limit the client-side code
  # primarily to presentation. If you need to update the logic, you only
  # update the Lambda function; you don't need to upgrade your client
  # application.
  #
  # Consider the following examples:
  #
  # - In a pizza ordering application, after the user provides all of the
  #   information for placing an order, you use a Lambda function to place
  #   an order with a pizzeria.
  # - In a gaming application, when a user says "pick up a rock," this
  #   information must go back to the client application so that it can
  #   perform the operation and update the graphics. In this case, you want
  #   Amazon Lex to return the intent data to the client.
  class FulfillmentActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # How the intent should be fulfilled, either by running a Lambda
    # function or by returning the slot data to the client application.
    member type_ : (AWS::LexModelBuildingService::FulfillmentActivityType | ::String), "type", converter: AWS::LexModelBuildingService::Converters::FulfillmentActivityType, required: true

    # A description of the Lambda function that is run to fulfill the
    # intent.
    member code_hook : AWS::LexModelBuildingService::CodeHook, "codeHook"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::FulfillmentActivityType, FulfillmentActivityType,
    {ReturnIntent, "ReturnIntent", ""},
    {CodeHook, "CodeHook", ""},
  )

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot alias. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The name of the bot.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot alias.
    member name : ::String, "name"

    # A description of the bot alias.
    member description : ::String, "description"

    # The version of the bot that the alias points to.
    member bot_version : ::String, "botVersion"

    # The name of the bot that the alias points to.
    member bot_name : ::String, "botName"

    # The date that the bot alias was updated. When you create a resource,
    # the creation date and the last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the bot alias was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # Checksum of the bot alias.
    member checksum : ::String, "checksum"

    # The settings that determine how Amazon Lex uses conversation logs for
    # the alias.
    member conversation_logs : AWS::LexModelBuildingService::ConversationLogsResponse, "conversationLogs"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # A pagination token for fetching the next page of aliases. If the
    # response to this call is truncated, Amazon Lex returns a pagination
    # token in the response. To fetch the next page of aliases, specify the
    # pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of aliases to return in the response. The default
    # is 50. .
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Substring to match in bot alias names. An alias will be returned if
    # any part of its name matches the substring. For example, "xyz" matches
    # both "xyzabc" and "abcxyz."
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `BotAliasMetadata` objects, each describing a bot alias.
    member bot_aliases : ::Array(AWS::LexModelBuildingService::BotAliasMetadata), "BotAliases"

    # A pagination token for fetching next page of aliases. If the response
    # to this call is truncated, Amazon Lex returns a pagination token in
    # the response. To fetch the next page of aliases, specify the
    # pagination token in the next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotChannelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the association between the bot and the channel. The name
    # is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The name of the Amazon Lex bot.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # An alias pointing to the specific version of the Amazon Lex bot to
    # which this association is being made.
    member bot_alias : ::String, "botAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "botAlias"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotChannelAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the association between the bot and the channel.
    member name : ::String, "name"

    # A description of the association between the bot and the channel.
    member description : ::String, "description"

    # An alias pointing to the specific version of the Amazon Lex bot to
    # which this association is being made.
    member bot_alias : ::String, "botAlias"

    # The name of the Amazon Lex bot.
    member bot_name : ::String, "botName"

    # The date that the association between the bot and the channel was
    # created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The type of the messaging platform.
    member type_ : (AWS::LexModelBuildingService::ChannelType | ::String), "type", converter: AWS::LexModelBuildingService::Converters::ChannelType

    # Provides information that the messaging platform needs to communicate
    # with the Amazon Lex bot.
    member bot_configuration : ::Hash(::String, ::String), "botConfiguration"

    # The status of the bot channel.
    #
    # - `CREATED` - The channel has been created and is ready for use.
    # - `IN_PROGRESS` - Channel creation is in progress.
    # - `FAILED` - There was an error creating the channel. For information
    #   about the reason for the failure, see the `failureReason` field.
    member status : (AWS::LexModelBuildingService::ChannelStatus | ::String), "status", converter: AWS::LexModelBuildingService::Converters::ChannelStatus

    # If `status` is `FAILED`, Amazon Lex provides the reason that it failed
    # to create the association.
    member failure_reason : ::String, "failureReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", bot_alias="
      @bot_alias.inspect(io)
      io << ", bot_name="
      @bot_name.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", bot_configuration="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ">"
    end
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotChannelAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Lex bot in the association.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # An alias pointing to the specific version of the Amazon Lex bot to
    # which this association is being made.
    member bot_alias : ::String, "botAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "botAlias"}

    # A pagination token for fetching the next page of associations. If the
    # response to this call is truncated, Amazon Lex returns a pagination
    # token in the response. To fetch the next page of associations, specify
    # the pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of associations to return in the response. The
    # default is 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Substring to match in channel association names. An association will
    # be returned if any part of its name matches the substring. For
    # example, "xyz" matches both "xyzabc" and "abcxyz." To return all bot
    # channel associations, use a hyphen ("-") as the `nameContains`
    # parameter.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotChannelAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each association, that provides
    # information about the Amazon Lex bot and its association with the
    # channel.
    member bot_channel_associations : ::Array(AWS::LexModelBuildingService::BotChannelAssociation), "botChannelAssociations"

    # A pagination token that fetches the next page of associations. If the
    # response to this call is truncated, Amazon Lex returns a pagination
    # token in the response. To fetch the next page of associations, specify
    # the pagination token in the next request.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_channel_associations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The version or alias of the bot.
    member version_or_alias : ::String, "versionOrAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "versionOrAlias"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot.
    member name : ::String, "name"

    # A description of the bot.
    member description : ::String, "description"

    # An array of `intent` objects. For more information, see PutBot.
    member intents : ::Array(AWS::LexModelBuildingService::Intent), "intents"

    # Indicates whether the bot uses accuracy improvements. `true` indicates
    # that the bot is using the improvements, otherwise, `false`.
    member enable_model_improvements : ::Bool, "enableModelImprovements"

    # The score that determines where Amazon Lex inserts the
    # `AMAZON.FallbackIntent`, `AMAZON.KendraSearchIntent`, or both when
    # returning alternative intents in a
    # [PostContent](https://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostContent.html)
    # or
    # [PostText](https://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostText.html)
    # response. `AMAZON.FallbackIntent` is inserted if the confidence score
    # for all intents is below this value. `AMAZON.KendraSearchIntent` is
    # only inserted if it is configured for the bot.
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter

    # The message Amazon Lex uses when it doesn't understand the user's
    # request. For more information, see PutBot.
    member clarification_prompt : AWS::LexModelBuildingService::Prompt, "clarificationPrompt"

    # The message that Amazon Lex returns when the user elects to end the
    # conversation without completing it. For more information, see PutBot.
    member abort_statement : AWS::LexModelBuildingService::Statement, "abortStatement"

    # The status of the bot.
    #
    # When the status is `BUILDING` Amazon Lex is building the bot for
    # testing and use.
    #
    # If the status of the bot is `READY_BASIC_TESTING`, you can test the
    # bot using the exact utterances specified in the bot's intents. When
    # the bot is ready for full testing or to run, the status is `READY`.
    #
    # If there was a problem with building the bot, the status is `FAILED`
    # and the `failureReason` field explains why the bot did not build.
    #
    # If the bot was saved but not built, the status is `NOT_BUILT`.
    member status : (AWS::LexModelBuildingService::Status | ::String), "status", converter: AWS::LexModelBuildingService::Converters::Status

    # If `status` is `FAILED`, Amazon Lex explains why it failed to build
    # the bot.
    member failure_reason : ::String, "failureReason"

    # The date that the bot was updated. When you create a resource, the
    # creation date and last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the bot was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The maximum time in seconds that Amazon Lex retains the data gathered
    # in a conversation. For more information, see PutBot.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # The Amazon Polly voice ID that Amazon Lex uses for voice interaction
    # with the user. For more information, see PutBot.
    member voice_id : ::String, "voiceId"

    # Checksum of the bot used to identify a specific revision of the bot's
    # `$LATEST` version.
    member checksum : ::String, "checksum"

    # The version of the bot. For a new bot, the version is always
    # `$LATEST`.
    member version : ::String, "version"

    # The target locale for the bot.
    member locale : (AWS::LexModelBuildingService::Locale | ::String), "locale", converter: AWS::LexModelBuildingService::Converters::Locale

    # For each Amazon Lex bot created with the Amazon Lex Model Building
    # Service, you must specify whether your use of Amazon Lex is related to
    # a website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to the
    # Children's Online Privacy Protection Act (COPPA) by specifying `true`
    # or `false` in the `childDirected` field. By specifying `true` in the
    # `childDirected` field, you confirm that your use of Amazon Lex **is**
    # related to a website, program, or other application that is directed
    # or targeted, in whole or in part, to children under age 13 and subject
    # to COPPA. By specifying `false` in the `childDirected` field, you
    # confirm that your use of Amazon Lex **is not** related to a website,
    # program, or other application that is directed or targeted, in whole
    # or in part, to children under age 13 and subject to COPPA. You may not
    # specify a default value for the `childDirected` field that does not
    # accurately reflect whether your use of Amazon Lex is related to a
    # website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to COPPA.
    #
    # If your use of Amazon Lex relates to a website, program, or other
    # application that is directed in whole or in part, to children under
    # age 13, you must obtain any required verifiable parental consent under
    # COPPA. For information regarding the use of Amazon Lex in connection
    # with websites, programs, or other applications that are directed or
    # targeted, in whole or in part, to children under age 13, see the
    # [Amazon Lex FAQ.](https://aws.amazon.com/lex/faqs#data-security)
    member child_directed : ::Bool, "childDirected"

    # Indicates whether user utterances should be sent to Amazon Comprehend
    # for sentiment analysis.
    member detect_sentiment : ::Bool, "detectSentiment"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot for which versions should be returned.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A pagination token for fetching the next page of bot versions. If the
    # response to this call is truncated, Amazon Lex returns a pagination
    # token in the response. To fetch the next page of versions, specify the
    # pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of bot versions to return in the response. The
    # default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `BotMetadata` objects, one for each numbered version of
    # the bot plus one for the `$LATEST` version.
    member bots : ::Array(AWS::LexModelBuildingService::BotMetadata), "bots"

    # A pagination token for fetching the next page of bot versions. If the
    # response to this call is truncated, Amazon Lex returns a pagination
    # token in the response. To fetch the next page of versions, specify the
    # pagination token in the next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token that fetches the next page of bots. If the response
    # to this call is truncated, Amazon Lex returns a pagination token in
    # the response. To fetch the next page of bots, specify the pagination
    # token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of bots to return in the response that the request
    # will return. The default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Substring to match in bot names. A bot will be returned if any part of
    # its name matches the substring. For example, "xyz" matches both
    # "xyzabc" and "abcxyz."
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `botMetadata` objects, with one entry for each bot.
    member bots : ::Array(AWS::LexModelBuildingService::BotMetadata), "bots"

    # If the response is truncated, it includes a pagination token that you
    # can specify in your next request to fetch the next page of bots.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBuiltinIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a built-in intent. To find the signature for
    # an intent, see [Standard Built-in
    # Intents](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/standard-intents)
    # in the *Alexa Skills Kit*.
    member signature : ::String, "signature", ignore_serialize: true, required: true, http: {location: :label, wire: "signature"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBuiltinIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for a built-in intent.
    member signature : ::String, "signature"

    # A list of locales that the intent supports.
    member supported_locales : ::Array((AWS::LexModelBuildingService::Locale | ::String)), "supportedLocales", converter: ::JSON::ArrayConverter(AWS::LexModelBuildingService::Converters::Locale)

    # An array of `BuiltinIntentSlot` objects, one entry for each slot type
    # in the intent.
    member slots : ::Array(AWS::LexModelBuildingService::BuiltinIntentSlot), "slots"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBuiltinIntentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of locales that the intent supports.
    member locale : (AWS::LexModelBuildingService::Locale | ::String), "locale", converter: AWS::LexModelBuildingService::Converters::Locale, ignore_serialize: true, http: {location: :query, wire: "locale"}

    # Substring to match in built-in intent signatures. An intent will be
    # returned if any part of its signature matches the substring. For
    # example, "xyz" matches both "xyzabc" and "abcxyz." To find the
    # signature for an intent, see [Standard Built-in
    # Intents](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/standard-intents)
    # in the *Alexa Skills Kit*.
    member signature_contains : ::String, "signatureContains", ignore_serialize: true, http: {location: :query, wire: "signatureContains"}

    # A pagination token that fetches the next page of intents. If this API
    # call is truncated, Amazon Lex returns a pagination token in the
    # response. To fetch the next page of intents, use the pagination token
    # in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of intents to return in the response. The default
    # is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBuiltinIntentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `builtinIntentMetadata` objects, one for each intent in
    # the response.
    member intents : ::Array(AWS::LexModelBuildingService::BuiltinIntentMetadata), "intents"

    # A pagination token that fetches the next page of intents. If the
    # response to this API call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of intents,
    # specify the pagination token in the next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBuiltinSlotTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of locales that the slot type supports.
    member locale : (AWS::LexModelBuildingService::Locale | ::String), "locale", converter: AWS::LexModelBuildingService::Converters::Locale, ignore_serialize: true, http: {location: :query, wire: "locale"}

    # Substring to match in built-in slot type signatures. A slot type will
    # be returned if any part of its signature matches the substring. For
    # example, "xyz" matches both "xyzabc" and "abcxyz."
    member signature_contains : ::String, "signatureContains", ignore_serialize: true, http: {location: :query, wire: "signatureContains"}

    # A pagination token that fetches the next page of slot types. If the
    # response to this API call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of slot
    # types, specify the pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of slot types to return in the response. The
    # default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetBuiltinSlotTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `BuiltInSlotTypeMetadata` objects, one entry for each slot
    # type returned.
    member slot_types : ::Array(AWS::LexModelBuildingService::BuiltinSlotTypeMetadata), "slotTypes"

    # If the response is truncated, the response includes a pagination token
    # that you can use in your next request to fetch the next page of slot
    # types.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot to export.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :query, wire: "name"}

    # **Required.**
    # The version of the bot to export.
    member version : ::String, "version", ignore_serialize: true, required: true, http: {location: :query, wire: "version"}

    # **Required.**
    # The type of resource to export.
    member resource_type : (AWS::LexModelBuildingService::ResourceType | ::String), "resourceType", converter: AWS::LexModelBuildingService::Converters::ResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    # **Required.**
    # The format of the exported data.
    member export_type : (AWS::LexModelBuildingService::ExportType | ::String), "exportType", converter: AWS::LexModelBuildingService::Converters::ExportType, ignore_serialize: true, required: true, http: {location: :query, wire: "exportType"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot being exported.
    member name : ::String, "name"

    # The version of the bot being exported.
    member version : ::String, "version"

    # The type of the exported resource.
    member resource_type : (AWS::LexModelBuildingService::ResourceType | ::String), "resourceType", converter: AWS::LexModelBuildingService::Converters::ResourceType

    # The format of the exported data.
    member export_type : (AWS::LexModelBuildingService::ExportType | ::String), "exportType", converter: AWS::LexModelBuildingService::Converters::ExportType

    # The status of the export.
    #
    # - `IN_PROGRESS` - The export is in progress.
    # - `READY` - The export is complete.
    # - `FAILED` - The export could not be completed.
    member export_status : (AWS::LexModelBuildingService::ExportStatus | ::String), "exportStatus", converter: AWS::LexModelBuildingService::Converters::ExportStatus

    # If `status` is `FAILED`, Amazon Lex provides the reason that it failed
    # to export the resource.
    member failure_reason : ::String, "failureReason"

    # An S3 pre-signed URL that provides the location of the exported
    # resource. The exported resource is a ZIP archive that contains the
    # exported resource in JSON format. The structure of the archive may
    # change. Your code should not rely on the archive structure.
    member url : ::String, "url"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the import job information to return.
    member import_id : ::String, "importId", ignore_serialize: true, required: true, http: {location: :label, wire: "importId"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name given to the import job.
    member name : ::String, "name"

    # The type of resource imported.
    member resource_type : (AWS::LexModelBuildingService::ResourceType | ::String), "resourceType", converter: AWS::LexModelBuildingService::Converters::ResourceType

    # The action taken when there was a conflict between an existing
    # resource and a resource in the import file.
    member merge_strategy : (AWS::LexModelBuildingService::MergeStrategy | ::String), "mergeStrategy", converter: AWS::LexModelBuildingService::Converters::MergeStrategy

    # The identifier for the specific import job.
    member import_id : ::String, "importId"

    # The status of the import job. If the status is `FAILED`, you can get
    # the reason for the failure from the `failureReason` field.
    member import_status : (AWS::LexModelBuildingService::ImportStatus | ::String), "importStatus", converter: AWS::LexModelBuildingService::Converters::ImportStatus

    # A string that describes why an import job failed to complete.
    member failure_reason : ::Array(::String), "failureReason"

    # A timestamp for the date and time that the import job was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The version of the intent.
    member version : ::String, "version", ignore_serialize: true, required: true, http: {location: :label, wire: "version"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the intent.
    member name : ::String, "name"

    # A description of the intent.
    member description : ::String, "description"

    # An array of intent slots configured for the intent.
    member slots : ::Array(AWS::LexModelBuildingService::Slot), "slots"

    # An array of sample utterances configured for the intent.
    member sample_utterances : ::Array(::String), "sampleUtterances"

    # If defined in the bot, Amazon Lex uses prompt to confirm the intent
    # before fulfilling the user's request. For more information, see
    # PutIntent.
    member confirmation_prompt : AWS::LexModelBuildingService::Prompt, "confirmationPrompt"

    # If the user answers "no" to the question defined in
    # `confirmationPrompt`, Amazon Lex responds with this statement to
    # acknowledge that the intent was canceled.
    member rejection_statement : AWS::LexModelBuildingService::Statement, "rejectionStatement"

    # If defined in the bot, Amazon Lex uses this prompt to solicit
    # additional user activity after the intent is fulfilled. For more
    # information, see PutIntent.
    member follow_up_prompt : AWS::LexModelBuildingService::FollowUpPrompt, "followUpPrompt"

    # After the Lambda function specified in the `fulfillmentActivity`
    # element fulfills the intent, Amazon Lex conveys this statement to the
    # user.
    member conclusion_statement : AWS::LexModelBuildingService::Statement, "conclusionStatement"

    # If defined in the bot, Amazon Amazon Lex invokes this Lambda function
    # for each user input. For more information, see PutIntent.
    member dialog_code_hook : AWS::LexModelBuildingService::CodeHook, "dialogCodeHook"

    # Describes how the intent is fulfilled. For more information, see
    # PutIntent.
    member fulfillment_activity : AWS::LexModelBuildingService::FulfillmentActivity, "fulfillmentActivity"

    # A unique identifier for a built-in intent.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # The date that the intent was updated. When you create a resource, the
    # creation date and the last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the intent was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the intent.
    member version : ::String, "version"

    # Checksum of the intent.
    member checksum : ::String, "checksum"

    # Configuration information, if any, to connect to an Amazon Kendra
    # index with the `AMAZON.KendraSearchIntent` intent.
    member kendra_configuration : AWS::LexModelBuildingService::KendraConfiguration, "kendraConfiguration"

    # An array of `InputContext` objects that lists the contexts that must
    # be active for Amazon Lex to choose the intent in a conversation with
    # the user.
    member input_contexts : ::Array(AWS::LexModelBuildingService::InputContext), "inputContexts"

    # An array of `OutputContext` objects that lists the contexts that the
    # intent activates when the intent is fulfilled.
    member output_contexts : ::Array(AWS::LexModelBuildingService::OutputContext), "outputContexts"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetIntentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent for which versions should be returned.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A pagination token for fetching the next page of intent versions. If
    # the response to this call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of versions,
    # specify the pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of intent versions to return in the response. The
    # default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetIntentVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `IntentMetadata` objects, one for each numbered version of
    # the intent plus one for the `$LATEST` version.
    member intents : ::Array(AWS::LexModelBuildingService::IntentMetadata), "intents"

    # A pagination token for fetching the next page of intent versions. If
    # the response to this call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of versions,
    # specify the pagination token in the next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetIntentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token that fetches the next page of intents. If the
    # response to this API call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of intents,
    # specify the pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of intents to return in the response. The default
    # is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Substring to match in intent names. An intent will be returned if any
    # part of its name matches the substring. For example, "xyz" matches
    # both "xyzabc" and "abcxyz."
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetIntentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `Intent` objects. For more information, see PutBot.
    member intents : ::Array(AWS::LexModelBuildingService::IntentMetadata), "intents"

    # If the response is truncated, the response includes a pagination token
    # that you can specify in your next request to fetch the next page of
    # intents.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the migration to view. The `migrationID` is
    # returned by the operation.
    member migration_id : ::String, "migrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "migrationId"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the migration. This is the same as the
    # identifier used when calling the `GetMigration` operation.
    member migration_id : ::String, "migrationId"

    # The name of the Amazon Lex V1 bot migrated to Amazon Lex V2.
    member v1_bot_name : ::String, "v1BotName"

    # The version of the Amazon Lex V1 bot migrated to Amazon Lex V2.
    member v1_bot_version : ::String, "v1BotVersion"

    # The locale of the Amazon Lex V1 bot migrated to Amazon Lex V2.
    member v1_bot_locale : (AWS::LexModelBuildingService::Locale | ::String), "v1BotLocale", converter: AWS::LexModelBuildingService::Converters::Locale

    # The unique identifier of the Amazon Lex V2 bot that the Amazon Lex V1
    # is being migrated to.
    member v2_bot_id : ::String, "v2BotId"

    # The IAM role that Amazon Lex uses to run the Amazon Lex V2 bot.
    member v2_bot_role : ::String, "v2BotRole"

    # Indicates the status of the migration. When the status is `COMPLETE`
    # the migration is finished and the bot is available in Amazon Lex V2.
    # There may be alerts and warnings that need to be resolved to complete
    # the migration.
    member migration_status : (AWS::LexModelBuildingService::MigrationStatus | ::String), "migrationStatus", converter: AWS::LexModelBuildingService::Converters::MigrationStatus

    # The strategy used to conduct the migration.
    #
    # - `CREATE_NEW` - Creates a new Amazon Lex V2 bot and migrates the
    #   Amazon Lex V1 bot to the new bot.
    # - `UPDATE_EXISTING` - Overwrites the existing Amazon Lex V2 bot
    #   metadata and the locale being migrated. It doesn't change any other
    #   locales in the Amazon Lex V2 bot. If the locale doesn't exist, a new
    #   locale is created in the Amazon Lex V2 bot.
    member migration_strategy : (AWS::LexModelBuildingService::MigrationStrategy | ::String), "migrationStrategy", converter: AWS::LexModelBuildingService::Converters::MigrationStrategy

    # The date and time that the migration started.
    member migration_timestamp : ::Time, "migrationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A list of alerts and warnings that indicate issues with the migration
    # for the Amazon Lex V1 bot to Amazon Lex V2. You receive a warning when
    # an Amazon Lex V1 feature has a different implementation if Amazon Lex
    # V2.
    #
    # For more information, see [Migrating a
    # bot](https://docs.aws.amazon.com/lexv2/latest/dg/migrate.html) in the
    # *Amazon Lex V2 developer guide*.
    member alerts : ::Array(AWS::LexModelBuildingService::MigrationAlert), "alerts"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetMigrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The field to sort the list of migrations by. You can sort by the
    # Amazon Lex V1 bot name or the date and time that the migration was
    # started.
    member sort_by_attribute : (AWS::LexModelBuildingService::MigrationSortAttribute | ::String), "sortByAttribute", converter: AWS::LexModelBuildingService::Converters::MigrationSortAttribute, ignore_serialize: true, http: {location: :query, wire: "sortByAttribute"}

    # The order so sort the list.
    member sort_by_order : (AWS::LexModelBuildingService::SortOrder | ::String), "sortByOrder", converter: AWS::LexModelBuildingService::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortByOrder"}

    # Filters the list to contain only bots whose name contains the
    # specified string. The string is matched anywhere in bot name.
    member v1_bot_name_contains : ::String, "v1BotNameContains", ignore_serialize: true, http: {location: :query, wire: "v1BotNameContains"}

    # Filters the list to contain only migrations in the specified state.
    member migration_status_equals : (AWS::LexModelBuildingService::MigrationStatus | ::String), "migrationStatusEquals", converter: AWS::LexModelBuildingService::Converters::MigrationStatus, ignore_serialize: true, http: {location: :query, wire: "migrationStatusEquals"}

    # The maximum number of migrations to return in the response. The
    # default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token that fetches the next page of migrations. If the
    # response to this operation is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of
    # migrations, specify the pagination token in the request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetMigrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summaries for migrations from Amazon Lex V1 to Amazon Lex
    # V2. To see details of the migration, use the `migrationId` from the
    # summary in a call to the operation.
    member migration_summaries : ::Array(AWS::LexModelBuildingService::MigrationSummary), "migrationSummaries"

    # If the response is truncated, it includes a pagination token that you
    # can specify in your next request to fetch the next page of migrations.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetSlotTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot type. The name is case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The version of the slot type.
    member version : ::String, "version", ignore_serialize: true, required: true, http: {location: :label, wire: "version"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetSlotTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the slot type.
    member name : ::String, "name"

    # A description of the slot type.
    member description : ::String, "description"

    # A list of `EnumerationValue` objects that defines the values that the
    # slot type can take.
    member enumeration_values : ::Array(AWS::LexModelBuildingService::EnumerationValue), "enumerationValues"

    # The date that the slot type was updated. When you create a resource,
    # the creation date and last update date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the slot type was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the slot type.
    member version : ::String, "version"

    # Checksum of the `$LATEST` version of the slot type.
    member checksum : ::String, "checksum"

    # The strategy that Amazon Lex uses to determine the value of the slot.
    # For more information, see PutSlotType.
    member value_selection_strategy : (AWS::LexModelBuildingService::SlotValueSelectionStrategy | ::String), "valueSelectionStrategy", converter: AWS::LexModelBuildingService::Converters::SlotValueSelectionStrategy

    # The built-in slot type used as a parent for the slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # Configuration information that extends the parent built-in slot type.
    member slot_type_configurations : ::Array(AWS::LexModelBuildingService::SlotTypeConfiguration), "slotTypeConfigurations"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetSlotTypeVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot type for which versions should be returned.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A pagination token for fetching the next page of slot type versions.
    # If the response to this call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of versions,
    # specify the pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of slot type versions to return in the response.
    # The default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetSlotTypeVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `SlotTypeMetadata` objects, one for each numbered version
    # of the slot type plus one for the `$LATEST` version.
    member slot_types : ::Array(AWS::LexModelBuildingService::SlotTypeMetadata), "slotTypes"

    # A pagination token for fetching the next page of slot type versions.
    # If the response to this call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch the next page of versions,
    # specify the pagination token in the next request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetSlotTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token that fetches the next page of slot types. If the
    # response to this API call is truncated, Amazon Lex returns a
    # pagination token in the response. To fetch next page of slot types,
    # specify the pagination token in the next request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of slot types to return in the response. The
    # default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Substring to match in slot type names. A slot type will be returned if
    # any part of its name matches the substring. For example, "xyz" matches
    # both "xyzabc" and "abcxyz."
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetSlotTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects, one for each slot type, that provides information
    # such as the name of the slot type, the version, and a description.
    member slot_types : ::Array(AWS::LexModelBuildingService::SlotTypeMetadata), "slotTypes"

    # If the response is truncated, it includes a pagination token that you
    # can specify in your next request to fetch the next page of slot types.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetUtterancesViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot for which utterance information should be
    # returned.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # An array of bot versions for which utterance information should be
    # returned. The limit is 5 versions per request.
    member bot_versions : ::Array(::String), "botVersions", ignore_serialize: true, required: true, http: {location: :query, wire: "bot_versions", list: true}

    # **Required.**
    # To return utterances that were recognized and handled, use `Detected`.
    # To return utterances that were not recognized, use `Missed`.
    member status_type : (AWS::LexModelBuildingService::StatusType | ::String), "statusType", converter: AWS::LexModelBuildingService::Converters::StatusType, ignore_serialize: true, required: true, http: {location: :query, wire: "status_type"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class GetUtterancesViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot for which utterance information was returned.
    member bot_name : ::String, "botName"

    # An array of UtteranceList objects, each containing a list of
    # UtteranceData objects describing the utterances that were processed by
    # your bot. The response contains a maximum of 100 `UtteranceData`
    # objects for each version. Amazon Lex returns the most frequent
    # utterances received by the bot in the last 15 days.
    member utterances : ::Array(AWS::LexModelBuildingService::UtteranceList), "utterances"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ImportStatus, ImportStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  # The name of a context that must be active for an intent to be selected
  # by Amazon Lex.
  class InputContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the context.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Identifies the specific version of an intent.
  class Intent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent.
    member intent_name : ::String, "intentName", required: true

    # **Required.**
    # The version of the intent.
    member intent_version : ::String, "intentVersion", required: true

    define_shape_methods
  end

  # Provides information about an intent.
  class IntentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the intent.
    member name : ::String, "name"

    # A description of the intent.
    member description : ::String, "description"

    # The date that the intent was updated. When you create an intent, the
    # creation date and last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the intent was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the intent.
    member version : ::String, "version"

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal Amazon Lex error occurred. Try your request again.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  # Provides configuration information for the AMAZON.KendraSearchIntent
  # intent. When you use this intent, Amazon Lex searches the specified
  # Amazon Kendra index and returns documents from the index that match the
  # user's utterance. For more information, see
  # [AMAZON.KendraSearchIntent](http://docs.aws.amazon.com/lex/latest/dg/built-in-intent-kendra-search.html).
  class KendraConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Kendra index that you
    # want the AMAZON.KendraSearchIntent intent to search. The index must be
    # in the same account and Region as the Amazon Lex bot. If the Amazon
    # Kendra index does not exist, you get an exception when you call the
    # `PutIntent` operation.
    member kendra_index : ::String, "kendraIndex", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permission to
    # search the Amazon Kendra index. The role must be in the same account
    # and Region as the Amazon Lex bot. If the role does not exist, you get
    # an exception when you call the `PutIntent` operation.
    member role : ::String, "role", required: true

    # A query filter that Amazon Lex sends to Amazon Kendra to filter the
    # response from the query. The filter is in the format defined by Amazon
    # Kendra. For more information, see [Filtering
    # queries](http://docs.aws.amazon.com/kendra/latest/dg/filtering.html).
    #
    # You can override this filter string with a new filter string at
    # runtime.
    member query_filter_string : ::String, "queryFilterString"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeded a limit. Try your request again.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message", http: true
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to get a list of tags
    # for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with a resource.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::Locale, Locale,
    {DeDe, "de-DE", ""},
    {EnAu, "en-AU", ""},
    {EnGb, "en-GB", ""},
    {EnIn, "en-IN", ""},
    {EnUs, "en-US", ""},
    {Es419, "es-419", ""},
    {EsEs, "es-ES", ""},
    {EsUs, "es-US", ""},
    {FrFr, "fr-FR", ""},
    {FrCa, "fr-CA", ""},
    {ItIt, "it-IT", ""},
    {JaJp, "ja-JP", ""},
    {KoKr, "ko-KR", ""},
  )

  # Settings used to configure delivery mode and destination for
  # conversation logs.
  class LogSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of logging to enable. Text logs are delivered to a CloudWatch
    # Logs log group. Audio logs are delivered to an S3 bucket.
    member log_type : (AWS::LexModelBuildingService::LogType | ::String), "logType", converter: AWS::LexModelBuildingService::Converters::LogType, required: true

    # **Required.**
    # Where the logs will be delivered. Text logs are delivered to a
    # CloudWatch Logs log group. Audio logs are delivered to an S3 bucket.
    member destination : (AWS::LexModelBuildingService::Destination | ::String), "destination", converter: AWS::LexModelBuildingService::Converters::Destination, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch Logs log group or S3
    # bucket where the logs should be delivered.
    member resource_arn : ::String, "resourceArn", required: true

    # The Amazon Resource Name (ARN) of the AWS KMS customer managed key for
    # encrypting audio logs delivered to an S3 bucket. The key does not
    # apply to CloudWatch Logs and is optional for S3 buckets.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # The settings for conversation logs.
  class LogSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of logging that is enabled.
    member log_type : (AWS::LexModelBuildingService::LogType | ::String), "logType", converter: AWS::LexModelBuildingService::Converters::LogType

    # The destination where logs are delivered.
    member destination : (AWS::LexModelBuildingService::Destination | ::String), "destination", converter: AWS::LexModelBuildingService::Converters::Destination

    # The Amazon Resource Name (ARN) of the key used to encrypt audio logs
    # in an S3 bucket.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The Amazon Resource Name (ARN) of the CloudWatch Logs log group or S3
    # bucket where the logs are delivered.
    member resource_arn : ::String, "resourceArn"

    # The resource prefix is the first part of the S3 object key within the
    # S3 bucket that you specified to contain audio logs. For CloudWatch
    # Logs it is the prefix of the log stream name within the log group that
    # you specified.
    member resource_prefix : ::String, "resourcePrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::LogType, LogType,
    {Audio, "AUDIO", ""},
    {Text, "TEXT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::MergeStrategy, MergeStrategy,
    {OverwriteLatest, "OVERWRITE_LATEST", ""},
    {FailOnConflict, "FAIL_ON_CONFLICT", ""},
  )

  # The message object that provides the message text and its type.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content type of the message string.
    member content_type : (AWS::LexModelBuildingService::ContentType | ::String), "contentType", converter: AWS::LexModelBuildingService::Converters::ContentType, required: true

    # **Required.**
    # The text of the message.
    member content : ::String, "content", required: true

    # Identifies the message group that the message belongs to. When a group
    # is assigned to a message, Amazon Lex returns one message from each
    # group in the response.
    member group_number : ::Int32, "groupNumber"

    define_shape_methods
  end

  # Provides information about alerts and warnings that Amazon Lex sends
  # during a migration. The alerts include information about how to resolve
  # the issue.
  class MigrationAlert
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of alert. There are two kinds of alerts:
    #
    # - `ERROR` - There was an issue with the migration that can't be
    #   resolved. The migration stops.
    # - `WARN` - There was an issue with the migration that requires manual
    #   changes to the new Amazon Lex V2 bot. The migration continues.
    member type_ : (AWS::LexModelBuildingService::MigrationAlertType | ::String), "type", converter: AWS::LexModelBuildingService::Converters::MigrationAlertType

    # A message that describes why the alert was issued.
    member message : ::String, "message"

    # Additional details about the alert.
    member details : ::Array(::String), "details"

    # A link to the Amazon Lex documentation that describes how to resolve
    # the alert.
    member reference_ur_ls : ::Array(::String), "referenceURLs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::MigrationAlertType, MigrationAlertType,
    {Error, "ERROR", ""},
    {Warn, "WARN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::MigrationSortAttribute, MigrationSortAttribute,
    {V1BotName, "V1_BOT_NAME", ""},
    {MigrationDateTime, "MIGRATION_DATE_TIME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::MigrationStatus, MigrationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::MigrationStrategy, MigrationStrategy,
    {CreateNew, "CREATE_NEW", ""},
    {UpdateExisting, "UPDATE_EXISTING", ""},
  )

  # Provides information about migrating a bot from Amazon Lex V1 to Amazon
  # Lex V2.
  class MigrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier that Amazon Lex assigned to the migration.
    member migration_id : ::String, "migrationId"

    # The name of the Amazon Lex V1 bot that is the source of the migration.
    member v1_bot_name : ::String, "v1BotName"

    # The version of the Amazon Lex V1 bot that is the source of the
    # migration.
    member v1_bot_version : ::String, "v1BotVersion"

    # The locale of the Amazon Lex V1 bot that is the source of the
    # migration.
    member v1_bot_locale : (AWS::LexModelBuildingService::Locale | ::String), "v1BotLocale", converter: AWS::LexModelBuildingService::Converters::Locale

    # The unique identifier of the Amazon Lex V2 that is the destination of
    # the migration.
    member v2_bot_id : ::String, "v2BotId"

    # The IAM role that Amazon Lex uses to run the Amazon Lex V2 bot.
    member v2_bot_role : ::String, "v2BotRole"

    # The status of the operation. When the status is `COMPLETE` the bot is
    # available in Amazon Lex V2. There may be alerts and warnings that need
    # to be resolved to complete the migration.
    member migration_status : (AWS::LexModelBuildingService::MigrationStatus | ::String), "migrationStatus", converter: AWS::LexModelBuildingService::Converters::MigrationStatus

    # The strategy used to conduct the migration.
    member migration_strategy : (AWS::LexModelBuildingService::MigrationStrategy | ::String), "migrationStrategy", converter: AWS::LexModelBuildingService::Converters::MigrationStrategy

    # The date and time that the migration started.
    member migration_timestamp : ::Time, "migrationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource specified in the request was not found. Check the resource
  # and try again.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ObfuscationSetting, ObfuscationSetting,
    {None, "NONE", ""},
    {DefaultObfuscation, "DEFAULT_OBFUSCATION", ""},
  )

  # The specification of an output context that is set when an intent is
  # fulfilled.
  class OutputContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the context.
    member name : ::String, "name", required: true

    # **Required.**
    # The number of seconds that the context should be active after it is
    # first sent in a `PostContent` or `PostText` response. You can set the
    # value between 5 and 86,400 seconds (24 hours).
    member time_to_live_in_seconds : ::Int32, "timeToLiveInSeconds", required: true

    # **Required.**
    # The number of conversation turns that the context should be active. A
    # conversation turn is one `PostContent` or `PostText` request and the
    # corresponding response from Amazon Lex.
    member turns_to_live : ::Int32, "turnsToLive", required: true

    define_shape_methods
  end

  struct PreconditionFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The checksum of the resource that you are trying to change does not
  # match the checksum in the request. Check the resource's checksum and try
  # again.
  class PreconditionFailedException < ServiceError
    json_error PreconditionFailedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ProcessBehavior, ProcessBehavior,
    {Save, "SAVE", ""},
    {Build, "BUILD", ""},
  )

  # Obtains information from the user. To define a prompt, provide one or
  # more messages and specify the number of attempts to get information from
  # the user. If you provide more than one message, Amazon Lex chooses one
  # of the messages to use to prompt the user. For more information, see
  # how-it-works.
  class Prompt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of objects, each of which provides a message string and its
    # type. You can specify the message string in plain text or in Speech
    # Synthesis Markup Language (SSML).
    member messages : ::Array(AWS::LexModelBuildingService::Message), "messages", required: true

    # **Required.**
    # The number of times to prompt the user for information.
    member max_attempts : ::Int32, "maxAttempts", required: true

    # A response card. Amazon Lex uses this prompt at runtime, in the
    # `PostText` API response. It substitutes session attributes and slot
    # values for placeholders in the response card. For more information,
    # see ex-resp-card.
    member response_card : ::String, "responseCard"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutBotAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the alias. The name is *not* case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A description of the alias.
    member description : ::String, "description"

    # **Required.**
    # The version of the bot.
    member bot_version : ::String, "botVersion", required: true

    # **Required.**
    # The name of the bot.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # Identifies a specific revision of the `$LATEST` version.
    #
    # When you create a new bot alias, leave the `checksum` field blank. If
    # you specify a checksum you get a `BadRequestException` exception.
    #
    # When you want to update a bot alias, set the `checksum` field to the
    # checksum of the most recent revision of the `$LATEST` version. If you
    # don't specify the `checksum` field, or if the checksum does not match
    # the `$LATEST` version, you get a `PreconditionFailedException`
    # exception.
    member checksum : ::String, "checksum"

    # Settings for conversation logs for the alias.
    member conversation_logs : AWS::LexModelBuildingService::ConversationLogsRequest, "conversationLogs"

    # A list of tags to add to the bot alias. You can only add tags when you
    # create an alias, you can't use the `PutBotAlias` operation to update
    # the tags on a bot alias. To update tags, use the `TagResource`
    # operation.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutBotAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the alias.
    member name : ::String, "name"

    # A description of the alias.
    member description : ::String, "description"

    # The version of the bot that the alias points to.
    member bot_version : ::String, "botVersion"

    # The name of the bot that the alias points to.
    member bot_name : ::String, "botName"

    # The date that the bot alias was updated. When you create a resource,
    # the creation date and the last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the bot alias was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The checksum for the current version of the alias.
    member checksum : ::String, "checksum"

    # The settings that determine how Amazon Lex uses conversation logs for
    # the alias.
    member conversation_logs : AWS::LexModelBuildingService::ConversationLogsResponse, "conversationLogs"

    # A list of tags associated with a bot.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot. The name is *not* case sensitive.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A description of the bot.
    member description : ::String, "description"

    # An array of `Intent` objects. Each intent represents a command that a
    # user can express. For example, a pizza ordering bot might support an
    # OrderPizza intent. For more information, see how-it-works.
    member intents : ::Array(AWS::LexModelBuildingService::Intent), "intents"

    # Set to `true` to enable access to natural language understanding
    # improvements.
    #
    # When you set the `enableModelImprovements` parameter to `true` you can
    # use the `nluIntentConfidenceThreshold` parameter to configure
    # confidence scores. For more information, see [Confidence
    # Scores](https://docs.aws.amazon.com/lex/latest/dg/confidence-scores.html).
    #
    # You can only set the `enableModelImprovements` parameter in certain
    # Regions. If you set the parameter to `true`, your bot has access to
    # accuracy improvements.
    #
    # The Regions where you can set the `enableModelImprovements` parameter
    # to `true` are:
    #
    # - US East (N. Virginia) (us-east-1)
    # - US West (Oregon) (us-west-2)
    # - Asia Pacific (Sydney) (ap-southeast-2)
    # - EU (Ireland) (eu-west-1)
    #
    # In other Regions, the `enableModelImprovements` parameter is set to
    # `true` by default. In these Regions setting the parameter to `false`
    # throws a `ValidationException` exception.
    member enable_model_improvements : ::Bool, "enableModelImprovements"

    # Determines the threshold where Amazon Lex will insert the
    # `AMAZON.FallbackIntent`, `AMAZON.KendraSearchIntent`, or both when
    # returning alternative intents in a
    # [PostContent](https://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostContent.html)
    # or
    # [PostText](https://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostText.html)
    # response. `AMAZON.FallbackIntent` and `AMAZON.KendraSearchIntent` are
    # only inserted if they are configured for the bot.
    #
    # You must set the `enableModelImprovements` parameter to `true` to use
    # confidence scores in the following regions.
    #
    # - US East (N. Virginia) (us-east-1)
    # - US West (Oregon) (us-west-2)
    # - Asia Pacific (Sydney) (ap-southeast-2)
    # - EU (Ireland) (eu-west-1)
    #
    # In other Regions, the `enableModelImprovements` parameter is set to
    # `true` by default.
    #
    # For example, suppose a bot is configured with the confidence threshold
    # of 0.80 and the `AMAZON.FallbackIntent`. Amazon Lex returns three
    # alternative intents with the following confidence scores: IntentA
    # (0.70), IntentB (0.60), IntentC (0.50). The response from the
    # `PostText` operation would be:
    #
    # - AMAZON.FallbackIntent
    # - IntentA
    # - IntentB
    # - IntentC
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter

    # When Amazon Lex doesn't understand the user's intent, it uses this
    # message to get clarification. To specify how many times Amazon Lex
    # should repeat the clarification prompt, use the `maxAttempts` field.
    # If Amazon Lex still doesn't understand, it sends the message in the
    # `abortStatement` field.
    #
    # When you create a clarification prompt, make sure that it suggests the
    # correct response from the user. for example, for a bot that orders
    # pizza and drinks, you might create this clarification prompt: "What
    # would you like to do? You can say 'Order a pizza' or 'Order a drink.'"
    #
    # If you have defined a fallback intent, it will be invoked if the
    # clarification prompt is repeated the number of times defined in the
    # `maxAttempts` field. For more information, see
    # [AMAZON.FallbackIntent](https://docs.aws.amazon.com/lex/latest/dg/built-in-intent-fallback.html).
    #
    # If you don't define a clarification prompt, at runtime Amazon Lex will
    # return a 400 Bad Request exception in three cases:
    #
    # - Follow-up prompt - When the user responds to a follow-up prompt but
    #   does not provide an intent. For example, in response to a follow-up
    #   prompt that says "Would you like anything else today?" the user says
    #   "Yes." Amazon Lex will return a 400 Bad Request exception because it
    #   does not have a clarification prompt to send to the user to get an
    #   intent.
    # - Lambda function - When using a Lambda function, you return an
    #   `ElicitIntent` dialog type. Since Amazon Lex does not have a
    #   clarification prompt to get an intent from the user, it returns a
    #   400 Bad Request exception.
    # - PutSession operation - When using the `PutSession` operation, you
    #   send an `ElicitIntent` dialog type. Since Amazon Lex does not have a
    #   clarification prompt to get an intent from the user, it returns a
    #   400 Bad Request exception.
    member clarification_prompt : AWS::LexModelBuildingService::Prompt, "clarificationPrompt"

    # When Amazon Lex can't understand the user's input in context, it tries
    # to elicit the information a few times. After that, Amazon Lex sends
    # the message defined in `abortStatement` to the user, and then cancels
    # the conversation. To set the number of retries, use the
    # `valueElicitationPrompt` field for the slot type.
    #
    # For example, in a pizza ordering bot, Amazon Lex might ask a user
    # "What type of crust would you like?" If the user's response is not one
    # of the expected responses (for example, "thin crust, "deep dish,"
    # etc.), Amazon Lex tries to elicit a correct response a few more times.
    #
    # For example, in a pizza ordering application, `OrderPizza` might be
    # one of the intents. This intent might require the `CrustType` slot.
    # You specify the `valueElicitationPrompt` field when you create the
    # `CrustType` slot.
    #
    # If you have defined a fallback intent the cancel statement will not be
    # sent to the user, the fallback intent is used instead. For more
    # information, see
    # [AMAZON.FallbackIntent](https://docs.aws.amazon.com/lex/latest/dg/built-in-intent-fallback.html).
    member abort_statement : AWS::LexModelBuildingService::Statement, "abortStatement"

    # The maximum time in seconds that Amazon Lex retains the data gathered
    # in a conversation.
    #
    # A user interaction session remains active for the amount of time
    # specified. If no conversation occurs during this time, the session
    # expires and Amazon Lex deletes any data provided before the timeout.
    #
    # For example, suppose that a user chooses the OrderPizza intent, but
    # gets sidetracked halfway through placing an order. If the user doesn't
    # complete the order within the specified time, Amazon Lex discards the
    # slot information that it gathered, and the user must start over.
    #
    # If you don't include the `idleSessionTTLInSeconds` element in a
    # `PutBot` operation request, Amazon Lex uses the default value. This is
    # also true if the request replaces an existing bot.
    #
    # The default is 300 seconds (5 minutes).
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # The Amazon Polly voice ID that you want Amazon Lex to use for voice
    # interactions with the user. The locale configured for the voice must
    # match the locale of the bot. For more information, see [Voices in
    # Amazon
    # Polly](https://docs.aws.amazon.com/polly/latest/dg/voicelist.html) in
    # the *Amazon Polly Developer Guide*.
    member voice_id : ::String, "voiceId"

    # Identifies a specific revision of the `$LATEST` version.
    #
    # When you create a new bot, leave the `checksum` field blank. If you
    # specify a checksum you get a `BadRequestException` exception.
    #
    # When you want to update a bot, set the `checksum` field to the
    # checksum of the most recent revision of the `$LATEST` version. If you
    # don't specify the `checksum` field, or if the checksum does not match
    # the `$LATEST` version, you get a `PreconditionFailedException`
    # exception.
    member checksum : ::String, "checksum"

    # If you set the `processBehavior` element to `BUILD`, Amazon Lex builds
    # the bot so that it can be run. If you set the element to `SAVE` Amazon
    # Lex saves the bot, but doesn't build it.
    #
    # If you don't specify this value, the default value is `BUILD`.
    member process_behavior : (AWS::LexModelBuildingService::ProcessBehavior | ::String), "processBehavior", converter: AWS::LexModelBuildingService::Converters::ProcessBehavior

    # **Required.**
    # Specifies the target locale for the bot. Any intent used in the bot
    # must be compatible with the locale of the bot.
    #
    # The default is `en-US`.
    member locale : (AWS::LexModelBuildingService::Locale | ::String), "locale", converter: AWS::LexModelBuildingService::Converters::Locale, required: true

    # **Required.**
    # For each Amazon Lex bot created with the Amazon Lex Model Building
    # Service, you must specify whether your use of Amazon Lex is related to
    # a website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to the
    # Children's Online Privacy Protection Act (COPPA) by specifying `true`
    # or `false` in the `childDirected` field. By specifying `true` in the
    # `childDirected` field, you confirm that your use of Amazon Lex **is**
    # related to a website, program, or other application that is directed
    # or targeted, in whole or in part, to children under age 13 and subject
    # to COPPA. By specifying `false` in the `childDirected` field, you
    # confirm that your use of Amazon Lex **is not** related to a website,
    # program, or other application that is directed or targeted, in whole
    # or in part, to children under age 13 and subject to COPPA. You may not
    # specify a default value for the `childDirected` field that does not
    # accurately reflect whether your use of Amazon Lex is related to a
    # website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to COPPA.
    #
    # If your use of Amazon Lex relates to a website, program, or other
    # application that is directed in whole or in part, to children under
    # age 13, you must obtain any required verifiable parental consent under
    # COPPA. For information regarding the use of Amazon Lex in connection
    # with websites, programs, or other applications that are directed or
    # targeted, in whole or in part, to children under age 13, see the
    # [Amazon Lex FAQ.](https://aws.amazon.com/lex/faqs#data-security)
    member child_directed : ::Bool, "childDirected", required: true

    # When set to `true` user utterances are sent to Amazon Comprehend for
    # sentiment analysis. If you don't specify `detectSentiment`, the
    # default is `false`.
    member detect_sentiment : ::Bool, "detectSentiment"

    # When set to `true` a new numbered version of the bot is created. This
    # is the same as calling the `CreateBotVersion` operation. If you don't
    # specify `createVersion`, the default is `false`.
    member create_version : ::Bool, "createVersion"

    # A list of tags to add to the bot. You can only add tags when you
    # create a bot, you can't use the `PutBot` operation to update the tags
    # on a bot. To update tags, use the `TagResource` operation.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot.
    member name : ::String, "name"

    # A description of the bot.
    member description : ::String, "description"

    # An array of `Intent` objects. For more information, see PutBot.
    member intents : ::Array(AWS::LexModelBuildingService::Intent), "intents"

    # Indicates whether the bot uses accuracy improvements. `true` indicates
    # that the bot is using the improvements, otherwise, `false`.
    member enable_model_improvements : ::Bool, "enableModelImprovements"

    # The score that determines where Amazon Lex inserts the
    # `AMAZON.FallbackIntent`, `AMAZON.KendraSearchIntent`, or both when
    # returning alternative intents in a
    # [PostContent](https://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostContent.html)
    # or
    # [PostText](https://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostText.html)
    # response. `AMAZON.FallbackIntent` is inserted if the confidence score
    # for all intents is below this value. `AMAZON.KendraSearchIntent` is
    # only inserted if it is configured for the bot.
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter

    # The prompts that Amazon Lex uses when it doesn't understand the user's
    # intent. For more information, see PutBot.
    member clarification_prompt : AWS::LexModelBuildingService::Prompt, "clarificationPrompt"

    # The message that Amazon Lex uses to cancel a conversation. For more
    # information, see PutBot.
    member abort_statement : AWS::LexModelBuildingService::Statement, "abortStatement"

    # When you send a request to create a bot with `processBehavior` set to
    # `BUILD`, Amazon Lex sets the `status` response element to `BUILDING`.
    #
    # In the `READY_BASIC_TESTING` state you can test the bot with user
    # inputs that exactly match the utterances configured for the bot's
    # intents and values in the slot types.
    #
    # If Amazon Lex can't build the bot, Amazon Lex sets `status` to
    # `FAILED`. Amazon Lex returns the reason for the failure in the
    # `failureReason` response element.
    #
    # When you set `processBehavior` to `SAVE`, Amazon Lex sets the status
    # code to `NOT BUILT`.
    #
    # When the bot is in the `READY` state you can test and publish the bot.
    member status : (AWS::LexModelBuildingService::Status | ::String), "status", converter: AWS::LexModelBuildingService::Converters::Status

    # If `status` is `FAILED`, Amazon Lex provides the reason that it failed
    # to build the bot.
    member failure_reason : ::String, "failureReason"

    # The date that the bot was updated. When you create a resource, the
    # creation date and last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the bot was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The maximum length of time that Amazon Lex retains the data gathered
    # in a conversation. For more information, see PutBot.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # The Amazon Polly voice ID that Amazon Lex uses for voice interaction
    # with the user. For more information, see PutBot.
    member voice_id : ::String, "voiceId"

    # Checksum of the bot that you created.
    member checksum : ::String, "checksum"

    # The version of the bot. For a new bot, the version is always
    # `$LATEST`.
    member version : ::String, "version"

    # The target locale for the bot.
    member locale : (AWS::LexModelBuildingService::Locale | ::String), "locale", converter: AWS::LexModelBuildingService::Converters::Locale

    # For each Amazon Lex bot created with the Amazon Lex Model Building
    # Service, you must specify whether your use of Amazon Lex is related to
    # a website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to the
    # Children's Online Privacy Protection Act (COPPA) by specifying `true`
    # or `false` in the `childDirected` field. By specifying `true` in the
    # `childDirected` field, you confirm that your use of Amazon Lex **is**
    # related to a website, program, or other application that is directed
    # or targeted, in whole or in part, to children under age 13 and subject
    # to COPPA. By specifying `false` in the `childDirected` field, you
    # confirm that your use of Amazon Lex **is not** related to a website,
    # program, or other application that is directed or targeted, in whole
    # or in part, to children under age 13 and subject to COPPA. You may not
    # specify a default value for the `childDirected` field that does not
    # accurately reflect whether your use of Amazon Lex is related to a
    # website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to COPPA.
    #
    # If your use of Amazon Lex relates to a website, program, or other
    # application that is directed in whole or in part, to children under
    # age 13, you must obtain any required verifiable parental consent under
    # COPPA. For information regarding the use of Amazon Lex in connection
    # with websites, programs, or other applications that are directed or
    # targeted, in whole or in part, to children under age 13, see the
    # [Amazon Lex FAQ.](https://aws.amazon.com/lex/faqs#data-security)
    member child_directed : ::Bool, "childDirected"

    # `True` if a new version of the bot was created. If the `createVersion`
    # field was not specified in the request, the `createVersion` field is
    # set to false in the response.
    member create_version : ::Bool, "createVersion"

    # `true` if the bot is configured to send user utterances to Amazon
    # Comprehend for sentiment analysis. If the `detectSentiment` field was
    # not specified in the request, the `detectSentiment` field is `false`
    # in the response.
    member detect_sentiment : ::Bool, "detectSentiment"

    # A list of tags associated with the bot.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent. The name is *not* case sensitive.
    #
    # The name can't match a built-in intent name, or a built-in intent name
    # with "AMAZON." removed. For example, because there is a built-in
    # intent called `AMAZON.HelpIntent`, you can't create a custom intent
    # called `HelpIntent`.
    #
    # For a list of built-in intents, see [Standard Built-in
    # Intents](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/standard-intents)
    # in the *Alexa Skills Kit*.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A description of the intent.
    member description : ::String, "description"

    # An array of intent slots. At runtime, Amazon Lex elicits required slot
    # values from the user using prompts defined in the slots. For more
    # information, see how-it-works.
    member slots : ::Array(AWS::LexModelBuildingService::Slot), "slots"

    # An array of utterances (strings) that a user might say to signal the
    # intent. For example, "I want {PizzaSize} pizza", "Order {Quantity}
    # {PizzaSize} pizzas".
    #
    # In each utterance, a slot name is enclosed in curly braces.
    member sample_utterances : ::Array(::String), "sampleUtterances"

    # Prompts the user to confirm the intent. This question should have a
    # yes or no answer.
    #
    # Amazon Lex uses this prompt to ensure that the user acknowledges that
    # the intent is ready for fulfillment. For example, with the
    # `OrderPizza` intent, you might want to confirm that the order is
    # correct before placing it. For other intents, such as intents that
    # simply respond to user questions, you might not need to ask the user
    # for confirmation before providing the information.
    #
    # **Note:**
    #
    # You you must provide both the `rejectionStatement` and the
    # `confirmationPrompt`, or neither.
    member confirmation_prompt : AWS::LexModelBuildingService::Prompt, "confirmationPrompt"

    # When the user answers "no" to the question defined in
    # `confirmationPrompt`, Amazon Lex responds with this statement to
    # acknowledge that the intent was canceled.
    #
    # **Note:**
    #
    # You must provide both the `rejectionStatement` and the
    # `confirmationPrompt`, or neither.
    member rejection_statement : AWS::LexModelBuildingService::Statement, "rejectionStatement"

    # Amazon Lex uses this prompt to solicit additional activity after
    # fulfilling an intent. For example, after the `OrderPizza` intent is
    # fulfilled, you might prompt the user to order a drink.
    #
    # The action that Amazon Lex takes depends on the user's response, as
    # follows:
    #
    # - If the user says "Yes" it responds with the clarification prompt
    #   that is configured for the bot.
    # - if the user says "Yes" and continues with an utterance that triggers
    #   an intent it starts a conversation for the intent.
    # - If the user says "No" it responds with the rejection statement
    #   configured for the the follow-up prompt.
    # - If it doesn't recognize the utterance it repeats the follow-up
    #   prompt again.
    #
    # The `followUpPrompt` field and the `conclusionStatement` field are
    # mutually exclusive. You can specify only one.
    member follow_up_prompt : AWS::LexModelBuildingService::FollowUpPrompt, "followUpPrompt"

    # The statement that you want Amazon Lex to convey to the user after the
    # intent is successfully fulfilled by the Lambda function.
    #
    # This element is relevant only if you provide a Lambda function in the
    # `fulfillmentActivity`. If you return the intent to the client
    # application, you can't specify this element.
    #
    # **Note:**
    #
    # The `followUpPrompt` and `conclusionStatement` are mutually exclusive.
    # You can specify only one.
    member conclusion_statement : AWS::LexModelBuildingService::Statement, "conclusionStatement"

    # Specifies a Lambda function to invoke for each user input. You can
    # invoke this Lambda function to personalize user interaction.
    #
    # For example, suppose your bot determines that the user is John. Your
    # Lambda function might retrieve John's information from a backend
    # database and prepopulate some of the values. For example, if you find
    # that John is gluten intolerant, you might set the corresponding intent
    # slot, `GlutenIntolerant`, to true. You might find John's phone number
    # and set the corresponding session attribute.
    member dialog_code_hook : AWS::LexModelBuildingService::CodeHook, "dialogCodeHook"

    # Required. Describes how the intent is fulfilled. For example, after a
    # user provides all of the information for a pizza order,
    # `fulfillmentActivity` defines how the bot places an order with a local
    # pizza store.
    #
    # You might configure Amazon Lex to return all of the intent information
    # to the client application, or direct it to invoke a Lambda function
    # that can process the intent (for example, place an order with a
    # pizzeria).
    member fulfillment_activity : AWS::LexModelBuildingService::FulfillmentActivity, "fulfillmentActivity"

    # A unique identifier for the built-in intent to base this intent on. To
    # find the signature for an intent, see [Standard Built-in
    # Intents](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/standard-intents)
    # in the *Alexa Skills Kit*.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # Identifies a specific revision of the `$LATEST` version.
    #
    # When you create a new intent, leave the `checksum` field blank. If you
    # specify a checksum you get a `BadRequestException` exception.
    #
    # When you want to update a intent, set the `checksum` field to the
    # checksum of the most recent revision of the `$LATEST` version. If you
    # don't specify the `checksum` field, or if the checksum does not match
    # the `$LATEST` version, you get a `PreconditionFailedException`
    # exception.
    member checksum : ::String, "checksum"

    # When set to `true` a new numbered version of the intent is created.
    # This is the same as calling the `CreateIntentVersion` operation. If
    # you do not specify `createVersion`, the default is `false`.
    member create_version : ::Bool, "createVersion"

    # Configuration information required to use the
    # `AMAZON.KendraSearchIntent` intent to connect to an Amazon Kendra
    # index. For more information, see
    # [AMAZON.KendraSearchIntent](http://docs.aws.amazon.com/lex/latest/dg/built-in-intent-kendra-search.html).
    member kendra_configuration : AWS::LexModelBuildingService::KendraConfiguration, "kendraConfiguration"

    # An array of `InputContext` objects that lists the contexts that must
    # be active for Amazon Lex to choose the intent in a conversation with
    # the user.
    member input_contexts : ::Array(AWS::LexModelBuildingService::InputContext), "inputContexts"

    # An array of `OutputContext` objects that lists the contexts that the
    # intent activates when the intent is fulfilled.
    member output_contexts : ::Array(AWS::LexModelBuildingService::OutputContext), "outputContexts"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the intent.
    member name : ::String, "name"

    # A description of the intent.
    member description : ::String, "description"

    # An array of intent slots that are configured for the intent.
    member slots : ::Array(AWS::LexModelBuildingService::Slot), "slots"

    # An array of sample utterances that are configured for the intent.
    member sample_utterances : ::Array(::String), "sampleUtterances"

    # If defined in the intent, Amazon Lex prompts the user to confirm the
    # intent before fulfilling it.
    member confirmation_prompt : AWS::LexModelBuildingService::Prompt, "confirmationPrompt"

    # If the user answers "no" to the question defined in
    # `confirmationPrompt` Amazon Lex responds with this statement to
    # acknowledge that the intent was canceled.
    member rejection_statement : AWS::LexModelBuildingService::Statement, "rejectionStatement"

    # If defined in the intent, Amazon Lex uses this prompt to solicit
    # additional user activity after the intent is fulfilled.
    member follow_up_prompt : AWS::LexModelBuildingService::FollowUpPrompt, "followUpPrompt"

    # After the Lambda function specified in the`fulfillmentActivity`intent
    # fulfills the intent, Amazon Lex conveys this statement to the user.
    member conclusion_statement : AWS::LexModelBuildingService::Statement, "conclusionStatement"

    # If defined in the intent, Amazon Lex invokes this Lambda function for
    # each user input.
    member dialog_code_hook : AWS::LexModelBuildingService::CodeHook, "dialogCodeHook"

    # If defined in the intent, Amazon Lex invokes this Lambda function to
    # fulfill the intent after the user provides all of the information
    # required by the intent.
    member fulfillment_activity : AWS::LexModelBuildingService::FulfillmentActivity, "fulfillmentActivity"

    # A unique identifier for the built-in intent that this intent is based
    # on.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # The date that the intent was updated. When you create a resource, the
    # creation date and last update dates are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the intent was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the intent. For a new intent, the version is always
    # `$LATEST`.
    member version : ::String, "version"

    # Checksum of the `$LATEST`version of the intent created or updated.
    member checksum : ::String, "checksum"

    # `True` if a new version of the intent was created. If the
    # `createVersion` field was not specified in the request, the
    # `createVersion` field is set to false in the response.
    member create_version : ::Bool, "createVersion"

    # Configuration information, if any, required to connect to an Amazon
    # Kendra index and use the `AMAZON.KendraSearchIntent` intent.
    member kendra_configuration : AWS::LexModelBuildingService::KendraConfiguration, "kendraConfiguration"

    # An array of `InputContext` objects that lists the contexts that must
    # be active for Amazon Lex to choose the intent in a conversation with
    # the user.
    member input_contexts : ::Array(AWS::LexModelBuildingService::InputContext), "inputContexts"

    # An array of `OutputContext` objects that lists the contexts that the
    # intent activates when the intent is fulfilled.
    member output_contexts : ::Array(AWS::LexModelBuildingService::OutputContext), "outputContexts"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutSlotTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot type. The name is *not* case sensitive.
    #
    # The name can't match a built-in slot type name, or a built-in slot
    # type name with "AMAZON." removed. For example, because there is a
    # built-in slot type called `AMAZON.DATE`, you can't create a custom
    # slot type called `DATE`.
    #
    # For a list of built-in slot types, see [Slot Type
    # Reference](https://developer.amazon.com/public/solutions/alexa/alexa-skills-kit/docs/built-in-intent-ref/slot-type-reference)
    # in the *Alexa Skills Kit*.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # A description of the slot type.
    member description : ::String, "description"

    # A list of `EnumerationValue` objects that defines the values that the
    # slot type can take. Each value can have a list of `synonyms`, which
    # are additional values that help train the machine learning model about
    # the values that it resolves for a slot.
    #
    # A regular expression slot type doesn't require enumeration values. All
    # other slot types require a list of enumeration values.
    #
    # When Amazon Lex resolves a slot value, it generates a resolution list
    # that contains up to five possible values for the slot. If you are
    # using a Lambda function, this resolution list is passed to the
    # function. If you are not using a Lambda function you can choose to
    # return the value that the user entered or the first value in the
    # resolution list as the slot value. The `valueSelectionStrategy` field
    # indicates the option to use.
    member enumeration_values : ::Array(AWS::LexModelBuildingService::EnumerationValue), "enumerationValues"

    # Identifies a specific revision of the `$LATEST` version.
    #
    # When you create a new slot type, leave the `checksum` field blank. If
    # you specify a checksum you get a `BadRequestException` exception.
    #
    # When you want to update a slot type, set the `checksum` field to the
    # checksum of the most recent revision of the `$LATEST` version. If you
    # don't specify the `checksum` field, or if the checksum does not match
    # the `$LATEST` version, you get a `PreconditionFailedException`
    # exception.
    member checksum : ::String, "checksum"

    # Determines the slot resolution strategy that Amazon Lex uses to return
    # slot type values. The field can be set to one of the following values:
    #
    # - `ORIGINAL_VALUE` - Returns the value entered by the user, if the
    #   user value is similar to the slot value.
    # - `TOP_RESOLUTION` - If there is a resolution list for the slot,
    #   return the first value in the resolution list as the slot type
    #   value. If there is no resolution list, null is returned.
    #
    # If you don't specify the `valueSelectionStrategy`, the default is
    # `ORIGINAL_VALUE`.
    member value_selection_strategy : (AWS::LexModelBuildingService::SlotValueSelectionStrategy | ::String), "valueSelectionStrategy", converter: AWS::LexModelBuildingService::Converters::SlotValueSelectionStrategy

    # When set to `true` a new numbered version of the slot type is created.
    # This is the same as calling the `CreateSlotTypeVersion` operation. If
    # you do not specify `createVersion`, the default is `false`.
    member create_version : ::Bool, "createVersion"

    # The built-in slot type used as the parent of the slot type. When you
    # define a parent slot type, the new slot type has all of the same
    # configuration as the parent.
    #
    # Only `AMAZON.AlphaNumeric` is supported.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # Configuration information that extends the parent built-in slot type.
    # The configuration is added to the settings for the parent slot type.
    member slot_type_configurations : ::Array(AWS::LexModelBuildingService::SlotTypeConfiguration), "slotTypeConfigurations"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class PutSlotTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the slot type.
    member name : ::String, "name"

    # A description of the slot type.
    member description : ::String, "description"

    # A list of `EnumerationValue` objects that defines the values that the
    # slot type can take.
    member enumeration_values : ::Array(AWS::LexModelBuildingService::EnumerationValue), "enumerationValues"

    # The date that the slot type was updated. When you create a slot type,
    # the creation date and last update date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the slot type was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the slot type. For a new slot type, the version is
    # always `$LATEST`.
    member version : ::String, "version"

    # Checksum of the `$LATEST` version of the slot type.
    member checksum : ::String, "checksum"

    # The slot resolution strategy that Amazon Lex uses to determine the
    # value of the slot. For more information, see PutSlotType.
    member value_selection_strategy : (AWS::LexModelBuildingService::SlotValueSelectionStrategy | ::String), "valueSelectionStrategy", converter: AWS::LexModelBuildingService::Converters::SlotValueSelectionStrategy

    # `True` if a new version of the slot type was created. If the
    # `createVersion` field was not specified in the request, the
    # `createVersion` field is set to false in the response.
    member create_version : ::Bool, "createVersion"

    # The built-in slot type used as the parent of the slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # Configuration information that extends the parent built-in slot type.
    member slot_type_configurations : ::Array(AWS::LexModelBuildingService::SlotTypeConfiguration), "slotTypeConfigurations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ReferenceType, ReferenceType,
    {Intent, "Intent", ""},
    {Bot, "Bot", ""},
    {Botalias, "BotAlias", ""},
    {Botchannel, "BotChannel", ""},
  )

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member reference_type : (AWS::LexModelBuildingService::ReferenceType | ::String), "referenceType", converter: AWS::LexModelBuildingService::Converters::ReferenceType

    member example_reference : AWS::LexModelBuildingService::ResourceReference, "exampleReference"

    define_shape_methods
  end

  # The resource that you are attempting to delete is referred to by another
  # resource. Use this information to remove references to the resource that
  # you are trying to delete.
  #
  # The body of the exception contains a JSON object that describes the
  # resource.
  #
  # `{ "resourceType": BOT | BOTALIAS | BOTCHANNEL | INTENT,`
  #
  # `"resourceReference": {`
  #
  # `"name": string, "version": string } }`
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload
  end

  # Describes the resource that refers to the resource that you are
  # attempting to delete. This object is returned as part of the
  # `ResourceInUseException` exception.
  class ResourceReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource that is using the resource that you are
    # trying to delete.
    member name : ::String, "name"

    # The version of the resource that is using the resource that you are
    # trying to delete.
    member version : ::String, "version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::ResourceType, ResourceType,
    {Bot, "BOT", ""},
    {Intent, "INTENT", ""},
    {SlotType, "SLOT_TYPE", ""},
  )

  # Identifies the version of a specific slot.
  class Slot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies whether the slot is required or optional.
    member slot_constraint : (AWS::LexModelBuildingService::SlotConstraint | ::String), "slotConstraint", converter: AWS::LexModelBuildingService::Converters::SlotConstraint, required: true

    # A description of the slot.
    member description : ::String, "description"

    # The type of the slot, either a custom slot type that you defined or
    # one of the built-in slot types.
    member slot_type : ::String, "slotType"

    # The version of the slot type.
    member slot_type_version : ::String, "slotTypeVersion"

    # The prompt that Amazon Lex uses to elicit the slot value from the
    # user.
    member value_elicitation_prompt : AWS::LexModelBuildingService::Prompt, "valueElicitationPrompt"

    # Directs Amazon Lex the order in which to elicit this slot value from
    # the user. For example, if the intent has two slots with priorities 1
    # and 2, AWS Amazon Lex first elicits a value for the slot with priority
    # 1.
    #
    # If multiple slots share the same priority, the order in which Amazon
    # Lex elicits values is arbitrary.
    member priority : ::Int32, "priority"

    # If you know a specific pattern with which users might respond to an
    # Amazon Lex request for a slot value, you can provide those utterances
    # to improve accuracy. This is optional. In most cases, Amazon Lex is
    # capable of understanding user utterances.
    member sample_utterances : ::Array(::String), "sampleUtterances"

    # A set of possible responses for the slot type used by text-based
    # clients. A user chooses an option from the response card, instead of
    # using text to reply.
    member response_card : ::String, "responseCard"

    # Determines whether a slot is obfuscated in conversation logs and
    # stored utterances. When you obfuscate a slot, the value is replaced by
    # the slot name in curly braces ({}). For example, if the slot name is
    # "full_name", obfuscated values are replaced with "{full_name}". For
    # more information, see [Slot
    # Obfuscation](https://docs.aws.amazon.com/lex/latest/dg/how-obfuscate.html).
    member obfuscation_setting : (AWS::LexModelBuildingService::ObfuscationSetting | ::String), "obfuscationSetting", converter: AWS::LexModelBuildingService::Converters::ObfuscationSetting

    # A list of default values for the slot. Default values are used when
    # Amazon Lex hasn't determined a value for a slot. You can specify
    # default values from context variables, session attributes, and defined
    # values.
    member default_value_spec : AWS::LexModelBuildingService::SlotDefaultValueSpec, "defaultValueSpec"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::SlotConstraint, SlotConstraint,
    {Required, "Required", ""},
    {Optional, "Optional", ""},
  )

  # A default value for a slot.
  class SlotDefaultValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The default value for the slot. You can specify one of the following:
    #
    # - `#context-name.slot-name` - The slot value "slot-name" in the
    #   context "context-name."
    # - `{attribute}` - The slot value of the session attribute "attribute."
    # - `'value'` - The discrete value "value."
    member default_value : ::String, "defaultValue", required: true

    define_shape_methods
  end

  # Contains the default values for a slot. Default values are used when
  # Amazon Lex hasn't determined a value for a slot.
  class SlotDefaultValueSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The default values for a slot. You can specify more than one default.
    # For example, you can specify a default value to use from a matching
    # context variable, a session attribute, or a fixed value.
    #
    # The default value chosen is selected based on the order that you
    # specify them in the list. For example, if you specify a context
    # variable and a fixed value in that order, Amazon Lex uses the context
    # variable if it is available, else it uses the fixed value.
    member default_value_list : ::Array(AWS::LexModelBuildingService::SlotDefaultValue), "defaultValueList", required: true

    define_shape_methods
  end

  # Provides configuration information for a slot type.
  class SlotTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A regular expression used to validate the value of a slot.
    member regex_configuration : AWS::LexModelBuildingService::SlotTypeRegexConfiguration, "regexConfiguration"

    define_shape_methods
  end

  # Provides information about a slot type..
  class SlotTypeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the slot type.
    member name : ::String, "name"

    # A description of the slot type.
    member description : ::String, "description"

    # The date that the slot type was updated. When you create a resource,
    # the creation date and last updated date are the same.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the slot type was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    # The version of the slot type.
    member version : ::String, "version"

    define_shape_methods
  end

  # Provides a regular expression used to validate the value of a slot.
  class SlotTypeRegexConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A regular expression used to validate the value of a slot.
    #
    # Use a standard regular expression. Amazon Lex supports the following
    # characters in the regular expression:
    #
    # - A-Z, a-z
    # - 0-9
    # - Unicode characters ("\ u")
    #
    # Represent Unicode characters with four digits, for example "\u0041" or
    # "\u005A".
    #
    # The following regular expression operators are not supported:
    #
    # - Infinite repeaters: *, +, or {x,} with no upper bound.
    # - Wild card (.)
    member pattern : ::String, "pattern", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::SlotValueSelectionStrategy, SlotValueSelectionStrategy,
    {OriginalValue, "ORIGINAL_VALUE", ""},
    {TopResolution, "TOP_RESOLUTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class StartImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A zip archive in binary format. The archive should contain one file, a
    # JSON file containing the resource to import. The resource should match
    # the type specified in the `resourceType` field.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # Specifies the type of resource to export. Each resource also exports
    # any resources that it depends on.
    #
    # - A bot exports dependent intents.
    # - An intent exports dependent slot types.
    member resource_type : (AWS::LexModelBuildingService::ResourceType | ::String), "resourceType", converter: AWS::LexModelBuildingService::Converters::ResourceType, required: true

    # **Required.**
    # Specifies the action that the `StartImport` operation should take when
    # there is an existing resource with the same name.
    #
    # - FAIL_ON_CONFLICT - The import operation is stopped on the first
    #   conflict between a resource in the import file and an existing
    #   resource. The name of the resource causing the conflict is in the
    #   `failureReason` field of the response to the `GetImport` operation.
    #   OVERWRITE_LATEST - The import operation proceeds even if there is a
    #   conflict with an existing resource. The $LASTEST version of the
    #   existing resource is overwritten with the data from the import file.
    member merge_strategy : (AWS::LexModelBuildingService::MergeStrategy | ::String), "mergeStrategy", converter: AWS::LexModelBuildingService::Converters::MergeStrategy, required: true

    # A list of tags to add to the imported bot. You can only add tags when
    # you import a bot, you can't add tags to an intent or slot type.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags"

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class StartImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name given to the import job.
    member name : ::String, "name"

    # The type of resource to import.
    member resource_type : (AWS::LexModelBuildingService::ResourceType | ::String), "resourceType", converter: AWS::LexModelBuildingService::Converters::ResourceType

    # The action to take when there is a merge conflict.
    member merge_strategy : (AWS::LexModelBuildingService::MergeStrategy | ::String), "mergeStrategy", converter: AWS::LexModelBuildingService::Converters::MergeStrategy

    # The identifier for the specific import job.
    member import_id : ::String, "importId"

    # The status of the import job. If the status is `FAILED`, you can get
    # the reason for the failure using the `GetImport` operation.
    member import_status : (AWS::LexModelBuildingService::ImportStatus | ::String), "importStatus", converter: AWS::LexModelBuildingService::Converters::ImportStatus

    # A list of tags added to the imported bot.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags"

    # A timestamp for the date and time that the import job was requested.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class StartMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Lex V1 bot that you are migrating to Amazon Lex
    # V2.
    member v1_bot_name : ::String, "v1BotName", required: true

    # **Required.**
    # The version of the bot to migrate to Amazon Lex V2. You can migrate
    # the `$LATEST` version as well as any numbered version.
    member v1_bot_version : ::String, "v1BotVersion", required: true

    # **Required.**
    # The name of the Amazon Lex V2 bot that you are migrating the Amazon
    # Lex V1 bot to.
    #
    # - If the Amazon Lex V2 bot doesn't exist, you must use the
    #   `CREATE_NEW` migration strategy.
    # - If the Amazon Lex V2 bot exists, you must use the `UPDATE_EXISTING`
    #   migration strategy to change the contents of the Amazon Lex V2 bot.
    member v2_bot_name : ::String, "v2BotName", required: true

    # **Required.**
    # The IAM role that Amazon Lex uses to run the Amazon Lex V2 bot.
    member v2_bot_role : ::String, "v2BotRole", required: true

    # **Required.**
    # The strategy used to conduct the migration.
    #
    # - `CREATE_NEW` - Creates a new Amazon Lex V2 bot and migrates the
    #   Amazon Lex V1 bot to the new bot.
    # - `UPDATE_EXISTING` - Overwrites the existing Amazon Lex V2 bot
    #   metadata and the locale being migrated. It doesn't change any other
    #   locales in the Amazon Lex V2 bot. If the locale doesn't exist, a new
    #   locale is created in the Amazon Lex V2 bot.
    member migration_strategy : (AWS::LexModelBuildingService::MigrationStrategy | ::String), "migrationStrategy", converter: AWS::LexModelBuildingService::Converters::MigrationStrategy, required: true

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class StartMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Lex V1 bot that you are migrating to Amazon Lex
    # V2.
    member v1_bot_name : ::String, "v1BotName"

    # The version of the bot to migrate to Amazon Lex V2.
    member v1_bot_version : ::String, "v1BotVersion"

    # The locale used for the Amazon Lex V1 bot.
    member v1_bot_locale : (AWS::LexModelBuildingService::Locale | ::String), "v1BotLocale", converter: AWS::LexModelBuildingService::Converters::Locale

    # The unique identifier for the Amazon Lex V2 bot.
    member v2_bot_id : ::String, "v2BotId"

    # The IAM role that Amazon Lex uses to run the Amazon Lex V2 bot.
    member v2_bot_role : ::String, "v2BotRole"

    # The unique identifier that Amazon Lex assigned to the migration.
    member migration_id : ::String, "migrationId"

    # The strategy used to conduct the migration.
    member migration_strategy : (AWS::LexModelBuildingService::MigrationStrategy | ::String), "migrationStrategy", converter: AWS::LexModelBuildingService::Converters::MigrationStrategy

    # The date and time that the migration started.
    member migration_timestamp : ::Time, "migrationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A collection of messages that convey information to the user. At
  # runtime, Amazon Lex selects the message to convey.
  class Statement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A collection of message objects.
    member messages : ::Array(AWS::LexModelBuildingService::Message), "messages", required: true

    # At runtime, if the client is using the
    # [PostText](http://docs.aws.amazon.com/lex/latest/dg/API_runtime_PostText.html)
    # API, Amazon Lex includes the response card in the response. It
    # substitutes all of the session attributes and slot values for
    # placeholders in the response card.
    member response_card : ::String, "responseCard"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::Status, Status,
    {Building, "BUILDING", ""},
    {Ready, "READY", ""},
    {ReadyBasicTesting, "READY_BASIC_TESTING", ""},
    {Failed, "FAILED", ""},
    {NotBuilt, "NOT_BUILT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelBuildingService::StatusType, StatusType,
    {Detected, "Detected", ""},
    {Missed, "Missed", ""},
  )

  # A list of key/value pairs that identify a bot, bot alias, or bot
  # channel. Tag keys and values can consist of Unicode letters, digits,
  # white space, and any of the following symbols: _ . : / = + - @.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key for the tag. Keys are not case-sensitive and must be unique.
    member key : ::String, "key", required: true

    # **Required.**
    # The value associated with a key. The value may be an empty string but
    # it can't be null.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot, bot alias, or bot channel
    # to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of tag keys to add to the resource. If a tag key already
    # exists, the existing value is replaced with the new value.
    member tags : ::Array(AWS::LexModelBuildingService::Tag), "tags", required: true

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove the tags
    # from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of tag keys to remove from the resource. If a tag key does not
    # exist on the resource, it is ignored.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # **Deprecated since 2025-09-08.** Amazon Lex V1 is deprecated. Use Amazon
  # Lex V2 instead.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides information about a single utterance that was made to your bot.
  class UtteranceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text that was entered by the user or the text representation of an
    # audio clip.
    member utterance_string : ::String, "utteranceString"

    # The number of times that the utterance was processed.
    member count : ::Int32, "count"

    # The total number of individuals that used the utterance.
    member distinct_users : ::Int32, "distinctUsers"

    # The date that the utterance was first recorded.
    member first_uttered_date : ::Time, "firstUtteredDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the utterance was last recorded.
    member last_uttered_date : ::Time, "lastUtteredDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides a list of utterances that have been made to a specific version
  # of your bot. The list contains a maximum of 100 utterances.
  class UtteranceList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the bot that processed the list.
    member bot_version : ::String, "botVersion"

    # One or more UtteranceData objects that contain information about the
    # utterances that have been made to a bot. The maximum number of object
    # is 100.
    member utterances : ::Array(AWS::LexModelBuildingService::UtteranceData), "utterances"

    define_shape_methods
  end
end
