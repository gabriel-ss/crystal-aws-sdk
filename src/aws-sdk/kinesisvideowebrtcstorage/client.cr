require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::KinesisVideoWebRTCStorage
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("kinesisvideo", config, sdk_id: "Kinesis Video WebRTC Storage")
    end

    # **Note:**
    #
    # Before using this API, you must call the `GetSignalingChannelEndpoint`
    # API to request the WEBRTC endpoint. You then specify the endpoint and
    # region in your `JoinStorageSession` API request.
    #
    # Join the ongoing one way-video and/or multi-way audio WebRTC session
    # as a video producing device for an input channel. If there’s no
    # existing session for the channel, a new streaming session needs to be
    # created, and the Amazon Resource Name (ARN) of the signaling channel
    # must be provided.
    #
    # Currently for the `SINGLE_MASTER` type, a video producing device is
    # able to ingest both audio and video media into a stream. Only video
    # producing devices can join the session and record media.
    #
    # **Important:**
    #
    # Both audio and video tracks are currently required for WebRTC
    # ingestion.
    #
    # Current requirements:
    #
    # - Video track: H.264
    # - Audio track: Opus
    #
    # The resulting ingested video in the Kinesis video stream will have the
    # following parameters: H.264 video and AAC audio.
    #
    # Once a master participant has negotiated a connection through WebRTC,
    # the ingested media session will be stored in the Kinesis video stream.
    # Multiple viewers are then able to play back real-time media through
    # our Playback APIs.
    #
    # You can also use existing Kinesis Video Streams features like `HLS` or
    # `DASH` playback, image generation via
    # [GetImages](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/gs-getImages.html),
    # and more with ingested WebRTC media.
    #
    # **Note:**
    #
    # S3 image delivery and notifications are not currently supported.
    #
    # **Note:**
    #
    # Assume that only one video producing device client can be associated
    # with a session for the channel. If more than one client joins the
    # session of a specific channel as a video producing device, the most
    # recent client request takes precedence.
    #
    # **Additional information**
    #
    # - **Idempotent** - This API is not idempotent.
    # - **Retry behavior** - This is counted as a new API call.
    # - **Concurrent calls** - Concurrent calls are allowed. An offer is
    #   sent once per each call.
    rest_operation join_storage_session, "JoinStorageSession", ::AWS::KinesisVideoWebRTCStorage::JoinStorageSessionRequest, nil, "POST", "/joinStorageSession", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    # Join the ongoing one way-video and/or multi-way audio WebRTC session
    # as a viewer for an input channel. If there’s no existing session for
    # the channel, create a new streaming session and provide the Amazon
    # Resource Name (ARN) of the signaling channel (`channelArn`) and client
    # id (`clientId`).
    #
    # Currently for `SINGLE_MASTER` type, a video producing device is able
    # to ingest both audio and video media into a stream, while viewers can
    # only ingest audio. Both a video producing device and viewers can join
    # a session first and wait for other participants. While participants
    # are having peer to peer conversations through WebRTC, the ingested
    # media session will be stored into the Kinesis Video Stream. Multiple
    # viewers are able to playback real-time media.
    #
    # Customers can also use existing Kinesis Video Streams features like
    # `HLS` or `DASH` playback, Image generation, and more with ingested
    # WebRTC media. If there’s an existing session with the same
    # `clientId` that's found in the join session request, the new request
    # takes precedence.
    rest_operation join_storage_session_as_viewer, "JoinStorageSessionAsViewer", ::AWS::KinesisVideoWebRTCStorage::JoinStorageSessionAsViewerRequest, nil, "POST", "/joinStorageSessionAsViewer", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientLimitExceededException, InvalidArgumentException, ResourceNotFoundException]

    OPERATIONS = {
      {name: :join_storage_session, input: JoinStorageSessionRequest, output: Nil, kind: :request},
      {name: :join_storage_session_as_viewer, input: JoinStorageSessionAsViewerRequest, output: Nil, kind: :request},
    }
  end
end
