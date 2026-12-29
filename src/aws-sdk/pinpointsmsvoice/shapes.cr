require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PinpointSMSVoice
  struct AlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource specified in your request already exists.
  class AlreadyExistsException < ServiceError
    json_error AlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input you provided is invalid.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # An object that defines a message that contains text formatted using
  # Amazon Pinpoint Voice Instructions markup.
  class CallInstructionsMessageType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The language to use when delivering the message. For a complete list
    # of supported languages, see the Amazon Polly Developer Guide.
    member text : ::String, "Text"

    define_shape_methods
  end

  # An object that contains information about an event destination that
  # sends data to Amazon CloudWatch Logs.
  class CloudWatchLogsDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of an Amazon Identity and Access
    # Management (IAM) role that is able to write event data to an Amazon
    # CloudWatch destination.
    member iam_role_arn : ::String, "IamRoleArn"

    # The name of the Amazon CloudWatch Log Group that you want to record
    # events in.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  # Create a new event destination in a configuration set.
  class CreateConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ConfigurationSetName
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    member event_destination : AWS::PinpointSMSVoice::EventDestinationDefinition, "EventDestination"

    # A name that identifies the event destination.
    member event_destination_name : ::String, "EventDestinationName"

    define_shape_methods
  end

  # An empty object that indicates that the event destination was created
  # successfully.
  class CreateConfigurationSetEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to create a new configuration set.
  class CreateConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name that you want to give the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    define_shape_methods
  end

  # An empty object that indicates that the configuration set was
  # successfully created.
  class CreateConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ConfigurationSetName
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # **Required.**
    # EventDestinationName
    member event_destination_name : ::String, "EventDestinationName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventDestinationName"}

    define_shape_methods
  end

  # An empty object that indicates that the event destination was deleted
  # successfully.
  class DeleteConfigurationSetEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ConfigurationSetName
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    define_shape_methods
  end

  # An empty object that indicates that the configuration set was deleted
  # successfully.
  class DeleteConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object that defines an event destination.
  class EventDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cloud_watch_logs_destination : AWS::PinpointSMSVoice::CloudWatchLogsDestination, "CloudWatchLogsDestination"

    # Indicates whether or not the event destination is enabled. If the
    # event destination is enabled, then Amazon Pinpoint sends response data
    # to the specified event destination.
    member enabled : ::Bool, "Enabled"

    member kinesis_firehose_destination : AWS::PinpointSMSVoice::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    member matching_event_types : ::Array((AWS::PinpointSMSVoice::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoice::Converters::EventType)

    # A name that identifies the event destination configuration.
    member name : ::String, "Name"

    member sns_destination : AWS::PinpointSMSVoice::SnsDestination, "SnsDestination"

    define_shape_methods
  end

  # An object that defines a single event destination.
  class EventDestinationDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member cloud_watch_logs_destination : AWS::PinpointSMSVoice::CloudWatchLogsDestination, "CloudWatchLogsDestination"

    # Indicates whether or not the event destination is enabled. If the
    # event destination is enabled, then Amazon Pinpoint sends response data
    # to the specified event destination.
    member enabled : ::Bool, "Enabled"

    member kinesis_firehose_destination : AWS::PinpointSMSVoice::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    member matching_event_types : ::Array((AWS::PinpointSMSVoice::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoice::Converters::EventType)

    member sns_destination : AWS::PinpointSMSVoice::SnsDestination, "SnsDestination"

    define_shape_methods
  end

  # The types of events that are sent to the event destination.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoice::EventType, EventType,
    {InitiatedCall, "INITIATED_CALL", ""},
    {Ringing, "RINGING", ""},
    {Answered, "ANSWERED", ""},
    {CompletedCall, "COMPLETED_CALL", ""},
    {Busy, "BUSY", ""},
    {Failed, "FAILED", ""},
    {NoAnswer, "NO_ANSWER", ""},
  )

  class GetConfigurationSetEventDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ConfigurationSetName
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    define_shape_methods
  end

  # An object that contains information about an event destination.
  class GetConfigurationSetEventDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member event_destinations : ::Array(AWS::PinpointSMSVoice::EventDestination), "EventDestinations"

    define_shape_methods
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The API encountered an unexpected error and couldn't complete the
  # request. You might be able to successfully issue the request again in
  # the future.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "Message"
  end

  # An object that contains information about an event destination that
  # sends data to Amazon Kinesis Data Firehose.
  class KinesisFirehoseDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of an IAM role that can write data to
    # an Amazon Kinesis Data Firehose stream.
    member delivery_stream_arn : ::String, "DeliveryStreamArn"

    # The Amazon Resource Name (ARN) of the Amazon Kinesis Data Firehose
    # destination that you want to use in the event destination.
    member iam_role_arn : ::String, "IamRoleArn"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There are too many instances of the specified resource type.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListConfigurationSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to the API that indicates the
    # position in the list of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Used to specify the number of items that should be returned in the
    # response.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # An object that contains information about the configuration sets for
  # your account in the current region.
  class ListConfigurationSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains a list of configuration sets for your account
    # in the current region.
    member configuration_sets : ::Array(::String), "ConfigurationSets"

    # A token returned from a previous call to ListConfigurationSets to
    # indicate the position in the list of configuration sets.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you attempted to access doesn't exist.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # An object that defines a message that contains unformatted text.
  class PlainTextMessageType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The language to use when delivering the message. For a complete list
    # of supported languages, see the Amazon Polly Developer Guide.
    member language_code : ::String, "LanguageCode"

    # The plain (not SSML-formatted) text to deliver to the recipient.
    member text : ::String, "Text"

    # The name of the voice that you want to use to deliver the message. For
    # a complete list of supported voices, see the Amazon Polly Developer
    # Guide.
    member voice_id : ::String, "VoiceId"

    define_shape_methods
  end

  # An object that defines a message that contains SSML-formatted text.
  class SSMLMessageType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The language to use when delivering the message. For a complete list
    # of supported languages, see the Amazon Polly Developer Guide.
    member language_code : ::String, "LanguageCode"

    # The SSML-formatted text to deliver to the recipient.
    member text : ::String, "Text"

    # The name of the voice that you want to use to deliver the message. For
    # a complete list of supported voices, see the Amazon Polly Developer
    # Guide.
    member voice_id : ::String, "VoiceId"

    define_shape_methods
  end

  # SendVoiceMessageRequest
  class SendVoiceMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The phone number that appears on recipients' devices when they receive
    # the message.
    member caller_id : ::String, "CallerId"

    # The name of the configuration set that you want to use to send the
    # message.
    member configuration_set_name : ::String, "ConfigurationSetName"

    member content : AWS::PinpointSMSVoice::VoiceMessageContent, "Content"

    # The phone number that you want to send the voice message to.
    member destination_phone_number : ::String, "DestinationPhoneNumber"

    # The phone number that Amazon Pinpoint should use to send the voice
    # message. This isn't necessarily the phone number that appears on
    # recipients' devices when they receive the message, because you can
    # specify a CallerId parameter in the request.
    member origination_phone_number : ::String, "OriginationPhoneNumber"

    define_shape_methods
  end

  # An object that that contains the Message ID of a Voice message that was
  # sent successfully.
  class SendVoiceMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the voice message.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  # An object that contains information about an event destination that
  # sends data to Amazon SNS.
  class SnsDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the Amazon SNS topic that you want
    # to publish events to.
    member topic_arn : ::String, "TopicArn"

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You've issued too many requests to the resource. Wait a few minutes, and
  # then try again.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  # UpdateConfigurationSetEventDestinationRequest
  class UpdateConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ConfigurationSetName
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    member event_destination : AWS::PinpointSMSVoice::EventDestinationDefinition, "EventDestination"

    # **Required.**
    # EventDestinationName
    member event_destination_name : ::String, "EventDestinationName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventDestinationName"}

    define_shape_methods
  end

  # An empty object that indicates that the event destination was updated
  # successfully.
  class UpdateConfigurationSetEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object that contains a voice message and information about the
  # recipient that you want to send it to.
  class VoiceMessageContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member call_instructions_message : AWS::PinpointSMSVoice::CallInstructionsMessageType, "CallInstructionsMessage"

    member plain_text_message : AWS::PinpointSMSVoice::PlainTextMessageType, "PlainTextMessage"

    member ssml_message : AWS::PinpointSMSVoice::SSMLMessageType, "SSMLMessage"

    define_shape_methods
  end
end
