require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaPackageVod
  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::AdMarkers, AdMarkers,
    {None, "NONE", ""},
    {Scte35Enhanced, "SCTE35_ENHANCED", ""},
    {Passthrough, "PASSTHROUGH", ""},
  )

  # A MediaPackage VOD Asset resource.
  class AssetShallow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Asset.
    member arn : ::String, "arn"

    # The time the Asset was initially submitted for Ingest.
    member created_at : ::String, "createdAt"

    # The unique identifier for the Asset.
    member id : ::String, "id"

    # The ID of the PackagingGroup for the Asset.
    member packaging_group_id : ::String, "packagingGroupId"

    # The resource ID to include in SPEKE key requests.
    member resource_id : ::String, "resourceId"

    # ARN of the source object in S3.
    member source_arn : ::String, "sourceArn"

    # The IAM role ARN used to access the source S3 bucket.
    member source_role_arn : ::String, "sourceRoleArn"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # CDN Authorization credentials
  class Authorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the secret in AWS Secrets Manager
    # that is used for CDN authorization.
    member cdn_identifier_secret : ::String, "cdnIdentifierSecret", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the IAM role that allows
    # MediaPackage to communicate with AWS Secrets Manager.
    member secrets_role_arn : ::String, "secretsRoleArn", required: true

    define_shape_methods
  end

  # A CMAF encryption configuration.
  class CmafEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional 128-bit, 16-byte hex value represented by a 32-character
    # string, used in conjunction with the key for encrypting blocks. If you
    # don't specify a value, then MediaPackage creates the constant
    # initialization vector (IV).
    member constant_initialization_vector : ::String, "constantInitializationVector"

    # **Required.**
    member speke_key_provider : AWS::MediaPackageVod::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # A CMAF packaging configuration.
  class CmafPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member encryption : AWS::MediaPackageVod::CmafEncryption, "encryption"

    # **Required.**
    # A list of HLS manifest configurations.
    member hls_manifests : ::Array(AWS::MediaPackageVod::HlsManifest), "hlsManifests", required: true

    # When includeEncoderConfigurationInSegments is set to true,
    # MediaPackage places your encoder's Sequence Parameter Set (SPS),
    # Picture Parameter Set (PPS), and Video Parameter Set (VPS) metadata in
    # every video segment instead of in the init fragment. This lets you use
    # different SPS/PPS/VPS settings for your assets during content
    # playback.
    member include_encoder_configuration_in_segments : ::Bool, "includeEncoderConfigurationInSegments"

    # Duration (in seconds) of each fragment. Actual fragments will be
    # rounded to the nearest multiple of the source fragment duration.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

    define_shape_methods
  end

  # The option to configure log subscription.
  class ConfigureLogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member egress_access_logs : AWS::MediaPackageVod::EgressAccessLogs, "egressAccessLogs"

    # **Required.**
    # The ID of a MediaPackage VOD PackagingGroup resource.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class ConfigureLogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the PackagingGroup.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackageVod::Authorization, "authorization"

    # The time the PackagingGroup was created.
    member created_at : ::String, "createdAt"

    # The fully qualified domain name for Assets in the PackagingGroup.
    member domain_name : ::String, "domainName"

    member egress_access_logs : AWS::MediaPackageVod::EgressAccessLogs, "egressAccessLogs"

    # The ID of the PackagingGroup.
    member id : ::String, "id"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A new MediaPackage VOD Asset configuration.
  class CreateAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Asset.
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the PackagingGroup for the Asset.
    member packaging_group_id : ::String, "packagingGroupId", required: true

    # The resource ID to include in SPEKE key requests.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # ARN of the source object in S3.
    member source_arn : ::String, "sourceArn", required: true

    # **Required.**
    # The IAM role ARN used to access the source S3 bucket.
    member source_role_arn : ::String, "sourceRoleArn", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Asset.
    member arn : ::String, "arn"

    # The time the Asset was initially submitted for Ingest.
    member created_at : ::String, "createdAt"

    # The list of egress endpoints available for the Asset.
    member egress_endpoints : ::Array(AWS::MediaPackageVod::EgressEndpoint), "egressEndpoints"

    # The unique identifier for the Asset.
    member id : ::String, "id"

    # The ID of the PackagingGroup for the Asset.
    member packaging_group_id : ::String, "packagingGroupId"

    # The resource ID to include in SPEKE key requests.
    member resource_id : ::String, "resourceId"

    # ARN of the source object in S3.
    member source_arn : ::String, "sourceArn"

    # The IAM role_arn used to access the source S3 bucket.
    member source_role_arn : ::String, "sourceRoleArn"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A new MediaPackage VOD PackagingConfiguration resource configuration.
  class CreatePackagingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member cmaf_package : AWS::MediaPackageVod::CmafPackage, "cmafPackage"

    member dash_package : AWS::MediaPackageVod::DashPackage, "dashPackage"

    member hls_package : AWS::MediaPackageVod::HlsPackage, "hlsPackage"

    # **Required.**
    # The ID of the PackagingConfiguration.
    member id : ::String, "id", required: true

    member mss_package : AWS::MediaPackageVod::MssPackage, "mssPackage"

    # **Required.**
    # The ID of a PackagingGroup.
    member packaging_group_id : ::String, "packagingGroupId", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePackagingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the PackagingConfiguration.
    member arn : ::String, "arn"

    member cmaf_package : AWS::MediaPackageVod::CmafPackage, "cmafPackage"

    # The time the PackagingConfiguration was created.
    member created_at : ::String, "createdAt"

    member dash_package : AWS::MediaPackageVod::DashPackage, "dashPackage"

    member hls_package : AWS::MediaPackageVod::HlsPackage, "hlsPackage"

    # The ID of the PackagingConfiguration.
    member id : ::String, "id"

    member mss_package : AWS::MediaPackageVod::MssPackage, "mssPackage"

    # The ID of a PackagingGroup.
    member packaging_group_id : ::String, "packagingGroupId"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A new MediaPackage VOD PackagingGroup resource configuration.
  class CreatePackagingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member authorization : AWS::MediaPackageVod::Authorization, "authorization"

    member egress_access_logs : AWS::MediaPackageVod::EgressAccessLogs, "egressAccessLogs"

    # **Required.**
    # The ID of the PackagingGroup.
    member id : ::String, "id", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePackagingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the PackagingGroup.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackageVod::Authorization, "authorization"

    # The time the PackagingGroup was created.
    member created_at : ::String, "createdAt"

    # The fully qualified domain name for Assets in the PackagingGroup.
    member domain_name : ::String, "domainName"

    member egress_access_logs : AWS::MediaPackageVod::EgressAccessLogs, "egressAccessLogs"

    # The ID of the PackagingGroup.
    member id : ::String, "id"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A Dynamic Adaptive Streaming over HTTP (DASH) encryption configuration.
  class DashEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member speke_key_provider : AWS::MediaPackageVod::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # A DASH manifest configuration.
  class DashManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Determines the position of some tags in the Media Presentation
    # Description (MPD). When set to FULL, elements like SegmentTemplate and
    # ContentProtection are included in each Representation. When set to
    # COMPACT, duplicate elements are combined and presented at the
    # AdaptationSet level.
    member manifest_layout : (AWS::MediaPackageVod::ManifestLayout | ::String), "manifestLayout", converter: AWS::MediaPackageVod::Converters::ManifestLayout

    # An optional string to include in the name of the manifest.
    member manifest_name : ::String, "manifestName"

    # Minimum duration (in seconds) that a player will buffer media before
    # starting the presentation.
    member min_buffer_time_seconds : ::Int32, "minBufferTimeSeconds"

    # The Dynamic Adaptive Streaming over HTTP (DASH) profile type. When set
    # to "HBBTV_1_5", HbbTV 1.5 compliant output is enabled.
    member profile : (AWS::MediaPackageVod::Profile | ::String), "profile", converter: AWS::MediaPackageVod::Converters::Profile

    # The source of scte markers used. When set to SEGMENTS, the scte
    # markers are sourced from the segments of the ingested content. When
    # set to MANIFEST, the scte markers are sourced from the manifest of the
    # ingested content.
    member scte_markers_source : (AWS::MediaPackageVod::ScteMarkersSource | ::String), "scteMarkersSource", converter: AWS::MediaPackageVod::Converters::ScteMarkersSource

    member stream_selection : AWS::MediaPackageVod::StreamSelection, "streamSelection"

    define_shape_methods
  end

  # A Dynamic Adaptive Streaming over HTTP (DASH) packaging configuration.
  class DashPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of DASH manifest configurations.
    member dash_manifests : ::Array(AWS::MediaPackageVod::DashManifest), "dashManifests", required: true

    member encryption : AWS::MediaPackageVod::DashEncryption, "encryption"

    # When includeEncoderConfigurationInSegments is set to true,
    # MediaPackage places your encoder's Sequence Parameter Set (SPS),
    # Picture Parameter Set (PPS), and Video Parameter Set (VPS) metadata in
    # every video segment instead of in the init fragment. This lets you use
    # different SPS/PPS/VPS settings for your assets during content
    # playback.
    member include_encoder_configuration_in_segments : ::Bool, "includeEncoderConfigurationInSegments"

    # When enabled, an I-Frame only stream will be included in the output.
    member include_iframe_only_stream : ::Bool, "includeIframeOnlyStream"

    # A list of triggers that controls when the outgoing Dynamic Adaptive
    # Streaming over HTTP (DASH) Media Presentation Description (MPD) will
    # be partitioned into multiple periods. If empty, the content will not
    # be partitioned into more than one period. If the list contains "ADS",
    # new periods will be created where the Asset contains SCTE-35 ad
    # markers.
    member period_triggers : ::Array((AWS::MediaPackageVod::PeriodTriggersElement | ::String)), "periodTriggers", converter: ::JSON::ArrayConverter(AWS::MediaPackageVod::Converters::PeriodTriggersElement)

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
    member segment_template_format : (AWS::MediaPackageVod::SegmentTemplateFormat | ::String), "segmentTemplateFormat", converter: AWS::MediaPackageVod::Converters::SegmentTemplateFormat

    define_shape_methods
  end

  class DeleteAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MediaPackage VOD Asset resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePackagingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MediaPackage VOD PackagingConfiguration resource to
    # delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeletePackagingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePackagingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the MediaPackage VOD PackagingGroup resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeletePackagingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of an MediaPackage VOD Asset resource.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DescribeAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Asset.
    member arn : ::String, "arn"

    # The time the Asset was initially submitted for Ingest.
    member created_at : ::String, "createdAt"

    # The list of egress endpoints available for the Asset.
    member egress_endpoints : ::Array(AWS::MediaPackageVod::EgressEndpoint), "egressEndpoints"

    # The unique identifier for the Asset.
    member id : ::String, "id"

    # The ID of the PackagingGroup for the Asset.
    member packaging_group_id : ::String, "packagingGroupId"

    # The resource ID to include in SPEKE key requests.
    member resource_id : ::String, "resourceId"

    # ARN of the source object in S3.
    member source_arn : ::String, "sourceArn"

    # The IAM role_arn used to access the source S3 bucket.
    member source_role_arn : ::String, "sourceRoleArn"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribePackagingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a MediaPackage VOD PackagingConfiguration resource.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DescribePackagingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the PackagingConfiguration.
    member arn : ::String, "arn"

    member cmaf_package : AWS::MediaPackageVod::CmafPackage, "cmafPackage"

    # The time the PackagingConfiguration was created.
    member created_at : ::String, "createdAt"

    member dash_package : AWS::MediaPackageVod::DashPackage, "dashPackage"

    member hls_package : AWS::MediaPackageVod::HlsPackage, "hlsPackage"

    # The ID of the PackagingConfiguration.
    member id : ::String, "id"

    member mss_package : AWS::MediaPackageVod::MssPackage, "mssPackage"

    # The ID of a PackagingGroup.
    member packaging_group_id : ::String, "packagingGroupId"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribePackagingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a MediaPackage VOD PackagingGroup resource.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DescribePackagingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate asset count of the PackagingGroup.
    member approximate_asset_count : ::Int32, "approximateAssetCount"

    # The ARN of the PackagingGroup.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackageVod::Authorization, "authorization"

    # The time the PackagingGroup was created.
    member created_at : ::String, "createdAt"

    # The fully qualified domain name for Assets in the PackagingGroup.
    member domain_name : ::String, "domainName"

    member egress_access_logs : AWS::MediaPackageVod::EgressAccessLogs, "egressAccessLogs"

    # The ID of the PackagingGroup.
    member id : ::String, "id"

    member tags : ::Hash(::String, ::String), "tags"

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

  # The endpoint URL used to access an Asset using one
  # PackagingConfiguration.
  class EgressEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the PackagingConfiguration being applied to the Asset.
    member packaging_configuration_id : ::String, "packagingConfigurationId"

    # The current processing status of the asset used for the packaging
    # configuration. The status can be either QUEUED, PROCESSING, PLAYABLE,
    # or FAILED. Status information won't be available for most assets
    # ingested before 2021-09-30.
    member status : ::String, "status"

    # The URL of the parent manifest for the repackaged Asset.
    member url : ::String, "url"

    define_shape_methods
  end

  # Use encryptionContractConfiguration to configure one or more content
  # encryption keys for your endpoints that use SPEKE 2.0. The encryption
  # contract defines which content keys are used to encrypt the audio and
  # video tracks in your stream. To configure the encryption contract,
  # specify which audio and video encryption presets to use. Note the
  # following considerations when using encryptionContractConfiguration:
  # encryptionContractConfiguration can be used for DASH endpoints that use
  # SPEKE 2.0. SPEKE 2.0 relies on the CPIX 2.3 specification. You must
  # disable key rotation for this endpoint by setting
  # keyRotationIntervalSeconds to 0.
  class EncryptionContractConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A collection of audio encryption presets.
    member preset_speke20_audio : (AWS::MediaPackageVod::PresetSpeke20Audio | ::String), "presetSpeke20Audio", converter: AWS::MediaPackageVod::Converters::PresetSpeke20Audio, required: true

    # **Required.**
    # A collection of video encryption presets.
    member preset_speke20_video : (AWS::MediaPackageVod::PresetSpeke20Video | ::String), "presetSpeke20Video", converter: AWS::MediaPackageVod::Converters::PresetSpeke20Video, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::EncryptionMethod, EncryptionMethod,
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

  # An HTTP Live Streaming (HLS) encryption configuration.
  class HlsEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A constant initialization vector for encryption (optional). When not
    # specified the initialization vector will be periodically rotated.
    member constant_initialization_vector : ::String, "constantInitializationVector"

    # The encryption method to use.
    member encryption_method : (AWS::MediaPackageVod::EncryptionMethod | ::String), "encryptionMethod", converter: AWS::MediaPackageVod::Converters::EncryptionMethod

    # **Required.**
    member speke_key_provider : AWS::MediaPackageVod::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # An HTTP Live Streaming (HLS) manifest configuration.
  class HlsManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This setting controls how ad markers are included in the packaged
    # OriginEndpoint. "NONE" will omit all SCTE-35 ad markers from the
    # output. "PASSTHROUGH" causes the manifest to contain a copy of the
    # SCTE-35 ad markers (comments) taken directly from the input HTTP Live
    # Streaming (HLS) manifest. "SCTE35_ENHANCED" generates ad markers and
    # blackout tags based on SCTE-35 messages in the input source.
    member ad_markers : (AWS::MediaPackageVod::AdMarkers | ::String), "adMarkers", converter: AWS::MediaPackageVod::Converters::AdMarkers

    # When enabled, an I-Frame only stream will be included in the output.
    member include_iframe_only_stream : ::Bool, "includeIframeOnlyStream"

    # An optional string to include in the name of the manifest.
    member manifest_name : ::String, "manifestName"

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

    # When enabled, the EXT-X-KEY tag will be repeated in output manifests.
    member repeat_ext_x_key : ::Bool, "repeatExtXKey"

    member stream_selection : AWS::MediaPackageVod::StreamSelection, "streamSelection"

    define_shape_methods
  end

  # An HTTP Live Streaming (HLS) packaging configuration.
  class HlsPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member encryption : AWS::MediaPackageVod::HlsEncryption, "encryption"

    # **Required.**
    # A list of HLS manifest configurations.
    member hls_manifests : ::Array(AWS::MediaPackageVod::HlsManifest), "hlsManifests", required: true

    # When enabled, MediaPackage passes through digital video broadcasting
    # (DVB) subtitles into the output.
    member include_dvb_subtitles : ::Bool, "includeDvbSubtitles"

    # Duration (in seconds) of each fragment. Actual fragments will be
    # rounded to the nearest multiple of the source fragment duration.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

    # When enabled, audio streams will be placed in rendition groups in the
    # output.
    member use_audio_rendition_group : ::Bool, "useAudioRenditionGroup"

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

  class ListAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Upper bound on number of records to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to resume pagination from the end of a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Returns Assets associated with the specified PackagingGroup.
    member packaging_group_id : ::String, "PackagingGroupId", ignore_serialize: true, http: {location: :query, wire: "packagingGroupId"}

    define_shape_methods
  end

  class ListAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of MediaPackage VOD Asset resources.
    member assets : ::Array(AWS::MediaPackageVod::AssetShallow), "assets"

    # A token that can be used to resume pagination from the end of the
    # collection.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPackagingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Upper bound on number of records to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to resume pagination from the end of a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Returns MediaPackage VOD PackagingConfigurations associated with the
    # specified PackagingGroup.
    member packaging_group_id : ::String, "PackagingGroupId", ignore_serialize: true, http: {location: :query, wire: "packagingGroupId"}

    define_shape_methods
  end

  class ListPackagingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that can be used to resume pagination from the end of the
    # collection.
    member next_token : ::String, "nextToken"

    # A list of MediaPackage VOD PackagingConfiguration resources.
    member packaging_configurations : ::Array(AWS::MediaPackageVod::PackagingConfiguration), "packagingConfigurations"

    define_shape_methods
  end

  class ListPackagingGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Upper bound on number of records to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to resume pagination from the end of a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPackagingGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that can be used to resume pagination from the end of the
    # collection.
    member next_token : ::String, "nextToken"

    # A list of MediaPackage VOD PackagingGroup resources.
    member packaging_groups : ::Array(AWS::MediaPackageVod::PackagingGroup), "packagingGroups"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource. You can get this from
    # the response to any request to the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of tags associated with a resource
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::ManifestLayout, ManifestLayout,
    {Full, "FULL", ""},
    {Compact, "COMPACT", ""},
  )

  # A Microsoft Smooth Streaming (MSS) encryption configuration.
  class MssEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member speke_key_provider : AWS::MediaPackageVod::SpekeKeyProvider, "spekeKeyProvider", required: true

    define_shape_methods
  end

  # A Microsoft Smooth Streaming (MSS) manifest configuration.
  class MssManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional string to include in the name of the manifest.
    member manifest_name : ::String, "manifestName"

    member stream_selection : AWS::MediaPackageVod::StreamSelection, "streamSelection"

    define_shape_methods
  end

  # A Microsoft Smooth Streaming (MSS) PackagingConfiguration.
  class MssPackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member encryption : AWS::MediaPackageVod::MssEncryption, "encryption"

    # **Required.**
    # A list of MSS manifest configurations.
    member mss_manifests : ::Array(AWS::MediaPackageVod::MssManifest), "mssManifests", required: true

    # The duration (in seconds) of each segment.
    member segment_duration_seconds : ::Int32, "segmentDurationSeconds"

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

  # A MediaPackage VOD PackagingConfiguration resource.
  class PackagingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the PackagingConfiguration.
    member arn : ::String, "arn"

    member cmaf_package : AWS::MediaPackageVod::CmafPackage, "cmafPackage"

    # The time the PackagingConfiguration was created.
    member created_at : ::String, "createdAt"

    member dash_package : AWS::MediaPackageVod::DashPackage, "dashPackage"

    member hls_package : AWS::MediaPackageVod::HlsPackage, "hlsPackage"

    # The ID of the PackagingConfiguration.
    member id : ::String, "id"

    member mss_package : AWS::MediaPackageVod::MssPackage, "mssPackage"

    # The ID of a PackagingGroup.
    member packaging_group_id : ::String, "packagingGroupId"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A MediaPackage VOD PackagingGroup resource.
  class PackagingGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate asset count of the PackagingGroup.
    member approximate_asset_count : ::Int32, "approximateAssetCount"

    # The ARN of the PackagingGroup.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackageVod::Authorization, "authorization"

    # The time the PackagingGroup was created.
    member created_at : ::String, "createdAt"

    # The fully qualified domain name for Assets in the PackagingGroup.
    member domain_name : ::String, "domainName"

    member egress_access_logs : AWS::MediaPackageVod::EgressAccessLogs, "egressAccessLogs"

    # The ID of the PackagingGroup.
    member id : ::String, "id"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::PresetSpeke20Audio, PresetSpeke20Audio,
    {PresetAudio1, "PRESET-AUDIO-1", ""},
    {PresetAudio2, "PRESET-AUDIO-2", ""},
    {PresetAudio3, "PRESET-AUDIO-3", ""},
    {Shared, "SHARED", ""},
    {Unencrypted, "UNENCRYPTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::PresetSpeke20Video, PresetSpeke20Video,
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

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::Profile, Profile,
    {None, "NONE", ""},
    {Hbbtv15, "HBBTV_1_5", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::ScteMarkersSource, ScteMarkersSource,
    {Segments, "SEGMENTS", ""},
    {Manifest, "MANIFEST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::SegmentTemplateFormat, SegmentTemplateFormat,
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

    member encryption_contract_configuration : AWS::MediaPackageVod::EncryptionContractConfiguration, "encryptionContractConfiguration"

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

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::StreamOrder, StreamOrder,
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
    member stream_order : (AWS::MediaPackageVod::StreamOrder | ::String), "streamOrder", converter: AWS::MediaPackageVod::Converters::StreamOrder

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource. You can get this from
    # the response to any request to the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A collection of tags associated with a resource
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
    # The Amazon Resource Name (ARN) for the resource. You can get this from
    # the response to any request to the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A comma-separated list of the tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # A MediaPackage VOD PackagingGroup resource configuration.
  class UpdatePackagingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member authorization : AWS::MediaPackageVod::Authorization, "authorization"

    # **Required.**
    # The ID of a MediaPackage VOD PackagingGroup resource.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class UpdatePackagingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate asset count of the PackagingGroup.
    member approximate_asset_count : ::Int32, "approximateAssetCount"

    # The ARN of the PackagingGroup.
    member arn : ::String, "arn"

    member authorization : AWS::MediaPackageVod::Authorization, "authorization"

    # The time the PackagingGroup was created.
    member created_at : ::String, "createdAt"

    # The fully qualified domain name for Assets in the PackagingGroup.
    member domain_name : ::String, "domainName"

    member egress_access_logs : AWS::MediaPackageVod::EgressAccessLogs, "egressAccessLogs"

    # The ID of the PackagingGroup.
    member id : ::String, "id"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaPackageVod::PeriodTriggersElement, PeriodTriggersElement,
    {Ads, "ADS", ""},
  )
end
