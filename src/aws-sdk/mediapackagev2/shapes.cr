require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaPackageV2
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access is denied because either you don't have permissions to perform
  # the requested operation or MediaPackage is getting throttling errors
  # with CDN authorization. The user or role that is making the request must
  # have at least one IAM permissions policy attached that grants the
  # required permissions. For more information, see Access Management in the
  # IAM User Guide. Or, if you're using CDN authorization, you will receive
  # this exception if MediaPackage receives a throttling error from Secrets
  # Manager.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::AdMarkerDash, AdMarkerDash,
    {Binary, "BINARY", ""},
    {Xml, "XML", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::AdMarkerHls, AdMarkerHls,
    {Daterange, "DATERANGE", ""},
    {Scte35Enhanced, "SCTE35_ENHANCED", ""},
  )

  class CancelHarvestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel group containing the channel from which the
    # harvest job is running.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name of the channel from which the harvest job is running.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the origin endpoint that the harvest job is harvesting
    # from. This cannot be changed after the harvest job is submitted.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    # **Required.**
    # The name of the harvest job to cancel. This name must be unique within
    # the channel and cannot be changed after the harvest job is submitted.
    member harvest_job_name : ::String, "HarvestJobName", ignore_serialize: true, required: true, http: {location: :label, wire: "HarvestJobName"}

    # The current Entity Tag (ETag) associated with the harvest job. Used
    # for concurrency control.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "x-amzn-update-if-match"}

    define_shape_methods
  end

  class CancelHarvestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The settings to enable CDN authorization headers in MediaPackage.
  class CdnAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN for the secret in Secrets Manager that your CDN uses for
    # authorization to access the endpoint.
    member cdn_identifier_secret_arns : ::Array(::String), "CdnIdentifierSecretArns", required: true

    # **Required.**
    # The ARN for the IAM role that gives MediaPackage read access to
    # Secrets Manager and KMS for CDN authorization.
    member secrets_role_arn : ::String, "SecretsRoleArn", required: true

    define_shape_methods
  end

  # The configuration of the channel group.
  class ChannelGroupListConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time the channel group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel group was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Any descriptive information that you want to add to the channel group
    # for future identification purposes.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The configuration of the channel.
  class ChannelListConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The date and time the channel was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Any descriptive information that you want to add to the channel for
    # future identification purposes.
    member description : ::String, "Description"

    # The input type is an immutable field. It defines whether the channel
    # allows CMAF ingest, HLS ingest, or server-side multiview output.
    # Multiview channels receive no ingest of their own. If unprovided, the
    # value defaults to HLS.
    #
    # The allowed values are:
    #
    # - `HLS` - The HLS streaming specification (which defines M3U8
    #   manifests and TS segments).
    # - `CMAF` - The DASH-IF CMAF Ingest specification (which defines CMAF
    #   segments with optional DASH manifests).
    # - `MULTIVIEW` – Server-side multiview. The channel receives no
    #   ingest of its own. Instead, it composites video from the source
    #   channels in its `MultiviewConfiguration` into a single tiled output
    #   stream.
    member input_type : (AWS::MediaPackageV2::InputType | ::String), "InputType", converter: AWS::MediaPackageV2::Converters::InputType

    # The output locking mode configured for the channel.
    #
    # The allowed values are:
    #
    # - `EPOCH_LOCKED` - The channel uses epoch-locked behavior with
    #   deterministic sequence numbering and fixed segment boundaries
    #   aligned to epoch time.
    # - `NON_EPOCH_LOCKED` - The channel uses non-epoch-locked behavior with
    #   duration-based segment combining and monotonically increasing
    #   sequence numbers starting from 0.
    member output_locking_mode : (AWS::MediaPackageV2::OutputLockingMode | ::String), "OutputLockingMode", converter: AWS::MediaPackageV2::Converters::OutputLockingMode

    # The multiview configuration for the channel. This is present only when
    # `InputType` is `MULTIVIEW`.
    member multiview_configuration : AWS::MediaPackageV2::MultiviewConfiguration, "MultiviewConfiguration"

    # The multiview channels, in the same channel group, that list this
    # channel as an available source. This is a read-only field.
    member attached_multiview_channels : ::Array(::String), "AttachedMultiviewChannels"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::CmafEncryptionMethod, CmafEncryptionMethod,
    {Cenc, "CENC", ""},
    {Cbcs, "CBCS", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The type of ConflictException.
    member conflict_exception_type : (AWS::MediaPackageV2::ConflictExceptionType | ::String), "ConflictExceptionType", converter: AWS::MediaPackageV2::Converters::ConflictExceptionType

    define_shape_methods
  end

  # Updating or deleting this resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ConflictExceptionType, ConflictExceptionType,
    {ResourceInUse, "RESOURCE_IN_USE", ""},
    {ResourceAlreadyExists, "RESOURCE_ALREADY_EXISTS", ""},
    {IdempotentParameterMismatch, "IDEMPOTENT_PARAMETER_MISMATCH", ""},
    {ConflictingOperation, "CONFLICTING_OPERATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ContainerType, ContainerType,
    {Ts, "TS", ""},
    {Cmaf, "CMAF", ""},
    {Ism, "ISM", ""},
  )

  # The configuration that controls the content key period timing
  # information that MediaPackage signals to your DRM key provider.
  class ContentKeyPeriodConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies what timing information MediaPackage signals in the
    # `ContentKeyPeriod` to your DRM key provider. If you don't specify a
    # value, the default is `INDEX_ONLY`. Signaling start and end times
    # (`START_END_ONLY` or `INDEX_WITH_START_END`) also requires key
    # rotation to be enabled.
    #
    # The allowed values are:
    #
    # - `INDEX_ONLY` - Signals only the content key index. This is the
    #   default and matches the current behavior. It's supported for both
    #   SPEKE Version 2.0 and 2.1.
    # - `START_END_ONLY` - Signals only the start and end times the key is
    #   used for. Requires `SpekeVersion` `V2_1`.
    # - `INDEX_WITH_START_END` - Signals both the content key index and the
    #   start and end times the key is used for. Requires `SpekeVersion`
    #   `V2_1`.
    member content_key_period_timing : (AWS::MediaPackageV2::ContentKeyPeriodTiming | ::String), "ContentKeyPeriodTiming", converter: AWS::MediaPackageV2::Converters::ContentKeyPeriodTiming

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ContentKeyPeriodTiming, ContentKeyPeriodTiming,
    {IndexOnly, "INDEX_ONLY", ""},
    {StartEndOnly, "START_END_ONLY", ""},
    {IndexWithStartEnd, "INDEX_WITH_START_END", ""},
  )

  class CreateChannelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region. You can't use spaces in the name. You can't change
    # the name after you create the channel group.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "x-amzn-client-token"}

    # Enter any descriptive text that helps you to identify the channel
    # group.
    member description : ::String, "Description"

    # A comma-separated list of tag key:value pairs that you define. For
    # example:
    #
    # `"Key1": "Value1",`
    #
    # `"Key2": "Value2"`
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateChannelGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The output domain where the source stream should be sent. Integrate
    # the egress domain with a downstream CDN (such as Amazon CloudFront) or
    # playback device.
    member egress_domain : ::String, "EgressDomain", required: true

    # **Required.**
    # The date and time the channel group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel group was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The description for your channel group.
    member description : ::String, "Description"

    # The comma-separated list of tag key:value pairs assigned to the
    # channel group.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group. You can't change the name after you
    # create the channel.
    member channel_name : ::String, "ChannelName", required: true

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "x-amzn-client-token"}

    # The input type is an immutable field. It defines whether the channel
    # allows CMAF ingest, HLS ingest, or server-side multiview output.
    # Multiview channels receive no ingest of their own. If unprovided, the
    # value defaults to HLS.
    #
    # The allowed values are:
    #
    # - `HLS` - The HLS streaming specification (which defines M3U8
    #   manifests and TS segments).
    # - `CMAF` - The DASH-IF CMAF Ingest specification (which defines CMAF
    #   segments with optional DASH manifests).
    # - `MULTIVIEW` – Server-side multiview. The channel receives no
    #   ingest of its own. Instead, it composites video from the source
    #   channels in its `MultiviewConfiguration` into a single tiled output
    #   stream.
    member input_type : (AWS::MediaPackageV2::InputType | ::String), "InputType", converter: AWS::MediaPackageV2::Converters::InputType

    # Enter any descriptive text that helps you to identify the channel.
    member description : ::String, "Description"

    # The configuration for input switching based on the media quality
    # confidence score (MQCS) as provided from AWS Elemental MediaLive. This
    # setting is valid only when `InputType` is `CMAF`.
    member input_switch_configuration : AWS::MediaPackageV2::InputSwitchConfiguration, "InputSwitchConfiguration"

    # The settings for what common media server data (CMSD) headers AWS
    # Elemental MediaPackage includes in responses to the CDN. This setting
    # is valid only when `InputType` is `CMAF`.
    member output_header_configuration : AWS::MediaPackageV2::OutputHeaderConfiguration, "OutputHeaderConfiguration"

    # The multiview configuration for the channel. This setting is required
    # when `InputType` is `MULTIVIEW`, and can't be set for any other input
    # type.
    member multiview_configuration : AWS::MediaPackageV2::MultiviewConfiguration, "MultiviewConfiguration"

    # The output locking mode for the channel. This setting is only valid
    # when `InputType` is `CMAF`. This value is immutable after channel
    # creation. If you don't specify a value, the default is `EPOCH_LOCKED`.
    #
    # The allowed values are:
    #
    # - `EPOCH_LOCKED` - The channel uses epoch-locked behavior with
    #   deterministic sequence numbering and fixed segment boundaries
    #   aligned to epoch time. This mode supports cross-region
    #   synchronization and failover.
    # - `NON_EPOCH_LOCKED` - The channel uses non-epoch-locked behavior with
    #   duration-based segment combining and monotonically increasing
    #   sequence numbers starting from 0. This mode does not support
    #   cross-region synchronization or failover.
    member output_locking_mode : (AWS::MediaPackageV2::OutputLockingMode | ::String), "OutputLockingMode", converter: AWS::MediaPackageV2::Converters::OutputLockingMode

    # A comma-separated list of tag key:value pairs that you define. For
    # example:
    #
    # `"Key1": "Value1",`
    #
    # `"Key2": "Value2"`
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The date and time the channel was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The multiview configuration for the channel. This is present only when
    # `InputType` is `MULTIVIEW`.
    member multiview_configuration : AWS::MediaPackageV2::MultiviewConfiguration, "MultiviewConfiguration"

    # The multiview channels, in the same channel group, that list this
    # channel as an available source. This is a read-only field. You can't
    # delete a channel while any multiview channel still lists it as a
    # source. Use this field to find the multiview channels that you need to
    # update first.
    member attached_multiview_channels : ::Array(::String), "AttachedMultiviewChannels"

    # The description for your channel.
    member description : ::String, "Description"

    member ingest_endpoints : ::Array(AWS::MediaPackageV2::IngestEndpoint), "IngestEndpoints"

    # The input type is an immutable field. It defines whether the channel
    # allows CMAF ingest, HLS ingest, or server-side multiview output.
    # Multiview channels receive no ingest of their own. If unprovided, the
    # value defaults to HLS.
    #
    # The allowed values are:
    #
    # - `HLS` - The HLS streaming specification (which defines M3U8
    #   manifests and TS segments).
    # - `CMAF` - The DASH-IF CMAF Ingest specification (which defines CMAF
    #   segments with optional DASH manifests).
    # - `MULTIVIEW` – Server-side multiview. The channel receives no
    #   ingest of its own. Instead, it composites video from the source
    #   channels in its `MultiviewConfiguration` into a single tiled output
    #   stream.
    member input_type : (AWS::MediaPackageV2::InputType | ::String), "InputType", converter: AWS::MediaPackageV2::Converters::InputType

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the
    # channel.
    member tags : ::Hash(::String, ::String), "Tags"

    # The configuration for input switching based on the media quality
    # confidence score (MQCS) as provided from AWS Elemental MediaLive. This
    # setting is valid only when `InputType` is `CMAF`.
    member input_switch_configuration : AWS::MediaPackageV2::InputSwitchConfiguration, "InputSwitchConfiguration"

    # The settings for what common media server data (CMSD) headers AWS
    # Elemental MediaPackage includes in responses to the CDN. This setting
    # is valid only when `InputType` is `CMAF`.
    member output_header_configuration : AWS::MediaPackageV2::OutputHeaderConfiguration, "OutputHeaderConfiguration"

    # The output locking mode configured for the channel.
    #
    # The allowed values are:
    #
    # - `EPOCH_LOCKED` - The channel uses epoch-locked behavior with
    #   deterministic sequence numbering and fixed segment boundaries
    #   aligned to epoch time.
    # - `NON_EPOCH_LOCKED` - The channel uses non-epoch-locked behavior with
    #   duration-based segment combining and monotonically increasing
    #   sequence numbers starting from 0.
    member output_locking_mode : (AWS::MediaPackageV2::OutputLockingMode | ::String), "OutputLockingMode", converter: AWS::MediaPackageV2::Converters::OutputLockingMode

    define_shape_methods
  end

  # Create a DASH manifest configuration.
  class CreateDashManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A short string that's appended to the endpoint URL. The child manifest
    # name creates a unique path to this endpoint.
    member manifest_name : ::String, "ManifestName", required: true

    # The total duration (in seconds) of the manifest's content.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    # Minimum amount of time (in seconds) that the player should wait before
    # requesting updates to the manifest.
    member min_update_period_seconds : ::Int32, "MinUpdatePeriodSeconds"

    # Minimum amount of content (in seconds) that a player must keep
    # available in the buffer.
    member min_buffer_time_seconds : ::Int32, "MinBufferTimeSeconds"

    # The amount of time (in seconds) that the player should be from the end
    # of the manifest.
    member suggested_presentation_delay_seconds : ::Int32, "SuggestedPresentationDelaySeconds"

    # Determines the type of variable used in the `media` URL of the
    # `SegmentTemplate` tag in the manifest. Also specifies if segment
    # timeline information is included in `SegmentTimeline` or
    # `SegmentTemplate`.
    #
    # Value description:
    #
    # - `NUMBER_WITH_TIMELINE` - The `$Number$` variable is used in the
    #   `media` URL. The value of this variable is the sequential number of
    #   the segment. A full `SegmentTimeline` object is presented in each
    #   `SegmentTemplate`.
    member segment_template_format : (AWS::MediaPackageV2::DashSegmentTemplateFormat | ::String), "SegmentTemplateFormat", converter: AWS::MediaPackageV2::Converters::DashSegmentTemplateFormat

    # A list of triggers that controls when AWS Elemental MediaPackage
    # separates the MPEG-DASH manifest into multiple periods. Type `ADS` to
    # indicate that AWS Elemental MediaPackage must create periods in the
    # output manifest that correspond to SCTE-35 ad markers in the input
    # source. Leave this value empty to indicate that the manifest is
    # contained all in one period. For more information about periods in the
    # DASH manifest, see [Multi-period DASH in AWS Elemental
    # MediaPackage](https://docs.aws.amazon.com/mediapackage/latest/userguide/multi-period.html).
    member period_triggers : ::Array((AWS::MediaPackageV2::DashPeriodTrigger | ::String)), "PeriodTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::DashPeriodTrigger)

    # The SCTE configuration.
    member scte_dash : AWS::MediaPackageV2::ScteDash, "ScteDash"

    # Determines how the DASH manifest signals the DRM content.
    member drm_signaling : (AWS::MediaPackageV2::DashDrmSignaling | ::String), "DrmSignaling", converter: AWS::MediaPackageV2::Converters::DashDrmSignaling

    # Determines the type of UTC timing included in the DASH Media
    # Presentation Description (MPD).
    member utc_timing : AWS::MediaPackageV2::DashUtcTiming, "UtcTiming"

    # The profile that the output is compliant with.
    member profiles : ::Array((AWS::MediaPackageV2::DashProfile | ::String)), "Profiles", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::DashProfile)

    # The base URLs to use for retrieving segments.
    member base_urls : ::Array(AWS::MediaPackageV2::DashBaseUrl), "BaseUrls"

    # Details about the content that you want MediaPackage to pass through
    # in the manifest to the playback device.
    member program_information : AWS::MediaPackageV2::DashProgramInformation, "ProgramInformation"

    # For endpoints that use the DVB-DASH profile only. The font download
    # and error reporting information that you want MediaPackage to pass
    # through to the manifest.
    member dvb_settings : AWS::MediaPackageV2::DashDvbSettings, "DvbSettings"

    # The layout of the DASH manifest that MediaPackage produces. `STANDARD`
    # indicates a default manifest, which is compacted. `NONE` indicates a
    # full manifest.
    #
    # For information about compactness, see [DASH manifest
    # compactness](https://docs.aws.amazon.com/mediapackage/latest/userguide/compacted.html)
    # in the *Elemental MediaPackage v2 User Guide*.
    member compactness : (AWS::MediaPackageV2::DashCompactness | ::String), "Compactness", converter: AWS::MediaPackageV2::Converters::DashCompactness

    # Specifies how MediaPackage calculates the `bandwidth` attribute of
    # regular (non-iFrame) video `Representation` elements in the DASH
    # manifest. Audio, subtitle, image, and iFrame-only (trick-play)
    # representations are unchanged.
    #
    # The allowed values are:
    #
    # - `AVERAGE` – MediaPackage reports the average bitrate of the source
    #   video track. This is the default.
    # - `MAX` – MediaPackage reports the peak bitrate of the video stream.
    #
    # For information about bandwidth reporting, see [DASH bandwidth
    # reporting](https://docs.aws.amazon.com/mediapackage/latest/userguide/dash-bandwidth-reporting.html)
    # in the *Elemental MediaPackage v2 User Guide*.
    member bandwidth_reporting_mode : (AWS::MediaPackageV2::DashBandwidthReportingMode | ::String), "BandwidthReportingMode", converter: AWS::MediaPackageV2::Converters::DashBandwidthReportingMode

    # How MediaPackage represents the audio timeline in the DASH manifest.
    # This setting applies DASH Segment Duration Patternization, as defined
    # in the MPEG-DASH specification, to audio adaptation sets. When set to
    # `PATTERNED`, MediaPackage uses a pattern-based segment template for
    # audio, which reduces manifest size by expressing repeating segment
    # durations as a pattern instead of listing each segment individually.
    # When set to `NONE`, the manifest contains an explicit timeline that
    # lists each audio segment.
    #
    # Valid values: `NONE` | `PATTERNED`
    #
    # For information about audio timeline patterns, see [DASH audio
    # timeline
    # pattern](https://docs.aws.amazon.com/mediapackage/latest/userguide/dash-audio-timeline-pattern.html)
    # in the *Elemental MediaPackage v2 User Guide*.
    member audio_timeline_pattern : (AWS::MediaPackageV2::DashAudioTimelinePattern | ::String), "AudioTimelinePattern", converter: AWS::MediaPackageV2::Converters::DashAudioTimelinePattern

    # The configuration for DASH subtitles.
    member subtitle_configuration : AWS::MediaPackageV2::DashSubtitleConfiguration, "SubtitleConfiguration"

    # The type of path to use in manifest URIs. `LEAF` uses leaf-relative
    # paths (for example, `index_1.mpd`). `ROOT` uses root-relative paths
    # that include the full path from root (for example,
    # `/out/v1/channel-group/channel/endpoint/index_1.mpd`). If you don't
    # specify a value, the default is `LEAF`.
    member uri_path_type : (AWS::MediaPackageV2::UriPathType | ::String), "UriPathType", converter: AWS::MediaPackageV2::Converters::UriPathType

    # The configuration for the DASH `availabilityStartTime` attribute of
    # the Media Presentation Description (MPD). If you don't specify a
    # value, MediaPackage uses the default availability start time of
    # `2024-01-01T00:00:00Z`.
    member availability_start_time_configuration : AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration::Type, "AvailabilityStartTimeConfiguration", converter: AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration

    define_shape_methods
  end

  # The request object for creating a new harvest job.
  class CreateHarvestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel group containing the channel from which to
    # harvest content.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name of the channel from which to harvest content.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the origin endpoint from which to harvest content.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    # An optional description for the harvest job.
    member description : ::String, "Description"

    # **Required.**
    # A list of manifests to be harvested.
    member harvested_manifests : AWS::MediaPackageV2::HarvestedManifests, "HarvestedManifests", required: true

    # **Required.**
    # The configuration for when the harvest job should run, including start
    # and end times.
    member schedule_configuration : AWS::MediaPackageV2::HarvesterScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # The S3 destination where the harvested content will be placed.
    member destination : AWS::MediaPackageV2::Destination, "Destination", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "x-amzn-client-token"}

    # A name for the harvest job. This name must be unique within the
    # channel.
    member harvest_job_name : ::String, "HarvestJobName"

    # A collection of tags associated with the harvest job.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The response object returned after creating a harvest job.
  class CreateHarvestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel group containing the channel from which
    # content is being harvested.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name of the channel from which content is being harvested.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name of the origin endpoint from which content is being harvested.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The S3 destination where the harvested content will be placed.
    member destination : AWS::MediaPackageV2::Destination, "Destination", required: true

    # **Required.**
    # The name of the created harvest job.
    member harvest_job_name : ::String, "HarvestJobName", required: true

    # **Required.**
    # A list of manifests that will be harvested.
    member harvested_manifests : AWS::MediaPackageV2::HarvestedManifests, "HarvestedManifests", required: true

    # **Required.**
    # The configuration for when the harvest job will run, including start
    # and end times.
    member schedule_configuration : AWS::MediaPackageV2::HarvesterScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created harvest job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time the harvest job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the harvest job was last modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the harvest job (e.g., CREATED, IN_PROGRESS,
    # ABORTED, COMPLETED, FAILED).
    member status : (AWS::MediaPackageV2::HarvestJobStatus | ::String), "Status", converter: AWS::MediaPackageV2::Converters::HarvestJobStatus, required: true

    # The description of the harvest job, if provided.
    member description : ::String, "Description"

    # An error message if the harvest job creation failed.
    member error_message : ::String, "ErrorMessage"

    # The current version of the harvest job. Used for concurrency control.
    member e_tag : ::String, "ETag"

    # A collection of tags associated with the harvest job.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Create an HTTP live streaming (HLS) manifest configuration.
  class CreateHlsManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A short short string that's appended to the endpoint URL. The manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index.
    # MediaPackage automatically inserts the format extension, such as
    # .m3u8. You can't use the same manifest name if you use HLS manifest
    # and low-latency HLS manifest. The manifestName on the HLSManifest
    # object overrides the manifestName you provided on the originEndpoint
    # object.
    member manifest_name : ::String, "ManifestName", required: true

    # A short string that's appended to the endpoint URL. The child manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index, with an
    # added suffix to distinguish it from the manifest name. The
    # manifestName on the HLSManifest object overrides the manifestName you
    # provided on the originEndpoint object.
    member child_manifest_name : ::String, "ChildManifestName"

    member scte_hls : AWS::MediaPackageV2::ScteHls, "ScteHls"

    member start_tag : AWS::MediaPackageV2::StartTag, "StartTag"

    # The total duration (in seconds) of the manifest's content.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    # Inserts EXT-X-PROGRAM-DATE-TIME tags in the output manifest at the
    # interval that you specify. If you don't enter an interval,
    # EXT-X-PROGRAM-DATE-TIME tags aren't included in the manifest. The tags
    # sync the stream to the wall clock so that viewers can seek to a
    # specific time in the playback timeline on the player.
    #
    # Irrespective of this parameter, if any ID3Timed metadata is in the HLS
    # input, it is passed through to the HLS output.
    member program_date_time_interval_seconds : ::Int32, "ProgramDateTimeIntervalSeconds"

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    # When enabled, MediaPackage URL-encodes the query string for API
    # requests for HLS child manifests to comply with Amazon Web Services
    # Signature Version 4 (SigV4) signature signing protocol. For more
    # information, see [Amazon Web Services Signature Version 4 for API
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_sigv.html)
    # in *Identity and Access Management User Guide*.
    member url_encode_child_manifest : ::Bool, "UrlEncodeChildManifest"

    # The type of path to use in manifest URIs. `LEAF` uses leaf-relative
    # paths (for example, `index_1.m3u8`). `ROOT` uses root-relative paths
    # that include the full path from root (for example,
    # `/out/v1/channel-group/channel/endpoint/index_1.m3u8`). If you don't
    # specify a value, the default is `LEAF`.
    member uri_path_type : (AWS::MediaPackageV2::UriPathType | ::String), "UriPathType", converter: AWS::MediaPackageV2::Converters::UriPathType

    define_shape_methods
  end

  # Create a low-latency HTTP live streaming (HLS) manifest configuration.
  class CreateLowLatencyHlsManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A short short string that's appended to the endpoint URL. The manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index.
    # MediaPackage automatically inserts the format extension, such as
    # .m3u8. You can't use the same manifest name if you use HLS manifest
    # and low-latency HLS manifest. The manifestName on the HLSManifest
    # object overrides the manifestName you provided on the originEndpoint
    # object.
    member manifest_name : ::String, "ManifestName", required: true

    # A short string that's appended to the endpoint URL. The child manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index, with an
    # added suffix to distinguish it from the manifest name. The
    # manifestName on the HLSManifest object overrides the manifestName you
    # provided on the originEndpoint object.
    member child_manifest_name : ::String, "ChildManifestName"

    member scte_hls : AWS::MediaPackageV2::ScteHls, "ScteHls"

    member start_tag : AWS::MediaPackageV2::StartTag, "StartTag"

    # The total duration (in seconds) of the manifest's content.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    # Inserts EXT-X-PROGRAM-DATE-TIME tags in the output manifest at the
    # interval that you specify. If you don't enter an interval,
    # EXT-X-PROGRAM-DATE-TIME tags aren't included in the manifest. The tags
    # sync the stream to the wall clock so that viewers can seek to a
    # specific time in the playback timeline on the player.
    #
    # Irrespective of this parameter, if any ID3Timed metadata is in the HLS
    # input, it is passed through to the HLS output.
    member program_date_time_interval_seconds : ::Int32, "ProgramDateTimeIntervalSeconds"

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    # When enabled, MediaPackage URL-encodes the query string for API
    # requests for LL-HLS child manifests to comply with Amazon Web Services
    # Signature Version 4 (SigV4) signature signing protocol. For more
    # information, see [Amazon Web Services Signature Version 4 for API
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_sigv.html)
    # in *Identity and Access Management User Guide*.
    member url_encode_child_manifest : ::Bool, "UrlEncodeChildManifest"

    # The type of path to use in manifest URIs. `LEAF` uses leaf-relative
    # paths (for example, `index_1.m3u8`). `ROOT` uses root-relative paths
    # that include the full path from root (for example,
    # `/out/v1/channel-group/channel/endpoint/index_1.m3u8`). If you don't
    # specify a value, the default is `LEAF`.
    member uri_path_type : (AWS::MediaPackageV2::UriPathType | ::String), "UriPathType", converter: AWS::MediaPackageV2::Converters::UriPathType

    define_shape_methods
  end

  # Configuration parameters for creating a Microsoft Smooth Streaming (MSS)
  # manifest. MSS is a streaming media format developed by Microsoft that
  # delivers adaptive bitrate streaming content to compatible players and
  # devices.
  class CreateMssManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A short string that's appended to the endpoint URL to create a unique
    # path to this MSS manifest. The manifest name must be unique within the
    # origin endpoint and can contain letters, numbers, hyphens, and
    # underscores.
    member manifest_name : ::String, "ManifestName", required: true

    # The total duration (in seconds) of the manifest window. This
    # determines how much content is available in the manifest at any given
    # time. The manifest window slides forward as new segments become
    # available, maintaining a consistent duration of content. The minimum
    # value is 30 seconds.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    # Determines the layout format of the MSS manifest. This controls how
    # the manifest is structured and presented to client players, affecting
    # compatibility with different MSS-compatible devices and applications.
    member manifest_layout : (AWS::MediaPackageV2::MssManifestLayout | ::String), "ManifestLayout", converter: AWS::MediaPackageV2::Converters::MssManifestLayout

    define_shape_methods
  end

  class CreateOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and must be unique for your
    # account in the AWS Region and channel. You can't use spaces in the
    # name. You can't change the name after you create the endpoint.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The type of container to attach to this origin endpoint. A container
    # type is a file format that encapsulates one or more media streams,
    # such as audio and video, into a single file. You can't change the
    # container type after you create the endpoint.
    member container_type : (AWS::MediaPackageV2::ContainerType | ::String), "ContainerType", converter: AWS::MediaPackageV2::Converters::ContainerType, required: true

    # The segment configuration, including the segment name, duration, and
    # other configuration values.
    member segment : AWS::MediaPackageV2::Segment, "Segment"

    # A unique, case-sensitive token that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", ignore_serialize: true, http: {location: :header, wire: "x-amzn-client-token"}

    # Enter any descriptive text that helps you to identify the origin
    # endpoint.
    member description : ::String, "Description"

    # The size of the window (in seconds) to create a window of the live
    # stream that's available for on-demand viewing. Viewers can start-over
    # or catch-up on content that falls within the window. The maximum
    # startover window is 1,209,600 seconds (14 days).
    member startover_window_seconds : ::Int32, "StartoverWindowSeconds"

    # An HTTP live streaming (HLS) manifest configuration.
    member hls_manifests : ::Array(AWS::MediaPackageV2::CreateHlsManifestConfiguration), "HlsManifests"

    # A low-latency HLS manifest configuration.
    member low_latency_hls_manifests : ::Array(AWS::MediaPackageV2::CreateLowLatencyHlsManifestConfiguration), "LowLatencyHlsManifests"

    # A DASH manifest configuration.
    member dash_manifests : ::Array(AWS::MediaPackageV2::CreateDashManifestConfiguration), "DashManifests"

    # A list of Microsoft Smooth Streaming (MSS) manifest configurations for
    # the origin endpoint. You can configure multiple MSS manifests to
    # provide different streaming experiences or to support different client
    # requirements.
    member mss_manifests : ::Array(AWS::MediaPackageV2::CreateMssManifestConfiguration), "MssManifests"

    # The failover settings for the endpoint.
    member force_endpoint_error_configuration : AWS::MediaPackageV2::ForceEndpointErrorConfiguration, "ForceEndpointErrorConfiguration"

    # The separator character to use in generated URIs for this origin
    # endpoint. This setting applies to all manifest types on the endpoint.
    # If you don't specify a value, the default is `UNDERSCORE`.
    member uri_separator : (AWS::MediaPackageV2::UriSeparator | ::String), "UriSeparator", converter: AWS::MediaPackageV2::Converters::UriSeparator

    # The output mode for stream names in egress manifests. This setting is
    # valid only when the associated channel's `InputType` is `HLS`. You
    # can't change the stream name output mode after you create the
    # endpoint.
    #
    # `INDEX` uses numeric indices for stream names (for example, 1, 2, 3).
    # `PASSTHROUGH_NAME` uses the stream names from the input manifest. If
    # you don't specify a value, the default is `INDEX`.
    member stream_name_output_mode : (AWS::MediaPackageV2::StreamNameOutputMode | ::String), "StreamNameOutputMode", converter: AWS::MediaPackageV2::Converters::StreamNameOutputMode

    # A comma-separated list of tag key:value pairs that you define. For
    # example:
    #
    # `"Key1": "Value1",`
    #
    # `"Key2": "Value2"`
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The type of container attached to this origin endpoint.
    member container_type : (AWS::MediaPackageV2::ContainerType | ::String), "ContainerType", converter: AWS::MediaPackageV2::Converters::ContainerType, required: true

    # **Required.**
    # The segment configuration, including the segment name, duration, and
    # other configuration values.
    member segment : AWS::MediaPackageV2::Segment, "Segment", required: true

    # **Required.**
    # The date and time the origin endpoint was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the origin endpoint was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description for your origin endpoint.
    member description : ::String, "Description"

    # The size of the window (in seconds) to create a window of the live
    # stream that's available for on-demand viewing. Viewers can start-over
    # or catch-up on content that falls within the window.
    member startover_window_seconds : ::Int32, "StartoverWindowSeconds"

    # An HTTP live streaming (HLS) manifest configuration.
    member hls_manifests : ::Array(AWS::MediaPackageV2::GetHlsManifestConfiguration), "HlsManifests"

    # A low-latency HLS manifest configuration.
    member low_latency_hls_manifests : ::Array(AWS::MediaPackageV2::GetLowLatencyHlsManifestConfiguration), "LowLatencyHlsManifests"

    # A DASH manifest configuration.
    member dash_manifests : ::Array(AWS::MediaPackageV2::GetDashManifestConfiguration), "DashManifests"

    # The Microsoft Smooth Streaming (MSS) manifest configurations that were
    # created for this origin endpoint.
    member mss_manifests : ::Array(AWS::MediaPackageV2::GetMssManifestConfiguration), "MssManifests"

    # The failover settings for the endpoint.
    member force_endpoint_error_configuration : AWS::MediaPackageV2::ForceEndpointErrorConfiguration, "ForceEndpointErrorConfiguration"

    # The separator character used in generated URIs for this origin
    # endpoint.
    member uri_separator : (AWS::MediaPackageV2::UriSeparator | ::String), "UriSeparator", converter: AWS::MediaPackageV2::Converters::UriSeparator

    # The output mode for stream names in egress manifests for this origin
    # endpoint.
    member stream_name_output_mode : (AWS::MediaPackageV2::StreamNameOutputMode | ::String), "StreamNameOutputMode", converter: AWS::MediaPackageV2::Converters::StreamNameOutputMode

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the origin
    # endpoint.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::CustomAdType, CustomAdType,
    {Program, "PROGRAM", ""},
    {Chapter, "CHAPTER", ""},
    {UnscheduledEvent, "UNSCHEDULED_EVENT", ""},
    {AlternateContentOpportunity, "ALTERNATE_CONTENT_OPPORTUNITY", ""},
    {Network, "NETWORK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashAudioTimelinePattern, DashAudioTimelinePattern,
    {None, "NONE", ""},
    {Patterned, "PATTERNED", ""},
  )

  # The configuration for the DASH `availabilityStartTime` attribute of the
  # Media Presentation Description (MPD). Use this configuration to set a
  # custom availability start time for your DASH manifest.
  module DashAvailabilityStartTimeConfiguration
    module Readers
      define_variant_readers(
        {as_fixed_availability_start_time, Variants::FixedAvailabilityStartTime, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The fixed availability start time for the DASH manifest, in ISO 8601
      # date-time format. The value must have hourly granularity, meaning that
      # the minutes, seconds, and fractional seconds must be zero. The value
      # must be on or after `2024-01-01T00:00:00Z` and must be at least 14
      # days before the current time.
      class FixedAvailabilityStartTime
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_fixed_availability_start_time, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::DateTimeStringConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::DateTimeStringConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::FixedAvailabilityStartTime | Unknown

    define_variant_factories(
      {fixed_availability_start_time, FixedAvailabilityStartTime, ::Time},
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
                 when "FixedAvailabilityStartTime" then Variants::FixedAvailabilityStartTime.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DashAvailabilityStartTimeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DashAvailabilityStartTimeConfiguration",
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
              in Variants::FixedAvailabilityStartTime then "FixedAvailabilityStartTime"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("MediaPackageV2::DashAvailabilityStartTimeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashBandwidthReportingMode, DashBandwidthReportingMode,
    {Average, "AVERAGE", ""},
    {Max, "MAX", ""},
  )

  # The base URLs to use for retrieving segments. You can specify multiple
  # locations and indicate the priority and weight for when each should be
  # used, for use in mutli-CDN workflows.
  class DashBaseUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A source location for segments.
    member url : ::String, "Url", required: true

    # The name of the source location.
    member service_location : ::String, "ServiceLocation"

    # For use with DVB-DASH profiles only. The priority of this location for
    # servings segments. The lower the number, the higher the priority.
    member dvb_priority : ::Int32, "DvbPriority"

    # For use with DVB-DASH profiles only. The weighting for source
    # locations that have the same priority.
    member dvb_weight : ::Int32, "DvbWeight"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashCompactness, DashCompactness,
    {Standard, "STANDARD", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashDrmSignaling, DashDrmSignaling,
    {Individual, "INDIVIDUAL", ""},
    {Referenced, "REFERENCED", ""},
  )

  # For use with DVB-DASH profiles only. The settings for font downloads
  # that you want Elemental MediaPackage to pass through to the manifest.
  class DashDvbFontDownload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URL for downloading fonts for subtitles.
    member url : ::String, "Url"

    # The `mimeType` of the resource that's at the font download URL.
    #
    # For information about font MIME types, see the [MPEG-DASH Profile for
    # Transport of ISO BMFF Based DVB Services over IP Based
    # Networks](https://dvb.org/wp-content/uploads/2021/06/A168r4_MPEG-DASH-Profile-for-Transport-of-ISO-BMFF-Based-DVB-Services_Draft-ts_103-285-v140_November_2021.pdf)
    # document.
    member mime_type : ::String, "MimeType"

    # The `fontFamily` name for subtitles, as described in [EBU-TT-D
    # Subtitling Distribution
    # Format](https://tech.ebu.ch/publications/tech3380).
    member font_family : ::String, "FontFamily"

    define_shape_methods
  end

  # For use with DVB-DASH profiles only. The settings for error reporting
  # from the playback device that you want Elemental MediaPackage to pass
  # through to the manifest.
  class DashDvbMetricsReporting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL where playback devices send error reports.
    member reporting_url : ::String, "ReportingUrl", required: true

    # The number of playback devices per 1000 that will send error reports
    # to the reporting URL. This represents the probability that a playback
    # device will be a reporting player for this session.
    member probability : ::Int32, "Probability"

    define_shape_methods
  end

  # For endpoints that use the DVB-DASH profile only. The font download and
  # error reporting information that you want MediaPackage to pass through
  # to the manifest.
  class DashDvbSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Subtitle font settings.
    member font_download : AWS::MediaPackageV2::DashDvbFontDownload, "FontDownload"

    # Playback device error reporting settings.
    member error_metrics : ::Array(AWS::MediaPackageV2::DashDvbMetricsReporting), "ErrorMetrics"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashPeriodTrigger, DashPeriodTrigger,
    {Avails, "AVAILS", ""},
    {DrmKeyRotation, "DRM_KEY_ROTATION", ""},
    {SourceChanges, "SOURCE_CHANGES", ""},
    {SourceDisruptions, "SOURCE_DISRUPTIONS", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashProfile, DashProfile,
    {DvbDash, "DVB_DASH", ""},
  )

  # Details about the content that you want MediaPackage to pass through in
  # the manifest to the playback device.
  class DashProgramInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title for the manifest.
    member title : ::String, "Title"

    # Information about the content provider.
    member source : ::String, "Source"

    # A copyright statement about the content.
    member copyright : ::String, "Copyright"

    # The language code for this manifest.
    member language_code : ::String, "LanguageCode"

    # An absolute URL that contains more information about this content.
    member more_information_url : ::String, "MoreInformationUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashSegmentTemplateFormat, DashSegmentTemplateFormat,
    {NumberWithTimeline, "NUMBER_WITH_TIMELINE", ""},
  )

  # The configuration for DASH subtitles.
  class DashSubtitleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Settings for TTML subtitles.
    member ttml_configuration : AWS::MediaPackageV2::DashTtmlConfiguration, "TtmlConfiguration"

    define_shape_methods
  end

  # The settings for TTML subtitles.
  class DashTtmlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile that MediaPackage uses when signaling subtitles in the
    # manifest. `IMSC` is the default profile. `EBU-TT-D` produces subtitles
    # that are compliant with the EBU-TT-D TTML profile. MediaPackage passes
    # through subtitle styles to the manifest. For more information about
    # EBU-TT-D subtitles, see [EBU-TT-D Subtitling Distribution
    # Format](https://tech.ebu.ch/publications/tech3380).
    member ttml_profile : (AWS::MediaPackageV2::DashTtmlProfile | ::String), "TtmlProfile", converter: AWS::MediaPackageV2::Converters::DashTtmlProfile, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashTtmlProfile, DashTtmlProfile,
    {Imsc1, "IMSC_1", ""},
    {EbuTtD101, "EBU_TT_D_101", ""},
  )

  # Determines the type of UTC timing included in the DASH Media
  # Presentation Description (MPD).
  class DashUtcTiming
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The UTC timing mode.
    member timing_mode : (AWS::MediaPackageV2::DashUtcTimingMode | ::String), "TimingMode", converter: AWS::MediaPackageV2::Converters::DashUtcTimingMode

    # The the method that the player uses to synchronize to coordinated
    # universal time (UTC) wall clock time.
    member timing_source : ::String, "TimingSource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DashUtcTimingMode, DashUtcTimingMode,
    {HttpHead, "HTTP_HEAD", ""},
    {HttpIso, "HTTP_ISO", ""},
    {HttpXsdate, "HTTP_XSDATE", ""},
    {UtcDirect, "UTC_DIRECT", ""},
  )

  class DeleteChannelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    define_shape_methods
  end

  class DeleteChannelGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteChannelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class DeleteChannelPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class DeleteChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOriginEndpointPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    define_shape_methods
  end

  class DeleteOriginEndpointPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    define_shape_methods
  end

  class DeleteOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration for the destination where the harvested content will
  # be exported.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for exporting harvested content to an S3 bucket.
    # This includes details such as the bucket name and destination path
    # within the bucket.
    member s3_destination : AWS::MediaPackageV2::S3DestinationConfig, "S3Destination", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::DrmSystem, DrmSystem,
    {ClearKeyAes128, "CLEAR_KEY_AES_128", ""},
    {Fairplay, "FAIRPLAY", ""},
    {Playready, "PLAYREADY", ""},
    {Widevine, "WIDEVINE", ""},
    {Irdeto, "IRDETO", ""},
  )

  # The parameters for encrypting content.
  class Encryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption method to use.
    member encryption_method : AWS::MediaPackageV2::EncryptionMethod, "EncryptionMethod", required: true

    # **Required.**
    # The parameters for the SPEKE key provider.
    member speke_key_provider : AWS::MediaPackageV2::SpekeKeyProvider, "SpekeKeyProvider", required: true

    # A 128-bit, 16-byte hex value represented by a 32-character string,
    # used in conjunction with the key for encrypting content. If you don't
    # specify a value, then MediaPackage creates the constant initialization
    # vector (IV).
    member constant_initialization_vector : ::String, "ConstantInitializationVector"

    # The frequency (in seconds) of key changes for live workflows, in which
    # content is streamed real time. The service retrieves content keys
    # before the live content begins streaming, and then retrieves them as
    # needed over the lifetime of the workflow. By default, key rotation is
    # set to 300 seconds (5 minutes), the minimum rotation interval, which
    # is equivalent to setting it to 300. If you don't enter an interval,
    # content keys aren't rotated.
    #
    # The following example setting causes the service to rotate keys every
    # thirty minutes: `1800`
    member key_rotation_interval_seconds : ::Int32, "KeyRotationIntervalSeconds"

    # Excludes SEIG and SGPD boxes from segment metadata in CMAF containers.
    #
    # When set to `true`, MediaPackage omits these DRM metadata boxes from
    # CMAF segments, which can improve compatibility with certain devices
    # and players that don't support these boxes.
    #
    # Important considerations:
    #
    # - This setting only affects CMAF container formats
    # - Key rotation can still be handled through media playlist signaling
    # - PSSH and TENC boxes remain unaffected
    # - Default behavior is preserved when this setting is disabled
    #
    # Valid values: `true` | `false`
    #
    # Default: `false`
    member cmaf_exclude_segment_drm_metadata : ::Bool, "CmafExcludeSegmentDrmMetadata"

    define_shape_methods
  end

  # Configure one or more content encryption keys for your endpoints that
  # use SPEKE Version 2.0. The encryption contract defines which content
  # keys are used to encrypt the audio and video tracks in your stream. To
  # configure the encryption contract, specify which audio and video
  # encryption presets to use.
  class EncryptionContractConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A collection of audio encryption presets.
    #
    # Value description:
    #
    # - PRESET-AUDIO-1 - Use one content key to encrypt all of the audio
    #   tracks in your stream.
    # - PRESET-AUDIO-2 - Use one content key to encrypt all of the stereo
    #   audio tracks and one content key to encrypt all of the multichannel
    #   audio tracks.
    # - PRESET-AUDIO-3 - Use one content key to encrypt all of the stereo
    #   audio tracks, one content key to encrypt all of the multichannel
    #   audio tracks with 3 to 6 channels, and one content key to encrypt
    #   all of the multichannel audio tracks with more than 6 channels.
    # - SHARED - Use the same content key for all of the audio and video
    #   tracks in your stream.
    # - UNENCRYPTED - Don't encrypt any of the audio tracks in your stream.
    member preset_speke20_audio : (AWS::MediaPackageV2::PresetSpeke20Audio | ::String), "PresetSpeke20Audio", converter: AWS::MediaPackageV2::Converters::PresetSpeke20Audio, required: true

    # **Required.**
    # A collection of video encryption presets.
    #
    # Value description:
    #
    # - PRESET-VIDEO-1 - Use one content key to encrypt all of the video
    #   tracks in your stream.
    # - PRESET-VIDEO-2 - Use one content key to encrypt all of the SD video
    #   tracks and one content key for all HD and higher resolutions video
    #   tracks.
    # - PRESET-VIDEO-3 - Use one content key to encrypt all of the SD video
    #   tracks, one content key for HD video tracks and one content key for
    #   all UHD video tracks.
    # - PRESET-VIDEO-4 - Use one content key to encrypt all of the SD video
    #   tracks, one content key for HD video tracks, one content key for all
    #   UHD1 video tracks and one content key for all UHD2 video tracks.
    # - PRESET-VIDEO-5 - Use one content key to encrypt all of the SD video
    #   tracks, one content key for HD1 video tracks, one content key for
    #   HD2 video tracks, one content key for all UHD1 video tracks and one
    #   content key for all UHD2 video tracks.
    # - PRESET-VIDEO-6 - Use one content key to encrypt all of the SD video
    #   tracks, one content key for HD1 video tracks, one content key for
    #   HD2 video tracks and one content key for all UHD video tracks.
    # - PRESET-VIDEO-7 - Use one content key to encrypt all of the SD+HD1
    #   video tracks, one content key for HD2 video tracks and one content
    #   key for all UHD video tracks.
    # - PRESET-VIDEO-8 - Use one content key to encrypt all of the SD+HD1
    #   video tracks, one content key for HD2 video tracks, one content key
    #   for all UHD1 video tracks and one content key for all UHD2 video
    #   tracks.
    # - SHARED - Use the same content key for all of the video and audio
    #   tracks in your stream.
    # - UNENCRYPTED - Don't encrypt any of the video tracks in your stream.
    member preset_speke20_video : (AWS::MediaPackageV2::PresetSpeke20Video | ::String), "PresetSpeke20Video", converter: AWS::MediaPackageV2::Converters::PresetSpeke20Video, required: true

    define_shape_methods
  end

  # The encryption type.
  class EncryptionMethod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The encryption method to use.
    member ts_encryption_method : (AWS::MediaPackageV2::TsEncryptionMethod | ::String), "TsEncryptionMethod", converter: AWS::MediaPackageV2::Converters::TsEncryptionMethod

    # The encryption method to use.
    member cmaf_encryption_method : (AWS::MediaPackageV2::CmafEncryptionMethod | ::String), "CmafEncryptionMethod", converter: AWS::MediaPackageV2::Converters::CmafEncryptionMethod

    # The encryption method used for Microsoft Smooth Streaming (MSS)
    # content. This specifies how the MSS segments are encrypted to protect
    # the content during delivery to client players.
    member ism_encryption_method : (AWS::MediaPackageV2::IsmEncryptionMethod | ::String), "IsmEncryptionMethod", converter: AWS::MediaPackageV2::Converters::IsmEncryptionMethod

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::EndpointErrorCondition, EndpointErrorCondition,
    {StaleManifest, "STALE_MANIFEST", ""},
    {IncompleteManifest, "INCOMPLETE_MANIFEST", ""},
    {MissingDrmKey, "MISSING_DRM_KEY", ""},
    {SlateInput, "SLATE_INPUT", ""},
  )

  # Filter configuration includes settings for manifest filtering, start and
  # end times, and time delay that apply to all of your egress requests for
  # this manifest.
  class FilterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optionally specify one or more manifest filters for all of your
    # manifest egress requests. When you include a manifest filter, note
    # that you cannot use an identical manifest filter query parameter for
    # this manifest's endpoint URL.
    member manifest_filter : ::String, "ManifestFilter"

    # Optionally specify one or more DRM settings for all of your manifest
    # egress requests. When you include a DRM setting, note that you cannot
    # use an identical DRM setting query parameter for this manifest's
    # endpoint URL.
    member drm_settings : ::String, "DrmSettings"

    # Optionally specify the start time for all of your manifest egress
    # requests. When you include start time, note that you cannot use start
    # time query parameters for this manifest's endpoint URL.
    member start : ::Time, "Start", converter: AWS::JSON::EpochSecondsConverter

    # Optionally specify the end time for all of your manifest egress
    # requests. When you include end time, note that you cannot use end time
    # query parameters for this manifest's endpoint URL.
    member end_ : ::Time, "End", converter: AWS::JSON::EpochSecondsConverter

    # Optionally specify the time delay for all of your manifest egress
    # requests. Enter a value that is smaller than your endpoint's startover
    # window. When you include time delay, note that you cannot use time
    # delay query parameters for this manifest's endpoint URL.
    member time_delay_seconds : ::Int32, "TimeDelaySeconds"

    # Optionally specify the clip start time for all of your manifest egress
    # requests. When you include clip start time, note that you cannot use
    # clip start time query parameters for this manifest's endpoint URL.
    member clip_start_time : ::Time, "ClipStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Optionally pin this manifest to a single multiview combination, so
    # that players request it without an `aws.multiview` query parameter.
    # When you pin a combination, note that you cannot use the
    # `aws.multiview` query parameter for this manifest's endpoint URL, even
    # when that parameter requests the same combination.
    #
    # This setting is valid only on an origin endpoint whose channel has an
    # `InputType` of `MULTIVIEW`.
    member multiview : AWS::MediaPackageV2::MultiviewFilterConfiguration, "Multiview"

    define_shape_methods
  end

  # The failover settings for the endpoint.
  class ForceEndpointErrorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The failover conditions for the endpoint. The options are:
    #
    # - `STALE_MANIFEST` - The manifest stalled and there are no new
    #   segments or parts.
    # - `INCOMPLETE_MANIFEST` - There is a gap in the manifest.
    # - `MISSING_DRM_KEY` - Key rotation is enabled but we're unable to
    #   fetch the key for the current key period.
    # - `SLATE_INPUT` - The segments which contain slate content are
    #   considered to be missing content.
    member endpoint_error_conditions : ::Array((AWS::MediaPackageV2::EndpointErrorCondition | ::String)), "EndpointErrorConditions", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::EndpointErrorCondition)

    define_shape_methods
  end

  class GetChannelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    define_shape_methods
  end

  class GetChannelGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The output domain where the source stream should be sent. Integrate
    # the domain with a downstream CDN (such as Amazon CloudFront) or
    # playback device.
    member egress_domain : ::String, "EgressDomain", required: true

    # **Required.**
    # The date and time the channel group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel group was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description for your channel group.
    member description : ::String, "Description"

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the
    # channel group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetChannelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class GetChannelPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The policy assigned to the channel.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class GetChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class GetChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The date and time the channel was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The multiview configuration for the channel. This is present only when
    # `InputType` is `MULTIVIEW`.
    member multiview_configuration : AWS::MediaPackageV2::MultiviewConfiguration, "MultiviewConfiguration"

    # The multiview channels, in the same channel group, that list this
    # channel as an available source. This is a read-only field. You can't
    # delete a channel while any multiview channel still lists it as a
    # source. Use this field to find the multiview channels that you need to
    # update first.
    member attached_multiview_channels : ::Array(::String), "AttachedMultiviewChannels"

    # The time that the channel was last reset.
    member reset_at : ::Time, "ResetAt", converter: AWS::JSON::EpochSecondsConverter

    # The description for your channel.
    member description : ::String, "Description"

    member ingest_endpoints : ::Array(AWS::MediaPackageV2::IngestEndpoint), "IngestEndpoints"

    # The input type is an immutable field. It defines whether the channel
    # allows CMAF ingest, HLS ingest, or server-side multiview output.
    # Multiview channels receive no ingest of their own. If unprovided, the
    # value defaults to HLS.
    #
    # The allowed values are:
    #
    # - `HLS` - The HLS streaming specification (which defines M3U8
    #   manifests and TS segments).
    # - `CMAF` - The DASH-IF CMAF Ingest specification (which defines CMAF
    #   segments with optional DASH manifests).
    # - `MULTIVIEW` – Server-side multiview. The channel receives no
    #   ingest of its own. Instead, it composites video from the source
    #   channels in its `MultiviewConfiguration` into a single tiled output
    #   stream.
    member input_type : (AWS::MediaPackageV2::InputType | ::String), "InputType", converter: AWS::MediaPackageV2::Converters::InputType

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the
    # channel.
    member tags : ::Hash(::String, ::String), "Tags"

    # The configuration for input switching based on the media quality
    # confidence score (MQCS) as provided from AWS Elemental MediaLive. This
    # setting is valid only when `InputType` is `CMAF`.
    member input_switch_configuration : AWS::MediaPackageV2::InputSwitchConfiguration, "InputSwitchConfiguration"

    # The settings for what common media server data (CMSD) headers AWS
    # Elemental MediaPackage includes in responses to the CDN. This setting
    # is valid only when `InputType` is `CMAF`.
    member output_header_configuration : AWS::MediaPackageV2::OutputHeaderConfiguration, "OutputHeaderConfiguration"

    # The output locking mode configured for the channel.
    #
    # The allowed values are:
    #
    # - `EPOCH_LOCKED` - The channel uses epoch-locked behavior with
    #   deterministic sequence numbering and fixed segment boundaries
    #   aligned to epoch time.
    # - `NON_EPOCH_LOCKED` - The channel uses non-epoch-locked behavior with
    #   duration-based segment combining and monotonically increasing
    #   sequence numbers starting from 0.
    member output_locking_mode : (AWS::MediaPackageV2::OutputLockingMode | ::String), "OutputLockingMode", converter: AWS::MediaPackageV2::Converters::OutputLockingMode

    define_shape_methods
  end

  # Retrieve the DASH manifest configuration.
  class GetDashManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short string that's appended to the endpoint URL. The manifest name
    # creates a unique path to this endpoint. If you don't enter a value,
    # MediaPackage uses the default manifest name, index.
    member manifest_name : ::String, "ManifestName", required: true

    # **Required.**
    # The egress domain URL for stream delivery from MediaPackage.
    member url : ::String, "Url", required: true

    # The total duration (in seconds) of the manifest's content.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    # Minimum amount of time (in seconds) that the player should wait before
    # requesting updates to the manifest.
    member min_update_period_seconds : ::Int32, "MinUpdatePeriodSeconds"

    # Minimum amount of content (in seconds) that a player must keep
    # available in the buffer.
    member min_buffer_time_seconds : ::Int32, "MinBufferTimeSeconds"

    # The amount of time (in seconds) that the player should be from the end
    # of the manifest.
    member suggested_presentation_delay_seconds : ::Int32, "SuggestedPresentationDelaySeconds"

    # Determines the type of variable used in the `media` URL of the
    # `SegmentTemplate` tag in the manifest. Also specifies if segment
    # timeline information is included in `SegmentTimeline` or
    # `SegmentTemplate`.
    #
    # Value description:
    #
    # - `NUMBER_WITH_TIMELINE` - The `$Number$` variable is used in the
    #   `media` URL. The value of this variable is the sequential number of
    #   the segment. A full `SegmentTimeline` object is presented in each
    #   `SegmentTemplate`.
    member segment_template_format : (AWS::MediaPackageV2::DashSegmentTemplateFormat | ::String), "SegmentTemplateFormat", converter: AWS::MediaPackageV2::Converters::DashSegmentTemplateFormat

    # A list of triggers that controls when AWS Elemental MediaPackage
    # separates the MPEG-DASH manifest into multiple periods. Leave this
    # value empty to indicate that the manifest is contained all in one
    # period. For more information about periods in the DASH manifest, see
    # [Multi-period DASH in AWS Elemental
    # MediaPackage](https://docs.aws.amazon.com/mediapackage/latest/userguide/multi-period.html).
    member period_triggers : ::Array((AWS::MediaPackageV2::DashPeriodTrigger | ::String)), "PeriodTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::DashPeriodTrigger)

    # The SCTE configuration.
    member scte_dash : AWS::MediaPackageV2::ScteDash, "ScteDash"

    # Determines how the DASH manifest signals the DRM content.
    member drm_signaling : (AWS::MediaPackageV2::DashDrmSignaling | ::String), "DrmSignaling", converter: AWS::MediaPackageV2::Converters::DashDrmSignaling

    # Determines the type of UTC timing included in the DASH Media
    # Presentation Description (MPD).
    member utc_timing : AWS::MediaPackageV2::DashUtcTiming, "UtcTiming"

    # The profile that the output is compliant with.
    member profiles : ::Array((AWS::MediaPackageV2::DashProfile | ::String)), "Profiles", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::DashProfile)

    # The base URL to use for retrieving segments.
    member base_urls : ::Array(AWS::MediaPackageV2::DashBaseUrl), "BaseUrls"

    # Details about the content that you want MediaPackage to pass through
    # in the manifest to the playback device.
    member program_information : AWS::MediaPackageV2::DashProgramInformation, "ProgramInformation"

    # For endpoints that use the DVB-DASH profile only. The font download
    # and error reporting information that you want MediaPackage to pass
    # through to the manifest.
    member dvb_settings : AWS::MediaPackageV2::DashDvbSettings, "DvbSettings"

    # The layout of the DASH manifest that MediaPackage produces. `STANDARD`
    # indicates a default manifest, which is compacted. `NONE` indicates a
    # full manifest.
    member compactness : (AWS::MediaPackageV2::DashCompactness | ::String), "Compactness", converter: AWS::MediaPackageV2::Converters::DashCompactness

    # Specifies how MediaPackage calculates the `bandwidth` attribute of
    # regular (non-iFrame) video `Representation` elements in the DASH
    # manifest. Audio, subtitle, image, and iFrame-only (trick-play)
    # representations are unchanged.
    #
    # The allowed values are:
    #
    # - `AVERAGE` – MediaPackage reports the average bitrate of the source
    #   video track. This is the default.
    # - `MAX` – MediaPackage reports the peak bitrate of the video stream.
    #
    # For information about bandwidth reporting, see [DASH bandwidth
    # reporting](https://docs.aws.amazon.com/mediapackage/latest/userguide/dash-bandwidth-reporting.html)
    # in the *Elemental MediaPackage v2 User Guide*.
    member bandwidth_reporting_mode : (AWS::MediaPackageV2::DashBandwidthReportingMode | ::String), "BandwidthReportingMode", converter: AWS::MediaPackageV2::Converters::DashBandwidthReportingMode

    # How MediaPackage represents the audio timeline in the DASH manifest,
    # using DASH Segment Duration Patternization for audio adaptation sets.
    # `PATTERNED` indicates that MediaPackage uses a pattern-based segment
    # template for audio, reducing manifest size. `NONE` indicates that the
    # manifest contains an explicit timeline for each audio segment.
    member audio_timeline_pattern : (AWS::MediaPackageV2::DashAudioTimelinePattern | ::String), "AudioTimelinePattern", converter: AWS::MediaPackageV2::Converters::DashAudioTimelinePattern

    # The configuration for DASH subtitles.
    member subtitle_configuration : AWS::MediaPackageV2::DashSubtitleConfiguration, "SubtitleConfiguration"

    # The type of path used in manifest URIs. `LEAF` indicates leaf-relative
    # paths. `ROOT` indicates root-relative paths that include the full path
    # from root.
    member uri_path_type : (AWS::MediaPackageV2::UriPathType | ::String), "UriPathType", converter: AWS::MediaPackageV2::Converters::UriPathType

    # The configuration for the DASH `availabilityStartTime` attribute of
    # the Media Presentation Description (MPD).
    member availability_start_time_configuration : AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration::Type, "AvailabilityStartTimeConfiguration", converter: AWS::MediaPackageV2::DashAvailabilityStartTimeConfiguration

    define_shape_methods
  end

  # The request object for retrieving a specific harvest job.
  class GetHarvestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel group containing the channel associated with
    # the harvest job.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name of the channel associated with the harvest job.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the origin endpoint associated with the harvest job.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    # **Required.**
    # The name of the harvest job to retrieve.
    member harvest_job_name : ::String, "HarvestJobName", ignore_serialize: true, required: true, http: {location: :label, wire: "HarvestJobName"}

    define_shape_methods
  end

  # The response object containing the details of the requested harvest job.
  class GetHarvestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel group containing the channel associated with
    # the harvest job.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name of the channel associated with the harvest job.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name of the origin endpoint associated with the harvest job.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The S3 destination where the harvested content is being placed.
    member destination : AWS::MediaPackageV2::Destination, "Destination", required: true

    # **Required.**
    # The name of the harvest job.
    member harvest_job_name : ::String, "HarvestJobName", required: true

    # **Required.**
    # A list of manifests that are being or have been harvested.
    member harvested_manifests : AWS::MediaPackageV2::HarvestedManifests, "HarvestedManifests", required: true

    # **Required.**
    # The configuration for when the harvest job is scheduled to run,
    # including start and end times.
    member schedule_configuration : AWS::MediaPackageV2::HarvesterScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the harvest job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time when the harvest job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the harvest job was last modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the harvest job (e.g., QUEUED, IN_PROGRESS,
    # CANCELLED, COMPLETED, FAILED).
    member status : (AWS::MediaPackageV2::HarvestJobStatus | ::String), "Status", converter: AWS::MediaPackageV2::Converters::HarvestJobStatus, required: true

    # The description of the harvest job, if provided.
    member description : ::String, "Description"

    # An error message if the harvest job encountered any issues.
    member error_message : ::String, "ErrorMessage"

    # The current version of the harvest job. Used for concurrency control.
    member e_tag : ::String, "ETag"

    # A collection of tags associated with the harvest job.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Retrieve the HTTP live streaming (HLS) manifest configuration.
  class GetHlsManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short short string that's appended to the endpoint URL. The manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index.
    # MediaPackage automatically inserts the format extension, such as
    # .m3u8. You can't use the same manifest name if you use HLS manifest
    # and low-latency HLS manifest. The manifestName on the HLSManifest
    # object overrides the manifestName you provided on the originEndpoint
    # object.
    member manifest_name : ::String, "ManifestName", required: true

    # **Required.**
    # The egress domain URL for stream delivery from MediaPackage.
    member url : ::String, "Url", required: true

    # A short string that's appended to the endpoint URL. The child manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default child manifest name, index_1. The
    # manifestName on the HLSManifest object overrides the manifestName you
    # provided on the originEndpoint object.
    member child_manifest_name : ::String, "ChildManifestName"

    # The total duration (in seconds) of the manifest's content.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    # Inserts EXT-X-PROGRAM-DATE-TIME tags in the output manifest at the
    # interval that you specify. If you don't enter an interval,
    # EXT-X-PROGRAM-DATE-TIME tags aren't included in the manifest. The tags
    # sync the stream to the wall clock so that viewers can seek to a
    # specific time in the playback timeline on the player.
    #
    # Irrespective of this parameter, if any ID3Timed metadata is in the HLS
    # input, it is passed through to the HLS output.
    member program_date_time_interval_seconds : ::Int32, "ProgramDateTimeIntervalSeconds"

    member scte_hls : AWS::MediaPackageV2::ScteHls, "ScteHls"

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    member start_tag : AWS::MediaPackageV2::StartTag, "StartTag"

    # When enabled, MediaPackage URL-encodes the query string for API
    # requests for HLS child manifests to comply with Amazon Web Services
    # Signature Version 4 (SigV4) signature signing protocol. For more
    # information, see [Amazon Web Services Signature Version 4 for API
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_sigv.html)
    # in *Identity and Access Management User Guide*.
    member url_encode_child_manifest : ::Bool, "UrlEncodeChildManifest"

    # The type of path used in manifest URIs. `LEAF` indicates leaf-relative
    # paths. `ROOT` indicates root-relative paths that include the full path
    # from root.
    member uri_path_type : (AWS::MediaPackageV2::UriPathType | ::String), "UriPathType", converter: AWS::MediaPackageV2::Converters::UriPathType

    define_shape_methods
  end

  # Retrieve the low-latency HTTP live streaming (HLS) manifest
  # configuration.
  class GetLowLatencyHlsManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short short string that's appended to the endpoint URL. The manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index.
    # MediaPackage automatically inserts the format extension, such as
    # .m3u8. You can't use the same manifest name if you use HLS manifest
    # and low-latency HLS manifest. The manifestName on the HLSManifest
    # object overrides the manifestName you provided on the originEndpoint
    # object.
    member manifest_name : ::String, "ManifestName", required: true

    # **Required.**
    # The egress domain URL for stream delivery from MediaPackage.
    member url : ::String, "Url", required: true

    # A short string that's appended to the endpoint URL. The child manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default child manifest name, index_1. The
    # manifestName on the HLSManifest object overrides the manifestName you
    # provided on the originEndpoint object.
    member child_manifest_name : ::String, "ChildManifestName"

    # The total duration (in seconds) of the manifest's content.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    # Inserts EXT-X-PROGRAM-DATE-TIME tags in the output manifest at the
    # interval that you specify. If you don't enter an interval,
    # EXT-X-PROGRAM-DATE-TIME tags aren't included in the manifest. The tags
    # sync the stream to the wall clock so that viewers can seek to a
    # specific time in the playback timeline on the player.
    #
    # Irrespective of this parameter, if any ID3Timed metadata is in the HLS
    # input, it is passed through to the HLS output.
    member program_date_time_interval_seconds : ::Int32, "ProgramDateTimeIntervalSeconds"

    member scte_hls : AWS::MediaPackageV2::ScteHls, "ScteHls"

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    member start_tag : AWS::MediaPackageV2::StartTag, "StartTag"

    # When enabled, MediaPackage URL-encodes the query string for API
    # requests for LL-HLS child manifests to comply with Amazon Web Services
    # Signature Version 4 (SigV4) signature signing protocol. For more
    # information, see [Amazon Web Services Signature Version 4 for API
    # requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_sigv.html)
    # in *Identity and Access Management User Guide*.
    member url_encode_child_manifest : ::Bool, "UrlEncodeChildManifest"

    # The type of path used in manifest URIs. `LEAF` indicates leaf-relative
    # paths. `ROOT` indicates root-relative paths that include the full path
    # from root.
    member uri_path_type : (AWS::MediaPackageV2::UriPathType | ::String), "UriPathType", converter: AWS::MediaPackageV2::Converters::UriPathType

    define_shape_methods
  end

  # Configuration details for a Microsoft Smooth Streaming (MSS) manifest
  # associated with an origin endpoint. This includes all the settings and
  # properties that define how the MSS content is packaged and delivered.
  class GetMssManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the MSS manifest. This name is appended to the origin
    # endpoint URL to create the unique path for accessing this specific MSS
    # manifest.
    member manifest_name : ::String, "ManifestName", required: true

    # **Required.**
    # The complete URL for accessing the MSS manifest. Client players use
    # this URL to retrieve the manifest and begin streaming the Microsoft
    # Smooth Streaming content.
    member url : ::String, "Url", required: true

    member filter_configuration : AWS::MediaPackageV2::FilterConfiguration, "FilterConfiguration"

    # The duration (in seconds) of the manifest window. This represents the
    # total amount of content available in the manifest at any given time.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    # The layout format of the MSS manifest, which determines how the
    # manifest is structured for client compatibility.
    member manifest_layout : (AWS::MediaPackageV2::MssManifestLayout | ::String), "ManifestLayout", converter: AWS::MediaPackageV2::Converters::MssManifestLayout

    define_shape_methods
  end

  class GetOriginEndpointPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    define_shape_methods
  end

  class GetOriginEndpointPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The policy assigned to the origin endpoint.
    member policy : ::String, "Policy", required: true

    # The settings for using authorization headers between the MediaPackage
    # endpoint and your CDN.
    #
    # For information about CDN authorization, see [CDN authorization in
    # Elemental
    # MediaPackage](https://docs.aws.amazon.com/mediapackage/latest/userguide/cdn-auth.html)
    # in the MediaPackage user guide.
    member cdn_auth_configuration : AWS::MediaPackageV2::CdnAuthConfiguration, "CdnAuthConfiguration"

    define_shape_methods
  end

  class GetOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    define_shape_methods
  end

  class GetOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The type of container attached to this origin endpoint.
    member container_type : (AWS::MediaPackageV2::ContainerType | ::String), "ContainerType", converter: AWS::MediaPackageV2::Converters::ContainerType, required: true

    # **Required.**
    member segment : AWS::MediaPackageV2::Segment, "Segment", required: true

    # **Required.**
    # The date and time the origin endpoint was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the origin endpoint was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time that the origin endpoint was last reset.
    member reset_at : ::Time, "ResetAt", converter: AWS::JSON::EpochSecondsConverter

    # The description for your origin endpoint.
    member description : ::String, "Description"

    # The size of the window (in seconds) to create a window of the live
    # stream that's available for on-demand viewing. Viewers can start-over
    # or catch-up on content that falls within the window.
    member startover_window_seconds : ::Int32, "StartoverWindowSeconds"

    # An HTTP live streaming (HLS) manifest configuration.
    member hls_manifests : ::Array(AWS::MediaPackageV2::GetHlsManifestConfiguration), "HlsManifests"

    # A low-latency HLS manifest configuration.
    member low_latency_hls_manifests : ::Array(AWS::MediaPackageV2::GetLowLatencyHlsManifestConfiguration), "LowLatencyHlsManifests"

    # A DASH manifest configuration.
    member dash_manifests : ::Array(AWS::MediaPackageV2::GetDashManifestConfiguration), "DashManifests"

    # The Microsoft Smooth Streaming (MSS) manifest configurations
    # associated with this origin endpoint.
    member mss_manifests : ::Array(AWS::MediaPackageV2::GetMssManifestConfiguration), "MssManifests"

    # The failover settings for the endpoint.
    member force_endpoint_error_configuration : AWS::MediaPackageV2::ForceEndpointErrorConfiguration, "ForceEndpointErrorConfiguration"

    # The separator character used in generated URIs for this origin
    # endpoint.
    member uri_separator : (AWS::MediaPackageV2::UriSeparator | ::String), "UriSeparator", converter: AWS::MediaPackageV2::Converters::UriSeparator

    # The output mode for stream names in egress manifests for this origin
    # endpoint.
    member stream_name_output_mode : (AWS::MediaPackageV2::StreamNameOutputMode | ::String), "StreamNameOutputMode", converter: AWS::MediaPackageV2::Converters::StreamNameOutputMode

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the origin
    # endpoint.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Represents a harvest job resource in MediaPackage v2, which is used to
  # export content from an origin endpoint to an S3 bucket.
  class HarvestJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel group containing the channel associated with
    # this harvest job.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name of the channel associated with this harvest job.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name of the origin endpoint associated with this harvest job.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The S3 destination where the harvested content will be placed.
    member destination : AWS::MediaPackageV2::Destination, "Destination", required: true

    # **Required.**
    # The name of the harvest job.
    member harvest_job_name : ::String, "HarvestJobName", required: true

    # **Required.**
    # A list of manifests that are being or have been harvested.
    member harvested_manifests : AWS::MediaPackageV2::HarvestedManifests, "HarvestedManifests", required: true

    # **Required.**
    # The configuration for when the harvest job is scheduled to run.
    member schedule_configuration : AWS::MediaPackageV2::HarvesterScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the harvest job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time when the harvest job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the harvest job was last modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the harvest job (e.g., QUEUED, IN_PROGRESS,
    # CANCELLED, COMPLETED, FAILED).
    member status : (AWS::MediaPackageV2::HarvestJobStatus | ::String), "Status", converter: AWS::MediaPackageV2::Converters::HarvestJobStatus, required: true

    # An optional description of the harvest job.
    member description : ::String, "Description"

    # An error message if the harvest job encountered any issues.
    member error_message : ::String, "ErrorMessage"

    # The current version of the harvest job. Used for concurrency control.
    member e_tag : ::String, "ETag"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::HarvestJobStatus, HarvestJobStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Cancelled, "CANCELLED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Information about a harvested DASH manifest.
  class HarvestedDashManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the harvested DASH manifest.
    member manifest_name : ::String, "ManifestName", required: true

    define_shape_methods
  end

  # Information about a harvested HLS manifest.
  class HarvestedHlsManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the harvested HLS manifest.
    member manifest_name : ::String, "ManifestName", required: true

    define_shape_methods
  end

  # Information about a harvested Low-Latency HLS manifest.
  class HarvestedLowLatencyHlsManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the harvested Low-Latency HLS manifest.
    member manifest_name : ::String, "ManifestName", required: true

    define_shape_methods
  end

  # A collection of harvested manifests of different types.
  class HarvestedManifests
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of harvested HLS manifests.
    member hls_manifests : ::Array(AWS::MediaPackageV2::HarvestedHlsManifest), "HlsManifests"

    # A list of harvested DASH manifests.
    member dash_manifests : ::Array(AWS::MediaPackageV2::HarvestedDashManifest), "DashManifests"

    # A list of harvested Low-Latency HLS manifests.
    member low_latency_hls_manifests : ::Array(AWS::MediaPackageV2::HarvestedLowLatencyHlsManifest), "LowLatencyHlsManifests"

    define_shape_methods
  end

  # Defines the schedule configuration for a harvest job.
  class HarvesterScheduleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time for the harvest job.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time for the harvest job.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The ingest domain URL where the source stream should be sent.
  class IngestEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated unique identifier for the IngestEndpoint.
    member id : ::String, "Id"

    # The ingest domain URL where the source stream should be sent.
    member url : ::String, "Url"

    define_shape_methods
  end

  # The configuration for input switching based on the media quality
  # confidence score (MQCS) as provided from AWS Elemental MediaLive.
  class InputSwitchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When true, AWS Elemental MediaPackage performs input switching based
    # on the MQCS. Default is false. This setting is valid only when
    # `InputType` is `CMAF`.
    member mqcs_input_switching : ::Bool, "MQCSInputSwitching"

    # For CMAF inputs, indicates which input MediaPackage should prefer when
    # both inputs have equal MQCS scores. Select `1` to prefer the first
    # ingest endpoint, or `2` to prefer the second ingest endpoint. If you
    # don't specify a preferred input, MediaPackage uses its default
    # switching behavior when MQCS scores are equal.
    member preferred_input : ::Int32, "PreferredInput"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::InputType, InputType,
    {Hls, "HLS", ""},
    {Cmaf, "CMAF", ""},
    {Multiview, "MULTIVIEW", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that an error from the service occurred while trying to
  # process a request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::IsmEncryptionMethod, IsmEncryptionMethod,
    {Cenc, "CENC", ""},
  )

  class ListChannelGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from the GET list request. Use the token to fetch
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListChannelGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The objects being returned.
    member items : ::Array(AWS::MediaPackageV2::ChannelGroupListConfiguration), "Items"

    # The pagination token from the GET list request. Use the token to fetch
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from the GET list request. Use the token to fetch
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The objects being returned.
    member items : ::Array(AWS::MediaPackageV2::ChannelListConfiguration), "Items"

    # The pagination token from the GET list request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # List the DASH manifest configuration.
  class ListDashManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short string that's appended to the endpoint URL. The manifest name
    # creates a unique path to this endpoint. If you don't enter a value,
    # MediaPackage uses the default manifest name, index.
    member manifest_name : ::String, "ManifestName", required: true

    # The egress domain URL for stream delivery from MediaPackage.
    member url : ::String, "Url"

    define_shape_methods
  end

  # The request object for listing harvest jobs.
  class ListHarvestJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel group to filter the harvest jobs by. If
    # specified, only harvest jobs associated with channels in this group
    # will be returned.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # The name of the channel to filter the harvest jobs by. If specified,
    # only harvest jobs associated with this channel will be returned.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, http: {location: :query, wire: "channelName"}

    # The name of the origin endpoint to filter the harvest jobs by. If
    # specified, only harvest jobs associated with this origin endpoint will
    # be returned.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, http: {location: :query, wire: "originEndpointName"}

    # The status to filter the harvest jobs by. If specified, only harvest
    # jobs with this status will be returned.
    member status : (AWS::MediaPackageV2::HarvestJobStatus | ::String), "Status", converter: AWS::MediaPackageV2::Converters::HarvestJobStatus, ignore_serialize: true, http: {location: :query, wire: "includeStatus"}

    # The maximum number of harvest jobs to return in a single request. If
    # not specified, a default value will be used.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used for pagination. Provide this value in subsequent requests
    # to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # The response object containing the list of harvest jobs that match the
  # specified criteria.
  class ListHarvestJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of harvest job objects that match the specified criteria.
    member items : ::Array(AWS::MediaPackageV2::HarvestJob), "Items"

    # A token used for pagination. Include this value in subsequent requests
    # to retrieve the next set of results. If null, there are no more
    # results to retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # List the HTTP live streaming (HLS) manifest configuration.
  class ListHlsManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short short string that's appended to the endpoint URL. The manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index.
    # MediaPackage automatically inserts the format extension, such as
    # .m3u8. You can't use the same manifest name if you use HLS manifest
    # and low-latency HLS manifest. The manifestName on the HLSManifest
    # object overrides the manifestName you provided on the originEndpoint
    # object.
    member manifest_name : ::String, "ManifestName", required: true

    # A short string that's appended to the endpoint URL. The child manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default child manifest name, index_1. The
    # manifestName on the HLSManifest object overrides the manifestName you
    # provided on the originEndpoint object.
    member child_manifest_name : ::String, "ChildManifestName"

    # The egress domain URL for stream delivery from MediaPackage.
    member url : ::String, "Url"

    define_shape_methods
  end

  # List the low-latency HTTP live streaming (HLS) manifest configuration.
  class ListLowLatencyHlsManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short short string that's appended to the endpoint URL. The manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default manifest name, index.
    # MediaPackage automatically inserts the format extension, such as
    # .m3u8. You can't use the same manifest name if you use HLS manifest
    # and low-latency HLS manifest. The manifestName on the HLSManifest
    # object overrides the manifestName you provided on the originEndpoint
    # object.
    member manifest_name : ::String, "ManifestName", required: true

    # A short string that's appended to the endpoint URL. The child manifest
    # name creates a unique path to this endpoint. If you don't enter a
    # value, MediaPackage uses the default child manifest name, index_1. The
    # manifestName on the HLSManifest object overrides the manifestName you
    # provided on the originEndpoint object.
    member child_manifest_name : ::String, "ChildManifestName"

    # The egress domain URL for stream delivery from MediaPackage.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Summary information about a Microsoft Smooth Streaming (MSS) manifest
  # configuration. This provides key details about the MSS manifest without
  # including all configuration parameters.
  class ListMssManifestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the MSS manifest configuration.
    member manifest_name : ::String, "ManifestName", required: true

    # The URL for accessing the MSS manifest.
    member url : ::String, "Url"

    define_shape_methods
  end

  class ListOriginEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from the GET list request. Use the token to fetch
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListOriginEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The objects being returned.
    member items : ::Array(AWS::MediaPackageV2::OriginEndpointListConfiguration), "Items"

    # The pagination token from the GET list request. Use the token to fetch
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CloudWatch resource that you want to view tags for.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a map of the key-value pairs for the resource tag or tags
    # assigned to the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::MssManifestLayout, MssManifestLayout,
    {Full, "FULL", ""},
    {Compact, "COMPACT", ""},
  )

  # The multiview configuration for a channel. A multiview channel
  # composites video from several source channels into a single tiled output
  # stream. Players receive one standard HLS or DASH stream instead of
  # several separate streams. This setting is required when `InputType` is
  # `MULTIVIEW`, and can't be set for any other input type.
  class MultiviewConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The channels that players can use as tiles in this multiview channel's
    # output. Each source channel must be in the same channel group as the
    # multiview channel, and must have an `InputType` of `CMAF`. Only the
    # channels that you list here are available as tiles.
    member available_sources : ::Array(::String), "AvailableSources", required: true

    # **Required.**
    # The tile layouts that players can request from this multiview
    # channel's origin endpoints. Only the layouts that you list here are
    # available. Each layout must appear at most once.
    member available_layouts : ::Array((AWS::MediaPackageV2::MultiviewLayoutType | ::String)), "AvailableLayouts", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::MultiviewLayoutType), required: true

    define_shape_methods
  end

  # The multiview combination for a pinned manifest. MediaPackage serves the
  # manifest with this layout and these sources, so players request it
  # without an `aws.multiview` query parameter.
  #
  # If a request for a pinned manifest also includes an `aws.multiview`
  # query parameter, MediaPackage rejects the request, even when that
  # parameter requests the same combination.
  class MultiviewFilterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The layout that MediaPackage uses to composite the tiles into a single
    # output. This layout must be one of the `AvailableLayouts` of the
    # channel that this origin endpoint is on.
    member layout : (AWS::MediaPackageV2::MultiviewLayoutType | ::String), "Layout", converter: AWS::MediaPackageV2::Converters::MultiviewLayoutType, required: true

    # **Required.**
    # The source channels to composite, in tile order. Each channel must be
    # one of the `AvailableSources` of the channel that this origin endpoint
    # is on, and the number of channels must equal the number of tiles in
    # `Layout`.
    member sources : ::Array(::String), "Sources", required: true

    define_shape_methods
  end

  # A tile layout for a multiview channel. Each layout determines how many
  # source tiles are composited into the output and how those tiles are
  # arranged.
  #
  # The allowed values are:
  #
  # - `LAYOUT_2EH` – Two tiles of equal size, arranged horizontally.
  # - `LAYOUT_2PL` – Two tiles, with one larger primary tile.
  # - `LAYOUT_3EL` – Three tiles of equal size, arranged in two columns.
  # - `LAYOUT_3PL` – Three tiles, with one larger primary tile on the left
  #   and two stacked on the right.
  # - `LAYOUT_4E` – Four tiles of equal size, arranged in a two-by-two
  #   grid.
  # - `LAYOUT_4PL` – Four tiles, with one larger primary tile on the left
  #   and three stacked on the right.
  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::MultiviewLayoutType, MultiviewLayoutType,
    {Layout2Eh, "LAYOUT_2EH", ""},
    {Layout2Pl, "LAYOUT_2PL", ""},
    {Layout3El, "LAYOUT_3EL", ""},
    {Layout3Pl, "LAYOUT_3PL", ""},
    {Layout4E, "LAYOUT_4E", ""},
    {Layout4Pl, "LAYOUT_4PL", ""},
  )

  # The configuration of the origin endpoint.
  class OriginEndpointListConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The type of container attached to this origin endpoint. A container
    # type is a file format that encapsulates one or more media streams,
    # such as audio and video, into a single file.
    member container_type : (AWS::MediaPackageV2::ContainerType | ::String), "ContainerType", converter: AWS::MediaPackageV2::Converters::ContainerType, required: true

    # Any descriptive information that you want to add to the origin
    # endpoint for future identification purposes.
    member description : ::String, "Description"

    # The date and time the origin endpoint was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the origin endpoint was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    # An HTTP live streaming (HLS) manifest configuration.
    member hls_manifests : ::Array(AWS::MediaPackageV2::ListHlsManifestConfiguration), "HlsManifests"

    # A low-latency HLS manifest configuration.
    member low_latency_hls_manifests : ::Array(AWS::MediaPackageV2::ListLowLatencyHlsManifestConfiguration), "LowLatencyHlsManifests"

    # A DASH manifest configuration.
    member dash_manifests : ::Array(AWS::MediaPackageV2::ListDashManifestConfiguration), "DashManifests"

    # A list of Microsoft Smooth Streaming (MSS) manifest configurations
    # associated with the origin endpoint. Each configuration represents a
    # different MSS streaming option available from this endpoint.
    member mss_manifests : ::Array(AWS::MediaPackageV2::ListMssManifestConfiguration), "MssManifests"

    # The failover settings for the endpoint.
    member force_endpoint_error_configuration : AWS::MediaPackageV2::ForceEndpointErrorConfiguration, "ForceEndpointErrorConfiguration"

    # The separator character used in generated URIs for this origin
    # endpoint.
    member uri_separator : (AWS::MediaPackageV2::UriSeparator | ::String), "UriSeparator", converter: AWS::MediaPackageV2::Converters::UriSeparator

    # The output mode for stream names in egress manifests for this origin
    # endpoint.
    member stream_name_output_mode : (AWS::MediaPackageV2::StreamNameOutputMode | ::String), "StreamNameOutputMode", converter: AWS::MediaPackageV2::Converters::StreamNameOutputMode

    define_shape_methods
  end

  # The settings for what common media server data (CMSD) headers AWS
  # Elemental MediaPackage includes in responses to the CDN.
  class OutputHeaderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When true, AWS Elemental MediaPackage includes the MQCS in responses
    # to the CDN. This setting is valid only when `InputType` is `CMAF`.
    member publish_mqcs : ::Bool, "PublishMQCS"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::OutputLockingMode, OutputLockingMode,
    {EpochLocked, "EPOCH_LOCKED", ""},
    {NonEpochLocked, "NON_EPOCH_LOCKED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::OutputTimestampMode, OutputTimestampMode,
    {Passthrough, "PASSTHROUGH", ""},
    {RebasedToChannelStart, "REBASED_TO_CHANNEL_START", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::PresetSpeke20Audio, PresetSpeke20Audio,
    {PresetAudio1, "PRESET_AUDIO_1", ""},
    {PresetAudio2, "PRESET_AUDIO_2", ""},
    {PresetAudio3, "PRESET_AUDIO_3", ""},
    {Shared, "SHARED", ""},
    {Unencrypted, "UNENCRYPTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::PresetSpeke20Video, PresetSpeke20Video,
    {PresetVideo1, "PRESET_VIDEO_1", ""},
    {PresetVideo2, "PRESET_VIDEO_2", ""},
    {PresetVideo3, "PRESET_VIDEO_3", ""},
    {PresetVideo4, "PRESET_VIDEO_4", ""},
    {PresetVideo5, "PRESET_VIDEO_5", ""},
    {PresetVideo6, "PRESET_VIDEO_6", ""},
    {PresetVideo7, "PRESET_VIDEO_7", ""},
    {PresetVideo8, "PRESET_VIDEO_8", ""},
    {Shared, "SHARED", ""},
    {Unencrypted, "UNENCRYPTED", ""},
  )

  class PutChannelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The policy to attach to the specified channel.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutChannelPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutOriginEndpointPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    # **Required.**
    # The policy to attach to the specified origin endpoint.
    member policy : ::String, "Policy", required: true

    # The settings for using authorization headers between the MediaPackage
    # endpoint and your CDN.
    #
    # For information about CDN authorization, see [CDN authorization in
    # Elemental
    # MediaPackage](https://docs.aws.amazon.com/mediapackage/latest/userguide/cdn-auth.html)
    # in the MediaPackage user guide.
    member cdn_auth_configuration : AWS::MediaPackageV2::CdnAuthConfiguration, "CdnAuthConfiguration"

    define_shape_methods
  end

  class PutOriginEndpointPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ResetChannelStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel group that contains the channel that you are
    # resetting.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name of the channel that you are resetting.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class ResetChannelStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel group that contains the channel that you just
    # reset.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name of the channel that you just reset.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the channel that you
    # just reset.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The time that the channel was last reset.
    member reset_at : ::Time, "ResetAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class ResetOriginEndpointStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel group that contains the channel with the
    # origin endpoint that you are resetting.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name of the channel with the origin endpoint that you are
    # resetting.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the origin endpoint that you are resetting.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    define_shape_methods
  end

  class ResetOriginEndpointStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel group that contains the channel with the
    # origin endpoint that you just reset.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name of the channel with the origin endpoint that you just reset.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name of the origin endpoint that you just reset.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the endpoint that you
    # just reset.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The time that the origin endpoint was last reset.
    member reset_at : ::Time, "ResetAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The specified resource type wasn't found.
    member resource_type_not_found : (AWS::MediaPackageV2::ResourceTypeNotFound | ::String), "ResourceTypeNotFound", converter: AWS::MediaPackageV2::Converters::ResourceTypeNotFound

    define_shape_methods
  end

  # The specified resource doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ResourceTypeNotFound, ResourceTypeNotFound,
    {ChannelGroup, "CHANNEL_GROUP", ""},
    {Channel, "CHANNEL", ""},
    {OriginEndpoint, "ORIGIN_ENDPOINT", ""},
    {HarvestJob, "HARVEST_JOB", ""},
  )

  # Configuration parameters for where in an S3 bucket to place the
  # harvested content.
  class S3DestinationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an S3 bucket within which harvested content will be
    # exported.
    member bucket_name : ::String, "BucketName", required: true

    # **Required.**
    # The path within the specified S3 bucket where the harvested content
    # will be placed.
    member destination_path : ::String, "DestinationPath", required: true

    define_shape_methods
  end

  # The SCTE configuration.
  class Scte
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SCTE-35 message types that you want to be treated as ad markers in
    # the output.
    member scte_filter : ::Array((AWS::MediaPackageV2::ScteFilter | ::String)), "ScteFilter", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::ScteFilter)

    # Controls whether SCTE-35 messages are included in segment files.
    #
    # - None – SCTE-35 messages are not included in segments (default)
    # - All – SCTE-35 messages are embedded in segment data
    # - MatchesFilter – SCTE-35 messages which match the ScteFilter are
    #   embedded in segment data
    #
    # For DASH manifests, when set to `All` or `MatchesFilter`, an
    # `InbandEventStream` tag signals that SCTE messages are present in
    # segments. This setting works independently of manifest ad markers.
    member scte_in_segments : (AWS::MediaPackageV2::ScteInSegments | ::String), "ScteInSegments", converter: AWS::MediaPackageV2::Converters::ScteInSegments

    # A list of additional non-Ad SCTE-35 event types to treat as
    # advertisements. When configured, events matching these types produce
    # ad markers (such as `SCTE35-OUT` and `SCTE35-IN` in HLS DATERANGE
    # tags) in manifests.
    #
    # Valid values: `PROGRAM` | `CHAPTER` | `UNSCHEDULED_EVENT` |
    # `ALTERNATE_CONTENT_OPPORTUNITY` | `NETWORK`
    #
    # If you don't specify any values, the default is empty (only default ad
    # types are used).
    member custom_ad_types : ::Array((AWS::MediaPackageV2::CustomAdType | ::String)), "CustomAdTypes", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::CustomAdType)

    define_shape_methods
  end

  # The SCTE configuration.
  class ScteDash
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose how ad markers are included in the packaged content. If you
    # include ad markers in the content stream in your upstream encoders,
    # then you need to inform MediaPackage what to do with the ad markers in
    # the output.
    #
    # Value description:
    #
    # - `Binary` - The SCTE-35 marker is expressed as a hex-string (Base64
    #   string) rather than full XML.
    # - `XML` - The SCTE marker is expressed fully in XML.
    member ad_marker_dash : (AWS::MediaPackageV2::AdMarkerDash | ::String), "AdMarkerDash", converter: AWS::MediaPackageV2::Converters::AdMarkerDash

    # Controls which SCTE-35 events appear in DASH manifests. `ALL` includes
    # all non-implicit SCTE-35 events. `MATCHES_FILTER` includes only events
    # whose type matches the configured `ScteFilter`.
    #
    # If you don't specify a value, the default is `ALL`.
    member scte_in_manifests : (AWS::MediaPackageV2::ScteInManifests | ::String), "ScteInManifests", converter: AWS::MediaPackageV2::Converters::ScteInManifests

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ScteFilter, ScteFilter,
    {SpliceInsert, "SPLICE_INSERT", ""},
    {Break, "BREAK", ""},
    {ProviderAdvertisement, "PROVIDER_ADVERTISEMENT", ""},
    {DistributorAdvertisement, "DISTRIBUTOR_ADVERTISEMENT", ""},
    {ProviderPlacementOpportunity, "PROVIDER_PLACEMENT_OPPORTUNITY", ""},
    {DistributorPlacementOpportunity, "DISTRIBUTOR_PLACEMENT_OPPORTUNITY", ""},
    {ProviderOverlayPlacementOpportunity, "PROVIDER_OVERLAY_PLACEMENT_OPPORTUNITY", ""},
    {DistributorOverlayPlacementOpportunity, "DISTRIBUTOR_OVERLAY_PLACEMENT_OPPORTUNITY", ""},
    {Program, "PROGRAM", ""},
    {Chapter, "CHAPTER", ""},
    {UnscheduledEvent, "UNSCHEDULED_EVENT", ""},
    {AlternateContentOpportunity, "ALTERNATE_CONTENT_OPPORTUNITY", ""},
    {Network, "NETWORK", ""},
    {ProviderPromo, "PROVIDER_PROMO", ""},
    {DistributorPromo, "DISTRIBUTOR_PROMO", ""},
    {ProviderAdBlock, "PROVIDER_AD_BLOCK", ""},
    {DistributorAdBlock, "DISTRIBUTOR_AD_BLOCK", ""},
    {ContentIdentification, "CONTENT_IDENTIFICATION", ""},
    {CallAdServer, "CALL_AD_SERVER", ""},
  )

  # The SCTE configuration.
  class ScteHls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Ad markers indicate when ads should be inserted during playback. If
    # you include ad markers in the content stream in your upstream
    # encoders, then you need to inform MediaPackage what to do with the ad
    # markers in the output. Choose what you want MediaPackage to do with
    # the ad markers.
    #
    # Value description:
    #
    # - SCTE35_ENHANCED - Generate industry-standard CUE tag ad markers in
    #   HLS manifests based on SCTE-35 input messages from the input stream.
    # - DATERANGE - Insert EXT-X-DATERANGE tags to signal ad and program
    #   transition events in TS and CMAF manifests. If you use DATERANGE,
    #   you must set a programDateTimeIntervalSeconds value of 1 or higher.
    #   To learn more about DATERANGE, see [SCTE-35 Ad Marker
    #   EXT-X-DATERANGE](http://docs.aws.amazon.com/mediapackage/latest/ug/scte-35-ad-marker-ext-x-daterange.html).
    member ad_marker_hls : (AWS::MediaPackageV2::AdMarkerHls | ::String), "AdMarkerHls", converter: AWS::MediaPackageV2::Converters::AdMarkerHls

    # Controls which SCTE-35 events appear in HLS manifests. `ALL` includes
    # all non-implicit SCTE-35 events. `MATCHES_FILTER` includes only events
    # whose type matches the configured `ScteFilter`.
    #
    # If you don't specify a value, the default is `ALL`.
    member scte_in_manifests : (AWS::MediaPackageV2::ScteInManifests | ::String), "ScteInManifests", converter: AWS::MediaPackageV2::Converters::ScteInManifests

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ScteInManifests, ScteInManifests,
    {All, "ALL", ""},
    {MatchesFilter, "MATCHES_FILTER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ScteInSegments, ScteInSegments,
    {None, "NONE", ""},
    {All, "ALL", ""},
    {MatchesFilter, "MATCHES_FILTER", ""},
  )

  # The segment configuration, including the segment name, duration, and
  # other configuration values.
  class Segment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration (in seconds) of each segment. Enter a value equal to, or
    # a multiple of, the input segment duration. If the value that you enter
    # is different from the input segment duration, MediaPackage rounds
    # segments to the nearest multiple of the input segment duration.
    member segment_duration_seconds : ::Int32, "SegmentDurationSeconds"

    # The name that describes the segment. The name is the base name of the
    # segment used in all content manifests inside of the endpoint. You
    # can't use spaces in the name.
    member segment_name : ::String, "SegmentName"

    # When selected, MediaPackage bundles all audio tracks in a rendition
    # group. All other tracks in the stream can be used with any audio
    # rendition from the group.
    member ts_use_audio_rendition_group : ::Bool, "TsUseAudioRenditionGroup"

    # When selected, the stream set includes an additional I-frame only
    # stream, along with the other tracks. If false, this extra stream is
    # not included. MediaPackage generates an I-frame only stream from the
    # first rendition in the manifest. The service inserts EXT-I-FRAMES-ONLY
    # tags in the output manifest, and then generates and includes an
    # I-frames only playlist in the stream. This playlist permits player
    # functionality like fast forward and rewind.
    member include_iframe_only_streams : ::Bool, "IncludeIframeOnlyStreams"

    # By default, MediaPackage excludes all digital video broadcasting (DVB)
    # subtitles from the output. When selected, MediaPackage passes through
    # DVB subtitles into the output.
    member ts_include_dvb_subtitles : ::Bool, "TsIncludeDvbSubtitles"

    # The SCTE configuration options in the segment settings.
    member scte : AWS::MediaPackageV2::Scte, "Scte"

    member encryption : AWS::MediaPackageV2::Encryption, "Encryption"

    # The output timestamp mode for the origin endpoint's segments. This
    # setting is only configurable on channels with `OutputLockingMode` set
    # to `NON_EPOCH_LOCKED`. This value is immutable after endpoint
    # creation. If you don't specify a value, the default is `PASSTHROUGH`.
    #
    # The allowed values are:
    #
    # - `PASSTHROUGH` - Output PTS (Presentation Timestamp) values pass
    #   through unchanged from the input.
    # - `REBASED_TO_CHANNEL_START` - Output PTS is rebased relative to the
    #   channel start time.
    member output_timestamp_mode : (AWS::MediaPackageV2::OutputTimestampMode | ::String), "OutputTimestampMode", converter: AWS::MediaPackageV2::Converters::OutputTimestampMode

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The parameters for the SPEKE key provider.
  class SpekeKeyProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configure one or more content encryption keys for your endpoints that
    # use SPEKE Version 2.0. The encryption contract defines which content
    # keys are used to encrypt the audio and video tracks in your stream. To
    # configure the encryption contract, specify which audio and video
    # encryption presets to use.
    member encryption_contract_configuration : AWS::MediaPackageV2::EncryptionContractConfiguration, "EncryptionContractConfiguration", required: true

    # **Required.**
    # The unique identifier for the content. The service sends this to the
    # key server to identify the current endpoint. How unique you make this
    # depends on how fine-grained you want access controls to be. The
    # service does not permit you to use the same ID for two simultaneous
    # encryption processes. The resource ID is also known as the content ID.
    #
    # The following example shows a resource ID: `MovieNight20171126093045`
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The DRM solution provider you're using to protect your content during
    # distribution.
    member drm_systems : ::Array((AWS::MediaPackageV2::DrmSystem | ::String)), "DrmSystems", converter: ::JSON::ArrayConverter(AWS::MediaPackageV2::Converters::DrmSystem), required: true

    # **Required.**
    # The ARN for the IAM role granted by the key provider that provides
    # access to the key provider API. This role must have a trust policy
    # that allows MediaPackage to assume the role, and it must have a
    # sufficient permissions policy to allow access to the specific key
    # retrieval URL. Get this from your DRM solution provider.
    #
    # Valid format: `arn:aws:iam::{accountID}:role/{name}`. The following
    # example shows a role ARN: `arn:aws:iam::444455556666:role/SpekeAccess`
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The URL of the API Gateway proxy that you set up to talk to your key
    # server. The API Gateway proxy must reside in the same AWS Region as
    # MediaPackage and must start with https://.
    #
    # The following example shows a URL:
    # `https://1wm2dx1f33.execute-api.us-west-2.amazonaws.com/SpekeSample/copyProtection`
    member url : ::String, "Url", required: true

    # The ARN for the certificate that you imported to Amazon Web Services
    # Certificate Manager to add content key encryption to this endpoint.
    # For this feature to work, your DRM key provider must support content
    # key encryption.
    member certificate_arn : ::String, "CertificateArn"

    # Specifies the SPEKE version used with your DRM key provider. If you
    # don't specify a value, the default is `V2_0`.
    #
    # The allowed values are:
    #
    # - `V2_0` - Follows the SPEKE Version 2.0 contract and signals only the
    #   content key index in key requests. This is the default.
    # - `V2_1` - Follows the SPEKE Version 2.1 contract and additionally
    #   supports signaling the start and end times a content key is used
    #   for, using `ContentKeyPeriodConfiguration`.
    #
    # For more information, see [SPEKE Version 2.0
    # payload](https://docs.aws.amazon.com/speke/latest/documentation/standard-payload-components-v2.html).
    member speke_version : (AWS::MediaPackageV2::SpekeVersion | ::String), "SpekeVersion", converter: AWS::MediaPackageV2::Converters::SpekeVersion

    # The configuration that controls whether MediaPackage signals the start
    # and end times a content key is used for, in the `ContentKeyPeriod`
    # sent to your DRM key provider. Signaling this timing is supported only
    # when key rotation is enabled (`KeyRotationIntervalSeconds` is set to a
    # non-zero value) and `SpekeVersion` is `V2_1`. You can update these
    # settings on an existing origin endpoint.
    member content_key_period_configuration : AWS::MediaPackageV2::ContentKeyPeriodConfiguration, "ContentKeyPeriodConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::SpekeVersion, SpekeVersion,
    {V20, "V2_0", ""},
    {V21, "V2_1", ""},
  )

  # To insert an EXT-X-START tag in your HLS playlist, specify a StartTag
  # configuration object with a valid TimeOffset. When you do, you can also
  # optionally specify whether to include a PRECISE value in the EXT-X-START
  # tag.
  class StartTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the value for TIME-OFFSET within your EXT-X-START tag. Enter a
    # signed floating point value which, if positive, must be less than the
    # configured manifest duration minus three times the configured segment
    # target duration. If negative, the absolute value must be larger than
    # three times the configured segment target duration, and the absolute
    # value must be smaller than the configured manifest duration.
    member time_offset : ::Float32, "TimeOffset", converter: AWS::JSON::Float32Converter, required: true

    # Specify the value for PRECISE within your EXT-X-START tag. Leave
    # blank, or choose false, to use the default value NO. Choose yes to use
    # the value YES.
    member precise : ::Bool, "Precise"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::StreamNameOutputMode, StreamNameOutputMode,
    {Index, "INDEX", ""},
    {PassthroughName, "PASSTHROUGH_NAME", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the MediaPackage resource that you're adding tags to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Contains a map of the key-value pairs for the resource tag or tags
    # assigned to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request throughput limit was exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::TsEncryptionMethod, TsEncryptionMethod,
    {Aes128, "AES_128", ""},
    {SampleAes, "SAMPLE_AES", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the MediaPackage resource that you're removing tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateChannelGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # The expected current Entity Tag (ETag) for the resource. If the
    # specified ETag does not match the resource's current entity tag, the
    # update request will be rejected.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "x-amzn-update-if-match"}

    # Any descriptive information that you want to add to the channel group
    # for future identification purposes.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateChannelGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The output domain where the source stream is sent. Integrate the
    # domain with a downstream CDN (such as Amazon CloudFront) or playback
    # device.
    member egress_domain : ::String, "EgressDomain", required: true

    # **Required.**
    # The date and time the channel group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel group was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description for your channel group.
    member description : ::String, "Description"

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the
    # channel group.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # The expected current Entity Tag (ETag) for the resource. If the
    # specified ETag does not match the resource's current entity tag, the
    # update request will be rejected.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "x-amzn-update-if-match"}

    # Any descriptive information that you want to add to the channel for
    # future identification purposes.
    member description : ::String, "Description"

    # The configuration for input switching based on the media quality
    # confidence score (MQCS) as provided from AWS Elemental MediaLive. This
    # setting is valid only when `InputType` is `CMAF`.
    member input_switch_configuration : AWS::MediaPackageV2::InputSwitchConfiguration, "InputSwitchConfiguration"

    # The settings for what common media server data (CMSD) headers AWS
    # Elemental MediaPackage includes in responses to the CDN. This setting
    # is valid only when `InputType` is `CMAF`.
    member output_header_configuration : AWS::MediaPackageV2::OutputHeaderConfiguration, "OutputHeaderConfiguration"

    # The multiview configuration for the channel. This setting is required
    # when the channel's `InputType` is `MULTIVIEW`, and can't be set for
    # any other input type. Because `InputType` is immutable, you can change
    # a multiview channel's sources and layouts. You can't add or remove the
    # multiview configuration itself.
    member multiview_configuration : AWS::MediaPackageV2::MultiviewConfiguration, "MultiviewConfiguration"

    define_shape_methods
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The date and time the channel was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the channel was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The multiview configuration for the channel. This is present only when
    # `InputType` is `MULTIVIEW`.
    member multiview_configuration : AWS::MediaPackageV2::MultiviewConfiguration, "MultiviewConfiguration"

    # The multiview channels, in the same channel group, that list this
    # channel as an available source. This is a read-only field. You can't
    # delete a channel while any multiview channel still lists it as a
    # source. Use this field to find the multiview channels that you need to
    # update first.
    member attached_multiview_channels : ::Array(::String), "AttachedMultiviewChannels"

    # The description for your channel.
    member description : ::String, "Description"

    member ingest_endpoints : ::Array(AWS::MediaPackageV2::IngestEndpoint), "IngestEndpoints"

    # The input type is an immutable field. It defines whether the channel
    # allows CMAF ingest, HLS ingest, or server-side multiview output.
    # Multiview channels receive no ingest of their own. If unprovided, the
    # value defaults to HLS.
    #
    # The allowed values are:
    #
    # - `HLS` - The HLS streaming specification (which defines M3U8
    #   manifests and TS segments).
    # - `CMAF` - The DASH-IF CMAF Ingest specification (which defines CMAF
    #   segments with optional DASH manifests).
    # - `MULTIVIEW` – Server-side multiview. The channel receives no
    #   ingest of its own. Instead, it composites video from the source
    #   channels in its `MultiviewConfiguration` into a single tiled output
    #   stream.
    member input_type : (AWS::MediaPackageV2::InputType | ::String), "InputType", converter: AWS::MediaPackageV2::Converters::InputType

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the
    # channel.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for input switching based on the media quality
    # confidence score (MQCS) as provided from AWS Elemental MediaLive. This
    # setting is valid only when `InputType` is `CMAF`.
    member input_switch_configuration : AWS::MediaPackageV2::InputSwitchConfiguration, "InputSwitchConfiguration"

    # The settings for what common media server data (CMSD) headers AWS
    # Elemental MediaPackage includes in responses to the CDN. This setting
    # is valid only when `InputType` is `CMAF`.
    member output_header_configuration : AWS::MediaPackageV2::OutputHeaderConfiguration, "OutputHeaderConfiguration"

    # The output locking mode configured for the channel. This value is
    # immutable after channel creation.
    #
    # The allowed values are:
    #
    # - `EPOCH_LOCKED` - The channel uses epoch-locked behavior with
    #   deterministic sequence numbering and fixed segment boundaries
    #   aligned to epoch time.
    # - `NON_EPOCH_LOCKED` - The channel uses non-epoch-locked behavior with
    #   duration-based segment combining and monotonically increasing
    #   sequence numbers starting from 0.
    member output_locking_mode : (AWS::MediaPackageV2::OutputLockingMode | ::String), "OutputLockingMode", converter: AWS::MediaPackageV2::Converters::OutputLockingMode

    define_shape_methods
  end

  class UpdateOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelGroupName"}

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "OriginEndpointName"}

    # **Required.**
    # The type of container attached to this origin endpoint. A container
    # type is a file format that encapsulates one or more media streams,
    # such as audio and video, into a single file.
    member container_type : (AWS::MediaPackageV2::ContainerType | ::String), "ContainerType", converter: AWS::MediaPackageV2::Converters::ContainerType, required: true

    # The segment configuration, including the segment name, duration, and
    # other configuration values.
    member segment : AWS::MediaPackageV2::Segment, "Segment"

    # Any descriptive information that you want to add to the origin
    # endpoint for future identification purposes.
    member description : ::String, "Description"

    # The size of the window (in seconds) to create a window of the live
    # stream that's available for on-demand viewing. Viewers can start-over
    # or catch-up on content that falls within the window. The maximum
    # startover window is 1,209,600 seconds (14 days).
    member startover_window_seconds : ::Int32, "StartoverWindowSeconds"

    # An HTTP live streaming (HLS) manifest configuration.
    member hls_manifests : ::Array(AWS::MediaPackageV2::CreateHlsManifestConfiguration), "HlsManifests"

    # A low-latency HLS manifest configuration.
    member low_latency_hls_manifests : ::Array(AWS::MediaPackageV2::CreateLowLatencyHlsManifestConfiguration), "LowLatencyHlsManifests"

    # A DASH manifest configuration.
    member dash_manifests : ::Array(AWS::MediaPackageV2::CreateDashManifestConfiguration), "DashManifests"

    # A list of Microsoft Smooth Streaming (MSS) manifest configurations to
    # update for the origin endpoint. This replaces the existing MSS
    # manifest configurations.
    member mss_manifests : ::Array(AWS::MediaPackageV2::CreateMssManifestConfiguration), "MssManifests"

    # The failover settings for the endpoint.
    member force_endpoint_error_configuration : AWS::MediaPackageV2::ForceEndpointErrorConfiguration, "ForceEndpointErrorConfiguration"

    # The separator character to use in generated URIs for this origin
    # endpoint. This setting applies to all manifest types on the endpoint.
    # If you don't specify a value in the update request, the current value
    # is preserved.
    member uri_separator : (AWS::MediaPackageV2::UriSeparator | ::String), "UriSeparator", converter: AWS::MediaPackageV2::Converters::UriSeparator

    # The output mode for stream names in egress manifests. If you provide a
    # value, it must match the current value. You can't change the stream
    # name output mode after you create the endpoint.
    member stream_name_output_mode : (AWS::MediaPackageV2::StreamNameOutputMode | ::String), "StreamNameOutputMode", converter: AWS::MediaPackageV2::Converters::StreamNameOutputMode

    # The expected current Entity Tag (ETag) for the resource. If the
    # specified ETag does not match the resource's current entity tag, the
    # update request will be rejected.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "x-amzn-update-if-match"}

    define_shape_methods
  end

  class UpdateOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN associated with the resource.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name that describes the channel group. The name is the primary
    # identifier for the channel group, and must be unique for your account
    # in the AWS Region.
    member channel_group_name : ::String, "ChannelGroupName", required: true

    # **Required.**
    # The name that describes the channel. The name is the primary
    # identifier for the channel, and must be unique for your account in the
    # AWS Region and channel group.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name that describes the origin endpoint. The name is the primary
    # identifier for the origin endpoint, and and must be unique for your
    # account in the AWS Region and channel.
    member origin_endpoint_name : ::String, "OriginEndpointName", required: true

    # **Required.**
    # The type of container attached to this origin endpoint.
    member container_type : (AWS::MediaPackageV2::ContainerType | ::String), "ContainerType", converter: AWS::MediaPackageV2::Converters::ContainerType, required: true

    # **Required.**
    # The segment configuration, including the segment name, duration, and
    # other configuration values.
    member segment : AWS::MediaPackageV2::Segment, "Segment", required: true

    # **Required.**
    # The date and time the origin endpoint was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the origin endpoint was modified.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the origin endpoint.
    member description : ::String, "Description"

    # The size of the window (in seconds) to create a window of the live
    # stream that's available for on-demand viewing. Viewers can start-over
    # or catch-up on content that falls within the window.
    member startover_window_seconds : ::Int32, "StartoverWindowSeconds"

    # An HTTP live streaming (HLS) manifest configuration.
    member hls_manifests : ::Array(AWS::MediaPackageV2::GetHlsManifestConfiguration), "HlsManifests"

    # A low-latency HLS manifest configuration.
    member low_latency_hls_manifests : ::Array(AWS::MediaPackageV2::GetLowLatencyHlsManifestConfiguration), "LowLatencyHlsManifests"

    # The updated Microsoft Smooth Streaming (MSS) manifest configurations
    # for this origin endpoint.
    member mss_manifests : ::Array(AWS::MediaPackageV2::GetMssManifestConfiguration), "MssManifests"

    # The failover settings for the endpoint.
    member force_endpoint_error_configuration : AWS::MediaPackageV2::ForceEndpointErrorConfiguration, "ForceEndpointErrorConfiguration"

    # The separator character used in generated URIs for this origin
    # endpoint.
    member uri_separator : (AWS::MediaPackageV2::UriSeparator | ::String), "UriSeparator", converter: AWS::MediaPackageV2::Converters::UriSeparator

    # The output mode for stream names in egress manifests for this origin
    # endpoint.
    member stream_name_output_mode : (AWS::MediaPackageV2::StreamNameOutputMode | ::String), "StreamNameOutputMode", converter: AWS::MediaPackageV2::Converters::StreamNameOutputMode

    # The current Entity Tag (ETag) associated with this resource. The
    # entity tag can be used to safely make concurrent updates to the
    # resource.
    member e_tag : ::String, "ETag"

    # The comma-separated list of tag key:value pairs assigned to the origin
    # endpoint.
    member tags : ::Hash(::String, ::String), "tags"

    # A DASH manifest configuration.
    member dash_manifests : ::Array(AWS::MediaPackageV2::GetDashManifestConfiguration), "DashManifests"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::UriPathType, UriPathType,
    {Leaf, "LEAF", ""},
    {Root, "ROOT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::UriSeparator, UriSeparator,
    {Underscore, "UNDERSCORE", ""},
    {Hyphen, "HYPHEN", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The type of ValidationException.
    member validation_exception_type : (AWS::MediaPackageV2::ValidationExceptionType | ::String), "ValidationExceptionType", converter: AWS::MediaPackageV2::Converters::ValidationExceptionType

    define_shape_methods
  end

  # The input failed to meet the constraints specified by the AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageV2::ValidationExceptionType, ValidationExceptionType,
    {ContainerTypeImmutable, "CONTAINER_TYPE_IMMUTABLE", ""},
    {InvalidPaginationToken, "INVALID_PAGINATION_TOKEN", ""},
    {InvalidPaginationMaxResults, "INVALID_PAGINATION_MAX_RESULTS", ""},
    {InvalidPolicy, "INVALID_POLICY", ""},
    {InvalidRoleArn, "INVALID_ROLE_ARN", ""},
    {ManifestNameCollision, "MANIFEST_NAME_COLLISION", ""},
    {EncryptionMethodContainerTypeMismatch, "ENCRYPTION_METHOD_CONTAINER_TYPE_MISMATCH", ""},
    {CencIvIncompatible, "CENC_IV_INCOMPATIBLE", ""},
    {EncryptionContractWithoutAudioRenditionIncompatible, "ENCRYPTION_CONTRACT_WITHOUT_AUDIO_RENDITION_INCOMPATIBLE", ""},
    {EncryptionContractWithIsmContainerIncompatible, "ENCRYPTION_CONTRACT_WITH_ISM_CONTAINER_INCOMPATIBLE", ""},
    {EncryptionContractUnencrypted, "ENCRYPTION_CONTRACT_UNENCRYPTED", ""},
    {EncryptionContractShared, "ENCRYPTION_CONTRACT_SHARED", ""},
    {NumManifestsLow, "NUM_MANIFESTS_LOW", ""},
    {NumManifestsHigh, "NUM_MANIFESTS_HIGH", ""},
    {ManifestDrmSystemsIncompatible, "MANIFEST_DRM_SYSTEMS_INCOMPATIBLE", ""},
    {DrmSystemsEncryptionMethodIncompatible, "DRM_SYSTEMS_ENCRYPTION_METHOD_INCOMPATIBLE", ""},
    {RoleArnNotAssumable, "ROLE_ARN_NOT_ASSUMABLE", ""},
    {RoleArnLengthOutOfRange, "ROLE_ARN_LENGTH_OUT_OF_RANGE", ""},
    {RoleArnInvalidFormat, "ROLE_ARN_INVALID_FORMAT", ""},
    {UrlInvalid, "URL_INVALID", ""},
    {UrlScheme, "URL_SCHEME", ""},
    {UrlUserInfo, "URL_USER_INFO", ""},
    {UrlPort, "URL_PORT", ""},
    {UrlUnknownHost, "URL_UNKNOWN_HOST", ""},
    {UrlLocalAddress, "URL_LOCAL_ADDRESS", ""},
    {UrlLoopbackAddress, "URL_LOOPBACK_ADDRESS", ""},
    {UrlLinkLocalAddress, "URL_LINK_LOCAL_ADDRESS", ""},
    {UrlMulticastAddress, "URL_MULTICAST_ADDRESS", ""},
    {MemberInvalid, "MEMBER_INVALID", ""},
    {MemberMissing, "MEMBER_MISSING", ""},
    {MemberMinValue, "MEMBER_MIN_VALUE", ""},
    {MemberMaxValue, "MEMBER_MAX_VALUE", ""},
    {MemberMinLength, "MEMBER_MIN_LENGTH", ""},
    {MemberMaxLength, "MEMBER_MAX_LENGTH", ""},
    {MemberInvalidEnumValue, "MEMBER_INVALID_ENUM_VALUE", ""},
    {MemberDoesNotMatchPattern, "MEMBER_DOES_NOT_MATCH_PATTERN", ""},
    {InvalidManifestFilter, "INVALID_MANIFEST_FILTER", ""},
    {InvalidDrmSettings, "INVALID_DRM_SETTINGS", ""},
    {InvalidTimeDelaySeconds, "INVALID_TIME_DELAY_SECONDS", ""},
    {EndTimeEarlierThanStartTime, "END_TIME_EARLIER_THAN_START_TIME", ""},
    {TsContainerTypeWithDashManifest, "TS_CONTAINER_TYPE_WITH_DASH_MANIFEST", ""},
    {DirectModeWithTimingSource, "DIRECT_MODE_WITH_TIMING_SOURCE", ""},
    {NoneModeWithTimingSource, "NONE_MODE_WITH_TIMING_SOURCE", ""},
    {TimingSourceMissing, "TIMING_SOURCE_MISSING", ""},
    {UpdatePeriodSmallerThanSegmentDuration, "UPDATE_PERIOD_SMALLER_THAN_SEGMENT_DURATION", ""},
    {PeriodTriggersNoneSpecifiedWithAdditionalValues, "PERIOD_TRIGGERS_NONE_SPECIFIED_WITH_ADDITIONAL_VALUES", ""},
    {DrmSignalingMismatchSegmentEncryptionStatus, "DRM_SIGNALING_MISMATCH_SEGMENT_ENCRYPTION_STATUS", ""},
    {OnlyCmafInputTypeAllowForceEndpointErrorConfiguration, "ONLY_CMAF_INPUT_TYPE_ALLOW_FORCE_ENDPOINT_ERROR_CONFIGURATION", ""},
    {SourceDisruptionsEnabledIncorrectly, "SOURCE_DISRUPTIONS_ENABLED_INCORRECTLY", ""},
    {HarvestedManifestHasStartEndFilterConfiguration, "HARVESTED_MANIFEST_HAS_START_END_FILTER_CONFIGURATION", ""},
    {HarvestedManifestNotFoundOnEndpoint, "HARVESTED_MANIFEST_NOT_FOUND_ON_ENDPOINT", ""},
    {TooManyInProgressHarvestJobs, "TOO_MANY_IN_PROGRESS_HARVEST_JOBS", ""},
    {HarvestJobIneligibleForCancellation, "HARVEST_JOB_INELIGIBLE_FOR_CANCELLATION", ""},
    {InvalidHarvestJobDuration, "INVALID_HARVEST_JOB_DURATION", ""},
    {HarvestJobS3DestinationMissingOrIncomplete, "HARVEST_JOB_S3_DESTINATION_MISSING_OR_INCOMPLETE", ""},
    {HarvestJobUnableToWriteToS3Destination, "HARVEST_JOB_UNABLE_TO_WRITE_TO_S3_DESTINATION", ""},
    {HarvestJobCustomerEndpointReadAccessDenied, "HARVEST_JOB_CUSTOMER_ENDPOINT_READ_ACCESS_DENIED", ""},
    {ClipStartTimeWithStartOrEnd, "CLIP_START_TIME_WITH_START_OR_END", ""},
    {StartTagTimeOffsetInvalid, "START_TAG_TIME_OFFSET_INVALID", ""},
    {IncompatibleDashProfileDvbDashConfiguration, "INCOMPATIBLE_DASH_PROFILE_DVB_DASH_CONFIGURATION", ""},
    {DashDvbAttributesWithoutDvbDashProfile, "DASH_DVB_ATTRIBUTES_WITHOUT_DVB_DASH_PROFILE", ""},
    {IncompatibleDashCompactnessConfiguration, "INCOMPATIBLE_DASH_COMPACTNESS_CONFIGURATION", ""},
    {IncompatibleXmlEncoding, "INCOMPATIBLE_XML_ENCODING", ""},
    {CmafExcludeSegmentDrmMetadataIncompatibleContainerType, "CMAF_EXCLUDE_SEGMENT_DRM_METADATA_INCOMPATIBLE_CONTAINER_TYPE", ""},
    {OnlyCmafInputTypeAllowMqcsInputSwitching, "ONLY_CMAF_INPUT_TYPE_ALLOW_MQCS_INPUT_SWITCHING", ""},
    {OnlyCmafInputTypeAllowMqcsOutputConfiguration, "ONLY_CMAF_INPUT_TYPE_ALLOW_MQCS_OUTPUT_CONFIGURATION", ""},
    {OnlyCmafInputTypeAllowPreferredInputConfiguration, "ONLY_CMAF_INPUT_TYPE_ALLOW_PREFERRED_INPUT_CONFIGURATION", ""},
    {TsContainerTypeWithMssManifest, "TS_CONTAINER_TYPE_WITH_MSS_MANIFEST", ""},
    {CmafContainerTypeWithMssManifest, "CMAF_CONTAINER_TYPE_WITH_MSS_MANIFEST", ""},
    {IsmContainerTypeWithHlsManifest, "ISM_CONTAINER_TYPE_WITH_HLS_MANIFEST", ""},
    {IsmContainerTypeWithLlHlsManifest, "ISM_CONTAINER_TYPE_WITH_LL_HLS_MANIFEST", ""},
    {IsmContainerTypeWithDashManifest, "ISM_CONTAINER_TYPE_WITH_DASH_MANIFEST", ""},
    {IsmContainerTypeWithScte, "ISM_CONTAINER_TYPE_WITH_SCTE", ""},
    {IsmContainerWithKeyRotation, "ISM_CONTAINER_WITH_KEY_ROTATION", ""},
    {BatchGetSecretValueDenied, "BATCH_GET_SECRET_VALUE_DENIED", ""},
    {GetSecretValueDenied, "GET_SECRET_VALUE_DENIED", ""},
    {DescribeSecretDenied, "DESCRIBE_SECRET_DENIED", ""},
    {InvalidSecretFormat, "INVALID_SECRET_FORMAT", ""},
    {SecretIsNotOneKeyValuePair, "SECRET_IS_NOT_ONE_KEY_VALUE_PAIR", ""},
    {InvalidSecretKey, "INVALID_SECRET_KEY", ""},
    {InvalidSecretValue, "INVALID_SECRET_VALUE", ""},
    {SecretArnResourceNotFound, "SECRET_ARN_RESOURCE_NOT_FOUND", ""},
    {DecryptSecretFailed, "DECRYPT_SECRET_FAILED", ""},
    {TooManySecrets, "TOO_MANY_SECRETS", ""},
    {DuplicatedSecret, "DUPLICATED_SECRET", ""},
    {MalformedSecretArn, "MALFORMED_SECRET_ARN", ""},
    {SecretFromDifferentAccount, "SECRET_FROM_DIFFERENT_ACCOUNT", ""},
    {SecretFromDifferentRegion, "SECRET_FROM_DIFFERENT_REGION", ""},
    {InvalidSecret, "INVALID_SECRET", ""},
    {ResourceNotInSameRegion, "RESOURCE_NOT_IN_SAME_REGION", ""},
    {CertificateResourceNotFound, "CERTIFICATE_RESOURCE_NOT_FOUND", ""},
    {CertificateAccessDenied, "CERTIFICATE_ACCESS_DENIED", ""},
    {DescribeCertificateFailed, "DESCRIBE_CERTIFICATE_FAILED", ""},
    {InvalidCertificateStatus, "INVALID_CERTIFICATE_STATUS", ""},
    {InvalidCertificateKeyAlgorithm, "INVALID_CERTIFICATE_KEY_ALGORITHM", ""},
    {InvalidCertificateSignatureAlgorithm, "INVALID_CERTIFICATE_SIGNATURE_ALGORITHM", ""},
    {MissingCertificateDomainName, "MISSING_CERTIFICATE_DOMAIN_NAME", ""},
    {InvalidArn, "INVALID_ARN", ""},
    {ScteInManifestsInvalidConfiguration, "SCTE_IN_MANIFESTS_INVALID_CONFIGURATION", ""},
    {CustomAdTypesInvalidConfiguration, "CUSTOM_AD_TYPES_INVALID_CONFIGURATION", ""},
    {OnlyCmafInputTypeAllowOutputLockingMode, "ONLY_CMAF_INPUT_TYPE_ALLOW_OUTPUT_LOCKING_MODE", ""},
    {OnlyNonEpochLockedAllowOutputTimestampMode, "ONLY_NON_EPOCH_LOCKED_ALLOW_OUTPUT_TIMESTAMP_MODE", ""},
    {OutputTimestampModeImmutable, "OUTPUT_TIMESTAMP_MODE_IMMUTABLE", ""},
    {NonEpochLockedWithForceEndpointErrorConfiguration, "NON_EPOCH_LOCKED_WITH_FORCE_ENDPOINT_ERROR_CONFIGURATION", ""},
    {OnlyHlsInputTypeAllowStreamNameOutputMode, "ONLY_HLS_INPUT_TYPE_ALLOW_STREAM_NAME_OUTPUT_MODE", ""},
    {StreamNameOutputModeImmutable, "STREAM_NAME_OUTPUT_MODE_IMMUTABLE", ""},
    {MultiviewConfigurationRequired, "MULTIVIEW_CONFIGURATION_REQUIRED", ""},
    {MultiviewConfigurationNotAllowed, "MULTIVIEW_CONFIGURATION_NOT_ALLOWED", ""},
    {MultiviewSourceNotFound, "MULTIVIEW_SOURCE_NOT_FOUND", ""},
    {MultiviewSourceInvalidInputType, "MULTIVIEW_SOURCE_INVALID_INPUT_TYPE", ""},
    {MultiviewChannelPolicyNotAllowed, "MULTIVIEW_CHANNEL_POLICY_NOT_ALLOWED", ""},
    {MultiviewInputTypeWithLlHlsManifest, "MULTIVIEW_INPUT_TYPE_WITH_LL_HLS_MANIFEST", ""},
    {MultiviewInputTypeWithMssManifest, "MULTIVIEW_INPUT_TYPE_WITH_MSS_MANIFEST", ""},
    {MultiviewInputTypeWithIsmContainer, "MULTIVIEW_INPUT_TYPE_WITH_ISM_CONTAINER", ""},
    {MultiviewInputTypeWithFilterConfiguration, "MULTIVIEW_INPUT_TYPE_WITH_FILTER_CONFIGURATION", ""},
    {MultiviewInputTypeWithStartTag, "MULTIVIEW_INPUT_TYPE_WITH_START_TAG", ""},
    {MultiviewInputTypeWithHarvestJob, "MULTIVIEW_INPUT_TYPE_WITH_HARVEST_JOB", ""},
    {MultiviewResetNotAllowed, "MULTIVIEW_RESET_NOT_ALLOWED", ""},
    {MultiviewDuplicateSource, "MULTIVIEW_DUPLICATE_SOURCE", ""},
    {MultiviewDuplicateLayout, "MULTIVIEW_DUPLICATE_LAYOUT", ""},
    {MultiviewInputSwitchNotAllowed, "MULTIVIEW_INPUT_SWITCH_NOT_ALLOWED", ""},
    {MultiviewOutputHeaderNotAllowed, "MULTIVIEW_OUTPUT_HEADER_NOT_ALLOWED", ""},
    {MultiviewStartoverWindowNotAllowed, "MULTIVIEW_STARTOVER_WINDOW_NOT_ALLOWED", ""},
    {MultiviewInvalidTimeDelaySeconds, "MULTIVIEW_INVALID_TIME_DELAY_SECONDS", ""},
    {MultiviewManifestWindowTooLong, "MULTIVIEW_MANIFEST_WINDOW_TOO_LONG", ""},
    {MultiviewInputTypeWithIframeOnlyStreams, "MULTIVIEW_INPUT_TYPE_WITH_IFRAME_ONLY_STREAMS", ""},
    {MultiviewInputTypeWithNonEpochLocked, "MULTIVIEW_INPUT_TYPE_WITH_NON_EPOCH_LOCKED", ""},
    {MultiviewInputTypeWithSegmentDuration, "MULTIVIEW_INPUT_TYPE_WITH_SEGMENT_DURATION", ""},
    {MultiviewSourceNonEpochLocked, "MULTIVIEW_SOURCE_NON_EPOCH_LOCKED", ""},
    {MultiviewScteRequiresAvailsPeriodTrigger, "MULTIVIEW_SCTE_REQUIRES_AVAILS_PERIOD_TRIGGER", ""},
    {ContentKeyPeriodTimingWithoutKeyRotation, "CONTENT_KEY_PERIOD_TIMING_WITHOUT_KEY_ROTATION", ""},
    {ContentKeyPeriodTimingRequiresSpekeV21, "CONTENT_KEY_PERIOD_TIMING_REQUIRES_SPEKE_V2_1", ""},
    {MultiviewFilterConfigurationNotAllowed, "MULTIVIEW_FILTER_CONFIGURATION_NOT_ALLOWED", ""},
    {MultiviewFilterLayoutNotAvailable, "MULTIVIEW_FILTER_LAYOUT_NOT_AVAILABLE", ""},
    {MultiviewFilterSourceNotAvailable, "MULTIVIEW_FILTER_SOURCE_NOT_AVAILABLE", ""},
    {MultiviewFilterSourceCountMismatch, "MULTIVIEW_FILTER_SOURCE_COUNT_MISMATCH", ""},
    {MultiviewSourceChannelLimitExceeded, "MULTIVIEW_SOURCE_CHANNEL_LIMIT_EXCEEDED", ""},
    {MultiviewTsUseAudioRenditionGroupDisabled, "MULTIVIEW_TS_USE_AUDIO_RENDITION_GROUP_DISABLED", ""},
  )
end
