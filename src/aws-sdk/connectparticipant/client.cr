require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConnectParticipant
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("participant.connect", config, signing_name: "execute-api", sdk_id: "ConnectParticipant")
    end

    # Cancels the authentication session. The opted out branch of the
    # Authenticate Customer flow block will be taken.
    #
    # **Note:**
    #
    # The current supported channel is chat. This API is not supported for
    # Apple Messages for Business, WhatsApp, or SMS chats.
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation cancel_participant_authentication, "CancelParticipantAuthentication", ::AWS::ConnectParticipant::CancelParticipantAuthenticationRequest, ::AWS::ConnectParticipant::CancelParticipantAuthenticationResponse, "POST", "/participant/cancel-authentication",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Allows you to confirm that the attachment has been uploaded using the
    # pre-signed URL provided in StartAttachmentUpload API. A conflict
    # exception is thrown when an attachment with that identifier is already
    # being uploaded.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation complete_attachment_upload, "CompleteAttachmentUpload", ::AWS::ConnectParticipant::CompleteAttachmentUploadRequest, ::AWS::ConnectParticipant::CompleteAttachmentUploadResponse, "POST", "/participant/complete-attachment-upload",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates the participant's connection.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # For WebRTC security recommendations, see [Connect Customer WebRTC
    # security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-webrtc-security).
    #
    # **Note:**
    #
    # `ParticipantToken` is used for invoking this API instead of
    # `ConnectionToken`.
    #
    # The participant token is valid for the lifetime of the participant –
    # until they are part of a contact. For WebRTC participants, if they
    # leave or are disconnected for 60 seconds, a new participant needs to
    # be created using the
    # [CreateParticipant](https://docs.aws.amazon.com/connect/latest/APIReference/API_CreateParticipant.html)
    # API.
    #
    # **For `WEBSOCKET` Type**:
    #
    # The response URL for has a connect expiry timeout of 100s. Clients
    # must manually connect to the returned websocket URL and subscribe to
    # the desired topic.
    #
    # For chat, you need to publish the following on the established
    # websocket connection:
    #
    # `{"topic":"aws/subscribe","content":{"topics":["aws/chat"]}}`
    #
    # Upon websocket URL expiry, as specified in the response
    # ConnectionExpiry parameter, clients need to call this API again to
    # obtain a new websocket URL and perform the same steps as before.
    #
    # The expiry time for the connection token is different than the
    # `ChatDurationInMinutes`. Expiry time for the connection token is 1
    # day.
    #
    # **For `WEBRTC_CONNECTION` Type**:
    #
    # The response includes connection data required for the client
    # application to join the call using the Amazon Chime SDK client
    # libraries. The WebRTCConnection response contains Meeting and Attendee
    # information needed to establish the media connection.
    #
    # The attendee join token in WebRTCConnection response is valid for the
    # lifetime of the participant in the call. If a participant leaves or is
    # disconnected for 60 seconds, their participant credentials will no
    # longer be valid, and a new participant will need to be created to
    # rejoin the call.
    #
    # **Message streaming support**: This API can also be used together with
    # the
    # [StartContactStreaming](https://docs.aws.amazon.com/connect/latest/APIReference/API_StartContactStreaming.html)
    # API to create a participant connection for chat contacts that are not
    # using a websocket. For more information about message streaming,
    # [Enable real-time chat message
    # streaming](https://docs.aws.amazon.com/connect/latest/adminguide/chat-message-streaming.html)
    # in the *Amazon Connect Administrator Guide*.
    #
    # **Multi-user web, in-app, video calling support**:
    #
    # For WebRTC calls, this API is used in conjunction with the
    # CreateParticipant API to enable multi-party calling. The
    # StartWebRTCContact API creates the initial contact and routes it to an
    # agent, while CreateParticipant adds additional participants to the
    # ongoing call. For more information about multi-party WebRTC calls, see
    # [Enable multi-user web, in-app, and video
    # calling](https://docs.aws.amazon.com/connect/latest/adminguide/enable-multiuser-inapp.html)
    # in the *Amazon Connect Administrator Guide*.
    #
    # **Feature specifications**: For information about feature
    # specifications, such as the allowed number of open websocket
    # connections per participant or maximum number of WebRTC participants,
    # see [Feature
    # specifications](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#feature-limits)
    # in the *Amazon Connect Administrator Guide*.
    #
    # **Note:**
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation create_participant_connection, "CreateParticipantConnection", ::AWS::ConnectParticipant::CreateParticipantConnectionRequest, ::AWS::ConnectParticipant::CreateParticipantConnectionResponse, "POST", "/participant/connection",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the view for the specified view token.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    rest_operation describe_view, "DescribeView", ::AWS::ConnectParticipant::DescribeViewRequest, ::AWS::ConnectParticipant::DescribeViewResponse, "GET", "/participant/views/{ViewToken}", path_shape: "DescribeViewRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Disconnects a participant.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation disconnect_participant, "DisconnectParticipant", ::AWS::ConnectParticipant::DisconnectParticipantRequest, ::AWS::ConnectParticipant::DisconnectParticipantResponse, "POST", "/participant/disconnect",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Provides a pre-signed URL for download of a completed attachment. This
    # is an asynchronous API for use with active contacts.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # **Note:**
    #
    # - The participant role `CUSTOM_BOT` is not permitted to access
    #   attachments customers may upload. An `AccessDeniedException` can
    #   indicate that the participant may be a CUSTOM_BOT, and it doesn't
    #   have access to attachments.
    # - `ConnectionToken` is used for invoking this API instead of
    #   `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation get_attachment, "GetAttachment", ::AWS::ConnectParticipant::GetAttachmentRequest, ::AWS::ConnectParticipant::GetAttachmentResponse, "POST", "/participant/attachment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the AuthenticationUrl for the current authentication session
    # for the AuthenticateCustomer flow block.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # **Note:**
    #
    # - This API can only be called within one minute of receiving the
    #   authenticationInitiated event.
    # - The current supported channel is chat. This API is not supported for
    #   Apple Messages for Business, WhatsApp, or SMS chats.
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation get_authentication_url, "GetAuthenticationUrl", ::AWS::ConnectParticipant::GetAuthenticationUrlRequest, ::AWS::ConnectParticipant::GetAuthenticationUrlResponse, "POST", "/participant/authentication-url",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a transcript of the session, including details about any
    # attachments. For information about accessing past chat contact
    # transcripts for a persistent chat, see [Enable persistent
    # chat](https://docs.aws.amazon.com/connect/latest/adminguide/chat-persistence.html).
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # If you have a process that consumes events in the transcript of an
    # chat that has ended, note that chat transcripts contain the following
    # event content types if the event has occurred during the chat session:
    #
    # - `application/vnd.amazonaws.connect.event.participant.invited`
    # - `application/vnd.amazonaws.connect.event.participant.joined`
    # - `application/vnd.amazonaws.connect.event.participant.left`
    # - `application/vnd.amazonaws.connect.event.chat.ended`
    # - `application/vnd.amazonaws.connect.event.transfer.succeeded`
    # - `application/vnd.amazonaws.connect.event.transfer.failed`
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation get_transcript, "GetTranscript", ::AWS::ConnectParticipant::GetTranscriptRequest, ::AWS::ConnectParticipant::GetTranscriptResponse, "POST", "/participant/transcript",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Note:**
    #
    # The `application/vnd.amazonaws.connect.event.connection.acknowledged`
    # ContentType is no longer maintained since December 31, 2024. This
    # event has been migrated to the
    # [CreateParticipantConnection](https://docs.aws.amazon.com/connect-participant/latest/APIReference/API_CreateParticipantConnection.html)
    # API using the `ConnectParticipant` field.
    #
    # Sends an event. Message receipts are not supported when there are more
    # than two active participants in the chat. Using the SendEvent API for
    # message receipts when a supervisor is barged-in will result in a
    # conflict exception.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation send_event, "SendEvent", ::AWS::ConnectParticipant::SendEventRequest, ::AWS::ConnectParticipant::SendEventResponse, "POST", "/participant/event",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Sends a message.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation send_message, "SendMessage", ::AWS::ConnectParticipant::SendMessageRequest, ::AWS::ConnectParticipant::SendMessageResponse, "POST", "/participant/message",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Provides a pre-signed Amazon S3 URL in response for uploading the file
    # directly to S3.
    #
    # For security recommendations, see [Connect Customer Chat security best
    # practices](https://docs.aws.amazon.com/connect/latest/adminguide/security-best-practices.html#bp-security-chat).
    #
    # **Note:**
    #
    # `ConnectionToken` is used for invoking this API instead of
    # `ParticipantToken`.
    #
    # The Amazon Connect Participant Service APIs do not use [Signature
    # Version 4
    # authentication](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    rest_operation start_attachment_upload, "StartAttachmentUpload", ::AWS::ConnectParticipant::StartAttachmentUploadRequest, ::AWS::ConnectParticipant::StartAttachmentUploadResponse, "POST", "/participant/start-attachment-upload",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    def get_transcript_pages(input : GetTranscriptRequest) : ::Iterator(GetTranscriptResponse)
      Paginators::GetTranscript.new(self, input)
    end

    define_kwargs_overload(:get_transcript_pages, GetTranscriptRequest, ::Iterator(GetTranscriptResponse))

    def get_transcript_each_item(input : GetTranscriptRequest) : ::Iterator(Item)
      get_transcript_pages(input).flat_map do |page|
        page.transcript || ::Array(Item?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_transcript_each_item, GetTranscriptRequest, ::Iterator(Item))
    OPERATIONS = {
      {name: :cancel_participant_authentication, input: CancelParticipantAuthenticationRequest, output: CancelParticipantAuthenticationResponse, kind: :request},
      {name: :complete_attachment_upload, input: CompleteAttachmentUploadRequest, output: CompleteAttachmentUploadResponse, kind: :request},
      {name: :create_participant_connection, input: CreateParticipantConnectionRequest, output: CreateParticipantConnectionResponse, kind: :request},
      {name: :describe_view, input: DescribeViewRequest, output: DescribeViewResponse, kind: :request},
      {name: :disconnect_participant, input: DisconnectParticipantRequest, output: DisconnectParticipantResponse, kind: :request},
      {name: :get_attachment, input: GetAttachmentRequest, output: GetAttachmentResponse, kind: :request},
      {name: :get_authentication_url, input: GetAuthenticationUrlRequest, output: GetAuthenticationUrlResponse, kind: :request},
      {name: :get_transcript, input: GetTranscriptRequest, output: GetTranscriptResponse, kind: :request},
      {name: :send_event, input: SendEventRequest, output: SendEventResponse, kind: :request},
      {name: :send_message, input: SendMessageRequest, output: SendMessageResponse, kind: :request},
      {name: :start_attachment_upload, input: StartAttachmentUploadRequest, output: StartAttachmentUploadResponse, kind: :request},
    }
  end
end
