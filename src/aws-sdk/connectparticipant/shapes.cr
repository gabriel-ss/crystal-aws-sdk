require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConnectParticipant
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::ArtifactStatus, ArtifactStatus,
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  # The case-insensitive input to indicate standard MIME type that describes
  # the format of the file that will be uploaded.
  class AttachmentItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the MIME file type of the attachment. For a list of
    # supported file types, see [Feature
    # specifications](https://docs.aws.amazon.com/connect/latest/adminguide/feature-limits.html)
    # in the *Amazon Connect Administrator Guide*.
    member content_type : ::String, "ContentType"

    # A unique identifier for the attachment.
    member attachment_id : ::String, "AttachmentId"

    # A case-sensitive name of the attachment being uploaded.
    member attachment_name : ::String, "AttachmentName"

    # Status of the attachment.
    member status : (AWS::ConnectParticipant::ArtifactStatus | ::String), "Status", converter: AWS::ConnectParticipant::Converters::ArtifactStatus

    define_shape_methods
  end

  # The attendee information, including attendee ID and join token.
  class Attendee
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime SDK attendee ID.
    member attendee_id : ::String, "AttendeeId"

    # The join token used by the Amazon Chime SDK attendee.
    member join_token : ::String, "JoinToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendee_id="
      @attendee_id.inspect(io)
      io << ", join_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Has audio-specific configurations as the operating parameter for Echo
  # Reduction.
  class AudioFeatures
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Makes echo reduction available to clients who connect to the meeting.
    member echo_reduction : (AWS::ConnectParticipant::MeetingFeatureStatus | ::String), "EchoReduction", converter: AWS::ConnectParticipant::Converters::MeetingFeatureStatus

    define_shape_methods
  end

  class CancelParticipantAuthenticationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `sessionId` provided in the `authenticationInitiated` event.
    member session_id : ::String, "SessionId", required: true

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods
  end

  class CancelParticipantAuthenticationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::ChatItemType, ChatItemType,
    {Typing, "TYPING", ""},
    {ParticipantJoined, "PARTICIPANT_JOINED", ""},
    {ParticipantLeft, "PARTICIPANT_LEFT", ""},
    {ChatEnded, "CHAT_ENDED", ""},
    {TransferSucceeded, "TRANSFER_SUCCEEDED", ""},
    {TransferFailed, "TRANSFER_FAILED", ""},
    {Message, "MESSAGE", ""},
    {Event, "EVENT", ""},
    {Attachment, "ATTACHMENT", ""},
    {ConnectionAck, "CONNECTION_ACK", ""},
    {MessageDelivered, "MESSAGE_DELIVERED", ""},
    {MessageRead, "MESSAGE_READ", ""},
  )

  class CompleteAttachmentUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of unique identifiers for the attachments.
    member attachment_ids : ::Array(::String), "AttachmentIds", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CompleteAttachmentUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation conflicts with the current state of a service
  # resource associated with the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Connection credentials.
  class ConnectionCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connection token.
    member connection_token : ::String, "ConnectionToken"

    # The expiration of the token.
    #
    # It's specified in ISO 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For
    # example, 2019-11-08T02:41:28.172Z.
    member expiry : ::String, "Expiry"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::ConnectionType, ConnectionType,
    {Websocket, "WEBSOCKET", ""},
    {ConnectionCredentials, "CONNECTION_CREDENTIALS", ""},
    {WebrtcConnection, "WEBRTC_CONNECTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::ContentDisposition, ContentDisposition,
    {Inline, "INLINE", ""},
    {Attachment, "ATTACHMENT", ""},
  )

  class CreateParticipantConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Type of connection information required. If you need
    # `CONNECTION_CREDENTIALS` along with marking participant as connected,
    # pass `CONNECTION_CREDENTIALS` in `Type`.
    member type_ : ::Array((AWS::ConnectParticipant::ConnectionType | ::String)), "Type", converter: ::JSON::ArrayConverter(AWS::ConnectParticipant::Converters::ConnectionType)

    # **Required.**
    # This is a header parameter.
    #
    # The ParticipantToken as obtained from
    # [StartChatContact](https://docs.aws.amazon.com/connect/latest/APIReference/API_StartChatContact.html)
    # API response.
    member participant_token : ::String, "ParticipantToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    # Amazon Connect Participant is used to mark the participant as
    # connected for customer participant in message streaming, as well as
    # for agent or manager participant in non-streaming chats.
    member connect_participant : ::Bool, "ConnectParticipant"

    define_shape_methods
  end

  class CreateParticipantConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Creates the participant's websocket connection.
    member websocket : AWS::ConnectParticipant::Websocket, "Websocket"

    # Creates the participant's connection credentials. The authentication
    # token associated with the participant's connection.
    member connection_credentials : AWS::ConnectParticipant::ConnectionCredentials, "ConnectionCredentials"

    # Creates the participant's WebRTC connection data required for the
    # client application (mobile application or website) to connect to the
    # call.
    member web_rtc_connection : AWS::ConnectParticipant::WebRTCConnection, "WebRTCConnection"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " websocket="
      @websocket.inspect(io)
      io << ", connection_credentials="
      @connection_credentials.inspect(io)
      io << ", web_rtc_connection="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An encrypted token originating from the interactive message of a
    # ShowView block operation. Represents the desired view.
    member view_token : ::String, "ViewToken", ignore_serialize: true, required: true, http: {location: :label, wire: "ViewToken"}

    # **Required.**
    # The connection token.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods
  end

  class DescribeViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A view resource object. Contains metadata and content necessary to
    # render the view.
    member view : AWS::ConnectParticipant::View, "View"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " view="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisconnectParticipantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisconnectParticipantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the attachment.
    member attachment_id : ::String, "AttachmentId", required: true

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    # The expiration time of the URL in ISO timestamp. It's specified in ISO
    # 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For example,
    # 2019-11-08T02:41:28.172Z.
    member url_expiry_in_seconds : ::Int32, "UrlExpiryInSeconds"

    # Specifies how a browser handles the file at the pre-signed URL. The
    # following values are valid:
    #
    # INLINE
    #
    # Displays the file in the browser.
    #
    # ATTACHMENT
    #
    # Downloads the file. This is the default behavior.
    member url_content_disposition : (AWS::ConnectParticipant::ContentDisposition | ::String), "UrlContentDisposition", converter: AWS::ConnectParticipant::Converters::ContentDisposition

    define_shape_methods
  end

  class GetAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The size of the attachment in bytes.
    member attachment_size_in_bytes : ::Int64, "AttachmentSizeInBytes", required: true

    # This is the pre-signed URL that can be used for uploading the file to
    # Amazon S3 when used in response to
    # [StartAttachmentUpload](https://docs.aws.amazon.com/connect-participant/latest/APIReference/API_StartAttachmentUpload.html).
    member url : ::String, "Url"

    # The expiration time of the URL in ISO timestamp. It's specified in ISO
    # 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For example,
    # 2019-11-08T02:41:28.172Z.
    member url_expiry : ::String, "UrlExpiry"

    define_shape_methods
  end

  class GetAuthenticationUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sessionId provided in the authenticationInitiated event.
    member session_id : ::String, "SessionId", required: true

    # **Required.**
    # The URL where the customer will be redirected after Amazon Cognito
    # authorizes the user.
    member redirect_uri : ::String, "RedirectUri", required: true

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods
  end

  class GetAuthenticationUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL where the customer will sign in to the identity provider. This
    # URL contains the authorize endpoint for the Cognito UserPool used in
    # the authentication.
    member authentication_url : ::String, "AuthenticationUrl"

    define_shape_methods
  end

  class GetTranscriptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The contactId from the current contact chain for which transcript is
    # needed.
    member contact_id : ::String, "ContactId"

    # The maximum number of results to return in the page. Default: 10.
    member max_results : ::Int32, "MaxResults"

    # The pagination token. Use the value returned previously in the next
    # subsequent request to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    # The direction from StartPosition from which to retrieve message.
    # Default: BACKWARD when no StartPosition is provided, FORWARD with
    # StartPosition.
    member scan_direction : (AWS::ConnectParticipant::ScanDirection | ::String), "ScanDirection", converter: AWS::ConnectParticipant::Converters::ScanDirection

    # The sort order for the records. Default: DESCENDING.
    member sort_order : (AWS::ConnectParticipant::SortKey | ::String), "SortOrder", converter: AWS::ConnectParticipant::Converters::SortKey

    # A filtering option for where to start.
    member start_position : AWS::ConnectParticipant::StartPosition, "StartPosition"

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods
  end

  class GetTranscriptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The initial contact ID for the contact.
    member initial_contact_id : ::String, "InitialContactId"

    # The list of messages in the session.
    member transcript : ::Array(AWS::ConnectParticipant::Item), "Transcript"

    # The pagination token. Use the value returned previously in the next
    # subsequent request to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception occurs when there is an internal failure in the Amazon
  # Connect service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # An item - message or event - that has been sent.
  class Item
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the message or event was sent.
    #
    # It's specified in ISO 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For
    # example, 2019-11-08T02:41:28.172Z.
    member absolute_time : ::String, "AbsoluteTime"

    # The content of the message or event.
    member content : ::String, "Content"

    # The type of content of the item.
    member content_type : ::String, "ContentType"

    # The ID of the item.
    member id : ::String, "Id"

    # Type of the item: message or event.
    member type_ : (AWS::ConnectParticipant::ChatItemType | ::String), "Type", converter: AWS::ConnectParticipant::Converters::ChatItemType

    # The ID of the sender in the session.
    member participant_id : ::String, "ParticipantId"

    # The chat display name of the sender.
    member display_name : ::String, "DisplayName"

    # The role of the sender. For example, is it a customer, agent, or
    # system.
    member participant_role : (AWS::ConnectParticipant::ParticipantRole | ::String), "ParticipantRole", converter: AWS::ConnectParticipant::Converters::ParticipantRole

    # Provides information about the attachments.
    member attachments : ::Array(AWS::ConnectParticipant::AttachmentItem), "Attachments"

    # The metadata related to the message. Currently this supports only
    # information related to message receipts.
    member message_metadata : AWS::ConnectParticipant::MessageMetadata, "MessageMetadata"

    # The contactId on which the transcript item was originally sent. This
    # field is only populated for persistent chats when the transcript item
    # is from the past chat session. For more information, see [Enable
    # persistent
    # chat](https://docs.aws.amazon.com/connect/latest/adminguide/chat-persistence.html).
    member related_contact_id : ::String, "RelatedContactId"

    # The contactId on which the transcript item was originally sent. This
    # field is populated only when the transcript item is from the current
    # chat session.
    member contact_id : ::String, "ContactId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::MeetingFeatureStatus, MeetingFeatureStatus,
    {Available, "AVAILABLE", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # The configuration settings of the features available to a meeting.
  class MeetingFeaturesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration settings for the audio features available to a
    # meeting.
    member audio : AWS::ConnectParticipant::AudioFeatures, "Audio"

    define_shape_methods
  end

  # Contains metadata related to a message.
  class MessageMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the message that contains the metadata information.
    member message_id : ::String, "MessageId"

    # The list of receipt information for a message for different
    # recipients.
    member receipts : ::Array(AWS::ConnectParticipant::Receipt), "Receipts"

    # The status of Message Processing for the message.
    member message_processing_status : (AWS::ConnectParticipant::MessageProcessingStatus | ::String), "MessageProcessingStatus", converter: AWS::ConnectParticipant::Converters::MessageProcessingStatus

    define_shape_methods
  end

  # Contains metadata for chat messages.
  class MessageProcessingMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of Message Processing for the message.
    member message_processing_status : (AWS::ConnectParticipant::MessageProcessingStatus | ::String), "MessageProcessingStatus", converter: AWS::ConnectParticipant::Converters::MessageProcessingStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::MessageProcessingStatus, MessageProcessingStatus,
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::ParticipantRole, ParticipantRole,
    {Agent, "AGENT", ""},
    {Customer, "CUSTOMER", ""},
    {System, "SYSTEM", ""},
    {CustomBot, "CUSTOM_BOT", ""},
    {Supervisor, "SUPERVISOR", ""},
  )

  # The receipt for the message delivered to the recipient.
  class Receipt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the message was delivered to the recipient.
    member delivered_timestamp : ::String, "DeliveredTimestamp"

    # The time when the message was read by the recipient.
    member read_timestamp : ::String, "ReadTimestamp"

    # The identifier of the recipient of the message.
    member recipient_participant_id : ::String, "RecipientParticipantId"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The identifier of the resource.
    member resource_id : ::String, "ResourceId"

    # The type of Connect Customer resource.
    member resource_type : (AWS::ConnectParticipant::ResourceType | ::String), "ResourceType", converter: AWS::ConnectParticipant::Converters::ResourceType

    define_shape_methods
  end

  # The resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::ResourceType, ResourceType,
    {Contact, "CONTACT", ""},
    {ContactFlow, "CONTACT_FLOW", ""},
    {Instance, "INSTANCE", ""},
    {Participant, "PARTICIPANT", ""},
    {HierarchyLevel, "HIERARCHY_LEVEL", ""},
    {HierarchyGroup, "HIERARCHY_GROUP", ""},
    {User, "USER", ""},
    {PhoneNumber, "PHONE_NUMBER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::ScanDirection, ScanDirection,
    {Forward, "FORWARD", ""},
    {Backward, "BACKWARD", ""},
  )

  class SendEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content type of the request. Supported types are:
    #
    # - application/vnd.amazonaws.connect.event.typing
    # - application/vnd.amazonaws.connect.event.connection.acknowledged (is
    #   no longer maintained since December 31, 2024)
    # - application/vnd.amazonaws.connect.event.message.delivered
    # - application/vnd.amazonaws.connect.event.message.read
    member content_type : ::String, "ContentType", required: true

    # The content of the event to be sent (for example, message text). For
    # content related to message receipts, this is supported in the form of
    # a JSON string.
    #
    # Sample Content:
    # "{\"messageId\":\"11111111-aaaa-bbbb-cccc-EXAMPLE01234\"}"
    member content : ::String, "Content"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SendEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the response.
    member id : ::String, "Id"

    # The time when the event was sent.
    #
    # It's specified in ISO 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For
    # example, 2019-11-08T02:41:28.172Z.
    member absolute_time : ::String, "AbsoluteTime"

    define_shape_methods
  end

  class SendMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the content. Possible types are `text/plain`,
    # `text/markdown`, `application/json`, and
    # `application/vnd.amazonaws.connect.message.interactive.response`.
    #
    # Supported types on the contact are configured through
    # `SupportedMessagingContentTypes` on
    # [StartChatContact](https://docs.aws.amazon.com/connect/latest/APIReference/API_StartChatContact.html)
    # and
    # [StartOutboundChatContact](https://docs.aws.amazon.com/connect/latest/APIReference/API_StartOutboundChatContact.html).
    #
    # For Apple Messages for Business, SMS, and WhatsApp Business Messaging
    # contacts, only `text/plain` is supported.
    member content_type : ::String, "ContentType", required: true

    # **Required.**
    # The content of the message. Maximum of 16,384 bytes for all content
    # types (`text/plain`, `text/markdown`, `application/json`, and
    # `application/vnd.amazonaws.connect.message.interactive.response`).
    #
    # Some messaging channels enforce lower limits. For channel-specific
    # message size limits, see [Chat message size limits by
    # channel](https://docs.aws.amazon.com/connect/latest/adminguide/feature-limits.html#chat-message-size-limits)
    # in the *Amazon Connect Customer Administrator Guide*.
    member content : ::String, "Content", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The authentication token associated with the connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SendMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the message.
    member id : ::String, "Id"

    # The time when the message was sent.
    #
    # It's specified in ISO 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For
    # example, 2019-11-08T02:41:28.172Z.
    member absolute_time : ::String, "AbsoluteTime"

    # Contains metadata for the message.
    member message_metadata : AWS::ConnectParticipant::MessageProcessingMetadata, "MessageMetadata"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of attachments per contact exceeds the quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConnectParticipant::SortKey, SortKey,
    {Descending, "DESCENDING", ""},
    {Ascending, "ASCENDING", ""},
  )

  class StartAttachmentUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes the MIME file type of the attachment. For a list of
    # supported file types, see [Feature
    # specifications](https://docs.aws.amazon.com/connect/latest/adminguide/feature-limits.html)
    # in the *Amazon Connect Administrator Guide*.
    member content_type : ::String, "ContentType", required: true

    # **Required.**
    # The size of the attachment in bytes.
    member attachment_size_in_bytes : ::Int64, "AttachmentSizeInBytes", required: true

    # **Required.**
    # A case-sensitive name of the attachment being uploaded.
    member attachment_name : ::String, "AttachmentName", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The authentication token associated with the participant's connection.
    member connection_token : ::String, "ConnectionToken", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amz-Bearer"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartAttachmentUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the attachment.
    member attachment_id : ::String, "AttachmentId"

    # The headers to be provided while uploading the file to the URL.
    member upload_metadata : AWS::ConnectParticipant::UploadMetadata, "UploadMetadata"

    define_shape_methods
  end

  # A filtering option for where to start. For example, if you sent 100
  # messages, start with message 50.
  class StartPosition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the message or event where to start.
    member id : ::String, "Id"

    # The time in ISO format where to start.
    #
    # It's specified in ISO 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For
    # example, 2019-11-08T02:41:28.172Z.
    member absolute_time : ::String, "AbsoluteTime"

    # The start position of the most recent message where you want to start.
    member most_recent : ::Int32, "MostRecent", default: 0

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # Fields to be used while uploading the attachment.
  class UploadMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is the pre-signed URL that can be used for uploading the file to
    # Amazon S3 when used in response to
    # [StartAttachmentUpload](https://docs.aws.amazon.com/connect-participant/latest/APIReference/API_StartAttachmentUpload.html).
    member url : ::String, "Url"

    # The expiration time of the URL in ISO timestamp. It's specified in ISO
    # 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For example,
    # 2019-11-08T02:41:28.172Z.
    member url_expiry : ::String, "UrlExpiry"

    # The headers to be provided while uploading the file to the URL.
    member headers_to_include : ::Hash(::String, ::String), "HeadersToInclude"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by Amazon Connect.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # A view resource object. Contains metadata and content necessary to
  # render the view.
  class View
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the view.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the view.
    member arn : ::String, "Arn"

    # The name of the view.
    member name : ::String, "Name"

    # The current version of the view.
    member version : ::Int32, "Version"

    # View content containing all content necessary to render a view except
    # for runtime input data.
    member content : AWS::ConnectParticipant::ViewContent, "Content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # View content containing all content necessary to render a view except
  # for runtime input data.
  class ViewContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schema representing the input data that the view template must be
    # supplied to render.
    member input_schema : ::String, "InputSchema"

    # The view template representing the structure of the view.
    member template : ::String, "Template"

    # A list of actions possible from the view
    member actions : ::Array(::String), "Actions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_schema="
      io << "[REDACTED]"
      io << ", template="
      io << "[REDACTED]"
      io << ", actions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Creates the participant’s WebRTC connection data required for the
  # client application (mobile or web) to connect to the call.
  class WebRTCConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member attendee : AWS::ConnectParticipant::Attendee, "Attendee"

    # A meeting created using the Amazon Chime SDK.
    member meeting : AWS::ConnectParticipant::WebRTCMeeting, "Meeting"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendee="
      io << "[REDACTED]"
      io << ", meeting="
      @meeting.inspect(io)
      io << ">"
    end
  end

  # A set of endpoints used by clients to connect to the media service group
  # for an Amazon Chime SDK meeting.
  class WebRTCMediaPlacement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The audio host URL.
    member audio_host_url : ::String, "AudioHostUrl"

    # The audio fallback URL.
    member audio_fallback_url : ::String, "AudioFallbackUrl"

    # The signaling URL.
    member signaling_url : ::String, "SignalingUrl"

    # The event ingestion URL to which you send client meeting events.
    member event_ingestion_url : ::String, "EventIngestionUrl"

    define_shape_methods
  end

  # A meeting created using the Amazon Chime SDK.
  class WebRTCMeeting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The media placement for the meeting.
    member media_placement : AWS::ConnectParticipant::WebRTCMediaPlacement, "MediaPlacement"

    member meeting_features : AWS::ConnectParticipant::MeetingFeaturesConfiguration, "MeetingFeatures"

    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId"

    define_shape_methods
  end

  # The websocket for the participant's connection.
  class Websocket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the websocket.
    member url : ::String, "Url"

    # The URL expiration timestamp in ISO date format.
    #
    # It's specified in ISO 8601 format: yyyy-MM-ddThh:mm:ss.SSSZ. For
    # example, 2019-11-08T02:41:28.172Z.
    member connection_expiry : ::String, "ConnectionExpiry"

    define_shape_methods
  end
end
