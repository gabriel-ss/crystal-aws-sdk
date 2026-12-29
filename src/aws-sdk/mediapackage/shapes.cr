require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaPackage
  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::AdMarkers, AdMarkers,
    {None, "NONE", ""},
    {Scte35Enhanced, "SCTE35_ENHANCED", ""},
    {Passthrough, "PASSTHROUGH", ""},
    {Daterange, "DATERANGE", ""},
  )

  # This setting allows the delivery restriction flags on SCTE-35
  # segmentation descriptors to determine whether a message signals an ad.
  # Choosing "NONE" means no SCTE-35 messages become ads. Choosing
  # "RESTRICTED" means SCTE-35 messages of the types specified in AdTriggers
  # that contain delivery restrictions will be treated as ads. Choosing
  # "UNRESTRICTED" means SCTE-35 messages of the types specified in
  # AdTriggers that do not contain delivery restrictions will be treated as
  # ads. Choosing "BOTH" means all SCTE-35 messages of the types specified
  # in AdTriggers will be treated as ads. Note that Splice Insert messages
  # do not have these flags and are always treated as ads if specified in
  # AdTriggers.
  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::AdsOnDeliveryRestrictions, AdsOnDeliveryRestrictions,
    {None, "NONE", ""},
    {Restricted, "RESTRICTED", ""},
    {Unrestricted, "UNRESTRICTED", ""},
    {Both, "BOTH", ""},
  )

  # CDN Authorization credentials
  class Authorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the secret in Secrets Manager that
    # your Content Distribution Network (CDN) uses for authorization to
    # access your endpoint.
    member cdn_identifier_secret : ::String, "cdnIdentifierSecret", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the IAM role that allows
    # MediaPackage to communicate with AWS Secrets Manager.
    member secrets_role_arn : ::String, "secretsRoleArn", required: true

    define_shape_methods
  end

  # A Channel resource configuration.
  class Channel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the Channel.
    member arn : ::String, "arn"

    # The date and time the Channel was created.
    member created_at : ::String, "createdAt"

    # A short text description of the Channel.
    member description : ::String, "description"

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    member hls_ingest : AWS::MediaPackage::HlsIngest, "hlsIngest"

    # The ID of the Channel.
    member id : ::String, "id"

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", egress_access_logs="
      @egress_access_logs.inspect(io)
      io << ", hls_ingest="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", ingress_access_logs="
      @ingress_access_logs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # A Common Media Application Format (CMAF) encryption configuration.
  class CmafEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional 128-bit, 16-byte hex value represented by a 32-character
    # string, used in conjunction with the key for encrypting blocks. If you
    # don't specify a value, then MediaPackage creates the constant
    # initialization vector (IV).
    member constant_initialization_vector : ::String, "constantInitializationVector"

    member encryption_method : (AWS::MediaPackage::CmafEncryptionMethod | ::String), "encryptionMethod", converter: AWS::MediaPackage::Converters::CmafEncryptionMethod

    # Time (in seconds) between each encryption key rotation.
    member key_rotation_interval_seconds : ::Int32, "keyRotationIntervalSeconds"

    # **Required.**
    member speke_key_provider : AWS::MediaPackage::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # The encryption method to use.
  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::CmafEncryptionMethod, CmafEncryptionMethod,
    {SampleAes, "SAMPLE_AES", ""},
    {AesCtr, "AES_CTR", ""},
  )

  # A Common Media Application Format (CMAF) packaging configuration.
  class CmafPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member encryption : AWS::MediaPackage::CmafEncryption, "encryption"

    # A list of HLS manifest configurations
    member hls_manifests : ::Array(AWS::MediaPackage::HlsManifest), "hlsManifests"

    # Duration (in seconds) of each segment. Actual segments will be rounded
    # to the nearest multiple of the source segment duration.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

    # An optional custom string that is prepended to the name of each
    # segment. If not specified, it defaults to the ChannelId.
    member segment_prefix : ::String, "segmentPrefix"

    member stream_selection : AWS::MediaPackage::StreamSelection, "streamSelection"

    define_shape_methods
  end

  # A Common Media Application Format (CMAF) packaging configuration.
  class CmafPackageCreateOrUpdateParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member encryption : AWS::MediaPackage::CmafEncryption, "encryption"

    # A list of HLS manifest configurations
    member hls_manifests : ::Array(AWS::MediaPackage::HlsManifestCreateOrUpdateParameters), "hlsManifests"

    # Duration (in seconds) of each segment. Actual segments will be rounded
    # to the nearest multiple of the source segment duration.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

    # An optional custom string that is prepended to the name of each
    # segment. If not specified, it defaults to the ChannelId.
    member segment_prefix : ::String, "segmentPrefix"

    member stream_selection : AWS::MediaPackage::StreamSelection, "streamSelection"

    define_shape_methods
  end

  # the option to configure log subscription.
  class ConfigureLogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    # **Required.**
    # The ID of the channel to log subscription.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    define_shape_methods
  end

  class ConfigureLogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the Channel.
    member arn : ::String, "arn"

    # The date and time the Channel was created.
    member created_at : ::String, "createdAt"

    # A short text description of the Channel.
    member description : ::String, "description"

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    member hls_ingest : AWS::MediaPackage::HlsIngest, "hlsIngest"

    # The ID of the Channel.
    member id : ::String, "id"

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", egress_access_logs="
      @egress_access_logs.inspect(io)
      io << ", hls_ingest="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", ingress_access_logs="
      @ingress_access_logs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # A new Channel configuration.
  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A short text description of the Channel.
    member description : ::String, "description"

    # **Required.**
    # The ID of the Channel. The ID must be unique within the region and it
    # cannot be changed after a Channel is created.
    member id : ::String, "id", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the Channel.
    member arn : ::String, "arn"

    # The date and time the Channel was created.
    member created_at : ::String, "createdAt"

    # A short text description of the Channel.
    member description : ::String, "description"

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    member hls_ingest : AWS::MediaPackage::HlsIngest, "hlsIngest"

    # The ID of the Channel.
    member id : ::String, "id"

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", egress_access_logs="
      @egress_access_logs.inspect(io)
      io << ", hls_ingest="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", ingress_access_logs="
      @ingress_access_logs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Configuration parameters used to create a new HarvestJob.
  class CreateHarvestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The end of the time-window which will be harvested
    member end_time : ::String, "endTime", required: true

    # **Required.**
    # The ID of the HarvestJob. The ID must be unique within the region and
    # it cannot be changed after the HarvestJob is submitted
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the OriginEndpoint that the HarvestJob will harvest from.
    # This cannot be changed after the HarvestJob is submitted.
    member origin_endpoint_id : ::String, "originEndpointId", required: true

    # **Required.**
    member s3_destination : AWS::MediaPackage::S3Destination, "s3Destination", required: true

    # **Required.**
    # The start of the time-window which will be harvested
    member start_time : ::String, "startTime", required: true

    define_shape_methods
  end

  class CreateHarvestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the HarvestJob.
    member arn : ::String, "arn"

    # The ID of the Channel that the HarvestJob will harvest from.
    member channel_id : ::String, "channelId"

    # The date and time the HarvestJob was submitted.
    member created_at : ::String, "createdAt"

    # The end of the time-window which will be harvested.
    member end_time : ::String, "endTime"

    # The ID of the HarvestJob. The ID must be unique within the region and
    # it cannot be changed after the HarvestJob is submitted.
    member id : ::String, "id"

    # The ID of the OriginEndpoint that the HarvestJob will harvest from.
    # This cannot be changed after the HarvestJob is submitted.
    member origin_endpoint_id : ::String, "originEndpointId"

    member s3_destination : AWS::MediaPackage::S3Destination, "s3Destination"

    # The start of the time-window which will be harvested.
    member start_time : ::String, "startTime"

    # The current status of the HarvestJob. Consider setting up a CloudWatch
    # Event to listen for HarvestJobs as they succeed or fail. In the event
    # of failure, the CloudWatch Event will include an explanation of why
    # the HarvestJob failed.
    member status : (AWS::MediaPackage::Status | ::String), "status", converter: AWS::MediaPackage::Converters::Status

    define_shape_methods
  end

  # Configuration parameters used to create a new OriginEndpoint.
  class CreateOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member authorization : AWS::MediaPackage::Authorization, "authorization"

    # **Required.**
    # The ID of the Channel that the OriginEndpoint will be associated with.
    # This cannot be changed after the OriginEndpoint is created.
    member channel_id : ::String, "channelId", required: true

    member cmaf_package : AWS::MediaPackage::CmafPackageCreateOrUpdateParameters, "cmafPackage"

    member dash_package : AWS::MediaPackage::DashPackage, "dashPackage"

    # A short text description of the OriginEndpoint.
    member description : ::String, "description"

    member hls_package : AWS::MediaPackage::HlsPackage, "hlsPackage"

    # **Required.**
    # The ID of the OriginEndpoint. The ID must be unique within the region
    # and it cannot be changed after the OriginEndpoint is created.
    member id : ::String, "id", required: true

    # A short string that will be used as the filename of the OriginEndpoint
    # URL (defaults to "index").
    member manifest_name : ::String, "manifestName"

    member mss_package : AWS::MediaPackage::MssPackage, "mssPackage"

    # Control whether origination of video is allowed for this
    # OriginEndpoint. If set to ALLOW, the OriginEndpoint may by requested,
    # pursuant to any other form of access control. If set to DENY, the
    # OriginEndpoint may not be requested. This can be helpful for Live to
    # VOD harvesting, or for temporarily disabling origination
    member origination : (AWS::MediaPackage::Origination | ::String), "origination", converter: AWS::MediaPackage::Converters::Origination

    # Maximum duration (seconds) of content to retain for startover
    # playback. If not specified, startover playback will be disabled for
    # the OriginEndpoint.
    member startover_window_seconds : ::Int32, "startoverWindowSeconds"

    member tags : ::Hash(::String, ::String), "tags"

    # Amount of delay (seconds) to enforce on the playback of live content.
    # If not specified, there will be no time delay in effect for the
    # OriginEndpoint.
    member time_delay_seconds : ::Int32, "timeDelaySeconds"

    # A list of source IP CIDR blocks that will be allowed to access the
    # OriginEndpoint.
    member whitelist : ::Array(::String), "whitelist"

    define_shape_methods
  end

  class CreateOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the OriginEndpoint.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackage::Authorization, "authorization"

    # The ID of the Channel the OriginEndpoint is associated with.
    member channel_id : ::String, "channelId"

    member cmaf_package : AWS::MediaPackage::CmafPackage, "cmafPackage"

    # The date and time the OriginEndpoint was created.
    member created_at : ::String, "createdAt"

    member dash_package : AWS::MediaPackage::DashPackage, "dashPackage"

    # A short text description of the OriginEndpoint.
    member description : ::String, "description"

    member hls_package : AWS::MediaPackage::HlsPackage, "hlsPackage"

    # The ID of the OriginEndpoint.
    member id : ::String, "id"

    # A short string appended to the end of the OriginEndpoint URL.
    member manifest_name : ::String, "manifestName"

    member mss_package : AWS::MediaPackage::MssPackage, "mssPackage"

    # Control whether origination of video is allowed for this
    # OriginEndpoint. If set to ALLOW, the OriginEndpoint may by requested,
    # pursuant to any other form of access control. If set to DENY, the
    # OriginEndpoint may not be requested. This can be helpful for Live to
    # VOD harvesting, or for temporarily disabling origination
    member origination : (AWS::MediaPackage::Origination | ::String), "origination", converter: AWS::MediaPackage::Converters::Origination

    # Maximum duration (seconds) of content to retain for startover
    # playback. If not specified, startover playback will be disabled for
    # the OriginEndpoint.
    member startover_window_seconds : ::Int32, "startoverWindowSeconds"

    member tags : ::Hash(::String, ::String), "tags"

    # Amount of delay (seconds) to enforce on the playback of live content.
    # If not specified, there will be no time delay in effect for the
    # OriginEndpoint.
    member time_delay_seconds : ::Int32, "timeDelaySeconds"

    # The URL of the packaged OriginEndpoint for consumption.
    member url : ::String, "url"

    # A list of source IP CIDR blocks that will be allowed to access the
    # OriginEndpoint.
    member whitelist : ::Array(::String), "whitelist"

    define_shape_methods
  end

  # A Dynamic Adaptive Streaming over HTTP (DASH) encryption configuration.
  class DashEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Time (in seconds) between each encryption key rotation.
    member key_rotation_interval_seconds : ::Int32, "keyRotationIntervalSeconds"

    # **Required.**
    member speke_key_provider : AWS::MediaPackage::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # A Dynamic Adaptive Streaming over HTTP (DASH) packaging configuration.
  class DashPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member ad_triggers : ::Array((AWS::MediaPackage::AdTriggersElement | ::String)), "adTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackage::Converters::AdTriggersElement)

    member ads_on_delivery_restrictions : (AWS::MediaPackage::AdsOnDeliveryRestrictions | ::String), "adsOnDeliveryRestrictions", converter: AWS::MediaPackage::Converters::AdsOnDeliveryRestrictions

    member encryption : AWS::MediaPackage::DashEncryption, "encryption"

    # When enabled, an I-Frame only stream will be included in the output.
    member include_iframe_only_stream : ::Bool, "includeIframeOnlyStream"

    # Determines the position of some tags in the Media Presentation
    # Description (MPD). When set to FULL, elements like SegmentTemplate and
    # ContentProtection are included in each Representation. When set to
    # COMPACT, duplicate elements are combined and presented at the
    # AdaptationSet level. When set to DRM_TOP_LEVEL_COMPACT, content
    # protection elements are placed the MPD level and referenced at the
    # AdaptationSet level.
    member manifest_layout : (AWS::MediaPackage::ManifestLayout | ::String), "manifestLayout", converter: AWS::MediaPackage::Converters::ManifestLayout

    # Time window (in seconds) contained in each manifest.
    member manifest_window_seconds : ::Int32, "manifestWindowSeconds"

    # Minimum duration (in seconds) that a player will buffer media before
    # starting the presentation.
    member min_buffer_time_seconds : ::Int32, "minBufferTimeSeconds"

    # Minimum duration (in seconds) between potential changes to the Dynamic
    # Adaptive Streaming over HTTP (DASH) Media Presentation Description
    # (MPD).
    member min_update_period_seconds : ::Int32, "minUpdatePeriodSeconds"

    # A list of triggers that controls when the outgoing Dynamic Adaptive
    # Streaming over HTTP (DASH) Media Presentation Description (MPD) will
    # be partitioned into multiple periods. If empty, the content will not
    # be partitioned into more than one period. If the list contains "ADS",
    # new periods will be created where the Channel source contains SCTE-35
    # ad markers.
    member period_triggers : ::Array((AWS::MediaPackage::PeriodTriggersElement | ::String)), "periodTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackage::Converters::PeriodTriggersElement)

    # The Dynamic Adaptive Streaming over HTTP (DASH) profile type. When set
    # to "HBBTV_1_5", HbbTV 1.5 compliant output is enabled. When set to
    # "DVB-DASH_2014", DVB-DASH 2014 compliant output is enabled.
    member profile : (AWS::MediaPackage::Profile | ::String), "profile", converter: AWS::MediaPackage::Converters::Profile

    # Duration (in seconds) of each segment. Actual segments will be rounded
    # to the nearest multiple of the source segment duration.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

    # Determines the type of SegmentTemplate included in the Media
    # Presentation Description (MPD). When set to NUMBER_WITH_TIMELINE, a
    # full timeline is presented in each SegmentTemplate, with $Number$
    # media URLs. When set to TIME_WITH_TIMELINE, a full timeline is
    # presented in each SegmentTemplate, with $Time$ media URLs. When set to
    # NUMBER_WITH_DURATION, only a duration is included in each
    # SegmentTemplate, with $Number$ media URLs.
    member segment_template_format : (AWS::MediaPackage::SegmentTemplateFormat | ::String), "segmentTemplateFormat", converter: AWS::MediaPackage::Converters::SegmentTemplateFormat

    member stream_selection : AWS::MediaPackage::StreamSelection, "streamSelection"

    # Duration (in seconds) to delay live content before presentation.
    member suggested_presentation_delay_seconds : ::Int32, "suggestedPresentationDelaySeconds"

    # Determines the type of UTCTiming included in the Media Presentation
    # Description (MPD)
    member utc_timing : (AWS::MediaPackage::UtcTiming | ::String), "utcTiming", converter: AWS::MediaPackage::Converters::UtcTiming

    # Specifies the value attribute of the UTCTiming field when utcTiming is
    # set to HTTP-ISO, HTTP-HEAD or HTTP-XSDATE
    member utc_timing_uri : ::String, "utcTimingUri"

    define_shape_methods
  end

  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Channel to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the OriginEndpoint to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a Channel.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DescribeChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the Channel.
    member arn : ::String, "arn"

    # The date and time the Channel was created.
    member created_at : ::String, "createdAt"

    # A short text description of the Channel.
    member description : ::String, "description"

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    member hls_ingest : AWS::MediaPackage::HlsIngest, "hlsIngest"

    # The ID of the Channel.
    member id : ::String, "id"

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", egress_access_logs="
      @egress_access_logs.inspect(io)
      io << ", hls_ingest="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", ingress_access_logs="
      @ingress_access_logs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class DescribeHarvestJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the HarvestJob.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DescribeHarvestJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the HarvestJob.
    member arn : ::String, "arn"

    # The ID of the Channel that the HarvestJob will harvest from.
    member channel_id : ::String, "channelId"

    # The date and time the HarvestJob was submitted.
    member created_at : ::String, "createdAt"

    # The end of the time-window which will be harvested.
    member end_time : ::String, "endTime"

    # The ID of the HarvestJob. The ID must be unique within the region and
    # it cannot be changed after the HarvestJob is submitted.
    member id : ::String, "id"

    # The ID of the OriginEndpoint that the HarvestJob will harvest from.
    # This cannot be changed after the HarvestJob is submitted.
    member origin_endpoint_id : ::String, "originEndpointId"

    member s3_destination : AWS::MediaPackage::S3Destination, "s3Destination"

    # The start of the time-window which will be harvested.
    member start_time : ::String, "startTime"

    # The current status of the HarvestJob. Consider setting up a CloudWatch
    # Event to listen for HarvestJobs as they succeed or fail. In the event
    # of failure, the CloudWatch Event will include an explanation of why
    # the HarvestJob failed.
    member status : (AWS::MediaPackage::Status | ::String), "status", converter: AWS::MediaPackage::Converters::Status

    define_shape_methods
  end

  class DescribeOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the OriginEndpoint.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DescribeOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the OriginEndpoint.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackage::Authorization, "authorization"

    # The ID of the Channel the OriginEndpoint is associated with.
    member channel_id : ::String, "channelId"

    member cmaf_package : AWS::MediaPackage::CmafPackage, "cmafPackage"

    # The date and time the OriginEndpoint was created.
    member created_at : ::String, "createdAt"

    member dash_package : AWS::MediaPackage::DashPackage, "dashPackage"

    # A short text description of the OriginEndpoint.
    member description : ::String, "description"

    member hls_package : AWS::MediaPackage::HlsPackage, "hlsPackage"

    # The ID of the OriginEndpoint.
    member id : ::String, "id"

    # A short string appended to the end of the OriginEndpoint URL.
    member manifest_name : ::String, "manifestName"

    member mss_package : AWS::MediaPackage::MssPackage, "mssPackage"

    # Control whether origination of video is allowed for this
    # OriginEndpoint. If set to ALLOW, the OriginEndpoint may by requested,
    # pursuant to any other form of access control. If set to DENY, the
    # OriginEndpoint may not be requested. This can be helpful for Live to
    # VOD harvesting, or for temporarily disabling origination
    member origination : (AWS::MediaPackage::Origination | ::String), "origination", converter: AWS::MediaPackage::Converters::Origination

    # Maximum duration (seconds) of content to retain for startover
    # playback. If not specified, startover playback will be disabled for
    # the OriginEndpoint.
    member startover_window_seconds : ::Int32, "startoverWindowSeconds"

    member tags : ::Hash(::String, ::String), "tags"

    # Amount of delay (seconds) to enforce on the playback of live content.
    # If not specified, there will be no time delay in effect for the
    # OriginEndpoint.
    member time_delay_seconds : ::Int32, "timeDelaySeconds"

    # The URL of the packaged OriginEndpoint for consumption.
    member url : ::String, "url"

    # A list of source IP CIDR blocks that will be allowed to access the
    # OriginEndpoint.
    member whitelist : ::Array(::String), "whitelist"

    define_shape_methods
  end

  # Configure egress access logging.
  class EgressAccessLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Customize the log group name.
    member log_group_name : ::String, "logGroupName"

    define_shape_methods
  end

  # Use encryptionContractConfiguration to configure one or more content
  # encryption keys for your endpoints that use SPEKE 2.0. The encryption
  # contract defines which content keys are used to encrypt the audio and
  # video tracks in your stream. To configure the encryption contract,
  # specify which audio and video encryption presets to use. Note the
  # following considerations when using encryptionContractConfiguration:
  # encryptionContractConfiguration can be used for DASH or CMAF endpoints
  # that use SPEKE 2.0. SPEKE 2.0 relies on the CPIX 2.3 specification. You
  # must disable key rotation for this endpoint by setting
  # keyRotationIntervalSeconds to 0.
  class EncryptionContractConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A collection of audio encryption presets.
    member preset_speke20_audio : (AWS::MediaPackage::PresetSpeke20Audio | ::String), "presetSpeke20Audio", converter: AWS::MediaPackage::Converters::PresetSpeke20Audio, required: true

    # **Required.**
    # A collection of video encryption presets.
    member preset_speke20_video : (AWS::MediaPackage::PresetSpeke20Video | ::String), "presetSpeke20Video", converter: AWS::MediaPackage::Converters::PresetSpeke20Video, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::EncryptionMethod, EncryptionMethod,
    {Aes128, "AES_128", ""},
    {SampleAes, "SAMPLE_AES", ""},
  )

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The client is not authorized to access the requested resource.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  # A HarvestJob resource configuration
  class HarvestJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the HarvestJob.
    member arn : ::String, "arn"

    # The ID of the Channel that the HarvestJob will harvest from.
    member channel_id : ::String, "channelId"

    # The date and time the HarvestJob was submitted.
    member created_at : ::String, "createdAt"

    # The end of the time-window which will be harvested.
    member end_time : ::String, "endTime"

    # The ID of the HarvestJob. The ID must be unique within the region and
    # it cannot be changed after the HarvestJob is submitted.
    member id : ::String, "id"

    # The ID of the OriginEndpoint that the HarvestJob will harvest from.
    # This cannot be changed after the HarvestJob is submitted.
    member origin_endpoint_id : ::String, "originEndpointId"

    member s3_destination : AWS::MediaPackage::S3Destination, "s3Destination"

    # The start of the time-window which will be harvested.
    member start_time : ::String, "startTime"

    # The current status of the HarvestJob. Consider setting up a CloudWatch
    # Event to listen for HarvestJobs as they succeed or fail. In the event
    # of failure, the CloudWatch Event will include an explanation of why
    # the HarvestJob failed.
    member status : (AWS::MediaPackage::Status | ::String), "status", converter: AWS::MediaPackage::Converters::Status

    define_shape_methods
  end

  # An HTTP Live Streaming (HLS) encryption configuration.
  class HlsEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A constant initialization vector for encryption (optional). When not
    # specified the initialization vector will be periodically rotated.
    member constant_initialization_vector : ::String, "constantInitializationVector"

    # The encryption method to use.
    member encryption_method : (AWS::MediaPackage::EncryptionMethod | ::String), "encryptionMethod", converter: AWS::MediaPackage::Converters::EncryptionMethod

    # Interval (in seconds) between each encryption key rotation.
    member key_rotation_interval_seconds : ::Int32, "keyRotationIntervalSeconds"

    # When enabled, the EXT-X-KEY tag will be repeated in output manifests.
    member repeat_ext_x_key : ::Bool, "repeatExtXKey"

    # **Required.**
    member speke_key_provider : AWS::MediaPackage::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # An HTTP Live Streaming (HLS) ingest resource configuration.
  class HlsIngest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of endpoints to which the source stream should be sent.
    member ingest_endpoints : ::Array(AWS::MediaPackage::IngestEndpoint), "ingestEndpoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ingest_endpoints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A HTTP Live Streaming (HLS) manifest configuration.
  class HlsManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This setting controls how ad markers are included in the packaged
    # OriginEndpoint. "NONE" will omit all SCTE-35 ad markers from the
    # output. "PASSTHROUGH" causes the manifest to contain a copy of the
    # SCTE-35 ad markers (comments) taken directly from the input HTTP Live
    # Streaming (HLS) manifest. "SCTE35_ENHANCED" generates ad markers and
    # blackout tags based on SCTE-35 messages in the input source.
    # "DATERANGE" inserts EXT-X-DATERANGE tags to signal ad and program
    # transition events in HLS and CMAF manifests. For this option, you must
    # set a programDateTimeIntervalSeconds value that is greater than 0.
    member ad_markers : (AWS::MediaPackage::AdMarkers | ::String), "adMarkers", converter: AWS::MediaPackage::Converters::AdMarkers

    # **Required.**
    # The ID of the manifest. The ID must be unique within the
    # OriginEndpoint and it cannot be changed after it is created.
    member id : ::String, "id", required: true

    # When enabled, an I-Frame only stream will be included in the output.
    member include_iframe_only_stream : ::Bool, "includeIframeOnlyStream"

    # An optional short string appended to the end of the OriginEndpoint
    # URL. If not specified, defaults to the manifestName for the
    # OriginEndpoint.
    member manifest_name : ::String, "manifestName"

    # The HTTP Live Streaming (HLS) playlist type. When either "EVENT" or
    # "VOD" is specified, a corresponding EXT-X-PLAYLIST-TYPE entry will be
    # included in the media playlist.
    member playlist_type : (AWS::MediaPackage::PlaylistType | ::String), "playlistType", converter: AWS::MediaPackage::Converters::PlaylistType

    # Time window (in seconds) contained in each parent manifest.
    member playlist_window_seconds : ::Int32, "playlistWindowSeconds"

    # The interval (in seconds) between each EXT-X-PROGRAM-DATE-TIME tag
    # inserted into manifests. Additionally, when an interval is specified
    # ID3Timed Metadata messages will be generated every 5 seconds using the
    # ingest time of the content. If the interval is not specified, or set
    # to 0, then no EXT-X-PROGRAM-DATE-TIME tags will be inserted into
    # manifests and no ID3Timed Metadata messages will be generated. Note
    # that irrespective of this parameter, if any ID3 Timed Metadata is
    # found in HTTP Live Streaming (HLS) input, it will be passed through to
    # HLS output.
    member program_date_time_interval_seconds : ::Int32, "programDateTimeIntervalSeconds"

    # The URL of the packaged OriginEndpoint for consumption.
    member url : ::String, "url"

    member ad_triggers : ::Array((AWS::MediaPackage::AdTriggersElement | ::String)), "adTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackage::Converters::AdTriggersElement)

    member ads_on_delivery_restrictions : (AWS::MediaPackage::AdsOnDeliveryRestrictions | ::String), "adsOnDeliveryRestrictions", converter: AWS::MediaPackage::Converters::AdsOnDeliveryRestrictions

    define_shape_methods
  end

  # A HTTP Live Streaming (HLS) manifest configuration.
  class HlsManifestCreateOrUpdateParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This setting controls how ad markers are included in the packaged
    # OriginEndpoint. "NONE" will omit all SCTE-35 ad markers from the
    # output. "PASSTHROUGH" causes the manifest to contain a copy of the
    # SCTE-35 ad markers (comments) taken directly from the input HTTP Live
    # Streaming (HLS) manifest. "SCTE35_ENHANCED" generates ad markers and
    # blackout tags based on SCTE-35 messages in the input source.
    # "DATERANGE" inserts EXT-X-DATERANGE tags to signal ad and program
    # transition events in HLS and CMAF manifests. For this option, you must
    # set a programDateTimeIntervalSeconds value that is greater than 0.
    member ad_markers : (AWS::MediaPackage::AdMarkers | ::String), "adMarkers", converter: AWS::MediaPackage::Converters::AdMarkers

    member ad_triggers : ::Array((AWS::MediaPackage::AdTriggersElement | ::String)), "adTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackage::Converters::AdTriggersElement)

    member ads_on_delivery_restrictions : (AWS::MediaPackage::AdsOnDeliveryRestrictions | ::String), "adsOnDeliveryRestrictions", converter: AWS::MediaPackage::Converters::AdsOnDeliveryRestrictions

    # **Required.**
    # The ID of the manifest. The ID must be unique within the
    # OriginEndpoint and it cannot be changed after it is created.
    member id : ::String, "id", required: true

    # When enabled, an I-Frame only stream will be included in the output.
    member include_iframe_only_stream : ::Bool, "includeIframeOnlyStream"

    # An optional short string appended to the end of the OriginEndpoint
    # URL. If not specified, defaults to the manifestName for the
    # OriginEndpoint.
    member manifest_name : ::String, "manifestName"

    # The HTTP Live Streaming (HLS) playlist type. When either "EVENT" or
    # "VOD" is specified, a corresponding EXT-X-PLAYLIST-TYPE entry will be
    # included in the media playlist.
    member playlist_type : (AWS::MediaPackage::PlaylistType | ::String), "playlistType", converter: AWS::MediaPackage::Converters::PlaylistType

    # Time window (in seconds) contained in each parent manifest.
    member playlist_window_seconds : ::Int32, "playlistWindowSeconds"

    # The interval (in seconds) between each EXT-X-PROGRAM-DATE-TIME tag
    # inserted into manifests. Additionally, when an interval is specified
    # ID3Timed Metadata messages will be generated every 5 seconds using the
    # ingest time of the content. If the interval is not specified, or set
    # to 0, then no EXT-X-PROGRAM-DATE-TIME tags will be inserted into
    # manifests and no ID3Timed Metadata messages will be generated. Note
    # that irrespective of this parameter, if any ID3 Timed Metadata is
    # found in HTTP Live Streaming (HLS) input, it will be passed through to
    # HLS output.
    member program_date_time_interval_seconds : ::Int32, "programDateTimeIntervalSeconds"

    define_shape_methods
  end

  # An HTTP Live Streaming (HLS) packaging configuration.
  class HlsPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This setting controls how ad markers are included in the packaged
    # OriginEndpoint. "NONE" will omit all SCTE-35 ad markers from the
    # output. "PASSTHROUGH" causes the manifest to contain a copy of the
    # SCTE-35 ad markers (comments) taken directly from the input HTTP Live
    # Streaming (HLS) manifest. "SCTE35_ENHANCED" generates ad markers and
    # blackout tags based on SCTE-35 messages in the input source.
    # "DATERANGE" inserts EXT-X-DATERANGE tags to signal ad and program
    # transition events in HLS and CMAF manifests. For this option, you must
    # set a programDateTimeIntervalSeconds value that is greater than 0.
    member ad_markers : (AWS::MediaPackage::AdMarkers | ::String), "adMarkers", converter: AWS::MediaPackage::Converters::AdMarkers

    member ad_triggers : ::Array((AWS::MediaPackage::AdTriggersElement | ::String)), "adTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackage::Converters::AdTriggersElement)

    member ads_on_delivery_restrictions : (AWS::MediaPackage::AdsOnDeliveryRestrictions | ::String), "adsOnDeliveryRestrictions", converter: AWS::MediaPackage::Converters::AdsOnDeliveryRestrictions

    member encryption : AWS::MediaPackage::HlsEncryption, "encryption"

    # When enabled, MediaPackage passes through digital video broadcasting
    # (DVB) subtitles into the output.
    member include_dvb_subtitles : ::Bool, "includeDvbSubtitles"

    # When enabled, an I-Frame only stream will be included in the output.
    member include_iframe_only_stream : ::Bool, "includeIframeOnlyStream"

    # The HTTP Live Streaming (HLS) playlist type. When either "EVENT" or
    # "VOD" is specified, a corresponding EXT-X-PLAYLIST-TYPE entry will be
    # included in the media playlist.
    member playlist_type : (AWS::MediaPackage::PlaylistType | ::String), "playlistType", converter: AWS::MediaPackage::Converters::PlaylistType

    # Time window (in seconds) contained in each parent manifest.
    member playlist_window_seconds : ::Int32, "playlistWindowSeconds"

    # The interval (in seconds) between each EXT-X-PROGRAM-DATE-TIME tag
    # inserted into manifests. Additionally, when an interval is specified
    # ID3Timed Metadata messages will be generated every 5 seconds using the
    # ingest time of the content. If the interval is not specified, or set
    # to 0, then no EXT-X-PROGRAM-DATE-TIME tags will be inserted into
    # manifests and no ID3Timed Metadata messages will be generated. Note
    # that irrespective of this parameter, if any ID3 Timed Metadata is
    # found in HTTP Live Streaming (HLS) input, it will be passed through to
    # HLS output.
    member program_date_time_interval_seconds : ::Int32, "programDateTimeIntervalSeconds"

    # Duration (in seconds) of each fragment. Actual fragments will be
    # rounded to the nearest multiple of the source fragment duration.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

    member stream_selection : AWS::MediaPackage::StreamSelection, "streamSelection"

    # When enabled, audio streams will be placed in rendition groups in the
    # output.
    member use_audio_rendition_group : ::Bool, "useAudioRenditionGroup"

    define_shape_methods
  end

  # An endpoint for ingesting source content for a Channel.
  class IngestEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system generated unique identifier for the IngestEndpoint
    member id : ::String, "id"

    # The system generated password for ingest authentication.
    member password : ::String, "password"

    # The ingest URL to which the source stream should be sent.
    member url : ::String, "url"

    # The system generated username for ingest authentication.
    member username : ::String, "username"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", url="
      @url.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configure ingress access logging.
  class IngressAccessLogs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Customize the log group name.
    member log_group_name : ::String, "logGroupName"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Upper bound on number of records to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to resume pagination from the end of a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Channel records.
    member channels : ::Array(AWS::MediaPackage::Channel), "channels"

    # A token that can be used to resume pagination from the end of the
    # collection.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channels="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListHarvestJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When specified, the request will return only HarvestJobs associated
    # with the given Channel ID.
    member include_channel_id : ::String, "IncludeChannelId", ignore_serialize: true, http: {location: :query, wire: "includeChannelId"}

    # When specified, the request will return only HarvestJobs in the given
    # status.
    member include_status : ::String, "IncludeStatus", ignore_serialize: true, http: {location: :query, wire: "includeStatus"}

    # The upper bound on the number of records to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to resume pagination from the end of a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListHarvestJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of HarvestJob records.
    member harvest_jobs : ::Array(AWS::MediaPackage::HarvestJob), "harvestJobs"

    # A token that can be used to resume pagination from the end of the
    # collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOriginEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When specified, the request will return only OriginEndpoints
    # associated with the given Channel ID.
    member channel_id : ::String, "ChannelId", ignore_serialize: true, http: {location: :query, wire: "channelId"}

    # The upper bound on the number of records to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to resume pagination from the end of a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListOriginEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that can be used to resume pagination from the end of the
    # collection.
    member next_token : ::String, "nextToken"

    # A list of OriginEndpoint records.
    member origin_endpoints : ::Array(AWS::MediaPackage::OriginEndpoint), "originEndpoints"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::ManifestLayout, ManifestLayout,
    {Full, "FULL", ""},
    {Compact, "COMPACT", ""},
    {DrmTopLevelCompact, "DRM_TOP_LEVEL_COMPACT", ""},
  )

  # A Microsoft Smooth Streaming (MSS) encryption configuration.
  class MssEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member speke_key_provider : AWS::MediaPackage::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # A Microsoft Smooth Streaming (MSS) packaging configuration.
  class MssPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member encryption : AWS::MediaPackage::MssEncryption, "encryption"

    # The time window (in seconds) contained in each manifest.
    member manifest_window_seconds : ::Int32, "manifestWindowSeconds"

    # The duration (in seconds) of each segment.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

    member stream_selection : AWS::MediaPackage::StreamSelection, "streamSelection"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource does not exist.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An OriginEndpoint resource configuration.
  class OriginEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the OriginEndpoint.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackage::Authorization, "authorization"

    # The ID of the Channel the OriginEndpoint is associated with.
    member channel_id : ::String, "channelId"

    member cmaf_package : AWS::MediaPackage::CmafPackage, "cmafPackage"

    # The date and time the OriginEndpoint was created.
    member created_at : ::String, "createdAt"

    member dash_package : AWS::MediaPackage::DashPackage, "dashPackage"

    # A short text description of the OriginEndpoint.
    member description : ::String, "description"

    member hls_package : AWS::MediaPackage::HlsPackage, "hlsPackage"

    # The ID of the OriginEndpoint.
    member id : ::String, "id"

    # A short string appended to the end of the OriginEndpoint URL.
    member manifest_name : ::String, "manifestName"

    member mss_package : AWS::MediaPackage::MssPackage, "mssPackage"

    # Control whether origination of video is allowed for this
    # OriginEndpoint. If set to ALLOW, the OriginEndpoint may by requested,
    # pursuant to any other form of access control. If set to DENY, the
    # OriginEndpoint may not be requested. This can be helpful for Live to
    # VOD harvesting, or for temporarily disabling origination
    member origination : (AWS::MediaPackage::Origination | ::String), "origination", converter: AWS::MediaPackage::Converters::Origination

    # Maximum duration (seconds) of content to retain for startover
    # playback. If not specified, startover playback will be disabled for
    # the OriginEndpoint.
    member startover_window_seconds : ::Int32, "startoverWindowSeconds"

    member tags : ::Hash(::String, ::String), "tags"

    # Amount of delay (seconds) to enforce on the playback of live content.
    # If not specified, there will be no time delay in effect for the
    # OriginEndpoint.
    member time_delay_seconds : ::Int32, "timeDelaySeconds"

    # The URL of the packaged OriginEndpoint for consumption.
    member url : ::String, "url"

    # A list of source IP CIDR blocks that will be allowed to access the
    # OriginEndpoint.
    member whitelist : ::Array(::String), "whitelist"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::Origination, Origination,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::PlaylistType, PlaylistType,
    {None, "NONE", ""},
    {Event, "EVENT", ""},
    {Vod, "VOD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::PresetSpeke20Audio, PresetSpeke20Audio,
    {PresetAudio1, "PRESET-AUDIO-1", ""},
    {PresetAudio2, "PRESET-AUDIO-2", ""},
    {PresetAudio3, "PRESET-AUDIO-3", ""},
    {Shared, "SHARED", ""},
    {Unencrypted, "UNENCRYPTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::PresetSpeke20Video, PresetSpeke20Video,
    {PresetVideo1, "PRESET-VIDEO-1", ""},
    {PresetVideo2, "PRESET-VIDEO-2", ""},
    {PresetVideo3, "PRESET-VIDEO-3", ""},
    {PresetVideo4, "PRESET-VIDEO-4", ""},
    {PresetVideo5, "PRESET-VIDEO-5", ""},
    {PresetVideo6, "PRESET-VIDEO-6", ""},
    {PresetVideo7, "PRESET-VIDEO-7", ""},
    {PresetVideo8, "PRESET-VIDEO-8", ""},
    {Shared, "SHARED", ""},
    {Unencrypted, "UNENCRYPTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::Profile, Profile,
    {None, "NONE", ""},
    {Hbbtv15, "HBBTV_1_5", ""},
    {Hybridcast, "HYBRIDCAST", ""},
    {DvbDash2014, "DVB_DASH_2014", ""},
  )

  # **Deprecated.**
  class RotateChannelCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the channel to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  # **Deprecated.**
  class RotateChannelCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the Channel.
    member arn : ::String, "arn"

    # The date and time the Channel was created.
    member created_at : ::String, "createdAt"

    # A short text description of the Channel.
    member description : ::String, "description"

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    member hls_ingest : AWS::MediaPackage::HlsIngest, "hlsIngest"

    # The ID of the Channel.
    member id : ::String, "id"

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", egress_access_logs="
      @egress_access_logs.inspect(io)
      io << ", hls_ingest="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", ingress_access_logs="
      @ingress_access_logs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class RotateIngestEndpointCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the channel the IngestEndpoint is on.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The id of the IngestEndpoint whose credentials should be rotated
    member ingest_endpoint_id : ::String, "IngestEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "IngestEndpointId"}

    define_shape_methods
  end

  class RotateIngestEndpointCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the Channel.
    member arn : ::String, "arn"

    # The date and time the Channel was created.
    member created_at : ::String, "createdAt"

    # A short text description of the Channel.
    member description : ::String, "description"

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    member hls_ingest : AWS::MediaPackage::HlsIngest, "hlsIngest"

    # The ID of the Channel.
    member id : ::String, "id"

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", egress_access_logs="
      @egress_access_logs.inspect(io)
      io << ", hls_ingest="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", ingress_access_logs="
      @ingress_access_logs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Configuration parameters for where in an S3 bucket to place the
  # harvested content
  class S3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an S3 bucket within which harvested content will be
    # exported
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The key in the specified S3 bucket where the harvested top-level
    # manifest will be placed.
    member manifest_key : ::String, "manifestKey", required: true

    # **Required.**
    # The IAM role used to write to the specified S3 bucket
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::SegmentTemplateFormat, SegmentTemplateFormat,
    {NumberWithTimeline, "NUMBER_WITH_TIMELINE", ""},
    {TimeWithTimeline, "TIME_WITH_TIMELINE", ""},
    {NumberWithDuration, "NUMBER_WITH_DURATION", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # A configuration for accessing an external Secure Packager and Encoder
  # Key Exchange (SPEKE) service that will provide encryption keys.
  class SpekeKeyProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An Amazon Resource Name (ARN) of a Certificate Manager certificate
    # that MediaPackage will use for enforcing secure end-to-end data
    # transfer with the key provider service.
    member certificate_arn : ::String, "certificateArn"

    member encryption_contract_configuration : AWS::MediaPackage::EncryptionContractConfiguration, "encryptionContractConfiguration"

    # **Required.**
    # The resource ID to include in key requests.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # An Amazon Resource Name (ARN) of an IAM role that AWS Elemental
    # MediaPackage will assume when accessing the key provider service.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The system IDs to include in key requests.
    member system_ids : ::Array(::String), "systemIds", required: true

    # **Required.**
    # The URL of the external key provider service.
    member url : ::String, "url", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::Status, Status,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::StreamOrder, StreamOrder,
    {Original, "ORIGINAL", ""},
    {VideoBitrateAscending, "VIDEO_BITRATE_ASCENDING", ""},
    {VideoBitrateDescending, "VIDEO_BITRATE_DESCENDING", ""},
  )

  # A StreamSelection configuration.
  class StreamSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum video bitrate (bps) to include in output.
    member max_video_bits_per_second : ::Int32, "maxVideoBitsPerSecond"

    # The minimum video bitrate (bps) to include in output.
    member min_video_bits_per_second : ::Int32, "minVideoBitsPerSecond"

    # A directive that determines the order of streams in the output.
    member stream_order : (AWS::MediaPackage::StreamOrder | ::String), "streamOrder", converter: AWS::MediaPackage::Converters::StreamOrder

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The client has exceeded their resource or throttling limits.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  struct UnprocessableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The parameters sent in the request are not valid.
  class UnprocessableEntityException < ServiceError
    json_error UnprocessableEntityExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key(s) of tag to be deleted
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Configuration parameters used to update the Channel.
  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A short text description of the Channel.
    member description : ::String, "description"

    # **Required.**
    # The ID of the Channel to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the Channel.
    member arn : ::String, "arn"

    # The date and time the Channel was created.
    member created_at : ::String, "createdAt"

    # A short text description of the Channel.
    member description : ::String, "description"

    member egress_access_logs : AWS::MediaPackage::EgressAccessLogs, "egressAccessLogs"

    member hls_ingest : AWS::MediaPackage::HlsIngest, "hlsIngest"

    # The ID of the Channel.
    member id : ::String, "id"

    member ingress_access_logs : AWS::MediaPackage::IngressAccessLogs, "ingressAccessLogs"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", egress_access_logs="
      @egress_access_logs.inspect(io)
      io << ", hls_ingest="
      io << "[REDACTED]"
      io << ", id="
      @id.inspect(io)
      io << ", ingress_access_logs="
      @ingress_access_logs.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Configuration parameters used to update an existing OriginEndpoint.
  class UpdateOriginEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member authorization : AWS::MediaPackage::Authorization, "authorization"

    member cmaf_package : AWS::MediaPackage::CmafPackageCreateOrUpdateParameters, "cmafPackage"

    member dash_package : AWS::MediaPackage::DashPackage, "dashPackage"

    # A short text description of the OriginEndpoint.
    member description : ::String, "description"

    member hls_package : AWS::MediaPackage::HlsPackage, "hlsPackage"

    # **Required.**
    # The ID of the OriginEndpoint to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # A short string that will be appended to the end of the Endpoint URL.
    member manifest_name : ::String, "manifestName"

    member mss_package : AWS::MediaPackage::MssPackage, "mssPackage"

    # Control whether origination of video is allowed for this
    # OriginEndpoint. If set to ALLOW, the OriginEndpoint may by requested,
    # pursuant to any other form of access control. If set to DENY, the
    # OriginEndpoint may not be requested. This can be helpful for Live to
    # VOD harvesting, or for temporarily disabling origination
    member origination : (AWS::MediaPackage::Origination | ::String), "origination", converter: AWS::MediaPackage::Converters::Origination

    # Maximum duration (in seconds) of content to retain for startover
    # playback. If not specified, startover playback will be disabled for
    # the OriginEndpoint.
    member startover_window_seconds : ::Int32, "startoverWindowSeconds"

    # Amount of delay (in seconds) to enforce on the playback of live
    # content. If not specified, there will be no time delay in effect for
    # the OriginEndpoint.
    member time_delay_seconds : ::Int32, "timeDelaySeconds"

    # A list of source IP CIDR blocks that will be allowed to access the
    # OriginEndpoint.
    member whitelist : ::Array(::String), "whitelist"

    define_shape_methods
  end

  class UpdateOriginEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) assigned to the OriginEndpoint.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackage::Authorization, "authorization"

    # The ID of the Channel the OriginEndpoint is associated with.
    member channel_id : ::String, "channelId"

    member cmaf_package : AWS::MediaPackage::CmafPackage, "cmafPackage"

    # The date and time the OriginEndpoint was created.
    member created_at : ::String, "createdAt"

    member dash_package : AWS::MediaPackage::DashPackage, "dashPackage"

    # A short text description of the OriginEndpoint.
    member description : ::String, "description"

    member hls_package : AWS::MediaPackage::HlsPackage, "hlsPackage"

    # The ID of the OriginEndpoint.
    member id : ::String, "id"

    # A short string appended to the end of the OriginEndpoint URL.
    member manifest_name : ::String, "manifestName"

    member mss_package : AWS::MediaPackage::MssPackage, "mssPackage"

    # Control whether origination of video is allowed for this
    # OriginEndpoint. If set to ALLOW, the OriginEndpoint may by requested,
    # pursuant to any other form of access control. If set to DENY, the
    # OriginEndpoint may not be requested. This can be helpful for Live to
    # VOD harvesting, or for temporarily disabling origination
    member origination : (AWS::MediaPackage::Origination | ::String), "origination", converter: AWS::MediaPackage::Converters::Origination

    # Maximum duration (seconds) of content to retain for startover
    # playback. If not specified, startover playback will be disabled for
    # the OriginEndpoint.
    member startover_window_seconds : ::Int32, "startoverWindowSeconds"

    member tags : ::Hash(::String, ::String), "tags"

    # Amount of delay (seconds) to enforce on the playback of live content.
    # If not specified, there will be no time delay in effect for the
    # OriginEndpoint.
    member time_delay_seconds : ::Int32, "timeDelaySeconds"

    # The URL of the packaged OriginEndpoint for consumption.
    member url : ::String, "url"

    # A list of source IP CIDR blocks that will be allowed to access the
    # OriginEndpoint.
    member whitelist : ::Array(::String), "whitelist"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::UtcTiming, UtcTiming,
    {None, "NONE", ""},
    {HttpHead, "HTTP-HEAD", ""},
    {HttpIso, "HTTP-ISO", ""},
    {HttpXsdate, "HTTP-XSDATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::AdTriggersElement, AdTriggersElement,
    {SpliceInsert, "SPLICE_INSERT", ""},
    {Break, "BREAK", ""},
    {ProviderAdvertisement, "PROVIDER_ADVERTISEMENT", ""},
    {DistributorAdvertisement, "DISTRIBUTOR_ADVERTISEMENT", ""},
    {ProviderPlacementOpportunity, "PROVIDER_PLACEMENT_OPPORTUNITY", ""},
    {DistributorPlacementOpportunity, "DISTRIBUTOR_PLACEMENT_OPPORTUNITY", ""},
    {ProviderOverlayPlacementOpportunity, "PROVIDER_OVERLAY_PLACEMENT_OPPORTUNITY", ""},
    {DistributorOverlayPlacementOpportunity, "DISTRIBUTOR_OVERLAY_PLACEMENT_OPPORTUNITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackage::PeriodTriggersElement, PeriodTriggersElement,
    {Ads, "ADS", ""},
  )
end
