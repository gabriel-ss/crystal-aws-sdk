require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ChimeSDKMeetings
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("meetings-chime", config, signing_name: "chime", sdk_id: "Chime SDK Meetings")
    end

    # Creates up to 100 attendees for an active Amazon Chime SDK meeting.
    # For more information about the Amazon Chime SDK, see [Using the Amazon
    # Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime Developer Guide*.
    rest_operation batch_create_attendee, "BatchCreateAttendee", ::AWS::ChimeSDKMeetings::BatchCreateAttendeeRequest, ::AWS::ChimeSDKMeetings::BatchCreateAttendeeResponse, "POST", "/meetings/{MeetingId}/attendees?operation=batch-create", path_shape: "BatchCreateAttendeeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, LimitExceededException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Updates `AttendeeCapabilities` except the capabilities listed in an
    # `ExcludedAttendeeIds` table.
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
    rest_operation batch_update_attendee_capabilities_except, "BatchUpdateAttendeeCapabilitiesExcept", ::AWS::ChimeSDKMeetings::BatchUpdateAttendeeCapabilitiesExceptRequest, nil, "PUT", "/meetings/{MeetingId}/attendees/capabilities?operation=batch-update-except", return_type: Nil, path_shape: "BatchUpdateAttendeeCapabilitiesExceptRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Creates a new attendee for an active Amazon Chime SDK meeting. For
    # more information about the Amazon Chime SDK, see [Using the Amazon
    # Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime Developer Guide*.
    rest_operation create_attendee, "CreateAttendee", ::AWS::ChimeSDKMeetings::CreateAttendeeRequest, ::AWS::ChimeSDKMeetings::CreateAttendeeResponse, "POST", "/meetings/{MeetingId}/attendees", path_shape: "CreateAttendeeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, LimitExceededException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, UnprocessableEntityException],
      traits: {response_contains_sensitive: true}

    # Creates a new Amazon Chime SDK meeting in the specified media Region
    # with no initial attendees. For more information about specifying media
    # Regions, see [Available
    # Regions](https://docs.aws.amazon.com/chime-sdk/latest/dg/sdk-available-regions)
    # and [Using meeting
    # Regions](https://docs.aws.amazon.com/chime-sdk/latest/dg/chime-sdk-meetings-regions.html),
    # both in the *Amazon Chime SDK Developer Guide*. For more information
    # about the Amazon Chime SDK, see [Using the Amazon Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime SDK Developer Guide*.
    #
    # **Note:**
    #
    # If you use this API in conjuction with the and APIs, and you don't
    # specify the `MeetingFeatures.Content.MaxResolution` or
    # `MeetingFeatures.Video.MaxResolution` parameters, the following
    # defaults are used:
    #
    # - Content.MaxResolution: FHD
    # - Video.MaxResolution: HD
    rest_operation create_meeting, "CreateMeeting", ::AWS::ChimeSDKMeetings::CreateMeetingRequest, ::AWS::ChimeSDKMeetings::CreateMeetingResponse, "POST", "/meetings",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, LimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new Amazon Chime SDK meeting in the specified media Region,
    # with attendees. For more information about specifying media Regions,
    # see [Available
    # Regions](https://docs.aws.amazon.com/chime-sdk/latest/dg/sdk-available-regions)
    # and [Using meeting
    # Regions](https://docs.aws.amazon.com/chime-sdk/latest/dg/chime-sdk-meetings-regions.html),
    # both in the *Amazon Chime SDK Developer Guide*. For more information
    # about the Amazon Chime SDK, see [Using the Amazon Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime SDK Developer Guide*.
    #
    # **Note:**
    #
    # If you use this API in conjuction with the and APIs, and you don't
    # specify the `MeetingFeatures.Content.MaxResolution` or
    # `MeetingFeatures.Video.MaxResolution` parameters, the following
    # defaults are used:
    #
    # - Content.MaxResolution: FHD
    # - Video.MaxResolution: HD
    rest_operation create_meeting_with_attendees, "CreateMeetingWithAttendees", ::AWS::ChimeSDKMeetings::CreateMeetingWithAttendeesRequest, ::AWS::ChimeSDKMeetings::CreateMeetingWithAttendeesResponse, "POST", "/meetings?operation=create-attendees",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, LimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an attendee from the specified Amazon Chime SDK meeting and
    # deletes their `JoinToken`. Attendees are automatically deleted when a
    # Amazon Chime SDK meeting is deleted. For more information about the
    # Amazon Chime SDK, see [Using the Amazon Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime Developer Guide*.
    rest_operation delete_attendee, "DeleteAttendee", ::AWS::ChimeSDKMeetings::DeleteAttendeeRequest, nil, "DELETE", "/meetings/{MeetingId}/attendees/{AttendeeId}", return_type: Nil, path_shape: "DeleteAttendeeRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Deletes the specified Amazon Chime SDK meeting. The operation deletes
    # all attendees, disconnects all clients, and prevents new clients from
    # joining the meeting. For more information about the Amazon Chime SDK,
    # see [Using the Amazon Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime Developer Guide*.
    rest_operation delete_meeting, "DeleteMeeting", ::AWS::ChimeSDKMeetings::DeleteMeetingRequest, nil, "DELETE", "/meetings/{MeetingId}", return_type: Nil, path_shape: "DeleteMeetingRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Gets the Amazon Chime SDK attendee details for a specified meeting ID
    # and attendee ID. For more information about the Amazon Chime SDK, see
    # [Using the Amazon Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime Developer Guide*.
    rest_operation get_attendee, "GetAttendee", ::AWS::ChimeSDKMeetings::GetAttendeeRequest, ::AWS::ChimeSDKMeetings::GetAttendeeResponse, "GET", "/meetings/{MeetingId}/attendees/{AttendeeId}", path_shape: "GetAttendeeRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Gets the Amazon Chime SDK meeting details for the specified meeting
    # ID. For more information about the Amazon Chime SDK, see [Using the
    # Amazon Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime Developer Guide*.
    rest_operation get_meeting, "GetMeeting", ::AWS::ChimeSDKMeetings::GetMeetingRequest, ::AWS::ChimeSDKMeetings::GetMeetingResponse, "GET", "/meetings/{MeetingId}", path_shape: "GetMeetingRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Lists the attendees for the specified Amazon Chime SDK meeting. For
    # more information about the Amazon Chime SDK, see [Using the Amazon
    # Chime
    # SDK](https://docs.aws.amazon.com/chime-sdk/latest/dg/meetings-sdk.html)
    # in the *Amazon Chime Developer Guide*.
    rest_operation list_attendees, "ListAttendees", ::AWS::ChimeSDKMeetings::ListAttendeesRequest, ::AWS::ChimeSDKMeetings::ListAttendeesResponse, "GET", "/meetings/{MeetingId}/attendees", path_shape: "ListAttendeesRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Returns a list of the tags available for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ChimeSDKMeetings::ListTagsForResourceRequest, ::AWS::ChimeSDKMeetings::ListTagsForResourceResponse, "GET", "/tags",
      errors: [BadRequestException, ForbiddenException, LimitExceededException, ResourceNotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # Starts transcription for the specified `meetingId`. For more
    # information, refer to [Using Amazon Chime SDK live
    # transcription](https://docs.aws.amazon.com/chime-sdk/latest/dg/meeting-transcription.html)
    # in the *Amazon Chime SDK Developer Guide*.
    #
    # If you specify an invalid configuration, a `TranscriptFailed` event
    # will be sent with the contents of the `BadRequestException` generated
    # by Amazon Transcribe. For more information on each parameter and which
    # combinations are valid, refer to the
    # [StartStreamTranscription](https://docs.aws.amazon.com/transcribe/latest/APIReference/API_streaming_StartStreamTranscription.html)
    # API in the *Amazon Transcribe Developer Guide*.
    #
    # **Note:**
    #
    # By default, Amazon Transcribe may use and store audio content
    # processed by the service to develop and improve Amazon Web Services
    # AI/ML services as further described in section 50 of the [Amazon Web
    # Services Service Terms](https://aws.amazon.com/service-terms/). Using
    # Amazon Transcribe may be subject to federal and state laws or
    # regulations regarding the recording or interception of electronic
    # communications. It is your and your end users’ responsibility to
    # comply with all applicable laws regarding the recording, including
    # properly notifying all participants in a recorded session or
    # communication that the session or communication is being recorded, and
    # obtaining all necessary consents. You can opt out from Amazon Web
    # Services using audio content to develop and improve AWS AI/ML services
    # by configuring an AI services opt out policy using Amazon Web Services
    # Organizations.
    rest_operation start_meeting_transcription, "StartMeetingTranscription", ::AWS::ChimeSDKMeetings::StartMeetingTranscriptionRequest, nil, "POST", "/meetings/{MeetingId}/transcription?operation=start", return_type: Nil, path_shape: "StartMeetingTranscriptionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, LimitExceededException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, UnprocessableEntityException]

    # Stops transcription for the specified `meetingId`. For more
    # information, refer to [Using Amazon Chime SDK live
    # transcription](https://docs.aws.amazon.com/chime-sdk/latest/dg/meeting-transcription.html)
    # in the *Amazon Chime SDK Developer Guide*.
    #
    # **Important:**
    #
    # By default, Amazon Transcribe may use and store audio content
    # processed by the service to develop and improve Amazon Web Services
    # AI/ML services as further described in section 50 of the [Amazon Web
    # Services Service Terms](https://aws.amazon.com/service-terms/). Using
    # Amazon Transcribe may be subject to federal and state laws or
    # regulations regarding the recording or interception of electronic
    # communications. It is your and your end users’ responsibility to
    # comply with all applicable laws regarding the recording, including
    # properly notifying all participants in a recorded session or
    # communication that the session or communication is being recorded, and
    # obtaining all necessary consents. You can opt out from Amazon Web
    # Services using audio content to develop and improve Amazon Web
    # Services AI/ML services by configuring an AI services opt out policy
    # using Amazon Web Services Organizations.
    rest_operation stop_meeting_transcription, "StopMeetingTranscription", ::AWS::ChimeSDKMeetings::StopMeetingTranscriptionRequest, nil, "POST", "/meetings/{MeetingId}/transcription?operation=stop", return_type: Nil, path_shape: "StopMeetingTranscriptionRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, UnprocessableEntityException]

    # The resource that supports tags.
    rest_operation tag_resource, "TagResource", ::AWS::ChimeSDKMeetings::TagResourceRequest, ::AWS::ChimeSDKMeetings::TagResourceResponse, "POST", "/tags?operation=tag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, LimitExceededException, ResourceNotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, TooManyTagsException, UnauthorizedException]

    # Removes the specified tags from the specified resources. When you
    # specify a tag key, the action removes both that key and its associated
    # value. The operation succeeds even if you attempt to remove tags from
    # a resource that were already removed. Note the following:
    #
    # - To remove tags from a resource, you need the necessary permissions
    #   for the service that the resource belongs to as well as permissions
    #   for removing tags. For more information, see the documentation for
    #   the service whose resource you want to untag.
    # - You can only tag resources that are located in the specified Amazon
    #   Web Services Region for the calling Amazon Web Services account.
    #
    # **Minimum permissions**
    #
    # In addition to the `tag:UntagResources` permission required by this
    # operation, you must also have the remove tags permission defined by
    # the service that created the resource. For example, to remove the tags
    # from an Amazon EC2 instance using the `UntagResources` operation, you
    # must have both of the following permissions:
    #
    # `tag:UntagResource`
    #
    # `ChimeSDKMeetings:DeleteTags`
    rest_operation untag_resource, "UntagResource", ::AWS::ChimeSDKMeetings::UntagResourceRequest, ::AWS::ChimeSDKMeetings::UntagResourceResponse, "POST", "/tags?operation=untag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, LimitExceededException, ResourceNotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException]

    # The capabilities that you want to update.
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
    rest_operation update_attendee_capabilities, "UpdateAttendeeCapabilities", ::AWS::ChimeSDKMeetings::UpdateAttendeeCapabilitiesRequest, ::AWS::ChimeSDKMeetings::UpdateAttendeeCapabilitiesResponse, "PUT", "/meetings/{MeetingId}/attendees/{AttendeeId}/capabilities", path_shape: "UpdateAttendeeCapabilitiesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    def list_attendees_pages(input : ListAttendeesRequest) : ::Iterator(ListAttendeesResponse)
      Paginators::ListAttendees.new(self, input)
    end

    define_kwargs_overload(:list_attendees_pages, ListAttendeesRequest, ::Iterator(ListAttendeesResponse))

    def list_attendees_each_item(input : ListAttendeesRequest) : ::Iterator(Attendee)
      list_attendees_pages(input).flat_map do |page|
        page.attendees || ::Array(Attendee?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_attendees_each_item, ListAttendeesRequest, ::Iterator(Attendee))
    OPERATIONS = {
      {name: :batch_create_attendee, input: BatchCreateAttendeeRequest, output: BatchCreateAttendeeResponse, kind: :request},
      {name: :batch_update_attendee_capabilities_except, input: BatchUpdateAttendeeCapabilitiesExceptRequest, output: Nil, kind: :request},
      {name: :create_attendee, input: CreateAttendeeRequest, output: CreateAttendeeResponse, kind: :request},
      {name: :create_meeting, input: CreateMeetingRequest, output: CreateMeetingResponse, kind: :request},
      {name: :create_meeting_with_attendees, input: CreateMeetingWithAttendeesRequest, output: CreateMeetingWithAttendeesResponse, kind: :request},
      {name: :delete_attendee, input: DeleteAttendeeRequest, output: Nil, kind: :request},
      {name: :delete_meeting, input: DeleteMeetingRequest, output: Nil, kind: :request},
      {name: :get_attendee, input: GetAttendeeRequest, output: GetAttendeeResponse, kind: :request},
      {name: :get_meeting, input: GetMeetingRequest, output: GetMeetingResponse, kind: :request},
      {name: :list_attendees, input: ListAttendeesRequest, output: ListAttendeesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_meeting_transcription, input: StartMeetingTranscriptionRequest, output: Nil, kind: :request},
      {name: :stop_meeting_transcription, input: StopMeetingTranscriptionRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_attendee_capabilities, input: UpdateAttendeeCapabilitiesRequest, output: UpdateAttendeeCapabilitiesResponse, kind: :request},
    }
  end
end
