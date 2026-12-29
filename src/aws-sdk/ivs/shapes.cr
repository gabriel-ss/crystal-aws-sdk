require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IVS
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

  # Object specifying a configuration for a server-side advertising
  # insertion (which can be triggered with the operation).
  class AdConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Ad configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # List of integration configurations with MediaTailor resources. The
    # first item in the list is the default playback configuration used for
    # the ad configuration. To select a different configuration per viewing
    # session, see [Generate and Sign IVS Playback
    # Tokens](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/private-channels-generate-tokens.html).
    member media_tailor_playback_configurations : ::Array(AWS::IVS::MediaTailorPlaybackConfiguration), "mediaTailorPlaybackConfigurations", required: true

    # Ad configuration name. Defaults to “”.
    member name : ::String, "name"

    # Configuration for the post-roll ad break to use for this ad
    # configuration.
    member post_roll_configuration : AWS::IVS::PostRollConfiguration, "postRollConfiguration"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about an ad configuration.
  class AdConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Ad configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # List of integration configurations with MediaTailor resources. The
    # first item in the list is the default playback configuration used for
    # the ad configuration. To select a different configuration per viewing
    # session, see [Generate and Sign IVS Playback
    # Tokens](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/private-channels-generate-tokens.html).
    member media_tailor_playback_configurations : ::Array(AWS::IVS::MediaTailorPlaybackConfiguration), "mediaTailorPlaybackConfigurations", required: true

    # Ad configuration name. Defaults to “”.
    member name : ::String, "name"

    # Configuration for the post-roll ad break to use for this ad
    # configuration.
    member post_roll_configuration : AWS::IVS::PostRollConfiguration, "postRollConfiguration"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Object specifying a stream’s audio configuration, as set up by the
  # broadcaster (usually in an encoder). This is part of the
  # IngestConfigurations object and the deprecated IngestConfiguration
  # object. It is used for monitoring stream health.
  class AudioConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Codec used for the audio encoding.
    member codec : ::String, "codec"

    # The expected ingest bitrate (bits per second). This is configured in
    # the encoder.
    member target_bitrate : ::Int64, "targetBitrate", default: 0_i64

    # Number of audio samples recorded per second.
    member sample_rate : ::Int64, "sampleRate", default: 0_i64

    # Number of audio channels.
    member channels : ::Int64, "channels", default: 0_i64

    # Name of the audio track (if the stream has an audio track). If
    # multitrack is not enabled, this is Track0 (the sole track).
    member track : ::String, "track"

    define_shape_methods
  end

  # Error related to a specific channel, specified by its ARN.
  class BatchError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of an IVS resource; e.g., channel.
    member arn : ::String, "arn"

    # Error code.
    member code : ::String, "code"

    # Error message, determined by the application.
    member message : ::String, "message"

    define_shape_methods
  end

  class BatchGetChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Array of ARNs, one per channel.
    member arns : ::Array(::String), "arns", required: true

    define_shape_methods
  end

  class BatchGetChannelResponse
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

    member channels : ::Array(AWS::IVS::Channel), "channels"

    # Each error object is related to a specific ARN in the request.
    member errors : ::Array(AWS::IVS::BatchError), "errors"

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
      io << ", channels="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  class BatchGetStreamKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Array of ARNs, one per stream key.
    member arns : ::Array(::String), "arns", required: true

    define_shape_methods
  end

  class BatchGetStreamKeyResponse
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

    member stream_keys : ::Array(AWS::IVS::StreamKey), "streamKeys"

    member errors : ::Array(AWS::IVS::BatchError), "errors"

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
      io << ", stream_keys="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # Error for a request in the batch for BatchStartViewerSessionRevocation.
  # Each error is related to a specific channel-ARN and viewer-ID pair.
  class BatchStartViewerSessionRevocationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Channel ARN.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # The ID of the viewer session to revoke.
    member viewer_id : ::String, "viewerId", required: true

    # Error code.
    member code : ::String, "code"

    # Error message, determined by the application.
    member message : ::String, "message"

    define_shape_methods
  end

  class BatchStartViewerSessionRevocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Array of viewer sessions, one per channel-ARN and viewer-ID pair.
    member viewer_sessions : ::Array(AWS::IVS::BatchStartViewerSessionRevocationViewerSession), "viewerSessions", required: true

    define_shape_methods
  end

  class BatchStartViewerSessionRevocationResponse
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

    # Each error object is related to a specific `channelArn` and `viewerId`
    # pair in the request.
    member errors : ::Array(AWS::IVS::BatchStartViewerSessionRevocationError), "errors"

    define_shape_methods
  end

  # A viewer session to revoke in the call to
  # BatchStartViewerSessionRevocation.
  class BatchStartViewerSessionRevocationViewerSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel associated with the viewer session to revoke.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # The ID of the viewer associated with the viewer session to revoke. Do
    # not use this field for personally identifying, confidential, or
    # sensitive information.
    member viewer_id : ::String, "viewerId", required: true

    # An optional filter on which versions of the viewer session to revoke.
    # All versions less than or equal to the specified version will be
    # revoked. Default: 0.
    member viewer_session_versions_less_than_or_equal_to : ::Int32, "viewerSessionVersionsLessThanOrEqualTo", default: 0

    define_shape_methods
  end

  # Object specifying a channel.
  class Channel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Channel ARN.
    member arn : ::String, "arn"

    # Channel name.
    member name : ::String, "name"

    # Channel latency mode. Use `NORMAL` to broadcast and deliver live video
    # up to Full HD. Use `LOW` for near-real-time interaction with viewers.
    # Default: `LOW`.
    member latency_mode : (AWS::IVS::ChannelLatencyMode | ::String), "latencyMode", converter: AWS::IVS::Converters::ChannelLatencyMode

    # Channel type, which determines the allowable resolution and bitrate.
    # *If you exceed the allowable input resolution or bitrate, the stream
    # probably will disconnect immediately.* Default: `STANDARD`. For
    # details, see [Channel
    # Types](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/channel-types.html).
    member type_ : (AWS::IVS::ChannelType | ::String), "type", converter: AWS::IVS::Converters::ChannelType

    # Recording-configuration ARN. A valid ARN value here both specifies the
    # ARN and enables recording. Default: "" (empty string, recording is
    # disabled).
    member recording_configuration_arn : ::String, "recordingConfigurationArn"

    # Channel ingest endpoint, part of the definition of an ingest server,
    # used when you set up streaming software.
    member ingest_endpoint : ::String, "ingestEndpoint"

    # Channel playback URL.
    member playback_url : ::String, "playbackUrl"

    # Whether the channel is private (enabled for playback authorization).
    # Default: `false`.
    member authorized : ::Bool, "authorized", default: false

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # Whether the channel allows insecure RTMP ingest. Default: `false`.
    member insecure_ingest : ::Bool, "insecureIngest", default: false

    # Optional transcode preset for the channel. This is selectable only for
    # `ADVANCED_HD` and `ADVANCED_SD` channel types. For those channel
    # types, the default `preset` is `HIGHER_BANDWIDTH_DELIVERY`. For other
    # channel types (`BASIC` and `STANDARD`), `preset` is the empty string
    # (`""`).
    member preset : (AWS::IVS::TranscodePreset | ::String), "preset", converter: AWS::IVS::Converters::TranscodePreset

    # Specifies the endpoint and optional passphrase for streaming with the
    # SRT protocol.
    member srt : AWS::IVS::Srt, "srt"

    # Playback-restriction-policy ARN. A valid ARN value here both specifies
    # the ARN and enables playback restriction. Default: "" (empty string,
    # no playback restriction policy is applied).
    member playback_restriction_policy_arn : ::String, "playbackRestrictionPolicyArn"

    # Object specifying multitrack input configuration. Default: no
    # multitrack input configuration is specified.
    member multitrack_input_configuration : AWS::IVS::MultitrackInputConfiguration, "multitrackInputConfiguration"

    # Indicates which content-packaging format is used (MPEG-TS or fMP4). If
    # `multitrackInputConfiguration` is specified and `enabled` is `true`,
    # then `containerFormat` is required and must be set to
    # `FRAGMENTED_MP4`. Otherwise, `containerFormat` may be set to `TS` or
    # `FRAGMENTED_MP4`. Default: `TS`.
    member container_format : (AWS::IVS::ContainerFormat | ::String), "containerFormat", converter: AWS::IVS::Converters::ContainerFormat

    # ARN of the ad configuration associated with the channel.
    member ad_configuration_arn : ::String, "adConfigurationArn"

    # Failover-slate-configuration ARN. A valid ARN value here both
    # specifies the ARN and enables failover slate. Default: "" (empty
    # string, no failover slate configuration is applied).
    member failover_slate_configuration_arn : ::String, "failoverSlateConfigurationArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", latency_mode="
      @latency_mode.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", recording_configuration_arn="
      @recording_configuration_arn.inspect(io)
      io << ", ingest_endpoint="
      @ingest_endpoint.inspect(io)
      io << ", playback_url="
      @playback_url.inspect(io)
      io << ", authorized="
      @authorized.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", insecure_ingest="
      @insecure_ingest.inspect(io)
      io << ", preset="
      @preset.inspect(io)
      io << ", srt="
      io << "[REDACTED]"
      io << ", playback_restriction_policy_arn="
      @playback_restriction_policy_arn.inspect(io)
      io << ", multitrack_input_configuration="
      @multitrack_input_configuration.inspect(io)
      io << ", container_format="
      @container_format.inspect(io)
      io << ", ad_configuration_arn="
      @ad_configuration_arn.inspect(io)
      io << ", failover_slate_configuration_arn="
      @failover_slate_configuration_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::ChannelLatencyMode, ChannelLatencyMode,
    {NormalLatency, "NORMAL", ""},
    {LowLatency, "LOW", ""},
  )

  struct ChannelNotBroadcastingPayload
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

    # The stream is offline for the given channel ARN.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # The stream is offline for the given channel ARN.
  class ChannelNotBroadcasting < ServiceError
    json_error ChannelNotBroadcastingPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  # Summary information about a channel.
  class ChannelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Channel ARN.
    member arn : ::String, "arn"

    # Channel name.
    member name : ::String, "name"

    # Channel latency mode. Use `NORMAL` to broadcast and deliver live video
    # up to Full HD. Use `LOW` for near-real-time interaction with viewers.
    # Default: `LOW`.
    member latency_mode : (AWS::IVS::ChannelLatencyMode | ::String), "latencyMode", converter: AWS::IVS::Converters::ChannelLatencyMode

    # Whether the channel is private (enabled for playback authorization).
    # Default: `false`.
    member authorized : ::Bool, "authorized", default: false

    # Recording-configuration ARN. A valid ARN value here both specifies the
    # ARN and enables recording. Default: "" (empty string, recording is
    # disabled).
    member recording_configuration_arn : ::String, "recordingConfigurationArn"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # Whether the channel allows insecure RTMP ingest. Default: `false`.
    member insecure_ingest : ::Bool, "insecureIngest", default: false

    # Channel type, which determines the allowable resolution and bitrate.
    # *If you exceed the allowable input resolution or bitrate, the stream
    # probably will disconnect immediately.* Default: `STANDARD`. For
    # details, see [Channel
    # Types](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/channel-types.html).
    member type_ : (AWS::IVS::ChannelType | ::String), "type", converter: AWS::IVS::Converters::ChannelType

    # Optional transcode preset for the channel. This is selectable only for
    # `ADVANCED_HD` and `ADVANCED_SD` channel types. For those channel
    # types, the default `preset` is `HIGHER_BANDWIDTH_DELIVERY`. For other
    # channel types (`BASIC` and `STANDARD`), `preset` is the empty string
    # (`""`).
    member preset : (AWS::IVS::TranscodePreset | ::String), "preset", converter: AWS::IVS::Converters::TranscodePreset

    # Playback-restriction-policy ARN. A valid ARN value here both specifies
    # the ARN and enables playback restriction. Default: "" (empty string,
    # no playback restriction policy is applied).
    member playback_restriction_policy_arn : ::String, "playbackRestrictionPolicyArn"

    # ARN of the ad configuration associated with the channel.
    member ad_configuration_arn : ::String, "adConfigurationArn"

    # Failover-slate-configuration ARN. A valid ARN value here both
    # specifies the ARN and enables failover slate. Default: "" (empty
    # string, no failover slate configuration is applied).
    member failover_slate_configuration_arn : ::String, "failoverSlateConfigurationArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::ChannelType, ChannelType,
    {BasicChannelType, "BASIC", ""},
    {StandardChannelType, "STANDARD", ""},
    {AdvancedSdChannelType, "ADVANCED_SD", ""},
    {AdvancedHdChannelType, "ADVANCED_HD", ""},
  )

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

  ::AWS::Core.define_aws_enum(::AWS::IVS::ContainerFormat, ContainerFormat,
    {Ts, "TS", ""},
    {Fragmentedmp4, "FRAGMENTED_MP4", ""},
  )

  class CreateAdConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Ad configuration name. Defaults to “”.
    member name : ::String, "name"

    # **Required.**
    # List of integration configurations with MediaTailor resources. The
    # first item in the list is the default playback configuration used for
    # the ad configuration. To select a different configuration per viewing
    # session, see [Generate and Sign IVS Playback
    # Tokens](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/private-channels-generate-tokens.html).
    member media_tailor_playback_configurations : ::Array(AWS::IVS::MediaTailorPlaybackConfiguration), "mediaTailorPlaybackConfigurations", required: true

    # Configuration for the post-roll ad break to use for this ad
    # configuration. Default: disabled (`enabled` set to false,
    # `durationSeconds` set to 15).
    member post_roll_configuration : AWS::IVS::PostRollConfiguration, "postRollConfiguration"

    # Array of 1-50 maps, each of the form `string:string (key:value)`. See
    # [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateAdConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member ad_configuration : AWS::IVS::AdConfiguration, "adConfiguration", required: true

    define_shape_methods
  end

  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Channel name.
    member name : ::String, "name"

    # Channel latency mode. Use `NORMAL` to broadcast and deliver live video
    # up to Full HD. Use `LOW` for near-real-time interaction with viewers.
    # Default: `LOW`.
    member latency_mode : (AWS::IVS::ChannelLatencyMode | ::String), "latencyMode", converter: AWS::IVS::Converters::ChannelLatencyMode

    # Channel type, which determines the allowable resolution and bitrate.
    # *If you exceed the allowable input resolution or bitrate, the stream
    # probably will disconnect immediately.* Default: `STANDARD`. For
    # details, see [Channel
    # Types](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/channel-types.html).
    member type_ : (AWS::IVS::ChannelType | ::String), "type", converter: AWS::IVS::Converters::ChannelType

    # Whether the channel is private (enabled for playback authorization).
    # Default: `false`.
    member authorized : ::Bool, "authorized"

    # Recording-configuration ARN. A valid ARN value here both specifies the
    # ARN and enables recording. Default: "" (empty string, recording is
    # disabled).
    member recording_configuration_arn : ::String, "recordingConfigurationArn"

    # Array of 1-50 maps, each of the form `string:string (key:value)`. See
    # [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # Whether the channel allows insecure RTMP and SRT ingest. Default:
    # `false`.
    member insecure_ingest : ::Bool, "insecureIngest"

    # Optional transcode preset for the channel. This is selectable only for
    # `ADVANCED_HD` and `ADVANCED_SD` channel types. For those channel
    # types, the default `preset` is `HIGHER_BANDWIDTH_DELIVERY`. For other
    # channel types (`BASIC` and `STANDARD`), `preset` is the empty string
    # (`""`).
    member preset : (AWS::IVS::TranscodePreset | ::String), "preset", converter: AWS::IVS::Converters::TranscodePreset

    # Playback-restriction-policy ARN. A valid ARN value here both specifies
    # the ARN and enables playback restriction. Default: "" (empty string,
    # no playback restriction policy is applied).
    member playback_restriction_policy_arn : ::String, "playbackRestrictionPolicyArn"

    # Object specifying multitrack input configuration. Default: no
    # multitrack input configuration is specified.
    member multitrack_input_configuration : AWS::IVS::MultitrackInputConfiguration, "multitrackInputConfiguration"

    # Indicates which content-packaging format is used (MPEG-TS or fMP4). If
    # `multitrackInputConfiguration` is specified and `enabled` is `true`,
    # then `containerFormat` is required and must be set to
    # `FRAGMENTED_MP4`. Otherwise, `containerFormat` may be set to `TS` or
    # `FRAGMENTED_MP4`. Default: `TS`.
    member container_format : (AWS::IVS::ContainerFormat | ::String), "containerFormat", converter: AWS::IVS::Converters::ContainerFormat

    # ARN of the ad configuration associated with the channel.
    member ad_configuration_arn : ::String, "adConfigurationArn"

    # Failover-slate-configuration ARN. A valid ARN value here both
    # specifies the ARN and enables failover slate. Default: "" (empty
    # string, no failover slate configuration is applied).
    member failover_slate_configuration_arn : ::String, "failoverSlateConfigurationArn"

    define_shape_methods
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member channel : AWS::IVS::Channel, "channel"

    member stream_key : AWS::IVS::StreamKey, "streamKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel="
      io << "[REDACTED]"
      io << ", stream_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateFailoverSlateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Failover-slate-configuration name. The value does not need to be
    # unique.
    member name : ::String, "name"

    # Number of seconds of ingest interruption before the failover slate
    # activates. Default: `3`.
    member activation_threshold_seconds : ::Int32, "activationThresholdSeconds"

    # Minimum number of seconds that the failover slate displays after
    # activation. Default: `3`.
    member min_slate_display_seconds : ::Int32, "minSlateDisplaySeconds"

    # Maximum number of seconds that the failover slate displays. Default:
    # `60`.
    member max_slate_display_seconds : ::Int32, "maxSlateDisplaySeconds"

    # Array of 1-50 maps, each of the form `string:string (key:value)`. See
    # [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateFailoverSlateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The failover slate configuration that was created.
    member failover_slate_configuration : AWS::IVS::FailoverSlateConfiguration, "failoverSlateConfiguration", required: true

    define_shape_methods
  end

  class CreatePlaybackRestrictionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of country codes that control geoblocking restriction. Allowed
    # values are the officially assigned [ISO 3166-1
    # alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) codes.
    # Default: All countries (an empty array).
    member allowed_countries : ::Array(::String), "allowedCountries"

    # A list of origin sites that control CORS restriction. Allowed values
    # are the same as valid values of the Origin header defined at
    # [https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin).
    # Default: All origins (an empty array).
    member allowed_origins : ::Array(::String), "allowedOrigins"

    # Whether channel playback is constrained by origin site. Default:
    # `false`.
    member enable_strict_origin_enforcement : ::Bool, "enableStrictOriginEnforcement"

    # Playback-restriction-policy name. The value does not need to be
    # unique.
    member name : ::String, "name"

    # Array of 1-50 maps, each of the form `string:string (key:value)`. See
    # [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePlaybackRestrictionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member playback_restriction_policy : AWS::IVS::PlaybackRestrictionPolicy, "playbackRestrictionPolicy"

    define_shape_methods
  end

  class CreateRecordingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A complex type that contains a destination configuration for where
    # recorded video will be stored.
    member destination_configuration : AWS::IVS::DestinationConfiguration, "destinationConfiguration", required: true

    # Recording-configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # Array of 1-50 maps, each of the form `string:string (key:value)`. See
    # [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # A complex type that allows you to enable/disable the recording of
    # thumbnails for a live session and modify the interval at which
    # thumbnails are generated for the live session.
    member thumbnail_configuration : AWS::IVS::ThumbnailConfiguration, "thumbnailConfiguration"

    # If a broadcast disconnects and then reconnects within the specified
    # interval, the multiple streams will be considered a single broadcast
    # and merged together. Default: 0.
    member recording_reconnect_window_seconds : ::Int32, "recordingReconnectWindowSeconds"

    # Object that describes which renditions should be recorded for a
    # stream.
    member rendition_configuration : AWS::IVS::RenditionConfiguration, "renditionConfiguration"

    define_shape_methods
  end

  class CreateRecordingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member recording_configuration : AWS::IVS::RecordingConfiguration, "recordingConfiguration"

    define_shape_methods
  end

  class CreateStreamKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel for which to create the stream key.
    member channel_arn : ::String, "channelArn", required: true

    # Array of 1-50 maps, each of the form `string:string (key:value)`. See
    # [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateStreamKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Stream key used to authenticate an RTMPS stream for ingestion.
    member stream_key : AWS::IVS::StreamKey, "streamKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteAdConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the ad configuration to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteFailoverSlateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the failover slate configuration to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeletePlaybackKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the key pair to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeletePlaybackKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePlaybackRestrictionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the playback restriction policy to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteRecordingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the recording configuration to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteStreamKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the stream key to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # A complex type that describes a location where recorded videos will be
  # stored. Each member represents a type of destination configuration. For
  # recording, you define one and only one type of destination
  # configuration.
  class DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An S3 destination configuration where recorded videos will be stored.
    member s3 : AWS::IVS::S3DestinationConfiguration, "s3"

    define_shape_methods
  end

  # Object specifying a failover slate configuration.
  class FailoverSlateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Failover-slate-configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Current state of the failover slate configuration.
    member state : (AWS::IVS::FailoverSlateConfigurationState | ::String), "state", converter: AWS::IVS::Converters::FailoverSlateConfigurationState, required: true

    # Failover-slate-configuration name.
    member name : ::String, "name"

    # Number of seconds of ingest interruption before the failover slate
    # activates. Default: `3`.
    member activation_threshold_seconds : ::Int32, "activationThresholdSeconds"

    # Minimum number of seconds that the failover slate displays after
    # activation. Default: `3`.
    member min_slate_display_seconds : ::Int32, "minSlateDisplaySeconds"

    # Maximum number of seconds that the failover slate displays. Default:
    # `60`.
    member max_slate_display_seconds : ::Int32, "maxSlateDisplaySeconds"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::FailoverSlateConfigurationState, FailoverSlateConfigurationState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Created, "CREATED", ""},
    {Updating, "UPDATING", ""},
  )

  # Summary information about a failover slate configuration.
  class FailoverSlateConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Failover-slate-configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Current state of the failover slate configuration.
    member state : (AWS::IVS::FailoverSlateConfigurationState | ::String), "state", converter: AWS::IVS::Converters::FailoverSlateConfigurationState, required: true

    # Failover-slate-configuration name.
    member name : ::String, "name"

    # Number of seconds of ingest interruption before the failover slate
    # activates. Default: `3`.
    member activation_threshold_seconds : ::Int32, "activationThresholdSeconds"

    # Minimum number of seconds that the failover slate displays after
    # activation. Default: `3`.
    member min_slate_display_seconds : ::Int32, "minSlateDisplaySeconds"

    # Maximum number of seconds that the failover slate displays. Default:
    # `60`.
    member max_slate_display_seconds : ::Int32, "maxSlateDisplaySeconds"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetAdConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the ad configuration to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetAdConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member ad_configuration : AWS::IVS::AdConfiguration, "adConfiguration"

    define_shape_methods
  end

  class GetChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel for which the configuration is to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member channel : AWS::IVS::Channel, "channel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetFailoverSlateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the failover slate configuration to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetFailoverSlateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The failover slate configuration that was retrieved.
    member failover_slate_configuration : AWS::IVS::FailoverSlateConfiguration, "failoverSlateConfiguration", required: true

    define_shape_methods
  end

  class GetPlaybackKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the key pair to be returned.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetPlaybackKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member key_pair : AWS::IVS::PlaybackKeyPair, "keyPair"

    define_shape_methods
  end

  class GetPlaybackRestrictionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the playback restriction policy to be returned.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetPlaybackRestrictionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member playback_restriction_policy : AWS::IVS::PlaybackRestrictionPolicy, "playbackRestrictionPolicy"

    define_shape_methods
  end

  class GetRecordingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the recording configuration to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetRecordingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member recording_configuration : AWS::IVS::RecordingConfiguration, "recordingConfiguration"

    define_shape_methods
  end

  class GetStreamKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN for the stream key to be retrieved.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetStreamKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member stream_key : AWS::IVS::StreamKey, "streamKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Channel ARN for stream to be accessed.
    member channel_arn : ::String, "channelArn", required: true

    define_shape_methods
  end

  class GetStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member stream : AWS::IVS::Stream, "stream"

    define_shape_methods
  end

  class GetStreamSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel resource
    member channel_arn : ::String, "channelArn", required: true

    # Unique identifier for a live or previously live stream in the
    # specified channel. If no `streamId` is provided, this returns the most
    # recent stream session for the channel, if it exists.
    member stream_id : ::String, "streamId"

    define_shape_methods
  end

  class GetStreamSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of stream details.
    member stream_session : AWS::IVS::StreamSession, "streamSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ImportPlaybackKeyPairRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The public portion of a customer-generated key pair.
    member public_key_material : ::String, "publicKeyMaterial", required: true

    # Playback-key-pair name. The value does not need to be unique.
    member name : ::String, "name"

    # Any tags provided with the request are added to the playback key pair
    # tags. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ImportPlaybackKeyPairResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member key_pair : AWS::IVS::PlaybackKeyPair, "keyPair"

    define_shape_methods
  end

  # Object specifying the ingest configuration set up by the broadcaster,
  # usually in an encoder.
  #
  # **Note:** IngestConfiguration is deprecated in favor of
  # IngestConfigurations but retained to ensure backward compatibility. If
  # multitrack is not enabled, IngestConfiguration and IngestConfigurations
  # contain the same data, namely information about Track0 (the sole track).
  # If multitrack is enabled, IngestConfiguration contains data for only the
  # first track (Track0) and IngestConfigurations contains data for all
  # tracks.
  class IngestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Encoder settings for video.
    member video : AWS::IVS::VideoConfiguration, "video"

    # Encoder settings for audio.
    member audio : AWS::IVS::AudioConfiguration, "audio"

    define_shape_methods
  end

  # Object specifying the ingest configuration set up by the broadcaster,
  # usually in an encoder.
  #
  # **Note:** Use IngestConfigurations instead of IngestConfiguration (which
  # is deprecated). If multitrack is not enabled, IngestConfiguration and
  # IngestConfigurations contain the same data, namely information about
  # Track0 (the sole track). If multitrack is enabled, IngestConfiguration
  # contains data for only the first track (Track0) and IngestConfigurations
  # contains data for all tracks.
  class IngestConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Encoder settings for video
    member video_configurations : ::Array(AWS::IVS::VideoConfiguration), "videoConfigurations", required: true

    # **Required.**
    # Encoder settings for audio.
    member audio_configurations : ::Array(AWS::IVS::AudioConfiguration), "audioConfigurations", required: true

    define_shape_methods
  end

  class InsertAdBreakRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel into which the ad break is inserted.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # Duration of the ad break, in seconds.
    member duration_seconds : ::Int32, "durationSeconds", required: true

    # Caller-specified unique identifier for the ad break to insert into the
    # playlist.
    member ad_break_id : ::String, "adBreakId"

    # Target time at which the ad break starts.
    member target_start_at : ::Time, "targetStartAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class InsertAdBreakResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the ad break that was inserted into the
    # playlist.
    member ad_break_id : ::String, "adBreakId"

    # Target start time for the inserted ad break.
    member target_start_at : ::Time, "targetStartAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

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

  class ListAdConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first ad configuration to retrieve. This is used for pagination;
    # see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of ad configurations to return. Default: your service
    # quota or 100, whichever is smaller.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAdConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching ad configurations.
    member ad_configurations : ::Array(AWS::IVS::AdConfigurationSummary), "adConfigurations", required: true

    # If there are more ad configurations than `maxResults`, use `nextToken`
    # in the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the channel list to match the specified name.
    member filter_by_name : ::String, "filterByName"

    # Filters the channel list to match the specified
    # recording-configuration ARN.
    member filter_by_recording_configuration_arn : ::String, "filterByRecordingConfigurationArn"

    # Filters the channel list to match the specified policy.
    member filter_by_playback_restriction_policy_arn : ::String, "filterByPlaybackRestrictionPolicyArn"

    # Filters the channel list to match the specified ad configuration ARN.
    member filter_by_ad_configuration_arn : ::String, "filterByAdConfigurationArn"

    # Filters the channel list to match the specified
    # failover-slate-configuration ARN.
    member filter_by_failover_slate_configuration_arn : ::String, "filterByFailoverSlateConfigurationArn"

    # The first channel to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of channels to return. Default: 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching channels.
    member channels : ::Array(AWS::IVS::ChannelSummary), "channels", required: true

    # If there are more channels than `maxResults`, use `nextToken` in the
    # request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFailoverSlateConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first failover slate configuration to retrieve. This is used for
    # pagination; see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of failover slate configurations to return. Default:
    # your service quota or 100, whichever is smaller.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListFailoverSlateConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching failover slate configurations.
    member failover_slate_configurations : ::Array(AWS::IVS::FailoverSlateConfigurationSummary), "failoverSlateConfigurations", required: true

    # If there are more failover slate configurations than `maxResults`, use
    # `nextToken` in the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPlaybackKeyPairsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first key pair to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of key pairs to return. Default: your service quota or
    # 100, whichever is smaller.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPlaybackKeyPairsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of key pairs.
    member key_pairs : ::Array(AWS::IVS::PlaybackKeyPairSummary), "keyPairs", required: true

    # If there are more key pairs than `maxResults`, use `nextToken` in the
    # request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPlaybackRestrictionPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first policy to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of policies to return. Default: 1.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPlaybackRestrictionPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching policies.
    member playback_restriction_policies : ::Array(AWS::IVS::PlaybackRestrictionPolicySummary), "playbackRestrictionPolicies", required: true

    # If there are more channels than `maxResults`, use `nextToken` in the
    # request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecordingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first recording configuration to retrieve. This is used for
    # pagination; see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of recording configurations to return. Default: your
    # service quota or 100, whichever is smaller.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListRecordingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching recording configurations.
    member recording_configurations : ::Array(AWS::IVS::RecordingConfigurationSummary), "recordingConfigurations", required: true

    # If there are more recording configurations than `maxResults`, use
    # `nextToken` in the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStreamKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Channel ARN used to filter the list.
    member channel_arn : ::String, "channelArn", required: true

    # The first stream key to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of streamKeys to return. Default: 1.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStreamKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of stream keys.
    member stream_keys : ::Array(AWS::IVS::StreamKeySummary), "streamKeys", required: true

    # If there are more stream keys than `maxResults`, use `nextToken` in
    # the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStreamSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Channel ARN used to filter the list.
    member channel_arn : ::String, "channelArn", required: true

    # The first stream to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of streams to return. Default: 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStreamSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of stream sessions.
    member stream_sessions : ::Array(AWS::IVS::StreamSessionSummary), "streamSessions", required: true

    # If there are more streams than `maxResults`, use `nextToken` in the
    # request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the stream list to match the specified criterion.
    member filter_by : AWS::IVS::StreamFilters, "filterBy"

    # The first stream to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of streams to return. Default: 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of streams.
    member streams : ::Array(AWS::IVS::StreamSummary), "streams", required: true

    # If there are more streams than `maxResults`, use `nextToken` in the
    # request to get the next set.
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

  # Object specifying a configuration for integration with an AWS Elemental
  # MediaTailor (EMT).
  class MediaTailorPlaybackConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # ARN of the customer-created EMT PlaybackConfiguration resource in the
    # same region and account.
    member playback_configuration_arn : ::String, "playbackConfigurationArn"

    define_shape_methods
  end

  # A complex type that specifies multitrack input configuration.
  class MultitrackInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether multitrack input is enabled. Can be set to `true`
    # only if channel type is `STANDARD`. Setting `enabled` to `true` with
    # any other channel type will cause an exception. If `true`, then
    # `policy`, `maximumResolution`, and `containerFormat` are required, and
    # `containerFormat` must be set to `FRAGMENTED_MP4`. Default: `false`.
    member enabled : ::Bool, "enabled", default: false

    # Indicates whether multitrack input is allowed or required. Required if
    # `enabled` is `true`.
    member policy : (AWS::IVS::MultitrackPolicy | ::String), "policy", converter: AWS::IVS::Converters::MultitrackPolicy

    # Maximum resolution for multitrack input. Required if `enabled` is
    # `true`.
    member maximum_resolution : (AWS::IVS::MultitrackMaximumResolution | ::String), "maximumResolution", converter: AWS::IVS::Converters::MultitrackMaximumResolution

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::MultitrackMaximumResolution, MultitrackMaximumResolution,
    {Sd, "SD", ""},
    {Hd, "HD", ""},
    {FullHd, "FULL_HD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVS::MultitrackPolicy, MultitrackPolicy,
    {Allow, "ALLOW", ""},
    {Require, "REQUIRE", ""},
  )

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

  # A key pair used to sign and validate a playback authorization token.
  class PlaybackKeyPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Key-pair ARN.
    member arn : ::String, "arn"

    # Playback-key-pair name. The value does not need to be unique.
    member name : ::String, "name"

    # Key-pair identifier.
    member fingerprint : ::String, "fingerprint"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about a playback key pair.
  class PlaybackKeyPairSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Key-pair ARN.
    member arn : ::String, "arn"

    # Playback-key-pair name. The value does not need to be unique.
    member name : ::String, "name"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # An object representing a policy to constrain playback by country and/or
  # origin sites.
  class PlaybackRestrictionPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Playback-restriction-policy ARN
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of country codes that control geoblocking restriction. Allowed
    # values are the officially assigned [ISO 3166-1
    # alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) codes.
    # Default: All countries (an empty array).
    member allowed_countries : ::Array(::String), "allowedCountries", required: true

    # **Required.**
    # A list of origin sites that control CORS restriction. Allowed values
    # are the same as valid values of the Origin header defined at
    # [https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin).
    # Default: All origins (an empty array).
    member allowed_origins : ::Array(::String), "allowedOrigins", required: true

    # Whether channel playback is constrained by origin site. Default:
    # `false`.
    member enable_strict_origin_enforcement : ::Bool, "enableStrictOriginEnforcement"

    # Playback-restriction-policy name. The value does not need to be
    # unique.
    member name : ::String, "name"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about a PlaybackRestrictionPolicy.
  class PlaybackRestrictionPolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Playback-restriction-policy ARN
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of country codes that control geoblocking restriction. Allowed
    # values are the officially assigned [ISO 3166-1
    # alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) codes.
    # Default: All countries (an empty array).
    member allowed_countries : ::Array(::String), "allowedCountries", required: true

    # **Required.**
    # A list of origin sites that control CORS restriction. Allowed values
    # are the same as valid values of the Origin header defined at
    # [https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin).
    # Default: All origins (an empty array).
    member allowed_origins : ::Array(::String), "allowedOrigins", required: true

    # Whether channel playback is constrained by origin site. Default:
    # `false`.
    member enable_strict_origin_enforcement : ::Bool, "enableStrictOriginEnforcement"

    # Playback-restriction-policy name. The value does not need to be
    # unique.
    member name : ::String, "name"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Configuration for the post-roll ad break to use for this ad
  # configuration.
  class PostRollConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Duration of the post-roll ad break, in seconds.
    member duration_seconds : ::Int32, "durationSeconds", required: true

    # **Required.**
    # Whether the post-roll ad configuration is enabled.
    member enabled : ::Bool, "enabled", default: false, required: true

    define_shape_methods
  end

  class PutMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel into which metadata is inserted. This channel must
    # have an active stream.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # Metadata to insert into the stream. Maximum: 1 KB per request.
    member metadata : ::String, "metadata", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel_arn="
      @channel_arn.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object representing a configuration to record a channel stream.
  class RecordingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Recording-configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A complex type that contains information about where recorded video
    # will be stored.
    member destination_configuration : AWS::IVS::DestinationConfiguration, "destinationConfiguration", required: true

    # **Required.**
    # Indicates the current state of the recording configuration. When the
    # state is `ACTIVE`, the configuration is ready for recording a channel
    # stream.
    member state : (AWS::IVS::RecordingConfigurationState | ::String), "state", converter: AWS::IVS::Converters::RecordingConfigurationState, required: true

    # Recording-configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # A complex type that allows you to enable/disable the recording of
    # thumbnails for a live session and modify the interval at which
    # thumbnails are generated for the live session.
    member thumbnail_configuration : AWS::IVS::ThumbnailConfiguration, "thumbnailConfiguration"

    # If a broadcast disconnects and then reconnects within the specified
    # interval, the multiple streams will be considered a single broadcast
    # and merged together. Default: 0.
    member recording_reconnect_window_seconds : ::Int32, "recordingReconnectWindowSeconds", default: 0

    # Object that describes which renditions should be recorded for a
    # stream.
    member rendition_configuration : AWS::IVS::RenditionConfiguration, "renditionConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::RecordingConfigurationState, RecordingConfigurationState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  # Summary information about a RecordingConfiguration.
  class RecordingConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Recording-configuration ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A complex type that contains information about where recorded video
    # will be stored.
    member destination_configuration : AWS::IVS::DestinationConfiguration, "destinationConfiguration", required: true

    # **Required.**
    # Indicates the current state of the recording configuration. When the
    # state is `ACTIVE`, the configuration is ready for recording a channel
    # stream.
    member state : (AWS::IVS::RecordingConfigurationState | ::String), "state", converter: AWS::IVS::Converters::RecordingConfigurationState, required: true

    # Recording-configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::RecordingMode, RecordingMode,
    {Disabled, "DISABLED", ""},
    {Interval, "INTERVAL", ""},
  )

  # Object that describes which renditions should be recorded for a stream.
  class RenditionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates which set of renditions are recorded for a stream. For
    # `BASIC` channels, the `CUSTOM` value has no effect. If `CUSTOM` is
    # specified, a set of renditions must be specified in the `renditions`
    # field. Default: `ALL`.
    member rendition_selection : (AWS::IVS::RenditionConfigurationRenditionSelection | ::String), "renditionSelection", converter: AWS::IVS::Converters::RenditionConfigurationRenditionSelection

    # Indicates which renditions are recorded for a stream, if
    # `renditionSelection` is `CUSTOM`; otherwise, this field is irrelevant.
    # The selected renditions are recorded if they are available during the
    # stream. If a selected rendition is unavailable, the best available
    # rendition is recorded. For details on the resolution dimensions of
    # each rendition, see [Auto-Record to Amazon
    # S3](https://docs.aws.amazon.com/ivs/latest/userguide/record-to-s3.html).
    member renditions : ::Array((AWS::IVS::RenditionConfigurationRendition | ::String)), "renditions", converter: ::JSON::ArrayConverter(AWS::IVS::Converters::RenditionConfigurationRendition)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::RenditionConfigurationRendition, RenditionConfigurationRendition,
    {Sd, "SD", ""},
    {Hd, "HD", ""},
    {FullHd, "FULL_HD", ""},
    {LowestResolution, "LOWEST_RESOLUTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVS::RenditionConfigurationRenditionSelection, RenditionConfigurationRenditionSelection,
    {All, "ALL", ""},
    {None, "NONE", ""},
    {Custom, "CUSTOM", ""},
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

  # A complex type that describes an S3 location where recorded videos will
  # be stored.
  class S3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Location (S3 bucket name) where recorded videos will be stored.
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

  struct ServiceUnavailablePayload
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

    # The service is temporarily unavailable.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class ServiceUnavailable < ServiceError
    json_error ServiceUnavailablePayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  # Specifies information needed to stream using the SRT protocol.
  class Srt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint to be used when streaming with IVS using the SRT
    # protocol.
    member endpoint : ::String, "endpoint"

    # Auto-generated passphrase to enable encryption. This field is
    # applicable only if the end user has *not* enabled the `insecureIngest`
    # option for the channel.
    member passphrase : ::String, "passphrase"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint="
      @endpoint.inspect(io)
      io << ", passphrase="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartViewerSessionRevocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the channel associated with the viewer session to revoke.
    member channel_arn : ::String, "channelArn", required: true

    # **Required.**
    # The ID of the viewer associated with the viewer session to revoke. Do
    # not use this field for personally identifying, confidential, or
    # sensitive information.
    member viewer_id : ::String, "viewerId", required: true

    # An optional filter on which versions of the viewer session to revoke.
    # All versions less than or equal to the specified version will be
    # revoked. Default: 0.
    member viewer_session_versions_less_than_or_equal_to : ::Int32, "viewerSessionVersionsLessThanOrEqualTo"

    define_shape_methods
  end

  class StartViewerSessionRevocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel for which the stream is to be stopped.
    member channel_arn : ::String, "channelArn", required: true

    define_shape_methods
  end

  class StopStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies a live video stream that has been ingested and distributed.
  class Stream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Channel ARN for the stream.
    member channel_arn : ::String, "channelArn"

    # Unique identifier for a live or previously live stream in the
    # specified channel.
    member stream_id : ::String, "streamId"

    # URL of the master playlist, required by the video player to play the
    # HLS stream.
    member playback_url : ::String, "playbackUrl"

    # Time of the stream’s start. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The stream’s state. Do not rely on the `OFFLINE` state, as the API
    # may not return it; instead, a "NotBroadcasting" error will indicate
    # that the stream is not live.
    member state : (AWS::IVS::StreamState | ::String), "state", converter: AWS::IVS::Converters::StreamState

    # The stream’s health.
    member health : (AWS::IVS::StreamHealth | ::String), "health", converter: AWS::IVS::Converters::StreamHealth

    # A count of concurrent views of the stream. Typically, a new view
    # appears in `viewerCount` within 15 seconds of when video playback
    # starts and a view is removed from `viewerCount` within 1 minute of
    # when video playback ends. A value of -1 indicates that the request
    # timed out; in this case, retry.
    member viewer_count : ::Int64, "viewerCount", default: 0_i64

    define_shape_methods
  end

  # Object specifying a stream’s events. For a list of events, see [Using
  # Amazon EventBridge with Amazon
  # IVS](https://docs.aws.amazon.com/ivs/latest/userguide/eventbridge.html).
  class StreamEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name that identifies the stream event within a `type`.
    member name : ::String, "name"

    # Logical group for certain events.
    member type_ : ::String, "type"

    # Time when the event occurred. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::DateTimeStringConverter

    # Provides additional details about the stream event. There are several
    # values; the long descriptions are provided in the IVS console but not
    # delivered through the IVS API or EventBridge. Multitrack-related codes
    # are used only for certain Session Ended events.
    #
    # - `MultitrackInputNotAllowed` — The broadcast client attempted to
    #   connect with multitrack input, but multitrack input was not enabled
    #   on the channel. Check your broadcast software settings or set
    #   `MultitrackInputConfiguration.Policy` to `ALLOW` or `REQUIRE`.
    # - `MultitrackInputRequired` — The broadcast client attempted to
    #   connect with single-track video, but multitrack input is required on
    #   this channel. Enable multitrack video in your broadcast software or
    #   configure the channel’s `MultitrackInputConfiguration.Policy` to
    #   `ALLOW`.
    # - `InvalidGetClientConfigurationStreamKey` — The broadcast client
    #   attempted to connect with an invalid, expired, or corrupt stream
    #   key.
    # - `GetClientConfigurationStreamKeyRequired` — The broadcast client
    #   attempted to stream multitrack video without providing an
    #   authenticated stream key from GetClientConfiguration.
    # - `InvalidMultitrackInputTrackCount` — The multitrack input stream
    #   contained an invalid number of tracks.
    # - `InvalidMultitrackInputVideoTrackMediaProperties` — The multitrack
    #   input stream contained one or more tracks with an invalid codec,
    #   resolution, bitrate, or framerate.
    # - `StreamTakeoverMediaMismatch` — The broadcast client attempted to
    #   take over with different media properties (e.g., codec, resolution,
    #   or video track type) from the original stream.
    # - `StreamTakeoverInvalidPriority` — The broadcast client attempted a
    #   takeover with either a priority integer value equal to or lower than
    #   the original stream's value or a value outside the allowed range of
    #   1 to 2,147,483,647. `StreamTakeoverLimitBreached` — The broadcast
    #   client reached the maximum allowed takeover attempts for this
    #   stream.
    member code : ::String, "code"

    define_shape_methods
  end

  # Object specifying the stream attribute on which to filter.
  class StreamFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The stream’s health.
    member health : (AWS::IVS::StreamHealth | ::String), "health", converter: AWS::IVS::Converters::StreamHealth

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::StreamHealth, StreamHealth,
    {StreamHealthy, "HEALTHY", ""},
    {Starving, "STARVING", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Object specifying a stream key.
  class StreamKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Stream-key ARN.
    member arn : ::String, "arn"

    # Stream-key value.
    member value : ::String, "value"

    # Channel ARN for the stream.
    member channel_arn : ::String, "channelArn"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", channel_arn="
      @channel_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Summary information about a stream key.
  class StreamKeySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Stream-key ARN.
    member arn : ::String, "arn"

    # Channel ARN for the stream.
    member channel_arn : ::String, "channelArn"

    # Tags attached to the resource. Array of 1-50 maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Object that captures the Amazon IVS configuration that the customer
  # provisioned, the ingest configurations that the broadcaster used, and
  # the most recent Amazon IVS stream events it encountered.
  class StreamSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for a live or previously live stream in the
    # specified channel.
    member stream_id : ::String, "streamId"

    # Time when the channel went live. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # Time when the channel went offline. This is an ISO 8601 timestamp;
    # *note that this is returned as a string*. For live streams, this is
    # `NULL`.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The properties of the channel at the time of going live.
    member channel : AWS::IVS::Channel, "channel"

    # The properties of the incoming RTMP stream.
    #
    # **Note:** `ingestConfiguration` is deprecated in favor of
    # `ingestConfigurations` but retained to ensure backward compatibility.
    # If multitrack is not enabled, `ingestConfiguration` and
    # `ingestConfigurations` contain the same data, namely information about
    # Track0 (the sole track). If multitrack is enabled,
    # `ingestConfiguration` contains data for only the first track (Track0)
    # and `ingestConfigurations` contains data for all tracks.
    member ingest_configuration : AWS::IVS::IngestConfiguration, "ingestConfiguration"

    # The properties of the incoming RTMP stream. If multitrack is enabled,
    # `ingestConfigurations` contains data for all tracks; otherwise, it
    # contains data only for Track0 (the sole track).
    member ingest_configurations : AWS::IVS::IngestConfigurations, "ingestConfigurations"

    # The properties of recording the live stream.
    member recording_configuration : AWS::IVS::RecordingConfiguration, "recordingConfiguration"

    # List of Amazon IVS events that the stream encountered. The list is
    # sorted by most recent events and contains up to 500 events. For Amazon
    # IVS events, see [Using Amazon EventBridge with Amazon
    # IVS](https://docs.aws.amazon.com/ivs/latest/userguide/eventbridge.html).
    member truncated_events : ::Array(AWS::IVS::StreamEvent), "truncatedEvents"

    # The properties of the failover slate configuration at the time of
    # going live.
    member failover_slate_configuration : AWS::IVS::FailoverSlateConfiguration, "failoverSlateConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_id="
      @stream_id.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", channel="
      io << "[REDACTED]"
      io << ", ingest_configuration="
      @ingest_configuration.inspect(io)
      io << ", ingest_configurations="
      @ingest_configurations.inspect(io)
      io << ", recording_configuration="
      @recording_configuration.inspect(io)
      io << ", truncated_events="
      @truncated_events.inspect(io)
      io << ", failover_slate_configuration="
      @failover_slate_configuration.inspect(io)
      io << ">"
    end
  end

  # Summary information about a stream session.
  class StreamSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for a live or previously live stream in the
    # specified channel.
    member stream_id : ::String, "streamId"

    # Time when the channel went live. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # Time when the channel went offline. This is an ISO 8601 timestamp;
    # *note that this is returned as a string*. For live streams, this is
    # `NULL`.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # If `true`, this stream encountered a quota breach or failure.
    member has_error_event : ::Bool, "hasErrorEvent", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::StreamState, StreamState,
    {StreamLive, "LIVE", ""},
    {StreamOffline, "OFFLINE", ""},
  )

  # Summary information about a stream.
  class StreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Channel ARN for the stream.
    member channel_arn : ::String, "channelArn"

    # Unique identifier for a live or previously live stream in the
    # specified channel.
    member stream_id : ::String, "streamId"

    # The stream’s state. Do not rely on the `OFFLINE` state, as the API
    # may not return it; instead, a "NotBroadcasting" error will indicate
    # that the stream is not live.
    member state : (AWS::IVS::StreamState | ::String), "state", converter: AWS::IVS::Converters::StreamState

    # The stream’s health.
    member health : (AWS::IVS::StreamHealth | ::String), "health", converter: AWS::IVS::Converters::StreamHealth

    # A count of concurrent views of the stream. Typically, a new view
    # appears in `viewerCount` within 15 seconds of when video playback
    # starts and a view is removed from `viewerCount` within 1 minute of
    # when video playback ends. A value of -1 indicates that the request
    # timed out; in this case, retry.
    member viewer_count : ::Int64, "viewerCount", default: 0_i64

    # Time of the stream’s start. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct StreamUnavailablePayload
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

    # The stream is temporarily unavailable.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # The stream is temporarily unavailable.
  class StreamUnavailable < ServiceError
    json_error StreamUnavailablePayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the resource for which tags are to be added or updated. The ARN
    # must be URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tags to be added or updated. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tags : ::Hash(::String, ::String), "tags", required: true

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
    include ::AWS::Core::ShapeDSL::Http

    member access_control_allow_origin : ::String, "accessControlAllowOrigin", ignore: true, http: {location: :header, wire: "Access-Control-Allow-Origin"}

    member access_control_expose_headers : ::String, "accessControlExposeHeaders", ignore: true, http: {location: :header, wire: "Access-Control-Expose-Headers"}

    member cache_control : ::String, "cacheControl", ignore: true, http: {location: :header, wire: "Cache-Control"}

    member content_security_policy : ::String, "contentSecurityPolicy", ignore: true, http: {location: :header, wire: "Content-Security-Policy"}

    member strict_transport_security : ::String, "strictTransportSecurity", ignore: true, http: {location: :header, wire: "Strict-Transport-Security"}

    member x_content_type_options : ::String, "xContentTypeOptions", ignore: true, http: {location: :header, wire: "X-Content-Type-Options"}

    member x_frame_options : ::String, "xFrameOptions", ignore: true, http: {location: :header, wire: "X-Frame-Options"}

    member x_amzn_error_type : ::String, "xAmznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    # Request was denied due to request throttling.
    member exception_message : ::String, "exceptionMessage"

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: exception_message, message_key: "exceptionMessage", http: true
  end

  # An object representing a configuration of thumbnails for recorded video.
  class ThumbnailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Thumbnail recording mode. Default: `INTERVAL`.
    member recording_mode : (AWS::IVS::RecordingMode | ::String), "recordingMode", converter: AWS::IVS::Converters::RecordingMode

    # The targeted thumbnail-generation interval in seconds. This is
    # configurable (and required) only if `recordingMode` is `INTERVAL`.
    # Default: 60.
    #
    # **Important:** For the `BASIC` channel type, or the `STANDARD` channel
    # type with multitrack input, setting a value for
    # `targetIntervalSeconds` does not guarantee that thumbnails are
    # generated at the specified interval. For thumbnails to be generated at
    # the `targetIntervalSeconds` interval, the `IDR/Keyframe` value for the
    # input video must be less than the `targetIntervalSeconds` value. See
    # [Amazon IVS Streaming
    # Configuration](https://docs.aws.amazon.com/ivs/latest/userguide/streaming-config.html)
    # for information on setting `IDR/Keyframe` to the recommended value in
    # video-encoder settings.
    member target_interval_seconds : ::Int64, "targetIntervalSeconds"

    # Indicates the desired resolution of recorded thumbnails. Thumbnails
    # are recorded at the selected resolution if the corresponding rendition
    # is available during the stream; otherwise, they are recorded at source
    # resolution. For more information about resolution values and their
    # corresponding height and width dimensions, see [Auto-Record to Amazon
    # S3](https://docs.aws.amazon.com/ivs/latest/userguide/record-to-s3.html).
    # Default: Null (source resolution is returned).
    member resolution : (AWS::IVS::ThumbnailConfigurationResolution | ::String), "resolution", converter: AWS::IVS::Converters::ThumbnailConfigurationResolution

    # Indicates the format in which thumbnails are recorded. `SEQUENTIAL`
    # records all generated thumbnails in a serial manner, to the
    # media/thumbnails directory. `LATEST` saves the latest thumbnail in
    # media/latest_thumbnail/thumb.jpg and overwrites it at the interval
    # specified by `targetIntervalSeconds`. You can enable both `SEQUENTIAL`
    # and `LATEST`. Default: `SEQUENTIAL`.
    member storage : ::Array((AWS::IVS::ThumbnailConfigurationStorage | ::String)), "storage", converter: ::JSON::ArrayConverter(AWS::IVS::Converters::ThumbnailConfigurationStorage)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IVS::ThumbnailConfigurationResolution, ThumbnailConfigurationResolution,
    {Sd, "SD", ""},
    {Hd, "HD", ""},
    {FullHd, "FULL_HD", ""},
    {LowestResolution, "LOWEST_RESOLUTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVS::ThumbnailConfigurationStorage, ThumbnailConfigurationStorage,
    {Sequential, "SEQUENTIAL", ""},
    {Latest, "LATEST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IVS::TranscodePreset, TranscodePreset,
    {HigherBandwidthTranscodePreset, "HIGHER_BANDWIDTH_DELIVERY", ""},
    {ConstrainedBandwidthTranscodePreset, "CONSTRAINED_BANDWIDTH_DELIVERY", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the resource for which tags are to be removed. The ARN must be
    # URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tag keys (strings) for the tags to be removed. See [Best
    # practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS has no service-specific constraints beyond
    # what is documented there.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAdConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the ad configuration to be updated.
    member arn : ::String, "arn", required: true

    # Ad configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # List of integration configurations with MediaTailor resources. The
    # first item in the list is the default playback configuration used for
    # the ad configuration. To select a different configuration per viewing
    # session, see [Generate and Sign IVS Playback
    # Tokens](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/private-channels-generate-tokens.html).
    member media_tailor_playback_configurations : ::Array(AWS::IVS::MediaTailorPlaybackConfiguration), "mediaTailorPlaybackConfigurations"

    # Configuration for the post-roll ad break to use for this ad
    # configuration.
    member post_roll_configuration : AWS::IVS::PostRollConfiguration, "postRollConfiguration"

    define_shape_methods
  end

  class UpdateAdConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Object specifying the updated ad configuration.
    member ad_configuration : AWS::IVS::AdConfiguration, "adConfiguration", required: true

    define_shape_methods
  end

  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the channel to be updated.
    member arn : ::String, "arn", required: true

    # Channel name.
    member name : ::String, "name"

    # Channel latency mode. Use `NORMAL` to broadcast and deliver live video
    # up to Full HD. Use `LOW` for near-real-time interaction with viewers.
    member latency_mode : (AWS::IVS::ChannelLatencyMode | ::String), "latencyMode", converter: AWS::IVS::Converters::ChannelLatencyMode

    # Channel type, which determines the allowable resolution and bitrate.
    # *If you exceed the allowable input resolution or bitrate, the stream
    # probably will disconnect immediately.* Default: `STANDARD`. For
    # details, see [Channel
    # Types](https://docs.aws.amazon.com/ivs/latest/LowLatencyUserGuide/channel-types.html).
    member type_ : (AWS::IVS::ChannelType | ::String), "type", converter: AWS::IVS::Converters::ChannelType

    # Whether the channel is private (enabled for playback authorization).
    member authorized : ::Bool, "authorized"

    # Recording-configuration ARN. A valid ARN value here both specifies the
    # ARN and enables recording. If this is set to an empty string,
    # recording is disabled.
    member recording_configuration_arn : ::String, "recordingConfigurationArn"

    # Whether the channel allows insecure RTMP and SRT ingest. Default:
    # `false`.
    member insecure_ingest : ::Bool, "insecureIngest"

    # Optional transcode preset for the channel. This is selectable only for
    # `ADVANCED_HD` and `ADVANCED_SD` channel types. For those channel
    # types, the default `preset` is `HIGHER_BANDWIDTH_DELIVERY`. For other
    # channel types (`BASIC` and `STANDARD`), `preset` is the empty string
    # (`""`).
    member preset : (AWS::IVS::TranscodePreset | ::String), "preset", converter: AWS::IVS::Converters::TranscodePreset

    # Playback-restriction-policy ARN. A valid ARN value here both specifies
    # the ARN and enables playback restriction. If this is set to an empty
    # string, playback restriction policy is disabled.
    member playback_restriction_policy_arn : ::String, "playbackRestrictionPolicyArn"

    # Object specifying multitrack input configuration. Default: no
    # multitrack input configuration is specified.
    member multitrack_input_configuration : AWS::IVS::MultitrackInputConfiguration, "multitrackInputConfiguration"

    # Indicates which content-packaging format is used (MPEG-TS or fMP4). If
    # `multitrackInputConfiguration` is specified and `enabled` is `true`,
    # then `containerFormat` is required and must be set to
    # `FRAGMENTED_MP4`. Otherwise, `containerFormat` may be set to `TS` or
    # `FRAGMENTED_MP4`. Default: `TS`.
    member container_format : (AWS::IVS::ContainerFormat | ::String), "containerFormat", converter: AWS::IVS::Converters::ContainerFormat

    # ARN of the ad configuration associated with the channel.
    member ad_configuration_arn : ::String, "adConfigurationArn"

    # Failover-slate-configuration ARN. A valid ARN value here both
    # specifies the ARN and enables failover slate. If this is set to an
    # empty string, failover slate configuration is disabled.
    member failover_slate_configuration_arn : ::String, "failoverSlateConfigurationArn"

    define_shape_methods
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Object specifying the updated channel.
    member channel : AWS::IVS::Channel, "channel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateFailoverSlateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the failover slate configuration to be updated.
    member arn : ::String, "arn", required: true

    # Failover-slate-configuration name. The value does not need to be
    # unique.
    member name : ::String, "name"

    # Number of seconds of ingest interruption before the failover slate
    # activates. Default: `3`.
    member activation_threshold_seconds : ::Int32, "activationThresholdSeconds"

    # Minimum number of seconds that the failover slate displays after
    # activation. Default: `3`.
    member min_slate_display_seconds : ::Int32, "minSlateDisplaySeconds"

    # Maximum number of seconds that the failover slate displays. Default:
    # `60`.
    member max_slate_display_seconds : ::Int32, "maxSlateDisplaySeconds"

    define_shape_methods
  end

  class UpdateFailoverSlateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Object specifying the updated failover slate configuration.
    member failover_slate_configuration : AWS::IVS::FailoverSlateConfiguration, "failoverSlateConfiguration", required: true

    define_shape_methods
  end

  class UpdatePlaybackRestrictionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the playback-restriction-policy to be updated.
    member arn : ::String, "arn", required: true

    # A list of country codes that control geoblocking restriction. Allowed
    # values are the officially assigned [ISO 3166-1
    # alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) codes.
    # Default: All countries (an empty array).
    member allowed_countries : ::Array(::String), "allowedCountries"

    # A list of origin sites that control CORS restriction. Allowed values
    # are the same as valid values of the Origin header defined at
    # [https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin](https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Origin).
    # Default: All origins (an empty array).
    member allowed_origins : ::Array(::String), "allowedOrigins"

    # Whether channel playback is constrained by origin site. Default:
    # `false`.
    member enable_strict_origin_enforcement : ::Bool, "enableStrictOriginEnforcement"

    # Playback-restriction-policy name. The value does not need to be
    # unique.
    member name : ::String, "name"

    define_shape_methods
  end

  class UpdatePlaybackRestrictionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Object specifying the updated policy.
    member playback_restriction_policy : AWS::IVS::PlaybackRestrictionPolicy, "playbackRestrictionPolicy"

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

  # Object specifying a stream’s video configuration, as set up by the
  # broadcaster (usually in an encoder). This is part of the
  # IngestConfigurations object and the deprecated IngestConfiguration
  # object. It is used for monitoring stream health.
  class VideoConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Deprecated) Indicates to the decoder the requirements for decoding
    # the stream. For definitions of the valid values, see the H.264
    # specification. This is populated only when VideoConfiguration is part
    # of the deprecated IngestConfiguration; otherwise, this is an empty
    # string.
    member avc_profile : ::String, "avcProfile"

    # (Deprecated) Indicates the degree of required decoder performance for
    # a profile. Normally this is set automatically by the encoder. For
    # details, see the H.264 specification. This is populated only when
    # VideoConfiguration is part of the deprecated IngestConfiguration;
    # otherwise, this is an empty string.
    member avc_level : ::String, "avcLevel"

    # Codec used for the video encoding.
    member codec : ::String, "codec"

    # Software or hardware used to encode the video.
    member encoder : ::String, "encoder"

    # The expected ingest bitrate (bits per second). This is configured in
    # the encoder.
    member target_bitrate : ::Int64, "targetBitrate", default: 0_i64

    # The expected ingest framerate. This is configured in the encoder.
    member target_framerate : ::Int64, "targetFramerate", default: 0_i64

    # Video-resolution height in pixels.
    member video_height : ::Int64, "videoHeight", default: 0_i64

    # Video-resolution width in pixels.
    member video_width : ::Int64, "videoWidth", default: 0_i64

    # Indicates the degree of required decoder performance for a profile.
    # Normally this is set automatically by the encoder. When an AVC codec
    # is used, this field has the same value as `avcLevel`.
    member level : ::String, "level"

    # Name of the video track. If multitrack is not enabled, this is Track0
    # (the sole track).
    member track : ::String, "track"

    # Indicates to the decoder the requirements for decoding the stream.
    # When an AVC codec is used, this field has the same value as
    # `avcProfile`.
    member profile : ::String, "profile"

    define_shape_methods
  end
end
