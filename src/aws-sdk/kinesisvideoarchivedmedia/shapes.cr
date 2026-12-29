require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KinesisVideoArchivedMedia
  struct ClientLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Kinesis Video Streams has throttled the request because you have
  # exceeded a limit. Try making the call later. For information about
  # limits, see [Kinesis Video Streams
  # Limits](http://docs.aws.amazon.com/kinesisvideostreams/latest/dg/limits.html).
  class ClientLimitExceededException < ServiceError
    json_error ClientLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Describes the timestamp range and timestamp origin of a range of
  # fragments.
  #
  # Fragments that have duplicate producer timestamps are deduplicated. This
  # means that if producers are producing a stream of fragments with
  # producer timestamps that are approximately equal to the true clock time,
  # the clip will contain all of the fragments within the requested
  # timestamp range. If some fragments are ingested within the same time
  # range and very different points in time, only the oldest ingested
  # collection of fragments are returned.
  class ClipFragmentSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The origin of the timestamps to use (Server or Producer).
    member fragment_selector_type : (AWS::KinesisVideoArchivedMedia::ClipFragmentSelectorType | ::String), "FragmentSelectorType", converter: AWS::KinesisVideoArchivedMedia::Converters::ClipFragmentSelectorType, required: true

    # **Required.**
    # The range of timestamps to return.
    member timestamp_range : AWS::KinesisVideoArchivedMedia::ClipTimestampRange, "TimestampRange", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::ClipFragmentSelectorType, ClipFragmentSelectorType,
    {ProducerTimestamp, "PRODUCER_TIMESTAMP", ""},
    {ServerTimestamp, "SERVER_TIMESTAMP", ""},
  )

  # The range of timestamps for which to return fragments.
  class ClipTimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The starting timestamp in the range of timestamps for which to return
    # fragments.
    #
    # Only fragments that start exactly at or after `StartTimestamp` are
    # included in the session. Fragments that start before `StartTimestamp`
    # and continue past it aren't included in the session. If
    # `FragmentSelectorType` is `SERVER_TIMESTAMP`, the `StartTimestamp`
    # must be later than the stream head.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end of the timestamp range for the requested media.
    #
    # This value must be within 24 hours of the specified `StartTimestamp`,
    # and it must be later than the `StartTimestamp` value. If
    # `FragmentSelectorType` for the request is `SERVER_TIMESTAMP`, this
    # value must be in the past.
    #
    # This value is inclusive. The `EndTimestamp` is compared to the
    # (starting) timestamp of the fragment. Fragments that start before the
    # `EndTimestamp` value and continue past it are included in the session.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::ContainerFormat, ContainerFormat,
    {FragmentedMp4, "FRAGMENTED_MP4", ""},
    {MpegTs, "MPEG_TS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::DASHDisplayFragmentNumber, DASHDisplayFragmentNumber,
    {Always, "ALWAYS", ""},
    {Never, "NEVER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::DASHDisplayFragmentTimestamp, DASHDisplayFragmentTimestamp,
    {Always, "ALWAYS", ""},
    {Never, "NEVER", ""},
  )

  # Contains the range of timestamps for the requested media, and the source
  # of the timestamps.
  class DASHFragmentSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The source of the timestamps for the requested media.
    #
    # When `FragmentSelectorType` is set to `PRODUCER_TIMESTAMP` and
    # GetDASHStreamingSessionURLInput$PlaybackMode is `ON_DEMAND` or
    # `LIVE_REPLAY`, the first fragment ingested with a producer timestamp
    # within the specified FragmentSelector$TimestampRange is included in
    # the media playlist. In addition, the fragments with producer
    # timestamps within the `TimestampRange` ingested immediately following
    # the first fragment (up to the
    # GetDASHStreamingSessionURLInput$MaxManifestFragmentResults value) are
    # included.
    #
    # Fragments that have duplicate producer timestamps are deduplicated.
    # This means that if producers are producing a stream of fragments with
    # producer timestamps that are approximately equal to the true clock
    # time, the MPEG-DASH manifest will contain all of the fragments within
    # the requested timestamp range. If some fragments are ingested within
    # the same time range and very different points in time, only the oldest
    # ingested collection of fragments are returned.
    #
    # When `FragmentSelectorType` is set to `PRODUCER_TIMESTAMP` and
    # GetDASHStreamingSessionURLInput$PlaybackMode is `LIVE`, the producer
    # timestamps are used in the MP4 fragments and for deduplication. But
    # the most recently ingested fragments based on server timestamps are
    # included in the MPEG-DASH manifest. This means that even if fragments
    # ingested in the past have producer timestamps with values now, they
    # are not included in the HLS media playlist.
    #
    # The default is `SERVER_TIMESTAMP`.
    member fragment_selector_type : (AWS::KinesisVideoArchivedMedia::DASHFragmentSelectorType | ::String), "FragmentSelectorType", converter: AWS::KinesisVideoArchivedMedia::Converters::DASHFragmentSelectorType

    # The start and end of the timestamp range for the requested media.
    #
    # This value should not be present if `PlaybackType` is `LIVE`.
    member timestamp_range : AWS::KinesisVideoArchivedMedia::DASHTimestampRange, "TimestampRange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::DASHFragmentSelectorType, DASHFragmentSelectorType,
    {ProducerTimestamp, "PRODUCER_TIMESTAMP", ""},
    {ServerTimestamp, "SERVER_TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::DASHPlaybackMode, DASHPlaybackMode,
    {Live, "LIVE", ""},
    {LiveReplay, "LIVE_REPLAY", ""},
    {OnDemand, "ON_DEMAND", ""},
  )

  # The start and end of the timestamp range for the requested media.
  #
  # This value should not be present if `PlaybackType` is `LIVE`.
  #
  # The values in `DASHimestampRange` are inclusive. Fragments that start
  # exactly at or after the start time are included in the session.
  # Fragments that start before the start time and continue past it are not
  # included in the session.
  class DASHTimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start of the timestamp range for the requested media.
    #
    # If the `DASHTimestampRange` value is specified, the `StartTimestamp`
    # value is required.
    #
    # Only fragments that start exactly at or after `StartTimestamp` are
    # included in the session. Fragments that start before `StartTimestamp`
    # and continue past it aren't included in the session. If
    # `FragmentSelectorType` is `SERVER_TIMESTAMP`, the `StartTimestamp`
    # must be later than the stream head.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The end of the timestamp range for the requested media. This value
    # must be within 24 hours of the specified `StartTimestamp`, and it must
    # be later than the `StartTimestamp` value.
    #
    # If `FragmentSelectorType` for the request is `SERVER_TIMESTAMP`, this
    # value must be in the past.
    #
    # The `EndTimestamp` value is required for `ON_DEMAND` mode, but
    # optional for `LIVE_REPLAY` mode. If the `EndTimestamp` is not set for
    # `LIVE_REPLAY` mode then the session will continue to include newly
    # ingested fragments until the session expires.
    #
    # **Note:**
    #
    # This value is inclusive. The `EndTimestamp` is compared to the
    # (starting) timestamp of the fragment. Fragments that start before the
    # `EndTimestamp` value and continue past it are included in the session.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::Format, Format,
    {Jpeg, "JPEG", ""},
    {Png, "PNG", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::FormatConfigKey, FormatConfigKey,
    {JpegQuality, "JPEGQuality", ""},
  )

  # Represents a segment of video or other time-delimited data.
  class Fragment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the fragment. This value monotonically
    # increases based on the ingestion order.
    member fragment_number : ::String, "FragmentNumber"

    # The total fragment size, including information about the fragment and
    # contained media data.
    member fragment_size_in_bytes : ::Int64, "FragmentSizeInBytes", default: 0_i64

    # The timestamp from the producer corresponding to the fragment.
    member producer_timestamp : ::Time, "ProducerTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp from the Amazon Web Services server corresponding to the
    # fragment.
    member server_timestamp : ::Time, "ServerTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The playback duration or other time value associated with the
    # fragment.
    member fragment_length_in_milliseconds : ::Int64, "FragmentLengthInMilliseconds", default: 0_i64

    define_shape_methods
  end

  # Describes the timestamp range and timestamp origin of a range of
  # fragments.
  #
  # Only fragments with a start timestamp greater than or equal to the given
  # start time and less than or equal to the end time are returned. For
  # example, if a stream contains fragments with the following start
  # timestamps:
  #
  # - 00:00:00
  # - 00:00:02
  # - 00:00:04
  # - 00:00:06
  #
  # A fragment selector range with a start time of 00:00:01 and end time of
  # 00:00:04 would return the fragments with start times of 00:00:02 and
  # 00:00:04.
  class FragmentSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The origin of the timestamps to use (Server or Producer).
    member fragment_selector_type : (AWS::KinesisVideoArchivedMedia::FragmentSelectorType | ::String), "FragmentSelectorType", converter: AWS::KinesisVideoArchivedMedia::Converters::FragmentSelectorType, required: true

    # **Required.**
    # The range of timestamps to return.
    member timestamp_range : AWS::KinesisVideoArchivedMedia::TimestampRange, "TimestampRange", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::FragmentSelectorType, FragmentSelectorType,
    {ProducerTimestamp, "PRODUCER_TIMESTAMP", ""},
    {ServerTimestamp, "SERVER_TIMESTAMP", ""},
  )

  class GetClipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream for which to retrieve the media clip.
    #
    # You must specify either the StreamName or the StreamARN.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream for which to retrieve the
    # media clip.
    #
    # You must specify either the StreamName or the StreamARN.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # The time range of the requested clip and the source of the timestamps.
    member clip_fragment_selector : AWS::KinesisVideoArchivedMedia::ClipFragmentSelector, "ClipFragmentSelector", required: true

    define_shape_methods
  end

  class GetClipResponse
    include ::JSON::Serializable

    # The content type of the media in the requested clip.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # Traditional MP4 file that contains the media clip from the specified
    # video stream. The output will contain the first 100 MB or the first
    # 200 fragments from the specified start timestamp. For more
    # information, see [Kinesis Video Streams
    # Limits](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/limits.html).
    @[::JSON::Field(key: "Payload", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @payload : ::IO? = nil
    define_field_accessors(payload, ::IO)

    def initialize(
      @content_type : ::String? = nil,
      @payload : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.payload = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.payload = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end
  end

  class GetDASHStreamingSessionURLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream for which to retrieve the MPEG-DASH manifest
    # URL.
    #
    # You must specify either the `StreamName` or the `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream for which to retrieve the
    # MPEG-DASH manifest URL.
    #
    # You must specify either the `StreamName` or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    # Whether to retrieve live, live replay, or archived, on-demand data.
    #
    # Features of the three types of sessions include the following:
    #
    # - **`LIVE`**: For sessions of this type, the MPEG-DASH manifest is
    #   continually updated with the latest fragments as they become
    #   available. We recommend that the media player retrieve a new
    #   manifest on a one-second interval. When this type of session is
    #   played in a media player, the user interface typically displays a
    #   "live" notification, with no scrubber control for choosing the
    #   position in the playback window to display. In `LIVE` mode, the
    #   newest available fragments are included in an MPEG-DASH manifest,
    #   even if there is a gap between fragments (that is, if a fragment is
    #   missing). A gap like this might cause a media player to halt or
    #   cause a jump in playback. In this mode, fragments are not added to
    #   the MPEG-DASH manifest if they are older than the newest fragment in
    #   the playlist. If the missing fragment becomes available after a
    #   subsequent fragment is added to the manifest, the older fragment is
    #   not added, and the gap is not filled.
    # - **`LIVE_REPLAY`**: For sessions of this type, the MPEG-DASH manifest
    #   is updated similarly to how it is updated for `LIVE` mode except
    #   that it starts by including fragments from a given start time.
    #   Instead of fragments being added as they are ingested, fragments are
    #   added as the duration of the next fragment elapses. For example, if
    #   the fragments in the session are two seconds long, then a new
    #   fragment is added to the manifest every two seconds. This mode is
    #   useful to be able to start playback from when an event is detected
    #   and continue live streaming media that has not yet been ingested as
    #   of the time of the session creation. This mode is also useful to
    #   stream previously archived media without being limited by the 1,000
    #   fragment limit in the `ON_DEMAND` mode.
    # - **`ON_DEMAND`**: For sessions of this type, the MPEG-DASH manifest
    #   contains all the fragments for the session, up to the number that is
    #   specified in `MaxManifestFragmentResults`. The manifest must be
    #   retrieved only once for each session. When this type of session is
    #   played in a media player, the user interface typically displays a
    #   scrubber control for choosing the position in the playback window to
    #   display.
    #
    # In all playback modes, if `FragmentSelectorType` is
    # `PRODUCER_TIMESTAMP`, and if there are multiple fragments with the
    # same start timestamp, the fragment that has the larger fragment number
    # (that is, the newer fragment) is included in the MPEG-DASH manifest.
    # The other fragments are not included. Fragments that have different
    # timestamps but have overlapping durations are still included in the
    # MPEG-DASH manifest. This can lead to unexpected behavior in the media
    # player.
    #
    # The default is `LIVE`.
    member playback_mode : (AWS::KinesisVideoArchivedMedia::DASHPlaybackMode | ::String), "PlaybackMode", converter: AWS::KinesisVideoArchivedMedia::Converters::DASHPlaybackMode

    # Per the MPEG-DASH specification, the wall-clock time of fragments in
    # the manifest file can be derived using attributes in the manifest
    # itself. However, typically, MPEG-DASH compatible media players do not
    # properly handle gaps in the media timeline. Kinesis Video Streams
    # adjusts the media timeline in the manifest file to enable playback of
    # media with discontinuities. Therefore, the wall-clock time derived
    # from the manifest file may be inaccurate. If DisplayFragmentTimestamp
    # is set to `ALWAYS`, the accurate fragment timestamp is added to each S
    # element in the manifest file with the attribute name “kvs:ts”. A
    # custom MPEG-DASH media player is necessary to leverage this custom
    # attribute.
    #
    # The default value is `NEVER`. When DASHFragmentSelector is
    # `SERVER_TIMESTAMP`, the timestamps will be the server start
    # timestamps. Similarly, when DASHFragmentSelector is
    # `PRODUCER_TIMESTAMP`, the timestamps will be the producer start
    # timestamps.
    member display_fragment_timestamp : (AWS::KinesisVideoArchivedMedia::DASHDisplayFragmentTimestamp | ::String), "DisplayFragmentTimestamp", converter: AWS::KinesisVideoArchivedMedia::Converters::DASHDisplayFragmentTimestamp

    # Fragments are identified in the manifest file based on their sequence
    # number in the session. If DisplayFragmentNumber is set to `ALWAYS`,
    # the Kinesis Video Streams fragment number is added to each S element
    # in the manifest file with the attribute name “kvs:fn”. These
    # fragment numbers can be used for logging or for use with other APIs
    # (e.g. `GetMedia` and `GetMediaForFragmentList`). A custom MPEG-DASH
    # media player is necessary to leverage these this custom attribute.
    #
    # The default value is `NEVER`.
    member display_fragment_number : (AWS::KinesisVideoArchivedMedia::DASHDisplayFragmentNumber | ::String), "DisplayFragmentNumber", converter: AWS::KinesisVideoArchivedMedia::Converters::DASHDisplayFragmentNumber

    # The time range of the requested fragment and the source of the
    # timestamps.
    #
    # This parameter is required if `PlaybackMode` is `ON_DEMAND` or
    # `LIVE_REPLAY`. This parameter is optional if PlaybackMode is `LIVE`.
    # If `PlaybackMode` is `LIVE`, the `FragmentSelectorType` can be set,
    # but the `TimestampRange` should not be set. If `PlaybackMode` is
    # `ON_DEMAND` or `LIVE_REPLAY`, both `FragmentSelectorType` and
    # `TimestampRange` must be set.
    member dash_fragment_selector : AWS::KinesisVideoArchivedMedia::DASHFragmentSelector, "DASHFragmentSelector"

    # The time in seconds until the requested session expires. This value
    # can be between 300 (5 minutes) and 43200 (12 hours).
    #
    # When a session expires, no new calls to `GetDashManifest`,
    # `GetMP4InitFragment`, or `GetMP4MediaFragment` can be made for that
    # session.
    #
    # The default is 300 (5 minutes).
    member expires : ::Int32, "Expires"

    # The maximum number of fragments that are returned in the MPEG-DASH
    # manifest.
    #
    # When the `PlaybackMode` is `LIVE`, the most recent fragments are
    # returned up to this value. When the `PlaybackMode` is `ON_DEMAND`, the
    # oldest fragments are returned, up to this maximum number.
    #
    # When there are a higher number of fragments available in a live
    # MPEG-DASH manifest, video players often buffer content before starting
    # playback. Increasing the buffer size increases the playback latency,
    # but it decreases the likelihood that rebuffering will occur during
    # playback. We recommend that a live MPEG-DASH manifest have a minimum
    # of 3 fragments and a maximum of 10 fragments.
    #
    # The default is 5 fragments if `PlaybackMode` is `LIVE` or
    # `LIVE_REPLAY`, and 1,000 if `PlaybackMode` is `ON_DEMAND`.
    #
    # The maximum value of 1,000 fragments corresponds to more than 16
    # minutes of video on streams with 1-second fragments, and more than 2
    # 1/2 hours of video on streams with 10-second fragments.
    member max_manifest_fragment_results : ::Int64, "MaxManifestFragmentResults"

    define_shape_methods
  end

  class GetDASHStreamingSessionURLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL (containing the session token) that a media player can use to
    # retrieve the MPEG-DASH manifest.
    member dash_streaming_session_url : ::String, "DASHStreamingSessionURL"

    define_shape_methods
  end

  class GetHLSStreamingSessionURLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream for which to retrieve the HLS master playlist
    # URL.
    #
    # You must specify either the `StreamName` or the `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream for which to retrieve the
    # HLS master playlist URL.
    #
    # You must specify either the `StreamName` or the `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    # Whether to retrieve live, live replay, or archived, on-demand data.
    #
    # Features of the three types of sessions include the following:
    #
    # - **`LIVE`**: For sessions of this type, the HLS media playlist is
    #   continually updated with the latest fragments as they become
    #   available. We recommend that the media player retrieve a new
    #   playlist on a one-second interval. When this type of session is
    #   played in a media player, the user interface typically displays a
    #   "live" notification, with no scrubber control for choosing the
    #   position in the playback window to display. In `LIVE` mode, the
    #   newest available fragments are included in an HLS media playlist,
    #   even if there is a gap between fragments (that is, if a fragment is
    #   missing). A gap like this might cause a media player to halt or
    #   cause a jump in playback. In this mode, fragments are not added to
    #   the HLS media playlist if they are older than the newest fragment in
    #   the playlist. If the missing fragment becomes available after a
    #   subsequent fragment is added to the playlist, the older fragment is
    #   not added, and the gap is not filled.
    # - **`LIVE_REPLAY`**: For sessions of this type, the HLS media playlist
    #   is updated similarly to how it is updated for `LIVE` mode except
    #   that it starts by including fragments from a given start time.
    #   Instead of fragments being added as they are ingested, fragments are
    #   added as the duration of the next fragment elapses. For example, if
    #   the fragments in the session are two seconds long, then a new
    #   fragment is added to the media playlist every two seconds. This mode
    #   is useful to be able to start playback from when an event is
    #   detected and continue live streaming media that has not yet been
    #   ingested as of the time of the session creation. This mode is also
    #   useful to stream previously archived media without being limited by
    #   the 1,000 fragment limit in the `ON_DEMAND` mode.
    # - **`ON_DEMAND`**: For sessions of this type, the HLS media playlist
    #   contains all the fragments for the session, up to the number that is
    #   specified in `MaxMediaPlaylistFragmentResults`. The playlist must be
    #   retrieved only once for each session. When this type of session is
    #   played in a media player, the user interface typically displays a
    #   scrubber control for choosing the position in the playback window to
    #   display.
    #
    # In all playback modes, if `FragmentSelectorType` is
    # `PRODUCER_TIMESTAMP`, and if there are multiple fragments with the
    # same start timestamp, the fragment that has the largest fragment
    # number (that is, the newest fragment) is included in the HLS media
    # playlist. The other fragments are not included. Fragments that have
    # different timestamps but have overlapping durations are still included
    # in the HLS media playlist. This can lead to unexpected behavior in the
    # media player.
    #
    # The default is `LIVE`.
    member playback_mode : (AWS::KinesisVideoArchivedMedia::HLSPlaybackMode | ::String), "PlaybackMode", converter: AWS::KinesisVideoArchivedMedia::Converters::HLSPlaybackMode

    # The time range of the requested fragment and the source of the
    # timestamps.
    #
    # This parameter is required if `PlaybackMode` is `ON_DEMAND` or
    # `LIVE_REPLAY`. This parameter is optional if PlaybackMode is `LIVE`.
    # If `PlaybackMode` is `LIVE`, the `FragmentSelectorType` can be set,
    # but the `TimestampRange` should not be set. If `PlaybackMode` is
    # `ON_DEMAND` or `LIVE_REPLAY`, both `FragmentSelectorType` and
    # `TimestampRange` must be set.
    member hls_fragment_selector : AWS::KinesisVideoArchivedMedia::HLSFragmentSelector, "HLSFragmentSelector"

    # Specifies which format should be used for packaging the media.
    # Specifying the `FRAGMENTED_MP4` container format packages the media
    # into MP4 fragments (fMP4 or CMAF). This is the recommended packaging
    # because there is minimal packaging overhead. The other container
    # format option is `MPEG_TS`. HLS has supported MPEG TS chunks since it
    # was released and is sometimes the only supported packaging on older
    # HLS players. MPEG TS typically has a 5-25 percent packaging overhead.
    # This means MPEG TS typically requires 5-25 percent more bandwidth and
    # cost than fMP4.
    #
    # The default is `FRAGMENTED_MP4`.
    member container_format : (AWS::KinesisVideoArchivedMedia::ContainerFormat | ::String), "ContainerFormat", converter: AWS::KinesisVideoArchivedMedia::Converters::ContainerFormat

    # Specifies when flags marking discontinuities between fragments are
    # added to the media playlists.
    #
    # Media players typically build a timeline of media content to play,
    # based on the timestamps of each fragment. This means that if there is
    # any overlap or gap between fragments (as is typical if
    # HLSFragmentSelector is set to `SERVER_TIMESTAMP`), the media player
    # timeline will also have small gaps between fragments in some places,
    # and will overwrite frames in other places. Gaps in the media player
    # timeline can cause playback to stall and overlaps can cause playback
    # to be jittery. When there are discontinuity flags between fragments,
    # the media player is expected to reset the timeline, resulting in the
    # next fragment being played immediately after the previous fragment.
    #
    # The following modes are supported:
    #
    # - `ALWAYS`: a discontinuity marker is placed between every fragment in
    #   the HLS media playlist. It is recommended to use a value of `ALWAYS`
    #   if the fragment timestamps are not accurate.
    # - `NEVER`: no discontinuity markers are placed anywhere. It is
    #   recommended to use a value of `NEVER` to ensure the media player
    #   timeline most accurately maps to the producer timestamps.
    # - `ON_DISCONTINUITY`: a discontinuity marker is placed between
    #   fragments that have a gap or overlap of more than 50 milliseconds.
    #   For most playback scenarios, it is recommended to use a value of
    #   `ON_DISCONTINUITY` so that the media player timeline is only reset
    #   when there is a significant issue with the media timeline (e.g. a
    #   missing fragment).
    #
    # The default is `ALWAYS` when HLSFragmentSelector is set to
    # `SERVER_TIMESTAMP`, and `NEVER` when it is set to
    # `PRODUCER_TIMESTAMP`.
    member discontinuity_mode : (AWS::KinesisVideoArchivedMedia::HLSDiscontinuityMode | ::String), "DiscontinuityMode", converter: AWS::KinesisVideoArchivedMedia::Converters::HLSDiscontinuityMode

    # Specifies when the fragment start timestamps should be included in the
    # HLS media playlist. Typically, media players report the playhead
    # position as a time relative to the start of the first fragment in the
    # playback session. However, when the start timestamps are included in
    # the HLS media playlist, some media players might report the current
    # playhead as an absolute time based on the fragment timestamps. This
    # can be useful for creating a playback experience that shows viewers
    # the wall-clock time of the media.
    #
    # The default is `NEVER`. When HLSFragmentSelector is
    # `SERVER_TIMESTAMP`, the timestamps will be the server start
    # timestamps. Similarly, when HLSFragmentSelector is
    # `PRODUCER_TIMESTAMP`, the timestamps will be the producer start
    # timestamps.
    member display_fragment_timestamp : (AWS::KinesisVideoArchivedMedia::HLSDisplayFragmentTimestamp | ::String), "DisplayFragmentTimestamp", converter: AWS::KinesisVideoArchivedMedia::Converters::HLSDisplayFragmentTimestamp

    # The time in seconds until the requested session expires. This value
    # can be between 300 (5 minutes) and 43200 (12 hours).
    #
    # When a session expires, no new calls to `GetHLSMasterPlaylist`,
    # `GetHLSMediaPlaylist`, `GetMP4InitFragment`, `GetMP4MediaFragment`, or
    # `GetTSFragment` can be made for that session.
    #
    # The default is 300 (5 minutes).
    member expires : ::Int32, "Expires"

    # The maximum number of fragments that are returned in the HLS media
    # playlists.
    #
    # When the `PlaybackMode` is `LIVE`, the most recent fragments are
    # returned up to this value. When the `PlaybackMode` is `ON_DEMAND`, the
    # oldest fragments are returned, up to this maximum number.
    #
    # When there are a higher number of fragments available in a live HLS
    # media playlist, video players often buffer content before starting
    # playback. Increasing the buffer size increases the playback latency,
    # but it decreases the likelihood that rebuffering will occur during
    # playback. We recommend that a live HLS media playlist have a minimum
    # of 3 fragments and a maximum of 10 fragments.
    #
    # The default is 5 fragments if `PlaybackMode` is `LIVE` or
    # `LIVE_REPLAY`, and 1,000 if `PlaybackMode` is `ON_DEMAND`.
    #
    # The maximum value of 5,000 fragments corresponds to more than 80
    # minutes of video on streams with 1-second fragments, and more than 13
    # hours of video on streams with 10-second fragments.
    member max_media_playlist_fragment_results : ::Int64, "MaxMediaPlaylistFragmentResults"

    define_shape_methods
  end

  class GetHLSStreamingSessionURLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL (containing the session token) that a media player can use to
    # retrieve the HLS master playlist.
    member hls_streaming_session_url : ::String, "HLSStreamingSessionURL"

    define_shape_methods
  end

  class GetImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to retrieve the images. You must
    # specify either the `StreamName` or the `StreamARN`.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream from which to retrieve
    # the images. You must specify either the `StreamName` or the
    # `StreamARN`.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # The origin of the Server or Producer timestamps to use to generate the
    # images.
    member image_selector_type : (AWS::KinesisVideoArchivedMedia::ImageSelectorType | ::String), "ImageSelectorType", converter: AWS::KinesisVideoArchivedMedia::Converters::ImageSelectorType, required: true

    # **Required.**
    # The starting point from which the images should be generated. This
    # `StartTimestamp` must be within an inclusive range of timestamps for
    # an image to be returned.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end timestamp for the range of images to be generated. If the time
    # range between `StartTimestamp` and `EndTimestamp` is more than 300
    # seconds above `StartTimestamp`, you will receive an
    # `IllegalArgumentException`.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time interval in milliseconds (ms) at which the images need to be
    # generated from the stream. The minimum value that can be provided is
    # 200 ms (5 images per second). If the timestamp range is less than the
    # sampling interval, the image from the `startTimestamp` will be
    # returned if available.
    member sampling_interval : ::Int32, "SamplingInterval"

    # **Required.**
    # The format that will be used to encode the image.
    member format : (AWS::KinesisVideoArchivedMedia::Format | ::String), "Format", converter: AWS::KinesisVideoArchivedMedia::Converters::Format, required: true

    # The list of a key-value pair structure that contains extra parameters
    # that can be applied when the image is generated. The `FormatConfig`
    # key is the `JPEGQuality`, which indicates the JPEG quality key to be
    # used to generate the image. The `FormatConfig` value accepts ints from
    # 1 to 100. If the value is 1, the image will be generated with less
    # quality and the best compression. If the value is 100, the image will
    # be generated with the best quality and less compression. If no value
    # is provided, the default value of the `JPEGQuality` key will be set to
    # 80.
    member format_config : ::Hash((AWS::KinesisVideoArchivedMedia::FormatConfigKey | ::String), ::String), "FormatConfig", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::KinesisVideoArchivedMedia::FormatConfigKey, AWS::JSON::IdentityConverter(::String))

    # The width of the output image that is used in conjunction with the
    # `HeightPixels` parameter. When both `WidthPixels` and `HeightPixels`
    # parameters are provided, the image will be stretched to fit the
    # specified aspect ratio. If only the `WidthPixels` parameter is
    # provided or if only the `HeightPixels` is provided, a
    # `ValidationException` will be thrown. If neither parameter is
    # provided, the original image size from the stream will be returned.
    member width_pixels : ::Int32, "WidthPixels"

    # The height of the output image that is used in conjunction with the
    # `WidthPixels` parameter. When both `HeightPixels` and `WidthPixels`
    # parameters are provided, the image will be stretched to fit the
    # specified aspect ratio. If only the `HeightPixels` parameter is
    # provided, its original aspect ratio will be used to calculate the
    # `WidthPixels` ratio. If neither parameter is provided, the original
    # image size will be returned.
    member height_pixels : ::Int32, "HeightPixels"

    # The maximum number of images to be returned by the API.
    #
    # **Note:**
    #
    # The default limit is 25 images per API response. Providing a
    # `MaxResults` greater than this value will result in a page size of 25.
    # Any additional results will be paginated.
    member max_results : ::Int64, "MaxResults"

    # A token that specifies where to start paginating the next set of
    # Images. This is the `GetImages:NextToken` from a previously truncated
    # response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of images generated from the video stream. If there is no
    # media available for the given timestamp, the `NO_MEDIA` error will be
    # listed in the output. If an error occurs while the image is being
    # generated, the `MEDIA_ERROR` will be listed in the output as the cause
    # of the missing image.
    member images : ::Array(AWS::KinesisVideoArchivedMedia::Image), "Images"

    # The encrypted token that was used in the request to get more images.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetMediaForFragmentListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to retrieve fragment media. Specify
    # either this parameter or the `StreamARN` parameter.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream from which to retrieve
    # fragment media. Specify either this parameter or the `StreamName`
    # parameter.
    member stream_arn : ::String, "StreamARN"

    # **Required.**
    # A list of the numbers of fragments for which to retrieve media. You
    # retrieve these values with ListFragments.
    member fragments : ::Array(::String), "Fragments", required: true

    define_shape_methods
  end

  class GetMediaForFragmentListResponse
    include ::JSON::Serializable

    # The content type of the requested media.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The payload that Kinesis Video Streams returns is a sequence of chunks
    # from the specified stream. For information about the chunks, see
    # [PutMedia](http://docs.aws.amazon.com/kinesisvideostreams/latest/dg/API_dataplane_PutMedia.html).
    # The chunks that Kinesis Video Streams returns in the
    # `GetMediaForFragmentList` call also include the following additional
    # Matroska (MKV) tags:
    #
    # - AWS_KINESISVIDEO_FRAGMENT_NUMBER - Fragment number returned in the
    #   chunk.
    # - AWS_KINESISVIDEO_SERVER_SIDE_TIMESTAMP - Server-side timestamp of
    #   the fragment.
    # - AWS_KINESISVIDEO_PRODUCER_SIDE_TIMESTAMP - Producer-side timestamp
    #   of the fragment.
    #
    # The following tags will be included if an exception occurs:
    #
    # - AWS_KINESISVIDEO_FRAGMENT_NUMBER - The number of the fragment that
    #   threw the exception
    # - AWS_KINESISVIDEO_EXCEPTION_ERROR_CODE - The integer code of the
    # - AWS_KINESISVIDEO_EXCEPTION_MESSAGE - A text description of the
    #   exception
    @[::JSON::Field(key: "Payload", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @payload : ::IO? = nil
    define_field_accessors(payload, ::IO)

    def initialize(
      @content_type : ::String? = nil,
      @payload : ::IO? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.payload = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.payload = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::HLSDiscontinuityMode, HLSDiscontinuityMode,
    {Always, "ALWAYS", ""},
    {Never, "NEVER", ""},
    {OnDiscontinuity, "ON_DISCONTINUITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::HLSDisplayFragmentTimestamp, HLSDisplayFragmentTimestamp,
    {Always, "ALWAYS", ""},
    {Never, "NEVER", ""},
  )

  # Contains the range of timestamps for the requested media, and the source
  # of the timestamps.
  class HLSFragmentSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The source of the timestamps for the requested media.
    #
    # When `FragmentSelectorType` is set to `PRODUCER_TIMESTAMP` and
    # GetHLSStreamingSessionURLInput$PlaybackMode is `ON_DEMAND` or
    # `LIVE_REPLAY`, the first fragment ingested with a producer timestamp
    # within the specified FragmentSelector$TimestampRange is included in
    # the media playlist. In addition, the fragments with producer
    # timestamps within the `TimestampRange` ingested immediately following
    # the first fragment (up to the
    # GetHLSStreamingSessionURLInput$MaxMediaPlaylistFragmentResults value)
    # are included.
    #
    # Fragments that have duplicate producer timestamps are deduplicated.
    # This means that if producers are producing a stream of fragments with
    # producer timestamps that are approximately equal to the true clock
    # time, the HLS media playlists will contain all of the fragments within
    # the requested timestamp range. If some fragments are ingested within
    # the same time range and very different points in time, only the oldest
    # ingested collection of fragments are returned.
    #
    # When `FragmentSelectorType` is set to `PRODUCER_TIMESTAMP` and
    # GetHLSStreamingSessionURLInput$PlaybackMode is `LIVE`, the producer
    # timestamps are used in the MP4 fragments and for deduplication. But
    # the most recently ingested fragments based on server timestamps are
    # included in the HLS media playlist. This means that even if fragments
    # ingested in the past have producer timestamps with values now, they
    # are not included in the HLS media playlist.
    #
    # The default is `SERVER_TIMESTAMP`.
    member fragment_selector_type : (AWS::KinesisVideoArchivedMedia::HLSFragmentSelectorType | ::String), "FragmentSelectorType", converter: AWS::KinesisVideoArchivedMedia::Converters::HLSFragmentSelectorType

    # The start and end of the timestamp range for the requested media.
    #
    # This value should not be present if `PlaybackType` is `LIVE`.
    member timestamp_range : AWS::KinesisVideoArchivedMedia::HLSTimestampRange, "TimestampRange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::HLSFragmentSelectorType, HLSFragmentSelectorType,
    {ProducerTimestamp, "PRODUCER_TIMESTAMP", ""},
    {ServerTimestamp, "SERVER_TIMESTAMP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::HLSPlaybackMode, HLSPlaybackMode,
    {Live, "LIVE", ""},
    {LiveReplay, "LIVE_REPLAY", ""},
    {OnDemand, "ON_DEMAND", ""},
  )

  # The start and end of the timestamp range for the requested media.
  #
  # This value should not be present if `PlaybackType` is `LIVE`.
  class HLSTimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start of the timestamp range for the requested media.
    #
    # If the `HLSTimestampRange` value is specified, the `StartTimestamp`
    # value is required.
    #
    # Only fragments that start exactly at or after `StartTimestamp` are
    # included in the session. Fragments that start before `StartTimestamp`
    # and continue past it aren't included in the session. If
    # `FragmentSelectorType` is `SERVER_TIMESTAMP`, the `StartTimestamp`
    # must be later than the stream head.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The end of the timestamp range for the requested media. This value
    # must be within 24 hours of the specified `StartTimestamp`, and it must
    # be later than the `StartTimestamp` value.
    #
    # If `FragmentSelectorType` for the request is `SERVER_TIMESTAMP`, this
    # value must be in the past.
    #
    # The `EndTimestamp` value is required for `ON_DEMAND` mode, but
    # optional for `LIVE_REPLAY` mode. If the `EndTimestamp` is not set for
    # `LIVE_REPLAY` mode then the session will continue to include newly
    # ingested fragments until the session expires.
    #
    # **Note:**
    #
    # This value is inclusive. The `EndTimestamp` is compared to the
    # (starting) timestamp of the fragment. Fragments that start before the
    # `EndTimestamp` value and continue past it are included in the session.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A structure that contains the `Timestamp`, `Error`, and `ImageContent`.
  class Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An attribute of the `Image` object that is used to extract an image
    # from the video stream. This field is used to manage gaps on images or
    # to better understand the pagination window.
    member time_stamp : ::Time, "TimeStamp", converter: AWS::JSON::EpochSecondsConverter

    # The error message shown when the image for the provided timestamp was
    # not extracted due to a non-tryable error. An error will be returned
    # if:
    #
    # - There is no media that exists for the specified `Timestamp`.
    #
    # - The media for the specified time does not allow an image to be
    #   extracted. In this case the media is audio only, or the incorrect
    #   media has been ingested.
    member error : (AWS::KinesisVideoArchivedMedia::ImageError | ::String), "Error", converter: AWS::KinesisVideoArchivedMedia::Converters::ImageError

    # An attribute of the `Image` object that is Base64 encoded.
    member image_content : ::String, "ImageContent"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::ImageError, ImageError,
    {NoMedia, "NO_MEDIA", ""},
    {MediaError, "MEDIA_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KinesisVideoArchivedMedia::ImageSelectorType, ImageSelectorType,
    {ProducerTimestamp, "PRODUCER_TIMESTAMP", ""},
    {ServerTimestamp, "SERVER_TIMESTAMP", ""},
  )

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A specified parameter exceeds its restrictions, is not supported, or
  # can't be used.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidCodecPrivateDataExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The codec private data in at least one of the tracks of the video stream
  # is not valid for this operation.
  class InvalidCodecPrivateDataException < ServiceError
    json_error InvalidCodecPrivateDataExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidMediaFrameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more frames in the requested clip could not be parsed based on
  # the specified codec.
  class InvalidMediaFrameException < ServiceError
    json_error InvalidMediaFrameExceptionPayload, message: message, message_key: "Message"
  end

  class ListFragmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the stream from which to retrieve a fragment list. Specify
    # either this parameter or the `StreamARN` parameter.
    member stream_name : ::String, "StreamName"

    # The Amazon Resource Name (ARN) of the stream from which to retrieve a
    # fragment list. Specify either this parameter or the `StreamName`
    # parameter.
    member stream_arn : ::String, "StreamARN"

    # The total number of fragments to return. If the total number of
    # fragments available is more than the value specified in `max-results`,
    # then a ListFragmentsOutput$NextToken is provided in the output that
    # you can use to resume pagination.
    member max_results : ::Int64, "MaxResults"

    # A token to specify where to start paginating. This is the
    # ListFragmentsOutput$NextToken from a previously truncated response.
    member next_token : ::String, "NextToken"

    # Describes the timestamp range and timestamp origin for the range of
    # fragments to return.
    #
    # **Note:**
    #
    # This is only required when the `NextToken` isn't passed in the API.
    member fragment_selector : AWS::KinesisVideoArchivedMedia::FragmentSelector, "FragmentSelector"

    define_shape_methods
  end

  class ListFragmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of archived Fragment objects from the stream that meet the
    # selector criteria. Results are in no specific order, even across
    # pages.
    member fragments : ::Array(AWS::KinesisVideoArchivedMedia::Fragment), "Fragments"

    # If the returned list is truncated, the operation returns this token to
    # use to retrieve the next page of results. This value is `null` when
    # there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct MissingCodecPrivateDataExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No codec private data was found in at least one of tracks of the video
  # stream.
  class MissingCodecPrivateDataException < ServiceError
    json_error MissingCodecPrivateDataExceptionPayload, message: message, message_key: "Message"
  end

  struct NoDataRetentionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # `GetImages` was requested for a stream that does not retain data (that
  # is, has a `DataRetentionInHours` of 0).
  class NoDataRetentionException < ServiceError
    json_error NoDataRetentionExceptionPayload, message: message, message_key: "Message"
  end

  struct NotAuthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Status Code: 403, The caller is not authorized to perform an operation
  # on the given stream, or the token has expired.
  class NotAuthorizedException < ServiceError
    json_error NotAuthorizedExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # `GetImages` will throw this error when Kinesis Video Streams can't find
  # the stream that you specified.
  #
  # `GetHLSStreamingSessionURL` and `GetDASHStreamingSessionURL` throw this
  # error if a session with a `PlaybackMode` of `ON_DEMAND` or
  # `LIVE_REPLAY`is requested for a stream that has no fragments within the
  # requested time range, or if a session with a `PlaybackMode` of `LIVE` is
  # requested for a stream that has no fragments within the last 30 seconds.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The range of timestamps for which to return fragments.
  class TimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The starting timestamp in the range of timestamps for which to return
    # fragments.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ending timestamp in the range of timestamps for which to return
    # fragments.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  struct UnsupportedStreamMediaTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The type of the media (for example, h.264 or h.265 video or ACC or G.711
  # audio) could not be determined from the codec IDs of the tracks in the
  # first fragment for a playback session. The codec ID for track 1 should
  # be `V_MPEG/ISO/AVC` and, optionally, the codec ID for track 2 should be
  # `A_AAC`.
  class UnsupportedStreamMediaTypeException < ServiceError
    json_error UnsupportedStreamMediaTypeExceptionPayload, message: message, message_key: "Message"
  end
end
