require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LexRuntimeService
  # A context is a variable that contains information about the current
  # state of the conversation between a user and Amazon Lex. Context can be
  # set automatically by Amazon Lex when an intent is fulfilled, or it can
  # be set at runtime using the `PutContent`, `PutText`, or `PutSession`
  # operation.
  class ActiveContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the context.
    member name : ::String, "name", required: true

    # **Required.**
    # The length of time or number of turns that a context remains active.
    member time_to_live : AWS::LexRuntimeService::ActiveContextTimeToLive, "timeToLive", required: true

    # **Required.**
    # State variables for the current context. You can use these values as
    # default values for slots in subsequent events.
    member parameters : ::Hash(::String, ::String), "parameters", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", time_to_live="
      @time_to_live.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The length of time or number of turns that a context remains active.
  class ActiveContextTimeToLive
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of seconds that the context should be active after it is
    # first sent in a `PostContent` or `PostText` response. You can set the
    # value between 5 and 86,400 seconds (24 hours).
    member time_to_live_in_seconds : ::Int32, "timeToLiveInSeconds"

    # The number of conversation turns that the context should be active. A
    # conversation turn is one `PostContent` or `PostText` request and the
    # corresponding response from Amazon Lex.
    member turns_to_live : ::Int32, "turnsToLive"

    define_shape_methods
  end

  struct BadGatewayExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Either the Amazon Lex bot is still building, or one of the dependent
  # services (Amazon Polly, AWS Lambda) failed with an internal service
  # error.
  class BadGatewayException < ServiceError
    json_error BadGatewayExceptionPayload, message: message, message_key: "Message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Request validation failed, there is no usable message in the context, or
  # the bot build failed, is still in progress, or contains unbuilt changes.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Represents an option to be shown on the client platform (Facebook,
  # Slack, etc.)
  class Button
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Text that is visible to the user on the button.
    member text : ::String, "text", required: true

    # **Required.**
    # The value sent to Amazon Lex when a user chooses the button. For
    # example, consider button text "NYC." When the user chooses the button,
    # the value sent can be "New York City."
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeService::ConfirmationStatus, ConfirmationStatus,
    {None, "None", ""},
    {Confirmed, "Confirmed", ""},
    {Denied, "Denied", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Two clients are using the same AWS account, Amazon Lex bot, and user ID.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeService::ContentType, ContentType,
    {Generic, "application/vnd.amazonaws.card.generic", ""},
  )

  class DeleteSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot that contains the session data.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # The alias in use for the bot that contains the session data.
    member bot_alias : ::String, "botAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "botAlias"}

    # **Required.**
    # The identifier of the user associated with the session data.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    define_shape_methods
  end

  class DeleteSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot associated with the session data.
    member bot_name : ::String, "botName"

    # The alias in use for the bot associated with the session data.
    member bot_alias : ::String, "botAlias"

    # The ID of the client application user.
    member user_id : ::String, "userId"

    # The unique identifier for the session.
    member session_id : ::String, "sessionId"

    define_shape_methods
  end

  struct DependencyFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One of the dependencies, such as AWS Lambda or Amazon Polly, threw an
  # exception. For example,
  #
  # - If Amazon Lex does not have sufficient permissions to call a Lambda
  #   function.
  # - If a Lambda function takes longer than 30 seconds to execute.
  # - If a fulfillment Lambda function returns a `Delegate` dialog action
  #   without removing any slot values.
  class DependencyFailedException < ServiceError
    json_error DependencyFailedExceptionPayload, message: message, message_key: "Message"
  end

  # Describes the next action that the bot should take in its interaction
  # with the user and provides information about the context in which the
  # action takes place. Use the `DialogAction` data type to set the
  # interaction to a specific state, or to return the interaction to a
  # previous state.
  class DialogAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The next action that the bot should take in its interaction with the
    # user. The possible values are:
    #
    # - `ConfirmIntent` - The next action is asking the user if the intent
    #   is complete and ready to be fulfilled. This is a yes/no question
    #   such as "Place the order?"
    # - `Close` - Indicates that the there will not be a response from the
    #   user. For example, the statement "Your order has been placed" does
    #   not require a response.
    # - `Delegate` - The next action is determined by Amazon Lex.
    # - `ElicitIntent` - The next action is to determine the intent that the
    #   user wants to fulfill.
    # - `ElicitSlot` - The next action is to elicit a slot value from the
    #   user.
    member type_ : (AWS::LexRuntimeService::DialogActionType | ::String), "type", converter: AWS::LexRuntimeService::Converters::DialogActionType, required: true

    # The name of the intent.
    member intent_name : ::String, "intentName"

    # Map of the slots that have been gathered and their values.
    member slots : ::Hash(::String, ::String), "slots"

    # The name of the slot that should be elicited from the user.
    member slot_to_elicit : ::String, "slotToElicit"

    # The fulfillment state of the intent. The possible values are:
    #
    # - `Failed` - The Lambda function associated with the intent failed to
    #   fulfill the intent.
    # - `Fulfilled` - The intent has fulfilled by the Lambda function
    #   associated with the intent.
    # - `ReadyForFulfillment` - All of the information necessary for the
    #   intent is present and the intent ready to be fulfilled by the client
    #   application.
    member fulfillment_state : (AWS::LexRuntimeService::FulfillmentState | ::String), "fulfillmentState", converter: AWS::LexRuntimeService::Converters::FulfillmentState

    # The message that should be shown to the user. If you don't specify a
    # message, Amazon Lex will use the message configured for the intent.
    member message : ::String, "message"

    # - `PlainText` - The message contains plain UTF-8 text.
    # - `CustomPayload` - The message is a custom format for the client.
    # - `SSML` - The message contains text formatted for voice output.
    # - `Composite` - The message contains an escaped JSON object containing
    #   one or more messages. For more information, see [Message
    #   Groups](https://docs.aws.amazon.com/lex/latest/dg/howitworks-manage-prompts.html).
    member message_format : (AWS::LexRuntimeService::MessageFormatType | ::String), "messageFormat", converter: AWS::LexRuntimeService::Converters::MessageFormatType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", intent_name="
      @intent_name.inspect(io)
      io << ", slots="
      io << "[REDACTED]"
      io << ", slot_to_elicit="
      @slot_to_elicit.inspect(io)
      io << ", fulfillment_state="
      @fulfillment_state.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", message_format="
      @message_format.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeService::DialogActionType, DialogActionType,
    {ElicitIntent, "ElicitIntent", ""},
    {ConfirmIntent, "ConfirmIntent", ""},
    {ElicitSlot, "ElicitSlot", ""},
    {Close, "Close", ""},
    {Delegate, "Delegate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeService::DialogState, DialogState,
    {ElicitIntent, "ElicitIntent", ""},
    {ConfirmIntent, "ConfirmIntent", ""},
    {ElicitSlot, "ElicitSlot", ""},
    {Fulfilled, "Fulfilled", ""},
    {ReadyForFulfillment, "ReadyForFulfillment", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeService::FulfillmentState, FulfillmentState,
    {Fulfilled, "Fulfilled", ""},
    {Failed, "Failed", ""},
    {ReadyForFulfillment, "ReadyForFulfillment", ""},
  )

  # Represents an option rendered to the user when a prompt is shown. It
  # could be an image, a button, a link, or text.
  class GenericAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the option.
    member title : ::String, "title"

    # The subtitle shown below the title.
    member sub_title : ::String, "subTitle"

    # The URL of an attachment to the response card.
    member attachment_link_url : ::String, "attachmentLinkUrl"

    # The URL of an image that is displayed to the user.
    member image_url : ::String, "imageUrl"

    # The list of options to show to the user.
    member buttons : ::Array(AWS::LexRuntimeService::Button), "buttons"

    define_shape_methods
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot that contains the session data.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # The alias in use for the bot that contains the session data.
    member bot_alias : ::String, "botAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "botAlias"}

    # **Required.**
    # The ID of the client application user. Amazon Lex uses this to
    # identify a user's conversation with your bot.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # A string used to filter the intents returned in the
    # `recentIntentSummaryView` structure.
    #
    # When you specify a filter, only intents with their `checkpointLabel`
    # field set to that string are returned.
    member checkpoint_label_filter : ::String, "checkpointLabelFilter", ignore_serialize: true, http: {location: :query, wire: "checkpointLabelFilter"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of information about the intents used in the session. The
    # array can contain a maximum of three summaries. If more than three
    # intents are used in the session, the `recentIntentSummaryView`
    # operation contains information about the last three intents used.
    #
    # If you set the `checkpointLabelFilter` parameter in the request, the
    # array contains only the intents with the specified label.
    member recent_intent_summary_view : ::Array(AWS::LexRuntimeService::IntentSummary), "recentIntentSummaryView"

    # Map of key/value pairs representing the session-specific context
    # information. It contains application information passed between Amazon
    # Lex and a client application.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # A unique identifier for the session.
    member session_id : ::String, "sessionId"

    # Describes the current state of the bot.
    member dialog_action : AWS::LexRuntimeService::DialogAction, "dialogAction"

    # A list of active contexts for the session. A context can be set when
    # an intent is fulfilled or by calling the `PostContent`, `PostText`, or
    # `PutSession` operation.
    #
    # You can use a context to control the intents that can follow up an
    # intent, or to modify the operation of your application.
    member active_contexts : ::Array(AWS::LexRuntimeService::ActiveContext), "activeContexts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recent_intent_summary_view="
      io << "[REDACTED]"
      io << ", session_attributes="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", dialog_action="
      io << "[REDACTED]"
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides a score that indicates the confidence that Amazon Lex has that
  # an intent is the one that satisfies the user's intent.
  class IntentConfidence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A score that indicates how confident Amazon Lex is that an intent
    # satisfies the user's intent. Ranges between 0.00 and 1.00. Higher
    # scores indicate higher confidence.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides information about the state of an intent. You can use this
  # information to get the current state of an intent so that you can
  # process the intent, or so that you can return the intent to its previous
  # state.
  class IntentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The next action that the bot should take in its interaction with the
    # user. The possible values are:
    #
    # - `ConfirmIntent` - The next action is asking the user if the intent
    #   is complete and ready to be fulfilled. This is a yes/no question
    #   such as "Place the order?"
    # - `Close` - Indicates that the there will not be a response from the
    #   user. For example, the statement "Your order has been placed" does
    #   not require a response.
    # - `ElicitIntent` - The next action is to determine the intent that the
    #   user wants to fulfill.
    # - `ElicitSlot` - The next action is to elicit a slot value from the
    #   user.
    member dialog_action_type : (AWS::LexRuntimeService::DialogActionType | ::String), "dialogActionType", converter: AWS::LexRuntimeService::Converters::DialogActionType, required: true

    # The name of the intent.
    member intent_name : ::String, "intentName"

    # A user-defined label that identifies a particular intent. You can use
    # this label to return to a previous intent.
    #
    # Use the `checkpointLabelFilter` parameter of the `GetSessionRequest`
    # operation to filter the intents returned by the operation to those
    # with only the specified label.
    member checkpoint_label : ::String, "checkpointLabel"

    # Map of the slots that have been gathered and their values.
    member slots : ::Hash(::String, ::String), "slots"

    # The status of the intent after the user responds to the confirmation
    # prompt. If the user confirms the intent, Amazon Lex sets this field to
    # `Confirmed`. If the user denies the intent, Amazon Lex sets this value
    # to `Denied`. The possible values are:
    #
    # - `Confirmed` - The user has responded "Yes" to the confirmation
    #   prompt, confirming that the intent is complete and that it is ready
    #   to be fulfilled.
    # - `Denied` - The user has responded "No" to the confirmation prompt.
    # - `None` - The user has never been prompted for confirmation; or, the
    #   user was prompted but did not confirm or deny the prompt.
    member confirmation_status : (AWS::LexRuntimeService::ConfirmationStatus | ::String), "confirmationStatus", converter: AWS::LexRuntimeService::Converters::ConfirmationStatus

    # The fulfillment state of the intent. The possible values are:
    #
    # - `Failed` - The Lambda function associated with the intent failed to
    #   fulfill the intent.
    # - `Fulfilled` - The intent has fulfilled by the Lambda function
    #   associated with the intent.
    # - `ReadyForFulfillment` - All of the information necessary for the
    #   intent is present and the intent ready to be fulfilled by the client
    #   application.
    member fulfillment_state : (AWS::LexRuntimeService::FulfillmentState | ::String), "fulfillmentState", converter: AWS::LexRuntimeService::Converters::FulfillmentState

    # The next slot to elicit from the user. If there is not slot to elicit,
    # the field is blank.
    member slot_to_elicit : ::String, "slotToElicit"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dialog_action_type="
      @dialog_action_type.inspect(io)
      io << ", intent_name="
      @intent_name.inspect(io)
      io << ", checkpoint_label="
      @checkpoint_label.inspect(io)
      io << ", slots="
      io << "[REDACTED]"
      io << ", confirmation_status="
      @confirmation_status.inspect(io)
      io << ", fulfillment_state="
      @fulfillment_state.inspect(io)
      io << ", slot_to_elicit="
      @slot_to_elicit.inspect(io)
      io << ">"
    end
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Internal service error. Retry the call.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member message : ::String, "message"

    define_shape_methods
  end

  # Exceeded a limit.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message", http: true
  end

  struct LoopDetectedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is not used.
  class LoopDetectedException < ServiceError
    json_error LoopDetectedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeService::MessageFormatType, MessageFormatType,
    {PlainText, "PlainText", ""},
    {CustomPayload, "CustomPayload", ""},
    {Ssml, "SSML", ""},
    {Composite, "Composite", ""},
  )

  struct NotAcceptableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The accept header in the request does not have a valid value.
  class NotAcceptableException < ServiceError
    json_error NotAcceptableExceptionPayload, message: message, message_key: "message"
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource (such as the Amazon Lex bot or an alias) that is referred
  # to is not found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  class PostContentRequest
    include ::JSON::Serializable

    # **Required.**
    # Name of the Amazon Lex bot.
    @[::JSON::Field(key: "botName", ignore_serialize: true)]
    @bot_name : ::String? = nil
    define_field_accessors(bot_name, ::String)

    # **Required.**
    # Alias of the Amazon Lex bot.
    @[::JSON::Field(key: "botAlias", ignore_serialize: true)]
    @bot_alias : ::String? = nil
    define_field_accessors(bot_alias, ::String)

    # **Required.**
    # The ID of the client application user. Amazon Lex uses this to
    # identify a user's conversation with your bot. At runtime, each request
    # must contain the `userID` field.
    #
    # To decide the user ID to use for your application, consider the
    # following factors.
    #
    # - The `userID` field must not contain any personally identifiable
    #   information of the user, for example, name, personal identification
    #   numbers, or other end user personal information.
    # - If you want a user to start a conversation on one device and
    #   continue on another device, use a user-specific identifier.
    # - If you want the same user to be able to have two independent
    #   conversations on two different devices, choose a device-specific
    #   identifier.
    # - A user can't have two independent conversations with two different
    #   versions of the same bot. For example, a user can't have a
    #   conversation with the PROD and BETA versions of the same bot. If you
    #   anticipate that a user will need to have conversation with two
    #   different versions, for example, while testing, include the bot
    #   alias in the user ID to separate the two conversations.
    @[::JSON::Field(key: "userId", ignore_serialize: true)]
    @user_id : ::String? = nil
    define_field_accessors(user_id, ::String)

    # You pass this value as the `x-amz-lex-session-attributes` HTTP header.
    #
    # Application-specific information passed between Amazon Lex and a
    # client application. The value must be a JSON serialized and base64
    # encoded map with string keys and values. The total size of the
    # `sessionAttributes` and `requestAttributes` headers is limited to 12
    # KB.
    #
    # For more information, see [Setting Session
    # Attributes](https://docs.aws.amazon.com/lex/latest/dg/context-mgmt.html#context-mgmt-session-attribs).
    @[::JSON::Field(key: "sessionAttributes", ignore_serialize: true)]
    @session_attributes : ::String? = nil
    define_field_accessors(session_attributes, ::String)

    # You pass this value as the `x-amz-lex-request-attributes` HTTP header.
    #
    # Request-specific information passed between Amazon Lex and a client
    # application. The value must be a JSON serialized and base64 encoded
    # map with string keys and values. The total size of the
    # `requestAttributes` and `sessionAttributes` headers is limited to 12
    # KB.
    #
    # The namespace `x-amz-lex:` is reserved for special attributes. Don't
    # create any request attributes with the prefix `x-amz-lex:`.
    #
    # For more information, see [Setting Request
    # Attributes](https://docs.aws.amazon.com/lex/latest/dg/context-mgmt.html#context-mgmt-request-attribs).
    @[::JSON::Field(key: "requestAttributes", ignore_serialize: true)]
    @request_attributes : ::String? = nil
    define_field_accessors(request_attributes, ::String)

    # **Required.**
    # You pass this value as the `Content-Type` HTTP header.
    #
    # Indicates the audio format or text. The header value must start with
    # one of the following prefixes:
    #
    # - PCM format, audio data must be in little-endian byte order.
    #   audio/l16; rate=16000; channels=1
    # - audio/x-l16; sample-rate=16000; channel-count=1
    # - audio/lpcm; sample-rate=8000; sample-size-bits=16; channel-count=1;
    #   is-big-endian=false
    #
    # Opus format
    #
    # - audio/x-cbr-opus-with-preamble; preamble-size=0; bit-rate=256000;
    #   frame-size-milliseconds=4
    #
    # Text format
    #
    # - text/plain; charset=utf-8
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # You pass this value as the `Accept` HTTP header.
    #
    # The message Amazon Lex returns in the response can be either text or
    # speech based on the `Accept` HTTP header value in the request.
    #
    # - If the value is `text/plain; charset=utf-8`, Amazon Lex returns text
    #   in the response.
    # - If the value begins with `audio/`, Amazon Lex returns speech in the
    #   response. Amazon Lex uses Amazon Polly to generate the speech (using
    #   the configuration you specified in the `Accept` header). For
    #   example, if you specify `audio/mpeg` as the value, Amazon Lex
    #   returns speech in the MPEG format.
    # - If the value is `audio/pcm`, the speech returned is `audio/pcm` in
    #   16-bit, little endian format.
    # - The following are the accepted values: audio/mpeg
    # - audio/ogg
    # - audio/pcm
    # - text/plain; charset=utf-8
    # - audio/* (defaults to mpeg)
    @[::JSON::Field(key: "accept", ignore_serialize: true)]
    @accept : ::String? = nil
    define_field_accessors(accept, ::String)

    # **Required.**
    # User input in PCM or Opus audio format or text format as described in
    # the `Content-Type` HTTP header.
    #
    # You can stream audio data to Amazon Lex or you can create a local
    # buffer that captures all of the audio data before sending. In general,
    # you get better performance if you stream audio data rather than
    # buffering the data locally.
    @[::JSON::Field(key: "inputStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @input_stream : ::IO? = nil
    define_field_accessors(input_stream, ::IO)

    # A list of contexts active for the request. A context can be activated
    # when a previous intent is fulfilled, or by including the context in
    # the request,
    #
    # If you don't specify a list of contexts, Amazon Lex will use the
    # current list of contexts for the session. If you specify an empty
    # list, all contexts for the session are cleared.
    @[::JSON::Field(key: "activeContexts", ignore_serialize: true)]
    @active_contexts : ::String? = nil
    define_field_accessors(active_contexts, ::String)

    def initialize(
      @bot_name : ::String? = nil,
      @bot_alias : ::String? = nil,
      @user_id : ::String? = nil,
      @session_attributes : ::String? = nil,
      @request_attributes : ::String? = nil,
      @content_type : ::String? = nil,
      @accept : ::String? = nil,
      @input_stream : ::IO? = nil,
      @active_contexts : ::String? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __session_attributes = @session_attributes
      headers.add("x-amz-lex-session-attributes", ::Base64.strict_encode(__session_attributes)) unless __session_attributes.nil?
      __request_attributes = @request_attributes
      headers.add("x-amz-lex-request-attributes", ::Base64.strict_encode(__request_attributes)) unless __request_attributes.nil?
      __content_type = @content_type
      headers.add("Content-Type", AWS::Core::HttpField.to_header(__content_type)) unless __content_type.nil?
      __accept = @accept
      headers.add("Accept", AWS::Core::HttpField.to_header(__accept)) unless __accept.nil?
      __active_contexts = @active_contexts
      headers.add("x-amz-lex-active-contexts", ::Base64.strict_encode(__active_contexts)) unless __active_contexts.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("PostContentRequest", "bot_name") if @bot_name.nil?
      raise ::AWS::MissingRequiredFieldError.new("PostContentRequest", "bot_alias") if @bot_alias.nil?
      raise ::AWS::MissingRequiredFieldError.new("PostContentRequest", "user_id") if @user_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("PostContentRequest", "content_type") if @content_type.nil?
      raise ::AWS::MissingRequiredFieldError.new("PostContentRequest", "input_stream") if @input_stream.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.session_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-attributes"]?, ::String, base64: true)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String, base64: true)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.accept = AWS::Core::HttpField.from_header(response.headers["Accept"]?, ::String)
      result.input_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.active_contexts = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-active-contexts"]?, ::String, base64: true)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.input_stream = __body_io
      result.session_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-attributes"]?, ::String, base64: true)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String, base64: true)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.accept = AWS::Core::HttpField.from_header(response.headers["Accept"]?, ::String)
      result.active_contexts = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-active-contexts"]?, ::String, base64: true)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_name="
      @bot_name.inspect(io)
      io << ", bot_alias="
      @bot_alias.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", session_attributes="
      io << "[REDACTED]"
      io << ", request_attributes="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", input_stream="
      @input_stream.inspect(io)
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PostContentResponse
    include ::JSON::Serializable

    # Content type as specified in the `Accept` HTTP header in the request.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # Current user intent that Amazon Lex is aware of.
    @[::JSON::Field(key: "intentName", ignore_serialize: true)]
    @intent_name : ::String? = nil
    define_field_accessors(intent_name, ::String)

    # Provides a score that indicates how confident Amazon Lex is that the
    # returned intent is the one that matches the user's intent. The score
    # is between 0.0 and 1.0.
    #
    # The score is a relative score, not an absolute score. The score may
    # change based on improvements to Amazon Lex.
    @[::JSON::Field(key: "nluIntentConfidence", ignore_serialize: true)]
    @nlu_intent_confidence : ::String? = nil
    define_field_accessors(nlu_intent_confidence, ::String)

    # One to four alternative intents that may be applicable to the user's
    # intent.
    #
    # Each alternative includes a score that indicates how confident Amazon
    # Lex is that the intent matches the user's intent. The intents are
    # sorted by the confidence score.
    @[::JSON::Field(key: "alternativeIntents", ignore_serialize: true)]
    @alternative_intents : ::String? = nil
    define_field_accessors(alternative_intents, ::String)

    # Map of zero or more intent slots (name/value pairs) Amazon Lex
    # detected from the user input during the conversation. The field is
    # base-64 encoded.
    #
    # Amazon Lex creates a resolution list containing likely values for a
    # slot. The value that it returns is determined by the
    # `valueSelectionStrategy` selected when the slot type was created or
    # updated. If `valueSelectionStrategy` is set to `ORIGINAL_VALUE`, the
    # value provided by the user is returned, if the user value is similar
    # to the slot values. If `valueSelectionStrategy` is set to
    # `TOP_RESOLUTION` Amazon Lex returns the first value in the resolution
    # list or, if there is no resolution list, null. If you don't specify a
    # `valueSelectionStrategy`, the default is `ORIGINAL_VALUE`.
    @[::JSON::Field(key: "slots", ignore_serialize: true)]
    @slots : ::String? = nil
    define_field_accessors(slots, ::String)

    # Map of key/value pairs representing the session-specific context
    # information.
    @[::JSON::Field(key: "sessionAttributes", ignore_serialize: true)]
    @session_attributes : ::String? = nil
    define_field_accessors(session_attributes, ::String)

    # The sentiment expressed in an utterance.
    #
    # When the bot is configured to send utterances to Amazon Comprehend for
    # sentiment analysis, this field contains the result of the analysis.
    @[::JSON::Field(key: "sentimentResponse", ignore_serialize: true)]
    @sentiment_response : ::String? = nil
    define_field_accessors(sentiment_response, ::String)

    # **Deprecated.** The message field is deprecated, use the
    # encodedMessage field instead. The message field is available only in
    # the de-DE, en-AU, en-GB, en-US, es-419, es-ES, es-US, fr-CA, fr-FR and
    # it-IT locales.
    #
    # You can only use this field in the de-DE, en-AU, en-GB, en-US, es-419,
    # es-ES, es-US, fr-CA, fr-FR, and it-IT locales. In all other locales,
    # the `message` field is null. You should use the `encodedMessage` field
    # instead.
    #
    # The message to convey to the user. The message can come from the bot's
    # configuration or from a Lambda function.
    #
    # If the intent is not configured with a Lambda function, or if the
    # Lambda function returned `Delegate` as the `dialogAction.type` in its
    # response, Amazon Lex decides on the next course of action and selects
    # an appropriate message from the bot's configuration based on the
    # current interaction context. For example, if Amazon Lex isn't able to
    # understand user input, it uses a clarification prompt message.
    #
    # When you create an intent you can assign messages to groups. When
    # messages are assigned to groups Amazon Lex returns one message from
    # each group in the response. The message field is an escaped JSON
    # string containing the messages. For more information about the
    # structure of the JSON string returned, see msg-prompts-formats.
    #
    # If the Lambda function returns a message, Amazon Lex passes it to the
    # client in its response.
    @[::JSON::Field(key: "message", ignore_serialize: true)]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    # The message to convey to the user. The message can come from the bot's
    # configuration or from a Lambda function.
    #
    # If the intent is not configured with a Lambda function, or if the
    # Lambda function returned `Delegate` as the `dialogAction.type` in its
    # response, Amazon Lex decides on the next course of action and selects
    # an appropriate message from the bot's configuration based on the
    # current interaction context. For example, if Amazon Lex isn't able to
    # understand user input, it uses a clarification prompt message.
    #
    # When you create an intent you can assign messages to groups. When
    # messages are assigned to groups Amazon Lex returns one message from
    # each group in the response. The message field is an escaped JSON
    # string containing the messages. For more information about the
    # structure of the JSON string returned, see msg-prompts-formats.
    #
    # If the Lambda function returns a message, Amazon Lex passes it to the
    # client in its response.
    #
    # The `encodedMessage` field is base-64 encoded. You must decode the
    # field before you can use the value.
    @[::JSON::Field(key: "encodedMessage", ignore_serialize: true)]
    @encoded_message : ::String? = nil
    define_field_accessors(encoded_message, ::String)

    # The format of the response message. One of the following values:
    #
    # - `PlainText` - The message contains plain UTF-8 text.
    # - `CustomPayload` - The message is a custom format for the client.
    # - `SSML` - The message contains text formatted for voice output.
    # - `Composite` - The message contains an escaped JSON object containing
    #   one or more messages from the groups that messages were assigned to
    #   when the intent was created.
    @[::JSON::Field(key: "messageFormat", ignore_serialize: true, converter: AWS::LexRuntimeService::Converters::MessageFormatType)]
    @message_format : (AWS::LexRuntimeService::MessageFormatType | ::String)? = nil
    define_field_accessors(message_format, (AWS::LexRuntimeService::MessageFormatType | ::String))

    # Identifies the current state of the user interaction. Amazon Lex
    # returns one of the following values as `dialogState`. The client can
    # optionally use this information to customize the user interface.
    #
    # - `ElicitIntent` - Amazon Lex wants to elicit the user's intent.
    #   Consider the following examples: For example, a user might utter an
    #   intent ("I want to order a pizza"). If Amazon Lex cannot infer the
    #   user intent from this utterance, it will return this dialog state.
    # - `ConfirmIntent` - Amazon Lex is expecting a "yes" or "no" response.
    #   For example, Amazon Lex wants user confirmation before fulfilling an
    #   intent. Instead of a simple "yes" or "no" response, a user might
    #   respond with additional information. For example, "yes, but make it
    #   a thick crust pizza" or "no, I want to order a drink." Amazon Lex
    #   can process such additional information (in these examples, update
    #   the crust type slot or change the intent from OrderPizza to
    #   OrderDrink).
    # - `ElicitSlot` - Amazon Lex is expecting the value of a slot for the
    #   current intent. For example, suppose that in the response Amazon Lex
    #   sends this message: "What size pizza would you like?". A user might
    #   reply with the slot value (e.g., "medium"). The user might also
    #   provide additional information in the response (e.g., "medium thick
    #   crust pizza"). Amazon Lex can process such additional information
    #   appropriately.
    # - `Fulfilled` - Conveys that the Lambda function has successfully
    #   fulfilled the intent.
    # - `ReadyForFulfillment` - Conveys that the client has to fulfill the
    #   request.
    # - `Failed` - Conveys that the conversation with the user failed. This
    #   can happen for various reasons, including that the user does not
    #   provide an appropriate response to prompts from the service (you can
    #   configure how many times Amazon Lex can prompt a user for specific
    #   information), or if the Lambda function fails to fulfill the intent.
    @[::JSON::Field(key: "dialogState", ignore_serialize: true, converter: AWS::LexRuntimeService::Converters::DialogState)]
    @dialog_state : (AWS::LexRuntimeService::DialogState | ::String)? = nil
    define_field_accessors(dialog_state, (AWS::LexRuntimeService::DialogState | ::String))

    # If the `dialogState` value is `ElicitSlot`, returns the name of the
    # slot for which Amazon Lex is eliciting a value.
    @[::JSON::Field(key: "slotToElicit", ignore_serialize: true)]
    @slot_to_elicit : ::String? = nil
    define_field_accessors(slot_to_elicit, ::String)

    # **Deprecated.** The inputTranscript field is deprecated, use the
    # encodedInputTranscript field instead. The inputTranscript field is
    # available only in the de-DE, en-AU, en-GB, en-US, es-419, es-ES,
    # es-US, fr-CA, fr-FR and it-IT locales.
    #
    # The text used to process the request.
    #
    # You can use this field only in the de-DE, en-AU, en-GB, en-US, es-419,
    # es-ES, es-US, fr-CA, fr-FR, and it-IT locales. In all other locales,
    # the `inputTranscript` field is null. You should use the
    # `encodedInputTranscript` field instead.
    #
    # If the input was an audio stream, the `inputTranscript` field contains
    # the text extracted from the audio stream. This is the text that is
    # actually processed to recognize intents and slot values. You can use
    # this information to determine if Amazon Lex is correctly processing
    # the audio that you send.
    @[::JSON::Field(key: "inputTranscript", ignore_serialize: true)]
    @input_transcript : ::String? = nil
    define_field_accessors(input_transcript, ::String)

    # The text used to process the request.
    #
    # If the input was an audio stream, the `encodedInputTranscript` field
    # contains the text extracted from the audio stream. This is the text
    # that is actually processed to recognize intents and slot values. You
    # can use this information to determine if Amazon Lex is correctly
    # processing the audio that you send.
    #
    # The `encodedInputTranscript` field is base-64 encoded. You must decode
    # the field before you can use the value.
    @[::JSON::Field(key: "encodedInputTranscript", ignore_serialize: true)]
    @encoded_input_transcript : ::String? = nil
    define_field_accessors(encoded_input_transcript, ::String)

    # The prompt (or statement) to convey to the user. This is based on the
    # bot configuration and context. For example, if Amazon Lex did not
    # understand the user intent, it sends the `clarificationPrompt`
    # configured for the bot. If the intent requires confirmation before
    # taking the fulfillment action, it sends the `confirmationPrompt`.
    # Another example: Suppose that the Lambda function successfully
    # fulfilled the intent, and sent a message to convey to the user. Then
    # Amazon Lex sends that message in the response.
    @[::JSON::Field(key: "audioStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @audio_stream : ::IO? = nil
    define_field_accessors(audio_stream, ::IO)

    # The version of the bot that responded to the conversation. You can use
    # this information to help determine if one version of a bot is
    # performing better than another version.
    @[::JSON::Field(key: "botVersion", ignore_serialize: true)]
    @bot_version : ::String? = nil
    define_field_accessors(bot_version, ::String)

    # The unique identifier for the session.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # A list of active contexts for the session. A context can be set when
    # an intent is fulfilled or by calling the `PostContent`, `PostText`, or
    # `PutSession` operation.
    #
    # You can use a context to control the intents that can follow up an
    # intent, or to modify the operation of your application.
    @[::JSON::Field(key: "activeContexts", ignore_serialize: true)]
    @active_contexts : ::String? = nil
    define_field_accessors(active_contexts, ::String)

    def initialize(
      @content_type : ::String? = nil,
      @intent_name : ::String? = nil,
      @nlu_intent_confidence : ::String? = nil,
      @alternative_intents : ::String? = nil,
      @slots : ::String? = nil,
      @session_attributes : ::String? = nil,
      @sentiment_response : ::String? = nil,
      @message : ::String? = nil,
      @encoded_message : ::String? = nil,
      @message_format : (AWS::LexRuntimeService::MessageFormatType | ::String)? = nil,
      @dialog_state : (AWS::LexRuntimeService::DialogState | ::String)? = nil,
      @slot_to_elicit : ::String? = nil,
      @input_transcript : ::String? = nil,
      @encoded_input_transcript : ::String? = nil,
      @audio_stream : ::IO? = nil,
      @bot_version : ::String? = nil,
      @session_id : ::String? = nil,
      @active_contexts : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.intent_name = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-intent-name"]?, ::String)
      result.nlu_intent_confidence = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-nlu-intent-confidence"]?, ::String, base64: true)
      result.alternative_intents = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-alternative-intents"]?, ::String, base64: true)
      result.slots = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slots"]?, ::String, base64: true)
      result.session_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-attributes"]?, ::String, base64: true)
      result.sentiment_response = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-sentiment"]?, ::String)
      result.message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message"]?, ::String)
      result.encoded_message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-encoded-message"]?, ::String)
      result.message_format = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message-format"]?, (AWS::LexRuntimeService::MessageFormatType | ::String))
      result.dialog_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-dialog-state"]?, (AWS::LexRuntimeService::DialogState | ::String))
      result.slot_to_elicit = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slot-to-elicit"]?, ::String)
      result.input_transcript = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-input-transcript"]?, ::String)
      result.encoded_input_transcript = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-encoded-input-transcript"]?, ::String)
      result.audio_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.bot_version = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-bot-version"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result.active_contexts = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-active-contexts"]?, ::String, base64: true)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.audio_stream = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.intent_name = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-intent-name"]?, ::String)
      result.nlu_intent_confidence = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-nlu-intent-confidence"]?, ::String, base64: true)
      result.alternative_intents = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-alternative-intents"]?, ::String, base64: true)
      result.slots = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slots"]?, ::String, base64: true)
      result.session_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-attributes"]?, ::String, base64: true)
      result.sentiment_response = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-sentiment"]?, ::String)
      result.message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message"]?, ::String)
      result.encoded_message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-encoded-message"]?, ::String)
      result.message_format = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message-format"]?, (AWS::LexRuntimeService::MessageFormatType | ::String))
      result.dialog_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-dialog-state"]?, (AWS::LexRuntimeService::DialogState | ::String))
      result.slot_to_elicit = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slot-to-elicit"]?, ::String)
      result.input_transcript = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-input-transcript"]?, ::String)
      result.encoded_input_transcript = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-encoded-input-transcript"]?, ::String)
      result.bot_version = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-bot-version"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result.active_contexts = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-active-contexts"]?, ::String, base64: true)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_type="
      @content_type.inspect(io)
      io << ", intent_name="
      @intent_name.inspect(io)
      io << ", nlu_intent_confidence="
      @nlu_intent_confidence.inspect(io)
      io << ", alternative_intents="
      @alternative_intents.inspect(io)
      io << ", slots="
      @slots.inspect(io)
      io << ", session_attributes="
      @session_attributes.inspect(io)
      io << ", sentiment_response="
      @sentiment_response.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", encoded_message="
      io << "[REDACTED]"
      io << ", message_format="
      @message_format.inspect(io)
      io << ", dialog_state="
      @dialog_state.inspect(io)
      io << ", slot_to_elicit="
      @slot_to_elicit.inspect(io)
      io << ", input_transcript="
      @input_transcript.inspect(io)
      io << ", encoded_input_transcript="
      io << "[REDACTED]"
      io << ", audio_stream="
      @audio_stream.inspect(io)
      io << ", bot_version="
      @bot_version.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PostTextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Lex bot.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # The alias of the Amazon Lex bot.
    member bot_alias : ::String, "botAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "botAlias"}

    # **Required.**
    # The ID of the client application user. Amazon Lex uses this to
    # identify a user's conversation with your bot. At runtime, each request
    # must contain the `userID` field.
    #
    # To decide the user ID to use for your application, consider the
    # following factors.
    #
    # - The `userID` field must not contain any personally identifiable
    #   information of the user, for example, name, personal identification
    #   numbers, or other end user personal information.
    # - If you want a user to start a conversation on one device and
    #   continue on another device, use a user-specific identifier.
    # - If you want the same user to be able to have two independent
    #   conversations on two different devices, choose a device-specific
    #   identifier.
    # - A user can't have two independent conversations with two different
    #   versions of the same bot. For example, a user can't have a
    #   conversation with the PROD and BETA versions of the same bot. If you
    #   anticipate that a user will need to have conversation with two
    #   different versions, for example, while testing, include the bot
    #   alias in the user ID to separate the two conversations.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # Application-specific information passed between Amazon Lex and a
    # client application.
    #
    # For more information, see [Setting Session
    # Attributes](https://docs.aws.amazon.com/lex/latest/dg/context-mgmt.html#context-mgmt-session-attribs).
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # Request-specific information passed between Amazon Lex and a client
    # application.
    #
    # The namespace `x-amz-lex:` is reserved for special attributes. Don't
    # create any request attributes with the prefix `x-amz-lex:`.
    #
    # For more information, see [Setting Request
    # Attributes](https://docs.aws.amazon.com/lex/latest/dg/context-mgmt.html#context-mgmt-request-attribs).
    member request_attributes : ::Hash(::String, ::String), "requestAttributes"

    # **Required.**
    # The text that the user entered (Amazon Lex interprets this text).
    member input_text : ::String, "inputText", required: true

    # A list of contexts active for the request. A context can be activated
    # when a previous intent is fulfilled, or by including the context in
    # the request,
    #
    # If you don't specify a list of contexts, Amazon Lex will use the
    # current list of contexts for the session. If you specify an empty
    # list, all contexts for the session are cleared.
    member active_contexts : ::Array(AWS::LexRuntimeService::ActiveContext), "activeContexts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_name="
      @bot_name.inspect(io)
      io << ", bot_alias="
      @bot_alias.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", session_attributes="
      io << "[REDACTED]"
      io << ", request_attributes="
      io << "[REDACTED]"
      io << ", input_text="
      io << "[REDACTED]"
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PostTextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current user intent that Amazon Lex is aware of.
    member intent_name : ::String, "intentName"

    # Provides a score that indicates how confident Amazon Lex is that the
    # returned intent is the one that matches the user's intent. The score
    # is between 0.0 and 1.0. For more information, see [Confidence
    # Scores](https://docs.aws.amazon.com/lex/latest/dg/confidence-scores.html).
    #
    # The score is a relative score, not an absolute score. The score may
    # change based on improvements to Amazon Lex.
    member nlu_intent_confidence : AWS::LexRuntimeService::IntentConfidence, "nluIntentConfidence"

    # One to four alternative intents that may be applicable to the user's
    # intent.
    #
    # Each alternative includes a score that indicates how confident Amazon
    # Lex is that the intent matches the user's intent. The intents are
    # sorted by the confidence score.
    member alternative_intents : ::Array(AWS::LexRuntimeService::PredictedIntent), "alternativeIntents"

    # The intent slots that Amazon Lex detected from the user input in the
    # conversation.
    #
    # Amazon Lex creates a resolution list containing likely values for a
    # slot. The value that it returns is determined by the
    # `valueSelectionStrategy` selected when the slot type was created or
    # updated. If `valueSelectionStrategy` is set to `ORIGINAL_VALUE`, the
    # value provided by the user is returned, if the user value is similar
    # to the slot values. If `valueSelectionStrategy` is set to
    # `TOP_RESOLUTION` Amazon Lex returns the first value in the resolution
    # list or, if there is no resolution list, null. If you don't specify a
    # `valueSelectionStrategy`, the default is `ORIGINAL_VALUE`.
    member slots : ::Hash(::String, ::String), "slots"

    # A map of key-value pairs representing the session-specific context
    # information.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # The message to convey to the user. The message can come from the bot's
    # configuration or from a Lambda function.
    #
    # If the intent is not configured with a Lambda function, or if the
    # Lambda function returned `Delegate` as the `dialogAction.type` its
    # response, Amazon Lex decides on the next course of action and selects
    # an appropriate message from the bot's configuration based on the
    # current interaction context. For example, if Amazon Lex isn't able to
    # understand user input, it uses a clarification prompt message.
    #
    # When you create an intent you can assign messages to groups. When
    # messages are assigned to groups Amazon Lex returns one message from
    # each group in the response. The message field is an escaped JSON
    # string containing the messages. For more information about the
    # structure of the JSON string returned, see msg-prompts-formats.
    #
    # If the Lambda function returns a message, Amazon Lex passes it to the
    # client in its response.
    member message : ::String, "message"

    # The sentiment expressed in and utterance.
    #
    # When the bot is configured to send utterances to Amazon Comprehend for
    # sentiment analysis, this field contains the result of the analysis.
    member sentiment_response : AWS::LexRuntimeService::SentimentResponse, "sentimentResponse"

    # The format of the response message. One of the following values:
    #
    # - `PlainText` - The message contains plain UTF-8 text.
    # - `CustomPayload` - The message is a custom format defined by the
    #   Lambda function.
    # - `SSML` - The message contains text formatted for voice output.
    # - `Composite` - The message contains an escaped JSON object containing
    #   one or more messages from the groups that messages were assigned to
    #   when the intent was created.
    member message_format : (AWS::LexRuntimeService::MessageFormatType | ::String), "messageFormat", converter: AWS::LexRuntimeService::Converters::MessageFormatType

    # Identifies the current state of the user interaction. Amazon Lex
    # returns one of the following values as `dialogState`. The client can
    # optionally use this information to customize the user interface.
    #
    # - `ElicitIntent` - Amazon Lex wants to elicit user intent. For
    #   example, a user might utter an intent ("I want to order a pizza").
    #   If Amazon Lex cannot infer the user intent from this utterance, it
    #   will return this dialogState.
    # - `ConfirmIntent` - Amazon Lex is expecting a "yes" or "no" response.
    #   For example, Amazon Lex wants user confirmation before fulfilling an
    #   intent. Instead of a simple "yes" or "no," a user might respond with
    #   additional information. For example, "yes, but make it thick crust
    #   pizza" or "no, I want to order a drink". Amazon Lex can process such
    #   additional information (in these examples, update the crust type
    #   slot value, or change intent from OrderPizza to OrderDrink).
    # - `ElicitSlot` - Amazon Lex is expecting a slot value for the current
    #   intent. For example, suppose that in the response Amazon Lex sends
    #   this message: "What size pizza would you like?". A user might reply
    #   with the slot value (e.g., "medium"). The user might also provide
    #   additional information in the response (e.g., "medium thick crust
    #   pizza"). Amazon Lex can process such additional information
    #   appropriately.
    # - `Fulfilled` - Conveys that the Lambda function configured for the
    #   intent has successfully fulfilled the intent.
    # - `ReadyForFulfillment` - Conveys that the client has to fulfill the
    #   intent.
    # - `Failed` - Conveys that the conversation with the user failed. This
    #   can happen for various reasons including that the user did not
    #   provide an appropriate response to prompts from the service (you can
    #   configure how many times Amazon Lex can prompt a user for specific
    #   information), or the Lambda function failed to fulfill the intent.
    member dialog_state : (AWS::LexRuntimeService::DialogState | ::String), "dialogState", converter: AWS::LexRuntimeService::Converters::DialogState

    # If the `dialogState` value is `ElicitSlot`, returns the name of the
    # slot for which Amazon Lex is eliciting a value.
    member slot_to_elicit : ::String, "slotToElicit"

    # Represents the options that the user has to respond to the current
    # prompt. Response Card can come from the bot configuration (in the
    # Amazon Lex console, choose the settings button next to a slot) or from
    # a code hook (Lambda function).
    member response_card : AWS::LexRuntimeService::ResponseCard, "responseCard"

    # A unique identifier for the session.
    member session_id : ::String, "sessionId"

    # The version of the bot that responded to the conversation. You can use
    # this information to help determine if one version of a bot is
    # performing better than another version.
    member bot_version : ::String, "botVersion"

    # A list of active contexts for the session. A context can be set when
    # an intent is fulfilled or by calling the `PostContent`, `PostText`, or
    # `PutSession` operation.
    #
    # You can use a context to control the intents that can follow up an
    # intent, or to modify the operation of your application.
    member active_contexts : ::Array(AWS::LexRuntimeService::ActiveContext), "activeContexts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intent_name="
      @intent_name.inspect(io)
      io << ", nlu_intent_confidence="
      @nlu_intent_confidence.inspect(io)
      io << ", alternative_intents="
      io << "[REDACTED]"
      io << ", slots="
      io << "[REDACTED]"
      io << ", session_attributes="
      io << "[REDACTED]"
      io << ", message="
      io << "[REDACTED]"
      io << ", sentiment_response="
      @sentiment_response.inspect(io)
      io << ", message_format="
      @message_format.inspect(io)
      io << ", dialog_state="
      @dialog_state.inspect(io)
      io << ", slot_to_elicit="
      @slot_to_elicit.inspect(io)
      io << ", response_card="
      @response_card.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", bot_version="
      @bot_version.inspect(io)
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An intent that Amazon Lex suggests satisfies the user's intent. Includes
  # the name of the intent, the confidence that Amazon Lex has that the
  # user's intent is satisfied, and the slots defined for the intent.
  class PredictedIntent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the intent that Amazon Lex suggests satisfies the user's
    # intent.
    member intent_name : ::String, "intentName"

    # Indicates how confident Amazon Lex is that an intent satisfies the
    # user's intent.
    member nlu_intent_confidence : AWS::LexRuntimeService::IntentConfidence, "nluIntentConfidence"

    # The slot and slot values associated with the predicted intent.
    member slots : ::Hash(::String, ::String), "slots"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intent_name="
      @intent_name.inspect(io)
      io << ", nlu_intent_confidence="
      @nlu_intent_confidence.inspect(io)
      io << ", slots="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot that contains the session data.
    member bot_name : ::String, "botName", ignore_serialize: true, required: true, http: {location: :label, wire: "botName"}

    # **Required.**
    # The alias in use for the bot that contains the session data.
    member bot_alias : ::String, "botAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "botAlias"}

    # **Required.**
    # The ID of the client application user. Amazon Lex uses this to
    # identify a user's conversation with your bot.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # Map of key/value pairs representing the session-specific context
    # information. It contains application information passed between Amazon
    # Lex and a client application.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # Sets the next action that the bot should take to fulfill the
    # conversation.
    member dialog_action : AWS::LexRuntimeService::DialogAction, "dialogAction"

    # A summary of the recent intents for the bot. You can use the intent
    # summary view to set a checkpoint label on an intent and modify
    # attributes of intents. You can also use it to remove or add intent
    # summary objects to the list.
    #
    # An intent that you modify or add to the list must make sense for the
    # bot. For example, the intent name must be valid for the bot. You must
    # provide valid values for:
    #
    # - `intentName`
    # - slot names
    # - `slotToElict`
    #
    # If you send the `recentIntentSummaryView` parameter in a `PutSession`
    # request, the contents of the new summary view replaces the old summary
    # view. For example, if a `GetSession` request returns three intents in
    # the summary view and you call `PutSession` with one intent in the
    # summary view, the next call to `GetSession` will only return one
    # intent.
    member recent_intent_summary_view : ::Array(AWS::LexRuntimeService::IntentSummary), "recentIntentSummaryView"

    # The message that Amazon Lex returns in the response can be either text
    # or speech based depending on the value of this field.
    #
    # - If the value is `text/plain; charset=utf-8`, Amazon Lex returns text
    #   in the response.
    # - If the value begins with `audio/`, Amazon Lex returns speech in the
    #   response. Amazon Lex uses Amazon Polly to generate the speech in the
    #   configuration that you specify. For example, if you specify
    #   `audio/mpeg` as the value, Amazon Lex returns speech in the MPEG
    #   format.
    # - If the value is `audio/pcm`, the speech is returned as `audio/pcm`
    #   in 16-bit, little endian format.
    # - The following are the accepted values: `audio/mpeg`
    # - `audio/ogg`
    # - `audio/pcm`
    # - `audio/*` (defaults to mpeg)
    # - `text/plain; charset=utf-8`
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # A list of contexts active for the request. A context can be activated
    # when a previous intent is fulfilled, or by including the context in
    # the request,
    #
    # If you don't specify a list of contexts, Amazon Lex will use the
    # current list of contexts for the session. If you specify an empty
    # list, all contexts for the session are cleared.
    member active_contexts : ::Array(AWS::LexRuntimeService::ActiveContext), "activeContexts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_name="
      @bot_name.inspect(io)
      io << ", bot_alias="
      @bot_alias.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", session_attributes="
      io << "[REDACTED]"
      io << ", dialog_action="
      io << "[REDACTED]"
      io << ", recent_intent_summary_view="
      io << "[REDACTED]"
      io << ", accept="
      @accept.inspect(io)
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutSessionResponse
    include ::JSON::Serializable

    # Content type as specified in the `Accept` HTTP header in the request.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The name of the current intent.
    @[::JSON::Field(key: "intentName", ignore_serialize: true)]
    @intent_name : ::String? = nil
    define_field_accessors(intent_name, ::String)

    # Map of zero or more intent slots Amazon Lex detected from the user
    # input during the conversation.
    #
    # Amazon Lex creates a resolution list containing likely values for a
    # slot. The value that it returns is determined by the
    # `valueSelectionStrategy` selected when the slot type was created or
    # updated. If `valueSelectionStrategy` is set to `ORIGINAL_VALUE`, the
    # value provided by the user is returned, if the user value is similar
    # to the slot values. If `valueSelectionStrategy` is set to
    # `TOP_RESOLUTION` Amazon Lex returns the first value in the resolution
    # list or, if there is no resolution list, null. If you don't specify a
    # `valueSelectionStrategy` the default is `ORIGINAL_VALUE`.
    @[::JSON::Field(key: "slots", ignore_serialize: true)]
    @slots : ::String? = nil
    define_field_accessors(slots, ::String)

    # Map of key/value pairs representing session-specific context
    # information.
    @[::JSON::Field(key: "sessionAttributes", ignore_serialize: true)]
    @session_attributes : ::String? = nil
    define_field_accessors(session_attributes, ::String)

    # **Deprecated.** The message field is deprecated, use the
    # encodedMessage field instead. The message field is available only in
    # the de-DE, en-AU, en-GB, en-US, es-419, es-ES, es-US, fr-CA, fr-FR and
    # it-IT locales.
    #
    # The next message that should be presented to the user.
    #
    # You can only use this field in the de-DE, en-AU, en-GB, en-US, es-419,
    # es-ES, es-US, fr-CA, fr-FR, and it-IT locales. In all other locales,
    # the `message` field is null. You should use the `encodedMessage` field
    # instead.
    @[::JSON::Field(key: "message", ignore_serialize: true)]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    # The next message that should be presented to the user.
    #
    # The `encodedMessage` field is base-64 encoded. You must decode the
    # field before you can use the value.
    @[::JSON::Field(key: "encodedMessage", ignore_serialize: true)]
    @encoded_message : ::String? = nil
    define_field_accessors(encoded_message, ::String)

    # The format of the response message. One of the following values:
    #
    # - `PlainText` - The message contains plain UTF-8 text.
    # - `CustomPayload` - The message is a custom format for the client.
    # - `SSML` - The message contains text formatted for voice output.
    # - `Composite` - The message contains an escaped JSON object containing
    #   one or more messages from the groups that messages were assigned to
    #   when the intent was created.
    @[::JSON::Field(key: "messageFormat", ignore_serialize: true, converter: AWS::LexRuntimeService::Converters::MessageFormatType)]
    @message_format : (AWS::LexRuntimeService::MessageFormatType | ::String)? = nil
    define_field_accessors(message_format, (AWS::LexRuntimeService::MessageFormatType | ::String))

    # - `ConfirmIntent` - Amazon Lex is expecting a "yes" or "no" response
    #   to confirm the intent before fulfilling an intent.
    # - `ElicitIntent` - Amazon Lex wants to elicit the user's intent.
    # - `ElicitSlot` - Amazon Lex is expecting the value of a slot for the
    #   current intent.
    # - `Failed` - Conveys that the conversation with the user has failed.
    #   This can happen for various reasons, including the user does not
    #   provide an appropriate response to prompts from the service, or if
    #   the Lambda function fails to fulfill the intent.
    # - `Fulfilled` - Conveys that the Lambda function has sucessfully
    #   fulfilled the intent.
    # - `ReadyForFulfillment` - Conveys that the client has to fulfill the
    #   intent.
    @[::JSON::Field(key: "dialogState", ignore_serialize: true, converter: AWS::LexRuntimeService::Converters::DialogState)]
    @dialog_state : (AWS::LexRuntimeService::DialogState | ::String)? = nil
    define_field_accessors(dialog_state, (AWS::LexRuntimeService::DialogState | ::String))

    # If the `dialogState` is `ElicitSlot`, returns the name of the slot for
    # which Amazon Lex is eliciting a value.
    @[::JSON::Field(key: "slotToElicit", ignore_serialize: true)]
    @slot_to_elicit : ::String? = nil
    define_field_accessors(slot_to_elicit, ::String)

    # The audio version of the message to convey to the user.
    @[::JSON::Field(key: "audioStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @audio_stream : ::IO? = nil
    define_field_accessors(audio_stream, ::IO)

    # A unique identifier for the session.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # A list of active contexts for the session.
    @[::JSON::Field(key: "activeContexts", ignore_serialize: true)]
    @active_contexts : ::String? = nil
    define_field_accessors(active_contexts, ::String)

    def initialize(
      @content_type : ::String? = nil,
      @intent_name : ::String? = nil,
      @slots : ::String? = nil,
      @session_attributes : ::String? = nil,
      @message : ::String? = nil,
      @encoded_message : ::String? = nil,
      @message_format : (AWS::LexRuntimeService::MessageFormatType | ::String)? = nil,
      @dialog_state : (AWS::LexRuntimeService::DialogState | ::String)? = nil,
      @slot_to_elicit : ::String? = nil,
      @audio_stream : ::IO? = nil,
      @session_id : ::String? = nil,
      @active_contexts : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.intent_name = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-intent-name"]?, ::String)
      result.slots = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slots"]?, ::String, base64: true)
      result.session_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-attributes"]?, ::String, base64: true)
      result.message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message"]?, ::String)
      result.encoded_message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-encoded-message"]?, ::String)
      result.message_format = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message-format"]?, (AWS::LexRuntimeService::MessageFormatType | ::String))
      result.dialog_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-dialog-state"]?, (AWS::LexRuntimeService::DialogState | ::String))
      result.slot_to_elicit = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slot-to-elicit"]?, ::String)
      result.audio_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result.active_contexts = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-active-contexts"]?, ::String, base64: true)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.audio_stream = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.intent_name = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-intent-name"]?, ::String)
      result.slots = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slots"]?, ::String, base64: true)
      result.session_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-attributes"]?, ::String, base64: true)
      result.message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message"]?, ::String)
      result.encoded_message = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-encoded-message"]?, ::String)
      result.message_format = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-message-format"]?, (AWS::LexRuntimeService::MessageFormatType | ::String))
      result.dialog_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-dialog-state"]?, (AWS::LexRuntimeService::DialogState | ::String))
      result.slot_to_elicit = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-slot-to-elicit"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result.active_contexts = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-active-contexts"]?, ::String, base64: true)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_type="
      @content_type.inspect(io)
      io << ", intent_name="
      @intent_name.inspect(io)
      io << ", slots="
      @slots.inspect(io)
      io << ", session_attributes="
      @session_attributes.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", encoded_message="
      io << "[REDACTED]"
      io << ", message_format="
      @message_format.inspect(io)
      io << ", dialog_state="
      @dialog_state.inspect(io)
      io << ", slot_to_elicit="
      @slot_to_elicit.inspect(io)
      io << ", audio_stream="
      @audio_stream.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input speech is too long.
  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # If you configure a response card when creating your bots, Amazon Lex
  # substitutes the session attributes and slot values that are available,
  # and then returns it. The response card can also come from a Lambda
  # function ( `dialogCodeHook` and `fulfillmentActivity` on an intent).
  class ResponseCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the response card format.
    member version : ::String, "version"

    # The content type of the response.
    member content_type : (AWS::LexRuntimeService::ContentType | ::String), "contentType", converter: AWS::LexRuntimeService::Converters::ContentType

    # An array of attachment objects representing options.
    member generic_attachments : ::Array(AWS::LexRuntimeService::GenericAttachment), "genericAttachments"

    define_shape_methods
  end

  # The sentiment expressed in an utterance.
  #
  # When the bot is configured to send utterances to Amazon Comprehend for
  # sentiment analysis, this field structure contains the result of the
  # analysis.
  class SentimentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inferred sentiment that Amazon Comprehend has the highest
    # confidence in.
    member sentiment_label : ::String, "sentimentLabel"

    # The likelihood that the sentiment was correctly inferred.
    member sentiment_score : ::String, "sentimentScore"

    define_shape_methods
  end

  struct UnsupportedMediaTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The Content-Type header (`PostContent` API) has an invalid value.
  class UnsupportedMediaTypeException < ServiceError
    json_error UnsupportedMediaTypeExceptionPayload, message: message, message_key: "message"
  end
end
