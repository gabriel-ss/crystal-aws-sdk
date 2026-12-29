require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LexRuntimeV2
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about the contexts that a user is using in a
  # session. You can configure Amazon Lex V2 to set a context when an intent
  # is fulfilled, or you can set a context using the , , or operations.
  #
  # Use a context to indicate to Amazon Lex V2 intents that should be used
  # as follow-up intents. For example, if the active context is
  # `order-fulfilled`, only intents that have `order-fulfilled` configured
  # as a trigger are considered for follow up.
  class ActiveContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the context.
    member name : ::String, "name", required: true

    # **Required.**
    # Indicates the number of turns or seconds that the context is active.
    # Once the time to live expires, the context is no longer returned in a
    # response.
    member time_to_live : AWS::LexRuntimeV2::ActiveContextTimeToLive, "timeToLive", required: true

    # **Required.**
    # A list of contexts active for the request. A context can be activated
    # when a previous intent is fulfilled, or by including the context in
    # the request.
    #
    # If you don't specify a list of contexts, Amazon Lex V2 will use the
    # current list of contexts for the session. If you specify an empty
    # list, all contexts for the session are cleared.
    member context_attributes : ::Hash(::String, ::String), "contextAttributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", time_to_live="
      @time_to_live.inspect(io)
      io << ", context_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The time that a context is active. You can specify the time to live in
  # seconds or in conversation turns.
  class ActiveContextTimeToLive
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of seconds that the context is active. You can specify
    # between 5 and 86400 seconds (24 hours).
    member time_to_live_in_seconds : ::Int32, "timeToLiveInSeconds", required: true

    # **Required.**
    # The number of turns that the context is active. You can specify up to
    # 20 turns. Each request and response from the bot is a turn.
    member turns_to_live : ::Int32, "turnsToLive", required: true

    define_shape_methods
  end

  # Represents a chunk of audio sent from the client application to Amazon
  # Lex V2. The audio is all or part of an utterance from the user.
  #
  # Amazon Lex V2 accumulates audio chunks until it recognizes a natural
  # pause in speech before processing the input.
  class AudioInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encoding used for the audio chunk. You must use 8 KHz PCM 16-bit
    # mono-channel little-endian format. The value of the field should be:
    #
    # `audio/lpcm; sample-rate=8000; sample-size-bits=16; channel-count=1;
    # is-big-endian=false`
    member content_type : ::String, "contentType", required: true

    # An encoded stream of audio.
    member audio_chunk : ::Bytes, "audioChunk", converter: AWS::JSON::Base64Converter

    # A unique identifier that your application assigns to the event. You
    # can use this to identify events in logs.
    member event_id : ::String, "eventId"

    # A timestamp set by the client of the date and time that the event was
    # sent to Amazon Lex V2.
    member client_timestamp_millis : ::Int64, "clientTimestampMillis", default: 0_i64

    define_shape_methods
  end

  # An event sent from Amazon Lex V2 to your client application containing
  # audio to play to the user.
  class AudioResponseEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A chunk of the audio to play.
    member audio_chunk : ::Bytes, "audioChunk", converter: AWS::JSON::Base64Converter

    # The encoding of the audio chunk. This is the same as the encoding
    # configure in the `contentType` field of the `ConfigurationEvent`.
    member content_type : ::String, "contentType"

    # A unique identifier of the event sent by Amazon Lex V2. The identifier
    # is in the form `RESPONSE-N`, where N is a number starting with one and
    # incremented for each event sent by Amazon Lex V2 in the current
    # session.
    member event_id : ::String, "eventId"

    define_shape_methods
  end

  struct BadGatewayExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class BadGatewayException < ServiceError
    json_error BadGatewayExceptionPayload, message: message, message_key: "message"
  end

  # A button that appears on a response card show to the user.
  class Button
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text that is displayed on the button.
    member text : ::String, "text", required: true

    # **Required.**
    # The value returned to Amazon Lex V2 when a user chooses the button.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Provides a score that indicates the confidence that Amazon Lex V2 has
  # that an intent is the one that satisfies the user's intent.
  class ConfidenceScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A score that indicates how confident Amazon Lex V2 is that an intent
    # satisfies the user's intent. Ranges between 0.00 and 1.00. Higher
    # scores indicate higher confidence.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The initial event sent from the application to Amazon Lex V2 to
  # configure the conversation, including session and request attributes and
  # the response content type.
  class ConfigurationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The message that Amazon Lex V2 returns in the response can be either
    # text or speech based on the `responseContentType` value.
    #
    # - If the value is `text/plain;charset=utf-8`, Amazon Lex V2 returns
    #   text in the response.
    # - If the value begins with `audio/`, Amazon Lex V2 returns speech in
    #   the response. Amazon Lex V2 uses Amazon Polly to generate the speech
    #   using the configuration that you specified in the
    #   `requestContentType` parameter. For example, if you specify
    #   `audio/mpeg` as the value, Amazon Lex V2 returns speech in the MPEG
    #   format.
    # - If the value is `audio/pcm`, the speech returned is audio/pcm in
    #   16-bit, little-endian format.
    # - The following are the accepted values: audio/mpeg
    # - audio/ogg
    # - audio/pcm
    # - audio/* (defaults to mpeg)
    # - text/plain; charset=utf-8
    member response_content_type : ::String, "responseContentType", required: true

    # Request-specific information passed between the client application and
    # Amazon Lex V2.
    #
    # The namespace `x-amz-lex:` is reserved for special attributes. Don't
    # create any request attributes for prefix `x-amz-lex:`.
    member request_attributes : ::Hash(::String, ::String), "requestAttributes"

    member session_state : AWS::LexRuntimeV2::SessionState, "sessionState"

    # A list of messages to send to the user.
    #
    # If you set the `welcomeMessage` field, you must also set the
    # [`DialogAction`](https://docs.aws.amazon.com/lexv2/latest/dg/API_runtime_DialogAction.html)
    # structure's
    # [`type`](https://docs.aws.amazon.com/lexv2/latest/dg/API_runtime_DialogAction.html#lexv2-Type-runtime_DialogAction-type)
    # field.
    member welcome_messages : ::Array(AWS::LexRuntimeV2::Message), "welcomeMessages"

    # Determines whether Amazon Lex V2 should send audio responses to the
    # client application.
    #
    # Set this field to false when the client is operating in a playback
    # mode where audio responses are played to the user. If the client isn't
    # operating in playback mode, such as a text chat application, set this
    # to true so that Amazon Lex V2 doesn't wait for the prompt to finish
    # playing on the client.
    member disable_playback : ::Bool, "disablePlayback", default: false

    # A unique identifier that your application assigns to the event. You
    # can use this to identify events in logs.
    member event_id : ::String, "eventId"

    # A timestamp set by the client of the date and time that the event was
    # sent to Amazon Lex V2.
    member client_timestamp_millis : ::Int64, "clientTimestampMillis", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " response_content_type="
      @response_content_type.inspect(io)
      io << ", request_attributes="
      @request_attributes.inspect(io)
      io << ", session_state="
      io << "[REDACTED]"
      io << ", welcome_messages="
      io << "[REDACTED]"
      io << ", disable_playback="
      @disable_playback.inspect(io)
      io << ", event_id="
      @event_id.inspect(io)
      io << ", client_timestamp_millis="
      @client_timestamp_millis.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::ConfirmationState, ConfirmationState,
    {Confirmed, "Confirmed", ""},
    {Denied, "Denied", ""},
    {None, "None", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::ConversationMode, ConversationMode,
    {Audio, "AUDIO", ""},
    {Text, "TEXT", ""},
  )

  # A DTMF character sent from the client application. DTMF characters are
  # typically sent from a phone keypad to represent numbers. For example,
  # you can have Amazon Lex V2 process a credit card number input from a
  # phone.
  class DTMFInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DTMF character that the user pressed. The allowed characters are A
    # - D, 0 - 9, # and *.
    member input_character : ::String, "inputCharacter", required: true

    # A unique identifier that your application assigns to the event. You
    # can use this to identify events in logs.
    member event_id : ::String, "eventId"

    # A timestamp set by the client of the date and time that the event was
    # sent to Amazon Lex V2.
    member client_timestamp_millis : ::Int64, "clientTimestampMillis", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_character="
      io << "[REDACTED]"
      io << ", event_id="
      @event_id.inspect(io)
      io << ", client_timestamp_millis="
      @client_timestamp_millis.inspect(io)
      io << ">"
    end
  end

  class DeleteSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot that contains the session data.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The alias identifier in use for the bot that contains the session
    # data.
    member bot_alias_id : ::String, "botAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAliasId"}

    # **Required.**
    # The locale where the session is in use.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the session to delete.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class DeleteSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contained the session data.
    member bot_id : ::String, "botId"

    # The alias identifier in use for the bot that contained the session
    # data.
    member bot_alias_id : ::String, "botAliasId"

    # The locale where the session was used.
    member locale_id : ::String, "localeId"

    # The identifier of the deleted session.
    member session_id : ::String, "sessionId"

    define_shape_methods
  end

  struct DependencyFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class DependencyFailedException < ServiceError
    json_error DependencyFailedExceptionPayload, message: message, message_key: "message"
  end

  # The next action that Amazon Lex V2 should take.
  class DialogAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The next action that the bot should take in its interaction with the
    # user. The following values are possible:
    #
    # - `Close` – Indicates that there will not be a response from the
    #   user. For example, the statement "Your order has been placed" does
    #   not require a response.
    # - `ConfirmIntent` – The next action is asking the user if the intent
    #   is complete and ready to be fulfilled. This is a yes/no question
    #   such as "Place the order?"
    # - `Delegate` – The next action is determined by Amazon Lex V2.
    # - `ElicitIntent` – The next action is to elicit an intent from the
    #   user.
    # - `ElicitSlot` – The next action is to elicit a slot value from the
    #   user.
    member type_ : (AWS::LexRuntimeV2::DialogActionType | ::String), "type", converter: AWS::LexRuntimeV2::Converters::DialogActionType, required: true

    # The name of the slot that should be elicited from the user.
    member slot_to_elicit : ::String, "slotToElicit"

    # Configures the slot to use spell-by-letter or spell-by-word style.
    # When you use a style on a slot, users can spell out their input to
    # make it clear to your bot.
    #
    # - Spell by letter - "b" "o" "b"
    # - Spell by word - "b as in boy" "o as in oscar" "b as in boy"
    #
    # For more information, see [Using spelling to enter slot
    # values](https://docs.aws.amazon.com/lexv2/latest/dg/spelling-styles.html).
    member slot_elicitation_style : (AWS::LexRuntimeV2::StyleType | ::String), "slotElicitationStyle", converter: AWS::LexRuntimeV2::Converters::StyleType

    # The name of the constituent sub slot of the composite slot specified
    # in slotToElicit that should be elicited from the user.
    member sub_slot_to_elicit : AWS::LexRuntimeV2::ElicitSubSlot, "subSlotToElicit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::DialogActionType, DialogActionType,
    {Close, "Close", ""},
    {ConfirmIntent, "ConfirmIntent", ""},
    {Delegate, "Delegate", ""},
    {ElicitIntent, "ElicitIntent", ""},
    {ElicitSlot, "ElicitSlot", ""},
    {None, "None", ""},
  )

  # A notification from the client that it is disconnecting from Amazon Lex
  # V2. Sending a `DisconnectionEvent` event is optional, but can help
  # identify a conversation in logs.
  class DisconnectionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier that your application assigns to the event. You
    # can use this to identify events in logs.
    member event_id : ::String, "eventId"

    # A timestamp set by the client of the date and time that the event was
    # sent to Amazon Lex V2.
    member client_timestamp_millis : ::Int64, "clientTimestampMillis", default: 0_i64

    define_shape_methods
  end

  # The specific constituent sub slot of the composite slot to elicit in
  # dialog action.
  class ElicitSubSlot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot that should be elicited from the user.
    member name : ::String, "name", required: true

    # The field is not supported.
    member sub_slot_to_elicit : AWS::LexRuntimeV2::ElicitSubSlot, "subSlotToElicit"

    define_shape_methods
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot that contains the session data.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The alias identifier in use for the bot that contains the session
    # data.
    member bot_alias_id : ::String, "botAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAliasId"}

    # **Required.**
    # The locale where the session is in use.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the session to return.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the returned session.
    member session_id : ::String, "sessionId"

    # A list of messages that were last sent to the user. The messages are
    # ordered based on the order that your returned the messages from your
    # Lambda function or the order that messages are defined in the bot.
    member messages : ::Array(AWS::LexRuntimeV2::Message), "messages"

    # A list of intents that Amazon Lex V2 determined might satisfy the
    # user's utterance.
    #
    # Each interpretation includes the intent, a score that indicates how
    # confident Amazon Lex V2 is that the interpretation is the correct one,
    # and an optional sentiment response that indicates the sentiment
    # expressed in the utterance.
    member interpretations : ::Array(AWS::LexRuntimeV2::Interpretation), "interpretations"

    # Represents the current state of the dialog between the user and the
    # bot.
    #
    # You can use this to determine the progress of the conversation and
    # what the next action might be.
    member session_state : AWS::LexRuntimeV2::SessionState, "sessionState"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", messages="
      io << "[REDACTED]"
      io << ", interpretations="
      @interpretations.inspect(io)
      io << ", session_state="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Event that Amazon Lex V2 sends to indicate that the stream is still open
  # between the client application and Amazon Lex V2
  class HeartbeatEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier of the event sent by Amazon Lex V2. The identifier
    # is in the form `RESPONSE-N`, where N is a number starting with one and
    # incremented for each event sent by Amazon Lex V2 in the current
    # session.
    member event_id : ::String, "eventId"

    define_shape_methods
  end

  # A card that is shown to the user by a messaging platform. You define the
  # contents of the card, the card is displayed by the platform.
  #
  # When you use a response card, the response from the user is constrained
  # to the text associated with a button on the card.
  class ImageResponseCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title to display on the response card. The format of the title is
    # determined by the platform displaying the response card.
    member title : ::String, "title", required: true

    # The subtitle to display on the response card. The format of the
    # subtitle is determined by the platform displaying the response card.
    member subtitle : ::String, "subtitle"

    # The URL of an image to display on the response card. The image URL
    # must be publicly available so that the platform displaying the
    # response card has access to the image.
    member image_url : ::String, "imageUrl"

    # A list of buttons that should be displayed on the response card. The
    # arrangement of the buttons is determined by the platform that displays
    # the button.
    member buttons : ::Array(AWS::LexRuntimeV2::Button), "buttons"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::InputMode, InputMode,
    {Text, "Text", ""},
    {Speech, "Speech", ""},
    {Dtmf, "DTMF", ""},
  )

  # The current intent that Amazon Lex V2 is attempting to fulfill.
  class Intent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent.
    member name : ::String, "name", required: true

    # A map of all of the slots for the intent. The name of the slot maps to
    # the value of the slot. If a slot has not been filled, the value is
    # null.
    member slots : ::Hash(::String, AWS::LexRuntimeV2::Slot), "slots"

    # Indicates the fulfillment state for the intent. The meanings of each
    # value are as follows:
    #
    # - `Failed` – The bot failed to fulfill the intent.
    # - `Fulfilled` – The bot has completed fulfillment of the intent.
    # - `FulfillmentInProgress` – The bot is in the middle of fulfilling
    #   the intent.
    # - `InProgress` – The bot is in the middle of eliciting the slot
    #   values that are necessary to fulfill the intent.
    # - `ReadyForFulfillment` – The bot has elicited all the slot values
    #   for the intent and is ready to fulfill the intent.
    # - `Waiting` – The bot is waiting for a response from the user
    #   (limited to streaming conversations).
    member state : (AWS::LexRuntimeV2::IntentState | ::String), "state", converter: AWS::LexRuntimeV2::Converters::IntentState

    # Indicates whether the intent has been `Confirmed`, `Denied`, or `None`
    # if the confirmation stage has not yet been reached.
    member confirmation_state : (AWS::LexRuntimeV2::ConfirmationState | ::String), "confirmationState", converter: AWS::LexRuntimeV2::Converters::ConfirmationState

    define_shape_methods
  end

  # Contains the current state of the conversation between the client
  # application and Amazon Lex V2.
  class IntentResultEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the input to the operation was text, speech, or from
    # a touch-tone keypad.
    member input_mode : (AWS::LexRuntimeV2::InputMode | ::String), "inputMode", converter: AWS::LexRuntimeV2::Converters::InputMode

    # A list of intents that Amazon Lex V2 determined might satisfy the
    # user's utterance.
    #
    # Each interpretation includes the intent, a score that indicates how
    # confident Amazon Lex V2 is that the interpretation is the correct one,
    # and an optional sentiment response that indicates the sentiment
    # expressed in the utterance.
    member interpretations : ::Array(AWS::LexRuntimeV2::Interpretation), "interpretations"

    member session_state : AWS::LexRuntimeV2::SessionState, "sessionState"

    # The attributes sent in the request.
    member request_attributes : ::Hash(::String, ::String), "requestAttributes"

    # The identifier of the session in use.
    member session_id : ::String, "sessionId"

    # A unique identifier of the event sent by Amazon Lex V2. The identifier
    # is in the form `RESPONSE-N`, where N is a number starting with one and
    # incremented for each event sent by Amazon Lex V2 in the current
    # session.
    member event_id : ::String, "eventId"

    # The bot member that is processing the intent.
    member recognized_bot_member : AWS::LexRuntimeV2::RecognizedBotMember, "recognizedBotMember"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_mode="
      @input_mode.inspect(io)
      io << ", interpretations="
      @interpretations.inspect(io)
      io << ", session_state="
      io << "[REDACTED]"
      io << ", request_attributes="
      @request_attributes.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", event_id="
      @event_id.inspect(io)
      io << ", recognized_bot_member="
      @recognized_bot_member.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::IntentState, IntentState,
    {Failed, "Failed", ""},
    {Fulfilled, "Fulfilled", ""},
    {InProgress, "InProgress", ""},
    {ReadyForFulfillment, "ReadyForFulfillment", ""},
    {Waiting, "Waiting", ""},
    {FulfillmentInProgress, "FulfillmentInProgress", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # An object containing information about an intent that Amazon Lex V2
  # determined might satisfy the user's utterance. The intents are ordered
  # by the confidence score.
  class Interpretation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Determines the threshold where Amazon Lex V2 will insert the
    # `AMAZON.FallbackIntent`, `AMAZON.KendraSearchIntent`, or both when
    # returning alternative intents in a response. `AMAZON.FallbackIntent`
    # and `AMAZON.KendraSearchIntent` are only inserted if they are
    # configured for the bot.
    member nlu_confidence : AWS::LexRuntimeV2::ConfidenceScore, "nluConfidence"

    # The sentiment expressed in an utterance.
    #
    # When the bot is configured to send utterances to Amazon Comprehend for
    # sentiment analysis, this field contains the result of the analysis.
    member sentiment_response : AWS::LexRuntimeV2::SentimentResponse, "sentimentResponse"

    # A list of intents that might satisfy the user's utterance. The intents
    # are ordered by the confidence score.
    member intent : AWS::LexRuntimeV2::Intent, "intent"

    # Specifies the service that interpreted the input.
    member interpretation_source : (AWS::LexRuntimeV2::InterpretationSource | ::String), "interpretationSource", converter: AWS::LexRuntimeV2::Converters::InterpretationSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::InterpretationSource, InterpretationSource,
    {Bedrock, "Bedrock", ""},
    {Lex, "Lex", ""},
  )

  # Container for text that is returned to the customer..
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates the type of response.
    member content_type : (AWS::LexRuntimeV2::MessageContentType | ::String), "contentType", converter: AWS::LexRuntimeV2::Converters::MessageContentType, required: true

    # The text of the message.
    member content : ::String, "content"

    member image_response_card : AWS::LexRuntimeV2::ImageResponseCard, "imageResponseCard"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_type="
      @content_type.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", image_response_card="
      @image_response_card.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::MessageContentType, MessageContentType,
    {CustomPayload, "CustomPayload", ""},
    {ImageResponseCard, "ImageResponseCard", ""},
    {PlainText, "PlainText", ""},
    {Ssml, "SSML", ""},
  )

  # Event sent from the client application to Amazon Lex V2 to indicate that
  # playback of audio is complete and that Amazon Lex V2 should start
  # processing the user's input.
  class PlaybackCompletionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier that your application assigns to the event. You
    # can use this to identify events in logs.
    member event_id : ::String, "eventId"

    # A timestamp set by the client of the date and time that the event was
    # sent to Amazon Lex V2.
    member client_timestamp_millis : ::Int64, "clientTimestampMillis", default: 0_i64

    define_shape_methods
  end

  # Event sent from Amazon Lex V2 to indicate to the client application
  # should stop playback of audio. For example, if the client is playing a
  # prompt that asks for the user's telephone number, the user might start
  # to say the phone number before the prompt is complete. Amazon Lex V2
  # sends this event to the client application to indicate that the user is
  # responding and that Amazon Lex V2 is processing their input.
  class PlaybackInterruptionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the type of user input that Amazon Lex V2 detected.
    member event_reason : (AWS::LexRuntimeV2::PlaybackInterruptionReason | ::String), "eventReason", converter: AWS::LexRuntimeV2::Converters::PlaybackInterruptionReason

    # The identifier of the event that contained the audio, DTMF, or text
    # that caused the interruption.
    member caused_by_event_id : ::String, "causedByEventId"

    # A unique identifier of the event sent by Amazon Lex V2. The identifier
    # is in the form `RESPONSE-N`, where N is a number starting with one and
    # incremented for each event sent by Amazon Lex V2 in the current
    # session.
    member event_id : ::String, "eventId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::PlaybackInterruptionReason, PlaybackInterruptionReason,
    {DtmfStartDetected, "DTMF_START_DETECTED", ""},
    {TextDetected, "TEXT_DETECTED", ""},
    {VoiceStartDetected, "VOICE_START_DETECTED", ""},
  )

  class PutSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot that receives the session data.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The alias identifier of the bot that receives the session data.
    member bot_alias_id : ::String, "botAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAliasId"}

    # **Required.**
    # The locale where the session is in use.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the session that receives the session data.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # A list of messages to send to the user. Messages are sent in the order
    # that they are defined in the list.
    member messages : ::Array(AWS::LexRuntimeV2::Message), "messages"

    # **Required.**
    # Sets the state of the session with the user. You can use this to set
    # the current intent, attributes, context, and dialog action. Use the
    # dialog action to determine the next step that Amazon Lex V2 should use
    # in the conversation with the user.
    member session_state : AWS::LexRuntimeV2::SessionState, "sessionState", required: true

    # Request-specific information passed between Amazon Lex V2 and the
    # client application.
    #
    # The namespace `x-amz-lex:` is reserved for special attributes. Don't
    # create any request attributes with the prefix `x-amz-lex:`.
    member request_attributes : ::Hash(::String, ::String), "requestAttributes"

    # The message that Amazon Lex V2 returns in the response can be either
    # text or speech depending on the value of this parameter.
    #
    # - If the value is `text/plain; charset=utf-8`, Amazon Lex V2 returns
    #   text in the response.
    member response_content_type : ::String, "responseContentType", ignore_serialize: true, http: {location: :header, wire: "ResponseContentType"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_alias_id="
      @bot_alias_id.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", messages="
      io << "[REDACTED]"
      io << ", session_state="
      io << "[REDACTED]"
      io << ", request_attributes="
      @request_attributes.inspect(io)
      io << ", response_content_type="
      @response_content_type.inspect(io)
      io << ">"
    end
  end

  class PutSessionResponse
    include ::JSON::Serializable

    # The type of response. Same as the type specified in the
    # `responseContentType` field in the request.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # A list of messages that were last sent to the user. The messages are
    # ordered based on how you return the messages from you Lambda function
    # or the order that the messages are defined in the bot.
    @[::JSON::Field(key: "messages", ignore_serialize: true)]
    @messages : ::String? = nil
    define_field_accessors(messages, ::String)

    # A base-64-encoded gzipped field that represents the current state of
    # the dialog between the user and the bot. Use this to determine the
    # progress of the conversation and what the next action may be.
    @[::JSON::Field(key: "sessionState", ignore_serialize: true)]
    @session_state : ::String? = nil
    define_field_accessors(session_state, ::String)

    # A base-64-encoded gzipped field that provides request-specific
    # information passed between the client application and Amazon Lex V2.
    # These are the same as the `requestAttribute` parameter in the call to
    # the `PutSession` operation.
    @[::JSON::Field(key: "requestAttributes", ignore_serialize: true)]
    @request_attributes : ::String? = nil
    define_field_accessors(request_attributes, ::String)

    # The identifier of the session that received the data.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # If the requested content type was audio, the audio version of the
    # message to convey to the user.
    @[::JSON::Field(key: "audioStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @audio_stream : ::IO? = nil
    define_field_accessors(audio_stream, ::IO)

    def initialize(
      @content_type : ::String? = nil,
      @messages : ::String? = nil,
      @session_state : ::String? = nil,
      @request_attributes : ::String? = nil,
      @session_id : ::String? = nil,
      @audio_stream : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.messages = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-messages"]?, ::String)
      result.session_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-state"]?, ::String)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result.audio_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.audio_stream = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.messages = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-messages"]?, ::String)
      result.session_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-state"]?, ::String)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result
    end
  end

  class RecognizeTextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot that processes the request.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The alias identifier in use for the bot that processes the request.
    member bot_alias_id : ::String, "botAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAliasId"}

    # **Required.**
    # The locale where the session is in use.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the user session that is having the conversation.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The text that the user entered. Amazon Lex V2 interprets this text.
    member text : ::String, "text", required: true

    # The current state of the dialog between the user and the bot.
    member session_state : AWS::LexRuntimeV2::SessionState, "sessionState"

    # Request-specific information passed between the client application and
    # Amazon Lex V2
    #
    # The namespace `x-amz-lex:` is reserved for special attributes. Don't
    # create any request attributes with the prefix `x-amz-lex:`.
    member request_attributes : ::Hash(::String, ::String), "requestAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_alias_id="
      @bot_alias_id.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", session_state="
      io << "[REDACTED]"
      io << ", request_attributes="
      @request_attributes.inspect(io)
      io << ">"
    end
  end

  class RecognizeTextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of messages last sent to the user. The messages are ordered
    # based on the order that you returned the messages from your Lambda
    # function or the order that the messages are defined in the bot.
    member messages : ::Array(AWS::LexRuntimeV2::Message), "messages"

    # Represents the current state of the dialog between the user and the
    # bot.
    #
    # Use this to determine the progress of the conversation and what the
    # next action may be.
    member session_state : AWS::LexRuntimeV2::SessionState, "sessionState"

    # A list of intents that Amazon Lex V2 determined might satisfy the
    # user's utterance.
    #
    # Each interpretation includes the intent, a score that indicates now
    # confident Amazon Lex V2 is that the interpretation is the correct one,
    # and an optional sentiment response that indicates the sentiment
    # expressed in the utterance.
    member interpretations : ::Array(AWS::LexRuntimeV2::Interpretation), "interpretations"

    # The attributes sent in the request.
    member request_attributes : ::Hash(::String, ::String), "requestAttributes"

    # The identifier of the session in use.
    member session_id : ::String, "sessionId"

    # The bot member that recognized the text.
    member recognized_bot_member : AWS::LexRuntimeV2::RecognizedBotMember, "recognizedBotMember"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", session_state="
      io << "[REDACTED]"
      io << ", interpretations="
      @interpretations.inspect(io)
      io << ", request_attributes="
      @request_attributes.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", recognized_bot_member="
      @recognized_bot_member.inspect(io)
      io << ">"
    end
  end

  class RecognizeUtteranceRequest
    include ::JSON::Serializable

    # **Required.**
    # The identifier of the bot that should receive the request.
    @[::JSON::Field(key: "botId", ignore_serialize: true)]
    @bot_id : ::String? = nil
    define_field_accessors(bot_id, ::String)

    # **Required.**
    # The alias identifier in use for the bot that should receive the
    # request.
    @[::JSON::Field(key: "botAliasId", ignore_serialize: true)]
    @bot_alias_id : ::String? = nil
    define_field_accessors(bot_alias_id, ::String)

    # **Required.**
    # The locale where the session is in use.
    @[::JSON::Field(key: "localeId", ignore_serialize: true)]
    @locale_id : ::String? = nil
    define_field_accessors(locale_id, ::String)

    # **Required.**
    # The identifier of the session in use.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # Sets the state of the session with the user. You can use this to set
    # the current intent, attributes, context, and dialog action. Use the
    # dialog action to determine the next step that Amazon Lex V2 should use
    # in the conversation with the user.
    #
    # The `sessionState` field must be compressed using gzip and then base64
    # encoded before sending to Amazon Lex V2.
    @[::JSON::Field(key: "sessionState", ignore_serialize: true)]
    @session_state : ::String? = nil
    define_field_accessors(session_state, ::String)

    # Request-specific information passed between the client application and
    # Amazon Lex V2
    #
    # The namespace `x-amz-lex:` is reserved for special attributes. Don't
    # create any request attributes for prefix `x-amz-lex:`.
    #
    # The `requestAttributes` field must be compressed using gzip and then
    # base64 encoded before sending to Amazon Lex V2.
    @[::JSON::Field(key: "requestAttributes", ignore_serialize: true)]
    @request_attributes : ::String? = nil
    define_field_accessors(request_attributes, ::String)

    # **Required.**
    # Indicates the format for audio input or that the content is text. The
    # header must start with one of the following prefixes:
    #
    # - PCM format, audio data must be in little-endian byte order.
    #   audio/l16; rate=16000; channels=1
    # - audio/x-l16; sample-rate=16000; channel-count=1
    # - audio/lpcm; sample-rate=8000; sample-size-bits=16; channel-count=1;
    #   is-big-endian=false
    #
    # Opus format
    #
    # - audio/x-cbr-opus-with-preamble;preamble-size=0;bit-rate=256000;frame-size-milliseconds=4
    #
    # Text format
    #
    # - text/plain; charset=utf-8
    @[::JSON::Field(key: "requestContentType", ignore_serialize: true)]
    @request_content_type : ::String? = nil
    define_field_accessors(request_content_type, ::String)

    # The message that Amazon Lex V2 returns in the response can be either
    # text or speech based on the `responseContentType` value.
    #
    # - If the value is `text/plain;charset=utf-8`, Amazon Lex V2 returns
    #   text in the response.
    # - If the value begins with `audio/`, Amazon Lex V2 returns speech in
    #   the response. Amazon Lex V2 uses Amazon Polly to generate the speech
    #   using the configuration that you specified in the
    #   `responseContentType` parameter. For example, if you specify
    #   `audio/mpeg` as the value, Amazon Lex V2 returns speech in the MPEG
    #   format.
    # - If the value is `audio/pcm`, the speech returned is `audio/pcm` at
    #   16 KHz in 16-bit, little-endian format.
    # - The following are the accepted values: audio/mpeg
    # - audio/ogg
    # - audio/pcm (16 KHz)
    # - audio/* (defaults to mpeg)
    # - text/plain; charset=utf-8
    @[::JSON::Field(key: "responseContentType", ignore_serialize: true)]
    @response_content_type : ::String? = nil
    define_field_accessors(response_content_type, ::String)

    # User input in PCM or Opus audio format or text format as described in
    # the `requestContentType` parameter.
    @[::JSON::Field(key: "inputStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @input_stream : ::IO? = nil
    define_field_accessors(input_stream, ::IO)

    def initialize(
      @bot_id : ::String? = nil,
      @bot_alias_id : ::String? = nil,
      @locale_id : ::String? = nil,
      @session_id : ::String? = nil,
      @session_state : ::String? = nil,
      @request_attributes : ::String? = nil,
      @request_content_type : ::String? = nil,
      @response_content_type : ::String? = nil,
      @input_stream : ::IO? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __session_state = @session_state
      headers.add("x-amz-lex-session-state", AWS::Core::HttpField.to_header(__session_state)) unless __session_state.nil?
      __request_attributes = @request_attributes
      headers.add("x-amz-lex-request-attributes", AWS::Core::HttpField.to_header(__request_attributes)) unless __request_attributes.nil?
      __request_content_type = @request_content_type
      headers.add("Content-Type", AWS::Core::HttpField.to_header(__request_content_type)) unless __request_content_type.nil?
      __response_content_type = @response_content_type
      headers.add("Response-Content-Type", AWS::Core::HttpField.to_header(__response_content_type)) unless __response_content_type.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("RecognizeUtteranceRequest", "bot_id") if @bot_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("RecognizeUtteranceRequest", "bot_alias_id") if @bot_alias_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("RecognizeUtteranceRequest", "locale_id") if @locale_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("RecognizeUtteranceRequest", "session_id") if @session_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("RecognizeUtteranceRequest", "request_content_type") if @request_content_type.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.session_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-state"]?, ::String)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String)
      result.request_content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.response_content_type = AWS::Core::HttpField.from_header(response.headers["Response-Content-Type"]?, ::String)
      result.input_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.input_stream = __body_io
      result.session_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-state"]?, ::String)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String)
      result.request_content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.response_content_type = AWS::Core::HttpField.from_header(response.headers["Response-Content-Type"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_alias_id="
      @bot_alias_id.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", session_state="
      io << "[REDACTED]"
      io << ", request_attributes="
      io << "[REDACTED]"
      io << ", request_content_type="
      @request_content_type.inspect(io)
      io << ", response_content_type="
      @response_content_type.inspect(io)
      io << ", input_stream="
      @input_stream.inspect(io)
      io << ">"
    end
  end

  class RecognizeUtteranceResponse
    include ::JSON::Serializable

    # Indicates whether the input mode to the operation was text, speech, or
    # from a touch-tone keypad.
    @[::JSON::Field(key: "inputMode", ignore_serialize: true)]
    @input_mode : ::String? = nil
    define_field_accessors(input_mode, ::String)

    # Content type as specified in the `responseContentType` in the request.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # A list of messages that were last sent to the user. The messages are
    # ordered based on the order that you returned the messages from your
    # Lambda function or the order that the messages are defined in the bot.
    #
    # The `messages` field is compressed with gzip and then base64 encoded.
    # Before you can use the contents of the field, you must decode and
    # decompress the contents. See the example for a simple function to
    # decode and decompress the contents.
    @[::JSON::Field(key: "messages", ignore_serialize: true)]
    @messages : ::String? = nil
    define_field_accessors(messages, ::String)

    # A list of intents that Amazon Lex V2 determined might satisfy the
    # user's utterance.
    #
    # Each interpretation includes the intent, a score that indicates how
    # confident Amazon Lex V2 is that the interpretation is the correct one,
    # and an optional sentiment response that indicates the sentiment
    # expressed in the utterance.
    #
    # The `interpretations` field is compressed with gzip and then base64
    # encoded. Before you can use the contents of the field, you must decode
    # and decompress the contents. See the example for a simple function to
    # decode and decompress the contents.
    @[::JSON::Field(key: "interpretations", ignore_serialize: true)]
    @interpretations : ::String? = nil
    define_field_accessors(interpretations, ::String)

    # Represents the current state of the dialog between the user and the
    # bot.
    #
    # Use this to determine the progress of the conversation and what the
    # next action might be.
    #
    # The `sessionState` field is compressed with gzip and then base64
    # encoded. Before you can use the contents of the field, you must decode
    # and decompress the contents. See the example for a simple function to
    # decode and decompress the contents.
    @[::JSON::Field(key: "sessionState", ignore_serialize: true)]
    @session_state : ::String? = nil
    define_field_accessors(session_state, ::String)

    # The attributes sent in the request.
    #
    # The `requestAttributes` field is compressed with gzip and then base64
    # encoded. Before you can use the contents of the field, you must decode
    # and decompress the contents.
    @[::JSON::Field(key: "requestAttributes", ignore_serialize: true)]
    @request_attributes : ::String? = nil
    define_field_accessors(request_attributes, ::String)

    # The identifier of the session in use.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # The text used to process the request.
    #
    # If the input was an audio stream, the `inputTranscript` field contains
    # the text extracted from the audio stream. This is the text that is
    # actually processed to recognize intents and slot values. You can use
    # this information to determine if Amazon Lex V2 is correctly processing
    # the audio that you send.
    #
    # The `inputTranscript` field is compressed with gzip and then base64
    # encoded. Before you can use the contents of the field, you must decode
    # and decompress the contents. See the example for a simple function to
    # decode and decompress the contents.
    @[::JSON::Field(key: "inputTranscript", ignore_serialize: true)]
    @input_transcript : ::String? = nil
    define_field_accessors(input_transcript, ::String)

    # The prompt or statement to send to the user. This is based on the bot
    # configuration and context. For example, if Amazon Lex V2 did not
    # understand the user intent, it sends the `clarificationPrompt`
    # configured for the bot. If the intent requires confirmation before
    # taking the fulfillment action, it sends the `confirmationPrompt`.
    # Another example: Suppose that the Lambda function successfully
    # fulfilled the intent, and sent a message to convey to the user. Then
    # Amazon Lex V2 sends that message in the response.
    @[::JSON::Field(key: "audioStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @audio_stream : ::IO? = nil
    define_field_accessors(audio_stream, ::IO)

    # The bot member that recognized the utterance.
    @[::JSON::Field(key: "recognizedBotMember", ignore_serialize: true)]
    @recognized_bot_member : ::String? = nil
    define_field_accessors(recognized_bot_member, ::String)

    def initialize(
      @input_mode : ::String? = nil,
      @content_type : ::String? = nil,
      @messages : ::String? = nil,
      @interpretations : ::String? = nil,
      @session_state : ::String? = nil,
      @request_attributes : ::String? = nil,
      @session_id : ::String? = nil,
      @input_transcript : ::String? = nil,
      @audio_stream : ::IO? = nil,
      @recognized_bot_member : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.input_mode = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-input-mode"]?, ::String)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.messages = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-messages"]?, ::String)
      result.interpretations = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-interpretations"]?, ::String)
      result.session_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-state"]?, ::String)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result.input_transcript = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-input-transcript"]?, ::String)
      result.audio_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.recognized_bot_member = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-recognized-bot-member"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.audio_stream = __body_io
      result.input_mode = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-input-mode"]?, ::String)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.messages = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-messages"]?, ::String)
      result.interpretations = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-interpretations"]?, ::String)
      result.session_state = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-state"]?, ::String)
      result.request_attributes = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-request-attributes"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-session-id"]?, ::String)
      result.input_transcript = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-input-transcript"]?, ::String)
      result.recognized_bot_member = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-recognized-bot-member"]?, ::String)
      result
    end
  end

  # The bot member that processes the request.
  class RecognizedBotMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the bot member that processes the request.
    member bot_id : ::String, "botId", required: true

    # The name of the bot member that processes the request.
    member bot_name : ::String, "botName"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Provides an array of phrases that should be given preference when
  # resolving values for a slot.
  class RuntimeHintDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or more strings that Amazon Lex V2 should look for in the input to
    # the bot. Each phrase is given preference when deciding on slot values.
    member runtime_hint_values : ::Array(AWS::LexRuntimeV2::RuntimeHintValue), "runtimeHintValues"

    # A map of constituent sub slot names inside a composite slot in the
    # intent and the phrases that should be added for each sub slot. Inside
    # each composite slot hints, this structure provides a mechanism to add
    # granular sub slot phrases. Only sub slot hints are supported for
    # composite slots. The intent name, composite slot name and the
    # constituent sub slot names must exist.
    member sub_slot_hints : ::Hash(::String, AWS::LexRuntimeV2::RuntimeHintDetails), "subSlotHints"

    define_shape_methods
  end

  # Provides the phrase that Amazon Lex V2 should look for in the user's
  # input to the bot.
  class RuntimeHintValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phrase that Amazon Lex V2 should look for in the user's input to
    # the bot.
    member phrase : ::String, "phrase", required: true

    define_shape_methods
  end

  # You can provide Amazon Lex V2 with hints to the phrases that a customer
  # is likely to use for a slot. When a slot with hints is resolved, the
  # phrases in the runtime hints are preferred in the resolution. You can
  # provide hints for a maximum of 100 intents. You can provide a maximum of
  # 100 slots.
  #
  # Before you can use runtime hints with an existing bot, you must first
  # rebuild the bot.
  #
  # For more information, see [Using runtime hints to improve recognition of
  # slot
  # values](https://docs.aws.amazon.com/lexv2/latest/dg/using-hints.html).
  class RuntimeHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of the slots in the intent that should have runtime hints
    # added, and the phrases that should be added for each slot.
    #
    # The first level of the `slotHints` map is the name of the intent. The
    # second level is the name of the slot within the intent. For more
    # information, see [Using hints to improve
    # accuracy](https://docs.aws.amazon.com/lexv2/latest/dg/using-hints.html).
    #
    # The intent name and slot name must exist.
    member slot_hints : ::Hash(::String, ::Hash(::String, AWS::LexRuntimeV2::RuntimeHintDetails)), "slotHints"

    define_shape_methods
  end

  # Provides information about the sentiment expressed in a user's response
  # in a conversation. Sentiments are determined using Amazon Comprehend.
  # Sentiments are only returned if they are enabled for the bot.
  #
  # For more information, see [Determine
  # Sentiment](https://docs.aws.amazon.com/comprehend/latest/dg/how-sentiment.html)
  # in the *Amazon Comprehend developer guide*.
  class SentimentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The overall sentiment expressed in the user's response. This is the
    # sentiment most likely expressed by the user based on the analysis by
    # Amazon Comprehend.
    member sentiment : (AWS::LexRuntimeV2::SentimentType | ::String), "sentiment", converter: AWS::LexRuntimeV2::Converters::SentimentType

    member sentiment_score : AWS::LexRuntimeV2::SentimentScore, "sentimentScore"

    define_shape_methods
  end

  # The individual sentiment responses for the utterance.
  class SentimentScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `POSITIVE` sentiment.
    member positive : ::Float64, "positive", default: 0.0, converter: AWS::JSON::Float64Converter

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `NEGATIVE` sentiment.
    member negative : ::Float64, "negative", default: 0.0, converter: AWS::JSON::Float64Converter

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `NEUTRAL` sentiment.
    member neutral : ::Float64, "neutral", default: 0.0, converter: AWS::JSON::Float64Converter

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `MIXED` sentiment.
    member mixed : ::Float64, "mixed", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::SentimentType, SentimentType,
    {Mixed, "MIXED", ""},
    {Negative, "NEGATIVE", ""},
    {Neutral, "NEUTRAL", ""},
    {Positive, "POSITIVE", ""},
  )

  # The state of the user's session with Amazon Lex V2.
  class SessionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next step that Amazon Lex V2 should take in the conversation with
    # a user.
    member dialog_action : AWS::LexRuntimeV2::DialogAction, "dialogAction"

    # The active intent that Amazon Lex V2 is processing.
    member intent : AWS::LexRuntimeV2::Intent, "intent"

    # One or more contexts that indicate to Amazon Lex V2 the context of a
    # request. When a context is active, Amazon Lex V2 considers intents
    # with the matching context as a trigger as the next intent in a
    # session.
    member active_contexts : ::Array(AWS::LexRuntimeV2::ActiveContext), "activeContexts"

    # Map of key/value pairs representing session-specific context
    # information. It contains application information passed between Amazon
    # Lex V2 and a client application.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # A unique identifier for a specific request.
    member originating_request_id : ::String, "originatingRequestId"

    # Hints for phrases that a customer is likely to use for a slot. Amazon
    # Lex V2 uses the hints to help determine the correct value of a slot.
    member runtime_hints : AWS::LexRuntimeV2::RuntimeHints, "runtimeHints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dialog_action="
      @dialog_action.inspect(io)
      io << ", intent="
      @intent.inspect(io)
      io << ", active_contexts="
      io << "[REDACTED]"
      io << ", session_attributes="
      @session_attributes.inspect(io)
      io << ", originating_request_id="
      @originating_request_id.inspect(io)
      io << ", runtime_hints="
      @runtime_hints.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::Shape, Shape,
    {Scalar, "Scalar", ""},
    {List, "List", ""},
    {Composite, "Composite", ""},
  )

  # A value that Amazon Lex V2 uses to fulfill an intent.
  class Slot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current value of the slot.
    member value : AWS::LexRuntimeV2::Value, "value"

    # When the `shape` value is `List`, it indicates that the `values` field
    # contains a list of slot values. When the value is `Scalar`, it
    # indicates that the `value` field contains a single value.
    member shape : (AWS::LexRuntimeV2::Shape | ::String), "shape", converter: AWS::LexRuntimeV2::Converters::Shape

    # A list of one or more values that the user provided for the slot. For
    # example, if a for a slot that elicits pizza toppings, the values might
    # be "pepperoni" and "pineapple."
    member values : ::Array(AWS::LexRuntimeV2::Slot), "values"

    # The constituent sub slots of a composite slot.
    member sub_slots : ::Hash(::String, AWS::LexRuntimeV2::Slot), "subSlots"

    define_shape_methods
  end

  class StartConversationRequest
    include ::JSON::Serializable

    # **Required.**
    # The identifier of the bot to process the request.
    @[::JSON::Field(key: "botId", ignore_serialize: true)]
    @bot_id : ::String? = nil
    define_field_accessors(bot_id, ::String)

    # **Required.**
    # The alias identifier in use for the bot that processes the request.
    @[::JSON::Field(key: "botAliasId", ignore_serialize: true)]
    @bot_alias_id : ::String? = nil
    define_field_accessors(bot_alias_id, ::String)

    # **Required.**
    # The locale where the session is in use.
    @[::JSON::Field(key: "localeId", ignore_serialize: true)]
    @locale_id : ::String? = nil
    define_field_accessors(locale_id, ::String)

    # **Required.**
    # The identifier of the user session that is having the conversation.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # The conversation type that you are using the Amazon Lex V2. If the
    # conversation mode is `AUDIO` you can send both audio and DTMF
    # information. If the mode is `TEXT` you can only send text.
    @[::JSON::Field(key: "conversationMode", ignore_serialize: true, converter: AWS::LexRuntimeV2::Converters::ConversationMode)]
    @conversation_mode : (AWS::LexRuntimeV2::ConversationMode | ::String)? = nil
    define_field_accessors(conversation_mode, (AWS::LexRuntimeV2::ConversationMode | ::String))

    # **Required.**
    # Represents the stream of events to Amazon Lex V2 from your
    # application. The events are encoded as HTTP/2 data frames.
    @[::JSON::Field(key: "requestEventStream", ignore: true)]
    @request_event_stream : ::AWS::Core::EventStream::EventStream(AWS::LexRuntimeV2::StartConversationRequestEventStream::Type)? = nil
    define_field_accessors(request_event_stream, ::AWS::Core::EventStream::EventStream(AWS::LexRuntimeV2::StartConversationRequestEventStream::Type))

    def initialize(
      @bot_id : ::String? = nil,
      @bot_alias_id : ::String? = nil,
      @locale_id : ::String? = nil,
      @session_id : ::String? = nil,
      @conversation_mode : (AWS::LexRuntimeV2::ConversationMode | ::String)? = nil,
      @request_event_stream : ::AWS::Core::EventStream::EventStream(AWS::LexRuntimeV2::StartConversationRequestEventStream::Type)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __conversation_mode = @conversation_mode
      headers.add("x-amz-lex-conversation-mode", AWS::Core::HttpField.to_header(__conversation_mode)) unless __conversation_mode.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("StartConversationRequest", "bot_id") if @bot_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartConversationRequest", "bot_alias_id") if @bot_alias_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartConversationRequest", "locale_id") if @locale_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartConversationRequest", "session_id") if @session_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartConversationRequest", "request_event_stream") if @request_event_stream.nil?
      @request_event_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::LexRuntimeV2::StartConversationRequestEventStream::Variants::ConfigurationEvent
            __u1.value.validate!
          when AWS::LexRuntimeV2::StartConversationRequestEventStream::Variants::AudioInputEvent
            __u1.value.validate!
          when AWS::LexRuntimeV2::StartConversationRequestEventStream::Variants::DTMFInputEvent
            __u1.value.validate!
          when AWS::LexRuntimeV2::StartConversationRequestEventStream::Variants::TextInputEvent
            __u1.value.validate!
          when AWS::LexRuntimeV2::StartConversationRequestEventStream::Variants::PlaybackCompletionEvent
            __u1.value.validate!
          when AWS::LexRuntimeV2::StartConversationRequestEventStream::Variants::DisconnectionEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.conversation_mode = AWS::Core::HttpField.from_header(response.headers["x-amz-lex-conversation-mode"]?, (AWS::LexRuntimeV2::ConversationMode | ::String))
      result.request_event_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::LexRuntimeV2::StartConversationRequestEventStream.from_json(payload_body) : nil
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_alias_id="
      @bot_alias_id.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", conversation_mode="
      @conversation_mode.inspect(io)
      io << ", request_event_stream="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a stream of events between your application and Amazon Lex V2.
  module StartConversationRequestEventStream
    module Readers
      define_variant_readers(
        {as_configuration_event, Variants::ConfigurationEvent, AWS::LexRuntimeV2::ConfigurationEvent},
        {as_audio_input_event, Variants::AudioInputEvent, AWS::LexRuntimeV2::AudioInputEvent},
        {as_dtmf_input_event, Variants::DTMFInputEvent, AWS::LexRuntimeV2::DTMFInputEvent},
        {as_text_input_event, Variants::TextInputEvent, AWS::LexRuntimeV2::TextInputEvent},
        {as_playback_completion_event, Variants::PlaybackCompletionEvent, AWS::LexRuntimeV2::PlaybackCompletionEvent},
        {as_disconnection_event, Variants::DisconnectionEvent, AWS::LexRuntimeV2::DisconnectionEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration information sent from your client application to Amazon
      # Lex V2
      class ConfigurationEvent
        getter value : AWS::LexRuntimeV2::ConfigurationEvent

        def initialize(@value : AWS::LexRuntimeV2::ConfigurationEvent)
        end

        include Readers
        override_variant_reader(as_configuration_event, AWS::LexRuntimeV2::ConfigurationEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::ConfigurationEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Speech audio sent from your client application to Amazon Lex V2. Audio
      # starts accumulating when Amazon Lex V2 identifies a voice and
      # continues until a natural pause in the speech is found before
      # processing.
      class AudioInputEvent
        getter value : AWS::LexRuntimeV2::AudioInputEvent

        def initialize(@value : AWS::LexRuntimeV2::AudioInputEvent)
        end

        include Readers
        override_variant_reader(as_audio_input_event, AWS::LexRuntimeV2::AudioInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::AudioInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # DTMF information sent to Amazon Lex V2 by your application. Amazon Lex
      # V2 accumulates the DMTF information from when the user sends the first
      # character and ends
      #
      # - when there's a pause longer that the value configured for the end
      #   timeout.
      # - when there's a digit that is the configured end character.
      # - when Amazon Lex V2 accumulates characters equal to the maximum DTMF
      #   character configuration.
      class DTMFInputEvent
        getter value : AWS::LexRuntimeV2::DTMFInputEvent

        def initialize(@value : AWS::LexRuntimeV2::DTMFInputEvent)
        end

        include Readers
        override_variant_reader(as_dtmf_input_event, AWS::LexRuntimeV2::DTMFInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::DTMFInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Text sent from your client application to Amazon Lex V2. Each
      # `TextInputEvent` is processed individually.
      class TextInputEvent
        getter value : AWS::LexRuntimeV2::TextInputEvent

        def initialize(@value : AWS::LexRuntimeV2::TextInputEvent)
        end

        include Readers
        override_variant_reader(as_text_input_event, AWS::LexRuntimeV2::TextInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::TextInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Event sent from the client application to Amazon Lex V2 to indicate
      # that it has finished playing audio and that Amazon Lex V2 should start
      # listening for user input.
      class PlaybackCompletionEvent
        getter value : AWS::LexRuntimeV2::PlaybackCompletionEvent

        def initialize(@value : AWS::LexRuntimeV2::PlaybackCompletionEvent)
        end

        include Readers
        override_variant_reader(as_playback_completion_event, AWS::LexRuntimeV2::PlaybackCompletionEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::PlaybackCompletionEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Event sent from the client application to indicate to Amazon Lex V2
      # that the conversation is over.
      class DisconnectionEvent
        getter value : AWS::LexRuntimeV2::DisconnectionEvent

        def initialize(@value : AWS::LexRuntimeV2::DisconnectionEvent)
        end

        include Readers
        override_variant_reader(as_disconnection_event, AWS::LexRuntimeV2::DisconnectionEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::DisconnectionEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ConfigurationEvent | Variants::AudioInputEvent | Variants::DTMFInputEvent | Variants::TextInputEvent | Variants::PlaybackCompletionEvent | Variants::DisconnectionEvent | Unknown

    define_variant_factories(
      {configuration_event, ConfigurationEvent, AWS::LexRuntimeV2::ConfigurationEvent},
      {audio_input_event, AudioInputEvent, AWS::LexRuntimeV2::AudioInputEvent},
      {dtmf_input_event, DTMFInputEvent, AWS::LexRuntimeV2::DTMFInputEvent},
      {text_input_event, TextInputEvent, AWS::LexRuntimeV2::TextInputEvent},
      {playback_completion_event, PlaybackCompletionEvent, AWS::LexRuntimeV2::PlaybackCompletionEvent},
      {disconnection_event, DisconnectionEvent, AWS::LexRuntimeV2::DisconnectionEvent},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "ConfigurationEvent"      then Variants::ConfigurationEvent.new(pull)
                 when "AudioInputEvent"         then Variants::AudioInputEvent.new(pull)
                 when "DTMFInputEvent"          then Variants::DTMFInputEvent.new(pull)
                 when "TextInputEvent"          then Variants::TextInputEvent.new(pull)
                 when "PlaybackCompletionEvent" then Variants::PlaybackCompletionEvent.new(pull)
                 when "DisconnectionEvent"      then Variants::DisconnectionEvent.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StartConversationRequestEventStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StartConversationRequestEventStream",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ConfigurationEvent      then "ConfigurationEvent"
              in Variants::AudioInputEvent         then "AudioInputEvent"
              in Variants::DTMFInputEvent          then "DTMFInputEvent"
              in Variants::TextInputEvent          then "TextInputEvent"
              in Variants::PlaybackCompletionEvent then "PlaybackCompletionEvent"
              in Variants::DisconnectionEvent      then "DisconnectionEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LexRuntimeV2::StartConversationRequestEventStream::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::LexRuntimeV2::StartConversationRequestEventStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LexRuntimeV2::StartConversationRequestEventStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LexRuntimeV2::StartConversationRequestEventStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LexRuntimeV2::StartConversationRequestEventStream.to_json(__v, json) } }
        end
      end
    end
  end

  class StartConversationResponse
    include ::JSON::Serializable

    # Represents the stream of events from Amazon Lex V2 to your
    # application. The events are encoded as HTTP/2 data frames.
    @[::JSON::Field(key: "responseEventStream", ignore: true)]
    @response_event_stream : ::AWS::Core::EventStream::EventStream(AWS::LexRuntimeV2::StartConversationResponseEventStream::Type)? = nil
    define_field_accessors(response_event_stream, ::AWS::Core::EventStream::EventStream(AWS::LexRuntimeV2::StartConversationResponseEventStream::Type))

    def initialize(
      @response_event_stream : ::AWS::Core::EventStream::EventStream(AWS::LexRuntimeV2::StartConversationResponseEventStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::LexRuntimeV2::StartConversationResponseEventStream::Type)) : self
      result = new
      result.response_event_stream = event_stream
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " response_event_stream="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a stream of events between Amazon Lex V2 and your application.
  module StartConversationResponseEventStream
    module Readers
      define_variant_readers(
        {as_playback_interruption_event, Variants::PlaybackInterruptionEvent, AWS::LexRuntimeV2::PlaybackInterruptionEvent},
        {as_transcript_event, Variants::TranscriptEvent, AWS::LexRuntimeV2::TranscriptEvent},
        {as_intent_result_event, Variants::IntentResultEvent, AWS::LexRuntimeV2::IntentResultEvent},
        {as_text_response_event, Variants::TextResponseEvent, AWS::LexRuntimeV2::TextResponseEvent},
        {as_audio_response_event, Variants::AudioResponseEvent, AWS::LexRuntimeV2::AudioResponseEvent},
        {as_heartbeat_event, Variants::HeartbeatEvent, AWS::LexRuntimeV2::HeartbeatEvent},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::LexRuntimeV2::AccessDeniedException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::LexRuntimeV2::ResourceNotFoundException},
        {as_validation_exception, Variants::ValidationException, AWS::LexRuntimeV2::ValidationException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::LexRuntimeV2::ThrottlingException},
        {as_internal_server_exception, Variants::InternalServerException, AWS::LexRuntimeV2::InternalServerException},
        {as_conflict_exception, Variants::ConflictException, AWS::LexRuntimeV2::ConflictException},
        {as_dependency_failed_exception, Variants::DependencyFailedException, AWS::LexRuntimeV2::DependencyFailedException},
        {as_bad_gateway_exception, Variants::BadGatewayException, AWS::LexRuntimeV2::BadGatewayException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class PlaybackInterruptionEvent
        getter value : AWS::LexRuntimeV2::PlaybackInterruptionEvent

        def initialize(@value : AWS::LexRuntimeV2::PlaybackInterruptionEvent)
        end

        include Readers
        override_variant_reader(as_playback_interruption_event, AWS::LexRuntimeV2::PlaybackInterruptionEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::PlaybackInterruptionEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class TranscriptEvent
        getter value : AWS::LexRuntimeV2::TranscriptEvent

        def initialize(@value : AWS::LexRuntimeV2::TranscriptEvent)
        end

        include Readers
        override_variant_reader(as_transcript_event, AWS::LexRuntimeV2::TranscriptEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::TranscriptEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Event sent from Amazon Lex V2 to the client application containing the
      # current state of the conversation between the user and Amazon Lex V2.
      class IntentResultEvent
        getter value : AWS::LexRuntimeV2::IntentResultEvent

        def initialize(@value : AWS::LexRuntimeV2::IntentResultEvent)
        end

        include Readers
        override_variant_reader(as_intent_result_event, AWS::LexRuntimeV2::IntentResultEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::IntentResultEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class TextResponseEvent
        getter value : AWS::LexRuntimeV2::TextResponseEvent

        def initialize(@value : AWS::LexRuntimeV2::TextResponseEvent)
        end

        include Readers
        override_variant_reader(as_text_response_event, AWS::LexRuntimeV2::TextResponseEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::TextResponseEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class AudioResponseEvent
        getter value : AWS::LexRuntimeV2::AudioResponseEvent

        def initialize(@value : AWS::LexRuntimeV2::AudioResponseEvent)
        end

        include Readers
        override_variant_reader(as_audio_response_event, AWS::LexRuntimeV2::AudioResponseEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::AudioResponseEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class HeartbeatEvent
        getter value : AWS::LexRuntimeV2::HeartbeatEvent

        def initialize(@value : AWS::LexRuntimeV2::HeartbeatEvent)
        end

        include Readers
        override_variant_reader(as_heartbeat_event, AWS::LexRuntimeV2::HeartbeatEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::HeartbeatEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Exception thrown when the credentials passed with the request are
      # invalid or expired. Also thrown when the credentials in the request do
      # not have permission to access the `StartConversation` operation.
      class AccessDeniedException
        getter value : AWS::LexRuntimeV2::AccessDeniedException

        def initialize(@value : AWS::LexRuntimeV2::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::LexRuntimeV2::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Exception thrown if one of the input parameters points to a resource
      # that does not exist. For example, if the bot ID specified does not
      # exist.
      class ResourceNotFoundException
        getter value : AWS::LexRuntimeV2::ResourceNotFoundException

        def initialize(@value : AWS::LexRuntimeV2::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::LexRuntimeV2::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Exception thrown when one or more parameters could not be validated.
      # The `message` contains the name of the field that isn't valid.
      class ValidationException
        getter value : AWS::LexRuntimeV2::ValidationException

        def initialize(@value : AWS::LexRuntimeV2::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::LexRuntimeV2::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Exception thrown when your application exceeds the maximum number of
      # concurrent requests.
      class ThrottlingException
        getter value : AWS::LexRuntimeV2::ThrottlingException

        def initialize(@value : AWS::LexRuntimeV2::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::LexRuntimeV2::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An error occurred with Amazon Lex V2.
      class InternalServerException
        getter value : AWS::LexRuntimeV2::InternalServerException

        def initialize(@value : AWS::LexRuntimeV2::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::LexRuntimeV2::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Exception thrown when two clients are using the same AWS account,
      # Amazon Lex V2 bot, and session ID.
      class ConflictException
        getter value : AWS::LexRuntimeV2::ConflictException

        def initialize(@value : AWS::LexRuntimeV2::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::LexRuntimeV2::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class DependencyFailedException
        getter value : AWS::LexRuntimeV2::DependencyFailedException

        def initialize(@value : AWS::LexRuntimeV2::DependencyFailedException)
        end

        include Readers
        override_variant_reader(as_dependency_failed_exception, AWS::LexRuntimeV2::DependencyFailedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::DependencyFailedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class BadGatewayException
        getter value : AWS::LexRuntimeV2::BadGatewayException

        def initialize(@value : AWS::LexRuntimeV2::BadGatewayException)
        end

        include Readers
        override_variant_reader(as_bad_gateway_exception, AWS::LexRuntimeV2::BadGatewayException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LexRuntimeV2::BadGatewayException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PlaybackInterruptionEvent | Variants::TranscriptEvent | Variants::IntentResultEvent | Variants::TextResponseEvent | Variants::AudioResponseEvent | Variants::HeartbeatEvent | Variants::AccessDeniedException | Variants::ResourceNotFoundException | Variants::ValidationException | Variants::ThrottlingException | Variants::InternalServerException | Variants::ConflictException | Variants::DependencyFailedException | Variants::BadGatewayException | Unknown

    define_variant_factories(
      {playback_interruption_event, PlaybackInterruptionEvent, AWS::LexRuntimeV2::PlaybackInterruptionEvent},
      {transcript_event, TranscriptEvent, AWS::LexRuntimeV2::TranscriptEvent},
      {intent_result_event, IntentResultEvent, AWS::LexRuntimeV2::IntentResultEvent},
      {text_response_event, TextResponseEvent, AWS::LexRuntimeV2::TextResponseEvent},
      {audio_response_event, AudioResponseEvent, AWS::LexRuntimeV2::AudioResponseEvent},
      {heartbeat_event, HeartbeatEvent, AWS::LexRuntimeV2::HeartbeatEvent},
      {access_denied_exception, AccessDeniedException, AWS::LexRuntimeV2::AccessDeniedException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::LexRuntimeV2::ResourceNotFoundException},
      {validation_exception, ValidationException, AWS::LexRuntimeV2::ValidationException},
      {throttling_exception, ThrottlingException, AWS::LexRuntimeV2::ThrottlingException},
      {internal_server_exception, InternalServerException, AWS::LexRuntimeV2::InternalServerException},
      {conflict_exception, ConflictException, AWS::LexRuntimeV2::ConflictException},
      {dependency_failed_exception, DependencyFailedException, AWS::LexRuntimeV2::DependencyFailedException},
      {bad_gateway_exception, BadGatewayException, AWS::LexRuntimeV2::BadGatewayException},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "PlaybackInterruptionEvent" then Variants::PlaybackInterruptionEvent.new(pull)
                 when "TranscriptEvent"           then Variants::TranscriptEvent.new(pull)
                 when "IntentResultEvent"         then Variants::IntentResultEvent.new(pull)
                 when "TextResponseEvent"         then Variants::TextResponseEvent.new(pull)
                 when "AudioResponseEvent"        then Variants::AudioResponseEvent.new(pull)
                 when "HeartbeatEvent"            then Variants::HeartbeatEvent.new(pull)
                 when "AccessDeniedException"     then Variants::AccessDeniedException.new(pull)
                 when "ResourceNotFoundException" then Variants::ResourceNotFoundException.new(pull)
                 when "ValidationException"       then Variants::ValidationException.new(pull)
                 when "ThrottlingException"       then Variants::ThrottlingException.new(pull)
                 when "InternalServerException"   then Variants::InternalServerException.new(pull)
                 when "ConflictException"         then Variants::ConflictException.new(pull)
                 when "DependencyFailedException" then Variants::DependencyFailedException.new(pull)
                 when "BadGatewayException"       then Variants::BadGatewayException.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StartConversationResponseEventStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StartConversationResponseEventStream",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::PlaybackInterruptionEvent then "PlaybackInterruptionEvent"
              in Variants::TranscriptEvent           then "TranscriptEvent"
              in Variants::IntentResultEvent         then "IntentResultEvent"
              in Variants::TextResponseEvent         then "TextResponseEvent"
              in Variants::AudioResponseEvent        then "AudioResponseEvent"
              in Variants::HeartbeatEvent            then "HeartbeatEvent"
              in Variants::AccessDeniedException     then "AccessDeniedException"
              in Variants::ResourceNotFoundException then "ResourceNotFoundException"
              in Variants::ValidationException       then "ValidationException"
              in Variants::ThrottlingException       then "ThrottlingException"
              in Variants::InternalServerException   then "InternalServerException"
              in Variants::ConflictException         then "ConflictException"
              in Variants::DependencyFailedException then "DependencyFailedException"
              in Variants::BadGatewayException       then "BadGatewayException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LexRuntimeV2::StartConversationResponseEventStream::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::LexRuntimeV2::StartConversationResponseEventStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LexRuntimeV2::StartConversationResponseEventStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LexRuntimeV2::StartConversationResponseEventStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LexRuntimeV2::StartConversationResponseEventStream.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LexRuntimeV2::StyleType, StyleType,
    {Default, "Default", ""},
    {SpellByLetter, "SpellByLetter", ""},
    {SpellByWord, "SpellByWord", ""},
  )

  # The event sent from your client application to Amazon Lex V2 with text
  # input from the user.
  class TextInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text from the user. Amazon Lex V2 processes this as a complete
    # statement.
    member text : ::String, "text", required: true

    # A unique identifier that your application assigns to the event. You
    # can use this to identify events in logs.
    member event_id : ::String, "eventId"

    # A timestamp set by the client of the date and time that the event was
    # sent to Amazon Lex V2.
    member client_timestamp_millis : ::Int64, "clientTimestampMillis", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", event_id="
      @event_id.inspect(io)
      io << ", client_timestamp_millis="
      @client_timestamp_millis.inspect(io)
      io << ">"
    end
  end

  # The event sent from Amazon Lex V2 to your application with text to
  # present to the user.
  class TextResponseEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of messages to send to the user. Messages are ordered based on
    # the order that you returned the messages from your Lambda function or
    # the order that the messages are defined in the bot.
    member messages : ::Array(AWS::LexRuntimeV2::Message), "messages"

    # A unique identifier of the event sent by Amazon Lex V2. The identifier
    # is in the form `RESPONSE-N`, where N is a number starting with one and
    # incremented for each event sent by Amazon Lex V2 in the current
    # session.
    member event_id : ::String, "eventId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", event_id="
      @event_id.inspect(io)
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Event sent from Amazon Lex V2 to your client application that contains a
  # transcript of voice audio.
  class TranscriptEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transcript of the voice audio from the user.
    member transcript : ::String, "transcript"

    # A unique identifier of the event sent by Amazon Lex V2. The identifier
    # is in the form `RESPONSE-N`, where N is a number starting with one and
    # incremented for each event sent by Amazon Lex V2 in the current
    # session.
    member event_id : ::String, "eventId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about the value provided for a slot and Amazon Lex V2's
  # interpretation.
  class Value
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value that Amazon Lex V2 determines for the slot, given the user
    # input. The actual value depends on the setting of the value selection
    # strategy for the bot. You can choose to use the value entered by the
    # user, or you can have Amazon Lex V2 choose the first value in the
    # `resolvedValues` list.
    member interpreted_value : ::String, "interpretedValue", required: true

    # The part of the user's response to the slot elicitation that Amazon
    # Lex V2 determines is relevant to the slot value.
    member original_value : ::String, "originalValue"

    # A list of values that Amazon Lex V2 determines are possible
    # resolutions for the user input. The first value matches the
    # `interpretedValue`.
    member resolved_values : ::Array(::String), "resolvedValues"

    define_shape_methods
  end
end
