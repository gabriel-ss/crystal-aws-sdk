require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaTailor
  # Access configuration parameters.
  class AccessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of authentication used to access content from
    # `HttpConfiguration::BaseUrl` on your source location.
    #
    # `S3_SIGV4` - AWS Signature Version 4 authentication for Amazon S3
    # hosted virtual-style access. If your source location base URL is an
    # Amazon S3 bucket, MediaTailor can use AWS Signature Version 4 (SigV4)
    # authentication to access the bucket where your source content is
    # stored. Your MediaTailor source location baseURL must follow the S3
    # virtual hosted-style request URL format. For example,
    # https://bucket-name.s3.Region.amazonaws.com/key-name.
    #
    # Before you can use `S3_SIGV4`, you must meet these requirements:
    #
    # • You must allow MediaTailor to access your S3 bucket by granting
    # mediatailor.amazonaws.com principal access in IAM. For information
    # about configuring access in IAM, see Access management in the IAM User
    # Guide.
    #
    # • The mediatailor.amazonaws.com service principal must have
    # permissions to read all top level manifests referenced by the
    # VodSource packaging configurations.
    #
    # • The caller of the API must have s3:GetObject IAM permissions to
    # read all top level manifests referenced by your MediaTailor VodSource
    # packaging configurations.
    #
    # `AUTODETECT_SIGV4` - AWS Signature Version 4 authentication for a set
    # of supported services: MediaPackage Version 2 and Amazon S3 hosted
    # virtual-style access. If your source location base URL is a
    # MediaPackage Version 2 endpoint or an Amazon S3 bucket, MediaTailor
    # can use AWS Signature Version 4 (SigV4) authentication to access the
    # resource where your source content is stored.
    #
    # Before you can use `AUTODETECT_SIGV4` with a MediaPackage Version 2
    # endpoint, you must meet these requirements:
    #
    # • You must grant MediaTailor access to your MediaPackage endpoint by
    # granting `mediatailor.amazonaws.com` principal access in an Origin
    # Access policy on the endpoint.
    #
    # • Your MediaTailor source location base URL must be a MediaPackage
    # V2 endpoint.
    #
    # • The caller of the API must have `mediapackagev2:GetObject` IAM
    # permissions to read all top level manifests referenced by the
    # MediaTailor source packaging configurations.
    #
    # Before you can use `AUTODETECT_SIGV4` with an Amazon S3 bucket, you
    # must meet these requirements:
    #
    # • You must grant MediaTailor access to your S3 bucket by granting
    # `mediatailor.amazonaws.com` principal access in IAM. For more
    # information about configuring access in IAM, see [Access
    # management](https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html)
    # in the *IAM User Guide.*.
    #
    # • The `mediatailor.amazonaws.com` service principal must have
    # permissions to read all top-level manifests referenced by the
    # `VodSource` packaging configurations.
    #
    # • The caller of the API must have `s3:GetObject` IAM permissions to
    # read all top level manifests referenced by your MediaTailor
    # `VodSource` packaging configurations.
    member access_type : (AWS::MediaTailor::AccessType | ::String), "AccessType", converter: AWS::MediaTailor::Converters::AccessType

    # AWS Secrets Manager access token configuration parameters.
    member secrets_manager_access_token_configuration : AWS::MediaTailor::SecretsManagerAccessTokenConfiguration, "SecretsManagerAccessTokenConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::AccessType, AccessType,
    {S3Sigv4, "S3_SIGV4", ""},
    {SecretsManagerAccessToken, "SECRETS_MANAGER_ACCESS_TOKEN", ""},
    {AutodetectSigv4, "AUTODETECT_SIGV4", ""},
  )

  # Ad break configuration parameters.
  class AdBreak
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # How long (in milliseconds) after the beginning of the program that an
    # ad starts. This value must fall within 100ms of a segment boundary,
    # otherwise the ad break will be skipped.
    member offset_millis : ::Int64, "OffsetMillis", default: 0_i64, required: true

    # The SCTE-35 ad insertion type. Accepted value: `SPLICE_INSERT`,
    # `TIME_SIGNAL`.
    member message_type : (AWS::MediaTailor::MessageType | ::String), "MessageType", converter: AWS::MediaTailor::Converters::MessageType

    # Ad break slate configuration.
    member slate : AWS::MediaTailor::SlateSource, "Slate"

    # This defines the SCTE-35 `splice_insert()` message inserted around the
    # ad. For information about using `splice_insert()`, see the SCTE-35
    # specficiaiton, section 9.7.3.1.
    member splice_insert_message : AWS::MediaTailor::SpliceInsertMessage, "SpliceInsertMessage"

    # Defines the SCTE-35 `time_signal` message inserted around the ad.
    #
    # Programs on a channel's schedule can be configured with one or more ad
    # breaks. You can attach a `splice_insert` SCTE-35 message to the ad
    # break. This message provides basic metadata about the ad break.
    #
    # See section 9.7.4 of the 2022 SCTE-35 specification for more
    # information.
    member time_signal_message : AWS::MediaTailor::TimeSignalMessage, "TimeSignalMessage"

    # Defines a list of key/value pairs that MediaTailor generates within
    # the `EXT-X-ASSET`tag for `SCTE35_ENHANCED` output.
    member ad_break_metadata : ::Array(AWS::MediaTailor::KeyValuePair), "AdBreakMetadata"

    define_shape_methods
  end

  # A location at which a zero-duration ad marker was detected in a VOD
  # source manifest.
  class AdBreakOpportunity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The offset in milliseconds from the start of the VOD source at which
    # an ad marker was detected.
    member offset_millis : ::Int64, "OffsetMillis", default: 0_i64, required: true

    define_shape_methods
  end

  # The setting that indicates what conditioning MediaTailor will perform on
  # ads that the ad decision server (ADS) returns.
  class AdConditioningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # For ads that have media files with streaming delivery and supported
    # file extensions, indicates what transcoding action MediaTailor takes
    # when it first receives these ads from the ADS. `TRANSCODE` indicates
    # that MediaTailor must transcode the ads. `NONE` indicates that you
    # have already transcoded the ads outside of MediaTailor and don't need
    # them transcoded as part of the ad insertion workflow. For more
    # information about ad conditioning see [Using preconditioned
    # ads](https://docs.aws.amazon.com/mediatailor/latest/ug/precondition-ads.html)
    # in the Elemental MediaTailor user guide.
    member streaming_media_file_conditioning : (AWS::MediaTailor::StreamingMediaFileConditioning | ::String), "StreamingMediaFileConditioning", converter: AWS::MediaTailor::Converters::StreamingMediaFileConditioning, required: true

    define_shape_methods
  end

  # Configuration parameters for customizing HTTP requests sent to the ad
  # decision server (ADS). This allows you to specify the HTTP method,
  # headers, request body, and compression settings for ADS requests.
  class AdDecisionServerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP request configuration parameters for the ad decision server.
    member http_request : AWS::MediaTailor::HttpRequest, "HttpRequest"

    # The settings that control how MediaTailor processes VAST responses
    # from the ad decision server.
    member vast_response : AWS::MediaTailor::VastResponse, "VastResponse"

    define_shape_methods
  end

  # For HLS, when set to `true`, MediaTailor passes through `EXT-X-CUE-IN`,
  # `EXT-X-CUE-OUT`, and `EXT-X-SPLICEPOINT-SCTE35` ad markers from the
  # origin manifest to the MediaTailor personalized manifest.
  #
  # No logic is applied to these ad markers. For example, if `EXT-X-CUE-OUT`
  # has a value of `60`, but no ads are filled for that ad break,
  # MediaTailor will not set the value to `0`.
  class AdMarkerPassthrough
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables ad marker passthrough for your configuration.
    member enabled : ::Bool, "Enabled", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::AdMarkupType, AdMarkupType,
    {Daterange, "DATERANGE", ""},
    {Scte35Enhanced, "SCTE35_ENHANCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::AdSequencingMode, AdSequencingMode,
    {FollowAdSequence, "FOLLOW_AD_SEQUENCE", ""},
    {IgnoreAdSequence, "IGNORE_AD_SEQUENCE", ""},
    {FollowAdSequenceOnlyLive, "FOLLOW_AD_SEQUENCE_ONLY_LIVE", ""},
    {FollowAdSequenceOnlyVod, "FOLLOW_AD_SEQUENCE_ONLY_VOD", ""},
  )

  # An ADS interaction log event type that MediaTailor emits by default and
  # that you can suppress. For descriptions of each event type, see
  # [MediaTailor ADS logs description and event
  # types](https://docs.aws.amazon.com/mediatailor/latest/ug/ads-log-format.html)
  # in Elemental MediaTailor User Guide.
  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::AdsInteractionExcludeEventType, AdsInteractionExcludeEventType,
    {AdMarkerFound, "AD_MARKER_FOUND", ""},
    {NonAdMarkerFound, "NON_AD_MARKER_FOUND", ""},
    {MakingAdsRequest, "MAKING_ADS_REQUEST", ""},
    {ModifiedTargetUrl, "MODIFIED_TARGET_URL", ""},
    {VastRedirect, "VAST_REDIRECT", ""},
    {EmptyVastResponse, "EMPTY_VAST_RESPONSE", ""},
    {EmptyVmapResponse, "EMPTY_VMAP_RESPONSE", ""},
    {VastResponse, "VAST_RESPONSE", ""},
    {RedirectedVastResponse, "REDIRECTED_VAST_RESPONSE", ""},
    {FilledAvail, "FILLED_AVAIL", ""},
    {FilledOverlayAvail, "FILLED_OVERLAY_AVAIL", ""},
    {BeaconFired, "BEACON_FIRED", ""},
    {WarningNoAdvertisements, "WARNING_NO_ADVERTISEMENTS", ""},
    {WarningVpaidAdDropped, "WARNING_VPAID_AD_DROPPED", ""},
    {WarningUrlVariableSubstitutionFailed, "WARNING_URL_VARIABLE_SUBSTITUTION_FAILED", ""},
    {ErrorUnknown, "ERROR_UNKNOWN", ""},
    {ErrorUnknownHost, "ERROR_UNKNOWN_HOST", ""},
    {ErrorDisallowedHost, "ERROR_DISALLOWED_HOST", ""},
    {ErrorAdsIo, "ERROR_ADS_IO", ""},
    {ErrorAdsTimeout, "ERROR_ADS_TIMEOUT", ""},
    {ErrorAdsResponseParse, "ERROR_ADS_RESPONSE_PARSE", ""},
    {ErrorAdsResponseUnknownRootElement, "ERROR_ADS_RESPONSE_UNKNOWN_ROOT_ELEMENT", ""},
    {ErrorAdsInvalidResponse, "ERROR_ADS_INVALID_RESPONSE", ""},
    {ErrorVastRedirectEmptyResponse, "ERROR_VAST_REDIRECT_EMPTY_RESPONSE", ""},
    {ErrorVastRedirectMultipleVast, "ERROR_VAST_REDIRECT_MULTIPLE_VAST", ""},
    {ErrorVastRedirectFailed, "ERROR_VAST_REDIRECT_FAILED", ""},
    {ErrorVastMissingMediafiles, "ERROR_VAST_MISSING_MEDIAFILES", ""},
    {ErrorVastMissingCreatives, "ERROR_VAST_MISSING_CREATIVES", ""},
    {ErrorVastMissingOverlays, "ERROR_VAST_MISSING_OVERLAYS", ""},
    {ErrorVastMissingImpression, "ERROR_VAST_MISSING_IMPRESSION", ""},
    {ErrorVastInvalidVastAdTagUri, "ERROR_VAST_INVALID_VAST_AD_TAG_URI", ""},
    {ErrorVastMultipleTrackingEvents, "ERROR_VAST_MULTIPLE_TRACKING_EVENTS", ""},
    {ErrorVastMultipleLinear, "ERROR_VAST_MULTIPLE_LINEAR", ""},
    {ErrorVastInvalidMediaFile, "ERROR_VAST_INVALID_MEDIA_FILE", ""},
    {ErrorFiringBeaconFailed, "ERROR_FIRING_BEACON_FAILED", ""},
    {ErrorPersonalizationDisabled, "ERROR_PERSONALIZATION_DISABLED", ""},
    {VodTimeBasedAvailPlanVastResponseForOffset, "VOD_TIME_BASED_AVAIL_PLAN_VAST_RESPONSE_FOR_OFFSET", ""},
    {VodTimeBasedAvailPlanSuccess, "VOD_TIME_BASED_AVAIL_PLAN_SUCCESS", ""},
    {VodTimeBasedAvailPlanWarningNoAdvertisements, "VOD_TIME_BASED_AVAIL_PLAN_WARNING_NO_ADVERTISEMENTS", ""},
    {InterstitialVodSuccess, "INTERSTITIAL_VOD_SUCCESS", ""},
    {InterstitialVodFailure, "INTERSTITIAL_VOD_FAILURE", ""},
    {PreAdsRequestHookError, "PRE_ADS_REQUEST_HOOK_ERROR", ""},
    {PreAdsRequestFunctionError, "PRE_ADS_REQUEST_FUNCTION_ERROR", ""},
    {BeaconReceived, "BEACON_RECEIVED", ""},
    {PostAdsResponseHookError, "POST_ADS_RESPONSE_HOOK_ERROR", ""},
    {PostAdsResponseFunctionError, "POST_ADS_RESPONSE_FUNCTION_ERROR", ""},
    {PreManifestInsertionHookError, "PRE_MANIFEST_INSERTION_HOOK_ERROR", ""},
    {PreManifestInsertionFunctionError, "PRE_MANIFEST_INSERTION_FUNCTION_ERROR", ""},
  )

  # Settings for customizing what events are included in logs for
  # interactions with the ad decision server (ADS).
  #
  # For more information about ADS logs, inlcuding descriptions of the event
  # types, see [MediaTailor ADS logs description and event
  # types](https://docs.aws.amazon.com/mediatailor/latest/ug/ads-log-format.html)
  # in Elemental MediaTailor User Guide.
  class AdsInteractionLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates that MediaTailor will emit the selected events in the logs
    # for playback sessions that are initialized with this configuration.
    # These events are not emitted by default and must be explicitly opted
    # in. For descriptions of each event type, see [MediaTailor ADS logs
    # description and event
    # types](https://docs.aws.amazon.com/mediatailor/latest/ug/ads-log-format.html)
    # in Elemental MediaTailor User Guide.
    member publish_opt_in_event_types : ::Array((AWS::MediaTailor::AdsInteractionPublishOptInEventType | ::String)), "PublishOptInEventTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::AdsInteractionPublishOptInEventType)

    # Indicates that MediaTailor won't emit the selected events in the logs
    # for playback sessions that are initialized with this configuration.
    member exclude_event_types : ::Array((AWS::MediaTailor::AdsInteractionExcludeEventType | ::String)), "ExcludeEventTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::AdsInteractionExcludeEventType)

    define_shape_methods
  end

  # An ADS interaction log event type that MediaTailor emits only when you
  # opt in to it. For descriptions of each event type, see [MediaTailor ADS
  # logs description and event
  # types](https://docs.aws.amazon.com/mediatailor/latest/ug/ads-log-format.html)
  # in Elemental MediaTailor User Guide.
  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::AdsInteractionPublishOptInEventType, AdsInteractionPublishOptInEventType,
    {RawAdsResponse, "RAW_ADS_RESPONSE", ""},
    {RawAdsRequest, "RAW_ADS_REQUEST", ""},
    {RawBidRequest, "RAW_BID_REQUEST", ""},
    {RawBidResponse, "RAW_BID_RESPONSE", ""},
    {PreAdsRequestHookSummary, "PRE_ADS_REQUEST_HOOK_SUMMARY", ""},
    {PreAdsRequestFunctionCompleted, "PRE_ADS_REQUEST_FUNCTION_COMPLETED", ""},
    {PostAdsResponseHookSummary, "POST_ADS_RESPONSE_HOOK_SUMMARY", ""},
    {PostAdsResponseFunctionCompleted, "POST_ADS_RESPONSE_FUNCTION_COMPLETED", ""},
    {PreManifestInsertionHookSummary, "PRE_MANIFEST_INSERTION_HOOK_SUMMARY", ""},
    {PreManifestInsertionFunctionCompleted, "PRE_MANIFEST_INSERTION_FUNCTION_COMPLETED", ""},
  )

  # The concurrency settings for ad decision server interactions during ad
  # personalization.
  class AdsPersonalizationConcurrency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of simultaneous requests that MediaTailor makes to
    # the ad decision server per manifest request. The default is 1.
    member max_concurrent_ads_requests : ::Int32, "MaxConcurrentAdsRequests"

    # Enables parallel processing of ad decision server requests in VOD
    # workflows when the ADS returns VAST responses. The default is false.
    member enable_vod_vast_parallelization : ::Bool, "EnableVodVastParallelization"

    define_shape_methods
  end

  # The timeout settings for ad decision server interactions during ad
  # personalization.
  class AdsPersonalizationTimeouts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum time, in milliseconds, that MediaTailor waits for a single
    # ad decision server response during live or VOD playback. The default
    # is 3000.
    member ads_request_timeout_milliseconds : ::Int32, "AdsRequestTimeoutMilliseconds"

    # The maximum total time, in milliseconds, that MediaTailor spends on ad
    # decision server activity for live manifests, including making
    # requests, waiting for responses, and following VAST wrapper redirects.
    # The default is 10000.
    member live_maximum_ads_personalization_time_milliseconds : ::Int32, "LiveMaximumAdsPersonalizationTimeMilliseconds"

    # The maximum total time, in milliseconds, that MediaTailor spends on ad
    # decision server activity for VOD manifests, including making requests,
    # waiting for responses, and following VAST wrapper redirects. The
    # default is 10000.
    member vod_maximum_ads_personalization_time_milliseconds : ::Int32, "VodMaximumAdsPersonalizationTimeMilliseconds"

    # The maximum time, in milliseconds, that MediaTailor waits for a single
    # ad decision server response during prefetch retrieval. If not set, the
    # value of AdsRequestTimeoutMilliseconds is used.
    member prefetch_ads_request_timeout_milliseconds : ::Int32, "PrefetchAdsRequestTimeoutMilliseconds"

    # The maximum total time, in milliseconds, that MediaTailor spends on ad
    # decision server activity during prefetch retrieval, including making
    # requests, waiting for responses, and following VAST wrapper redirects.
    member prefetch_maximum_ads_personalization_time_milliseconds : ::Int32, "PrefetchMaximumAdsPersonalizationTimeMilliseconds"

    define_shape_methods
  end

  # Alert configuration parameters.
  class Alert
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code for the alert. For example, `NOT_PROCESSED`.
    member alert_code : ::String, "AlertCode", required: true

    # **Required.**
    # If an alert is generated for a resource, an explanation of the reason
    # for the alert.
    member alert_message : ::String, "AlertMessage", required: true

    # **Required.**
    # The timestamp when the alert was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) related to this alert.
    member related_resource_arns : ::Array(::String), "RelatedResourceArns", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # The category that MediaTailor assigns to the alert.
    member category : (AWS::MediaTailor::AlertCategory | ::String), "Category", converter: AWS::MediaTailor::Converters::AlertCategory

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::AlertCategory, AlertCategory,
    {SchedulingError, "SCHEDULING_ERROR", ""},
    {PlaybackWarning, "PLAYBACK_WARNING", ""},
    {Info, "INFO", ""},
  )

  # A playlist of media (VOD and/or live) to be played instead of the
  # default media on a particular program.
  class AlternateMedia
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the source location for alternateMedia.
    member source_location_name : ::String, "SourceLocationName"

    # The name of the live source for alternateMedia.
    member live_source_name : ::String, "LiveSourceName"

    # The name of the VOD source for alternateMedia.
    member vod_source_name : ::String, "VodSourceName"

    member clip_range : AWS::MediaTailor::ClipRange, "ClipRange"

    # The date and time that the alternateMedia is scheduled to start, in
    # epoch milliseconds.
    member scheduled_start_time_millis : ::Int64, "ScheduledStartTimeMillis"

    # Ad break configuration parameters defined in AlternateMedia.
    member ad_breaks : ::Array(AWS::MediaTailor::AdBreak), "AdBreaks"

    # The duration of the alternateMedia in milliseconds.
    member duration_millis : ::Int64, "DurationMillis"

    # The SCTE-35 marker configuration for this alternate media item.
    # Configured independently of the parent program's markers.
    member scte35_markers : AWS::MediaTailor::Scte35Markers, "Scte35Markers"

    define_shape_methods
  end

  # Supported Amazon Publisher Services regions for yield optimization
  # integration. The region selection affects latency and ad inventory
  # availability, so choose the region closest to your primary audience.
  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::ApsRegion, ApsRegion,
    {Americas, "AMERICAS", ""},
    {Europe, "EUROPE", ""},
    {AsiaPacific, "ASIA_PACIFIC", ""},
  )

  # An AudienceMedia object contains an Audience and a list of
  # AlternateMedia.
  class AudienceMedia
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Audience defined in AudienceMedia.
    member audience : ::String, "Audience"

    # The list of AlternateMedia defined in AudienceMedia.
    member alternate_media : ::Array(AWS::MediaTailor::AlternateMedia), "AlternateMedia"

    define_shape_methods
  end

  # MediaTailor only places (consumes) prefetched ads if the ad break meets
  # the criteria defined by the dynamic variables. This gives you granular
  # control over which ad break to place the prefetched ads into.
  #
  # As an example, let's say that you set `DynamicVariable` to
  # `scte.event_id` and `Operator` to `EQUALS`, and your playback
  # configuration has an ADS URL of
  # `https://my.ads.server.com/path?&podId=[scte.avail_num]&event=[scte.event_id]&duration=[session.avail_duration_secs]`.
  # And the prefetch request to the ADS contains these values
  # `https://my.ads.server.com/path?&podId=3&event=my-awesome-event&duration=30`.
  # MediaTailor will only insert the prefetched ads into the ad break if has
  # a SCTE marker with an event id of `my-awesome-event`, since it must
  # match the event id that MediaTailor uses to query the ADS.
  #
  # You can specify up to five `AvailMatchingCriteria`. If you specify
  # multiple `AvailMatchingCriteria`, MediaTailor combines them to match
  # using a logical `AND`. You can model logical `OR` combinations by
  # creating multiple prefetch schedules.
  class AvailMatchingCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dynamic variable(s) that MediaTailor should use as avail matching
    # criteria. MediaTailor only places the prefetched ads into the avail if
    # the avail matches the criteria defined by the dynamic variable. For
    # information about dynamic variables, see [Using dynamic ad
    # variables](https://docs.aws.amazon.com/mediatailor/latest/ug/variables.html)
    # in the *MediaTailor User Guide*.
    #
    # You can include up to 100 dynamic variables.
    member dynamic_variable : ::String, "DynamicVariable", required: true

    # **Required.**
    # For the `DynamicVariable` specified in `AvailMatchingCriteria`, the
    # Operator that is used for the comparison.
    member operator : (AWS::MediaTailor::Operator | ::String), "Operator", converter: AWS::MediaTailor::Converters::Operator, required: true

    define_shape_methods
  end

  # The configuration for avail suppression, also known as ad suppression.
  # For more information about ad suppression, see [Ad
  # Suppression](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
  class AvailSuppression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Sets the ad suppression mode. By default, ad suppression is off and
    # all ad breaks are filled with ads or slate. When Mode is set to
    # `BEHIND_LIVE_EDGE`, ad suppression is active and MediaTailor won't
    # fill ad breaks on or behind the ad suppression Value time in the
    # manifest lookback window. When Mode is set to `AFTER_LIVE_EDGE`, ad
    # suppression is active and MediaTailor won't fill ad breaks that are
    # within the live edge plus the avail suppression value.
    member mode : (AWS::MediaTailor::Mode | ::String), "Mode", converter: AWS::MediaTailor::Converters::Mode

    # A live edge offset time in HH:MM:SS. MediaTailor won't fill ad breaks
    # on or behind this time in the manifest lookback window. If Value is
    # set to 00:00:00, it is in sync with the live edge, and MediaTailor
    # won't fill any ad breaks on or behind the live edge. If you set a
    # Value time, MediaTailor won't fill any ad breaks on or behind this
    # time in the manifest lookback window. For example, if you set
    # 00:45:00, then MediaTailor will fill ad breaks that occur within 45
    # minutes behind the live edge, but won't fill ad breaks on or behind 45
    # minutes behind the live edge.
    member value : ::String, "Value"

    # Defines the policy to apply to the avail suppression mode.
    # `BEHIND_LIVE_EDGE` will always use the full avail suppression policy.
    # `AFTER_LIVE_EDGE` mode can be used to invoke partial ad break fills
    # when a session starts mid-break.
    member fill_policy : (AWS::MediaTailor::FillPolicy | ::String), "FillPolicy", converter: AWS::MediaTailor::Converters::FillPolicy

    define_shape_methods
  end

  # The configuration for an `AWS_SERVICE_REQUEST` function. Contains the
  # target service, target Region, and request parameters that the function
  # uses to call an AWS service API. For more information, see
  # [AWS_SERVICE_REQUEST](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types-aws-service-request.html)
  # in the *MediaTailor User Guide*.
  class AwsServiceRequestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. The only supported value is `JSONata`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # **Required.**
    # Specifies how the function sends the request to the target service.
    # The value must match what the target service operation requires. Valid
    # values:
    #
    # - `GET` – Retrieves data from the target service.
    # - `POST` – Submits a request body to the target service.
    member method_type : (AWS::MediaTailor::MethodType | ::String), "MethodType", converter: AWS::MediaTailor::Converters::MethodType, required: true

    # **Required.**
    # The maximum time, in milliseconds, that MediaTailor waits for a
    # response from the AWS service. If the call exceeds this timeout,
    # MediaTailor sets the response status code to `null` and proceeds with
    # output expression evaluation. Valid values: `100` to `2000`.
    member request_timeout_milliseconds : ::Int32, "RequestTimeoutMilliseconds", required: true

    # **Required.**
    # An expression that evaluates to the endpoint URL for the target AWS
    # service API operation. Use `{%...%}` delimiters for dynamic
    # expressions. The URL must correspond to a valid endpoint for the
    # service specified in `TargetService`. The maximum length after
    # evaluation is 2,048 characters.
    member url : ::String, "Url", required: true

    # **Required.**
    # The AWS service to call. Valid value: `elemental-inference` (AWS
    # Elemental Inference).
    member target_service : ::String, "TargetService", required: true

    # **Required.**
    # The AWS Region for the target service. Specify a static Region code
    # (for example, `us-east-1`) or a JSONata expression that resolves to a
    # Region code at runtime (for example, `{%inference.region%}`).
    member target_region : ::String, "TargetRegion", required: true

    # A map of output bindings. Each key is a namespaced output path, such
    # as `player_params.device_type`. Each value is an expression that
    # MediaTailor evaluates at runtime and can reference the `response`
    # object from the target service. For more information, see [JSONata
    # expression
    # reference](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-jsonata.html)
    # in the *MediaTailor User Guide*.
    member output : ::Hash(::String, ::String), "Output"

    # An expression that evaluates to the request body for the AWS service
    # API call. The body must conform to the input format that the target
    # service operation expects. Applies only when the target operation
    # accepts a request body. The maximum size after evaluation is 64 KB.
    member body : ::String, "Body"

    # A map of HTTP header names to expression values. MediaTailor evaluates
    # each header value expression at runtime and includes the result in the
    # outbound request to the AWS service. Use this to pass any headers
    # required by the target service operation. You can include a maximum of
    # 50 headers.
    member headers : ::Hash(::String, ::String), "Headers"

    # The optional response-caching configuration for the function. When
    # present, MediaTailor caches the responses that the function receives
    # from the AWS service, within the time-to-live (TTL) bounds that you
    # specify. Omit this configuration to disable response caching.
    member cache : AWS::MediaTailor::HttpRequestCacheConfiguration, "Cache"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A request contains unexpected data.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # A player operation event that MediaTailor can report on. Only the player
  # can detect when a viewer performs this action, so MediaTailor doesn't
  # send these beacons itself.
  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::BeaconEventType, BeaconEventType,
    {Mute, "MUTE", ""},
    {Unmute, "UNMUTE", ""},
    {Pause, "PAUSE", ""},
    {Skip, "SKIP", ""},
  )

  # The beaconing configuration for a playback configuration. Beaconing
  # controls whether MediaTailor includes its own beacons in the ad tracking
  # response, in addition to the ad server beacons.
  class BeaconingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The beaconing settings for client-side reporting sessions. If you omit
    # this object, MediaTailor uses `INSIGHTS` reporting mode.
    member client_side : AWS::MediaTailor::ClientSideBeaconingConfiguration, "ClientSide"

    define_shape_methods
  end

  # The configuration for bumpers. Bumpers are short audio or video clips
  # that play at the start or before the end of an ad break. To learn more
  # about bumpers, see
  # [Bumpers](https://docs.aws.amazon.com/mediatailor/latest/ug/bumpers.html).
  class Bumper
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URL for the end bumper asset.
    member end_url : ::String, "EndUrl"

    # The URL for the start bumper asset.
    member start_url : ::String, "StartUrl"

    define_shape_methods
  end

  # The configuration for using a content delivery network (CDN), like
  # Amazon CloudFront, for content and ad segment management.
  class CdnConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A non-default content delivery network (CDN) to serve ad segments. By
    # default, AWS Elemental MediaTailor uses Amazon CloudFront with default
    # cache settings as its CDN for ad segments. To set up an alternate CDN,
    # create a rule in your CDN for the origin
    # ads.mediatailor.**.amazonaws.com. Then specify the rule's name in this
    # `AdSegmentUrlPrefix`. When AWS Elemental MediaTailor serves a
    # manifest, it reports your CDN as the source for ad segments.
    member ad_segment_url_prefix : ::String, "AdSegmentUrlPrefix"

    # A content delivery network (CDN) to cache content segments, so that
    # content requests don’t always have to go to the origin server.
    # First, create a rule in your CDN for the content segment origin
    # server. Then specify the rule's name in this
    # `ContentSegmentUrlPrefix`. When AWS Elemental MediaTailor serves a
    # manifest, it reports your CDN as the source for content segments.
    member content_segment_url_prefix : ::String, "ContentSegmentUrlPrefix"

    define_shape_methods
  end

  # The configuration parameters for a channel. For information about
  # MediaTailor channels, see [Working with
  # channels](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-channels.html)
  # in the *MediaTailor User Guide*.
  class Channel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the channel.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # Returns the state whether the channel is running or not.
    member channel_state : ::String, "ChannelState", required: true

    # **Required.**
    # The channel's output properties.
    member outputs : ::Array(AWS::MediaTailor::ResponseOutputItem), "Outputs", required: true

    # **Required.**
    # The type of playback mode for this channel.
    #
    # `LINEAR` - Programs play back-to-back only once.
    #
    # `LOOP` - Programs play back-to-back in an endless loop. When the last
    # program in the schedule plays, playback loops back to the first
    # program in the schedule.
    member playback_mode : ::String, "PlaybackMode", required: true

    # **Required.**
    # The tier for this channel. STANDARD tier channels can contain live
    # programs.
    member tier : ::String, "Tier", required: true

    # **Required.**
    # The log configuration.
    member log_configuration : AWS::MediaTailor::LogConfigurationForChannel, "LogConfiguration", required: true

    # The timestamp of when the channel was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The slate used to fill gaps between programs in the schedule. You must
    # configure filler slate if your channel uses the `LINEAR`
    # `PlaybackMode`. MediaTailor doesn't support filler slate for channels
    # using the `LOOP` `PlaybackMode`.
    member filler_slate : AWS::MediaTailor::SlateSource, "FillerSlate"

    # The timestamp of when the channel was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags to assign to the channel. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The list of audiences defined in channel.
    member audiences : ::Array(::String), "Audiences"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::ChannelState, ChannelState,
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
  )

  # The beaconing settings that apply to client-side reporting sessions:
  # whether MediaTailor includes its beacons in the ad tracking response,
  # and which player operation events it reports on.
  class ClientSideBeaconingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether MediaTailor includes its beacons in the ad tracking
    # response. Valid values, which are case-sensitive:
    #
    # - `INSIGHTS` – MediaTailor includes its beacons in the ad tracking
    #   response.
    # - `DISABLED` – MediaTailor doesn't include its beacons in the ad
    #   tracking response.
    #
    # If you send a `ClientSide` object, this setting is required. If you
    # omit `BeaconingConfiguration` or `ClientSide` entirely, MediaTailor
    # uses `INSIGHTS`.
    #
    # `PutPlaybackConfiguration` replaces the whole playback configuration.
    # To keep beaconing off, include `DISABLED` in every subsequent write.
    member reporting_mode : (AWS::MediaTailor::ClientSideBeaconingMode | ::String), "ReportingMode", converter: AWS::MediaTailor::Converters::ClientSideBeaconingMode, required: true

    # The player operation events to report on, in addition to the ad
    # progress events that MediaTailor always reports on. The default is an
    # empty list. This parameter is valid only when `ReportingMode` is
    # `INSIGHTS`. MediaTailor rejects the request if you specify a value
    # while `ReportingMode` is `DISABLED`, or if you specify duplicate
    # values.
    member additional_event_types : ::Array((AWS::MediaTailor::BeaconEventType | ::String)), "AdditionalEventTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::BeaconEventType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::ClientSideBeaconingMode, ClientSideBeaconingMode,
    {Disabled, "DISABLED", "Tracking response returned unmodified."},
    {Insights, "INSIGHTS", "EMT beacon URLs added alongside the ad server's. Effective default when\nBeaconingConfiguration is absent."},
  )

  # Clip range configuration for the VOD source associated with the program.
  class ClipRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The end offset of the clip range, in milliseconds, starting from the
    # beginning of the VOD source associated with the program.
    member end_offset_millis : ::Int64, "EndOffsetMillis", default: 0_i64

    # The start offset of the clip range, in milliseconds. This offset
    # truncates the start at the number of milliseconds into the duration of
    # the VOD source.
    member start_offset_millis : ::Int64, "StartOffsetMillis"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::CompressionMethod, CompressionMethod,
    {None, "NONE", ""},
    {Gzip, "GZIP", ""},
  )

  # The configuration for a `CONCURRENT_EXECUTOR` function. A
  # `CONCURRENT_EXECUTOR` runs a set of child functions in parallel, up to a
  # maximum concurrency, and combines their output when all functions
  # complete. For more information about functions, see [Working with
  # functions](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions.html)
  # in the *MediaTailor User Guide*.
  class ConcurrentExecutorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. Set this to `JSONata`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # **Required.**
    # A map of output bindings that controls which bindings the executor
    # commits to the session state after all child functions complete. Each
    # key is a namespaced output path, and each value is an expression that
    # MediaTailor evaluates against the combined results of the child
    # functions.
    member output : ::Hash(::String, ::String), "Output", required: true

    # **Required.**
    # The list of child functions that MediaTailor runs in parallel. Each
    # entry specifies a child function to execute and an optional run
    # condition expression that controls whether the function runs.
    member function_list : ::Array(AWS::MediaTailor::FunctionRef), "FunctionList", required: true

    # **Required.**
    # The maximum time, in milliseconds, for all child functions to
    # complete. This timeout covers every function in the list, including
    # any HTTP calls the child functions make. If the executor exceeds this
    # timeout, MediaTailor discards all output from the executor and
    # proceeds with default behavior.
    member timeout_milliseconds : ::Int32, "TimeoutMilliseconds", required: true

    # **Required.**
    # The maximum number of child functions that MediaTailor runs
    # simultaneously. When the list contains more functions than
    # `MaxConcurrency`, MediaTailor starts additional functions as running
    # ones complete, so that no more than `MaxConcurrency` functions run at
    # the same time.
    member max_concurrency : ::Int32, "MaxConcurrency", required: true

    define_shape_methods
  end

  class ConfigureLogsForChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The types of logs to collect.
    member log_types : ::Array((AWS::MediaTailor::LogType | ::String)), "LogTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::LogType), required: true

    define_shape_methods
  end

  class ConfigureLogsForChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the channel.
    member channel_name : ::String, "ChannelName"

    # The types of logs collected.
    member log_types : ::Array((AWS::MediaTailor::LogType | ::String)), "LogTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::LogType)

    define_shape_methods
  end

  # Configures Amazon CloudWatch log settings for a playback configuration.
  class ConfigureLogsForPlaybackConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The percentage of session logs that MediaTailor sends to your
    # CloudWatch Logs account. For example, if your playback configuration
    # has 1000 sessions and percentEnabled is set to `60`, MediaTailor sends
    # logs for 600 of the sessions to CloudWatch Logs. MediaTailor decides
    # at random which of the playback configuration sessions to send logs
    # for. If you want to view logs for a specific session, you can use the
    # [debug log
    # mode](https://docs.aws.amazon.com/mediatailor/latest/ug/debug-log-mode.html).
    #
    # Valid values: `0` - `100`
    member percent_enabled : ::Int32, "PercentEnabled", required: true

    # **Required.**
    # The name of the playback configuration.
    member playback_configuration_name : ::String, "PlaybackConfigurationName", required: true

    # The method used for collecting logs from AWS Elemental MediaTailor. To
    # configure MediaTailor to send logs directly to Amazon CloudWatch Logs,
    # choose `LEGACY_CLOUDWATCH`. To configure MediaTailor to send logs to
    # CloudWatch, which then vends the logs to your destination of choice,
    # choose `VENDED_LOGS`. Supported destinations are CloudWatch Logs log
    # group, Amazon S3 bucket, and Amazon Data Firehose stream.
    #
    # To use vended logs, you must configure the delivery destination in
    # Amazon CloudWatch, as described in [Enable logging from AWS services,
    # Logging that requires additional permissions
    # [V2]](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/AWS-logs-and-resource-policy.html#AWS-vended-logs-permissions-V2).
    member enabled_logging_strategies : ::Array((AWS::MediaTailor::LoggingStrategy | ::String)), "EnabledLoggingStrategies", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::LoggingStrategy)

    # The event types that MediaTailor emits in logs for interactions with
    # the ADS.
    member ads_interaction_log : AWS::MediaTailor::AdsInteractionLog, "AdsInteractionLog"

    # The event types that MediaTailor emits in logs for interactions with
    # the origin server.
    member manifest_service_interaction_log : AWS::MediaTailor::ManifestServiceInteractionLog, "ManifestServiceInteractionLog"

    define_shape_methods
  end

  class ConfigureLogsForPlaybackConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The percentage of session logs that MediaTailor sends to your
    # Cloudwatch Logs account.
    member percent_enabled : ::Int32, "PercentEnabled", default: 0, required: true

    # The name of the playback configuration.
    member playback_configuration_name : ::String, "PlaybackConfigurationName"

    # The method used for collecting logs from AWS Elemental MediaTailor.
    # `LEGACY_CLOUDWATCH` indicates that MediaTailor is sending logs
    # directly to Amazon CloudWatch Logs. `VENDED_LOGS` indicates that
    # MediaTailor is sending logs to CloudWatch, which then vends the logs
    # to your destination of choice. Supported destinations are CloudWatch
    # Logs log group, Amazon S3 bucket, and Amazon Data Firehose stream.
    member enabled_logging_strategies : ::Array((AWS::MediaTailor::LoggingStrategy | ::String)), "EnabledLoggingStrategies", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::LoggingStrategy)

    # The event types that MediaTailor emits in logs for interactions with
    # the ADS.
    member ads_interaction_log : AWS::MediaTailor::AdsInteractionLog, "AdsInteractionLog"

    # The event types that MediaTailor emits in logs for interactions with
    # the origin server.
    member manifest_service_interaction_log : AWS::MediaTailor::ManifestServiceInteractionLog, "ManifestServiceInteractionLog"

    define_shape_methods
  end

  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The channel's output properties.
    member outputs : ::Array(AWS::MediaTailor::RequestOutputItem), "Outputs", required: true

    # **Required.**
    # The type of playback mode to use for this channel.
    #
    # `LINEAR` - The programs in the schedule play once back-to-back in the
    # schedule.
    #
    # `LOOP` - The programs in the schedule play back-to-back in an endless
    # loop. When the last program in the schedule stops playing, playback
    # loops back to the first program in the schedule.
    member playback_mode : (AWS::MediaTailor::PlaybackMode | ::String), "PlaybackMode", converter: AWS::MediaTailor::Converters::PlaybackMode, required: true

    # The slate used to fill gaps between programs in the schedule. You must
    # configure filler slate if your channel uses the `LINEAR`
    # `PlaybackMode`. MediaTailor doesn't support filler slate for channels
    # using the `LOOP` `PlaybackMode`.
    member filler_slate : AWS::MediaTailor::SlateSource, "FillerSlate"

    # The tags to assign to the channel. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The tier of the channel.
    member tier : (AWS::MediaTailor::Tier | ::String), "Tier", converter: AWS::MediaTailor::Converters::Tier

    # The time-shifted viewing configuration you want to associate to the
    # channel.
    member time_shift_configuration : AWS::MediaTailor::TimeShiftConfiguration, "TimeShiftConfiguration"

    # The list of audiences defined in channel.
    member audiences : ::Array(::String), "Audiences"

    define_shape_methods
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) to assign to the channel.
    member arn : ::String, "Arn"

    # The name to assign to the channel.
    member channel_name : ::String, "ChannelName"

    # Indicates whether the channel is in a running state or not.
    member channel_state : (AWS::MediaTailor::ChannelState | ::String), "ChannelState", converter: AWS::MediaTailor::Converters::ChannelState

    # The timestamp of when the channel was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Contains information about the slate used to fill gaps between
    # programs in the schedule.
    member filler_slate : AWS::MediaTailor::SlateSource, "FillerSlate"

    # The timestamp of when the channel was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The output properties to assign to the channel.
    member outputs : ::Array(AWS::MediaTailor::ResponseOutputItem), "Outputs"

    # The playback mode to assign to the channel.
    member playback_mode : ::String, "PlaybackMode"

    # The tags to assign to the channel. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The tier of the channel.
    member tier : ::String, "Tier"

    # The time-shifted viewing configuration assigned to the channel.
    member time_shift_configuration : AWS::MediaTailor::TimeShiftConfiguration, "TimeShiftConfiguration"

    # The list of audiences defined in channel.
    member audiences : ::Array(::String), "Audiences"

    define_shape_methods
  end

  class CreateLiveSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of HTTP package configuration parameters for this live source.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations", required: true

    # **Required.**
    # The name of the live source.
    member live_source_name : ::String, "LiveSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "LiveSourceName"}

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # The tags to assign to the live source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateLiveSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN to assign to the live source.
    member arn : ::String, "Arn"

    # The time the live source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of HTTP package configuration parameters for this live source.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations"

    # The time the live source was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name to assign to the live source.
    member live_source_name : ::String, "LiveSourceName"

    # The name to assign to the source location of the live source.
    member source_location_name : ::String, "SourceLocationName"

    # The tags to assign to the live source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePrefetchScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to assign to the schedule request.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The name to assign to the playback configuration.
    member playback_configuration_name : ::String, "PlaybackConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "PlaybackConfigurationName"}

    # The configuration settings for how and when MediaTailor consumes
    # prefetched ads from the ad decision server for single prefetch
    # schedules. Each consumption configuration contains an end time and an
    # optional start time that define the *consumption window*. Prefetch
    # schedules automatically expire no earlier than seven days after the
    # end time.
    member consumption : AWS::MediaTailor::PrefetchConsumption, "Consumption"

    # The configuration settings for retrieval of prefetched ads from the ad
    # decision server. Only one set of prefetched ads will be retrieved and
    # subsequently consumed for each ad break.
    member retrieval : AWS::MediaTailor::PrefetchRetrieval, "Retrieval"

    # The configuration that defines how and when MediaTailor performs ad
    # prefetching in a live event.
    member recurring_prefetch_configuration : AWS::MediaTailor::RecurringPrefetchConfiguration, "RecurringPrefetchConfiguration"

    # The frequency that MediaTailor creates prefetch schedules. `SINGLE`
    # indicates that this schedule applies to one ad break. `RECURRING`
    # indicates that MediaTailor automatically creates a schedule for each
    # ad avail in a live event.
    #
    # For more information about the prefetch types and when you might use
    # each, see [Prefetching ads in Elemental
    # MediaTailor.](https://docs.aws.amazon.com/mediatailor/latest/ug/prefetching-ads.html)
    member schedule_type : (AWS::MediaTailor::PrefetchScheduleType | ::String), "ScheduleType", converter: AWS::MediaTailor::Converters::PrefetchScheduleType

    # An optional stream identifier that MediaTailor uses to prefetch ads
    # for multiple streams that use the same playback configuration. If
    # `StreamId` is specified, MediaTailor returns all of the prefetch
    # schedules with an exact match on `StreamId`. If not specified,
    # MediaTailor returns all of the prefetch schedules for the playback
    # configuration, regardless of `StreamId`.
    member stream_id : ::String, "StreamId"

    # The tags to assign to the prefetch schedule. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePrefetchScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN to assign to the prefetch schedule.
    member arn : ::String, "Arn"

    # The configuration settings for how and when MediaTailor consumes
    # prefetched ads from the ad decision server for single prefetch
    # schedules. Each consumption configuration contains an end time and an
    # optional start time that define the *consumption window*. Prefetch
    # schedules automatically expire no earlier than seven days after the
    # end time.
    member consumption : AWS::MediaTailor::PrefetchConsumption, "Consumption"

    # The name to assign to the prefetch schedule.
    member name : ::String, "Name"

    # The name to assign to the playback configuration.
    member playback_configuration_name : ::String, "PlaybackConfigurationName"

    # The configuration settings for retrieval of prefetched ads from the ad
    # decision server. Only one set of prefetched ads will be retrieved and
    # subsequently consumed for each ad break.
    member retrieval : AWS::MediaTailor::PrefetchRetrieval, "Retrieval"

    # The configuration that defines how MediaTailor performs recurring
    # prefetch.
    member recurring_prefetch_configuration : AWS::MediaTailor::RecurringPrefetchConfiguration, "RecurringPrefetchConfiguration"

    # The frequency that MediaTailor creates prefetch schedules. `SINGLE`
    # indicates that this schedule applies to one ad break. `RECURRING`
    # indicates that MediaTailor automatically creates a schedule for each
    # ad avail in a live event.
    member schedule_type : (AWS::MediaTailor::PrefetchScheduleType | ::String), "ScheduleType", converter: AWS::MediaTailor::Converters::PrefetchScheduleType

    # An optional stream identifier that MediaTailor uses to prefetch ads
    # for multiple streams that use the same playback configuration. If
    # `StreamId` is specified, MediaTailor returns all of the prefetch
    # schedules with an exact match on `StreamId`. If not specified,
    # MediaTailor returns all of the prefetch schedules for the playback
    # configuration, regardless of `StreamId`.
    member stream_id : ::String, "StreamId"

    # The tags assigned to the prefetch schedule. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel for this Program.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the Program.
    member program_name : ::String, "ProgramName", ignore_serialize: true, required: true, http: {location: :label, wire: "ProgramName"}

    # **Required.**
    # The schedule configuration settings.
    member schedule_configuration : AWS::MediaTailor::ScheduleConfiguration, "ScheduleConfiguration", required: true

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", required: true

    # The ad break configuration settings.
    member ad_breaks : ::Array(AWS::MediaTailor::AdBreak), "AdBreaks"

    # The name of the LiveSource for this Program.
    member live_source_name : ::String, "LiveSourceName"

    # The name that's used to refer to a VOD source.
    member vod_source_name : ::String, "VodSourceName"

    # The list of AudienceMedia defined in program.
    member audience_media : ::Array(AWS::MediaTailor::AudienceMedia), "AudienceMedia"

    # The SCTE-35 marker configuration for the program. To emit program
    # start and end boundary markers in the output manifests, specify
    # `ProgramStartEndMarkers`. To disable markers, omit `Scte35Markers` or
    # include it without `ProgramStartEndMarkers`.
    member scte35_markers : AWS::MediaTailor::Scte35Markers, "Scte35Markers"

    # The tags to assign to the program. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ad break configuration settings.
    member ad_breaks : ::Array(AWS::MediaTailor::AdBreak), "AdBreaks"

    # The ARN to assign to the program.
    member arn : ::String, "Arn"

    # The name to assign to the channel for this program.
    member channel_name : ::String, "ChannelName"

    # The time the program was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the LiveSource for this Program.
    member live_source_name : ::String, "LiveSourceName"

    # The name to assign to this program.
    member program_name : ::String, "ProgramName"

    # The scheduled start time for this Program.
    member scheduled_start_time : ::Time, "ScheduledStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The name to assign to the source location for this program.
    member source_location_name : ::String, "SourceLocationName"

    # The name that's used to refer to a VOD source.
    member vod_source_name : ::String, "VodSourceName"

    # The clip range configuration settings.
    member clip_range : AWS::MediaTailor::ClipRange, "ClipRange"

    # The duration of the live program in milliseconds.
    member duration_millis : ::Int64, "DurationMillis"

    # The list of AudienceMedia defined in program.
    member audience_media : ::Array(AWS::MediaTailor::AudienceMedia), "AudienceMedia"

    # The SCTE-35 marker configuration for the program, if configured.
    member scte35_markers : AWS::MediaTailor::Scte35Markers, "Scte35Markers"

    # The tags assigned to the program. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSourceLocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source's HTTP package configurations.
    member http_configuration : AWS::MediaTailor::HttpConfiguration, "HttpConfiguration", required: true

    # **Required.**
    # The name associated with the source location.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # Access configuration parameters. Configures the type of authentication
    # used to access content from your source location.
    member access_configuration : AWS::MediaTailor::AccessConfiguration, "AccessConfiguration"

    # The optional configuration for the server that serves segments.
    member default_segment_delivery_configuration : AWS::MediaTailor::DefaultSegmentDeliveryConfiguration, "DefaultSegmentDeliveryConfiguration"

    # A list of the segment delivery configurations associated with this
    # resource.
    member segment_delivery_configurations : ::Array(AWS::MediaTailor::SegmentDeliveryConfiguration), "SegmentDeliveryConfigurations"

    # The tags to assign to the source location. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSourceLocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Access configuration parameters. Configures the type of authentication
    # used to access content from your source location.
    member access_configuration : AWS::MediaTailor::AccessConfiguration, "AccessConfiguration"

    # The ARN to assign to the source location.
    member arn : ::String, "Arn"

    # The time the source location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The optional configuration for the server that serves segments.
    member default_segment_delivery_configuration : AWS::MediaTailor::DefaultSegmentDeliveryConfiguration, "DefaultSegmentDeliveryConfiguration"

    # The source's HTTP package configurations.
    member http_configuration : AWS::MediaTailor::HttpConfiguration, "HttpConfiguration"

    # The time the source location was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The segment delivery configurations for the source location. For
    # information about MediaTailor configurations, see [Working with
    # configurations in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/configurations.html).
    member segment_delivery_configurations : ::Array(AWS::MediaTailor::SegmentDeliveryConfiguration), "SegmentDeliveryConfigurations"

    # The name to assign to the source location.
    member source_location_name : ::String, "SourceLocationName"

    # The tags to assign to the source location. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateVodSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of HTTP package configuration parameters for this VOD source.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations", required: true

    # **Required.**
    # The name of the source location for this VOD source.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # **Required.**
    # The name associated with the VOD source.>
    member vod_source_name : ::String, "VodSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "VodSourceName"}

    # The tags to assign to the VOD source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateVodSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN to assign to this VOD source.
    member arn : ::String, "Arn"

    # The time the VOD source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of HTTP package configuration parameters for this VOD source.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations"

    # The time the VOD source was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name to assign to the source location for this VOD source.
    member source_location_name : ::String, "SourceLocationName"

    # The tags to assign to the VOD source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The name to assign to the VOD source.
    member vod_source_name : ::String, "VodSourceName"

    define_shape_methods
  end

  # The configuration for a `CUSTOM_OUTPUT` function. MediaTailor evaluates
  # the output expressions against the current session state and commits the
  # results as output bindings. `CUSTOM_OUTPUT` functions do not make
  # external calls. For more information, see
  # [CUSTOM_OUTPUT](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types-custom-output.html)
  # in the *MediaTailor User Guide*.
  class CustomOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. Set this to `JSONata`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # A map of output bindings. Each key is a namespaced output path (such
    # as `player_params.device_type` or `temp.variant`), and each value is
    # an expression that MediaTailor evaluates at runtime against the
    # current session state. For more information about expression syntax,
    # see [JSONata expression
    # reference](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-jsonata.html)
    # in the *MediaTailor User Guide*.
    member output : ::Hash(::String, ::String), "Output"

    define_shape_methods
  end

  # The configuration for DASH content.
  class DashConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL that MediaTailor generates to initiate a playback session. The
    # session uses server-side reporting.
    member manifest_endpoint_prefix : ::String, "ManifestEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) URL that MediaTailor generates to
    # initiate a playback session. The session uses server-side reporting.
    member dual_stack_manifest_endpoint_prefix : ::String, "DualStackManifestEndpointPrefix"

    # The setting that controls whether MediaTailor includes the Location
    # tag in DASH manifests. MediaTailor populates the Location tag with the
    # URL for manifest update requests, to be used by players that don't
    # support sticky redirects. Disable this if you have CDN routing rules
    # set up for accessing MediaTailor manifests, and you are either using
    # client-side reporting or your players support sticky HTTP redirects.
    # Valid values are `DISABLED` and `EMT_DEFAULT`. The `EMT_DEFAULT`
    # setting enables the inclusion of the tag and is the default value.
    member mpd_location : ::String, "MpdLocation"

    # The setting that controls whether MediaTailor handles manifests from
    # the origin server as multi-period manifests or single-period
    # manifests. If your origin server produces single-period manifests, set
    # this to `SINGLE_PERIOD`. The default setting is `MULTI_PERIOD`. For
    # multi-period manifests, omit this setting or set it to `MULTI_PERIOD`.
    member origin_manifest_type : (AWS::MediaTailor::OriginManifestType | ::String), "OriginManifestType", converter: AWS::MediaTailor::Converters::OriginManifestType

    define_shape_methods
  end

  # The configuration for DASH PUT operations.
  class DashConfigurationForPut
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The setting that controls whether MediaTailor includes the Location
    # tag in DASH manifests. MediaTailor populates the Location tag with the
    # URL for manifest update requests, to be used by players that don't
    # support sticky redirects. Disable this if you have CDN routing rules
    # set up for accessing MediaTailor manifests, and you are either using
    # client-side reporting or your players support sticky HTTP redirects.
    # Valid values are `DISABLED` and `EMT_DEFAULT`. The `EMT_DEFAULT`
    # setting enables the inclusion of the tag and is the default value.
    member mpd_location : ::String, "MpdLocation"

    # The setting that controls whether MediaTailor handles manifests from
    # the origin server as multi-period manifests or single-period
    # manifests. If your origin server produces single-period manifests, set
    # this to `SINGLE_PERIOD`. The default setting is `MULTI_PERIOD`. For
    # multi-period manifests, omit this setting or set it to `MULTI_PERIOD`.
    member origin_manifest_type : (AWS::MediaTailor::OriginManifestType | ::String), "OriginManifestType", converter: AWS::MediaTailor::Converters::OriginManifestType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::DashNodeFilter, DashNodeFilter,
    {EventScte35Binary, "EVENT_SCTE_35_BINARY", ""},
    {EventScte35SpliceInfo, "EVENT_SCTE_35_SPLICE_INFO", ""},
  )

  # Contains the settings that control how a `DASH_NODE_PROCESSOR` function
  # evaluates nodes, including the runtime, node filter, optional run
  # condition, and output expressions.
  class DashNodeProcessorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. The only supported value is `JSONATA`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # **Required.**
    # A list of DASH node types used as the node filter for function
    # evaluation. Currently supported values:
    #
    # - `EVENT_SCTE_35_BINARY` matches Event nodes in an EventStream whose
    #   `schemeIdUri` is `urn:scte:scte35:2014:xml+bin`.
    # - `EVENT_SCTE_35_SPLICE_INFO` matches Event nodes in an EventStream
    #   whose `schemeIdUri` is `urn:scte:scte35:2013:xml`.
    member node_filter : ::Array((AWS::MediaTailor::DashNodeFilter | ::String)), "NodeFilter", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::DashNodeFilter), required: true

    # A map of output bindings that MediaTailor evaluates for each DASH node
    # that matches `NodeFilter` and, when specified, passes `RunCondition`.
    # The required `node` binding must return exactly one node action:
    # `$updateNode`, `$removeNode`, or `$passthroughNode`. Optional
    # `player_params.` bindings write strings, numbers, or booleans that
    # persist for the player session. Optional `temp.` bindings hold any
    # JSON value for the current invocation and are not persisted. For more
    # information about expression syntax, see [JSONata expression
    # reference](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-jsonata.html)
    # in the *MediaTailor User Guide*.
    member output : ::Hash(::String, ::String), "Output"

    # JSONata expression that must evaluate to true for the processor to
    # run.
    member run_condition : ::String, "RunCondition"

    define_shape_methods
  end

  # Dash manifest configuration parameters.
  class DashPlaylistSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The total duration (in seconds) of each manifest. Minimum value: `30`
    # seconds. Maximum value: `3600` seconds.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    # Minimum amount of content (measured in seconds) that a player must
    # keep available in the buffer. Minimum value: `2` seconds. Maximum
    # value: `60` seconds.
    member min_buffer_time_seconds : ::Int32, "MinBufferTimeSeconds"

    # Minimum amount of time (in seconds) that the player should wait before
    # requesting updates to the manifest. Minimum value: `2` seconds.
    # Maximum value: `60` seconds.
    member min_update_period_seconds : ::Int32, "MinUpdatePeriodSeconds"

    # Amount of time (in seconds) that the player should be from the live
    # point at the end of the manifest. Minimum value: `2` seconds. Maximum
    # value: `60` seconds.
    member suggested_presentation_delay_seconds : ::Int32, "SuggestedPresentationDelaySeconds"

    define_shape_methods
  end

  # The optional configuration for a server that serves segments. Use this
  # if you want the segment delivery server to be different from the source
  # location server. For example, you can configure your source location
  # server to be an origination server, such as MediaPackage, and the
  # segment delivery server to be a content delivery network (CDN), such as
  # CloudFront. If you don't specify a segment delivery server, then the
  # source location server is used.
  class DefaultSegmentDeliveryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The hostname of the server that will be used to serve segments. This
    # string must include the protocol, such as **https://**.
    member base_url : ::String, "BaseUrl"

    define_shape_methods
  end

  class DeleteChannelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel associated with this channel policy.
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
    # The name of the channel.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class DeleteChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the function to delete.
    member function_id : ::String, "FunctionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionId"}

    define_shape_methods
  end

  class DeleteFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLiveSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the live source.
    member live_source_name : ::String, "LiveSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "LiveSourceName"}

    # **Required.**
    # The name of the source location associated with this Live Source.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    define_shape_methods
  end

  class DeleteLiveSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePlaybackConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the playback configuration.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeletePlaybackConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePrefetchScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the prefetch schedule. If the action is successful, the
    # service sends back an HTTP 204 response with an empty HTTP body.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The name of the playback configuration for this prefetch schedule.
    member playback_configuration_name : ::String, "PlaybackConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "PlaybackConfigurationName"}

    define_shape_methods
  end

  class DeletePrefetchScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the program.
    member program_name : ::String, "ProgramName", ignore_serialize: true, required: true, http: {location: :label, wire: "ProgramName"}

    define_shape_methods
  end

  class DeleteProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSourceLocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    define_shape_methods
  end

  class DeleteSourceLocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVodSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source location associated with this VOD Source.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # **Required.**
    # The name of the VOD source.
    member vod_source_name : ::String, "VodSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "VodSourceName"}

    define_shape_methods
  end

  class DeleteVodSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class DescribeChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The log configuration for the channel.
    member log_configuration : AWS::MediaTailor::LogConfigurationForChannel, "LogConfiguration", required: true

    # The ARN of the channel.
    member arn : ::String, "Arn"

    # The name of the channel.
    member channel_name : ::String, "ChannelName"

    # Indicates whether the channel is in a running state or not.
    member channel_state : (AWS::MediaTailor::ChannelState | ::String), "ChannelState", converter: AWS::MediaTailor::Converters::ChannelState

    # The timestamp of when the channel was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Contains information about the slate used to fill gaps between
    # programs in the schedule.
    member filler_slate : AWS::MediaTailor::SlateSource, "FillerSlate"

    # The timestamp of when the channel was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The channel's output properties.
    member outputs : ::Array(AWS::MediaTailor::ResponseOutputItem), "Outputs"

    # The channel's playback mode.
    member playback_mode : ::String, "PlaybackMode"

    # The tags assigned to the channel. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The channel's tier.
    member tier : ::String, "Tier"

    # The time-shifted viewing configuration for the channel.
    member time_shift_configuration : AWS::MediaTailor::TimeShiftConfiguration, "TimeShiftConfiguration"

    # The list of audiences defined in channel.
    member audiences : ::Array(::String), "Audiences"

    define_shape_methods
  end

  class DescribeLiveSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the live source.
    member live_source_name : ::String, "LiveSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "LiveSourceName"}

    # **Required.**
    # The name of the source location associated with this Live Source.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    define_shape_methods
  end

  class DescribeLiveSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the live source.
    member arn : ::String, "Arn"

    # The timestamp that indicates when the live source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The HTTP package configurations.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations"

    # The timestamp that indicates when the live source was modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the live source.
    member live_source_name : ::String, "LiveSourceName"

    # The name of the source location associated with the live source.
    member source_location_name : ::String, "SourceLocationName"

    # The tags assigned to the live source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel associated with this Program.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the program.
    member program_name : ::String, "ProgramName", ignore_serialize: true, required: true, http: {location: :label, wire: "ProgramName"}

    define_shape_methods
  end

  class DescribeProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ad break configuration settings.
    member ad_breaks : ::Array(AWS::MediaTailor::AdBreak), "AdBreaks"

    # The ARN of the program.
    member arn : ::String, "Arn"

    # The name of the channel that the program belongs to.
    member channel_name : ::String, "ChannelName"

    # The timestamp of when the program was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the LiveSource for this Program.
    member live_source_name : ::String, "LiveSourceName"

    # The name of the program.
    member program_name : ::String, "ProgramName"

    # The date and time that the program is scheduled to start in ISO 8601
    # format and Coordinated Universal Time (UTC). For example, the value
    # 2021-03-27T17:48:16.751Z represents March 27, 2021 at 17:48:16.751
    # UTC.
    member scheduled_start_time : ::Time, "ScheduledStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The source location name.
    member source_location_name : ::String, "SourceLocationName"

    # The name that's used to refer to a VOD source.
    member vod_source_name : ::String, "VodSourceName"

    # The clip range configuration settings.
    member clip_range : AWS::MediaTailor::ClipRange, "ClipRange"

    # The duration of the live program in milliseconds.
    member duration_millis : ::Int64, "DurationMillis"

    # The list of AudienceMedia defined in program.
    member audience_media : ::Array(AWS::MediaTailor::AudienceMedia), "AudienceMedia"

    # The SCTE-35 marker configuration for the program, if configured.
    member scte35_markers : AWS::MediaTailor::Scte35Markers, "Scte35Markers"

    # The tags assigned to the program. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeSourceLocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    define_shape_methods
  end

  class DescribeSourceLocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access configuration for the source location.
    member access_configuration : AWS::MediaTailor::AccessConfiguration, "AccessConfiguration"

    # The ARN of the source location.
    member arn : ::String, "Arn"

    # The timestamp that indicates when the source location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The default segment delivery configuration settings.
    member default_segment_delivery_configuration : AWS::MediaTailor::DefaultSegmentDeliveryConfiguration, "DefaultSegmentDeliveryConfiguration"

    # The HTTP package configuration settings for the source location.
    member http_configuration : AWS::MediaTailor::HttpConfiguration, "HttpConfiguration"

    # The timestamp that indicates when the source location was last
    # modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of the segment delivery configurations associated with this
    # resource.
    member segment_delivery_configurations : ::Array(AWS::MediaTailor::SegmentDeliveryConfiguration), "SegmentDeliveryConfigurations"

    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName"

    # The tags assigned to the source location. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DescribeVodSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source location associated with this VOD Source.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # **Required.**
    # The name of the VOD Source.
    member vod_source_name : ::String, "VodSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "VodSourceName"}

    define_shape_methods
  end

  class DescribeVodSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ad break opportunities within the VOD source.
    member ad_break_opportunities : ::Array(AWS::MediaTailor::AdBreakOpportunity), "AdBreakOpportunities"

    # The ARN of the VOD source.
    member arn : ::String, "Arn"

    # The timestamp that indicates when the VOD source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The HTTP package configurations.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations"

    # The last modified time of the VOD source.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the source location associated with the VOD source.
    member source_location_name : ::String, "SourceLocationName"

    # The tags assigned to the VOD source. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The name of the VOD source.
    member vod_source_name : ::String, "VodSourceName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::EventName, EventName,
    {PreSessionInitialization, "PRE_SESSION_INITIALIZATION", ""},
    {PreAdsRequest, "PRE_ADS_REQUEST", ""},
    {PostAdsResponse, "POST_ADS_RESPONSE", ""},
    {PreManifestInsertion, "PRE_MANIFEST_INSERTION", ""},
    {PostOriginResponse, "POST_ORIGIN_RESPONSE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::FillPolicy, FillPolicy,
    {FullAvailOnly, "FULL_AVAIL_ONLY", ""},
    {PartialAvail, "PARTIAL_AVAIL", ""},
  )

  # Defines reusable logic that MediaTailor executes at lifecycle hooks
  # during ad insertion. The `FunctionType` determines the function's
  # runtime behavior. For more information about functions, see [Working
  # with
  # functions](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions.html)
  # in the *MediaTailor User Guide*.
  class Function
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the function.
    member function_id : ::String, "FunctionId", required: true

    # **Required.**
    # The type of the function.
    member function_type : (AWS::MediaTailor::FunctionType | ::String), "FunctionType", converter: AWS::MediaTailor::Converters::FunctionType, required: true

    # A description of the function.
    member description : ::String, "Description"

    # The configuration for an `HTTP_REQUEST` function.
    member http_request_configuration : AWS::MediaTailor::HttpRequestConfiguration, "HttpRequestConfiguration"

    # The configuration for an `AWS_SERVICE_REQUEST` function. Specifies the
    # target service, target Region, and request parameters.
    member aws_service_request_configuration : AWS::MediaTailor::AwsServiceRequestConfiguration, "AwsServiceRequestConfiguration"

    # The configuration for a `CUSTOM_OUTPUT` function.
    member custom_output_configuration : AWS::MediaTailor::CustomOutputConfiguration, "CustomOutputConfiguration"

    # The configuration for a `CONCURRENT_EXECUTOR` function.
    member concurrent_executor_configuration : AWS::MediaTailor::ConcurrentExecutorConfiguration, "ConcurrentExecutorConfiguration"

    # The configuration for a `SEQUENTIAL_EXECUTOR` function.
    member sequential_executor_configuration : AWS::MediaTailor::SequentialExecutorConfiguration, "SequentialExecutorConfiguration"

    # The configuration for a `VAST_REQUEST` function.
    member vast_request_configuration : AWS::MediaTailor::VastRequestConfiguration, "VastRequestConfiguration"

    # The configuration for an `HLS_TAG_PROCESSOR` function.
    member hls_tag_processor_configuration : AWS::MediaTailor::HlsTagProcessorConfiguration, "HlsTagProcessorConfiguration"

    # Provides the saved DASH node processor settings for this item in the
    # `ListFunctions` response.
    member dash_node_processor_configuration : AWS::MediaTailor::DashNodeProcessorConfiguration, "DashNodeProcessorConfiguration"

    # The tags assigned to the function. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the function.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # A reference to a child function within a `SEQUENTIAL_EXECUTOR` function.
  class FunctionRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional expression that evaluates to a boolean. MediaTailor
    # evaluates this expression immediately before running the step, using
    # the accumulated state at that point in the sequence. If the expression
    # evaluates to `false`, MediaTailor skips the step and moves to the next
    # one. If omitted, the step always runs.
    member run_condition : ::String, "RunCondition"

    # The identifier of the child function to execute in this step.
    member function_id : ::String, "FunctionId"

    # An optional alternate name for the function within the executor. If
    # omitted, MediaTailor uses the function identifier.
    member alias_ : ::String, "Alias"

    define_shape_methods
  end

  # The type of a function, which determines what the function can do at
  # runtime. For more information, see [Function types and
  # composition](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types.html)
  # in the *MediaTailor User Guide*.
  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::FunctionType, FunctionType,
    {HttpRequest, "HTTP_REQUEST", ""},
    {AwsServiceRequest, "AWS_SERVICE_REQUEST", ""},
    {CustomOutput, "CUSTOM_OUTPUT", ""},
    {ConcurrentExecutor, "CONCURRENT_EXECUTOR", ""},
    {SequentialExecutor, "SEQUENTIAL_EXECUTOR", ""},
    {VastRequest, "VAST_REQUEST", ""},
    {HlsTagProcessor, "HLS_TAG_PROCESSOR", ""},
    {DashNodeProcessor, "DASH_NODE_PROCESSOR", ""},
  )

  class GetChannelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel associated with this Channel Policy.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class GetChannelPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM policy for the channel. IAM policies are used to control
    # access to your channel.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class GetChannelScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel associated with this Channel Schedule.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # The duration in minutes of the channel schedule.
    member duration_minutes : ::String, "DurationMinutes", ignore_serialize: true, http: {location: :query, wire: "durationMinutes"}

    # The maximum number of channel schedules that you want MediaTailor to
    # return in response to the current request. If there are more than
    # `MaxResults` channel schedules, use the value of `NextToken` in the
    # response to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # (Optional) If the playback configuration has more than `MaxResults`
    # channel schedules, use `NextToken` to get the second and subsequent
    # pages of results.
    #
    # For the first `GetChannelScheduleRequest` request, omit this value.
    #
    # For the second and subsequent requests, get the value of `NextToken`
    # from the previous response and specify that value for `NextToken` in
    # the request.
    #
    # If the previous response didn't include a `NextToken` element, there
    # are no more channel schedules to get.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The single audience for GetChannelScheduleRequest.
    member audience : ::String, "Audience", ignore_serialize: true, http: {location: :query, wire: "audience"}

    define_shape_methods
  end

  class GetChannelScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of schedule entries for the channel.
    member items : ::Array(AWS::MediaTailor::ScheduleEntry), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # -- Request/Response DataStructures --
  class GetFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the function.
    member function_id : ::String, "FunctionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionId"}

    define_shape_methods
  end

  # -- Define Mixin --
  class GetFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the function.
    member function_id : ::String, "FunctionId", required: true

    # **Required.**
    # The type of the function.
    member function_type : (AWS::MediaTailor::FunctionType | ::String), "FunctionType", converter: AWS::MediaTailor::Converters::FunctionType, required: true

    # A description of the function.
    member description : ::String, "Description"

    # The configuration for an `HTTP_REQUEST` function.
    member http_request_configuration : AWS::MediaTailor::HttpRequestConfiguration, "HttpRequestConfiguration"

    # The configuration for an `AWS_SERVICE_REQUEST` function. Specifies the
    # target service, target Region, and request parameters.
    member aws_service_request_configuration : AWS::MediaTailor::AwsServiceRequestConfiguration, "AwsServiceRequestConfiguration"

    # The configuration for a `CUSTOM_OUTPUT` function.
    member custom_output_configuration : AWS::MediaTailor::CustomOutputConfiguration, "CustomOutputConfiguration"

    # The configuration for a `CONCURRENT_EXECUTOR` function.
    member concurrent_executor_configuration : AWS::MediaTailor::ConcurrentExecutorConfiguration, "ConcurrentExecutorConfiguration"

    # The configuration for a `SEQUENTIAL_EXECUTOR` function.
    member sequential_executor_configuration : AWS::MediaTailor::SequentialExecutorConfiguration, "SequentialExecutorConfiguration"

    # The configuration for a `VAST_REQUEST` function.
    member vast_request_configuration : AWS::MediaTailor::VastRequestConfiguration, "VastRequestConfiguration"

    # The configuration for an `HLS_TAG_PROCESSOR` function.
    member hls_tag_processor_configuration : AWS::MediaTailor::HlsTagProcessorConfiguration, "HlsTagProcessorConfiguration"

    # Returns the saved DASH node processor settings for the requested
    # function.
    member dash_node_processor_configuration : AWS::MediaTailor::DashNodeProcessorConfiguration, "DashNodeProcessorConfiguration"

    # The tags assigned to the function. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the function.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class GetPlaybackConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the playback configuration.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetPlaybackConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL for the ad decision server (ADS). This includes the
    # specification of static parameters and placeholders for dynamic
    # parameters. AWS Elemental MediaTailor substitutes player-specific and
    # session-specific parameters as needed when calling the ADS.
    # Alternately, for testing, you can provide a static VAST URL. The
    # maximum length is 25,000 characters.
    member ad_decision_server_url : ::String, "AdDecisionServerUrl"

    # The configuration for avail suppression, also known as ad suppression.
    # For more information about ad suppression, see [Ad
    # Suppression](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member avail_suppression : AWS::MediaTailor::AvailSuppression, "AvailSuppression"

    # The configuration for bumpers. Bumpers are short audio or video clips
    # that play at the start or before the end of an ad break. To learn more
    # about bumpers, see
    # [Bumpers](https://docs.aws.amazon.com/mediatailor/latest/ug/bumpers.html).
    member bumper : AWS::MediaTailor::Bumper, "Bumper"

    # The configuration for using a content delivery network (CDN), like
    # Amazon CloudFront, for content and ad segment management.
    member cdn_configuration : AWS::MediaTailor::CdnConfiguration, "CdnConfiguration"

    # The player parameters and aliases used as dynamic variables during
    # session initialization. For more information, see [Domain
    # Variables](https://docs.aws.amazon.com/mediatailor/latest/ug/variables-domains.html).
    member configuration_aliases : ::Hash(::String, ::Hash(::String, ::String)), "ConfigurationAliases"

    # The configuration for DASH content.
    member dash_configuration : AWS::MediaTailor::DashConfiguration, "DashConfiguration"

    # The configuration for HLS content.
    member hls_configuration : AWS::MediaTailor::HlsConfiguration, "HlsConfiguration"

    # The setting that controls whether players can use stitched or guided
    # ad insertion. The default, `STITCHED_ONLY`, forces all player sessions
    # to use stitched (server-side) ad insertion. Choosing `PLAYER_SELECT`
    # allows players to select either stitched or guided ad insertion at
    # session-initialization time. The default for players that do not
    # specify an insertion mode is stitched.
    member insertion_mode : (AWS::MediaTailor::InsertionMode | ::String), "InsertionMode", default: AWS::MediaTailor::InsertionMode::StitchedOnly, converter: AWS::MediaTailor::Converters::InsertionMode

    # The configuration for pre-roll ad insertion.
    member live_pre_roll_configuration : AWS::MediaTailor::LivePreRollConfiguration, "LivePreRollConfiguration"

    # The configuration that defines where AWS Elemental MediaTailor sends
    # logs for the playback configuration.
    member log_configuration : AWS::MediaTailor::LogConfiguration, "LogConfiguration"

    # The configuration for manifest processing rules. Manifest processing
    # rules enable customization of the personalized manifests created by
    # MediaTailor.
    member manifest_processing_rules : AWS::MediaTailor::ManifestProcessingRules, "ManifestProcessingRules"

    # The identifier for the playback configuration.
    member name : ::String, "Name"

    # Defines the maximum duration of underfilled ad time (in seconds)
    # allowed in an ad break. If the duration of underfilled ad time exceeds
    # the personalization threshold, then the personalization of the ad
    # break is abandoned and the underlying content is shown. This feature
    # applies to *ad replacement* in live and VOD streams, rather than ad
    # insertion, because it relies on an underlying content stream. For more
    # information about ad break behavior, including ad replacement and
    # insertion, see [Ad Behavior in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member personalization_threshold_seconds : ::Int32, "PersonalizationThresholdSeconds"

    # The Amazon Resource Name (ARN) for the playback configuration.
    member playback_configuration_arn : ::String, "PlaybackConfigurationArn"

    # The URL that your player accesses to get a manifest from AWS Elemental
    # MediaTailor. The session uses server-side reporting.
    member playback_endpoint_prefix : ::String, "PlaybackEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) URL that your player accesses to get a
    # manifest from AWS Elemental MediaTailor. The session uses server-side
    # reporting.
    member dual_stack_playback_endpoint_prefix : ::String, "DualStackPlaybackEndpointPrefix"

    # The URL that your player uses to initialize a session that uses
    # client-side reporting.
    member session_initialization_endpoint_prefix : ::String, "SessionInitializationEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) URL that your player uses to initialize
    # a session that uses client-side reporting.
    member dual_stack_session_initialization_endpoint_prefix : ::String, "DualStackSessionInitializationEndpointPrefix"

    # The URL for a high-quality video asset to transcode and use to fill in
    # time that's not used by ads. AWS Elemental MediaTailor shows the slate
    # to fill in gaps in media content. Configuring the slate is optional
    # for non-VPAID playback configurations. For VPAID, the slate is
    # required because MediaTailor provides it in the slots designated for
    # dynamic ad content. The slate must be a high-quality asset that
    # contains both audio and video.
    member slate_ad_url : ::String, "SlateAdUrl"

    # The tags assigned to the playback configuration. Tags are key-value
    # pairs that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The name that is used to associate this playback configuration with a
    # custom transcode profile. This overrides the dynamic transcoding
    # defaults of MediaTailor. Use this only if you have already set up
    # custom profiles with the help of AWS Support.
    member transcode_profile_name : ::String, "TranscodeProfileName"

    # The URL prefix for the parent manifest for the stream, minus the asset
    # ID. The maximum length is 512 characters.
    member video_content_source_url : ::String, "VideoContentSourceUrl"

    # The setting that indicates what conditioning MediaTailor will perform
    # on ads that the ad decision server (ADS) returns, and what priority
    # MediaTailor uses when inserting ads.
    member ad_conditioning_configuration : AWS::MediaTailor::AdConditioningConfiguration, "AdConditioningConfiguration"

    # The configuration for customizing HTTP requests to the ad decision
    # server (ADS). This includes settings for request method, headers, body
    # content, and compression options.
    member ad_decision_server_configuration : AWS::MediaTailor::AdDecisionServerConfiguration, "AdDecisionServerConfiguration"

    # Configuration for Yield Optimization, which fills unsold ad inventory
    # in ad breaks with programmatic ads from Amazon Publisher Services
    # (APS).
    member yield_optimization_configuration : AWS::MediaTailor::YieldOptimizationConfiguration, "YieldOptimizationConfiguration"

    # A map of lifecycle hook event names to function identifiers. The
    # function mapping specifies which function MediaTailor executes at each
    # lifecycle hook during ad insertion. Valid keys are
    # `PRE_SESSION_INITIALIZATION`, `POST_ORIGIN_RESPONSE`,
    # `PRE_ADS_REQUEST`, `POST_ADS_RESPONSE`, and `PRE_MANIFEST_INSERTION`.
    # For more information, see [Functions lifecycle
    # hooks](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-hooks.html)
    # in the *MediaTailor User Guide*.
    member function_mapping : ::Hash((AWS::MediaTailor::EventName | ::String), ::String), "FunctionMapping", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MediaTailor::EventName, AWS::JSON::IdentityConverter(::String))

    # The timeout settings for ad decision server interactions. These
    # settings control how long MediaTailor waits for ADS responses and the
    # total time budget for ad personalization across live, VOD, and
    # prefetch workflows.
    member ads_personalization_timeouts : AWS::MediaTailor::AdsPersonalizationTimeouts, "AdsPersonalizationTimeouts"

    # The concurrency settings for ad decision server interactions. These
    # settings control how many simultaneous ADS requests MediaTailor makes
    # per manifest request.
    member ads_personalization_concurrency : AWS::MediaTailor::AdsPersonalizationConcurrency, "AdsPersonalizationConcurrency"

    # The beaconing configuration for this playback configuration, which
    # controls whether MediaTailor includes beacons of its own in the ad
    # tracking response. MediaTailor always returns this setting. If you
    # created the playback configuration before this setting existed,
    # MediaTailor reports `ReportingMode` as `INSIGHTS`. This is also the
    # value MediaTailor uses for that configuration at playback time.
    member beaconing_configuration : AWS::MediaTailor::BeaconingConfiguration, "BeaconingConfiguration"

    define_shape_methods
  end

  class GetPrefetchScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the prefetch schedule. The name must be unique among all
    # prefetch schedules that are associated with the specified playback
    # configuration.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # Returns information about the prefetch schedule for a specific
    # playback configuration. If you call `GetPrefetchSchedule` on an
    # expired prefetch schedule, MediaTailor returns an HTTP 404 status
    # code.
    member playback_configuration_name : ::String, "PlaybackConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "PlaybackConfigurationName"}

    define_shape_methods
  end

  class GetPrefetchScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the prefetch schedule.
    member arn : ::String, "Arn"

    # The configuration settings for how and when MediaTailor consumes
    # prefetched ads from the ad decision server for single prefetch
    # schedules. Each consumption configuration contains an end time and an
    # optional start time that define the *consumption window*. Prefetch
    # schedules automatically expire no earlier than seven days after the
    # end time.
    member consumption : AWS::MediaTailor::PrefetchConsumption, "Consumption"

    # The name of the prefetch schedule. The name must be unique among all
    # prefetch schedules that are associated with the specified playback
    # configuration.
    member name : ::String, "Name"

    # The name of the playback configuration to create the prefetch schedule
    # for.
    member playback_configuration_name : ::String, "PlaybackConfigurationName"

    # A complex type that contains settings for prefetch retrieval from the
    # ad decision server (ADS).
    member retrieval : AWS::MediaTailor::PrefetchRetrieval, "Retrieval"

    # The frequency that MediaTailor creates prefetch schedules. `SINGLE`
    # indicates that this schedule applies to one ad break. `RECURRING`
    # indicates that MediaTailor automatically creates a schedule for each
    # ad avail in a live event.
    member schedule_type : (AWS::MediaTailor::PrefetchScheduleType | ::String), "ScheduleType", converter: AWS::MediaTailor::Converters::PrefetchScheduleType

    # The configuration that defines how and when MediaTailor performs ad
    # prefetching in a live event.
    member recurring_prefetch_configuration : AWS::MediaTailor::RecurringPrefetchConfiguration, "RecurringPrefetchConfiguration"

    # An optional stream identifier that you can specify in order to
    # prefetch for multiple streams that use the same playback
    # configuration.
    member stream_id : ::String, "StreamId"

    # The tags assigned to the prefetch schedule. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The configuration for HLS content.
  class HlsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL that MediaTailor generates to initiate a playback session for
    # devices that support Apple HLS. The session uses server-side
    # reporting.
    member manifest_endpoint_prefix : ::String, "ManifestEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) URL that MediaTailor generates to
    # initiate a playback session for devices that support Apple HLS. The
    # session uses server-side reporting.
    member dual_stack_manifest_endpoint_prefix : ::String, "DualStackManifestEndpointPrefix"

    define_shape_methods
  end

  # HLS playlist configuration parameters.
  class HlsPlaylistSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The total duration (in seconds) of each manifest. Minimum value: `30`
    # seconds. Maximum value: `3600` seconds.
    member manifest_window_seconds : ::Int32, "ManifestWindowSeconds"

    # Determines the type of SCTE 35 tags to use in ad markup. Specify
    # `DATERANGE` to use `DATERANGE` tags (for live or VOD content). Specify
    # `SCTE35_ENHANCED` to use `EXT-X-CUE-OUT` and `EXT-X-CUE-IN` tags (for
    # VOD content only).
    member ad_markup_type : ::Array((AWS::MediaTailor::AdMarkupType | ::String)), "AdMarkupType", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::AdMarkupType)

    define_shape_methods
  end

  # The name of an HLS tag that an `HLS_TAG_PROCESSOR` function can match.
  # The only supported value is `EXT-X-DATERANGE`.
  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::HlsTagName, HlsTagName,
    {ExtXDaterange, "EXT-X-DATERANGE", "The `EXT-X-DATERANGE` tag in an HLS media playlist."},
  )

  # The configuration for an `HLS_TAG_PROCESSOR` function. Specifies the HLS
  # tags that trigger evaluation, an optional run condition, and output
  # expressions. Each evaluation must update, remove, or pass through the
  # matching tag and can also write player session parameters or temporary
  # values. For more information, see
  # [HLS_TAG_PROCESSOR](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types-hls-tag-processor.html)
  # in the *MediaTailor User Guide*.
  class HlsTagProcessorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. The only supported value is `JSONATA`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # **Required.**
    # A list of HLS tag names that trigger function evaluation. Specify
    # `["EXT-X-DATERANGE"]`.
    member tag_filter : ::Array((AWS::MediaTailor::HlsTagName | ::String)), "TagFilter", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::HlsTagName), required: true

    # A map of output bindings that MediaTailor evaluates for each HLS tag
    # that matches `TagFilter` and, when specified, passes `RunCondition`.
    # The required `tag` binding must return exactly one tag action:
    # `$updateTag`, `$removeTag`, or `$passthroughTag`. Optional
    # `player_params.` bindings write strings, numbers, or booleans that
    # persist for the player session. Optional `temp.` bindings hold any
    # JSON value for the current invocation and are not persisted. For more
    # information about expression syntax, see [JSONata expression
    # reference](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-jsonata.html)
    # in the *MediaTailor User Guide*.
    member output : ::Hash(::String, ::String), "Output"

    # JSONata expression that must evaluate to true for the processor to
    # run.
    member run_condition : ::String, "RunCondition"

    define_shape_methods
  end

  # The HTTP configuration for the source location.
  class HttpConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The base URL for the source location host server. This string must
    # include the protocol, such as **https://**.
    member base_url : ::String, "BaseUrl", required: true

    define_shape_methods
  end

  # The HTTP package configuration properties for the requested VOD source.
  class HttpPackageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The relative path to the URL for this VOD source. This is combined
    # with `SourceLocation::HttpConfiguration::BaseUrl` to form a valid URL.
    member path : ::String, "Path", required: true

    # **Required.**
    # The name of the source group. This has to match one of the
    # `Channel::Outputs::SourceGroup`.
    member source_group : ::String, "SourceGroup", required: true

    # **Required.**
    # The streaming protocol for this package configuration. Supported
    # values are `HLS` and `DASH`.
    member type_ : (AWS::MediaTailor::Type | ::String), "Type", converter: AWS::MediaTailor::Converters::Type, required: true

    define_shape_methods
  end

  # HTTP request configuration parameters that define how MediaTailor
  # communicates with the ad decision server.
  class HttpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The HTTP method to use when making requests to the ad decision server.
    # Supported values are `GET` and `POST`.
    member method : (AWS::MediaTailor::Method | ::String), "Method", converter: AWS::MediaTailor::Converters::Method

    # The request body content to send with HTTP requests to the ad decision
    # server. This value is only eligible for `POST` requests.
    member body : ::String, "Body"

    # Custom HTTP headers to include in requests to the ad decision server.
    # Specify headers as key-value pairs. This value is only eligible for
    # `POST` requests.
    member headers : ::Hash(::String, ::String), "Headers"

    # The compression method to apply to requests sent to the ad decision
    # server. Supported values are `NONE` and `GZIP`. This value is only
    # eligible for `POST` requests.
    member compress_request : (AWS::MediaTailor::CompressionMethod | ::String), "CompressRequest", converter: AWS::MediaTailor::Converters::CompressionMethod

    define_shape_methods
  end

  # The optional response-caching configuration shared by the HTTP-based
  # function types (`HTTP_REQUEST`, `AWS_SERVICE_REQUEST`, and
  # `VAST_REQUEST`). When you provide this configuration, MediaTailor caches
  # the function's responses that have one of the following HTTP status
  # codes: `200`, `203`, `204`, `404`, `405`, `410`, `414`, and `501`. For a
  # cacheable response, MediaTailor caches it for the number of seconds
  # given by the response's `Cache-Control` `max-age` directive, limited to
  # the range between `TtlMinimumSeconds` and `TtlMaximumSeconds`. If the
  # response has no `Cache-Control` `max-age` directive, MediaTailor caches
  # it for `TtlMinimumSeconds` seconds. Cached HTTP responses are scoped per
  # playback configuration, not per function.
  class HttpRequestCacheConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The lower bound, in seconds, on how long MediaTailor caches a
    # response. MediaTailor also uses this value as the cache duration when
    # a response has no `Cache-Control` `max-age` directive.
    member ttl_minimum_seconds : ::Int32, "TtlMinimumSeconds", required: true

    # **Required.**
    # The upper bound, in seconds, on how long MediaTailor caches a
    # response. This value must be greater than or equal to
    # `TtlMinimumSeconds`.
    member ttl_maximum_seconds : ::Int32, "TtlMaximumSeconds", required: true

    # A JSONata expression that MediaTailor evaluates to a custom cache key.
    # By default, the cache key is a hash of the HTTP URL, the request body,
    # and the HTTP method; request headers are not included. You can specify
    # a custom cache key expression to vary caching by request headers and
    # more. The evaluated key must be smaller than 1 KB; otherwise the HTTP
    # function will fail.
    member key : ::String, "Key"

    define_shape_methods
  end

  # The configuration for an `HTTP_REQUEST` function. Specifies the HTTP
  # method, URL, headers, body, timeout, and output expressions for the
  # request. For more information, see
  # [HTTP_REQUEST](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types-http-request.html)
  # in the *MediaTailor User Guide*.
  class HttpRequestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. Set this to `JSONata`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # **Required.**
    # The HTTP method for the request. Valid values: `GET` and `POST`.
    member method_type : (AWS::MediaTailor::MethodType | ::String), "MethodType", converter: AWS::MediaTailor::Converters::MethodType, required: true

    # **Required.**
    # The maximum time, in milliseconds, that MediaTailor waits for a
    # response from the external service. If the call exceeds this timeout,
    # MediaTailor sets the response status code to `null` and proceeds with
    # output expression evaluation. Valid values: `100` to `2000`.
    member request_timeout_milliseconds : ::Int32, "RequestTimeoutMilliseconds", required: true

    # **Required.**
    # An expression that evaluates to the request URL. Use `{%...%}`
    # delimiters for dynamic expressions. The maximum length after
    # evaluation is 2,048 characters.
    member url : ::String, "Url", required: true

    # A map of output bindings. Each key is a namespaced output path (such
    # as `player_params.device_type` or `temp.identity`), and each value is
    # an expression that MediaTailor evaluates at runtime. Output
    # expressions in an `HTTP_REQUEST` function can reference the `response`
    # object returned by the HTTP call. For more information about
    # expression syntax, see [JSONata expression
    # reference](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-jsonata.html)
    # in the *MediaTailor User Guide*.
    member output : ::Hash(::String, ::String), "Output"

    # An expression that evaluates to the request body. Used with `POST`
    # requests. The maximum size after evaluation is 64 KB.
    member body : ::String, "Body"

    # A map of HTTP header names to expression values. MediaTailor evaluates
    # each header value expression at runtime and includes the result in the
    # outbound HTTP request. Maximum 50 headers.
    member headers : ::Hash(::String, ::String), "Headers"

    # The optional response-caching configuration for the function. When
    # present, MediaTailor caches the responses that the function receives
    # from the HTTP endpoint, within the time-to-live (TTL) bounds that you
    # specify. Omit this configuration to disable response caching.
    member cache : AWS::MediaTailor::HttpRequestCacheConfiguration, "Cache"

    define_shape_methods
  end

  # Insertion Mode controls whether players can use stitched or guided ad
  # insertion.
  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::InsertionMode, InsertionMode,
    {StitchedOnly, "STITCHED_ONLY", ""},
    {PlayerSelect, "PLAYER_SELECT", ""},
  )

  # For `SCTE35_ENHANCED` output, defines a key and corresponding value.
  # MediaTailor generates these pairs within the `EXT-X-ASSET`tag.
  class KeyValuePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # For `SCTE35_ENHANCED` output, defines a key. MediaTailor takes this
    # key, and its associated value, and generates the key/value pair within
    # the `EXT-X-ASSET`tag. If you specify a key, you must also specify a
    # corresponding value.
    member key : ::String, "Key", required: true

    # **Required.**
    # For `SCTE35_ENHANCED` output, defines a value. MediaTailor; takes this
    # value, and its associated key, and generates the key/value pair within
    # the `EXT-X-ASSET`tag. If you specify a value, you must also specify a
    # corresponding key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class ListAlertsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # The maximum number of alerts that you want MediaTailor to return in
    # response to the current request. If there are more than `MaxResults`
    # alerts, use the value of `NextToken` in the response to get the next
    # page of results.
    #
    # The default value is 100. MediaTailor uses DynamoDB-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListAlerts` request, omit this value. For subsequent
    # requests, get the value of `NextToken` from the previous response and
    # specify that value for `NextToken` in the request. Continue making
    # requests until the response no longer includes a `NextToken` value,
    # which indicates that all results have been retrieved.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAlertsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of alerts that are associated with this resource.
    member items : ::Array(AWS::MediaTailor::Alert), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of channels that you want MediaTailor to return in
    # response to the current request. If there are more than `MaxResults`
    # channels, use the value of `NextToken` in the response to get the next
    # page of results.
    #
    # The default value is 100. MediaTailor uses DynamoDB-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListChannels` request, omit this value. For subsequent
    # requests, get the value of `NextToken` from the previous response and
    # specify that value for `NextToken` in the request. Continue making
    # requests until the response no longer includes a `NextToken` value,
    # which indicates that all results have been retrieved.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of channels that are associated with this account.
    member items : ::Array(AWS::MediaTailor::Channel), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFunctionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of functions that you want MediaTailor to return in
    # response to the current request. If there are more than `MaxResults`
    # functions, use the value of `NextToken` in the response to get the
    # next page of results.
    #
    # The default value is 100. MediaTailor uses token-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListFunctions` request, omit this value. For subsequent
    # requests, get the value of `NextToken` from the previous response and
    # specify that value for `NextToken` in the request. Continue making
    # requests until the response no longer includes a `NextToken` value,
    # which indicates that all results have been retrieved.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListFunctionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of functions associated with your account in the current
    # Region.
    member items : ::Array(AWS::MediaTailor::Function), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListFunctions` request, omit this value. For subsequent
    # requests, get the value of `NextToken` from the previous response and
    # specify that value for `NextToken` in the request. Continue making
    # requests until the response no longer includes a `NextToken` value,
    # which indicates that all results have been retrieved.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLiveSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source location associated with this Live Sources
    # list.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # The maximum number of live sources that you want MediaTailor to return
    # in response to the current request. If there are more than
    # `MaxResults` live sources, use the value of `NextToken` in the
    # response to get the next page of results.
    #
    # The default value is 100. MediaTailor uses DynamoDB-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListLiveSources` request, omit this value. For
    # subsequent requests, get the value of `NextToken` from the previous
    # response and specify that value for `NextToken` in the request.
    # Continue making requests until the response no longer includes a
    # `NextToken` value, which indicates that all results have been
    # retrieved.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListLiveSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the live sources.
    member items : ::Array(AWS::MediaTailor::LiveSource), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPlaybackConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of playback configurations that you want
    # MediaTailor to return in response to the current request. If there are
    # more than `MaxResults` playback configurations, use the value of
    # `NextToken` in the response to get the next page of results.
    #
    # The default value is 100. MediaTailor uses DynamoDB-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListPlaybackConfigurations` request, omit this value.
    # For subsequent requests, get the value of `NextToken` from the
    # previous response and specify that value for `NextToken` in the
    # request. Continue making requests until the response no longer
    # includes a `NextToken` value, which indicates that all results have
    # been retrieved.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListPlaybackConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Array of playback configurations. This might be all the available
    # configurations or a subset, depending on the settings that you provide
    # and the total number of configurations stored.
    member items : ::Array(AWS::MediaTailor::PlaybackConfiguration), "Items"

    # Pagination token returned by the GET list request when results exceed
    # the maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::ListPrefetchScheduleType, ListPrefetchScheduleType,
    {Single, "SINGLE", ""},
    {Recurring, "RECURRING", ""},
    {All, "ALL", ""},
  )

  class ListPrefetchSchedulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Retrieves the prefetch schedule(s) for a specific playback
    # configuration.
    member playback_configuration_name : ::String, "PlaybackConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "PlaybackConfigurationName"}

    # The maximum number of prefetch schedules that you want MediaTailor to
    # return in response to the current request. If there are more than
    # `MaxResults` prefetch schedules, use the value of `NextToken` in the
    # response to get the next page of results.
    #
    # The default value is 100. MediaTailor uses DynamoDB-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListPrefetchSchedules` request, omit this value. For
    # subsequent requests, get the value of `NextToken` from the previous
    # response and specify that value for `NextToken` in the request.
    # Continue making requests until the response no longer includes a
    # `NextToken` value, which indicates that all results have been
    # retrieved.
    member next_token : ::String, "NextToken"

    # The type of prefetch schedules that you want to list. `SINGLE`
    # indicates that you want to list the configured single prefetch
    # schedules. `RECURRING` indicates that you want to list the configured
    # recurring prefetch schedules. `ALL` indicates that you want to list
    # all configured prefetch schedules.
    member schedule_type : (AWS::MediaTailor::ListPrefetchScheduleType | ::String), "ScheduleType", converter: AWS::MediaTailor::Converters::ListPrefetchScheduleType

    # An optional filtering parameter whereby MediaTailor filters the
    # prefetch schedules to include only specific streams.
    member stream_id : ::String, "StreamId"

    define_shape_methods
  end

  class ListPrefetchSchedulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the prefetch schedules. An empty `Items` list doesn't mean there
    # aren't more items to fetch, just that that page was empty.
    member items : ::Array(AWS::MediaTailor::PrefetchSchedule), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSourceLocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of source locations that you want MediaTailor to
    # return in response to the current request. If there are more than
    # `MaxResults` source locations, use the value of `NextToken` in the
    # response to get the next page of results.
    #
    # The default value is 100. MediaTailor uses DynamoDB-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListSourceLocations` request, omit this value. For
    # subsequent requests, get the value of `NextToken` from the previous
    # response and specify that value for `NextToken` in the request.
    # Continue making requests until the response no longer includes a
    # `NextToken` value, which indicates that all results have been
    # retrieved.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSourceLocationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of source locations.
    member items : ::Array(AWS::MediaTailor::SourceLocation), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) associated with this resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with this resource. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListVodSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source location associated with this VOD Source list.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # The maximum number of VOD sources that you want MediaTailor to return
    # in response to the current request. If there are more than
    # `MaxResults` VOD sources, use the value of `NextToken` in the response
    # to get the next page of results.
    #
    # The default value is 100. MediaTailor uses DynamoDB-based pagination,
    # which means that a response might contain fewer than `MaxResults`
    # items, including 0 items, even when more results are available. To
    # retrieve all results, you must continue making requests using the
    # `NextToken` value from each response until the response no longer
    # includes a `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    #
    # For the first `ListVodSources` request, omit this value. For
    # subsequent requests, get the value of `NextToken` from the previous
    # response and specify that value for `NextToken` in the request.
    # Continue making requests until the response no longer includes a
    # `NextToken` value, which indicates that all results have been
    # retrieved.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListVodSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the VOD sources.
    member items : ::Array(AWS::MediaTailor::VodSource), "Items"

    # Pagination token returned by the list request when results exceed the
    # maximum allowed. Use the token to fetch the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The configuration for pre-roll ad insertion.
  class LivePreRollConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URL for the ad decision server (ADS) for pre-roll ads. This
    # includes the specification of static parameters and placeholders for
    # dynamic parameters. AWS Elemental MediaTailor substitutes
    # player-specific and session-specific parameters as needed when calling
    # the ADS. Alternately, for testing, you can provide a static VAST URL.
    # The maximum length is 25,000 characters.
    member ad_decision_server_url : ::String, "AdDecisionServerUrl"

    # The maximum allowed duration for the pre-roll ad avail. AWS Elemental
    # MediaTailor won't play pre-roll ads to exceed this duration,
    # regardless of the total duration of ads that the ADS returns.
    member max_duration_seconds : ::Int32, "MaxDurationSeconds"

    # The configuration for the ad decision server (ADS) for live pre-roll
    # ads. The configuration contains settings that control how MediaTailor
    # processes VAST responses for pre-roll ad breaks.
    member ad_decision_server_configuration : AWS::MediaTailor::PreRollAdDecisionServerConfiguration, "AdDecisionServerConfiguration"

    define_shape_methods
  end

  # Live source configuration parameters.
  class LiveSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN for the live source.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The HTTP package configurations for the live source.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations", required: true

    # **Required.**
    # The name that's used to refer to a live source.
    member live_source_name : ::String, "LiveSourceName", required: true

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", required: true

    # The timestamp that indicates when the live source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that indicates when the live source was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags assigned to the live source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Defines where AWS Elemental MediaTailor sends logs for the playback
  # configuration.
  class LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The percentage of session logs that MediaTailor sends to your
    # configured log destination. For example, if your playback
    # configuration has 1000 sessions and `percentEnabled` is set to `60`,
    # MediaTailor sends logs for 600 of the sessions to CloudWatch Logs.
    # MediaTailor decides at random which of the playback configuration
    # sessions to send logs for. If you want to view logs for a specific
    # session, you can use the [debug log
    # mode](https://docs.aws.amazon.com/mediatailor/latest/ug/debug-log-mode.html).
    #
    # Valid values: `0` - `100`
    member percent_enabled : ::Int32, "PercentEnabled", default: 0, required: true

    # **Required.**
    # The method used for collecting logs from AWS Elemental MediaTailor.
    # `LEGACY_CLOUDWATCH` indicates that MediaTailor is sending logs
    # directly to Amazon CloudWatch Logs. `VENDED_LOGS` indicates that
    # MediaTailor is sending logs to CloudWatch, which then vends the logs
    # to your destination of choice. Supported destinations are CloudWatch
    # Logs log group, Amazon S3 bucket, and Amazon Data Firehose stream.
    member enabled_logging_strategies : ::Array((AWS::MediaTailor::LoggingStrategy | ::String)), "EnabledLoggingStrategies", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::LoggingStrategy), required: true

    # Settings for customizing what events are included in logs for
    # interactions with the ad decision server (ADS).
    member ads_interaction_log : AWS::MediaTailor::AdsInteractionLog, "AdsInteractionLog"

    # Settings for customizing what events are included in logs for
    # interactions with the origin server.
    member manifest_service_interaction_log : AWS::MediaTailor::ManifestServiceInteractionLog, "ManifestServiceInteractionLog"

    define_shape_methods
  end

  # The log configuration for the channel.
  class LogConfigurationForChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log types.
    member log_types : ::Array((AWS::MediaTailor::LogType | ::String)), "LogTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::LogType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::LogType, LogType,
    {AsRun, "AS_RUN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::LoggingStrategy, LoggingStrategy,
    {VendedLogs, "VENDED_LOGS", ""},
    {LegacyCloudwatch, "LEGACY_CLOUDWATCH", ""},
  )

  # The configuration for manifest processing rules. Manifest processing
  # rules enable customization of the personalized manifests created by
  # MediaTailor.
  class ManifestProcessingRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # For HLS, when set to `true`, MediaTailor passes through
    # `EXT-X-CUE-IN`, `EXT-X-CUE-OUT`, and `EXT-X-SPLICEPOINT-SCTE35` ad
    # markers from the origin manifest to the MediaTailor personalized
    # manifest.
    #
    # No logic is applied to these ad markers. For example, if
    # `EXT-X-CUE-OUT` has a value of `60`, but no ads are filled for that ad
    # break, MediaTailor will not set the value to `0`.
    member ad_marker_passthrough : AWS::MediaTailor::AdMarkerPassthrough, "AdMarkerPassthrough"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::ManifestServiceExcludeEventType, ManifestServiceExcludeEventType,
    {GeneratedManifest, "GENERATED_MANIFEST", ""},
    {OriginManifest, "ORIGIN_MANIFEST", ""},
    {SessionInitialized, "SESSION_INITIALIZED", ""},
    {TrackingResponse, "TRACKING_RESPONSE", ""},
    {ConfigSyntaxError, "CONFIG_SYNTAX_ERROR", ""},
    {ConfigSecurityError, "CONFIG_SECURITY_ERROR", ""},
    {UnknownHost, "UNKNOWN_HOST", ""},
    {TimeoutError, "TIMEOUT_ERROR", ""},
    {ConnectionError, "CONNECTION_ERROR", ""},
    {IoError, "IO_ERROR", ""},
    {UnknownError, "UNKNOWN_ERROR", ""},
    {HostDisallowed, "HOST_DISALLOWED", ""},
    {ParsingError, "PARSING_ERROR", ""},
    {ManifestError, "MANIFEST_ERROR", ""},
    {NoMasterOrMediaPlaylist, "NO_MASTER_OR_MEDIA_PLAYLIST", ""},
    {NoMasterPlaylist, "NO_MASTER_PLAYLIST", ""},
    {NoMediaPlaylist, "NO_MEDIA_PLAYLIST", ""},
    {IncompatibleHlsVersion, "INCOMPATIBLE_HLS_VERSION", ""},
    {Scte35ParsingError, "SCTE35_PARSING_ERROR", ""},
    {InvalidSinglePeriodDashManifest, "INVALID_SINGLE_PERIOD_DASH_MANIFEST", ""},
    {UnsupportedSinglePeriodDashManifest, "UNSUPPORTED_SINGLE_PERIOD_DASH_MANIFEST", ""},
    {LastPeriodMissingAudio, "LAST_PERIOD_MISSING_AUDIO", ""},
    {LastPeriodMissingAudioWarning, "LAST_PERIOD_MISSING_AUDIO_WARNING", ""},
    {ErrorOriginPrefixInterpolation, "ERROR_ORIGIN_PREFIX_INTERPOLATION", ""},
    {ErrorAdsInterpolation, "ERROR_ADS_INTERPOLATION", ""},
    {ErrorLivePreRollAdsInterpolation, "ERROR_LIVE_PRE_ROLL_ADS_INTERPOLATION", ""},
    {ErrorCdnAdSegmentInterpolation, "ERROR_CDN_AD_SEGMENT_INTERPOLATION", ""},
    {ErrorCdnContentSegmentInterpolation, "ERROR_CDN_CONTENT_SEGMENT_INTERPOLATION", ""},
    {ErrorSlateAdUrlInterpolation, "ERROR_SLATE_AD_URL_INTERPOLATION", ""},
    {ErrorProfileNameInterpolation, "ERROR_PROFILE_NAME_INTERPOLATION", ""},
    {ErrorBumperStartInterpolation, "ERROR_BUMPER_START_INTERPOLATION", ""},
    {ErrorBumperEndInterpolation, "ERROR_BUMPER_END_INTERPOLATION", ""},
    {PreSessionInitHookError, "PRE_SESSION_INIT_HOOK_ERROR", ""},
    {PreSessionInitFunctionError, "PRE_SESSION_INIT_FUNCTION_ERROR", ""},
    {PostOriginResponseHookError, "POST_ORIGIN_RESPONSE_HOOK_ERROR", ""},
    {PostOriginResponseFunctionError, "POST_ORIGIN_RESPONSE_FUNCTION_ERROR", ""},
  )

  # Settings for customizing what events are included in logs for
  # interactions with the origin server.
  #
  # For more information about manifest service logs, including descriptions
  # of the event types, see [MediaTailor manifest logs description and event
  # types](https://docs.aws.amazon.com/mediatailor/latest/ug/log-types.html)
  # in Elemental MediaTailor User Guide.
  class ManifestServiceInteractionLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates that MediaTailor will emit the selected events in the logs
    # for playback sessions that are initialized with this configuration.
    # These events are not emitted by default and must be explicitly opted
    # in.
    member publish_opt_in_event_types : ::Array((AWS::MediaTailor::ManifestServicePublishOptInEventType | ::String)), "PublishOptInEventTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::ManifestServicePublishOptInEventType)

    # Indicates that MediaTailor won't emit the selected events in the logs
    # for playback sessions that are initialized with this configuration.
    member exclude_event_types : ::Array((AWS::MediaTailor::ManifestServiceExcludeEventType | ::String)), "ExcludeEventTypes", converter: ::JSON::ArrayConverter(AWS::MediaTailor::Converters::ManifestServiceExcludeEventType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::ManifestServicePublishOptInEventType, ManifestServicePublishOptInEventType,
    {PreSessionInitHookSummary, "PRE_SESSION_INIT_HOOK_SUMMARY", ""},
    {PreSessionInitFunctionCompleted, "PRE_SESSION_INIT_FUNCTION_COMPLETED", ""},
    {PostOriginResponseHookSummary, "POST_ORIGIN_RESPONSE_HOOK_SUMMARY", ""},
    {PostOriginResponseFunctionCompleted, "POST_ORIGIN_RESPONSE_FUNCTION_COMPLETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::MessageType, MessageType,
    {SpliceInsert, "SPLICE_INSERT", ""},
    {TimeSignal, "TIME_SIGNAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::Method, Method,
    {Get, "GET", ""},
    {Post, "POST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::MethodType, MethodType,
    {Get, "GET", ""},
    {Post, "POST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::Mode, Mode,
    {Off, "OFF", ""},
    {BehindLiveEdge, "BEHIND_LIVE_EDGE", ""},
    {AfterLiveEdge, "AFTER_LIVE_EDGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::Operator, Operator,
    {Equals, "EQUALS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::OriginManifestType, OriginManifestType,
    {SinglePeriod, "SINGLE_PERIOD", ""},
    {MultiPeriod, "MULTI_PERIOD", ""},
  )

  # A playback configuration. For information about MediaTailor
  # configurations, see [Working with configurations in AWS Elemental
  # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/configurations.html).
  class PlaybackConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL for the ad decision server (ADS). This includes the
    # specification of static parameters and placeholders for dynamic
    # parameters. AWS Elemental MediaTailor substitutes player-specific and
    # session-specific parameters as needed when calling the ADS.
    # Alternately, for testing you can provide a static VAST URL. The
    # maximum length is 25,000 characters.
    member ad_decision_server_url : ::String, "AdDecisionServerUrl"

    # The configuration for avail suppression, also known as ad suppression.
    # For more information about ad suppression, see [Ad
    # Suppression](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member avail_suppression : AWS::MediaTailor::AvailSuppression, "AvailSuppression"

    # The configuration for bumpers. Bumpers are short audio or video clips
    # that play at the start or before the end of an ad break. To learn more
    # about bumpers, see
    # [Bumpers](https://docs.aws.amazon.com/mediatailor/latest/ug/bumpers.html).
    member bumper : AWS::MediaTailor::Bumper, "Bumper"

    # The configuration for using a content delivery network (CDN), like
    # Amazon CloudFront, for content and ad segment management.
    member cdn_configuration : AWS::MediaTailor::CdnConfiguration, "CdnConfiguration"

    # The player parameters and aliases used as dynamic variables during
    # session initialization. For more information, see [Domain
    # Variables](https://docs.aws.amazon.com/mediatailor/latest/ug/variables-domains.html).
    member configuration_aliases : ::Hash(::String, ::Hash(::String, ::String)), "ConfigurationAliases"

    # The configuration for a DASH source.
    member dash_configuration : AWS::MediaTailor::DashConfiguration, "DashConfiguration"

    # The configuration for HLS content.
    member hls_configuration : AWS::MediaTailor::HlsConfiguration, "HlsConfiguration"

    # The setting that controls whether players can use stitched or guided
    # ad insertion. The default, `STITCHED_ONLY`, forces all player sessions
    # to use stitched (server-side) ad insertion. Choosing `PLAYER_SELECT`
    # allows players to select either stitched or guided ad insertion at
    # session-initialization time. The default for players that do not
    # specify an insertion mode is stitched.
    member insertion_mode : (AWS::MediaTailor::InsertionMode | ::String), "InsertionMode", default: AWS::MediaTailor::InsertionMode::StitchedOnly, converter: AWS::MediaTailor::Converters::InsertionMode

    # The configuration for pre-roll ad insertion.
    member live_pre_roll_configuration : AWS::MediaTailor::LivePreRollConfiguration, "LivePreRollConfiguration"

    # Defines where AWS Elemental MediaTailor sends logs for the playback
    # configuration.
    member log_configuration : AWS::MediaTailor::LogConfiguration, "LogConfiguration"

    # The configuration for manifest processing rules. Manifest processing
    # rules enable customization of the personalized manifests created by
    # MediaTailor.
    member manifest_processing_rules : AWS::MediaTailor::ManifestProcessingRules, "ManifestProcessingRules"

    # The identifier for the playback configuration.
    member name : ::String, "Name"

    # Defines the maximum duration of underfilled ad time (in seconds)
    # allowed in an ad break. If the duration of underfilled ad time exceeds
    # the personalization threshold, then the personalization of the ad
    # break is abandoned and the underlying content is shown. This feature
    # applies to *ad replacement* in live and VOD streams, rather than ad
    # insertion, because it relies on an underlying content stream. For more
    # information about ad break behavior, including ad replacement and
    # insertion, see [Ad Behavior in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member personalization_threshold_seconds : ::Int32, "PersonalizationThresholdSeconds"

    # The Amazon Resource Name (ARN) for the playback configuration.
    member playback_configuration_arn : ::String, "PlaybackConfigurationArn"

    # The URL that your player accesses to get a manifest from AWS Elemental
    # MediaTailor.
    member playback_endpoint_prefix : ::String, "PlaybackEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) URL that your player accesses to get a
    # manifest from AWS Elemental MediaTailor.
    member dual_stack_playback_endpoint_prefix : ::String, "DualStackPlaybackEndpointPrefix"

    # The URL that your player uses to initialize a session that uses
    # client-side reporting.
    member session_initialization_endpoint_prefix : ::String, "SessionInitializationEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) URL that your player uses to initialize
    # a session that uses client-side reporting.
    member dual_stack_session_initialization_endpoint_prefix : ::String, "DualStackSessionInitializationEndpointPrefix"

    # The URL for a video asset to transcode and use to fill in time that's
    # not used by ads. AWS Elemental MediaTailor shows the slate to fill in
    # gaps in media content. Configuring the slate is optional for non-VPAID
    # playback configurations. For VPAID, the slate is required because
    # MediaTailor provides it in the slots designated for dynamic ad
    # content. The slate must be a high-quality asset that contains both
    # audio and video.
    member slate_ad_url : ::String, "SlateAdUrl"

    # The tags to assign to the playback configuration. Tags are key-value
    # pairs that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The name that is used to associate this playback configuration with a
    # custom transcode profile. This overrides the dynamic transcoding
    # defaults of MediaTailor. Use this only if you have already set up
    # custom profiles with the help of AWS Support.
    member transcode_profile_name : ::String, "TranscodeProfileName"

    # The URL prefix for the parent manifest for the stream, minus the asset
    # ID. The maximum length is 512 characters.
    member video_content_source_url : ::String, "VideoContentSourceUrl"

    # The setting that indicates what conditioning MediaTailor will perform
    # on ads that the ad decision server (ADS) returns, and what priority
    # MediaTailor uses when inserting ads.
    member ad_conditioning_configuration : AWS::MediaTailor::AdConditioningConfiguration, "AdConditioningConfiguration"

    member ad_decision_server_configuration : AWS::MediaTailor::AdDecisionServerConfiguration, "AdDecisionServerConfiguration"

    # Configuration for Yield Optimization, which fills unsold ad inventory
    # in ad breaks with programmatic ads from Amazon Publisher Services
    # (APS).
    member yield_optimization_configuration : AWS::MediaTailor::YieldOptimizationConfiguration, "YieldOptimizationConfiguration"

    # A map of lifecycle hook event names to function identifiers. The
    # function mapping specifies which function MediaTailor executes at each
    # lifecycle hook during ad insertion. Valid keys are
    # `PRE_SESSION_INITIALIZATION`, `POST_ORIGIN_RESPONSE`,
    # `PRE_ADS_REQUEST`, `POST_ADS_RESPONSE`, and `PRE_MANIFEST_INSERTION`.
    # For more information, see [Functions lifecycle
    # hooks](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-hooks.html)
    # in the *MediaTailor User Guide*.
    member function_mapping : ::Hash((AWS::MediaTailor::EventName | ::String), ::String), "FunctionMapping", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MediaTailor::EventName, AWS::JSON::IdentityConverter(::String))

    # The timeout settings for ad decision server interactions. These
    # settings control how long MediaTailor waits for ADS responses and the
    # total time budget for ad personalization across live, VOD, and
    # prefetch workflows.
    member ads_personalization_timeouts : AWS::MediaTailor::AdsPersonalizationTimeouts, "AdsPersonalizationTimeouts"

    # The concurrency settings for ad decision server interactions. These
    # settings control how many simultaneous ADS requests MediaTailor makes
    # per manifest request.
    member ads_personalization_concurrency : AWS::MediaTailor::AdsPersonalizationConcurrency, "AdsPersonalizationConcurrency"

    # The beaconing configuration for this playback configuration, which
    # controls whether MediaTailor includes beacons of its own in the ad
    # tracking response.
    member beaconing_configuration : AWS::MediaTailor::BeaconingConfiguration, "BeaconingConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::PlaybackMode, PlaybackMode,
    {Loop, "LOOP", ""},
    {Linear, "LINEAR", ""},
  )

  # The ad decision server configuration for live pre-roll ads. It contains
  # settings that control how MediaTailor processes VAST responses for
  # pre-roll ad breaks.
  class PreRollAdDecisionServerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings that control how MediaTailor processes VAST responses for
    # live pre-roll ad breaks.
    member vast_response : AWS::MediaTailor::PreRollVastResponse, "VastResponse"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::PreRollAdSequencingMode, PreRollAdSequencingMode,
    {FollowAdSequence, "FOLLOW_AD_SEQUENCE", ""},
    {IgnoreAdSequence, "IGNORE_AD_SEQUENCE", ""},
  )

  # The settings that control how MediaTailor processes VAST responses from
  # the ad decision server for live pre-roll ad breaks.
  class PreRollVastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ad sequencing mode for live pre-roll ads. `FOLLOW_AD_SEQUENCE`
    # inserts sequenced ads in increasing order and uses standalone ads only
    # as replacements when a sequenced ad fails. `IGNORE_AD_SEQUENCE`
    # inserts ads in the order they appear in the VAST response, regardless
    # of sequence attributes. The default behavior is `IGNORE_AD_SEQUENCE`.
    member ad_sequencing_mode : (AWS::MediaTailor::PreRollAdSequencingMode | ::String), "AdSequencingMode", converter: AWS::MediaTailor::Converters::PreRollAdSequencingMode

    define_shape_methods
  end

  # For single prefetch, describes how and when that MediaTailor places
  # prefetched ads into upcoming ad breaks.
  class PrefetchConsumption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The time when MediaTailor no longer considers the prefetched ads for
    # use in an ad break. MediaTailor automatically deletes prefetch
    # schedules no less than seven days after the end time. If you'd like to
    # manually delete the prefetch schedule, you can call
    # `DeletePrefetchSchedule`.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # If you only want MediaTailor to insert prefetched ads into avails (ad
    # breaks) that match specific dynamic variables, such as
    # `scte.event_id`, set the avail matching criteria.
    member avail_matching_criteria : ::Array(AWS::MediaTailor::AvailMatchingCriteria), "AvailMatchingCriteria"

    # The time when prefetched ads are considered for use in an ad break. If
    # you don't specify `StartTime`, the prefetched ads are available after
    # MediaTailor retrieves them from the ad decision server.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A complex type that contains settings governing when MediaTailor
  # prefetches ads, and which dynamic variables that MediaTailor includes in
  # the request to the ad decision server.
  class PrefetchRetrieval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The time when prefetch retrieval ends for the ad break. Prefetching
    # will be attempted for manifest requests that occur at or before this
    # time.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The dynamic variables to use for substitution during prefetch requests
    # to the ad decision server (ADS).
    #
    # You initially configure [dynamic
    # variables](https://docs.aws.amazon.com/mediatailor/latest/ug/variables.html)
    # for the ADS URL when you set up your playback configuration. When you
    # specify `DynamicVariables` for prefetch retrieval, MediaTailor
    # includes the dynamic variables in the request to the ADS.
    member dynamic_variables : ::Hash(::String, ::String), "DynamicVariables"

    # The time when prefetch retrievals can start for this break. Ad
    # prefetching will be attempted for manifest requests that occur at or
    # after this time. Defaults to the current time. If not specified, the
    # prefetch retrieval starts as soon as possible.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the type of traffic shaping used to limit the number of
    # requests to the ADS at one time.
    member traffic_shaping_type : (AWS::MediaTailor::TrafficShapingType | ::String), "TrafficShapingType", converter: AWS::MediaTailor::Converters::TrafficShapingType

    # The configuration that tells Elemental MediaTailor how many seconds to
    # spread out requests to the ad decision server (ADS). Instead of
    # sending ADS requests for all sessions at the same time, MediaTailor
    # spreads the requests across the amount of time specified in the
    # retrieval window.
    member traffic_shaping_retrieval_window : AWS::MediaTailor::TrafficShapingRetrievalWindow, "TrafficShapingRetrievalWindow"

    # The configuration for TPS-based traffic shaping. This approach limits
    # requests to the ad decision server (ADS) based on transactions per
    # second and concurrent users.
    member traffic_shaping_tps_configuration : AWS::MediaTailor::TrafficShapingTpsConfiguration, "TrafficShapingTpsConfiguration"

    define_shape_methods
  end

  # A prefetch schedule allows you to tell MediaTailor to fetch and prepare
  # certain ads before an ad break happens. For more information about ad
  # prefetching, see [Using ad
  # prefetching](https://docs.aws.amazon.com/mediatailor/latest/ug/prefetching-ads.html)
  # in the *MediaTailor User Guide*.
  class PrefetchSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the prefetch schedule.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the prefetch schedule. The name must be unique among all
    # prefetch schedules that are associated with the specified playback
    # configuration.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the playback configuration to create the prefetch schedule
    # for.
    member playback_configuration_name : ::String, "PlaybackConfigurationName", required: true

    # Consumption settings determine how, and when, MediaTailor places the
    # prefetched ads into ad breaks for single prefetch schedules. Ad
    # consumption occurs within a span of time that you define, called a
    # *consumption window*. You can designate which ad breaks that
    # MediaTailor fills with prefetch ads by setting avail matching
    # criteria.
    member consumption : AWS::MediaTailor::PrefetchConsumption, "Consumption"

    # A complex type that contains settings for prefetch retrieval from the
    # ad decision server (ADS).
    member retrieval : AWS::MediaTailor::PrefetchRetrieval, "Retrieval"

    # The frequency that MediaTailor creates prefetch schedules. `SINGLE`
    # indicates that this schedule applies to one ad break. `RECURRING`
    # indicates that MediaTailor automatically creates a schedule for each
    # ad avail in a live event.
    #
    # For more information about the prefetch types and when you might use
    # each, see [Prefetching ads in Elemental
    # MediaTailor.](https://docs.aws.amazon.com/mediatailor/latest/ug/prefetching-ads.html)
    member schedule_type : (AWS::MediaTailor::PrefetchScheduleType | ::String), "ScheduleType", converter: AWS::MediaTailor::Converters::PrefetchScheduleType

    # The settings that determine how and when MediaTailor prefetches ads
    # and inserts them into ad breaks.
    member recurring_prefetch_configuration : AWS::MediaTailor::RecurringPrefetchConfiguration, "RecurringPrefetchConfiguration"

    # An optional stream identifier that you can specify in order to
    # prefetch for multiple streams that use the same playback
    # configuration.
    member stream_id : ::String, "StreamId"

    # The tags assigned to the prefetch schedule. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::PrefetchScheduleType, PrefetchScheduleType,
    {Single, "SINGLE", ""},
    {Recurring, "RECURRING", ""},
  )

  # Configuration for SCTE-35 segmentation descriptors with a
  # `segmentation_type_id` of `0x10` (program start) and `0x11` (program
  # end). Both `SegmentationUpidType` and `SegmentationUpid` are required.
  class ProgramStartEndMarkers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An integer from 0 to 17 that identifies the format of the Unique
    # Program Identifier (UPID), as defined in Table 20 of the SCTE-35
    # specification. If you specify 0 (not used), `SegmentationUpid` must be
    # an empty string.
    member segmentation_upid_type : ::Int32, "SegmentationUpidType", required: true

    # **Required.**
    # The Unique Program Identifier (UPID) value in the SCTE-35 segmentation
    # descriptor. The format depends on `SegmentationUpidType`. The value
    # can be up to 255 bytes and can contain only printable ASCII
    # characters. If `SegmentationUpidType` is 0, specify an empty string.
    member segmentation_upid : ::String, "SegmentationUpid", required: true

    define_shape_methods
  end

  class PutChannelPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The channel name associated with this Channel Policy.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # Adds an IAM role that determines the permissions of your channel.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutChannelPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # -- Define Mixin --
  class PutFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the function. The identifier must be unique within
    # your account.
    member function_id : ::String, "FunctionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionId"}

    # **Required.**
    # The type of the function, which determines what the function can do at
    # runtime. Valid values:
    #
    # - `CUSTOM_OUTPUT` evaluates expressions and produces output bindings
    #   with no external calls.
    # - `HTTP_REQUEST` makes an HTTP call to an external service and
    #   evaluates output expressions that can reference the response.
    # - `AWS_SERVICE_REQUEST` makes an authenticated request to a supported
    #   AWS service API and evaluates output expressions that can reference
    #   the response.
    # - `HLS_TAG_PROCESSOR` reads and changes HLS tags in the origin
    #   manifest at the `POST_ORIGIN_RESPONSE` lifecycle hook.
    # - `DASH_NODE_PROCESSOR` reads and changes nodes in a DASH origin
    #   manifest at the `POST_ORIGIN_RESPONSE` lifecycle hook.
    # - `VAST_REQUEST` calls a VAST endpoint, parses the response as VAST,
    #   and makes the parsed ads available to output expressions.
    # - `SEQUENTIAL_EXECUTOR` runs a sequence of child functions in order,
    #   passing data between steps through temporary data.
    # - `CONCURRENT_EXECUTOR` runs a set of child functions in parallel, up
    #   to a maximum concurrency, and combines their output when all
    #   functions complete.
    #
    # For more information, see [Function types and
    # composition](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types.html)
    # in the *MediaTailor User Guide*.
    member function_type : (AWS::MediaTailor::FunctionType | ::String), "FunctionType", converter: AWS::MediaTailor::Converters::FunctionType, required: true

    # A description of the function.
    member description : ::String, "Description"

    # The configuration for an `HTTP_REQUEST` function. Specifies the HTTP
    # method, URL, headers, body, timeout, and output expressions. Required
    # when `FunctionType` is `HTTP_REQUEST`.
    member http_request_configuration : AWS::MediaTailor::HttpRequestConfiguration, "HttpRequestConfiguration"

    # The configuration for an `AWS_SERVICE_REQUEST` function. You must
    # specify this parameter when `FunctionType` is `AWS_SERVICE_REQUEST`.
    member aws_service_request_configuration : AWS::MediaTailor::AwsServiceRequestConfiguration, "AwsServiceRequestConfiguration"

    # The configuration for a `CUSTOM_OUTPUT` function. Specifies the
    # runtime and output expressions. Required when `FunctionType` is
    # `CUSTOM_OUTPUT`.
    member custom_output_configuration : AWS::MediaTailor::CustomOutputConfiguration, "CustomOutputConfiguration"

    # The configuration for a `CONCURRENT_EXECUTOR` function. Specifies the
    # list of child functions to run in parallel, the maximum concurrency,
    # an optional output block, and a timeout. Required when `FunctionType`
    # is `CONCURRENT_EXECUTOR`.
    member concurrent_executor_configuration : AWS::MediaTailor::ConcurrentExecutorConfiguration, "ConcurrentExecutorConfiguration"

    # The configuration for a `SEQUENTIAL_EXECUTOR` function. Specifies the
    # ordered list of child functions to execute, an optional output block,
    # and a timeout. Required when `FunctionType` is `SEQUENTIAL_EXECUTOR`.
    member sequential_executor_configuration : AWS::MediaTailor::SequentialExecutorConfiguration, "SequentialExecutorConfiguration"

    # The configuration for a `VAST_REQUEST` function. Specifies the HTTP
    # method, URL, headers, body, timeout, and output expressions. Required
    # when `FunctionType` is `VAST_REQUEST`.
    member vast_request_configuration : AWS::MediaTailor::VastRequestConfiguration, "VastRequestConfiguration"

    # The configuration for an `HLS_TAG_PROCESSOR` function. Specifies the
    # runtime, tag filter, optional run condition, and output expressions.
    # Required when `FunctionType` is `HLS_TAG_PROCESSOR`.
    member hls_tag_processor_configuration : AWS::MediaTailor::HlsTagProcessorConfiguration, "HlsTagProcessorConfiguration"

    # The runtime, node filter, optional run condition, and output
    # expressions that define how this `DASH_NODE_PROCESSOR` function
    # evaluates nodes. You need to configure this when `FunctionType` is
    # `DASH_NODE_PROCESSOR`.
    member dash_node_processor_configuration : AWS::MediaTailor::DashNodeProcessorConfiguration, "DashNodeProcessorConfiguration"

    # The tags to assign to the function. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # -- Define Mixin --
  class PutFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the function.
    member function_id : ::String, "FunctionId", required: true

    # **Required.**
    # The type of the function.
    member function_type : (AWS::MediaTailor::FunctionType | ::String), "FunctionType", converter: AWS::MediaTailor::Converters::FunctionType, required: true

    # A description of the function.
    member description : ::String, "Description"

    # The configuration for an `HTTP_REQUEST` function.
    member http_request_configuration : AWS::MediaTailor::HttpRequestConfiguration, "HttpRequestConfiguration"

    # The configuration for an `AWS_SERVICE_REQUEST` function. Specifies the
    # target service, target Region, and request parameters.
    member aws_service_request_configuration : AWS::MediaTailor::AwsServiceRequestConfiguration, "AwsServiceRequestConfiguration"

    # The configuration for a `CUSTOM_OUTPUT` function.
    member custom_output_configuration : AWS::MediaTailor::CustomOutputConfiguration, "CustomOutputConfiguration"

    # The configuration for a `CONCURRENT_EXECUTOR` function.
    member concurrent_executor_configuration : AWS::MediaTailor::ConcurrentExecutorConfiguration, "ConcurrentExecutorConfiguration"

    # The configuration for a `SEQUENTIAL_EXECUTOR` function.
    member sequential_executor_configuration : AWS::MediaTailor::SequentialExecutorConfiguration, "SequentialExecutorConfiguration"

    # The configuration for a `VAST_REQUEST` function.
    member vast_request_configuration : AWS::MediaTailor::VastRequestConfiguration, "VastRequestConfiguration"

    # The configuration for an `HLS_TAG_PROCESSOR` function.
    member hls_tag_processor_configuration : AWS::MediaTailor::HlsTagProcessorConfiguration, "HlsTagProcessorConfiguration"

    # Returns the saved DASH node processor settings after MediaTailor
    # creates or updates the function.
    member dash_node_processor_configuration : AWS::MediaTailor::DashNodeProcessorConfiguration, "DashNodeProcessorConfiguration"

    # The tags assigned to the function. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the function.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class PutPlaybackConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the playback configuration.
    member name : ::String, "Name", required: true

    # The URL for the ad decision server (ADS). This includes the
    # specification of static parameters and placeholders for dynamic
    # parameters. AWS Elemental MediaTailor substitutes player-specific and
    # session-specific parameters as needed when calling the ADS.
    # Alternately, for testing you can provide a static VAST URL. The
    # maximum length is 25,000 characters.
    member ad_decision_server_url : ::String, "AdDecisionServerUrl"

    # The configuration for avail suppression, also known as ad suppression.
    # For more information about ad suppression, see [Ad
    # Suppression](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member avail_suppression : AWS::MediaTailor::AvailSuppression, "AvailSuppression"

    # The configuration for bumpers. Bumpers are short audio or video clips
    # that play at the start or before the end of an ad break. To learn more
    # about bumpers, see
    # [Bumpers](https://docs.aws.amazon.com/mediatailor/latest/ug/bumpers.html).
    member bumper : AWS::MediaTailor::Bumper, "Bumper"

    # The configuration for using a content delivery network (CDN), like
    # Amazon CloudFront, for content and ad segment management.
    member cdn_configuration : AWS::MediaTailor::CdnConfiguration, "CdnConfiguration"

    # The player parameters and aliases used as dynamic variables during
    # session initialization. For more information, see [Domain
    # Variables](https://docs.aws.amazon.com/mediatailor/latest/ug/variables-domains.html).
    member configuration_aliases : ::Hash(::String, ::Hash(::String, ::String)), "ConfigurationAliases"

    # The configuration for DASH content.
    member dash_configuration : AWS::MediaTailor::DashConfigurationForPut, "DashConfiguration"

    # The setting that controls whether players can use stitched or guided
    # ad insertion. The default, `STITCHED_ONLY`, forces all player sessions
    # to use stitched (server-side) ad insertion. Choosing `PLAYER_SELECT`
    # allows players to select either stitched or guided ad insertion at
    # session-initialization time. The default for players that do not
    # specify an insertion mode is stitched.
    member insertion_mode : (AWS::MediaTailor::InsertionMode | ::String), "InsertionMode", converter: AWS::MediaTailor::Converters::InsertionMode

    # The configuration for pre-roll ad insertion.
    member live_pre_roll_configuration : AWS::MediaTailor::LivePreRollConfiguration, "LivePreRollConfiguration"

    # The configuration for manifest processing rules. Manifest processing
    # rules enable customization of the personalized manifests created by
    # MediaTailor.
    member manifest_processing_rules : AWS::MediaTailor::ManifestProcessingRules, "ManifestProcessingRules"

    # Defines the maximum duration of underfilled ad time (in seconds)
    # allowed in an ad break. If the duration of underfilled ad time exceeds
    # the personalization threshold, then the personalization of the ad
    # break is abandoned and the underlying content is shown. This feature
    # applies to *ad replacement* in live and VOD streams, rather than ad
    # insertion, because it relies on an underlying content stream. For more
    # information about ad break behavior, including ad replacement and
    # insertion, see [Ad Behavior in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member personalization_threshold_seconds : ::Int32, "PersonalizationThresholdSeconds"

    # The URL for a high-quality video asset to transcode and use to fill in
    # time that's not used by ads. AWS Elemental MediaTailor shows the slate
    # to fill in gaps in media content. Configuring the slate is optional
    # for non-VPAID configurations. For VPAID, the slate is required because
    # MediaTailor provides it in the slots that are designated for dynamic
    # ad content. The slate must be a high-quality asset that contains both
    # audio and video.
    member slate_ad_url : ::String, "SlateAdUrl"

    # The tags to assign to the playback configuration. Tags are key-value
    # pairs that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The name that is used to associate this playback configuration with a
    # custom transcode profile. This overrides the dynamic transcoding
    # defaults of MediaTailor. Use this only if you have already set up
    # custom profiles with the help of AWS Support.
    member transcode_profile_name : ::String, "TranscodeProfileName"

    # The URL prefix for the parent manifest for the stream, minus the asset
    # ID. The maximum length is 512 characters.
    member video_content_source_url : ::String, "VideoContentSourceUrl"

    # The setting that indicates what conditioning MediaTailor will perform
    # on ads that the ad decision server (ADS) returns, and what priority
    # MediaTailor uses when inserting ads.
    member ad_conditioning_configuration : AWS::MediaTailor::AdConditioningConfiguration, "AdConditioningConfiguration"

    # The configuration for customizing HTTP requests to the ad decision
    # server (ADS). This includes settings for request method, headers, body
    # content, and compression options.
    member ad_decision_server_configuration : AWS::MediaTailor::AdDecisionServerConfiguration, "AdDecisionServerConfiguration"

    # Configuration for Yield Optimization, which fills unsold ad inventory
    # in ad breaks with programmatic ads from Amazon Publisher Services
    # (APS).
    member yield_optimization_configuration : AWS::MediaTailor::YieldOptimizationConfiguration, "YieldOptimizationConfiguration"

    # A map of lifecycle hook event names to function identifiers. The
    # function mapping specifies which function MediaTailor executes at each
    # lifecycle hook during ad insertion. Valid keys are
    # `PRE_SESSION_INITIALIZATION`, `POST_ORIGIN_RESPONSE`,
    # `PRE_ADS_REQUEST`, `POST_ADS_RESPONSE`, and `PRE_MANIFEST_INSERTION`.
    # For more information, see [Functions lifecycle
    # hooks](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-hooks.html)
    # in the *MediaTailor User Guide*.
    member function_mapping : ::Hash((AWS::MediaTailor::EventName | ::String), ::String), "FunctionMapping", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MediaTailor::EventName, AWS::JSON::IdentityConverter(::String))

    # The timeout settings for ad decision server interactions. These
    # settings control how long MediaTailor waits for ADS responses and the
    # total time budget for ad personalization across live, VOD, and
    # prefetch workflows.
    member ads_personalization_timeouts : AWS::MediaTailor::AdsPersonalizationTimeouts, "AdsPersonalizationTimeouts"

    # The concurrency settings for ad decision server interactions. These
    # settings control how many simultaneous ADS requests MediaTailor makes
    # per manifest request.
    member ads_personalization_concurrency : AWS::MediaTailor::AdsPersonalizationConcurrency, "AdsPersonalizationConcurrency"

    # The beaconing configuration for this playback configuration, which
    # controls whether MediaTailor includes beacons of its own in the ad
    # tracking response. If you omit this setting, MediaTailor uses
    # `INSIGHTS`.
    member beaconing_configuration : AWS::MediaTailor::BeaconingConfiguration, "BeaconingConfiguration"

    define_shape_methods
  end

  class PutPlaybackConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL for the ad decision server (ADS). This includes the
    # specification of static parameters and placeholders for dynamic
    # parameters. AWS Elemental MediaTailor substitutes player-specific and
    # session-specific parameters as needed when calling the ADS.
    # Alternately, for testing you can provide a static VAST URL. The
    # maximum length is 25,000 characters.
    member ad_decision_server_url : ::String, "AdDecisionServerUrl"

    # The configuration for avail suppression, also known as ad suppression.
    # For more information about ad suppression, see [Ad
    # Suppression](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member avail_suppression : AWS::MediaTailor::AvailSuppression, "AvailSuppression"

    # The configuration for bumpers. Bumpers are short audio or video clips
    # that play at the start or before the end of an ad break. To learn more
    # about bumpers, see
    # [Bumpers](https://docs.aws.amazon.com/mediatailor/latest/ug/bumpers.html).
    member bumper : AWS::MediaTailor::Bumper, "Bumper"

    # The configuration for using a content delivery network (CDN), like
    # Amazon CloudFront, for content and ad segment management.
    member cdn_configuration : AWS::MediaTailor::CdnConfiguration, "CdnConfiguration"

    # The player parameters and aliases used as dynamic variables during
    # session initialization. For more information, see [Domain
    # Variables](https://docs.aws.amazon.com/mediatailor/latest/ug/variables-domains.html).
    member configuration_aliases : ::Hash(::String, ::Hash(::String, ::String)), "ConfigurationAliases"

    # The configuration for DASH content.
    member dash_configuration : AWS::MediaTailor::DashConfiguration, "DashConfiguration"

    # The configuration for HLS content.
    member hls_configuration : AWS::MediaTailor::HlsConfiguration, "HlsConfiguration"

    # The setting that controls whether players can use stitched or guided
    # ad insertion. The default, `STITCHED_ONLY`, forces all player sessions
    # to use stitched (server-side) ad insertion. Choosing `PLAYER_SELECT`
    # allows players to select either stitched or guided ad insertion at
    # session-initialization time. The default for players that do not
    # specify an insertion mode is stitched.
    member insertion_mode : (AWS::MediaTailor::InsertionMode | ::String), "InsertionMode", default: AWS::MediaTailor::InsertionMode::StitchedOnly, converter: AWS::MediaTailor::Converters::InsertionMode

    # The configuration for pre-roll ad insertion.
    member live_pre_roll_configuration : AWS::MediaTailor::LivePreRollConfiguration, "LivePreRollConfiguration"

    # The configuration that defines where AWS Elemental MediaTailor sends
    # logs for the playback configuration.
    member log_configuration : AWS::MediaTailor::LogConfiguration, "LogConfiguration"

    # The configuration for manifest processing rules. Manifest processing
    # rules enable customization of the personalized manifests created by
    # MediaTailor.
    member manifest_processing_rules : AWS::MediaTailor::ManifestProcessingRules, "ManifestProcessingRules"

    # The identifier for the playback configuration.
    member name : ::String, "Name"

    # Defines the maximum duration of underfilled ad time (in seconds)
    # allowed in an ad break. If the duration of underfilled ad time exceeds
    # the personalization threshold, then the personalization of the ad
    # break is abandoned and the underlying content is shown. This feature
    # applies to *ad replacement* in live and VOD streams, rather than ad
    # insertion, because it relies on an underlying content stream. For more
    # information about ad break behavior, including ad replacement and
    # insertion, see [Ad Behavior in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/ad-behavior.html).
    member personalization_threshold_seconds : ::Int32, "PersonalizationThresholdSeconds"

    # The Amazon Resource Name (ARN) associated with the playback
    # configuration.
    member playback_configuration_arn : ::String, "PlaybackConfigurationArn"

    # The playback endpoint prefix associated with the playback
    # configuration.
    member playback_endpoint_prefix : ::String, "PlaybackEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) playback endpoint prefix associated
    # with the playback configuration.
    member dual_stack_playback_endpoint_prefix : ::String, "DualStackPlaybackEndpointPrefix"

    # The session initialization endpoint prefix associated with the
    # playback configuration.
    member session_initialization_endpoint_prefix : ::String, "SessionInitializationEndpointPrefix"

    # The dual-stack (IPv4 and IPv6) session initialization endpoint prefix
    # associated with the playback configuration.
    member dual_stack_session_initialization_endpoint_prefix : ::String, "DualStackSessionInitializationEndpointPrefix"

    # The URL for a high-quality video asset to transcode and use to fill in
    # time that's not used by ads. AWS Elemental MediaTailor shows the slate
    # to fill in gaps in media content. Configuring the slate is optional
    # for non-VPAID configurations. For VPAID, the slate is required because
    # MediaTailor provides it in the slots that are designated for dynamic
    # ad content. The slate must be a high-quality asset that contains both
    # audio and video.
    member slate_ad_url : ::String, "SlateAdUrl"

    # The tags to assign to the playback configuration. Tags are key-value
    # pairs that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The name that is used to associate this playback configuration with a
    # custom transcode profile. This overrides the dynamic transcoding
    # defaults of MediaTailor. Use this only if you have already set up
    # custom profiles with the help of AWS Support.
    member transcode_profile_name : ::String, "TranscodeProfileName"

    # The URL prefix for the parent manifest for the stream, minus the asset
    # ID. The maximum length is 512 characters.
    member video_content_source_url : ::String, "VideoContentSourceUrl"

    # The setting that indicates what conditioning MediaTailor will perform
    # on ads that the ad decision server (ADS) returns, and what priority
    # MediaTailor uses when inserting ads.
    member ad_conditioning_configuration : AWS::MediaTailor::AdConditioningConfiguration, "AdConditioningConfiguration"

    # The configuration for customizing HTTP requests to the ad decision
    # server (ADS). This includes settings for request method, headers, body
    # content, and compression options.
    member ad_decision_server_configuration : AWS::MediaTailor::AdDecisionServerConfiguration, "AdDecisionServerConfiguration"

    # Configuration for Yield Optimization, which fills unsold ad inventory
    # in ad breaks with programmatic ads from Amazon Publisher Services
    # (APS).
    member yield_optimization_configuration : AWS::MediaTailor::YieldOptimizationConfiguration, "YieldOptimizationConfiguration"

    # A map of lifecycle hook event names to function identifiers. The
    # function mapping specifies which function MediaTailor executes at each
    # lifecycle hook during ad insertion. Valid keys are
    # `PRE_SESSION_INITIALIZATION`, `POST_ORIGIN_RESPONSE`,
    # `PRE_ADS_REQUEST`, `POST_ADS_RESPONSE`, and `PRE_MANIFEST_INSERTION`.
    # For more information, see [Functions lifecycle
    # hooks](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-hooks.html)
    # in the *MediaTailor User Guide*.
    member function_mapping : ::Hash((AWS::MediaTailor::EventName | ::String), ::String), "FunctionMapping", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::MediaTailor::EventName, AWS::JSON::IdentityConverter(::String))

    # The timeout settings for ad decision server interactions. These
    # settings control how long MediaTailor waits for ADS responses and the
    # total time budget for ad personalization across live, VOD, and
    # prefetch workflows.
    member ads_personalization_timeouts : AWS::MediaTailor::AdsPersonalizationTimeouts, "AdsPersonalizationTimeouts"

    # The concurrency settings for ad decision server interactions. These
    # settings control how many simultaneous ADS requests MediaTailor makes
    # per manifest request.
    member ads_personalization_concurrency : AWS::MediaTailor::AdsPersonalizationConcurrency, "AdsPersonalizationConcurrency"

    # The beaconing configuration for this playback configuration, which
    # controls whether MediaTailor includes beacons of its own in the ad
    # tracking response.
    member beaconing_configuration : AWS::MediaTailor::BeaconingConfiguration, "BeaconingConfiguration"

    define_shape_methods
  end

  # The settings that determine how and when MediaTailor places prefetched
  # ads into upcoming ad breaks for recurring prefetch scedules.
  class RecurringConsumption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of seconds that an ad is available for insertion after it
    # was prefetched.
    member retrieved_ad_expiration_seconds : ::Int32, "RetrievedAdExpirationSeconds"

    # The configuration for the dynamic variables that determine which ad
    # breaks that MediaTailor inserts prefetched ads in.
    member avail_matching_criteria : ::Array(AWS::MediaTailor::AvailMatchingCriteria), "AvailMatchingCriteria"

    define_shape_methods
  end

  # The configuration that defines how MediaTailor performs recurring
  # prefetch.
  class RecurringPrefetchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The end time for the window that MediaTailor prefetches and inserts
    # ads in a live event.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The settings that determine how and when MediaTailor places prefetched
    # ads into upcoming ad breaks for recurring prefetch scedules.
    member recurring_consumption : AWS::MediaTailor::RecurringConsumption, "RecurringConsumption", required: true

    # **Required.**
    # The configuration for prefetch ad retrieval from the ADS.
    member recurring_retrieval : AWS::MediaTailor::RecurringRetrieval, "RecurringRetrieval", required: true

    # The start time for the window that MediaTailor prefetches and inserts
    # ads in a live event.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # With recurring prefetch, MediaTailor automatically prefetches ads for
  # every avail that occurs during the retrieval window. The following
  # configurations describe the MediaTailor behavior when prefetching ads
  # for a live event.
  class RecurringRetrieval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The dynamic variables to use for substitution during prefetch requests
    # to the ADS.
    member dynamic_variables : ::Hash(::String, ::String), "DynamicVariables"

    # The number of seconds that MediaTailor waits after an ad avail before
    # prefetching ads for the next avail. If not set, the default is 0 (no
    # delay).
    member delay_after_avail_end_seconds : ::Int32, "DelayAfterAvailEndSeconds"

    # Indicates the type of traffic shaping used to limit the number of
    # requests to the ADS at one time.
    member traffic_shaping_type : (AWS::MediaTailor::TrafficShapingType | ::String), "TrafficShapingType", converter: AWS::MediaTailor::Converters::TrafficShapingType

    # The configuration that tells Elemental MediaTailor how many seconds to
    # spread out requests to the ad decision server (ADS). Instead of
    # sending ADS requests for all sessions at the same time, MediaTailor
    # spreads the requests across the amount of time specified in the
    # retrieval window.
    member traffic_shaping_retrieval_window : AWS::MediaTailor::TrafficShapingRetrievalWindow, "TrafficShapingRetrievalWindow"

    # The configuration for TPS-based traffic shaping. This approach limits
    # requests to the ad decision server (ADS) based on transactions per
    # second and concurrent users.
    member traffic_shaping_tps_configuration : AWS::MediaTailor::TrafficShapingTpsConfiguration, "TrafficShapingTpsConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::RelativePosition, RelativePosition,
    {BeforeProgram, "BEFORE_PROGRAM", ""},
    {AfterProgram, "AFTER_PROGRAM", ""},
  )

  # The output configuration for this channel.
  class RequestOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the manifest for the channel. The name appears in the
    # `PlaybackUrl`.
    member manifest_name : ::String, "ManifestName", required: true

    # **Required.**
    # A string used to match which `HttpPackageConfiguration` is used for
    # each `VodSource`.
    member source_group : ::String, "SourceGroup", required: true

    # DASH manifest configuration parameters.
    member dash_playlist_settings : AWS::MediaTailor::DashPlaylistSettings, "DashPlaylistSettings"

    # HLS playlist configuration parameters.
    member hls_playlist_settings : AWS::MediaTailor::HlsPlaylistSettings, "HlsPlaylistSettings"

    define_shape_methods
  end

  # The output item response.
  class ResponseOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the manifest for the channel that will appear in the
    # channel output's playback URL.
    member manifest_name : ::String, "ManifestName", required: true

    # **Required.**
    # The URL that your player uses for playback.
    member playback_url : ::String, "PlaybackUrl", required: true

    # **Required.**
    # A string used to associate a package configuration source group with a
    # channel output.
    member source_group : ::String, "SourceGroup", required: true

    # DASH manifest configuration settings.
    member dash_playlist_settings : AWS::MediaTailor::DashPlaylistSettings, "DashPlaylistSettings"

    # HLS manifest configuration settings.
    member hls_playlist_settings : AWS::MediaTailor::HlsPlaylistSettings, "HlsPlaylistSettings"

    # The dual-stack (IPv4 and IPv6) URL that your player uses for playback.
    member dual_stack_playback_url : ::String, "DualStackPlaybackUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::RuntimeType, RuntimeType,
    {Jsonata, "JSONATA", ""},
  )

  # The schedule's ad break properties.
  class ScheduleAdBreak
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate duration of the ad break, in seconds.
    member approximate_duration_seconds : ::Int64, "ApproximateDurationSeconds"

    # The approximate time that the ad will start playing.
    member approximate_start_time : ::Time, "ApproximateStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the source location containing the VOD source used for the
    # ad break.
    member source_location_name : ::String, "SourceLocationName"

    # The name of the VOD source used for the ad break.
    member vod_source_name : ::String, "VodSourceName"

    define_shape_methods
  end

  # Schedule configuration parameters. A channel must be stopped before
  # changes can be made to the schedule.
  class ScheduleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Program transition configurations.
    member transition : AWS::MediaTailor::Transition, "Transition", required: true

    # Program clip range configuration.
    member clip_range : AWS::MediaTailor::ClipRange, "ClipRange"

    define_shape_methods
  end

  # The properties for a schedule.
  class ScheduleEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the program.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the channel that uses this schedule.
    member channel_name : ::String, "ChannelName", required: true

    # **Required.**
    # The name of the program.
    member program_name : ::String, "ProgramName", required: true

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", required: true

    # The approximate duration of this program, in seconds.
    member approximate_duration_seconds : ::Int64, "ApproximateDurationSeconds"

    # The approximate time that the program will start playing.
    member approximate_start_time : ::Time, "ApproximateStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the live source used for the program.
    member live_source_name : ::String, "LiveSourceName"

    # The schedule's ad break properties.
    member schedule_ad_breaks : ::Array(AWS::MediaTailor::ScheduleAdBreak), "ScheduleAdBreaks"

    # The type of schedule entry.
    member schedule_entry_type : (AWS::MediaTailor::ScheduleEntryType | ::String), "ScheduleEntryType", converter: AWS::MediaTailor::Converters::ScheduleEntryType

    # The name of the VOD source.
    member vod_source_name : ::String, "VodSourceName"

    # The list of audiences defined in ScheduleEntry.
    member audiences : ::Array(::String), "Audiences"

    # The SCTE-35 marker configuration for the program in this schedule
    # entry, if configured.
    member scte35_markers : AWS::MediaTailor::Scte35Markers, "Scte35Markers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::ScheduleEntryType, ScheduleEntryType,
    {Program, "PROGRAM", ""},
    {FillerSlate, "FILLER_SLATE", ""},
    {AlternateMedia, "ALTERNATE_MEDIA", ""},
  )

  # Container for SCTE-35 marker configuration on a program or alternate
  # media item. Markers are emitted only when `ProgramStartEndMarkers` is
  # specified.
  class Scte35Markers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration for program start and end boundary markers. When
    # specified, Channel Assembly emits SCTE-35 segmentation descriptors
    # with a `segmentation_type_id` of `0x10` (program start) and `0x11`
    # (program end) at the content boundaries.
    member program_start_end_markers : AWS::MediaTailor::ProgramStartEndMarkers, "ProgramStartEndMarkers"

    define_shape_methods
  end

  # AWS Secrets Manager access token configuration parameters. For
  # information about Secrets Manager access token authentication, see
  # [Working with AWS Secrets Manager access token
  # authentication](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-access-configuration-access-token.html).
  class SecretsManagerAccessTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the HTTP header used to supply the access token in
    # requests to the source location.
    member header_name : ::String, "HeaderName"

    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret that
    # contains the access token.
    member secret_arn : ::String, "SecretArn"

    # The AWS Secrets Manager
    # [SecretString](https://docs.aws.amazon.com/secretsmanager/latest/apireference/API_CreateSecret.html#SecretsManager-CreateSecret-request-SecretString.html)
    # key associated with the access token. MediaTailor uses the key to look
    # up SecretString key and value pair containing the access token.
    member secret_string_key : ::String, "SecretStringKey"

    define_shape_methods
  end

  # The segment delivery configuration settings.
  class SegmentDeliveryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The base URL of the host or path of the segment delivery server that
    # you're using to serve segments. This is typically a content delivery
    # network (CDN). The URL can be absolute or relative. To use an absolute
    # URL include the protocol, such as `https://example.com/some/path`. To
    # use a relative URL specify the relative path, such as `/some/path*`.
    member base_url : ::String, "BaseUrl"

    # A unique identifier used to distinguish between multiple segment
    # delivery configurations in a source location.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The `segmentation_descriptor` message can contain advanced metadata
  # fields, like content identifiers, to convey a wide range of information
  # about the ad break. MediaTailor writes the ad metadata in the egress
  # manifest as part of the `EXT-X-DATERANGE` or `EventStream` ad marker's
  # SCTE-35 data.
  #
  # `segmentation_descriptor` messages must be sent with the `time_signal`
  # message type.
  #
  # See the `segmentation_descriptor()` table of the 2022 SCTE-35
  # specification for more information.
  class SegmentationDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Event Identifier to assign to the
    # `segmentation_descriptor.segmentation_event_id` message, as defined in
    # section 10.3.3.1 of the 2022 SCTE-35 specification. The default value
    # is 1.
    member segmentation_event_id : ::Int32, "SegmentationEventId"

    # The Upid Type to assign to the
    # `segmentation_descriptor.segmentation_upid_type` message, as defined
    # in section 10.3.3.1 of the 2022 SCTE-35 specification. Values must be
    # between 0 and 256, inclusive. The default value is 14.
    member segmentation_upid_type : ::Int32, "SegmentationUpidType"

    # The Upid to assign to the `segmentation_descriptor.segmentation_upid`
    # message, as defined in section 10.3.3.1 of the 2022 SCTE-35
    # specification. The value must be a hexadecimal string containing only
    # the characters 0 though 9 and A through F. The default value is "" (an
    # empty string).
    member segmentation_upid : ::String, "SegmentationUpid"

    # The Type Identifier to assign to the
    # `segmentation_descriptor.segmentation_type_id` message, as defined in
    # section 10.3.3.1 of the 2022 SCTE-35 specification. Values must be
    # between 0 and 256, inclusive. The default value is 48.
    member segmentation_type_id : ::Int32, "SegmentationTypeId"

    # The segment number to assign to the
    # `segmentation_descriptor.segment_num` message, as defined in section
    # 10.3.3.1 of the 2022 SCTE-35 specification Values must be between 0
    # and 256, inclusive. The default value is 0.
    member segment_num : ::Int32, "SegmentNum"

    # The number of segments expected, which is assigned to the
    # `segmentation_descriptor.segments_expectedS` message, as defined in
    # section 10.3.3.1 of the 2022 SCTE-35 specification Values must be
    # between 0 and 256, inclusive. The default value is 0.
    member segments_expected : ::Int32, "SegmentsExpected"

    # The sub-segment number to assign to the
    # `segmentation_descriptor.sub_segment_num` message, as defined in
    # section 10.3.3.1 of the 2022 SCTE-35 specification. Values must be
    # between 0 and 256, inclusive. The defualt value is null.
    member sub_segment_num : ::Int32, "SubSegmentNum"

    # The number of sub-segments expected, which is assigned to the
    # `segmentation_descriptor.sub_segments_expected` message, as defined in
    # section 10.3.3.1 of the 2022 SCTE-35 specification. Values must be
    # between 0 and 256, inclusive. The default value is null.
    member sub_segments_expected : ::Int32, "SubSegmentsExpected"

    define_shape_methods
  end

  # The configuration for a `SEQUENTIAL_EXECUTOR` function. A
  # `SEQUENTIAL_EXECUTOR` runs a sequence of child functions in order,
  # passing data between steps through temporary data. For more information,
  # see
  # [SEQUENTIAL_EXECUTOR](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types-sequential-executor.html)
  # in the *MediaTailor User Guide*.
  class SequentialExecutorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. Set this to `JSONata`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # **Required.**
    # An ordered list of 1 to 10 steps. Each step specifies a child function
    # to execute and an optional run condition expression that controls
    # whether the step runs. MediaTailor executes steps in order, passing
    # data between steps through temporary data.
    member function_list : ::Array(AWS::MediaTailor::FunctionRef), "FunctionList", required: true

    # **Required.**
    # The maximum time, in milliseconds, for the entire sequence to
    # complete. This timeout covers all steps, including any HTTP calls made
    # by child functions. If the sequence exceeds this timeout, MediaTailor
    # discards all output from the sequence and proceeds with default
    # behavior.
    member timeout_milliseconds : ::Int32, "TimeoutMilliseconds", required: true

    # An optional map of output bindings that controls which bindings the
    # sequence commits to the session state after all steps complete. If
    # omitted, MediaTailor commits all accumulated output bindings from all
    # child steps.
    member output : ::Hash(::String, ::String), "Output"

    define_shape_methods
  end

  # Slate VOD source configuration.
  class SlateSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the source location where the slate VOD source is stored.
    member source_location_name : ::String, "SourceLocationName"

    # The slate VOD source name. The VOD source must already exist in a
    # source location before it can be used for slate.
    member vod_source_name : ::String, "VodSourceName"

    define_shape_methods
  end

  # A source location is a container for sources. For more information about
  # source locations, see [Working with source
  # locations](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-source-locations.html)
  # in the *MediaTailor User Guide*.
  class SourceLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the SourceLocation.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The HTTP configuration for the source location.
    member http_configuration : AWS::MediaTailor::HttpConfiguration, "HttpConfiguration", required: true

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", required: true

    # The access configuration for the source location.
    member access_configuration : AWS::MediaTailor::AccessConfiguration, "AccessConfiguration"

    # The timestamp that indicates when the source location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The default segment delivery configuration.
    member default_segment_delivery_configuration : AWS::MediaTailor::DefaultSegmentDeliveryConfiguration, "DefaultSegmentDeliveryConfiguration"

    # The timestamp that indicates when the source location was last
    # modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The segment delivery configurations for the source location.
    member segment_delivery_configurations : ::Array(AWS::MediaTailor::SegmentDeliveryConfiguration), "SegmentDeliveryConfigurations"

    # The tags assigned to the source location. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Splice insert message configuration.
  class SpliceInsertMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This is written to `splice_insert.avail_num`, as defined in section
    # 9.7.3.1 of the SCTE-35 specification. The default value is `0`. Values
    # must be between `0` and `256`, inclusive.
    member avail_num : ::Int32, "AvailNum"

    # This is written to `splice_insert.avails_expected`, as defined in
    # section 9.7.3.1 of the SCTE-35 specification. The default value is
    # `0`. Values must be between `0` and `256`, inclusive.
    member avails_expected : ::Int32, "AvailsExpected"

    # This is written to `splice_insert.splice_event_id`, as defined in
    # section 9.7.3.1 of the SCTE-35 specification. The default value is
    # `1`.
    member splice_event_id : ::Int32, "SpliceEventId"

    # This is written to `splice_insert.unique_program_id`, as defined in
    # section 9.7.3.1 of the SCTE-35 specification. The default value is
    # `0`. Values must be between `0` and `256`, inclusive.
    member unique_program_id : ::Int32, "UniqueProgramId"

    define_shape_methods
  end

  class StartChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class StartChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    define_shape_methods
  end

  class StopChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::StreamingMediaFileConditioning, StreamingMediaFileConditioning,
    {Transcode, "TRANSCODE", ""},
    {None, "NONE", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to assign to the resource. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::Tier, Tier,
    {Basic, "BASIC", ""},
    {Standard, "STANDARD", ""},
  )

  # The configuration for time-shifted viewing.
  class TimeShiftConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum time delay for time-shifted viewing. The minimum allowed
    # maximum time delay is 0 seconds, and the maximum allowed maximum time
    # delay is 21600 seconds (6 hours).
    member max_time_delay_seconds : ::Int32, "MaxTimeDelaySeconds", required: true

    define_shape_methods
  end

  # The SCTE-35 `time_signal` message can be sent with one or more
  # `segmentation_descriptor` messages. A `time_signal` message can be sent
  # only if a single `segmentation_descriptor` message is sent.
  #
  # The `time_signal` message contains only the `splice_time` field which is
  # constructed using a given presentation timestamp. When sending a
  # `time_signal` message, the `splice_command_type` field in the
  # `splice_info_section` message is set to 6 (0x06).
  #
  # See the `time_signal()` table of the 2022 SCTE-35 specification for more
  # information.
  class TimeSignalMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configurations for the SCTE-35 `segmentation_descriptor`
    # message(s) sent with the `time_signal` message.
    member segmentation_descriptors : ::Array(AWS::MediaTailor::SegmentationDescriptor), "SegmentationDescriptors"

    define_shape_methods
  end

  # The configuration that tells Elemental MediaTailor how many seconds to
  # spread out requests to the ad decision server (ADS). Instead of sending
  # ADS requests for all sessions at the same time, MediaTailor spreads the
  # requests across the amount of time specified in the retrieval window.
  class TrafficShapingRetrievalWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time, in seconds, that MediaTailor spreads prefetch
    # requests to the ADS.
    member retrieval_window_duration_seconds : ::Int32, "RetrievalWindowDurationSeconds"

    define_shape_methods
  end

  # The configuration for TPS-based traffic shaping. This approach limits
  # requests to the ad decision server (ADS) based on transactions per
  # second and concurrent users.
  class TrafficShapingTpsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of transactions per second (TPS) that your ad
    # decision server (ADS) can handle. MediaTailor uses this value along
    # with concurrent users and headroom multiplier to calculate optimal
    # traffic distribution and prevent ADS overload.
    member peak_tps : ::Int32, "PeakTps"

    # The expected peak number of concurrent viewers for your content.
    # MediaTailor uses this value along with peak TPS to determine how to
    # distribute prefetch requests across the available capacity without
    # exceeding your ADS limits.
    member peak_concurrent_users : ::Int32, "PeakConcurrentUsers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::TrafficShapingType, TrafficShapingType,
    {RetrievalWindow, "RETRIEVAL_WINDOW", ""},
    {Tps, "TPS", ""},
  )

  # Program transition configuration.
  class Transition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The position where this program will be inserted relative to the
    # `RelativePosition`.
    member relative_position : (AWS::MediaTailor::RelativePosition | ::String), "RelativePosition", converter: AWS::MediaTailor::Converters::RelativePosition, required: true

    # **Required.**
    # Defines when the program plays in the schedule. You can set the value
    # to `ABSOLUTE` or `RELATIVE`.
    #
    # `ABSOLUTE` - The program plays at a specific wall clock time. This
    # setting can only be used for channels using the `LINEAR`
    # `PlaybackMode`.
    #
    # Note the following considerations when using `ABSOLUTE` transitions:
    #
    # If the preceding program in the schedule has a duration that extends
    # past the wall clock time, MediaTailor truncates the preceding program
    # on a common segment boundary.
    #
    # If there are gaps in playback, MediaTailor plays the `FillerSlate` you
    # configured for your linear channel.
    #
    # `RELATIVE` - The program is inserted into the schedule either before
    # or after a program that you specify via `RelativePosition`.
    member type_ : ::String, "Type", required: true

    # The duration of the live program in seconds.
    member duration_millis : ::Int64, "DurationMillis"

    # The name of the program that this program will be inserted next to, as
    # defined by `RelativePosition`.
    member relative_program : ::String, "RelativeProgram"

    # The date and time that the program is scheduled to start, in epoch
    # milliseconds.
    member scheduled_start_time_millis : ::Int64, "ScheduledStartTimeMillis"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaTailor::Type, Type,
    {Dash, "DASH", ""},
    {Hls, "HLS", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to untag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys associated with the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The channel's output properties.
    member outputs : ::Array(AWS::MediaTailor::RequestOutputItem), "Outputs", required: true

    # The slate used to fill gaps between programs in the schedule. You must
    # configure filler slate if your channel uses the `LINEAR`
    # `PlaybackMode`. MediaTailor doesn't support filler slate for channels
    # using the `LOOP` `PlaybackMode`.
    member filler_slate : AWS::MediaTailor::SlateSource, "FillerSlate"

    # The time-shifted viewing configuration you want to associate to the
    # channel.
    member time_shift_configuration : AWS::MediaTailor::TimeShiftConfiguration, "TimeShiftConfiguration"

    # The list of audiences defined in channel.
    member audiences : ::Array(::String), "Audiences"

    define_shape_methods
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with the channel.
    member arn : ::String, "Arn"

    # The name of the channel.
    member channel_name : ::String, "ChannelName"

    # Returns the state whether the channel is running or not.
    member channel_state : (AWS::MediaTailor::ChannelState | ::String), "ChannelState", converter: AWS::MediaTailor::Converters::ChannelState

    # The timestamp of when the channel was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The slate used to fill gaps between programs in the schedule. You must
    # configure filler slate if your channel uses the `LINEAR`
    # `PlaybackMode`. MediaTailor doesn't support filler slate for channels
    # using the `LOOP` `PlaybackMode`.
    member filler_slate : AWS::MediaTailor::SlateSource, "FillerSlate"

    # The timestamp that indicates when the channel was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The channel's output properties.
    member outputs : ::Array(AWS::MediaTailor::ResponseOutputItem), "Outputs"

    # The type of playback mode for this channel.
    #
    # `LINEAR` - Programs play back-to-back only once.
    #
    # `LOOP` - Programs play back-to-back in an endless loop. When the last
    # program in the schedule plays, playback loops back to the first
    # program in the schedule.
    member playback_mode : ::String, "PlaybackMode"

    # The tags to assign to the channel. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The tier associated with this Channel.
    member tier : ::String, "Tier"

    # The time-shifted viewing configuration for the channel.
    member time_shift_configuration : AWS::MediaTailor::TimeShiftConfiguration, "TimeShiftConfiguration"

    # The list of audiences defined in channel.
    member audiences : ::Array(::String), "Audiences"

    define_shape_methods
  end

  class UpdateLiveSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of HTTP package configurations for the live source on this
    # account.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations", required: true

    # **Required.**
    # The name of the live source.
    member live_source_name : ::String, "LiveSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "LiveSourceName"}

    # **Required.**
    # The name of the source location associated with this Live Source.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    define_shape_methods
  end

  class UpdateLiveSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with this live source.
    member arn : ::String, "Arn"

    # The timestamp that indicates when the live source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of HTTP package configurations for the live source on this
    # account.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations"

    # The timestamp that indicates when the live source was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the live source.
    member live_source_name : ::String, "LiveSourceName"

    # The name of the source location associated with the live source.
    member source_location_name : ::String, "SourceLocationName"

    # The tags to assign to the live source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the channel for this Program.
    member channel_name : ::String, "ChannelName", ignore_serialize: true, required: true, http: {location: :label, wire: "ChannelName"}

    # **Required.**
    # The name of the Program.
    member program_name : ::String, "ProgramName", ignore_serialize: true, required: true, http: {location: :label, wire: "ProgramName"}

    # **Required.**
    # The schedule configuration settings.
    member schedule_configuration : AWS::MediaTailor::UpdateProgramScheduleConfiguration, "ScheduleConfiguration", required: true

    # The ad break configuration settings.
    member ad_breaks : ::Array(AWS::MediaTailor::AdBreak), "AdBreaks"

    # The list of AudienceMedia defined in program.
    member audience_media : ::Array(AWS::MediaTailor::AudienceMedia), "AudienceMedia"

    # The SCTE-35 marker configuration for the program. To emit program
    # start and end boundary markers in the output manifests, specify
    # `ProgramStartEndMarkers`. Omitting `Scte35Markers` removes any
    # existing marker configuration from the program.
    member scte35_markers : AWS::MediaTailor::Scte35Markers, "Scte35Markers"

    define_shape_methods
  end

  class UpdateProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ad break configuration settings.
    member ad_breaks : ::Array(AWS::MediaTailor::AdBreak), "AdBreaks"

    # The ARN to assign to the program.
    member arn : ::String, "Arn"

    # The name to assign to the channel for this program.
    member channel_name : ::String, "ChannelName"

    # The time the program was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name to assign to this program.
    member program_name : ::String, "ProgramName"

    # The name to assign to the source location for this program.
    member source_location_name : ::String, "SourceLocationName"

    # The name that's used to refer to a VOD source.
    member vod_source_name : ::String, "VodSourceName"

    # The name of the LiveSource for this Program.
    member live_source_name : ::String, "LiveSourceName"

    # The clip range configuration settings.
    member clip_range : AWS::MediaTailor::ClipRange, "ClipRange"

    # The duration of the live program in milliseconds.
    member duration_millis : ::Int64, "DurationMillis"

    # The scheduled start time for this Program.
    member scheduled_start_time : ::Time, "ScheduledStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The list of AudienceMedia defined in program.
    member audience_media : ::Array(AWS::MediaTailor::AudienceMedia), "AudienceMedia"

    # The SCTE-35 marker configuration for the program, if configured.
    member scte35_markers : AWS::MediaTailor::Scte35Markers, "Scte35Markers"

    # The tags assigned to the program. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Schedule configuration parameters.
  class UpdateProgramScheduleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Program transition configuration.
    member transition : AWS::MediaTailor::UpdateProgramTransition, "Transition"

    # Program clip range configuration.
    member clip_range : AWS::MediaTailor::ClipRange, "ClipRange"

    define_shape_methods
  end

  # Program transition configuration.
  class UpdateProgramTransition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The date and time that the program is scheduled to start, in epoch
    # milliseconds.
    member scheduled_start_time_millis : ::Int64, "ScheduledStartTimeMillis"

    # The duration of the live program in seconds.
    member duration_millis : ::Int64, "DurationMillis"

    define_shape_methods
  end

  class UpdateSourceLocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTP configuration for the source location.
    member http_configuration : AWS::MediaTailor::HttpConfiguration, "HttpConfiguration", required: true

    # **Required.**
    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # Access configuration parameters. Configures the type of authentication
    # used to access content from your source location.
    member access_configuration : AWS::MediaTailor::AccessConfiguration, "AccessConfiguration"

    # The optional configuration for the host server that serves segments.
    member default_segment_delivery_configuration : AWS::MediaTailor::DefaultSegmentDeliveryConfiguration, "DefaultSegmentDeliveryConfiguration"

    # A list of the segment delivery configurations associated with this
    # resource.
    member segment_delivery_configurations : ::Array(AWS::MediaTailor::SegmentDeliveryConfiguration), "SegmentDeliveryConfigurations"

    define_shape_methods
  end

  class UpdateSourceLocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Access configuration parameters. Configures the type of authentication
    # used to access content from your source location.
    member access_configuration : AWS::MediaTailor::AccessConfiguration, "AccessConfiguration"

    # The Amazon Resource Name (ARN) associated with the source location.
    member arn : ::String, "Arn"

    # The timestamp that indicates when the source location was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The optional configuration for the host server that serves segments.
    member default_segment_delivery_configuration : AWS::MediaTailor::DefaultSegmentDeliveryConfiguration, "DefaultSegmentDeliveryConfiguration"

    # The HTTP configuration for the source location.
    member http_configuration : AWS::MediaTailor::HttpConfiguration, "HttpConfiguration"

    # The timestamp that indicates when the source location was last
    # modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The segment delivery configurations for the source location. For
    # information about MediaTailor configurations, see [Working with
    # configurations in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/configurations.html).
    member segment_delivery_configurations : ::Array(AWS::MediaTailor::SegmentDeliveryConfiguration), "SegmentDeliveryConfigurations"

    # The name of the source location.
    member source_location_name : ::String, "SourceLocationName"

    # The tags to assign to the source location. Tags are key-value pairs
    # that you can associate with Amazon resources to help with
    # organization, access control, and cost tracking. For more information,
    # see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateVodSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of HTTP package configurations for the VOD source on this
    # account.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations", required: true

    # **Required.**
    # The name of the source location associated with this VOD Source.
    member source_location_name : ::String, "SourceLocationName", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceLocationName"}

    # **Required.**
    # The name of the VOD source.
    member vod_source_name : ::String, "VodSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "VodSourceName"}

    define_shape_methods
  end

  class UpdateVodSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with the VOD source.
    member arn : ::String, "Arn"

    # The timestamp that indicates when the VOD source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of HTTP package configurations for the VOD source on this
    # account.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations"

    # The timestamp that indicates when the VOD source was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the source location associated with the VOD source.
    member source_location_name : ::String, "SourceLocationName"

    # The tags to assign to the VOD source. Tags are key-value pairs that
    # you can associate with Amazon resources to help with organization,
    # access control, and cost tracking. For more information, see [Tagging
    # AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    # The name of the VOD source.
    member vod_source_name : ::String, "VodSourceName"

    define_shape_methods
  end

  # The configuration for a `VAST_REQUEST` function. Specifies the HTTP
  # method, URL, headers, body, timeout, and output expressions for a
  # request to a VAST endpoint. MediaTailor parses the response as VAST and
  # resolves wrapper redirects, then makes the parsed ads available to the
  # function's output expressions. For more information, see [Function types
  # and
  # composition](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-types.html)
  # in the *MediaTailor User Guide*.
  class VastRequestConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression language used to evaluate expressions in the function
    # configuration. Set this to `JSONata`.
    member runtime : (AWS::MediaTailor::RuntimeType | ::String), "Runtime", converter: AWS::MediaTailor::Converters::RuntimeType, required: true

    # **Required.**
    # The HTTP method for the request to the VAST endpoint. Valid values:
    # `GET` and `POST`. Use `POST` to send a bid request body, such as an
    # OpenRTB payload.
    member method_type : (AWS::MediaTailor::MethodType | ::String), "MethodType", converter: AWS::MediaTailor::Converters::MethodType, required: true

    # **Required.**
    # The maximum time, in milliseconds, that MediaTailor waits for a
    # response from the VAST endpoint. The timeout covers the entire
    # response, including any wrapper redirects that MediaTailor follows. If
    # the call exceeds this timeout, MediaTailor proceeds with an empty ad
    # list and continues output expression evaluation. Valid values: `100`
    # to `2000`.
    member request_timeout_milliseconds : ::Int32, "RequestTimeoutMilliseconds", required: true

    # **Required.**
    # An expression that evaluates to the VAST endpoint URL. Use `{%...%}`
    # delimiters for dynamic expressions. A literal value must be an
    # `https://` URL. The expression can be up to 25,000 characters, and the
    # URL after evaluation can be up to 2,048 characters.
    member url : ::String, "Url", required: true

    # A map of output bindings. Each key is a namespaced output path (such
    # as `temp.wrappedAds`), and each value is an expression that
    # MediaTailor evaluates at runtime. Output expressions in a
    # `VAST_REQUEST` function can reference the `response` object, which
    # exposes `response.parsedAds` — the ads parsed from the VAST response
    # after schema validation and wrapper resolution — and
    # `response.statusCode`. For more information about expression syntax,
    # see [JSONata expression
    # reference](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions-jsonata.html)
    # in the *MediaTailor User Guide*.
    member output : ::Hash(::String, ::String), "Output"

    # An expression that evaluates to the request body, for example to send
    # an OpenRTB bid request. The expression can be up to 100,000
    # characters, and the body after evaluation can be up to 64 KB.
    member body : ::String, "Body"

    # A map of HTTP header names to expression values. MediaTailor evaluates
    # each header value expression at runtime and includes the result in the
    # outbound request. Headers beginning with `X-Amz-` are reserved by the
    # service, and method override headers are not allowed.
    member headers : ::Hash(::String, ::String), "Headers"

    # The optional response-caching configuration for the function. When
    # present, MediaTailor caches the responses that the function receives
    # from the HTTP endpoint, within the time-to-live (TTL) bounds that you
    # specify. Omit this configuration to disable response caching.
    member cache : AWS::MediaTailor::HttpRequestCacheConfiguration, "Cache"

    define_shape_methods
  end

  # The settings that control how MediaTailor processes VAST responses from
  # the ad decision server.
  class VastResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ad sequencing mode that controls how MediaTailor handles sequenced
    # and standalone ads in VAST responses. `FOLLOW_AD_SEQUENCE` inserts
    # sequenced ads in increasing order for both live and VOD workflows,
    # using standalone ads only as replacements when a sequenced ad fails.
    # `FOLLOW_AD_SEQUENCE_ONLY_LIVE` enables ad sequencing for live
    # workflows only. `FOLLOW_AD_SEQUENCE_ONLY_VOD` enables ad sequencing
    # for VOD workflows only. `IGNORE_AD_SEQUENCE` inserts ads in the order
    # they appear in the VAST response, regardless of sequence attributes.
    # The default behavior is `IGNORE_AD_SEQUENCE`.
    member ad_sequencing_mode : (AWS::MediaTailor::AdSequencingMode | ::String), "AdSequencingMode", converter: AWS::MediaTailor::Converters::AdSequencingMode

    define_shape_methods
  end

  # VOD source configuration parameters.
  class VodSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN for the VOD source.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The HTTP package configurations for the VOD source.
    member http_package_configurations : ::Array(AWS::MediaTailor::HttpPackageConfiguration), "HttpPackageConfigurations", required: true

    # **Required.**
    # The name of the source location that the VOD source is associated
    # with.
    member source_location_name : ::String, "SourceLocationName", required: true

    # **Required.**
    # The name of the VOD source.
    member vod_source_name : ::String, "VodSourceName", required: true

    # The timestamp that indicates when the VOD source was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that indicates when the VOD source was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags assigned to the VOD source. Tags are key-value pairs that you
    # can associate with Amazon resources to help with organization, access
    # control, and cost tracking. For more information, see [Tagging AWS
    # Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Configuration for Yield Optimization, which fills unsold ad inventory in
  # ad breaks with programmatic ads from Amazon Publisher Services (APS).
  class YieldOptimizationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum unfilled duration, in seconds, that must remain in an ad
    # break before MediaTailor requests additional ads from Amazon Publisher
    # Services (APS). For example, if set to 6 seconds, yield optimization
    # triggers only when at least 6 seconds of unfilled time remains after
    # the primary ad server response.
    member minimum_unfilled_duration : ::Int32, "MinimumUnfilledDuration", required: true

    # **Required.**
    # Publisher ID for an existing Amazon Publisher Services configuration.
    # This ID must be obtained by registering with APS prior to using the
    # Yield Optimization feature. The Publisher ID identifies your account
    # in the APS system and is required for all bid requests.
    member publisher_id : ::String, "PublisherId", required: true

    # **Required.**
    # The Amazon Publisher Services (APS) region that MediaTailor sends bid
    # requests to. Choose the region closest to your primary audience,
    # because the selection affects both latency and the ad inventory
    # available to you. This setting applies to the entire playback
    # configuration, not to individual viewers. If you serve traffic across
    # multiple regions, create a separate playback configuration for each
    # APS region.
    member region : (AWS::MediaTailor::ApsRegion | ::String), "Region", converter: AWS::MediaTailor::Converters::ApsRegion, required: true

    # **Required.**
    # The OpenRTB bid request template, in JSON, that MediaTailor sends to
    # Amazon Publisher Services (APS). The template must include an `imp`
    # array with one impression specifying `bidfloor`, an `app` object
    # specifying `bundle` and `storeurl`, and a `device` object specifying
    # `ua` and `ip`. Use double curly braces (for example,
    # `{{player_params.user_agent}}`) to insert session variables and player
    # parameters.
    member open_rtb_template : ::String, "OpenRtbTemplate", required: true

    define_shape_methods
  end
end
