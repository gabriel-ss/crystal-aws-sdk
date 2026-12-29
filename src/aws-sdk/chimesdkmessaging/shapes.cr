require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ChimeSDKMessaging
  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::AllowNotifications, AllowNotifications,
    {All, "ALL", ""},
    {None, "NONE", ""},
    {Filtered, "FILTERED", ""},
  )

  # Summary of the membership details of an `AppInstanceUser`.
  class AppInstanceUserMembershipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of `ChannelMembership`.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMembershipType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMembershipType

    # The time at which an `AppInstanceUser` last marked a channel as read.
    member read_marker_timestamp : ::Time, "ReadMarkerTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the SubChannel that the `AppInstanceUser` is a member of.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods
  end

  class AssociateChannelFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn", required: true

    # **Required.**
    # The `AppInstanceUserArn` of the user making the API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input parameters don't match the service's restrictions.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # The membership information, including member ARNs, the channel ARN, and
  # membership types.
  class BatchChannelMemberships
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the member who invited another member.
    member invited_by : AWS::ChimeSDKMessaging::Identity, "InvitedBy"

    # The membership types set for the channel members.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMembershipType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMembershipType

    # The users successfully added to the request.
    member members : ::Array(AWS::ChimeSDKMessaging::Identity), "Members"

    # The ARN of the channel to which you're adding members.
    member channel_arn : ::String, "ChannelArn"

    # The ID of the SubChannel.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invited_by="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", members="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ">"
    end
  end

  # A list of failed member ARNs, error codes, and error messages.
  class BatchCreateChannelMembershipError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `AppInstanceUserArn` of the member that the service couldn't add.
    member member_arn : ::String, "MemberArn"

    # The error code.
    member error_code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "ErrorCode", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class BatchCreateChannelMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel to which you're adding users or bots.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # The membership type of a user, `DEFAULT` or `HIDDEN`. Default members
    # are always returned as part of `ListChannelMemberships`. Hidden
    # members are only returned if the type filter in
    # `ListChannelMemberships` equals `HIDDEN`. Otherwise hidden members are
    # not returned. This is only supported by moderators.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMembershipType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMembershipType

    # **Required.**
    # The ARNs of the members you want to add to the channel. Only
    # `AppInstanceUsers` and `AppInstanceBots` can be added as a channel
    # member.
    member member_arns : ::Array(::String), "MemberArns", required: true

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when creating membership in a SubChannel for a moderator
    # in an elastic channel.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods
  end

  class BatchCreateChannelMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of channel memberships in the response.
    member batch_channel_memberships : AWS::ChimeSDKMessaging::BatchChannelMemberships, "BatchChannelMemberships"

    # If the action fails for one or more of the memberships in the request,
    # a list of the memberships is returned, along with error codes and
    # error messages.
    member errors : ::Array(AWS::ChimeSDKMessaging::BatchCreateChannelMembershipError), "Errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " batch_channel_memberships="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The details of a channel.
  class Channel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a channel.
    member name : ::String, "Name"

    # The ARN of a channel.
    member channel_arn : ::String, "ChannelArn"

    # The mode of the channel.
    member mode : (AWS::ChimeSDKMessaging::ChannelMode | ::String), "Mode", converter: AWS::ChimeSDKMessaging::Converters::ChannelMode

    # The channel's privacy setting.
    member privacy : (AWS::ChimeSDKMessaging::ChannelPrivacy | ::String), "Privacy", converter: AWS::ChimeSDKMessaging::Converters::ChannelPrivacy

    # The channel's metadata.
    member metadata : ::String, "Metadata"

    # The `AppInstanceUser` who created the channel.
    member created_by : AWS::ChimeSDKMessaging::Identity, "CreatedBy"

    # The time at which the `AppInstanceUser` created the channel.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a member sent the last message in the channel.
    member last_message_timestamp : ::Time, "LastMessageTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a channel was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn"

    # The attributes required to configure and create an elastic channel. An
    # elastic channel can support a maximum of 1-million members.
    member elastic_channel_configuration : AWS::ChimeSDKMessaging::ElasticChannelConfiguration, "ElasticChannelConfiguration"

    # Settings that control when a channel expires.
    member expiration_settings : AWS::ChimeSDKMessaging::ExpirationSettings, "ExpirationSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", privacy="
      @privacy.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", created_by="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_message_timestamp="
      @last_message_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", channel_flow_arn="
      @channel_flow_arn.inspect(io)
      io << ", elastic_channel_configuration="
      @elastic_channel_configuration.inspect(io)
      io << ", expiration_settings="
      @expiration_settings.inspect(io)
      io << ">"
    end
  end

  # Summary of details of a channel associated with channel flow.
  class ChannelAssociatedWithFlowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the channel flow.
    member name : ::String, "Name"

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The mode of the channel.
    member mode : (AWS::ChimeSDKMessaging::ChannelMode | ::String), "Mode", converter: AWS::ChimeSDKMessaging::Converters::ChannelMode

    # The channel's privacy setting.
    member privacy : (AWS::ChimeSDKMessaging::ChannelPrivacy | ::String), "Privacy", converter: AWS::ChimeSDKMessaging::Converters::ChannelPrivacy

    # The channel's metadata.
    member metadata : ::String, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", privacy="
      @privacy.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of a channel ban.
  class ChannelBan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The member being banned from the channel.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    # The ARN of the channel from which a member is being banned.
    member channel_arn : ::String, "ChannelArn"

    # The time at which the ban was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The `AppInstanceUser` who created the ban.
    member created_by : AWS::ChimeSDKMessaging::Identity, "CreatedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " member="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary of the details of a `ChannelBan`.
  class ChannelBanSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The member being banned from a channel.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " member="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of a channel flow.
  class ChannelFlow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn"

    # Information about the processor Lambda functions.
    member processors : ::Array(AWS::ChimeSDKMessaging::Processor), "Processors"

    # The name of the channel flow.
    member name : ::String, "Name"

    # The time at which the channel flow was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a channel flow was updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_flow_arn="
      @channel_flow_arn.inspect(io)
      io << ", processors="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ">"
    end
  end

  class ChannelFlowCallbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier passed to the processor by the service when invoked.
    # Use the identifier to call back the service.
    member callback_id : ::String, "CallbackId", required: true

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # When a processor determines that a message needs to be `DENIED`, pass
    # this parameter with a value of true.
    member delete_resource : ::Bool, "DeleteResource"

    # **Required.**
    # Stores information about the processed message.
    member channel_message : AWS::ChimeSDKMessaging::ChannelMessageCallback, "ChannelMessage", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @callback_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " callback_id="
      @callback_id.inspect(io)
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", delete_resource="
      @delete_resource.inspect(io)
      io << ", channel_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ChannelFlowCallbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The call back ID passed in the request.
    member callback_id : ::String, "CallbackId"

    define_shape_methods
  end

  # Summary of details of a channel flow.
  class ChannelFlowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn"

    # The name of the channel flow.
    member name : ::String, "Name"

    # Information about the processor Lambda functions.
    member processors : ::Array(AWS::ChimeSDKMessaging::Processor), "Processors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_flow_arn="
      @channel_flow_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", processors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of a channel member.
  class ChannelMembership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the member who invited another member.
    member invited_by : AWS::ChimeSDKMessaging::Identity, "InvitedBy"

    # The membership type set for the channel member.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMembershipType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMembershipType

    # The data of the channel member.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    # The ARN of the member's channel.
    member channel_arn : ::String, "ChannelArn"

    # The time at which the channel membership was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a channel membership was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the SubChannel that a user belongs to.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invited_by="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", member="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ">"
    end
  end

  # Summary of the channel membership details of an `AppInstanceUser`.
  class ChannelMembershipForAppInstanceUserSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the channel data for an `AppInstance`.
    member channel_summary : AWS::ChimeSDKMessaging::ChannelSummary, "ChannelSummary"

    # Returns the channel membership data for an `AppInstance`.
    member app_instance_user_membership_summary : AWS::ChimeSDKMessaging::AppInstanceUserMembershipSummary, "AppInstanceUserMembershipSummary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_summary="
      io << "[REDACTED]"
      io << ", app_instance_user_membership_summary="
      @app_instance_user_membership_summary.inspect(io)
      io << ">"
    end
  end

  # The channel membership preferences for an `AppInstanceUser`.
  class ChannelMembershipPreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The push notification configuration of a message.
    member push_notifications : AWS::ChimeSDKMessaging::PushNotificationPreferences, "PushNotifications"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " push_notifications="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary of the details of a `ChannelMembership`.
  class ChannelMembershipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A member's summary data.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " member="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ChannelMembershipType, ChannelMembershipType,
    {Default, "DEFAULT", ""},
    {Hidden, "HIDDEN", ""},
  )

  # The details of a message in a channel.
  class ChannelMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The ID of a message.
    member message_id : ::String, "MessageId"

    # The content of the channel message. For Amazon Lex V2 bot responses,
    # this field holds a list of messages originating from the bot. For more
    # information, refer to [Processing responses from an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member content : ::String, "Content"

    # The message metadata.
    member metadata : ::String, "Metadata"

    # The message type.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMessageType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMessageType

    # The time at which the message was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a message was edited.
    member last_edited_timestamp : ::Time, "LastEditedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a message was updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The message sender.
    member sender : AWS::ChimeSDKMessaging::Identity, "Sender"

    # Hides the content of a message.
    member redacted : ::Bool, "Redacted", default: false

    # The persistence setting for a channel message.
    member persistence : (AWS::ChimeSDKMessaging::ChannelMessagePersistenceType | ::String), "Persistence", converter: AWS::ChimeSDKMessaging::Converters::ChannelMessagePersistenceType

    # The status of the channel message.
    member status : AWS::ChimeSDKMessaging::ChannelMessageStatusStructure, "Status"

    # The attributes for the channel message. For Amazon Lex V2 bot
    # responses, the attributes are mapped to specific fields from the bot.
    # For more information, refer to [Processing responses from an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member message_attributes : ::Hash(::String, AWS::ChimeSDKMessaging::MessageAttributeValue), "MessageAttributes"

    # The ID of the SubChannel.
    member sub_channel_id : ::String, "SubChannelId"

    # The content type of the channel message. For Amazon Lex V2 bot
    # responses, the content type is `application/amz-chime-lex-msgs` for
    # success responses and `application/amz-chime-lex-error` for failure
    # responses. For more information, refer to [Processing responses from
    # an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member content_type : ::String, "ContentType"

    # The target of a message, a sender, a user, or a bot. Only the target
    # and the sender can view targeted messages. Only users who can see
    # targeted messages can take actions on them. However, administrators
    # can delete targeted messages that they can’t see.
    member target : ::Array(AWS::ChimeSDKMessaging::Target), "Target"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", message_id="
      @message_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_edited_timestamp="
      @last_edited_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", sender="
      io << "[REDACTED]"
      io << ", redacted="
      @redacted.inspect(io)
      io << ", persistence="
      @persistence.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message_attributes="
      io << "[REDACTED]"
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ", content_type="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ">"
    end
  end

  # Stores information about a callback.
  class ChannelMessageCallback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The message ID.
    member message_id : ::String, "MessageId", required: true

    # The message content. For Amazon Lex V2 bot responses, this field holds
    # a list of messages originating from the bot. For more information,
    # refer to [Processing responses from an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member content : ::String, "Content"

    # The message metadata.
    member metadata : ::String, "Metadata"

    # The push notification configuration of the message.
    member push_notification : AWS::ChimeSDKMessaging::PushNotificationConfiguration, "PushNotification"

    # The attributes for the channel message. For Amazon Lex V2 bot
    # responses, the attributes are mapped to specific fields from the bot.
    # For more information, refer to [Processing responses from an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member message_attributes : ::Hash(::String, AWS::ChimeSDKMessaging::MessageAttributeValue), "MessageAttributes"

    # The ID of the SubChannel.
    member sub_channel_id : ::String, "SubChannelId"

    # The content type of the call-back message. For Amazon Lex V2 bot
    # responses, the content type is `application/amz-chime-lex-msgs` for
    # success responses and `application/amz-chime-lex-error` for failure
    # responses. For more information, refer to [Processing responses from
    # an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member content_type : ::String, "ContentType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_id="
      @message_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", push_notification="
      io << "[REDACTED]"
      io << ", message_attributes="
      io << "[REDACTED]"
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ", content_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ChannelMessagePersistenceType, ChannelMessagePersistenceType,
    {Persistent, "PERSISTENT", ""},
    {NonPersistent, "NON_PERSISTENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ChannelMessageStatus, ChannelMessageStatus,
    {Sent, "SENT", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {Denied, "DENIED", ""},
  )

  # Stores information about a message status.
  class ChannelMessageStatusStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message status value.
    member value : (AWS::ChimeSDKMessaging::ChannelMessageStatus | ::String), "Value", converter: AWS::ChimeSDKMessaging::Converters::ChannelMessageStatus

    # Contains more details about the message status.
    member detail : ::String, "Detail"

    define_shape_methods
  end

  # Summary of the messages in a `Channel`.
  class ChannelMessageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the message.
    member message_id : ::String, "MessageId"

    # The content of the channel message. For Amazon Lex V2 bot responses,
    # this field holds a list of messages originating from the bot. For more
    # information, refer to [Processing responses from an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member content : ::String, "Content"

    # The metadata of the message.
    member metadata : ::String, "Metadata"

    # The type of message.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMessageType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMessageType

    # The time at which the message summary was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a message was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which a message was last edited.
    member last_edited_timestamp : ::Time, "LastEditedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The message sender.
    member sender : AWS::ChimeSDKMessaging::Identity, "Sender"

    # Indicates whether a message was redacted.
    member redacted : ::Bool, "Redacted", default: false

    # The message status. The status value is `SENT` for messages sent to a
    # channel without a channel flow. For channels associated with channel
    # flow, the value determines the processing stage.
    member status : AWS::ChimeSDKMessaging::ChannelMessageStatusStructure, "Status"

    # The attributes for the channel message. For Amazon Lex V2 bot
    # responses, the attributes are mapped to specific fields from the bot.
    # For more information, refer to [Processing responses from an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member message_attributes : ::Hash(::String, AWS::ChimeSDKMessaging::MessageAttributeValue), "MessageAttributes"

    # The content type of the channel message listed in the summary. For
    # Amazon Lex V2 bot responses, the content type is
    # `application/amz-chime-lex-msgs` for success responses and
    # `application/amz-chime-lex-error` for failure responses. For more
    # information, refer to [Processing responses from an
    # AppInstanceBot](https://docs.aws.amazon.com/chime-sdk/latest/dg/appinstance-bots#process-response.html)
    # in the *Amazon Chime SDK Messaging Developer Guide*.
    member content_type : ::String, "ContentType"

    # The target of a message, a sender, a user, or a bot. Only the target
    # and the sender can view targeted messages. Only users who can see
    # targeted messages can take actions on them. However, administrators
    # can delete targeted messages that they can’t see.
    member target : ::Array(AWS::ChimeSDKMessaging::Target), "Target"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_id="
      @message_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", last_edited_timestamp="
      @last_edited_timestamp.inspect(io)
      io << ", sender="
      io << "[REDACTED]"
      io << ", redacted="
      @redacted.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message_attributes="
      io << "[REDACTED]"
      io << ", content_type="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ChannelMessageType, ChannelMessageType,
    {Standard, "STANDARD", ""},
    {Control, "CONTROL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ChannelMode, ChannelMode,
    {Unrestricted, "UNRESTRICTED", ""},
    {Restricted, "RESTRICTED", ""},
  )

  # Summary of the details of a moderated channel.
  class ChannelModeratedByAppInstanceUserSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary of the details of a `Channel`.
    member channel_summary : AWS::ChimeSDKMessaging::ChannelSummary, "ChannelSummary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of a channel moderator.
  class ChannelModerator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The moderator's data.
    member moderator : AWS::ChimeSDKMessaging::Identity, "Moderator"

    # The ARN of the moderator's channel.
    member channel_arn : ::String, "ChannelArn"

    # The time at which the moderator was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The `AppInstanceUser` who created the moderator.
    member created_by : AWS::ChimeSDKMessaging::Identity, "CreatedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " moderator="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary of the details of a `ChannelModerator`.
  class ChannelModeratorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data for a moderator.
    member moderator : AWS::ChimeSDKMessaging::Identity, "Moderator"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " moderator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ChannelPrivacy, ChannelPrivacy,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  # Summary of the details of a `Channel`.
  class ChannelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the channel.
    member name : ::String, "Name"

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The mode of the channel.
    member mode : (AWS::ChimeSDKMessaging::ChannelMode | ::String), "Mode", converter: AWS::ChimeSDKMessaging::Converters::ChannelMode

    # The privacy setting of the channel.
    member privacy : (AWS::ChimeSDKMessaging::ChannelPrivacy | ::String), "Privacy", converter: AWS::ChimeSDKMessaging::Converters::ChannelPrivacy

    # The metadata of the channel.
    member metadata : ::String, "Metadata"

    # The time at which the last persistent message visible to the caller in
    # a channel was sent.
    member last_message_timestamp : ::Time, "LastMessageTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", privacy="
      @privacy.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", last_message_timestamp="
      @last_message_timestamp.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateChannelBanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the ban request.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the member being banned.
    member member_arn : ::String, "MemberArn", required: true

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class CreateChannelBanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the response to the ban request.
    member channel_arn : ::String, "ChannelArn"

    # The `ChannelArn` and `BannedIdentity` of the member in the ban
    # response.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", member="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateChannelFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel flow request.
    member app_instance_arn : ::String, "AppInstanceArn", required: true

    # **Required.**
    # Information about the processor Lambda functions.
    member processors : ::Array(AWS::ChimeSDKMessaging::Processor), "Processors", required: true

    # **Required.**
    # The name of the channel flow.
    member name : ::String, "Name", required: true

    # The tags for the creation request.
    member tags : ::Array(AWS::ChimeSDKMessaging::Tag), "Tags"

    # **Required.**
    # The client token for the request. An Idempotency token.
    member client_request_token : ::String, "ClientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", processors="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateChannelFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn"

    define_shape_methods
  end

  class CreateChannelMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel to which you're adding users.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the member you want to add to the channel.
    member member_arn : ::String, "MemberArn", required: true

    # **Required.**
    # The membership type of a user, `DEFAULT` or `HIDDEN`. Default members
    # are always returned as part of `ListChannelMemberships`. Hidden
    # members are only returned if the type filter in
    # `ListChannelMemberships` equals `HIDDEN`. Otherwise hidden members are
    # not returned. This is only supported by moderators.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMembershipType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMembershipType, required: true

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when creating membership in a SubChannel for a moderator
    # in an elastic channel.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods
  end

  class CreateChannelMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The ARN and metadata of the member being added.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    # The ID of the SubChannel in the response.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", member="
      io << "[REDACTED]"
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ">"
    end
  end

  class CreateChannelModeratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the moderator.
    member channel_moderator_arn : ::String, "ChannelModeratorArn", required: true

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class CreateChannelModeratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The ARNs of the channel and the moderator.
    member channel_moderator : AWS::ChimeSDKMessaging::Identity, "ChannelModerator"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", channel_moderator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel request.
    member app_instance_arn : ::String, "AppInstanceArn", required: true

    # **Required.**
    # The name of the channel.
    member name : ::String, "Name", required: true

    # The channel mode: `UNRESTRICTED` or `RESTRICTED`. Administrators,
    # moderators, and channel members can add themselves and other members
    # to unrestricted channels. Only administrators and moderators can add
    # members to restricted channels.
    member mode : (AWS::ChimeSDKMessaging::ChannelMode | ::String), "Mode", converter: AWS::ChimeSDKMessaging::Converters::ChannelMode

    # The channel's privacy level: `PUBLIC` or `PRIVATE`. Private channels
    # aren't discoverable by users outside the channel. Public channels are
    # discoverable by anyone in the `AppInstance`.
    member privacy : (AWS::ChimeSDKMessaging::ChannelPrivacy | ::String), "Privacy", converter: AWS::ChimeSDKMessaging::Converters::ChannelPrivacy

    # The metadata of the creation request. Limited to 1KB and UTF-8.
    member metadata : ::String, "Metadata"

    # **Required.**
    # The client token for the request. An `Idempotency` token.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # The tags for the creation request.
    member tags : ::Array(AWS::ChimeSDKMessaging::Tag), "Tags"

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # An ID for the channel being created. If you do not specify an ID, a
    # UUID will be created for the channel.
    member channel_id : ::String, "ChannelId"

    # The ARNs of the channel members in the request.
    member member_arns : ::Array(::String), "MemberArns"

    # The ARNs of the channel moderators in the request.
    member moderator_arns : ::Array(::String), "ModeratorArns"

    # The attributes required to configure and create an elastic channel. An
    # elastic channel can support a maximum of 1-million users, excluding
    # moderators.
    member elastic_channel_configuration : AWS::ChimeSDKMessaging::ElasticChannelConfiguration, "ElasticChannelConfiguration"

    # Settings that control the interval after which the channel is
    # automatically deleted.
    member expiration_settings : AWS::ChimeSDKMessaging::ExpirationSettings, "ExpirationSettings"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", mode="
      @mode.inspect(io)
      io << ", privacy="
      @privacy.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ", channel_id="
      io << "[REDACTED]"
      io << ", member_arns="
      @member_arns.inspect(io)
      io << ", moderator_arns="
      @moderator_arns.inspect(io)
      io << ", elastic_channel_configuration="
      @elastic_channel_configuration.inspect(io)
      io << ", expiration_settings="
      @expiration_settings.inspect(io)
      io << ">"
    end
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    define_shape_methods
  end

  class DeleteChannelBanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel from which the `AppInstanceUser` was banned.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` that you want to reinstate.
    member member_arn : ::String, "MemberArn", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DeleteChannelFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelFlowArn"}

    define_shape_methods
  end

  class DeleteChannelMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel from which you want to remove the user.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the member that you're removing from the
    # channel.
    member member_arn : ::String, "MemberArn", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only for use by moderators.
    member sub_channel_id : ::String, "SubChannelId", ignore_serialize: true, http: {location: :query, wire: "sub-channel-id"}

    define_shape_methods
  end

  class DeleteChannelMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ID of the message being deleted.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when deleting messages in a SubChannel that the user
    # belongs to.
    member sub_channel_id : ::String, "SubChannelId", ignore_serialize: true, http: {location: :query, wire: "sub-channel-id"}

    define_shape_methods
  end

  class DeleteChannelModeratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the moderator being deleted.
    member channel_moderator_arn : ::String, "ChannelModeratorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelModeratorArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel being deleted.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DeleteMessagingStreamingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the streaming configurations being deleted.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class DescribeChannelBanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel from which the user is banned.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the member being banned.
    member member_arn : ::String, "MemberArn", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DescribeChannelBanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the ban.
    member channel_ban : AWS::ChimeSDKMessaging::ChannelBan, "ChannelBan"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_ban="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeChannelFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelFlowArn"}

    define_shape_methods
  end

  class DescribeChannelFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The channel flow details.
    member channel_flow : AWS::ChimeSDKMessaging::ChannelFlow, "ChannelFlow"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_flow="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeChannelMembershipForAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel to which the user belongs.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the user or bot in a channel.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :query, wire: "app-instance-user-arn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DescribeChannelMembershipForAppInstanceUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The channel to which a user belongs.
    member channel_membership : AWS::ChimeSDKMessaging::ChannelMembershipForAppInstanceUserSummary, "ChannelMembership"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_membership="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeChannelMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the member.
    member member_arn : ::String, "MemberArn", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request. The response contains an
    # `ElasticChannelConfiguration` object.
    #
    # **Note:**
    #
    # Only required to get a user’s SubChannel membership details.
    member sub_channel_id : ::String, "SubChannelId", ignore_serialize: true, http: {location: :query, wire: "sub-channel-id"}

    define_shape_methods
  end

  class DescribeChannelMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the membership.
    member channel_membership : AWS::ChimeSDKMessaging::ChannelMembership, "ChannelMembership"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_membership="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeChannelModeratedByAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the moderated channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the user or bot in the moderated channel.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :query, wire: "app-instance-user-arn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DescribeChannelModeratedByAppInstanceUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The moderated channel.
    member channel : AWS::ChimeSDKMessaging::ChannelModeratedByAppInstanceUserSummary, "Channel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeChannelModeratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the channel moderator.
    member channel_moderator_arn : ::String, "ChannelModeratorArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelModeratorArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DescribeChannelModeratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the channel moderator.
    member channel_moderator : AWS::ChimeSDKMessaging::ChannelModerator, "ChannelModerator"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_moderator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class DescribeChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The channel details.
    member channel : AWS::ChimeSDKMessaging::Channel, "Channel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateChannelFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelFlowArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the user making the API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  # The attributes required to configure and create an elastic channel. An
  # elastic channel can support a maximum of 1-million members.
  class ElasticChannelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of SubChannels that you want to allow in the
    # elastic channel.
    member maximum_sub_channels : ::Int32, "MaximumSubChannels", required: true

    # **Required.**
    # The maximum number of members allowed in a SubChannel.
    member target_memberships_per_sub_channel : ::Int32, "TargetMembershipsPerSubChannel", required: true

    # **Required.**
    # The minimum allowed percentage of TargetMembershipsPerSubChannel
    # users. Ceil of the calculated value is used in balancing members among
    # SubChannels of the elastic channel.
    member minimum_membership_percentage : ::Int32, "MinimumMembershipPercentage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ErrorCode, ErrorCode,
    {BadRequest, "BadRequest", ""},
    {Conflict, "Conflict", ""},
    {Forbidden, "Forbidden", ""},
    {NotFound, "NotFound", ""},
    {PreconditionFailed, "PreconditionFailed", ""},
    {ResourceLimitExceeded, "ResourceLimitExceeded", ""},
    {ServiceFailure, "ServiceFailure", ""},
    {AccessDenied, "AccessDenied", ""},
    {ServiceUnavailable, "ServiceUnavailable", ""},
    {Throttled, "Throttled", ""},
    {Throttling, "Throttling", ""},
    {Unauthorized, "Unauthorized", ""},
    {Unprocessable, "Unprocessable", ""},
    {VoiceConnectorGroupAssociationsExist, "VoiceConnectorGroupAssociationsExist", ""},
    {PhoneNumberAssociationsExist, "PhoneNumberAssociationsExist", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::ExpirationCriterion, ExpirationCriterion,
    {CreatedTimestamp, "CREATED_TIMESTAMP", ""},
    {LastMessageTimestamp, "LAST_MESSAGE_TIMESTAMP", ""},
  )

  # Settings that control the interval after which a channel is deleted.
  class ExpirationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The period in days after which the system automatically deletes a
    # channel.
    member expiration_days : ::Int32, "ExpirationDays", required: true

    # **Required.**
    # The conditions that must be met for a channel to expire.
    member expiration_criterion : (AWS::ChimeSDKMessaging::ExpirationCriterion | ::String), "ExpirationCriterion", converter: AWS::ChimeSDKMessaging::Converters::ExpirationCriterion, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::FallbackAction, FallbackAction,
    {Continue, "CONTINUE", ""},
    {Abort, "ABORT", ""},
  )

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client is permanently forbidden from making the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  class GetChannelMembershipPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the member retrieving the preferences.
    member member_arn : ::String, "MemberArn", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class GetChannelMembershipPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The details of a user.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    # The channel membership preferences for an `AppInstanceUser` .
    member preferences : AWS::ChimeSDKMessaging::ChannelMembershipPreferences, "Preferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", member="
      io << "[REDACTED]"
      io << ", preferences="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetChannelMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ID of the message.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when getting messages in a SubChannel that the user
    # belongs to.
    member sub_channel_id : ::String, "SubChannelId", ignore_serialize: true, http: {location: :query, wire: "sub-channel-id"}

    define_shape_methods
  end

  class GetChannelMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of and content in the message.
    member channel_message : AWS::ChimeSDKMessaging::ChannelMessage, "ChannelMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetChannelMessageStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ID of the message.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    # **Required.**
    # The `AppInstanceUserArn` of the user making the API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when getting message status in a SubChannel that the
    # user belongs to.
    member sub_channel_id : ::String, "SubChannelId", ignore_serialize: true, http: {location: :query, wire: "sub-channel-id"}

    define_shape_methods
  end

  class GetChannelMessageStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message status and details.
    member status : AWS::ChimeSDKMessaging::ChannelMessageStatusStructure, "Status"

    define_shape_methods
  end

  class GetMessagingSessionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of network for the messaging session endpoint. Either IPv4
    # only or dual-stack (IPv4 and IPv6).
    member network_type : (AWS::ChimeSDKMessaging::NetworkType | ::String), "NetworkType", converter: AWS::ChimeSDKMessaging::Converters::NetworkType, ignore_serialize: true, http: {location: :query, wire: "network-type"}

    define_shape_methods
  end

  class GetMessagingSessionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint returned in the response.
    member endpoint : AWS::ChimeSDKMessaging::MessagingSessionEndpoint, "Endpoint"

    define_shape_methods
  end

  class GetMessagingStreamingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the streaming configurations.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class GetMessagingStreamingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The streaming settings.
    member streaming_configurations : ::Array(AWS::ChimeSDKMessaging::StreamingConfiguration), "StreamingConfigurations"

    define_shape_methods
  end

  # The details of a user or bot.
  class Identity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN in an Identity.
    member arn : ::String, "Arn"

    # The name in an Identity.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::InvocationType, InvocationType,
    {Async, "ASYNC", ""},
  )

  # Stores metadata about a Lambda processor.
  class LambdaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Lambda message processing function.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Controls how the Lambda function is invoked.
    member invocation_type : (AWS::ChimeSDKMessaging::InvocationType | ::String), "InvocationType", converter: AWS::ChimeSDKMessaging::Converters::InvocationType, required: true

    define_shape_methods
  end

  class ListChannelBansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # The maximum number of bans that you want returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested bans are
    # returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ">"
    end
  end

  class ListChannelBansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The token passed by previous API calls until all requested bans are
    # returned.
    member next_token : ::String, "NextToken"

    # The information for each requested ban.
    member channel_bans : ::Array(AWS::ChimeSDKMessaging::ChannelBanSummary), "ChannelBans"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", channel_bans="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the app instance.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "app-instance-arn"}

    # The maximum number of channel flows that you want to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested channel
    # flows are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about each channel flow.
    member channel_flows : ::Array(AWS::ChimeSDKMessaging::ChannelFlowSummary), "ChannelFlows"

    # The token passed by previous API calls until all requested channels
    # are returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_flows="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelMembershipsForAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the user or bot.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, http: {location: :query, wire: "app-instance-user-arn"}

    # The maximum number of users that you want returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token returned from previous API requests until the number of
    # channel memberships is reached.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ">"
    end
  end

  class ListChannelMembershipsForAppInstanceUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information for the requested channel memberships.
    member channel_memberships : ::Array(AWS::ChimeSDKMessaging::ChannelMembershipForAppInstanceUserSummary), "ChannelMemberships"

    # The token passed by previous API calls until all requested users are
    # returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_memberships="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelMembershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of channel memberships that you want returned.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # The membership type of a user, `DEFAULT` or `HIDDEN`. Default members
    # are returned as part of `ListChannelMemberships` if no type is
    # specified. Hidden members are only returned if the type filter in
    # `ListChannelMemberships` equals `HIDDEN`.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMembershipType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMembershipType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The maximum number of channel memberships that you want returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested channel
    # memberships are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when listing a user's memberships in a particular
    # sub-channel of an elastic channel.
    member sub_channel_id : ::String, "SubChannelId", ignore_serialize: true, http: {location: :query, wire: "sub-channel-id"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ">"
    end
  end

  class ListChannelMembershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The information for the requested channel memberships.
    member channel_memberships : ::Array(AWS::ChimeSDKMessaging::ChannelMembershipSummary), "ChannelMemberships"

    # The token passed by previous API calls until all requested channel
    # memberships are returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", channel_memberships="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # The order in which you want messages sorted. Default is Descending,
    # based on time created.
    member sort_order : (AWS::ChimeSDKMessaging::SortOrder | ::String), "SortOrder", converter: AWS::ChimeSDKMessaging::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sort-order"}

    # The initial or starting time stamp for your requested messages.
    member not_before : ::Time, "NotBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "not-before"}

    # The final or ending time stamp for your requested messages.
    member not_after : ::Time, "NotAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "not-after"}

    # The maximum number of messages that you want returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested messages
    # are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when listing the messages in a SubChannel that the user
    # belongs to.
    member sub_channel_id : ::String, "SubChannelId", ignore_serialize: true, http: {location: :query, wire: "sub-channel-id"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", sort_order="
      @sort_order.inspect(io)
      io << ", not_before="
      @not_before.inspect(io)
      io << ", not_after="
      @not_after.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ">"
    end
  end

  class ListChannelMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel containing the requested messages.
    member channel_arn : ::String, "ChannelArn"

    # The token passed by previous API calls until all requested messages
    # are returned.
    member next_token : ::String, "NextToken"

    # The information about, and content of, each requested message.
    member channel_messages : ::Array(AWS::ChimeSDKMessaging::ChannelMessageSummary), "ChannelMessages"

    # The ID of the SubChannel in the response.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", channel_messages="
      io << "[REDACTED]"
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ">"
    end
  end

  class ListChannelModeratorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # The maximum number of moderators that you want returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested moderators
    # are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ">"
    end
  end

  class ListChannelModeratorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The token passed by previous API calls until all requested moderators
    # are returned.
    member next_token : ::String, "NextToken"

    # The information about and names of each moderator.
    member channel_moderators : ::Array(AWS::ChimeSDKMessaging::ChannelModeratorSummary), "ChannelModerators"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", channel_moderators="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelsAssociatedWithChannelFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn", ignore_serialize: true, required: true, http: {location: :query, wire: "channel-flow-arn"}

    # The maximum number of channels that you want to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested channels
    # are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_flow_arn="
      @channel_flow_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelsAssociatedWithChannelFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about each channel.
    member channels : ::Array(AWS::ChimeSDKMessaging::ChannelAssociatedWithFlowSummary), "Channels"

    # The token passed by previous API calls until all requested channels
    # are returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channels="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelsModeratedByAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the user or bot in the moderated channel.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, http: {location: :query, wire: "app-instance-user-arn"}

    # The maximum number of channels in the request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token returned from previous API requests until the number of
    # channels moderated by the user is reached.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ">"
    end
  end

  class ListChannelsModeratedByAppInstanceUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The moderated channels in the request.
    member channels : ::Array(AWS::ChimeSDKMessaging::ChannelModeratedByAppInstanceUserSummary), "Channels"

    # The token returned from previous API requests until the number of
    # channels moderated by the user is reached.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channels="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "app-instance-arn"}

    # The privacy setting. `PUBLIC` retrieves all the public channels.
    # `PRIVATE` retrieves private channels. Only an `AppInstanceAdmin` can
    # retrieve private channels.
    member privacy : (AWS::ChimeSDKMessaging::ChannelPrivacy | ::String), "Privacy", converter: AWS::ChimeSDKMessaging::Converters::ChannelPrivacy, ignore_serialize: true, http: {location: :query, wire: "privacy"}

    # The maximum number of channels that you want to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested channels
    # are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", privacy="
      @privacy.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ">"
    end
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information about each channel.
    member channels : ::Array(AWS::ChimeSDKMessaging::ChannelSummary), "Channels"

    # The token returned from previous API requests until the number of
    # channels is reached.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channels="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListSubChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of elastic channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The `AppInstanceUserArn` of the user making the API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The maximum number of sub-channels that you want to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested
    # sub-channels are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListSubChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of elastic channel.
    member channel_arn : ::String, "ChannelArn"

    # The information about each sub-channel.
    member sub_channels : ::Array(AWS::ChimeSDKMessaging::SubChannelSummary), "SubChannels"

    # The token passed by previous API calls until all requested
    # sub-channels are returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", sub_channels="
      @sub_channels.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag key-value pairs.
    member tags : ::Array(AWS::ChimeSDKMessaging::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A list of message attribute values.
  class MessageAttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The strings in a message attribute value.
    member string_values : ::Array(::String), "StringValues"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " string_values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::MessagingDataType, MessagingDataType,
    {Channel, "Channel", ""},
    {ChannelMessage, "ChannelMessage", ""},
  )

  # The websocket endpoint used to connect to Amazon Chime SDK messaging.
  class MessagingSessionEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint to which you establish a websocket connection.
    member url : ::String, "Url"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::NetworkType, NetworkType,
    {Ipv4Only, "IPV4_ONLY", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more of the resources in the request does not exist in the
  # system.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The information about a processor in a channel flow.
  class Processor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel flow.
    member name : ::String, "Name", required: true

    # **Required.**
    # The information about the type of processor and its identifier.
    member configuration : AWS::ChimeSDKMessaging::ProcessorConfiguration, "Configuration", required: true

    # **Required.**
    # The sequence in which processors run. If you have multiple processors
    # in a channel flow, message processing goes through each processor in
    # the sequence. The value determines the sequence. At this point, we
    # support only 1 processor within a flow.
    member execution_order : ::Int32, "ExecutionOrder", required: true

    # **Required.**
    # Determines whether to continue with message processing or stop it in
    # cases where communication with a processor fails. If a processor has a
    # fallback action of `ABORT` and communication with it fails, the
    # processor sets the message status to `FAILED` and does not send the
    # message to any recipients. Note that if the last processor in the
    # channel flow sequence has a fallback action of `CONTINUE` and
    # communication with the processor fails, then the message is considered
    # processed and sent to recipients of the channel.
    member fallback_action : (AWS::ChimeSDKMessaging::FallbackAction | ::String), "FallbackAction", converter: AWS::ChimeSDKMessaging::Converters::FallbackAction, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", configuration="
      @configuration.inspect(io)
      io << ", execution_order="
      @execution_order.inspect(io)
      io << ", fallback_action="
      @fallback_action.inspect(io)
      io << ">"
    end
  end

  # A processor's metadata.
  class ProcessorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates that the processor is of type Lambda.
    member lambda : AWS::ChimeSDKMessaging::LambdaConfiguration, "Lambda", required: true

    define_shape_methods
  end

  # The push notification configuration of the message.
  class PushNotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title of the push notification.
    member title : ::String, "Title"

    # The body of the push notification.
    member body : ::String, "Body"

    # Enum value that indicates the type of the push notification for a
    # message. `DEFAULT`: Normal mobile push notification. `VOIP`: VOIP
    # mobile push notification.
    member type_ : (AWS::ChimeSDKMessaging::PushNotificationType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::PushNotificationType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  # The channel membership preferences for push notification.
  class PushNotificationPreferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enum value that indicates which push notifications to send to the
    # requested member of a channel. `ALL` sends all push notifications,
    # `NONE` sends no push notifications, `FILTERED` sends only filtered
    # push notifications.
    member allow_notifications : (AWS::ChimeSDKMessaging::AllowNotifications | ::String), "AllowNotifications", converter: AWS::ChimeSDKMessaging::Converters::AllowNotifications, required: true

    # The simple JSON object used to send a subset of a push notification to
    # the requested member.
    member filter_rule : ::String, "FilterRule"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allow_notifications="
      @allow_notifications.inspect(io)
      io << ", filter_rule="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::PushNotificationType, PushNotificationType,
    {Default, "DEFAULT", ""},
    {Voip, "VOIP", ""},
  )

  class PutChannelExpirationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # Settings that control the interval after which a channel is deleted.
    member expiration_settings : AWS::ChimeSDKMessaging::ExpirationSettings, "ExpirationSettings"

    define_shape_methods
  end

  class PutChannelExpirationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The channel ARN.
    member channel_arn : ::String, "ChannelArn"

    # Settings that control the interval after which a channel is deleted.
    member expiration_settings : AWS::ChimeSDKMessaging::ExpirationSettings, "ExpirationSettings"

    define_shape_methods
  end

  class PutChannelMembershipPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the member setting the preferences.
    member member_arn : ::String, "MemberArn", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # **Required.**
    # The channel membership preferences of an `AppInstanceUser` .
    member preferences : AWS::ChimeSDKMessaging::ChannelMembershipPreferences, "Preferences", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", member_arn="
      @member_arn.inspect(io)
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ", preferences="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutChannelMembershipPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The details of a user.
    member member : AWS::ChimeSDKMessaging::Identity, "Member"

    # The ARN and metadata of the member being added.
    member preferences : AWS::ChimeSDKMessaging::ChannelMembershipPreferences, "Preferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", member="
      io << "[REDACTED]"
      io << ", preferences="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutMessagingStreamingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the streaming configuration.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    # **Required.**
    # The streaming configurations.
    member streaming_configurations : ::Array(AWS::ChimeSDKMessaging::StreamingConfiguration), "StreamingConfigurations", required: true

    define_shape_methods
  end

  class PutMessagingStreamingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested streaming configurations.
    member streaming_configurations : ::Array(AWS::ChimeSDKMessaging::StreamingConfiguration), "StreamingConfigurations"

    define_shape_methods
  end

  class RedactChannelMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel containing the messages that you want to
    # redact.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ID of the message being redacted.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods
  end

  class RedactChannelMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel containing the messages that you want to
    # redact.
    member channel_arn : ::String, "ChannelArn"

    # The ID of the message being redacted.
    member message_id : ::String, "MessageId"

    # The ID of the SubChannel in the response.
    #
    # **Note:**
    #
    # Only required when redacting messages in a SubChannel that the user
    # belongs to.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the resource limit.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class SearchChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `AppInstanceUserArn` of the user making the API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # **Required.**
    # A list of the `Field` objects in the channel being searched.
    member fields : ::Array(AWS::ChimeSDKMessaging::SearchField), "Fields", required: true

    # The maximum number of channels that you want returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token returned from previous API requests until the number of
    # channels is reached.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " chime_bearer="
      @chime_bearer.inspect(io)
      io << ", fields="
      @fields.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the channels in the request.
    member channels : ::Array(AWS::ChimeSDKMessaging::ChannelSummary), "Channels"

    # The token returned from previous API responses until the number of
    # channels is reached.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channels="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A `Field` of the channel that you want to search.
  #
  # **Note:**
  #
  # This operation isn't supported for `AppInstanceUsers` with a large
  # number of memberships.
  class SearchField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An `enum` value that indicates the key to search the channel on.
    # `MEMBERS` allows you to search channels based on memberships. You can
    # use it with the `EQUALS` operator to get channels whose memberships
    # are equal to the specified values, and with the `INCLUDES` operator to
    # get channels whose memberships include the specified values.
    member key : (AWS::ChimeSDKMessaging::SearchFieldKey | ::String), "Key", converter: AWS::ChimeSDKMessaging::Converters::SearchFieldKey, required: true

    # **Required.**
    # The values that you want to search for, a list of strings. The values
    # must be `AppInstanceUserArns` specified as a list of strings.
    #
    # **Note:**
    #
    # This operation isn't supported for `AppInstanceUsers` with a large
    # number of memberships.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The operator used to compare field values, currently `EQUALS` or
    # `INCLUDES`. Use the `EQUALS` operator to find channels whose
    # memberships equal the specified values. Use the `INCLUDES` operator to
    # find channels whose memberships include the specified values.
    member operator : (AWS::ChimeSDKMessaging::SearchFieldOperator | ::String), "Operator", converter: AWS::ChimeSDKMessaging::Converters::SearchFieldOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::SearchFieldKey, SearchFieldKey,
    {Members, "MEMBERS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::SearchFieldOperator, SearchFieldOperator,
    {Equals, "EQUALS", ""},
    {Includes, "INCLUDES", ""},
  )

  class SendChannelMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The content of the channel message.
    member content : ::String, "Content", required: true

    # **Required.**
    # The type of message, `STANDARD` or `CONTROL`.
    #
    # `STANDARD` messages can be up to 4KB in size and contain metadata.
    # Metadata is arbitrary, and you can use it in a variety of ways, such
    # as containing a link to an attachment.
    #
    # `CONTROL` messages are limited to 30 bytes and do not contain
    # metadata.
    member type_ : (AWS::ChimeSDKMessaging::ChannelMessageType | ::String), "Type", converter: AWS::ChimeSDKMessaging::Converters::ChannelMessageType, required: true

    # **Required.**
    # Boolean that controls whether the message is persisted on the back
    # end. Required.
    member persistence : (AWS::ChimeSDKMessaging::ChannelMessagePersistenceType | ::String), "Persistence", converter: AWS::ChimeSDKMessaging::Converters::ChannelMessagePersistenceType, required: true

    # The optional metadata for each message.
    member metadata : ::String, "Metadata"

    # **Required.**
    # The `Idempotency` token for each client request.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The push notification configuration of the message.
    member push_notification : AWS::ChimeSDKMessaging::PushNotificationConfiguration, "PushNotification"

    # The attributes for the message, used for message filtering along with
    # a `FilterRule` defined in the `PushNotificationPreferences`.
    member message_attributes : ::Hash(::String, AWS::ChimeSDKMessaging::MessageAttributeValue), "MessageAttributes"

    # The ID of the SubChannel in the request.
    member sub_channel_id : ::String, "SubChannelId"

    # The content type of the channel message.
    member content_type : ::String, "ContentType"

    # The target of a message. Must be a member of the channel, such as
    # another user, a bot, or the sender. Only the target and the sender can
    # view targeted messages. Only users who can see targeted messages can
    # take actions on them. However, administrators can delete targeted
    # messages that they can’t see.
    member target : ::Array(AWS::ChimeSDKMessaging::Target), "Target"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", persistence="
      @persistence.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ", push_notification="
      io << "[REDACTED]"
      io << ", message_attributes="
      io << "[REDACTED]"
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ", content_type="
      io << "[REDACTED]"
      io << ", target="
      @target.inspect(io)
      io << ">"
    end
  end

  class SendChannelMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The ID string assigned to each message.
    member message_id : ::String, "MessageId"

    # The status of the channel message.
    member status : AWS::ChimeSDKMessaging::ChannelMessageStatusStructure, "Status"

    # The ID of the SubChannel in the response.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods
  end

  struct ServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an unexpected error.
  class ServiceFailureException < ServiceError
    json_error ServiceFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is currently unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMessaging::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # The configuration for connecting a messaging stream to Amazon Kinesis.
  class StreamingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data type of the configuration.
    member data_type : (AWS::ChimeSDKMessaging::MessagingDataType | ::String), "DataType", converter: AWS::ChimeSDKMessaging::Converters::MessagingDataType, required: true

    # **Required.**
    # The ARN of the resource in the configuration.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # Summary of the sub-channels associated with the elastic channel.
  class SubChannelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of a SubChannel.
    member sub_channel_id : ::String, "SubChannelId"

    # The number of members in a SubChannel.
    member membership_count : ::Int32, "MembershipCount"

    define_shape_methods
  end

  # A tag object containing a key-value pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key in a tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value in a tag.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag key-value pairs.
    member tags : ::Array(AWS::ChimeSDKMessaging::Tag), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The target of a message, a sender, a user, or a bot. Only the target and
  # the sender can view targeted messages. Only users who can see targeted
  # messages can take actions on them. However, administrators can delete
  # targeted messages that they can’t see.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the target channel member.
    member member_arn : ::String, "MemberArn"

    define_shape_methods
  end

  struct ThrottledClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client exceeded its request rate limit.
  class ThrottledClientException < ServiceError
    json_error ThrottledClientExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMessaging::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMessaging::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client is not currently authorized to make the request.
  class UnauthorizedClientException < ServiceError
    json_error UnauthorizedClientExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateChannelFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelFlowArn"}

    # **Required.**
    # Information about the processor Lambda functions
    member processors : ::Array(AWS::ChimeSDKMessaging::Processor), "Processors", required: true

    # **Required.**
    # The name of the channel flow.
    member name : ::String, "Name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_flow_arn="
      @channel_flow_arn.inspect(io)
      io << ", processors="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateChannelFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel flow.
    member channel_flow_arn : ::String, "ChannelFlowArn"

    define_shape_methods
  end

  class UpdateChannelMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ID string of the message being updated.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    # **Required.**
    # The content of the channel message.
    member content : ::String, "Content", required: true

    # The metadata of the message being updated.
    member metadata : ::String, "Metadata"

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    # The ID of the SubChannel in the request.
    #
    # **Note:**
    #
    # Only required when updating messages in a SubChannel that the user
    # belongs to.
    member sub_channel_id : ::String, "SubChannelId"

    # The content type of the channel message.
    member content_type : ::String, "ContentType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", message_id="
      @message_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ", sub_channel_id="
      @sub_channel_id.inspect(io)
      io << ", content_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateChannelMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    # The ID string of the message being updated.
    member message_id : ::String, "MessageId"

    # The status of the message update.
    member status : AWS::ChimeSDKMessaging::ChannelMessageStatusStructure, "Status"

    # The ID of the SubChannel in the response.
    member sub_channel_id : ::String, "SubChannelId"

    define_shape_methods
  end

  class UpdateChannelReadMarkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods
  end

  class UpdateChannelReadMarkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    define_shape_methods
  end

  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelArn"}

    # The name of the channel.
    member name : ::String, "Name"

    # The mode of the update request.
    member mode : (AWS::ChimeSDKMessaging::ChannelMode | ::String), "Mode", converter: AWS::ChimeSDKMessaging::Converters::ChannelMode

    # The metadata for the update request.
    member metadata : ::String, "Metadata"

    # **Required.**
    # The ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the
    # API call.
    member chime_bearer : ::String, "ChimeBearer", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-chime-bearer"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", mode="
      @mode.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", chime_bearer="
      @chime_bearer.inspect(io)
      io << ">"
    end
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel.
    member channel_arn : ::String, "ChannelArn"

    define_shape_methods
  end
end
