require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ChimeSDKMeetings
  # An Amazon Chime SDK meeting attendee. Includes a unique `AttendeeId` and
  # `JoinToken`. The `JoinToken` allows a client to authenticate and join as
  # the specified attendee. The `JoinToken` expires when the meeting ends,
  # or when DeleteAttendee is called. After that, the attendee is unable to
  # join the meeting.
  #
  # We recommend securely transferring each `JoinToken` from your server
  # application to the client so that no other client has access to the
  # token except for the one authorized to represent the attendee.
  class Attendee
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime SDK external user ID. An idempotency token. Links the
    # attendee to an identity managed by a builder application.
    #
    # Pattern: `[-_&@+=,(){}\[\]\/«».:|'"#a-zA-Z0-9À-ÿ\s]*`
    #
    # Values that begin with `aws:` are reserved. You can't configure a
    # value that uses this prefix. Case insensitive.
    member external_user_id : ::String, "ExternalUserId"

    # The Amazon Chime SDK attendee ID.
    member attendee_id : ::String, "AttendeeId"

    # The join token used by the Amazon Chime SDK attendee.
    member join_token : ::String, "JoinToken"

    # The capabilities assigned to an attendee: audio, video, or content.
    #
    # **Note:**
    #
    # You use the capabilities with a set of values that control what the
    # capabilities can do, such as `SendReceive` data. For more information
    # about those values, see .
    #
    # When using capabilities, be aware of these corner cases:
    #
    # - If you specify `MeetingFeatures:Video:MaxResolution:None` when you
    #   create a meeting, all API requests that include `SendReceive`,
    #   `Send`, or `Receive` for `AttendeeCapabilities:Video` will be
    #   rejected with `ValidationError 400`.
    # - If you specify `MeetingFeatures:Content:MaxResolution:None` when you
    #   create a meeting, all API requests that include `SendReceive`,
    #   `Send`, or `Receive` for `AttendeeCapabilities:Content` will be
    #   rejected with `ValidationError 400`.
    # - You can't set `content` capabilities to `SendReceive` or `Receive`
    #   unless you also set `video` capabilities to `SendReceive` or
    #   `Receive`. If you don't set the `video` capability to receive, the
    #   response will contain an HTTP 400 Bad Request status code. However,
    #   you can set your `video` capability to receive and you set your
    #   `content` capability to not receive.
    # - If meeting features is defined as `Video:MaxResolution:None` but
    #   `Content:MaxResolution` is defined as something other than `None`
    #   and attendee capabilities are not defined in the API request, then
    #   the default attendee video capability is set to `Receive` and
    #   attendee content capability is set to `SendReceive`. This is because
    #   content `SendReceive` requires video to be at least `Receive`.
    # - When you change an `audio` capability from `None` or `Receive` to
    #   `Send` or `SendReceive` , and if the attendee left their microphone
    #   unmuted, audio will flow from the attendee to the other meeting
    #   participants.
    # - When you change a `video` or `content` capability from `None` or
    #   `Receive` to `Send` or `SendReceive` , and if the attendee turned on
    #   their video or content streams, remote attendees can receive those
    #   streams, but only after media renegotiation between the client and
    #   the Amazon Chime back-end server.
    member capabilities : AWS::ChimeSDKMeetings::AttendeeCapabilities, "Capabilities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " external_user_id="
      io << "[REDACTED]"
      io << ", attendee_id="
      @attendee_id.inspect(io)
      io << ", join_token="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ">"
    end
  end

  # The media capabilities of an attendee: audio, video, or content.
  #
  # **Note:**
  #
  # You use the capabilities with a set of values that control what the
  # capabilities can do, such as `SendReceive` data. For more information,
  # refer to and .
  #
  # When using capabilities, be aware of these corner cases:
  #
  # - If you specify `MeetingFeatures:Video:MaxResolution:None` when you
  #   create a meeting, all API requests that include `SendReceive`, `Send`,
  #   or `Receive` for `AttendeeCapabilities:Video` will be rejected with
  #   `ValidationError 400`.
  # - If you specify `MeetingFeatures:Content:MaxResolution:None` when you
  #   create a meeting, all API requests that include `SendReceive`, `Send`,
  #   or `Receive` for `AttendeeCapabilities:Content` will be rejected with
  #   `ValidationError 400`.
  # - You can't set `content` capabilities to `SendReceive` or `Receive`
  #   unless you also set `video` capabilities to `SendReceive` or
  #   `Receive`. If you don't set the `video` capability to receive, the
  #   response will contain an HTTP 400 Bad Request status code. However,
  #   you can set your `video` capability to receive and you set your
  #   `content` capability to not receive.
  # - If meeting features is defined as `Video:MaxResolution:None` but
  #   `Content:MaxResolution` is defined as something other than `None` and
  #   attendee capabilities are not defined in the API request, then the
  #   default attendee video capability is set to `Receive` and attendee
  #   content capability is set to `SendReceive`. This is because content
  #   `SendReceive` requires video to be at least `Receive`.
  # - When you change an `audio` capability from `None` or `Receive` to
  #   `Send` or `SendReceive` , and an attendee unmutes their microphone,
  #   audio flows from the attendee to the other meeting participants.
  # - When you change a `video` or `content` capability from `None` or
  #   `Receive` to `Send` or `SendReceive` , and the attendee turns on their
  #   video or content streams, remote attendees can receive those streams,
  #   but only after media renegotiation between the client and the Amazon
  #   Chime back-end server.
  class AttendeeCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The audio capability assigned to an attendee.
    member audio : (AWS::ChimeSDKMeetings::MediaCapabilities | ::String), "Audio", converter: AWS::ChimeSDKMeetings::Converters::MediaCapabilities, required: true

    # **Required.**
    # The video capability assigned to an attendee.
    member video : (AWS::ChimeSDKMeetings::MediaCapabilities | ::String), "Video", converter: AWS::ChimeSDKMeetings::Converters::MediaCapabilities, required: true

    # **Required.**
    # The content capability assigned to an attendee.
    member content : (AWS::ChimeSDKMeetings::MediaCapabilities | ::String), "Content", converter: AWS::ChimeSDKMeetings::Converters::MediaCapabilities, required: true

    define_shape_methods
  end

  # Lists the maximum number of attendees allowed into the meeting.
  #
  # **Note:**
  #
  # If you specify `FHD` for `MeetingFeatures:Video:MaxResolution`, or if
  # you specify `UHD` for `MeetingFeatures:Content:MaxResolution`, the
  # maximum number of attendees changes from the default of `250` to `25`.
  class AttendeeFeatures
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of attendees allowed into the meeting.
    member max_count : ::Int32, "MaxCount"

    define_shape_methods
  end

  # A structure that contains one or more attendee IDs.
  class AttendeeIdItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of one or more attendee IDs.
    member attendee_id : ::String, "AttendeeId", required: true

    define_shape_methods
  end

  # An optional category of meeting features that contains audio-specific
  # configurations, such as operating parameters for Amazon Voice Focus.
  class AudioFeatures
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Makes echo reduction available to clients who connect to the meeting.
    member echo_reduction : (AWS::ChimeSDKMeetings::MeetingFeatureStatus | ::String), "EchoReduction", converter: AWS::ChimeSDKMeetings::Converters::MeetingFeatureStatus

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The request id associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The input parameters don't match the service's restrictions.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  class BatchCreateAttendeeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK ID of the meeting to which you're adding
    # attendees.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # The attendee information, including attendees' IDs and join tokens.
    member attendees : ::Array(AWS::ChimeSDKMeetings::CreateAttendeeRequestItem), "Attendees", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " meeting_id="
      @meeting_id.inspect(io)
      io << ", attendees="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchCreateAttendeeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attendee information, including attendees' IDs and join tokens.
    member attendees : ::Array(AWS::ChimeSDKMeetings::Attendee), "Attendees"

    # If the action fails for one or more of the attendees in the request, a
    # list of the attendees is returned, along with error codes and error
    # messages.
    member errors : ::Array(AWS::ChimeSDKMeetings::CreateAttendeeError), "Errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendees="
      io << "[REDACTED]"
      io << ", errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdateAttendeeCapabilitiesExceptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the meeting associated with the update request.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # The `AttendeeIDs` that you want to exclude from one or more
    # capabilities.
    member excluded_attendee_ids : ::Array(AWS::ChimeSDKMeetings::AttendeeIdItem), "ExcludedAttendeeIds", required: true

    # **Required.**
    # The capabilities (`audio`, `video`, or `content`) that you want to
    # update.
    member capabilities : AWS::ChimeSDKMeetings::AttendeeCapabilities, "Capabilities", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The ID of the request involved in the conflict.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # Multiple instances of the same request have been made simultaneously.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Lists the content (screen share) features for the meeting. Applies to
  # all attendees.
  #
  # **Note:**
  #
  # If you specify `MeetingFeatures:Content:MaxResolution:None` when you
  # create a meeting, all API requests that include `SendReceive`, `Send`,
  # or `Receive` for `AttendeeCapabilities:Content` will be rejected with
  # `ValidationError 400`.
  class ContentFeatures
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum resolution for the meeting content.
    #
    # **Note:**
    #
    # Defaults to `FHD`. To use `UHD`, you must also provide a
    # `MeetingFeatures:Attendee:MaxCount` value and override the default
    # size limit of 250 attendees.
    member max_resolution : (AWS::ChimeSDKMeetings::ContentResolution | ::String), "MaxResolution", converter: AWS::ChimeSDKMeetings::Converters::ContentResolution

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::ContentResolution, ContentResolution,
    {None, "None", ""},
    {Fhd, "FHD", ""},
    {Uhd, "UHD", ""},
  )

  # The list of errors returned when errors are encountered during the
  # BatchCreateAttendee and CreateAttendee actions. This includes external
  # user IDs, error codes, and error messages.
  class CreateAttendeeError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime SDK external user ID. An idempotency token. Links the
    # attendee to an identity managed by a builder application.
    #
    # Pattern: `[-_&@+=,(){}\[\]\/«».:|'"#a-zA-Z0-9À-ÿ\s]*`
    #
    # Values that begin with `aws:` are reserved. You can't configure a
    # value that uses this prefix. Case insensitive.
    member external_user_id : ::String, "ExternalUserId"

    # The error code.
    member error_code : ::String, "ErrorCode"

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " external_user_id="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ">"
    end
  end

  class CreateAttendeeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the meeting.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # The Amazon Chime SDK external user ID. An idempotency token. Links the
    # attendee to an identity managed by a builder application.
    #
    # Pattern: `[-_&@+=,(){}\[\]\/«».:|'"#a-zA-Z0-9À-ÿ\s]*`
    #
    # Values that begin with `aws:` are reserved. You can't configure a
    # value that uses this prefix.
    member external_user_id : ::String, "ExternalUserId", required: true

    # The capabilities (`audio`, `video`, or `content`) that you want to
    # grant an attendee. If you don't specify capabilities, all users have
    # send and receive capabilities on all media channels by default.
    #
    # **Note:**
    #
    # You use the capabilities with a set of values that control what the
    # capabilities can do, such as `SendReceive` data. For more information
    # about those values, see .
    #
    # When using capabilities, be aware of these corner cases:
    #
    # - If you specify `MeetingFeatures:Video:MaxResolution:None` when you
    #   create a meeting, all API requests that include `SendReceive`,
    #   `Send`, or `Receive` for `AttendeeCapabilities:Video` will be
    #   rejected with `ValidationError 400`.
    # - If you specify `MeetingFeatures:Content:MaxResolution:None` when you
    #   create a meeting, all API requests that include `SendReceive`,
    #   `Send`, or `Receive` for `AttendeeCapabilities:Content` will be
    #   rejected with `ValidationError 400`.
    # - You can't set `content` capabilities to `SendReceive` or `Receive`
    #   unless you also set `video` capabilities to `SendReceive` or
    #   `Receive`. If you don't set the `video` capability to receive, the
    #   response will contain an HTTP 400 Bad Request status code. However,
    #   you can set your `video` capability to receive and you set your
    #   `content` capability to not receive.
    # - If meeting features is defined as `Video:MaxResolution:None` but
    #   `Content:MaxResolution` is defined as something other than `None`
    #   and attendee capabilities are not defined in the API request, then
    #   the default attendee video capability is set to `Receive` and
    #   attendee content capability is set to `SendReceive`. This is because
    #   content `SendReceive` requires video to be at least `Receive`.
    # - When you change an `audio` capability from `None` or `Receive` to
    #   `Send` or `SendReceive` , and if the attendee left their microphone
    #   unmuted, audio will flow from the attendee to the other meeting
    #   participants.
    # - When you change a `video` or `content` capability from `None` or
    #   `Receive` to `Send` or `SendReceive` , and if the attendee turned on
    #   their video or content streams, remote attendees can receive those
    #   streams, but only after media renegotiation between the client and
    #   the Amazon Chime back-end server.
    member capabilities : AWS::ChimeSDKMeetings::AttendeeCapabilities, "Capabilities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " meeting_id="
      @meeting_id.inspect(io)
      io << ", external_user_id="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ">"
    end
  end

  # The Amazon Chime SDK attendee fields to create, used with the
  # BatchCreateAttendee action.
  class CreateAttendeeRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK external user ID. An idempotency token. Links the
    # attendee to an identity managed by a builder application.
    #
    # Pattern: `[-_&@+=,(){}\[\]\/«».:|'"#a-zA-Z0-9À-ÿ\s]*`
    #
    # Values that begin with `aws:` are reserved. You can't configure a
    # value that uses this prefix. Case insensitive.
    member external_user_id : ::String, "ExternalUserId", required: true

    # A list of one or more capabilities.
    member capabilities : AWS::ChimeSDKMeetings::AttendeeCapabilities, "Capabilities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " external_user_id="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ">"
    end
  end

  class CreateAttendeeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attendee information, including attendee ID and join token.
    member attendee : AWS::ChimeSDKMeetings::Attendee, "Attendee"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendee="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMeetingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the client request. Use a different token
    # for different meetings.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The Region in which to create the meeting.
    #
    # Available values: `af-south-1`, `ap-northeast-1`, `ap-northeast-2`,
    # `ap-south-1`, `ap-southeast-1`, `ap-southeast-2`, `ca-central-1`,
    # `eu-central-1`, `eu-north-1`, `eu-south-1`, `eu-west-1`, `eu-west-2`,
    # `eu-west-3`, `sa-east-1`, `us-east-1`, `us-east-2`, `us-west-1`,
    # `us-west-2`.
    #
    # Available values in Amazon Web Services GovCloud (US) Regions:
    # `us-gov-east-1`, `us-gov-west-1`.
    member media_region : ::String, "MediaRegion", required: true

    # Reserved.
    member meeting_host_id : ::String, "MeetingHostId"

    # **Required.**
    # The external meeting ID.
    #
    # Pattern: `[-_&@+=,(){}\[\]\/«».:|'"#a-zA-Z0-9À-ÿ\s]*`
    #
    # Values that begin with `aws:` are reserved. You can't configure a
    # value that uses this prefix. Case insensitive.
    member external_meeting_id : ::String, "ExternalMeetingId", required: true

    # The configuration for resource targets to receive notifications when
    # meeting and attendee events occur.
    member notifications_configuration : AWS::ChimeSDKMeetings::NotificationsConfiguration, "NotificationsConfiguration"

    # Lists the audio and video features enabled for a meeting, such as echo
    # reduction.
    member meeting_features : AWS::ChimeSDKMeetings::MeetingFeaturesConfiguration, "MeetingFeatures"

    # When specified, replicates the media from the primary meeting to the
    # new meeting.
    member primary_meeting_id : ::String, "PrimaryMeetingId"

    # A consistent and opaque identifier, created and maintained by the
    # builder to represent a segment of their users.
    member tenant_ids : ::Array(::String), "TenantIds"

    # Applies one or more tags to an Amazon Chime SDK meeting. Note the
    # following:
    #
    # - Not all resources have tags. For a list of services with resources
    #   that support tagging using this operation, see [Services that
    #   support the Resource Groups Tagging
    #   API](https://docs.aws.amazon.com/resourcegroupstagging/latest/APIReference/supported-services.html).
    #   If the resource doesn't yet support this operation, the resource's
    #   service might support tagging using its own API operations. For more
    #   information, refer to the documentation for that service.
    # - Each resource can have up to 50 tags. For other limits, see [Tag
    #   Naming and Usage
    #   Conventions](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html#tag-conventions)
    #   in the *AWS General Reference*.
    # - You can only tag resources that are located in the specified Amazon
    #   Web Services Region for the Amazon Web Services account.
    # - To add tags to a resource, you need the necessary permissions for
    #   the service that the resource belongs to as well as permissions for
    #   adding tags. For more information, see the documentation for each
    #   service.
    #
    # **Important:**
    #
    # Do not store personally identifiable information (PII) or other
    # confidential or sensitive information in tags. We use tags to provide
    # you with billing and administration services. Tags are not intended to
    # be used for private or sensitive data.
    #
    # **Minimum permissions**
    #
    # In addition to the `tag:TagResources` permission required by this
    # operation, you must also have the tagging permission defined by the
    # service that created the resource. For example, to tag a
    # `ChimeSDKMeetings` instance using the `TagResources` operation, you
    # must have both of the following permissions:
    #
    # `tag:TagResources`
    #
    # `ChimeSDKMeetings:CreateTags`
    #
    # **Note:**
    #
    # Some services might have specific requirements for tagging some
    # resources. For example, to tag an Amazon S3 bucket, you must also have
    # the `s3:GetBucketTagging` permission. If the expected minimum
    # permissions don't work, check the documentation for that service's
    # tagging APIs for more information.
    member tags : ::Array(AWS::ChimeSDKMeetings::Tag), "Tags"

    # The type of network for the media placement. Either IPv4 only or
    # dual-stack (IPv4 and IPv6).
    member media_placement_network_type : (AWS::ChimeSDKMeetings::MediaPlacementNetworkType | ::String), "MediaPlacementNetworkType", converter: AWS::ChimeSDKMeetings::Converters::MediaPlacementNetworkType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_request_token="
      io << "[REDACTED]"
      io << ", media_region="
      @media_region.inspect(io)
      io << ", meeting_host_id="
      io << "[REDACTED]"
      io << ", external_meeting_id="
      io << "[REDACTED]"
      io << ", notifications_configuration="
      io << "[REDACTED]"
      io << ", meeting_features="
      @meeting_features.inspect(io)
      io << ", primary_meeting_id="
      @primary_meeting_id.inspect(io)
      io << ", tenant_ids="
      @tenant_ids.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", media_placement_network_type="
      @media_placement_network_type.inspect(io)
      io << ">"
    end
  end

  class CreateMeetingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The meeting information, including the meeting ID and
    # `MediaPlacement`.
    member meeting : AWS::ChimeSDKMeetings::Meeting, "Meeting"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " meeting="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMeetingWithAttendeesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the client request. Use a different token
    # for different meetings.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The Region in which to create the meeting.
    #
    # Available values: `af-south-1`, `ap-northeast-1`, `ap-northeast-2`,
    # `ap-south-1`, `ap-southeast-1`, `ap-southeast-2`, `ca-central-1`,
    # `eu-central-1`, `eu-north-1`, `eu-south-1`, `eu-west-1`, `eu-west-2`,
    # `eu-west-3`, `sa-east-1`, `us-east-1`, `us-east-2`, `us-west-1`,
    # `us-west-2`.
    #
    # Available values in Amazon Web Services GovCloud (US) Regions:
    # `us-gov-east-1`, `us-gov-west-1`.
    member media_region : ::String, "MediaRegion", required: true

    # Reserved.
    member meeting_host_id : ::String, "MeetingHostId"

    # **Required.**
    # The external meeting ID.
    #
    # Pattern: `[-_&@+=,(){}\[\]\/«».:|'"#a-zA-Z0-9À-ÿ\s]*`
    #
    # Values that begin with `aws:` are reserved. You can't configure a
    # value that uses this prefix. Case insensitive.
    member external_meeting_id : ::String, "ExternalMeetingId", required: true

    # Lists the audio and video features enabled for a meeting, such as echo
    # reduction.
    member meeting_features : AWS::ChimeSDKMeetings::MeetingFeaturesConfiguration, "MeetingFeatures"

    # The configuration for resource targets to receive notifications when
    # meeting and attendee events occur.
    member notifications_configuration : AWS::ChimeSDKMeetings::NotificationsConfiguration, "NotificationsConfiguration"

    # **Required.**
    # The attendee information, including attendees' IDs and join tokens.
    member attendees : ::Array(AWS::ChimeSDKMeetings::CreateAttendeeRequestItem), "Attendees", required: true

    # When specified, replicates the media from the primary meeting to the
    # new meeting.
    member primary_meeting_id : ::String, "PrimaryMeetingId"

    # A consistent and opaque identifier, created and maintained by the
    # builder to represent a segment of their users.
    member tenant_ids : ::Array(::String), "TenantIds"

    # The tags in the request.
    member tags : ::Array(AWS::ChimeSDKMeetings::Tag), "Tags"

    # The type of network for the media placement. Either IPv4 only or
    # dual-stack (IPv4 and IPv6).
    member media_placement_network_type : (AWS::ChimeSDKMeetings::MediaPlacementNetworkType | ::String), "MediaPlacementNetworkType", converter: AWS::ChimeSDKMeetings::Converters::MediaPlacementNetworkType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_request_token="
      io << "[REDACTED]"
      io << ", media_region="
      @media_region.inspect(io)
      io << ", meeting_host_id="
      io << "[REDACTED]"
      io << ", external_meeting_id="
      io << "[REDACTED]"
      io << ", meeting_features="
      @meeting_features.inspect(io)
      io << ", notifications_configuration="
      io << "[REDACTED]"
      io << ", attendees="
      io << "[REDACTED]"
      io << ", primary_meeting_id="
      @primary_meeting_id.inspect(io)
      io << ", tenant_ids="
      @tenant_ids.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", media_placement_network_type="
      @media_placement_network_type.inspect(io)
      io << ">"
    end
  end

  class CreateMeetingWithAttendeesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The meeting information, including the meeting ID and
    # `MediaPlacement`.
    member meeting : AWS::ChimeSDKMeetings::Meeting, "Meeting"

    # The attendee information, including attendees' IDs and join tokens.
    member attendees : ::Array(AWS::ChimeSDKMeetings::Attendee), "Attendees"

    # If the action fails for one or more of the attendees in the request, a
    # list of the attendees is returned, along with error codes and error
    # messages.
    member errors : ::Array(AWS::ChimeSDKMeetings::CreateAttendeeError), "Errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " meeting="
      io << "[REDACTED]"
      io << ", attendees="
      io << "[REDACTED]"
      io << ", errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteAttendeeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # The Amazon Chime SDK attendee ID.
    member attendee_id : ::String, "AttendeeId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttendeeId"}

    define_shape_methods
  end

  class DeleteMeetingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    define_shape_methods
  end

  # Settings specific to the Amazon Transcribe Medical engine.
  class EngineTranscribeMedicalSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The language code specified for the Amazon Transcribe Medical engine.
    member language_code : (AWS::ChimeSDKMeetings::TranscribeMedicalLanguageCode | ::String), "LanguageCode", converter: AWS::ChimeSDKMeetings::Converters::TranscribeMedicalLanguageCode, required: true

    # **Required.**
    # The specialty specified for the Amazon Transcribe Medical engine.
    member specialty : (AWS::ChimeSDKMeetings::TranscribeMedicalSpecialty | ::String), "Specialty", converter: AWS::ChimeSDKMeetings::Converters::TranscribeMedicalSpecialty, required: true

    # **Required.**
    # The type of transcription.
    member type_ : (AWS::ChimeSDKMeetings::TranscribeMedicalType | ::String), "Type", converter: AWS::ChimeSDKMeetings::Converters::TranscribeMedicalType, required: true

    # The name of the vocabulary passed to Amazon Transcribe Medical.
    member vocabulary_name : ::String, "VocabularyName"

    # The Amazon Web Services Region passed to Amazon Transcribe Medical. If
    # you don't specify a Region, Amazon Chime uses the meeting's Region.
    member region : (AWS::ChimeSDKMeetings::TranscribeMedicalRegion | ::String), "Region", converter: AWS::ChimeSDKMeetings::Converters::TranscribeMedicalRegion

    # Set this field to `PHI` to identify personal health information in the
    # transcription output.
    member content_identification_type : (AWS::ChimeSDKMeetings::TranscribeMedicalContentIdentificationType | ::String), "ContentIdentificationType", converter: AWS::ChimeSDKMeetings::Converters::TranscribeMedicalContentIdentificationType

    define_shape_methods
  end

  # Settings specific for Amazon Transcribe as the live transcription
  # engine.
  #
  # If you specify an invalid combination of parameters, a
  # `TranscriptFailed` event will be sent with the contents of the
  # `BadRequestException` generated by Amazon Transcribe. For more
  # information on each parameter and which combinations are valid, refer to
  # the
  # [StartStreamTranscription](https://docs.aws.amazon.com/transcribe/latest/APIReference/API_streaming_StartStreamTranscription.html)
  # API in the *Amazon Transcribe Developer Guide*.
  class EngineTranscribeSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify the language code that represents the language spoken.
    #
    # If you're unsure of the language spoken in your audio, consider using
    # `IdentifyLanguage` to enable automatic language identification.
    member language_code : (AWS::ChimeSDKMeetings::TranscribeLanguageCode | ::String), "LanguageCode", converter: AWS::ChimeSDKMeetings::Converters::TranscribeLanguageCode

    # Specify how you want your vocabulary filter applied to your
    # transcript.
    #
    # To replace words with `***`, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    member vocabulary_filter_method : (AWS::ChimeSDKMeetings::TranscribeVocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::ChimeSDKMeetings::Converters::TranscribeVocabularyFilterMethod

    # Specify the name of the custom vocabulary filter that you want to use
    # when processing your transcription. Note that vocabulary filter names
    # are case sensitive.
    #
    # If you use Amazon Transcribe in multiple Regions, the vocabulary
    # filter must be available in Amazon Transcribe in each Region.
    #
    # If you include `IdentifyLanguage` and want to use one or more
    # vocabulary filters with your transcription, use the
    # `VocabularyFilterNames` parameter instead.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # Specify the name of the custom vocabulary that you want to use when
    # processing your transcription. Note that vocabulary names are case
    # sensitive.
    #
    # If you use Amazon Transcribe multiple Regions, the vocabulary must be
    # available in Amazon Transcribe in each Region.
    #
    # If you include `IdentifyLanguage` and want to use one or more custom
    # vocabularies with your transcription, use the `VocabularyNames`
    # parameter instead.
    member vocabulary_name : ::String, "VocabularyName"

    # The Amazon Web Services Region in which to use Amazon Transcribe.
    #
    # If you don't specify a Region, then the
    # [MediaRegion](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_CreateMeeting.html)
    # of the meeting is used. However, if Amazon Transcribe is not available
    # in the `MediaRegion`, then a `TranscriptFailed` event is sent.
    #
    # Use `auto` to use Amazon Transcribe in a Region near the meeting’s
    # `MediaRegion`. For more information, refer to [Choosing a
    # transcription
    # Region](https://docs.aws.amazon.com/chime-sdk/latest/dg/transcription-options.html#choose-region)
    # in the *Amazon Chime SDK Developer Guide*.
    member region : (AWS::ChimeSDKMeetings::TranscribeRegion | ::String), "Region", converter: AWS::ChimeSDKMeetings::Converters::TranscribeRegion

    # Enables partial result stabilization for your transcription. Partial
    # result stabilization can reduce latency in your output, but may impact
    # accuracy.
    member enable_partial_results_stabilization : ::Bool, "EnablePartialResultsStabilization", default: false

    # Specify the level of stability to use when you enable partial results
    # stabilization (`EnablePartialResultsStabilization`).
    #
    # Low stability provides the highest accuracy. High stability
    # transcribes faster, but with slightly lower accuracy.
    member partial_results_stability : (AWS::ChimeSDKMeetings::TranscribePartialResultsStability | ::String), "PartialResultsStability", converter: AWS::ChimeSDKMeetings::Converters::TranscribePartialResultsStability

    # Labels all personally identifiable information (PII) identified in
    # your transcript. If you don't include `PiiEntityTypes`, all PII is
    # identified.
    #
    # **Note:**
    #
    # You can’t set `ContentIdentificationType` and
    # `ContentRedactionType`.
    member content_identification_type : (AWS::ChimeSDKMeetings::TranscribeContentIdentificationType | ::String), "ContentIdentificationType", converter: AWS::ChimeSDKMeetings::Converters::TranscribeContentIdentificationType

    # Content redaction is performed at the segment level. If you don't
    # include `PiiEntityTypes`, all PII is redacted.
    #
    # **Note:**
    #
    # You can’t set `ContentRedactionType` and
    # `ContentIdentificationType`.
    member content_redaction_type : (AWS::ChimeSDKMeetings::TranscribeContentRedactionType | ::String), "ContentRedactionType", converter: AWS::ChimeSDKMeetings::Converters::TranscribeContentRedactionType

    # Specify which types of personally identifiable information (PII) you
    # want to redact in your transcript. You can include as many types as
    # you'd like, or you can select `ALL`.
    #
    # Values must be comma-separated and can include: `ADDRESS`,
    # `BANK_ACCOUNT_NUMBER`, `BANK_ROUTING`, `CREDIT_DEBIT_CVV`,
    # `CREDIT_DEBIT_EXPIRY` `CREDIT_DEBIT_NUMBER`, `EMAIL`,`NAME`, `PHONE`,
    # `PIN`, `SSN`, or `ALL`.
    #
    # Note that if you include `PiiEntityTypes`, you must also include
    # `ContentIdentificationType` or `ContentRedactionType`.
    #
    # If you include `ContentRedactionType` or `ContentIdentificationType`,
    # but do not include PiiEntityTypes, all PII is redacted or identified.
    member pii_entity_types : ::String, "PiiEntityTypes"

    # Specify the name of the custom language model that you want to use
    # when processing your transcription. Note that language model names are
    # case sensitive.
    #
    # The language of the specified language model must match the language
    # code. If the languages don't match, the custom language model isn't
    # applied. There are no errors or warnings associated with a language
    # mismatch.
    #
    # If you use Amazon Transcribe in multiple Regions, the custom language
    # model must be available in Amazon Transcribe in each Region.
    member language_model_name : ::String, "LanguageModelName"

    # Enables automatic language identification for your transcription.
    #
    # If you include `IdentifyLanguage`, you can optionally use
    # `LanguageOptions` to include a list of language codes that you think
    # may be present in your audio stream. Including language options can
    # improve transcription accuracy.
    #
    # You can also use `PreferredLanguage` to include a preferred language.
    # Doing so can help Amazon Transcribe identify the language faster.
    #
    # You must include either `LanguageCode` or `IdentifyLanguage`.
    #
    # Language identification can't be combined with custom language models
    # or redaction.
    member identify_language : ::Bool, "IdentifyLanguage", default: false

    # Specify two or more language codes that represent the languages you
    # think may be present in your media; including more than five is not
    # recommended. If you're unsure what languages are present, do not
    # include this parameter.
    #
    # Including language options can improve the accuracy of language
    # identification.
    #
    # If you include `LanguageOptions`, you must also include
    # `IdentifyLanguage`.
    #
    # **Important:**
    #
    # You can only include one language dialect per language. For example,
    # you cannot include `en-US` and `en-AU`.
    member language_options : ::String, "LanguageOptions"

    # Specify a preferred language from the subset of languages codes you
    # specified in `LanguageOptions`.
    #
    # You can only use this parameter if you include `IdentifyLanguage` and
    # `LanguageOptions`.
    member preferred_language : (AWS::ChimeSDKMeetings::TranscribeLanguageCode | ::String), "PreferredLanguage", converter: AWS::ChimeSDKMeetings::Converters::TranscribeLanguageCode

    # Specify the names of the custom vocabularies that you want to use when
    # processing your transcription. Note that vocabulary names are case
    # sensitive.
    #
    # If you use Amazon Transcribe in multiple Regions, the vocabulary must
    # be available in Amazon Transcribe in each Region.
    #
    # If you don't include `IdentifyLanguage` and want to use a custom
    # vocabulary with your transcription, use the `VocabularyName` parameter
    # instead.
    member vocabulary_names : ::String, "VocabularyNames"

    # Specify the names of the custom vocabulary filters that you want to
    # use when processing your transcription. Note that vocabulary filter
    # names are case sensitive.
    #
    # If you use Amazon Transcribe in multiple Regions, the vocabulary
    # filter must be available in Amazon Transcribe in each Region.
    #
    # If you're *not* including `IdentifyLanguage` and want to use a custom
    # vocabulary filter with your transcription, use the
    # `VocabularyFilterName` parameter instead.
    member vocabulary_filter_names : ::String, "VocabularyFilterNames"

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The request id associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The client is permanently forbidden from making the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  class GetAttendeeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # The Amazon Chime SDK attendee ID.
    member attendee_id : ::String, "AttendeeId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttendeeId"}

    define_shape_methods
  end

  class GetAttendeeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime SDK attendee information.
    member attendee : AWS::ChimeSDKMeetings::Attendee, "Attendee"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendee="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMeetingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    define_shape_methods
  end

  class GetMeetingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime SDK meeting information.
    member meeting : AWS::ChimeSDKMeetings::Meeting, "Meeting"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " meeting="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The request id associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The request exceeds the resource limit.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListAttendeesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListAttendeesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime SDK attendee information.
    member attendees : ::Array(AWS::ChimeSDKMeetings::Attendee), "Attendees"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendees="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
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

    # The tags requested for the specified resource.
    member tags : ::Array(AWS::ChimeSDKMeetings::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::MediaCapabilities, MediaCapabilities,
    {SendReceive, "SendReceive", ""},
    {Send, "Send", ""},
    {Receive, "Receive", ""},
    {None, "None", ""},
  )

  # A set of endpoints used by clients to connect to the media service group
  # for an Amazon Chime SDK meeting.
  class MediaPlacement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The audio host URL.
    member audio_host_url : ::String, "AudioHostUrl"

    # The audio fallback URL.
    member audio_fallback_url : ::String, "AudioFallbackUrl"

    # The signaling URL.
    member signaling_url : ::String, "SignalingUrl"

    # The turn control URL.
    #
    # **Important:**
    #
    # **This parameter is deprecated and no longer used by the Amazon Chime
    # SDK.**
    member turn_control_url : ::String, "TurnControlUrl"

    # The screen data URL.
    #
    # **Important:**
    #
    # **This parameter is deprecated and no longer used by the Amazon Chime
    # SDK.**
    member screen_data_url : ::String, "ScreenDataUrl"

    # The screen viewing URL.
    #
    # **Important:**
    #
    # **This parameter is deprecated and no longer used by the Amazon Chime
    # SDK.**
    member screen_viewing_url : ::String, "ScreenViewingUrl"

    # The screen sharing URL.
    #
    # **Important:**
    #
    # **This parameter is deprecated and no longer used by the Amazon Chime
    # SDK.**
    member screen_sharing_url : ::String, "ScreenSharingUrl"

    # The event ingestion URL.
    member event_ingestion_url : ::String, "EventIngestionUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::MediaPlacementNetworkType, MediaPlacementNetworkType,
    {Ipv4Only, "Ipv4Only", ""},
    {DualStack, "DualStack", ""},
  )

  # A meeting created using the Amazon Chime SDK.
  class Meeting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId"

    # Reserved.
    member meeting_host_id : ::String, "MeetingHostId"

    # The external meeting ID.
    #
    # Pattern: `[-_&@+=,(){}\[\]\/«».:|'"#a-zA-Z0-9À-ÿ\s]*`
    #
    # Values that begin with `aws:` are reserved. You can't configure a
    # value that uses this prefix. Case insensitive.
    member external_meeting_id : ::String, "ExternalMeetingId"

    # The Region in which you create the meeting. Available values:
    # `af-south-1`, `ap-northeast-1`, `ap-northeast-2`, `ap-south-1`,
    # `ap-southeast-1`, `ap-southeast-2`, `ca-central-1`, `eu-central-1`,
    # `eu-north-1`, `eu-south-1`, `eu-west-1`, `eu-west-2`, `eu-west-3`,
    # `sa-east-1`, `us-east-1`, `us-east-2`, `us-west-1`, `us-west-2`.
    #
    # Available values in Amazon Web Services GovCloud (US) Regions:
    # `us-gov-east-1`, `us-gov-west-1`.
    member media_region : ::String, "MediaRegion"

    # The media placement for the meeting.
    member media_placement : AWS::ChimeSDKMeetings::MediaPlacement, "MediaPlacement"

    # The features available to a meeting, such as echo reduction.
    member meeting_features : AWS::ChimeSDKMeetings::MeetingFeaturesConfiguration, "MeetingFeatures"

    # When specified, replicates the media from the primary meeting to this
    # meeting.
    member primary_meeting_id : ::String, "PrimaryMeetingId"

    # Array of strings.
    member tenant_ids : ::Array(::String), "TenantIds"

    # The ARN of the meeting.
    member meeting_arn : ::String, "MeetingArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " meeting_id="
      @meeting_id.inspect(io)
      io << ", meeting_host_id="
      io << "[REDACTED]"
      io << ", external_meeting_id="
      io << "[REDACTED]"
      io << ", media_region="
      @media_region.inspect(io)
      io << ", media_placement="
      @media_placement.inspect(io)
      io << ", meeting_features="
      @meeting_features.inspect(io)
      io << ", primary_meeting_id="
      @primary_meeting_id.inspect(io)
      io << ", tenant_ids="
      @tenant_ids.inspect(io)
      io << ", meeting_arn="
      @meeting_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::MeetingFeatureStatus, MeetingFeatureStatus,
    {Available, "AVAILABLE", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # The configuration settings of the features available to a meeting.
  class MeetingFeaturesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration settings for the audio features available to a
    # meeting.
    member audio : AWS::ChimeSDKMeetings::AudioFeatures, "Audio"

    # The configuration settings for the video features available to a
    # meeting.
    member video : AWS::ChimeSDKMeetings::VideoFeatures, "Video"

    # The configuration settings for the content features available to a
    # meeting.
    member content : AWS::ChimeSDKMeetings::ContentFeatures, "Content"

    # The configuration settings for the attendee features available to a
    # meeting.
    member attendee : AWS::ChimeSDKMeetings::AttendeeFeatures, "Attendee"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # One or more of the resources in the request does not exist in the
  # system.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The configuration for resource targets to receive notifications when
  # meeting and attendee events occur.
  class NotificationsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the Amazon Web Services Lambda function in the
    # notifications configuration.
    member lambda_function_arn : ::String, "LambdaFunctionArn"

    # The ARN of the SNS topic.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The ARN of the SQS queue.
    member sqs_queue_arn : ::String, "SqsQueueArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " lambda_function_arn="
      io << "[REDACTED]"
      io << ", sns_topic_arn="
      io << "[REDACTED]"
      io << ", sqs_queue_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The ID of the resource that couldn't be found.
    member request_id : ::String, "RequestId"

    # The name of the resource that couldn't be found.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The resource that you want to tag couldn't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The ID of the failed request.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The service encountered an unexpected error.
  class ServiceFailureException < ServiceError
    json_error ServiceFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The request id associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    # The number of seconds the caller should wait before retrying.
    member retry_after_seconds : ::String, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The service is currently unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message", http: true
  end

  class StartMeetingTranscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the meeting being transcribed.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # The configuration for the current transcription operation. Must
    # contain `EngineTranscribeSettings` or
    # `EngineTranscribeMedicalSettings`.
    member transcription_configuration : AWS::ChimeSDKMeetings::TranscriptionConfiguration, "TranscriptionConfiguration", required: true

    define_shape_methods
  end

  class StopMeetingTranscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the meeting for which you stop transcription.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    define_shape_methods
  end

  # A key-value pair that you define.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag's key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag's value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # Lists the requested tags.
    member tags : ::Array(AWS::ChimeSDKMeetings::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The ID of the request that exceeded the throttling limit.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The number of customer requests exceeds the request rate limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The ID of the request that contains too many tags.
    member request_id : ::String, "RequestId"

    # The name of the resource that received too many tags.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # Too many tags were added to the specified resource.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeContentIdentificationType, TranscribeContentIdentificationType,
    {Pii, "PII", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeContentRedactionType, TranscribeContentRedactionType,
    {Pii, "PII", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeLanguageCode, TranscribeLanguageCode,
    {EnUs, "en-US", ""},
    {EnGb, "en-GB", ""},
    {EsUs, "es-US", ""},
    {FrCa, "fr-CA", ""},
    {FrFr, "fr-FR", ""},
    {EnAu, "en-AU", ""},
    {ItIt, "it-IT", ""},
    {DeDe, "de-DE", ""},
    {PtBr, "pt-BR", ""},
    {JaJp, "ja-JP", ""},
    {KoKr, "ko-KR", ""},
    {ZhCn, "zh-CN", ""},
    {ThTh, "th-TH", ""},
    {HiIn, "hi-IN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeMedicalContentIdentificationType, TranscribeMedicalContentIdentificationType,
    {Phi, "PHI", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeMedicalLanguageCode, TranscribeMedicalLanguageCode,
    {EnUs, "en-US", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeMedicalRegion, TranscribeMedicalRegion,
    {UsEast1, "us-east-1", ""},
    {UsEast2, "us-east-2", ""},
    {UsWest2, "us-west-2", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {EuWest1, "eu-west-1", ""},
    {Auto, "auto", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeMedicalSpecialty, TranscribeMedicalSpecialty,
    {Primarycare, "PRIMARYCARE", ""},
    {Cardiology, "CARDIOLOGY", ""},
    {Neurology, "NEUROLOGY", ""},
    {Oncology, "ONCOLOGY", ""},
    {Radiology, "RADIOLOGY", ""},
    {Urology, "UROLOGY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeMedicalType, TranscribeMedicalType,
    {Conversation, "CONVERSATION", ""},
    {Dictation, "DICTATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribePartialResultsStability, TranscribePartialResultsStability,
    {Low, "low", ""},
    {Medium, "medium", ""},
    {High, "high", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeRegion, TranscribeRegion,
    {UsEast2, "us-east-2", ""},
    {UsEast1, "us-east-1", ""},
    {UsWest2, "us-west-2", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {CaCentral1, "ca-central-1", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {SaEast1, "sa-east-1", ""},
    {Auto, "auto", ""},
    {UsGovWest1, "us-gov-west-1", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::TranscribeVocabularyFilterMethod, TranscribeVocabularyFilterMethod,
    {Remove, "remove", ""},
    {Mask, "mask", ""},
    {Tag, "tag", ""},
  )

  # The configuration for the current transcription operation. Must contain
  # `EngineTranscribeSettings` or `EngineTranscribeMedicalSettings`.
  class TranscriptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The transcription configuration settings passed to Amazon Transcribe.
    member engine_transcribe_settings : AWS::ChimeSDKMeetings::EngineTranscribeSettings, "EngineTranscribeSettings"

    # The transcription configuration settings passed to Amazon Transcribe
    # Medical.
    member engine_transcribe_medical_settings : AWS::ChimeSDKMeetings::EngineTranscribeMedicalSettings, "EngineTranscribeMedicalSettings"

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The request id associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The user isn't authorized to request a resource.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "Message"
  end

  struct UnprocessableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : ::String, "Code"

    member message : ::String, "Message"

    # The request id associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The request was well-formed but was unable to be followed due to
  # semantic errors.
  class UnprocessableEntityException < ServiceError
    json_error UnprocessableEntityExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that you're removing tags from.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag keys being removed from the resources.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAttendeeCapabilitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the meeting associated with the update request.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # The ID of the attendee associated with the update request.
    member attendee_id : ::String, "AttendeeId", ignore_serialize: true, required: true, http: {location: :label, wire: "AttendeeId"}

    # **Required.**
    # The capabilities that you want to update.
    member capabilities : AWS::ChimeSDKMeetings::AttendeeCapabilities, "Capabilities", required: true

    define_shape_methods
  end

  class UpdateAttendeeCapabilitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated attendee data.
    member attendee : AWS::ChimeSDKMeetings::Attendee, "Attendee"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendee="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The video features set for the meeting. Applies to all attendees.
  #
  # **Note:**
  #
  # If you specify `MeetingFeatures:Video:MaxResolution:None` when you
  # create a meeting, all API requests that include `SendReceive`, `Send`,
  # or `Receive` for `AttendeeCapabilities:Video` will be rejected with
  # `ValidationError 400`.
  class VideoFeatures
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum video resolution for the meeting. Applies to all
    # attendees.
    #
    # **Note:**
    #
    # Defaults to `HD`. To use `FHD`, you must also provide a
    # `MeetingFeatures:Attendee:MaxCount` value and override the default
    # size limit of 250 attendees.
    member max_resolution : (AWS::ChimeSDKMeetings::VideoResolution | ::String), "MaxResolution", converter: AWS::ChimeSDKMeetings::Converters::VideoResolution

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMeetings::VideoResolution, VideoResolution,
    {None, "None", ""},
    {Hd, "HD", ""},
    {Fhd, "FHD", ""},
  )
end
