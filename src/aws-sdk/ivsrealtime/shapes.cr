require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IVSRealTime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # User does not have sufficient access to perform this action.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # User does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  # Object specifying a configuration for individual participant recording.
  class AutoParticipantRecordingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the StorageConfiguration resource to use for individual
    # participant recording. Default: `""` (empty string, no storage
    # configuration is specified). Individual participant recording cannot
    # be started unless a storage configuration is specified, when a Stage
    # is created or updated. To disable individual participant recording,
    # set this to `""`; other fields in this object will get reset to their
    # defaults when sending `""`.
    member storage_configuration_arn : ::String, "storageConfigurationArn", required: true

    # Types of media to be recorded. Default: `AUDIO_VIDEO`.
    member media_types : ::Array((AWS::IVSRealTime::ParticipantRecordingMediaType | ::String)), "mediaTypes", converter: ::JSON::ArrayConverter(AWS::IVSRealTime::Converters::ParticipantRecordingMediaType)

    # A complex type that allows you to enable/disable the recording of
    # thumbnails for individual participant recording and modify the
    # interval at which thumbnails are generated for the live session.
    member thumbnail_configuration : AWS::IVSRealTime::ParticipantThumbnailConfiguration, "thumbnailConfiguration"

    # If a stage publisher disconnects and then reconnects within the
    # specified interval, the multiple recordings will be considered a
    # single recording and merged together.
    #
    # The default value is 0, which disables merging.
    member recording_reconnect_window_seconds : ::Int32, "recordingReconnectWindowSeconds", default: 0

    # HLS configuration object for individual participant recording.
    member hls_configuration : AWS::IVSRealTime::ParticipantRecordingHlsConfiguration, "hlsConfiguration"

    # Optional field to disable replica participant recording. If this is
    # set to `false` when a participant is a replica, replica participants
    # are not recorded. Default: `true`.
    member record_participant_replicas : ::Bool, "recordParticipantReplicas", default: false

    define_shape_methods
  end

  # Object specifying a channel as a destination.
  class ChannelDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel to use for broadcasting. The channel and stage
    # resources must be in the same AWS account and region. The channel must
    # be offline (not broadcasting).
    member channel_arn : ::String, "channelArn", required: true

    # ARN of the EncoderConfiguration resource. The encoder configuration
    # and stage resources must be in the same AWS account and region.
    member encoder_configuration_arn : ::String, "encoderConfigurationArn"

    define_shape_methods
  end

  # Object specifying a Composition resource.
  class Composition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the Composition resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # ARN of the stage used as input
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # State of the Composition.
    member state : (AWS::IVSRealTime::CompositionState | ::String), "state", converter: AWS::IVSRealTime::Converters::CompositionState, required: true

    # **Required.**
    # Layout object to configure composition parameters.
    member layout : AWS::IVSRealTime::LayoutConfiguration, "layout", required: true

    # **Required.**
    # Array of Destination objects. A Composition can contain either one
    # destination (`channel` or `s3`) or two (one `channel` and one `s3`).
    member destinations : ::Array(AWS::IVSRealTime::Destination), "destinations", required: true

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # UTC time of the Composition start. This is an ISO 8601 timestamp;
    # *note that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # UTC time of the Composition end. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # An object representing a configuration of HLS recordings for server-side
  # composition.
  class CompositionRecordingHlsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines the target duration for recorded segments generated when using
    # composite recording. Default: 2.
    member target_segment_duration_seconds : ::Int32, "targetSegmentDurationSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::CompositionState, CompositionState,
    {Starting, "STARTING", ""},
    {Active, "ACTIVE", ""},
    {Stopping, "STOPPING", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  # Summary information about a Composition.
  class CompositionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the Composition resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # ARN of the attached stage.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # Array of Destination objects.
    member destinations : ::Array(AWS::IVSRealTime::DestinationSummary), "destinations", required: true

    # **Required.**
    # State of the Composition resource.
    member state : (AWS::IVSRealTime::CompositionState | ::String), "state", converter: AWS::IVSRealTime::Converters::CompositionState, required: true

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # UTC time of the Composition start. This is an ISO 8601 timestamp;
    # *note that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # UTC time of the Composition end. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # An object representing a configuration of thumbnails for recorded video
  # for a Composition.
  class CompositionThumbnailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The targeted thumbnail-generation interval in seconds. Default: 60.
    member target_interval_seconds : ::Int32, "targetIntervalSeconds"

    # Indicates the format in which thumbnails are recorded. `SEQUENTIAL`
    # records all generated thumbnails in a serial manner, to the
    # media/thumbnails/(width)x(height) directory, where (width) and
    # (height) are the width and height of the thumbnail. `LATEST` saves the
    # latest thumbnail in media/latest_thumbnail/(width)x(height)/thumb.jpg
    # and overwrites it at the interval specified by
    # `targetIntervalSeconds`. You can enable both `SEQUENTIAL` and
    # `LATEST`. Default: `SEQUENTIAL`.
    member storage : ::Array((AWS::IVSRealTime::ThumbnailStorageType | ::String)), "storage", converter: ::JSON::ArrayConverter(AWS::IVSRealTime::Converters::ThumbnailStorageType)

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # Updating or deleting a resource can cause an inconsistent state.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  class CreateEncoderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional name to identify the resource.
    member name : ::String, "name"

    # Video configuration. Default: video resolution 1280x720, bitrate 2500
    # kbps, 30 fps.
    member video : AWS::IVSRealTime::Video, "video"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateEncoderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EncoderConfiguration that was created.
    member encoder_configuration : AWS::IVSRealTime::EncoderConfiguration, "encoderConfiguration"

    define_shape_methods
  end

  class CreateIngestConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional name that can be specified for the IngestConfiguration being
    # created.
    member name : ::String, "name"

    # ARN of the stage with which the IngestConfiguration is associated.
    member stage_arn : ::String, "stageArn"

    # Customer-assigned name to help identify the participant using the
    # IngestConfiguration; this can be used to link a participant to a user
    # in the customer’s own systems. This can be any UTF-8 encoded text.
    # *This field is exposed to all stage participants and should not be
    # used for personally identifying, confidential, or sensitive
    # information.*
    member user_id : ::String, "userId"

    # Application-provided attributes to store in the IngestConfiguration
    # and attach to a stage. Map keys and values can contain UTF-8 encoded
    # text. The maximum length of this field is 1 KB total. *This field is
    # exposed to all stage participants and should not be used for
    # personally identifying, confidential, or sensitive information.*
    member attributes : ::Hash(::String, ::String), "attributes"

    # **Required.**
    # Type of ingest protocol that the user employs to broadcast. If this is
    # set to `RTMP`, `insecureIngest` must be set to `true`.
    member ingest_protocol : (AWS::IVSRealTime::IngestProtocol | ::String), "ingestProtocol", converter: AWS::IVSRealTime::Converters::IngestProtocol, required: true

    # Whether the stage allows insecure RTMP ingest. This must be set to
    # `true`, if `ingestProtocol` is set to `RTMP`. Default: `false`.
    member insecure_ingest : ::Bool, "insecureIngest"

    # Indicates whether redundant ingest is enabled for the ingest
    # configuration. Default: `false`.
    member redundant_ingest : ::Bool, "redundantIngest"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateIngestConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # See
    # [Access-Control-Allow-Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Allow-Origin)
    # in the MDN Web Docs.
    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    # See
    # [Access-Control-Expose-Headers](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Expose-Headers)
    # in the MDN Web Docs.
    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    # See
    # [Cache-Control](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Cache-Control)
    # in the MDN Web Docs.
    member cache_control : ::String, "cacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # See
    # [Content-Security-Policy](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Content-Security-Policy)
    # in the MDN Web Docs.
    member content_security_policy : ::String, "contentSecurityPolicy", ignore_serialize: true, http: {location: :header, wire: "Content-Security-Policy"}

    # See
    # [Strict-Transport-Security](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Strict-Transport-Security)
    # in the MDN Web Docs.
    member strict_transport_security : ::String, "strictTransportSecurity", ignore_serialize: true, http: {location: :header, wire: "Strict-Transport-Security"}

    # See
    # [X-Content-Type-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Content-Type-Options)
    # in the MDN Web Docs.
    member x_content_type_options : ::String, "xContentTypeOptions", ignore_serialize: true, http: {location: :header, wire: "X-Content-Type-Options"}

    # See
    # [X-Frame-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Frame-Options)
    # in the MDN Web Docs.
    member x_frame_options : ::String, "xFrameOptions", ignore_serialize: true, http: {location: :header, wire: "X-Frame-Options"}

    # The IngestConfiguration that was created.
    member ingest_configuration : AWS::IVSRealTime::IngestConfiguration, "ingestConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_control_allow_origin="
      @access_control_allow_origin.inspect(io)
      io << ", access_control_expose_headers="
      @access_control_expose_headers.inspect(io)
      io << ", cache_control="
      @cache_control.inspect(io)
      io << ", content_security_policy="
      @content_security_policy.inspect(io)
      io << ", strict_transport_security="
      @strict_transport_security.inspect(io)
      io << ", x_content_type_options="
      @x_content_type_options.inspect(io)
      io << ", x_frame_options="
      @x_frame_options.inspect(io)
      io << ", ingest_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateParticipantTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage to which this token is scoped.
    member stage_arn : ::String, "stageArn", required: true

    # Duration (in minutes), after which the token expires. Default: 720 (12
    # hours).
    member duration : ::Int32, "duration"

    # Name that can be specified to help identify the token. This can be any
    # UTF-8 encoded text. *This field is exposed to all stage participants
    # and should not be used for personally identifying, confidential, or
    # sensitive information.*
    member user_id : ::String, "userId"

    # Application-provided attributes to encode into the token and attach to
    # a stage. Map keys and values can contain UTF-8 encoded text. The
    # maximum length of this field is 1 KB total. *This field is exposed to
    # all stage participants and should not be used for personally
    # identifying, confidential, or sensitive information.*
    member attributes : ::Hash(::String, ::String), "attributes"

    # Set of capabilities that the user is allowed to perform in the stage.
    # Default: `PUBLISH, SUBSCRIBE`.
    member capabilities : ::Array((AWS::IVSRealTime::ParticipantTokenCapability | ::String)), "capabilities", converter: ::JSON::ArrayConverter(AWS::IVSRealTime::Converters::ParticipantTokenCapability)

    define_shape_methods
  end

  class CreateParticipantTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The participant token that was created.
    member participant_token : AWS::IVSRealTime::ParticipantToken, "participantToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " participant_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional name that can be specified for the stage being created.
    member name : ::String, "name"

    # Array of participant token configuration objects to attach to the new
    # stage.
    member participant_token_configurations : ::Array(AWS::IVSRealTime::ParticipantTokenConfiguration), "participantTokenConfigurations"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # Configuration object for individual participant recording, to attach
    # to the new stage.
    member auto_participant_recording_configuration : AWS::IVSRealTime::AutoParticipantRecordingConfiguration, "autoParticipantRecordingConfiguration"

    define_shape_methods
  end

  class CreateStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stage that was created.
    member stage : AWS::IVSRealTime::Stage, "stage"

    # Participant tokens attached to the stage. These correspond to the
    # `participants` in the request.
    member participant_tokens : ::Array(AWS::IVSRealTime::ParticipantToken), "participantTokens"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stage="
      @stage.inspect(io)
      io << ", participant_tokens="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Storage configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # **Required.**
    # A complex type that contains a storage configuration for where
    # recorded video will be stored.
    member s3 : AWS::IVSRealTime::S3StorageConfiguration, "s3", required: true

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The StorageConfiguration that was created.
    member storage_configuration : AWS::IVSRealTime::StorageConfiguration, "storageConfiguration"

    define_shape_methods
  end

  class DeleteEncoderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the EncoderConfiguration.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteEncoderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIngestConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the IngestConfiguration.
    member arn : ::String, "arn", required: true

    # Optional field to force deletion of the IngestConfiguration. If this
    # is set to `true` when a participant is actively publishing, the
    # participant is disconnected from the stage, followed by deletion of
    # the IngestConfiguration. Default: `false`.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteIngestConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the public key to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeletePublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the storage configuration to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Object specifying the status of a Destination.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for this destination, assigned by IVS.
    member id : ::String, "id", required: true

    # **Required.**
    # State of the Composition Destination.
    member state : (AWS::IVSRealTime::DestinationState | ::String), "state", converter: AWS::IVSRealTime::Converters::DestinationState, required: true

    # **Required.**
    # Configuration used to create this destination.
    member configuration : AWS::IVSRealTime::DestinationConfiguration, "configuration", required: true

    # UTC time of the destination start. This is an ISO 8601 timestamp;
    # *note that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # UTC time of the destination end. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # Optional details regarding the status of the destination.
    member detail : AWS::IVSRealTime::DestinationDetail, "detail"

    define_shape_methods
  end

  # Complex data type that defines destination-configuration objects.
  class DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name that can be specified to help identify the destination.
    member name : ::String, "name"

    # An IVS channel to be used for broadcasting, for server-side
    # composition. Either a `channel` or an `s3` must be specified.
    member channel : AWS::IVSRealTime::ChannelDestinationConfiguration, "channel"

    # An S3 storage configuration to be used for recording video data.
    # Either a `channel` or an `s3` must be specified.
    member s3 : AWS::IVSRealTime::S3DestinationConfiguration, "s3"

    define_shape_methods
  end

  # Complex data type that defines destination-detail objects.
  class DestinationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An S3 detail object to return information about the S3 destination.
    member s3 : AWS::IVSRealTime::S3Detail, "s3"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::DestinationState, DestinationState,
    {Starting, "STARTING", ""},
    {Active, "ACTIVE", ""},
    {Stopping, "STOPPING", ""},
    {Reconnecting, "RECONNECTING", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
  )

  # Summary information about a Destination.
  class DestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for this destination, assigned by IVS.
    member id : ::String, "id", required: true

    # **Required.**
    # State of the Composition Destination.
    member state : (AWS::IVSRealTime::DestinationState | ::String), "state", converter: AWS::IVSRealTime::Converters::DestinationState, required: true

    # UTC time of the destination start. This is an ISO 8601 timestamp;
    # *note that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # UTC time of the destination end. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class DisconnectParticipantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage to which the participant is attached.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # Identifier of the participant to be disconnected. IVS assigns this; it
    # is returned by CreateParticipantToken (for streams using WebRTC
    # ingest) or CreateIngestConfiguration (for streams using RTMP ingest).
    member participant_id : ::String, "participantId", required: true

    # Description of why this participant is being disconnected.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class DisconnectParticipantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Settings for transcoding.
  class EncoderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the EncoderConfiguration resource.
    member arn : ::String, "arn", required: true

    # Optional name to identify the resource.
    member name : ::String, "name"

    # Video configuration. Default: video resolution 1280x720, bitrate 2500
    # kbps, 30 fps
    member video : AWS::IVSRealTime::Video, "video"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about an EncoderConfiguration.
  class EncoderConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the EncoderConfiguration resource.
    member arn : ::String, "arn", required: true

    # Optional name to identify the resource.
    member name : ::String, "name"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # An occurrence during a stage session.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the event.
    member name : (AWS::IVSRealTime::EventName | ::String), "name", converter: AWS::IVSRealTime::Converters::EventName

    # Unique identifier for the participant who triggered the event. This is
    # assigned by IVS.
    member participant_id : ::String, "participantId"

    # ISO 8601 timestamp (returned as a string) for when the event occurred.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::DateTimeStringConverter

    # Unique identifier for the remote participant. For a subscribe event,
    # this is the publisher. For a publish or join event, this is null. This
    # is assigned by IVS.
    member remote_participant_id : ::String, "remoteParticipantId"

    # If the event is an error event, the error code is provided to give
    # insight into the specific error that occurred. If the event is not an
    # error event, this field is null.
    #
    # - `B_FRAME_PRESENT` — The participant's stream includes B-frames.
    #   For details, see [IVS RTMP
    #   Publishing](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/rt-rtmp-publishing.html).
    # - `BITRATE_EXCEEDED` — The participant exceeded the maximum
    #   supported bitrate. For details, see [Service
    #   Quotas](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/service-quotas.html).
    # - `INSUFFICIENT_CAPABILITIES` — The participant tried to take an
    #   action that the participant’s token is not allowed to do. For
    #   details on participant capabilities, see the `capabilities` field in
    #   CreateParticipantToken.
    # - `INTERNAL_SERVER_EXCEPTION` — The participant failed to publish to
    #   the stage due to an internal server error.
    # - `INVALID_AUDIO_CODEC` — The participant is using an invalid audio
    #   codec. For details, see [Stream
    #   Ingest](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/rt-stream-ingest.html).
    # - `INVALID_INPUT` — The participant is using an invalid input
    #   stream.
    # - `INVALID_PROTOCOL` — The participant's IngestConfiguration
    #   resource is configured for RTMPS but they tried streaming with RTMP.
    #   For details, see [IVS RTMP
    #   Publishing](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/rt-rtmp-publishing.html).
    # - `INVALID_STREAM_KEY` — The participant is using an invalid stream
    #   key. For details, see [IVS RTMP
    #   Publishing](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/rt-rtmp-publishing.html).
    # - `INVALID_VIDEO_CODEC` — The participant is using an invalid video
    #   codec. For details, see [Stream
    #   Ingest](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/rt-stream-ingest.html).
    # - `PUBLISHER_NOT_FOUND` — The participant tried to subscribe to a
    #   publisher that doesn’t exist.
    # - `QUOTA_EXCEEDED` — The number of participants who want to
    #   publish/subscribe to a stage exceeds the quota. For details, see
    #   [Service
    #   Quotas](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/service-quotas.html).
    # - `RESOLUTION_EXCEEDED` — The participant exceeded the maximum
    #   supported resolution. For details, see [Service
    #   Quotas](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/service-quotas.html).
    # - `REUSE_OF_STREAM_KEY` — The participant tried to use a stream key
    #   that is associated with another active stage session.
    # - `STREAM_DURATION_EXCEEDED` — The participant exceeded the maximum
    #   allowed stream duration. For details, see [Service
    #   Quotas](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/service-quotas.html).
    member error_code : (AWS::IVSRealTime::EventErrorCode | ::String), "errorCode", converter: AWS::IVSRealTime::Converters::EventErrorCode

    # ARN of the stage where the participant is replicated. Applicable only
    # if the event name is `REPLICATION_STARTED` or `REPLICATION_STOPPED`.
    member destination_stage_arn : ::String, "destinationStageArn"

    # ID of the session within the destination stage. Applicable only if the
    # event name is `REPLICATION_STARTED` or `REPLICATION_STOPPED`.
    member destination_session_id : ::String, "destinationSessionId"

    # If true, this indicates the `participantId` is a replicated
    # participant. If this is a subscribe event, then this flag refers to
    # `remoteParticipantId`. Default: `false`.
    member replica : ::Bool, "replica", default: false

    # Source participant token for `TOKEN_EXCHANGED` event.
    member previous_token : AWS::IVSRealTime::ExchangedParticipantToken, "previousToken"

    # Participant token created during `TOKEN_EXCHANGED` event.
    member new_token : AWS::IVSRealTime::ExchangedParticipantToken, "newToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::EventErrorCode, EventErrorCode,
    {InsufficientCapabilities, "INSUFFICIENT_CAPABILITIES", ""},
    {QuotaExceeded, "QUOTA_EXCEEDED", ""},
    {PublisherNotFound, "PUBLISHER_NOT_FOUND", ""},
    {BitrateExceeded, "BITRATE_EXCEEDED", ""},
    {ResolutionExceeded, "RESOLUTION_EXCEEDED", ""},
    {StreamDurationExceeded, "STREAM_DURATION_EXCEEDED", ""},
    {InvalidAudioCodec, "INVALID_AUDIO_CODEC", ""},
    {InvalidVideoCodec, "INVALID_VIDEO_CODEC", ""},
    {InvalidProtocol, "INVALID_PROTOCOL", ""},
    {InvalidStreamKey, "INVALID_STREAM_KEY", ""},
    {ReuseOfStreamKey, "REUSE_OF_STREAM_KEY", ""},
    {BFramePresent, "B_FRAME_PRESENT", ""},
    {InvalidInput, "INVALID_INPUT", ""},
    {InternalServerException, "INTERNAL_SERVER_EXCEPTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::EventName, EventName,
    {Joined, "JOINED", ""},
    {Left, "LEFT", ""},
    {PublishStarted, "PUBLISH_STARTED", ""},
    {PublishStopped, "PUBLISH_STOPPED", ""},
    {SubscribeStarted, "SUBSCRIBE_STARTED", ""},
    {SubscribeStopped, "SUBSCRIBE_STOPPED", ""},
    {PublishError, "PUBLISH_ERROR", ""},
    {SubscribeError, "SUBSCRIBE_ERROR", ""},
    {JoinError, "JOIN_ERROR", ""},
    {ReplicationStarted, "REPLICATION_STARTED", ""},
    {ReplicationStopped, "REPLICATION_STOPPED", ""},
    {TokenExchanged, "TOKEN_EXCHANGED", ""},
  )

  # Object specifying an exchanged participant token in a stage, created
  # when an original participant token is updated.
  #
  # **Important**: Treat tokens as opaque; i.e., do not build functionality
  # based on token contents. The format of tokens could change in the
  # future.
  class ExchangedParticipantToken
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Set of capabilities that the user is allowed to perform in the stage.
    member capabilities : ::Array((AWS::IVSRealTime::ParticipantTokenCapability | ::String)), "capabilities", converter: ::JSON::ArrayConverter(AWS::IVSRealTime::Converters::ParticipantTokenCapability)

    # Application-provided attributes to encode into the token and attach to
    # a stage. Map keys and values can contain UTF-8 encoded text. The
    # maximum length of this field is 1 KB total. *This field is exposed to
    # all stage participants and should not be used for personally
    # identifying, confidential, or sensitive information.*
    member attributes : ::Hash(::String, ::String), "attributes"

    # Customer-assigned name to help identify the token; this can be used to
    # link a participant to a user in the customer’s own systems. This can
    # be any UTF-8 encoded text. *This field is exposed to all stage
    # participants and should not be used for personally identifying,
    # confidential, or sensitive information.*
    member user_id : ::String, "userId"

    # ISO 8601 timestamp (returned as a string) for when this token expires.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetCompositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the Composition resource.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetCompositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Composition that was returned.
    member composition : AWS::IVSRealTime::Composition, "composition"

    define_shape_methods
  end

  class GetEncoderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the EncoderConfiguration resource.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetEncoderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EncoderConfiguration that was returned.
    member encoder_configuration : AWS::IVSRealTime::EncoderConfiguration, "encoderConfiguration"

    define_shape_methods
  end

  class GetIngestConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the ingest for which the information is to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetIngestConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IngestConfiguration that was returned.
    member ingest_configuration : AWS::IVSRealTime::IngestConfiguration, "ingestConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ingest_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetParticipantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Stage ARN.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # ID of a session within the stage.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # Unique identifier for the participant. This is assigned by IVS and
    # returned by CreateParticipantToken.
    member participant_id : ::String, "participantId", required: true

    define_shape_methods
  end

  class GetParticipantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The participant that is returned.
    member participant : AWS::IVSRealTime::Participant, "participant"

    define_shape_methods
  end

  class GetPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the public key for which the information is to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetPublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The public key that is returned.
    member public_key : AWS::IVSRealTime::PublicKey, "publicKey"

    define_shape_methods
  end

  class GetStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage for which the information is to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stage that is returned.
    member stage : AWS::IVSRealTime::Stage, "stage"

    define_shape_methods
  end

  class GetStageSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage for which the information is to be retrieved.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # ID of a session within the stage.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  class GetStageSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stage session that is returned.
    member stage_session : AWS::IVSRealTime::StageSession, "stageSession"

    define_shape_methods
  end

  class GetStorageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the storage configuration to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetStorageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The StorageConfiguration that was returned.
    member storage_configuration : AWS::IVSRealTime::StorageConfiguration, "storageConfiguration"

    define_shape_methods
  end

  # Configuration information specific to Grid layout, for server-side
  # composition. See "Layouts" in [Server-Side
  # Composition](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/server-side-composition.html).
  class GridConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This attribute name identifies the featured slot. A participant with
    # this attribute set to `"true"` (as a string value) in
    # ParticipantTokenConfiguration is placed in the featured slot. Default:
    # `""` (no featured participant).
    member featured_participant_attribute : ::String, "featuredParticipantAttribute"

    # Determines whether to omit participants with stopped video in the
    # composition. Default: `false`.
    member omit_stopped_video : ::Bool, "omitStoppedVideo", default: false

    # Sets the non-featured participant display mode, to control the aspect
    # ratio of video tiles. `VIDEO` is 16:9, `SQUARE` is 1:1, and `PORTRAIT`
    # is 3:4. Default: `VIDEO`.
    member video_aspect_ratio : (AWS::IVSRealTime::VideoAspectRatio | ::String), "videoAspectRatio", converter: AWS::IVSRealTime::Converters::VideoAspectRatio

    # Defines how video content fits within the participant tile: `FILL`
    # (stretched), `COVER` (cropped), or `CONTAIN` (letterboxed). When not
    # set, `videoFillMode` defaults to `COVER` fill mode for participants in
    # the grid and to `CONTAIN` fill mode for featured participants.
    member video_fill_mode : (AWS::IVSRealTime::VideoFillMode | ::String), "videoFillMode", converter: AWS::IVSRealTime::Converters::VideoFillMode

    # Specifies the spacing between participant tiles in pixels. Default:
    # `2`.
    member grid_gap : ::Int32, "gridGap", default: 0

    # Attribute name in ParticipantTokenConfiguration identifying the
    # participant ordering key. Participants with
    # `participantOrderAttribute` set to `""` or not specified are ordered
    # based on their arrival time into the stage.
    member participant_order_attribute : ::String, "participantOrderAttribute"

    define_shape_methods
  end

  class ImportPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content of the public key to be imported.
    member public_key_material : ::String, "publicKeyMaterial", required: true

    # Name of the public key to be imported.
    member name : ::String, "name"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ImportPublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The public key that was imported.
    member public_key : AWS::IVSRealTime::PublicKey, "publicKey"

    define_shape_methods
  end

  # Object specifying an ingest configuration.
  class IngestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Ingest configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Type of ingest protocol that the user employs for broadcasting.
    member ingest_protocol : (AWS::IVSRealTime::IngestProtocol | ::String), "ingestProtocol", converter: AWS::IVSRealTime::Converters::IngestProtocol, required: true

    # **Required.**
    # Ingest-key value for the RTMP(S) protocol.
    member stream_key : ::String, "streamKey", required: true

    # **Required.**
    # ARN of the stage with which the IngestConfiguration is associated.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # ID of the participant within the stage.
    member participant_id : ::String, "participantId", required: true

    # **Required.**
    # State of the ingest configuration. It is `ACTIVE` if a publisher
    # currently is publishing to the stage associated with the ingest
    # configuration.
    member state : (AWS::IVSRealTime::IngestConfigurationState | ::String), "state", converter: AWS::IVSRealTime::Converters::IngestConfigurationState, required: true

    # Ingest name
    member name : ::String, "name"

    # Customer-assigned name to help identify the participant using the
    # IngestConfiguration; this can be used to link a participant to a user
    # in the customer’s own systems. This can be any UTF-8 encoded text.
    # *This field is exposed to all stage participants and should not be
    # used for personally identifying, confidential, or sensitive
    # information.*
    member user_id : ::String, "userId"

    # Indicates whether redundant ingest is enabled for the ingest
    # configuration.
    member redundant_ingest : ::Bool, "redundantIngest", default: false

    # A list of redundant ingest credentials, present only when
    # `redundantIngest` is set to `true`. See [Redundant
    # Ingest](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/rt-rtmp-publishing.html#redundant-ingest)
    # in *IVS RTMP Publishing* for details.
    member redundant_ingest_credentials : ::Array(AWS::IVSRealTime::RedundantIngestCredential), "redundantIngestCredentials"

    # Application-provided attributes to to store in the IngestConfiguration
    # and attach to a stage. Map keys and values can contain UTF-8 encoded
    # text. The maximum length of this field is 1 KB total. *This field is
    # exposed to all stage participants and should not be used for
    # personally identifying, confidential, or sensitive information.*
    member attributes : ::Hash(::String, ::String), "attributes"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", ingest_protocol="
      @ingest_protocol.inspect(io)
      io << ", stream_key="
      io << "[REDACTED]"
      io << ", stage_arn="
      @stage_arn.inspect(io)
      io << ", participant_id="
      @participant_id.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", redundant_ingest="
      @redundant_ingest.inspect(io)
      io << ", redundant_ingest_credentials="
      io << "[REDACTED]"
      io << ", attributes="
      @attributes.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::IngestConfigurationState, IngestConfigurationState,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Summary information about an IngestConfiguration.
  class IngestConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Ingest configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Type of ingest protocol that the user employs for broadcasting.
    member ingest_protocol : (AWS::IVSRealTime::IngestProtocol | ::String), "ingestProtocol", converter: AWS::IVSRealTime::Converters::IngestProtocol, required: true

    # **Required.**
    # ARN of the stage with which the IngestConfiguration is associated.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # ID of the participant within the stage.
    member participant_id : ::String, "participantId", required: true

    # **Required.**
    # State of the ingest configuration. It is `ACTIVE` if a publisher
    # currently is publishing to the stage associated with the ingest
    # configuration.
    member state : (AWS::IVSRealTime::IngestConfigurationState | ::String), "state", converter: AWS::IVSRealTime::Converters::IngestConfigurationState, required: true

    # Ingest name.
    member name : ::String, "name"

    # Customer-assigned name to help identify the participant using the
    # IngestConfiguration; this can be used to link a participant to a user
    # in the customer’s own systems. This can be any UTF-8 encoded text.
    # *This field is exposed to all stage participants and should not be
    # used for personally identifying, confidential, or sensitive
    # information.*
    member user_id : ::String, "userId"

    # Indicates whether redundant ingest is enabled for the ingest
    # configuration.
    member redundant_ingest : ::Bool, "redundantIngest", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::IngestProtocol, IngestProtocol,
    {Rtmp, "RTMP", ""},
    {Rtmps, "RTMPS", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # Unexpected error during processing of request.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # Unexpected error during processing of request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  # Configuration information of supported layouts for server-side
  # composition.
  class LayoutConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration related to grid layout. Default: Grid layout.
    member grid : AWS::IVSRealTime::GridConfiguration, "grid"

    # Configuration related to PiP layout.
    member pip : AWS::IVSRealTime::PipConfiguration, "pip"

    define_shape_methods
  end

  class ListCompositionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the Composition list to match the specified Stage ARN.
    member filter_by_stage_arn : ::String, "filterByStageArn"

    # Filters the Composition list to match the specified
    # EncoderConfiguration attached to at least one of its output.
    member filter_by_encoder_configuration_arn : ::String, "filterByEncoderConfigurationArn"

    # The first Composition to retrieve. This is used for pagination; see
    # the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCompositionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching Compositions (summary information only).
    member compositions : ::Array(AWS::IVSRealTime::CompositionSummary), "compositions", required: true

    # If there are more compositions than `maxResults`, use `nextToken` in
    # the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEncoderConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first encoder configuration to retrieve. This is used for
    # pagination; see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEncoderConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching EncoderConfigurations (summary information only).
    member encoder_configurations : ::Array(AWS::IVSRealTime::EncoderConfigurationSummary), "encoderConfigurations", required: true

    # If there are more encoder configurations than `maxResults`, use
    # `nextToken` in the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIngestConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the response list to match the specified stage ARN. Only one
    # filter (by stage ARN or by state) can be used at a time.
    member filter_by_stage_arn : ::String, "filterByStageArn"

    # Filters the response list to match the specified state. Only one
    # filter (by stage ARN or by state) can be used at a time.
    member filter_by_state : (AWS::IVSRealTime::IngestConfigurationState | ::String), "filterByState", converter: AWS::IVSRealTime::Converters::IngestConfigurationState

    # The first IngestConfiguration to retrieve. This is used for
    # pagination; see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListIngestConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching ingest configurations (summary information only).
    member ingest_configurations : ::Array(AWS::IVSRealTime::IngestConfigurationSummary), "ingestConfigurations", required: true

    # If there are more IngestConfigurations than `maxResults`, use
    # `nextToken` in the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListParticipantEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Stage ARN.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # ID of a session within the stage.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # Unique identifier for this participant. This is assigned by IVS and
    # returned by CreateParticipantToken.
    member participant_id : ::String, "participantId", required: true

    # The first participant event to retrieve. This is used for pagination;
    # see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListParticipantEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching events.
    member events : ::Array(AWS::IVSRealTime::Event), "events", required: true

    # If there are more events than `maxResults`, use `nextToken` in the
    # request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListParticipantReplicasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage where the participant is publishing.
    member source_stage_arn : ::String, "sourceStageArn", required: true

    # **Required.**
    # Participant ID of the publisher that has been replicated. This is
    # assigned by IVS and returned by CreateParticipantToken or the `jti`
    # (JWT ID) used to [create a self signed
    # token](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/getting-started-distribute-tokens.html#getting-started-distribute-tokens-self-signed).
    member participant_id : ::String, "participantId", required: true

    # The first participant to retrieve. This is used for pagination; see
    # the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListParticipantReplicasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of all participant replicas.
    member replicas : ::Array(AWS::IVSRealTime::ParticipantReplica), "replicas", required: true

    # If there are more participants than `maxResults`, use `nextToken` in
    # the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListParticipantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Stage ARN.
    member stage_arn : ::String, "stageArn", required: true

    # **Required.**
    # ID of the session within the stage.
    member session_id : ::String, "sessionId", required: true

    # Filters the response list to match the specified user ID. Only one of
    # `filterByUserId`, `filterByPublished`, `filterByState`, or
    # `filterByRecordingState` can be provided per request. A `userId` is a
    # customer-assigned name to help identify the token; this can be used to
    # link a participant to a user in the customer’s own systems.
    member filter_by_user_id : ::String, "filterByUserId"

    # Filters the response list to only show participants who published
    # during the stage session. Only one of `filterByUserId`,
    # `filterByPublished`, `filterByState`, or `filterByRecordingState` can
    # be provided per request.
    member filter_by_published : ::Bool, "filterByPublished"

    # Filters the response list to only show participants in the specified
    # state. Only one of `filterByUserId`, `filterByPublished`,
    # `filterByState`, or `filterByRecordingState` can be provided per
    # request.
    member filter_by_state : (AWS::IVSRealTime::ParticipantState | ::String), "filterByState", converter: AWS::IVSRealTime::Converters::ParticipantState

    # The first participant to retrieve. This is used for pagination; see
    # the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    # Filters the response list to only show participants with the specified
    # recording state. Only one of `filterByUserId`, `filterByPublished`,
    # `filterByState`, or `filterByRecordingState` can be provided per
    # request.
    member filter_by_recording_state : (AWS::IVSRealTime::ParticipantRecordingFilterByRecordingState | ::String), "filterByRecordingState", converter: AWS::IVSRealTime::Converters::ParticipantRecordingFilterByRecordingState

    define_shape_methods
  end

  class ListParticipantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching participants (summary information only).
    member participants : ::Array(AWS::IVSRealTime::ParticipantSummary), "participants", required: true

    # If there are more participants than `maxResults`, use `nextToken` in
    # the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPublicKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first public key to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPublicKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching public keys (summary information only).
    member public_keys : ::Array(AWS::IVSRealTime::PublicKeySummary), "publicKeys", required: true

    # If there are more public keys than `maxResults`, use `nextToken` in
    # the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStageSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Stage ARN.
    member stage_arn : ::String, "stageArn", required: true

    # The first stage session to retrieve. This is used for pagination; see
    # the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStageSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of matching stage sessions.
    member stage_sessions : ::Array(AWS::IVSRealTime::StageSessionSummary), "stageSessions", required: true

    # If there are more stage sessions than `maxResults`, use `nextToken` in
    # the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first stage to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching stages (summary information only).
    member stages : ::Array(AWS::IVSRealTime::StageSummary), "stages", required: true

    # If there are more stages than `maxResults`, use `nextToken` in the
    # request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStorageConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first storage configuration to retrieve. This is used for
    # pagination; see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of storage configurations to return. Default: your
    # service quota or 100, whichever is smaller.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStorageConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching storage configurations.
    member storage_configurations : ::Array(AWS::IVSRealTime::StorageConfigurationSummary), "storageConfigurations", required: true

    # If there are more storage configurations than `maxResults`, use
    # `nextToken` in the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be retrieved. The ARN must be URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Object describing a participant that has joined a stage.
  class Participant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for this participant, assigned by IVS.
    member participant_id : ::String, "participantId"

    # Customer-assigned name to help identify the token; this can be used to
    # link a participant to a user in the customer’s own systems. This can
    # be any UTF-8 encoded text. *This field is exposed to all stage
    # participants and should not be used for personally identifying,
    # confidential, or sensitive information*.
    member user_id : ::String, "userId"

    # Whether the participant is connected to or disconnected from the
    # stage.
    member state : (AWS::IVSRealTime::ParticipantState | ::String), "state", converter: AWS::IVSRealTime::Converters::ParticipantState

    # ISO 8601 timestamp (returned as a string) when the participant first
    # joined the stage session.
    member first_join_time : ::Time, "firstJoinTime", converter: AWS::JSON::DateTimeStringConverter

    # Application-provided attributes to encode into the token and attach to
    # a stage. Map keys and values can contain UTF-8 encoded text. The
    # maximum length of this field is 1 KB total. *This field is exposed to
    # all stage participants and should not be used for personally
    # identifying, confidential, or sensitive information*.
    member attributes : ::Hash(::String, ::String), "attributes"

    # Whether the participant ever published to the stage session.
    member published : ::Bool, "published", default: false

    # The participant’s Internet Service Provider.
    member isp_name : ::String, "ispName"

    # The participant’s operating system.
    member os_name : ::String, "osName"

    # The participant’s operating system version.
    member os_version : ::String, "osVersion"

    # The participant’s browser.
    member browser_name : ::String, "browserName"

    # The participant’s browser version.
    member browser_version : ::String, "browserVersion"

    # The participant’s SDK version.
    member sdk_version : ::String, "sdkVersion"

    # Name of the S3 bucket to where the participant is being recorded, if
    # individual participant recording is enabled, or `""` (empty string),
    # if recording is not enabled.
    member recording_s3_bucket_name : ::String, "recordingS3BucketName"

    # S3 prefix of the S3 bucket where the participant is being recorded, if
    # individual participant recording is enabled, or `""` (empty string),
    # if recording is not enabled. If individual participant recording merge
    # is enabled, and if a stage publisher disconnects from a stage and then
    # reconnects, IVS tries to record to the same S3 prefix as the previous
    # session. See [Merge Fragmented Individual Participant
    # Recordings](/ivs/latest/RealTimeUserGuide/rt-individual-participant-recording.html#ind-part-rec-merge-frag).
    member recording_s3_prefix : ::String, "recordingS3Prefix"

    # The participant’s recording state.
    member recording_state : (AWS::IVSRealTime::ParticipantRecordingState | ::String), "recordingState", converter: AWS::IVSRealTime::Converters::ParticipantRecordingState

    # Type of ingest protocol that the participant employs for broadcasting.
    member protocol : (AWS::IVSRealTime::ParticipantProtocol | ::String), "protocol", converter: AWS::IVSRealTime::Converters::ParticipantProtocol

    # Indicates if the participant has been replicated to another stage or
    # is a replica from another stage. Default: `NONE`.
    member replication_type : (AWS::IVSRealTime::ReplicationType | ::String), "replicationType", converter: AWS::IVSRealTime::Converters::ReplicationType

    # The participant's replication state.
    member replication_state : (AWS::IVSRealTime::ReplicationState | ::String), "replicationState", converter: AWS::IVSRealTime::Converters::ReplicationState

    # Source stage ARN from which this participant is replicated, if
    # `replicationType` is `REPLICA`.
    member source_stage_arn : ::String, "sourceStageArn"

    # ID of the session within the source stage, if `replicationType` is
    # `REPLICA`.
    member source_session_id : ::String, "sourceSessionId"

    # Indicates whether redundant ingest is enabled for the participant.
    member redundant_ingest : ::Bool, "redundantIngest", default: false

    # The participant’s ingest configuration.
    member ingest_configuration_arn : ::String, "ingestConfigurationArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ParticipantProtocol, ParticipantProtocol,
    {Unknown, "UNKNOWN", ""},
    {Whip, "WHIP", ""},
    {Rtmp, "RTMP", ""},
    {Rtmps, "RTMPS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ParticipantRecordingFilterByRecordingState, ParticipantRecordingFilterByRecordingState,
    {Starting, "STARTING", ""},
    {Active, "ACTIVE", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
  )

  # An object representing a configuration of participant HLS recordings for
  # individual participant recording.
  class ParticipantRecordingHlsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines the target duration for recorded segments generated when
    # recording a stage participant. Segments may have durations longer than
    # the specified value when needed to ensure each segment begins with a
    # keyframe. Default: 6.
    member target_segment_duration_seconds : ::Int32, "targetSegmentDurationSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ParticipantRecordingMediaType, ParticipantRecordingMediaType,
    {AudioVideo, "AUDIO_VIDEO", ""},
    {AudioOnly, "AUDIO_ONLY", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ParticipantRecordingState, ParticipantRecordingState,
    {Starting, "STARTING", ""},
    {Active, "ACTIVE", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about the replicated destination stage for a participant.
  class ParticipantReplica
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the stage from which this participant is replicated.
    member source_stage_arn : ::String, "sourceStageArn", required: true

    # **Required.**
    # Participant ID of the publisher that will be replicated. This is
    # assigned by IVS and returned by CreateParticipantToken or the `jti`
    # (JWT ID) used to [create a self signed
    # token](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/getting-started-distribute-tokens.html#getting-started-distribute-tokens-self-signed).
    member participant_id : ::String, "participantId", required: true

    # **Required.**
    # ID of the session within the source stage.
    member source_session_id : ::String, "sourceSessionId", required: true

    # **Required.**
    # ARN of the stage where the participant is replicated.
    member destination_stage_arn : ::String, "destinationStageArn", required: true

    # **Required.**
    # ID of the session within the destination stage.
    member destination_session_id : ::String, "destinationSessionId", required: true

    # **Required.**
    # Replica’s current replication state.
    member replication_state : (AWS::IVSRealTime::ReplicationState | ::String), "replicationState", converter: AWS::IVSRealTime::Converters::ReplicationState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ParticipantState, ParticipantState,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
  )

  # Summary object describing a participant that has joined a stage.
  class ParticipantSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for this participant, assigned by IVS.
    member participant_id : ::String, "participantId"

    # Customer-assigned name to help identify the token; this can be used to
    # link a participant to a user in the customer’s own systems. This can
    # be any UTF-8 encoded text. *This field is exposed to all stage
    # participants and should not be used for personally identifying,
    # confidential, or sensitive information*.
    member user_id : ::String, "userId"

    # Whether the participant is connected to or disconnected from the
    # stage.
    member state : (AWS::IVSRealTime::ParticipantState | ::String), "state", converter: AWS::IVSRealTime::Converters::ParticipantState

    # ISO 8601 timestamp (returned as a string) when the participant first
    # joined the stage session.
    member first_join_time : ::Time, "firstJoinTime", converter: AWS::JSON::DateTimeStringConverter

    # Whether the participant ever published to the stage session.
    member published : ::Bool, "published", default: false

    # The participant’s recording state.
    member recording_state : (AWS::IVSRealTime::ParticipantRecordingState | ::String), "recordingState", converter: AWS::IVSRealTime::Converters::ParticipantRecordingState

    # Indicates if the participant has been replicated to another stage or
    # is a replica from another stage. Default: `NONE`.
    member replication_type : (AWS::IVSRealTime::ReplicationType | ::String), "replicationType", converter: AWS::IVSRealTime::Converters::ReplicationType

    # The participant's replication state.
    member replication_state : (AWS::IVSRealTime::ReplicationState | ::String), "replicationState", converter: AWS::IVSRealTime::Converters::ReplicationState

    # Source stage ARN from which this participant is replicated, if
    # `replicationType` is `REPLICA`.
    member source_stage_arn : ::String, "sourceStageArn"

    # ID of the session within the source stage, if `replicationType` is
    # `REPLICA`.
    member source_session_id : ::String, "sourceSessionId"

    # Indicates whether redundant ingest is enabled for the participant.
    member redundant_ingest : ::Bool, "redundantIngest", default: false

    # The participant’s ingest configuration.
    member ingest_configuration_arn : ::String, "ingestConfigurationArn"

    define_shape_methods
  end

  # An object representing a configuration of thumbnails for recorded video
  # from an individual participant.
  class ParticipantThumbnailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The targeted thumbnail-generation interval in seconds. This is
    # configurable only if `recordingMode` is `INTERVAL`. Default: 60.
    member target_interval_seconds : ::Int32, "targetIntervalSeconds"

    # Indicates the format in which thumbnails are recorded. `SEQUENTIAL`
    # records all generated thumbnails in a serial manner, to the
    # media/thumbnails/high directory. `LATEST` saves the latest thumbnail
    # in media/latest_thumbnail/high/thumb.jpg and overwrites it at the
    # interval specified by `targetIntervalSeconds`. You can enable both
    # `SEQUENTIAL` and `LATEST`. Default: `SEQUENTIAL`.
    member storage : ::Array((AWS::IVSRealTime::ThumbnailStorageType | ::String)), "storage", converter: ::JSON::ArrayConverter(AWS::IVSRealTime::Converters::ThumbnailStorageType)

    # Thumbnail recording mode. Default: `DISABLED`.
    member recording_mode : (AWS::IVSRealTime::ThumbnailRecordingMode | ::String), "recordingMode", converter: AWS::IVSRealTime::Converters::ThumbnailRecordingMode

    define_shape_methods
  end

  # Object specifying a participant token in a stage.
  #
  # **Important**: Treat tokens as opaque; i.e., do not build functionality
  # based on token contents. The format of tokens could change in the
  # future.
  class ParticipantToken
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for this participant token, assigned by IVS.
    member participant_id : ::String, "participantId"

    # The issued client token, encrypted.
    member token : ::String, "token"

    # Customer-assigned name to help identify the token; this can be used to
    # link a participant to a user in the customer’s own systems. This can
    # be any UTF-8 encoded text. *This field is exposed to all stage
    # participants and should not be used for personally identifying,
    # confidential, or sensitive information.*
    member user_id : ::String, "userId"

    # Application-provided attributes to encode into the token and attach to
    # a stage. Map keys and values can contain UTF-8 encoded text. The
    # maximum length of this field is 1 KB total. *This field is exposed to
    # all stage participants and should not be used for personally
    # identifying, confidential, or sensitive information.*
    member attributes : ::Hash(::String, ::String), "attributes"

    # Duration (in minutes), after which the participant token expires.
    # Default: 720 (12 hours).
    member duration : ::Int32, "duration"

    # Set of capabilities that the user is allowed to perform in the stage.
    member capabilities : ::Array((AWS::IVSRealTime::ParticipantTokenCapability | ::String)), "capabilities", converter: ::JSON::ArrayConverter(AWS::IVSRealTime::Converters::ParticipantTokenCapability)

    # ISO 8601 timestamp (returned as a string) for when this token expires.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " participant_id="
      @participant_id.inspect(io)
      io << ", token="
      io << "[REDACTED]"
      io << ", user_id="
      @user_id.inspect(io)
      io << ", attributes="
      @attributes.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ParticipantTokenCapability, ParticipantTokenCapability,
    {Publish, "PUBLISH", ""},
    {Subscribe, "SUBSCRIBE", ""},
  )

  # Object specifying a participant token configuration in a stage.
  class ParticipantTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Duration (in minutes), after which the corresponding participant token
    # expires. Default: 720 (12 hours).
    member duration : ::Int32, "duration"

    # Customer-assigned name to help identify the token; this can be used to
    # link a participant to a user in the customer’s own systems. This can
    # be any UTF-8 encoded text. *This field is exposed to all stage
    # participants and should not be used for personally identifying,
    # confidential, or sensitive information.*
    member user_id : ::String, "userId"

    # Application-provided attributes to encode into the corresponding
    # participant token and attach to a stage. Map keys and values can
    # contain UTF-8 encoded text. The maximum length of this field is 1 KB
    # total. *This field is exposed to all stage participants and should not
    # be used for personally identifying, confidential, or sensitive
    # information.*
    member attributes : ::Hash(::String, ::String), "attributes"

    # Set of capabilities that the user is allowed to perform in the stage.
    member capabilities : ::Array((AWS::IVSRealTime::ParticipantTokenCapability | ::String)), "capabilities", converter: ::JSON::ArrayConverter(AWS::IVSRealTime::Converters::ParticipantTokenCapability)

    define_shape_methods
  end

  struct PendingVerificationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # Your account is pending verification.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # Your account is pending verification.
  class PendingVerification < ServiceError
    json_error PendingVerificationPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::PipBehavior, PipBehavior,
    {Static, "STATIC", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  # Configuration information specific to Picture-in-Picture (PiP) layout,
  # for [server-side
  # composition](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/server-side-composition.html).
  class PipConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This attribute name identifies the featured slot. A participant with
    # this attribute set to `"true"` (as a string value) in
    # ParticipantTokenConfiguration is placed in the featured slot. Default:
    # `""` (no featured participant).
    member featured_participant_attribute : ::String, "featuredParticipantAttribute"

    # Determines whether to omit participants with stopped video in the
    # composition. Default: `false`.
    member omit_stopped_video : ::Bool, "omitStoppedVideo", default: false

    # Defines how video content fits within the participant tile: `FILL`
    # (stretched), `COVER` (cropped), or `CONTAIN` (letterboxed). Default:
    # `COVER`.
    member video_fill_mode : (AWS::IVSRealTime::VideoFillMode | ::String), "videoFillMode", converter: AWS::IVSRealTime::Converters::VideoFillMode

    # Specifies the spacing between participant tiles in pixels. Default:
    # `0`.
    member grid_gap : ::Int32, "gridGap", default: 0

    # Specifies the participant for the PiP window. A participant with this
    # attribute set to `"true"` (as a string value) in
    # ParticipantTokenConfiguration is placed in the PiP slot. Default: `""`
    # (no PiP participant).
    member pip_participant_attribute : ::String, "pipParticipantAttribute"

    # Defines PiP behavior when all participants have left: `STATIC`
    # (maintains original position/size) or `DYNAMIC` (expands to full
    # composition). Default: `STATIC`.
    member pip_behavior : (AWS::IVSRealTime::PipBehavior | ::String), "pipBehavior", converter: AWS::IVSRealTime::Converters::PipBehavior

    # Sets the PiP window’s offset position in pixels from the closest
    # edges determined by `PipPosition`. Default: `0`.
    member pip_offset : ::Int32, "pipOffset", default: 0

    # Determines the corner position of the PiP window. Default:
    # `BOTTOM_RIGHT`.
    member pip_position : (AWS::IVSRealTime::PipPosition | ::String), "pipPosition", converter: AWS::IVSRealTime::Converters::PipPosition

    # Specifies the width of the PiP window in pixels. When this is not set
    # explicitly, `pipWidth`’s value will be based on the size of the
    # composition and the aspect ratio of the participant’s video.
    member pip_width : ::Int32, "pipWidth"

    # Specifies the height of the PiP window in pixels. When this is not set
    # explicitly, `pipHeight`’s value will be based on the size of the
    # composition and the aspect ratio of the participant’s video.
    member pip_height : ::Int32, "pipHeight"

    # Attribute name in ParticipantTokenConfiguration identifying the
    # participant ordering key. Participants with
    # `participantOrderAttribute` set to `""` or not specified are ordered
    # based on their arrival time into the stage.
    member participant_order_attribute : ::String, "participantOrderAttribute"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::PipPosition, PipPosition,
    {TopLeft, "TOP_LEFT", ""},
    {TopRight, "TOP_RIGHT", ""},
    {BottomLeft, "BOTTOM_LEFT", ""},
    {BottomRight, "BOTTOM_RIGHT", ""},
  )

  # Object specifying a public key used to sign stage participant tokens.
  class PublicKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Public key ARN.
    member arn : ::String, "arn"

    # Public key name.
    member name : ::String, "name"

    # Public key material.
    member public_key_material : ::String, "publicKeyMaterial"

    # The public key fingerprint, a short string used to identify or verify
    # the full public key.
    member fingerprint : ::String, "fingerprint"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about a public key.
  class PublicKeySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Public key ARN.
    member arn : ::String, "arn"

    # Public key name.
    member name : ::String, "name"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # An object representing a configuration to record a stage stream.
  class RecordingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An HLS configuration object to return information about how the
    # recording will be configured.
    member hls_configuration : AWS::IVSRealTime::CompositionRecordingHlsConfiguration, "hlsConfiguration"

    # The recording format for storing a recording in Amazon S3.
    member format : (AWS::IVSRealTime::RecordingConfigurationFormat | ::String), "format", converter: AWS::IVSRealTime::Converters::RecordingConfigurationFormat

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::RecordingConfigurationFormat, RecordingConfigurationFormat,
    {Hls, "HLS", ""},
  )

  # An object representing a redundant ingest credential.
  class RedundantIngestCredential
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the participant within the stage.
    member participant_id : ::String, "participantId"

    # Ingest-key value.
    member stream_key : ::String, "streamKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " participant_id="
      @participant_id.inspect(io)
      io << ", stream_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ReplicationState, ReplicationState,
    {Active, "ACTIVE", ""},
    {Stopped, "STOPPED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ReplicationType, ReplicationType,
    {Source, "SOURCE", ""},
    {Replica, "REPLICA", ""},
    {None, "NONE", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # Request references a resource which does not exist.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # Request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  class RevokeConnectionTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connection token to revoke.
    member token_id : ::String, "tokenId", required: true

    define_shape_methods
  end

  class RevokeConnectionTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A complex type that describes an S3 location where recorded videos will
  # be stored.
  class S3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the StorageConfiguration where recorded videos will be stored.
    member storage_configuration_arn : ::String, "storageConfigurationArn", required: true

    # **Required.**
    # ARNs of the EncoderConfiguration resource. The encoder configuration
    # and stage resources must be in the same AWS account and region.
    member encoder_configuration_arns : ::Array(::String), "encoderConfigurationArns", required: true

    # Array of maps, each of the form `string:string (key:value)`. This is
    # an optional customer specification, currently used only to specify the
    # recording format for storing a recording in Amazon S3.
    member recording_configuration : AWS::IVSRealTime::RecordingConfiguration, "recordingConfiguration"

    # A complex type that allows you to enable/disable the recording of
    # thumbnails for a Composition and modify the interval at which
    # thumbnails are generated for the live session.
    member thumbnail_configurations : ::Array(AWS::IVSRealTime::CompositionThumbnailConfiguration), "thumbnailConfigurations"

    define_shape_methods
  end

  # Complex data type that defines S3Detail objects.
  class S3Detail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 bucket prefix under which the recording is stored.
    member recording_prefix : ::String, "recordingPrefix", required: true

    define_shape_methods
  end

  # A complex type that describes an S3 location where recorded videos will
  # be stored.
  class S3StorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Location (S3 bucket name) where recorded videos will be stored. Note
    # that the StorageConfiguration and S3 bucket must be in the same region
    # as the Composition.
    member bucket_name : ::String, "bucketName", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # Request would cause a service quota to be exceeded.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  # Object specifying a stage.
  class Stage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stage ARN.
    member arn : ::String, "arn", required: true

    # Stage name.
    member name : ::String, "name"

    # ID of the active session within the stage.
    member active_session_id : ::String, "activeSessionId"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # Configuration object for individual participant recording, attached to
    # the stage.
    member auto_participant_recording_configuration : AWS::IVSRealTime::AutoParticipantRecordingConfiguration, "autoParticipantRecordingConfiguration"

    # Summary information about various endpoints for a stage.
    member endpoints : AWS::IVSRealTime::StageEndpoints, "endpoints"

    define_shape_methods
  end

  # Summary information about various endpoints for a stage. We recommend
  # that you cache these values at stage creation; the values can be cached
  # for up to 14 days.
  class StageEndpoints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Events endpoint.
    member events : ::String, "events"

    # The endpoint to be used for IVS real-time streaming using the WHIP
    # protocol.
    member whip : ::String, "whip"

    # The endpoint to be used for IVS real-time streaming using the RTMP
    # protocol.
    member rtmp : ::String, "rtmp"

    # The endpoint to be used for IVS real-time streaming using the RTMPS
    # protocol.
    member rtmps : ::String, "rtmps"

    define_shape_methods
  end

  # A stage session begins when the first participant joins a stage and ends
  # after the last participant leaves the stage. A stage session helps with
  # debugging stages by grouping events and participants into shorter
  # periods of time (i.e., a session), which is helpful when stages are used
  # over long periods of time.
  class StageSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the session within the stage.
    member session_id : ::String, "sessionId"

    # ISO 8601 timestamp (returned as a string) when this stage session
    # began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # ISO 8601 timestamp (returned as a string) when the stage session
    # ended. This is null if the stage is active.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Summary information about a stage session.
  class StageSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the session within the stage.
    member session_id : ::String, "sessionId"

    # ISO 8601 timestamp (returned as a string) when this stage session
    # began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # ISO 8601 timestamp (returned as a string) when the stage session
    # ended. This is null if the stage is active.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Summary information about a stage.
  class StageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stage ARN.
    member arn : ::String, "arn", required: true

    # Stage name.
    member name : ::String, "name"

    # ID of the active session within the stage.
    member active_session_id : ::String, "activeSessionId"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartCompositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage to be used for compositing.
    member stage_arn : ::String, "stageArn", required: true

    # Idempotency token.
    member idempotency_token : ::String, "idempotencyToken"

    # Layout object to configure composition parameters.
    member layout : AWS::IVSRealTime::LayoutConfiguration, "layout"

    # **Required.**
    # Array of destination configuration.
    member destinations : ::Array(AWS::IVSRealTime::DestinationConfiguration), "destinations", required: true

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCompositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Composition that was created.
    member composition : AWS::IVSRealTime::Composition, "composition"

    define_shape_methods
  end

  class StartParticipantReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage where the participant is publishing.
    member source_stage_arn : ::String, "sourceStageArn", required: true

    # **Required.**
    # ARN of the stage to which the participant will be replicated.
    member destination_stage_arn : ::String, "destinationStageArn", required: true

    # **Required.**
    # Participant ID of the publisher that will be replicated. This is
    # assigned by IVS and returned by CreateParticipantToken or the `jti`
    # (JWT ID) used to [create a self signed
    # token](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/getting-started-distribute-tokens.html#getting-started-distribute-tokens-self-signed).
    member participant_id : ::String, "participantId", required: true

    # If the participant disconnects and then reconnects within the
    # specified interval, replication will continue to be `ACTIVE`. Default:
    # 0.
    member reconnect_window_seconds : ::Int32, "reconnectWindowSeconds"

    # Application-provided attributes to set on the replicated participant
    # in the destination stage. Map keys and values can contain UTF-8
    # encoded text. The maximum length of this field is 1 KB total. *This
    # field is exposed to all stage participants and should not be used for
    # personally identifying, confidential, or sensitive information.*
    #
    # These attributes are merged with any attributes set for this
    # participant when creating the token. If there is overlap in keys, the
    # values in these attributes are replaced.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  class StartParticipantReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # See
    # [Access-Control-Allow-Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Allow-Origin)
    # in the MDN Web Docs.
    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    # See
    # [Access-Control-Expose-Headers](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Expose-Headers)
    # in the MDN Web Docs.
    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    # See
    # [Cache-Control](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Cache-Control)
    # in the MDN Web Docs.
    member cache_control : ::String, "cacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # See
    # [Content-Security-Policy](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Content-Security-Policy)
    # in the MDN Web Docs.
    member content_security_policy : ::String, "contentSecurityPolicy", ignore_serialize: true, http: {location: :header, wire: "Content-Security-Policy"}

    # See
    # [Strict-Transport-Security](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Strict-Transport-Security)
    # in the MDN Web Docs.
    member strict_transport_security : ::String, "strictTransportSecurity", ignore_serialize: true, http: {location: :header, wire: "Strict-Transport-Security"}

    # See
    # [X-Content-Type-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Content-Type-Options)
    # in the MDN Web Docs.
    member x_content_type_options : ::String, "xContentTypeOptions", ignore_serialize: true, http: {location: :header, wire: "X-Content-Type-Options"}

    # See
    # [X-Frame-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Frame-Options)
    # in the MDN Web Docs.
    member x_frame_options : ::String, "xFrameOptions", ignore_serialize: true, http: {location: :header, wire: "X-Frame-Options"}

    define_shape_methods
  end

  class StopCompositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the Composition.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class StopCompositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopParticipantReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage where the participant is publishing.
    member source_stage_arn : ::String, "sourceStageArn", required: true

    # **Required.**
    # ARN of the stage where the participant has been replicated.
    member destination_stage_arn : ::String, "destinationStageArn", required: true

    # **Required.**
    # Participant ID of the publisher that has been replicated. This is
    # assigned by IVS and returned by CreateParticipantToken or the `jti`
    # (JWT ID) used to [create a self signed
    # token](https://docs.aws.amazon.com/ivs/latest/RealTimeUserGuide/getting-started-distribute-tokens.html#getting-started-distribute-tokens-self-signed).
    member participant_id : ::String, "participantId", required: true

    define_shape_methods
  end

  class StopParticipantReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # See
    # [Access-Control-Allow-Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Allow-Origin)
    # in the MDN Web Docs.
    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    # See
    # [Access-Control-Expose-Headers](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Expose-Headers)
    # in the MDN Web Docs.
    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    # See
    # [Cache-Control](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Cache-Control)
    # in the MDN Web Docs.
    member cache_control : ::String, "cacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # See
    # [Content-Security-Policy](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Content-Security-Policy)
    # in the MDN Web Docs.
    member content_security_policy : ::String, "contentSecurityPolicy", ignore_serialize: true, http: {location: :header, wire: "Content-Security-Policy"}

    # See
    # [Strict-Transport-Security](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Strict-Transport-Security)
    # in the MDN Web Docs.
    member strict_transport_security : ::String, "strictTransportSecurity", ignore_serialize: true, http: {location: :header, wire: "Strict-Transport-Security"}

    # See
    # [X-Content-Type-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Content-Type-Options)
    # in the MDN Web Docs.
    member x_content_type_options : ::String, "xContentTypeOptions", ignore_serialize: true, http: {location: :header, wire: "X-Content-Type-Options"}

    # See
    # [X-Frame-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Frame-Options)
    # in the MDN Web Docs.
    member x_frame_options : ::String, "xFrameOptions", ignore_serialize: true, http: {location: :header, wire: "X-Frame-Options"}

    define_shape_methods
  end

  # A complex type that describes a location where recorded videos will be
  # stored.
  class StorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the storage configuration.
    member arn : ::String, "arn", required: true

    # Name of the storage configuration.
    member name : ::String, "name"

    # An S3 destination configuration where recorded videos will be stored.
    member s3 : AWS::IVSRealTime::S3StorageConfiguration, "s3"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about a storage configuration.
  class StorageConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the storage configuration.
    member arn : ::String, "arn", required: true

    # Name of the storage configuration.
    member name : ::String, "name"

    # An S3 destination configuration where recorded videos will be stored.
    member s3 : AWS::IVSRealTime::S3StorageConfiguration, "s3"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be tagged. The ARN must be URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tags to be added or updated. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ThumbnailRecordingMode, ThumbnailRecordingMode,
    {Interval, "INTERVAL", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::ThumbnailStorageType, ThumbnailStorageType,
    {Sequential, "SEQUENTIAL", ""},
    {Latest, "LATEST", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be untagged. The ARN must be URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tag keys (strings) for the tags to be removed. See [Best
    # practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging AWS Resources and Tag Editor* for details, including
    # restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no constraints on tags beyond what is
    # documented there.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIngestConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the IngestConfiguration, for which the related stage ARN needs
    # to be updated.
    member arn : ::String, "arn", required: true

    # Stage ARN that needs to be updated.
    member stage_arn : ::String, "stageArn"

    # Indicates whether redundant ingest is enabled for the ingest
    # configuration. Default: `false`.
    member redundant_ingest : ::Bool, "redundantIngest"

    define_shape_methods
  end

  class UpdateIngestConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # See
    # [Access-Control-Allow-Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Allow-Origin)
    # in the MDN Web Docs.
    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    # See
    # [Access-Control-Expose-Headers](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Access-Control-Expose-Headers)
    # in the MDN Web Docs.
    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore_serialize: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    # See
    # [Cache-Control](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Cache-Control)
    # in the MDN Web Docs.
    member cache_control : ::String, "cacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # See
    # [Content-Security-Policy](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Content-Security-Policy)
    # in the MDN Web Docs.
    member content_security_policy : ::String, "contentSecurityPolicy", ignore_serialize: true, http: {location: :header, wire: "Content-Security-Policy"}

    # See
    # [Strict-Transport-Security](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Strict-Transport-Security)
    # in the MDN Web Docs.
    member strict_transport_security : ::String, "strictTransportSecurity", ignore_serialize: true, http: {location: :header, wire: "Strict-Transport-Security"}

    # See
    # [X-Content-Type-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Content-Type-Options)
    # in the MDN Web Docs.
    member x_content_type_options : ::String, "xContentTypeOptions", ignore_serialize: true, http: {location: :header, wire: "X-Content-Type-Options"}

    # See
    # [X-Frame-Options](https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Frame-Options)
    # in the MDN Web Docs.
    member x_frame_options : ::String, "xFrameOptions", ignore_serialize: true, http: {location: :header, wire: "X-Frame-Options"}

    # The updated IngestConfiguration.
    member ingest_configuration : AWS::IVSRealTime::IngestConfiguration, "ingestConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_control_allow_origin="
      @access_control_allow_origin.inspect(io)
      io << ", access_control_expose_headers="
      @access_control_expose_headers.inspect(io)
      io << ", cache_control="
      @cache_control.inspect(io)
      io << ", content_security_policy="
      @content_security_policy.inspect(io)
      io << ", strict_transport_security="
      @strict_transport_security.inspect(io)
      io << ", x_content_type_options="
      @x_content_type_options.inspect(io)
      io << ", x_frame_options="
      @x_frame_options.inspect(io)
      io << ", ingest_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stage to be updated.
    member arn : ::String, "arn", required: true

    # Name of the stage to be updated.
    member name : ::String, "name"

    # Configuration object for individual participant recording, to attach
    # to the stage. Note that this cannot be updated while recording is
    # active.
    member auto_participant_recording_configuration : AWS::IVSRealTime::AutoParticipantRecordingConfiguration, "autoParticipantRecordingConfiguration"

    define_shape_methods
  end

  class UpdateStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated stage.
    member stage : AWS::IVSRealTime::Stage, "stage"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # The input fails to satisfy the constraints specified by an Amazon Web
    # Services service.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  # Settings for video.
  class Video
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Video-resolution width. This must be an even number. Note that the
    # maximum value is determined by `width` times `height`, such that the
    # maximum total pixels is 2073600 (1920x1080 or 1080x1920). Default:
    # 1280.
    member width : ::Int32, "width"

    # Video-resolution height. This must be an even number. Note that the
    # maximum value is determined by `width` times `height`, such that the
    # maximum total pixels is 2073600 (1920x1080 or 1080x1920). Default:
    # 720.
    member height : ::Int32, "height"

    # Video frame rate, in fps. Default: 30.
    member framerate : ::Float32, "framerate", converter: AWS::JSON::Float32Converter

    # Bitrate for generated output, in bps. Default: 2500000.
    member bitrate : ::Int32, "bitrate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::VideoAspectRatio, VideoAspectRatio,
    {Auto, "AUTO", ""},
    {Video, "VIDEO", ""},
    {Square, "SQUARE", ""},
    {Portrait, "PORTRAIT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVSRealTime::VideoFillMode, VideoFillMode,
    {Fill, "FILL", ""},
    {Cover, "COVER", ""},
    {Contain, "CONTAIN", ""},
  )
end
