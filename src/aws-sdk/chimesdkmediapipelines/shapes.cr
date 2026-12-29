require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ChimeSDKMediaPipelines
  # Defines the configuration for an `ActiveSpeakerOnly` video tile.
  class ActiveSpeakerOnlyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The position of the `ActiveSpeakerOnly` video tile.
    member active_speaker_position : (AWS::ChimeSDKMediaPipelines::ActiveSpeakerPosition | ::String), "ActiveSpeakerPosition", converter: AWS::ChimeSDKMediaPipelines::Converters::ActiveSpeakerPosition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ActiveSpeakerPosition, ActiveSpeakerPosition,
    {TopLeft, "TopLeft", ""},
    {TopRight, "TopRight", ""},
    {BottomLeft, "BottomLeft", ""},
    {BottomRight, "BottomRight", ""},
  )

  # A structure that contains the configuration settings for an Amazon
  # Transcribe call analytics processor.
  class AmazonTranscribeCallAnalyticsProcessorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The language code in the configuration.
    member language_code : (AWS::ChimeSDKMediaPipelines::CallAnalyticsLanguageCode | ::String), "LanguageCode", converter: AWS::ChimeSDKMediaPipelines::Converters::CallAnalyticsLanguageCode, required: true

    # Specifies the name of the custom vocabulary to use when processing a
    # transcription. Note that vocabulary names are case sensitive.
    #
    # If the language of the specified custom vocabulary doesn't match the
    # language identified in your media, the custom vocabulary is not
    # applied to your transcription.
    #
    # For more information, see [Custom
    # vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html)
    # in the *Amazon Transcribe Developer Guide*.
    #
    # Length Constraints: Minimum length of 1. Maximum length of 200.
    member vocabulary_name : ::String, "VocabularyName"

    # Specifies the name of the custom vocabulary filter to use when
    # processing a transcription. Note that vocabulary filter names are case
    # sensitive.
    #
    # If the language of the specified custom vocabulary filter doesn't
    # match the language identified in your media, the vocabulary filter is
    # not applied to your transcription.
    #
    # For more information, see [Using vocabulary filtering with unwanted
    # words](https://docs.aws.amazon.com/transcribe/latest/dg/vocabulary-filtering.html)
    # in the *Amazon Transcribe Developer Guide*.
    #
    # Length Constraints: Minimum length of 1. Maximum length of 200.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # Specifies how to apply a vocabulary filter to a transcript.
    #
    # To replace words with *******, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    member vocabulary_filter_method : (AWS::ChimeSDKMediaPipelines::VocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::ChimeSDKMediaPipelines::Converters::VocabularyFilterMethod

    # Specifies the name of the custom language model to use when processing
    # a transcription. Note that language model names are case sensitive.
    #
    # The language of the specified language model must match the language
    # code specified in the transcription request. If the languages don't
    # match, the custom language model isn't applied. Language mismatches
    # don't generate errors or warnings.
    #
    # For more information, see [Custom language
    # models](https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html)
    # in the *Amazon Transcribe Developer Guide*.
    member language_model_name : ::String, "LanguageModelName"

    # Enables partial result stabilization for your transcription. Partial
    # result stabilization can reduce latency in your output, but may impact
    # accuracy. For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization)
    # in the *Amazon Transcribe Developer Guide*.
    member enable_partial_results_stabilization : ::Bool, "EnablePartialResultsStabilization", default: false

    # Specifies the level of stability to use when you enable partial
    # results stabilization (`EnablePartialResultsStabilization`).
    #
    # Low stability provides the highest accuracy. High stability
    # transcribes faster, but with slightly lower accuracy.
    #
    # For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization)
    # in the *Amazon Transcribe Developer Guide*.
    member partial_results_stability : (AWS::ChimeSDKMediaPipelines::PartialResultsStability | ::String), "PartialResultsStability", converter: AWS::ChimeSDKMediaPipelines::Converters::PartialResultsStability

    # Labels all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content identification is performed at the segment level; PII
    # specified in `PiiEntityTypes` is flagged upon complete transcription
    # of an audio segment.
    #
    # You can’t set `ContentIdentificationType` and `ContentRedactionType`
    # in the same request. If you do, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html)
    # in the *Amazon Transcribe Developer Guide*.
    member content_identification_type : (AWS::ChimeSDKMediaPipelines::ContentType | ::String), "ContentIdentificationType", converter: AWS::ChimeSDKMediaPipelines::Converters::ContentType

    # Redacts all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content redaction is performed at the segment level; PII specified in
    # `PiiEntityTypes` is redacted upon complete transcription of an audio
    # segment.
    #
    # You can’t set `ContentRedactionType` and `ContentIdentificationType`
    # in the same request. If you do, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html)
    # in the *Amazon Transcribe Developer Guide*.
    member content_redaction_type : (AWS::ChimeSDKMediaPipelines::ContentType | ::String), "ContentRedactionType", converter: AWS::ChimeSDKMediaPipelines::Converters::ContentType

    # Specifies the types of personally identifiable information (PII) to
    # redact from a transcript. You can include as many types as you'd like,
    # or you can select `ALL`.
    #
    # To include `PiiEntityTypes` in your Call Analytics request, you must
    # also include `ContentIdentificationType` or `ContentRedactionType`,
    # but you can't include both.
    #
    # Values must be comma-separated and can include: `ADDRESS`,
    # `BANK_ACCOUNT_NUMBER`, `BANK_ROUTING`, `CREDIT_DEBIT_CVV`,
    # `CREDIT_DEBIT_EXPIRY`, `CREDIT_DEBIT_NUMBER`, `EMAIL`, `NAME`,
    # `PHONE`, `PIN`, `SSN`, or `ALL`.
    #
    # Length Constraints: Minimum length of 1. Maximum length of 300.
    member pii_entity_types : ::String, "PiiEntityTypes"

    # If true, `UtteranceEvents` with `IsPartial: true` are filtered out of
    # the insights target.
    member filter_partial_results : ::Bool, "FilterPartialResults", default: false

    # The settings for a post-call analysis task in an analytics
    # configuration.
    member post_call_analytics_settings : AWS::ChimeSDKMediaPipelines::PostCallAnalyticsSettings, "PostCallAnalyticsSettings"

    # By default, all `CategoryEvents` are sent to the insights target. If
    # this parameter is specified, only included categories are sent to the
    # insights target.
    member call_analytics_stream_categories : ::Array(::String), "CallAnalyticsStreamCategories"

    define_shape_methods
  end

  # A structure that contains the configuration settings for an Amazon
  # Transcribe processor.
  #
  # **Note:**
  #
  # Calls to this API must include a `LanguageCode`, `IdentifyLanguage`, or
  # `IdentifyMultipleLanguages` parameter. If you include more than one of
  # those parameters, your transcription job fails.
  class AmazonTranscribeProcessorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The language code that represents the language spoken in your audio.
    #
    # If you're unsure of the language spoken in your audio, consider using
    # `IdentifyLanguage` to enable automatic language identification.
    #
    # For a list of languages that real-time Call Analytics supports, see
    # the [Supported languages
    # table](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # in the *Amazon Transcribe Developer Guide*.
    member language_code : (AWS::ChimeSDKMediaPipelines::CallAnalyticsLanguageCode | ::String), "LanguageCode", converter: AWS::ChimeSDKMediaPipelines::Converters::CallAnalyticsLanguageCode

    # The name of the custom vocabulary that you specified in your Call
    # Analytics request.
    #
    # Length Constraints: Minimum length of 1. Maximum length of 200.
    member vocabulary_name : ::String, "VocabularyName"

    # The name of the custom vocabulary filter that you specified in your
    # Call Analytics request.
    #
    # Length Constraints: Minimum length of 1. Maximum length of 200.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The vocabulary filtering method used in your Call Analytics
    # transcription.
    member vocabulary_filter_method : (AWS::ChimeSDKMediaPipelines::VocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::ChimeSDKMediaPipelines::Converters::VocabularyFilterMethod

    # Enables speaker partitioning (diarization) in your transcription
    # output. Speaker partitioning labels the speech from individual
    # speakers in your media file.
    #
    # For more information, see [Partitioning speakers
    # (diarization)](https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html)
    # in the *Amazon Transcribe Developer Guide*.
    member show_speaker_label : ::Bool, "ShowSpeakerLabel", default: false

    # Enables partial result stabilization for your transcription. Partial
    # result stabilization can reduce latency in your output, but may impact
    # accuracy.
    #
    # For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization)
    # in the *Amazon Transcribe Developer Guide*.
    member enable_partial_results_stabilization : ::Bool, "EnablePartialResultsStabilization", default: false

    # The level of stability to use when you enable partial results
    # stabilization (`EnablePartialResultsStabilization`).
    #
    # Low stability provides the highest accuracy. High stability
    # transcribes faster, but with slightly lower accuracy.
    #
    # For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization)
    # in the *Amazon Transcribe Developer Guide*.
    member partial_results_stability : (AWS::ChimeSDKMediaPipelines::PartialResultsStability | ::String), "PartialResultsStability", converter: AWS::ChimeSDKMediaPipelines::Converters::PartialResultsStability

    # Labels all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content identification is performed at the segment level; PII
    # specified in `PiiEntityTypes` is flagged upon complete transcription
    # of an audio segment.
    #
    # You can’t set `ContentIdentificationType` and `ContentRedactionType`
    # in the same request. If you set both, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html)
    # in the *Amazon Transcribe Developer Guide*.
    member content_identification_type : (AWS::ChimeSDKMediaPipelines::ContentType | ::String), "ContentIdentificationType", converter: AWS::ChimeSDKMediaPipelines::Converters::ContentType

    # Redacts all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content redaction is performed at the segment level; PII specified in
    # PiiEntityTypes is redacted upon complete transcription of an audio
    # segment.
    #
    # You can’t set ContentRedactionType and ContentIdentificationType in
    # the same request. If you set both, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html)
    # in the *Amazon Transcribe Developer Guide*.
    member content_redaction_type : (AWS::ChimeSDKMediaPipelines::ContentType | ::String), "ContentRedactionType", converter: AWS::ChimeSDKMediaPipelines::Converters::ContentType

    # The types of personally identifiable information (PII) to redact from
    # a transcript. You can include as many types as you'd like, or you can
    # select `ALL`.
    #
    # To include `PiiEntityTypes` in your Call Analytics request, you must
    # also include `ContentIdentificationType` or `ContentRedactionType`,
    # but you can't include both.
    #
    # Values must be comma-separated and can include: `ADDRESS`,
    # `BANK_ACCOUNT_NUMBER`, `BANK_ROUTING`, `CREDIT_DEBIT_CVV`,
    # `CREDIT_DEBIT_EXPIRY`, `CREDIT_DEBIT_NUMBER`, `EMAIL`, `NAME`,
    # `PHONE`, `PIN`, `SSN`, or `ALL`.
    #
    # If you leave this parameter empty, the default behavior is equivalent
    # to `ALL`.
    member pii_entity_types : ::String, "PiiEntityTypes"

    # The name of the custom language model that you want to use when
    # processing your transcription. Note that language model names are case
    # sensitive.
    #
    # The language of the specified language model must match the language
    # code you specify in your transcription request. If the languages don't
    # match, the custom language model isn't applied. There are no errors or
    # warnings associated with a language mismatch.
    #
    # For more information, see [Custom language
    # models](https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html)
    # in the *Amazon Transcribe Developer Guide*.
    member language_model_name : ::String, "LanguageModelName"

    # If true, `TranscriptEvents` with `IsPartial: true` are filtered out of
    # the insights target.
    member filter_partial_results : ::Bool, "FilterPartialResults", default: false

    # Turns language identification on or off.
    member identify_language : ::Bool, "IdentifyLanguage", default: false

    # Turns language identification on or off for multiple languages.
    #
    # **Note:**
    #
    # Calls to this API must include a `LanguageCode`, `IdentifyLanguage`,
    # or `IdentifyMultipleLanguages` parameter. If you include more than one
    # of those parameters, your transcription job fails.
    member identify_multiple_languages : ::Bool, "IdentifyMultipleLanguages", default: false

    # The language options for the transcription, such as automatic language
    # detection.
    member language_options : ::String, "LanguageOptions"

    # The preferred language for the transcription.
    member preferred_language : (AWS::ChimeSDKMediaPipelines::CallAnalyticsLanguageCode | ::String), "PreferredLanguage", converter: AWS::ChimeSDKMediaPipelines::Converters::CallAnalyticsLanguageCode

    # The names of the custom vocabulary or vocabularies used during
    # transcription.
    member vocabulary_names : ::String, "VocabularyNames"

    # The names of the custom vocabulary filter or filters using during
    # transcription.
    member vocabulary_filter_names : ::String, "VocabularyFilterNames"

    define_shape_methods
  end

  # The configuration for the artifacts concatenation.
  class ArtifactsConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for the audio artifacts concatenation.
    member audio : AWS::ChimeSDKMediaPipelines::AudioConcatenationConfiguration, "Audio", required: true

    # **Required.**
    # The configuration for the video artifacts concatenation.
    member video : AWS::ChimeSDKMediaPipelines::VideoConcatenationConfiguration, "Video", required: true

    # **Required.**
    # The configuration for the content artifacts concatenation.
    member content : AWS::ChimeSDKMediaPipelines::ContentConcatenationConfiguration, "Content", required: true

    # **Required.**
    # The configuration for the data channel artifacts concatenation.
    member data_channel : AWS::ChimeSDKMediaPipelines::DataChannelConcatenationConfiguration, "DataChannel", required: true

    # **Required.**
    # The configuration for the transcription messages artifacts
    # concatenation.
    member transcription_messages : AWS::ChimeSDKMediaPipelines::TranscriptionMessagesConcatenationConfiguration, "TranscriptionMessages", required: true

    # **Required.**
    # The configuration for the meeting events artifacts concatenation.
    member meeting_events : AWS::ChimeSDKMediaPipelines::MeetingEventsConcatenationConfiguration, "MeetingEvents", required: true

    # **Required.**
    # The configuration for the composited video artifacts concatenation.
    member composited_video : AWS::ChimeSDKMediaPipelines::CompositedVideoConcatenationConfiguration, "CompositedVideo", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationState, ArtifactsConcatenationState,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # The configuration for the artifacts.
  class ArtifactsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for the audio artifacts.
    member audio : AWS::ChimeSDKMediaPipelines::AudioArtifactsConfiguration, "Audio", required: true

    # **Required.**
    # The configuration for the video artifacts.
    member video : AWS::ChimeSDKMediaPipelines::VideoArtifactsConfiguration, "Video", required: true

    # **Required.**
    # The configuration for the content artifacts.
    member content : AWS::ChimeSDKMediaPipelines::ContentArtifactsConfiguration, "Content", required: true

    # Enables video compositing.
    member composited_video : AWS::ChimeSDKMediaPipelines::CompositedVideoArtifactsConfiguration, "CompositedVideo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ArtifactsState, ArtifactsState,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::AudioArtifactsConcatenationState, AudioArtifactsConcatenationState,
    {Enabled, "Enabled", ""},
  )

  # The audio artifact configuration object.
  class AudioArtifactsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The MUX type of the audio artifact configuration object.
    member mux_type : (AWS::ChimeSDKMediaPipelines::AudioMuxType | ::String), "MuxType", converter: AWS::ChimeSDKMediaPipelines::Converters::AudioMuxType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::AudioChannelsOption, AudioChannelsOption,
    {Stereo, "Stereo", ""},
    {Mono, "Mono", ""},
  )

  # The audio artifact concatenation configuration object.
  class AudioConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables or disables the configuration object.
    member state : (AWS::ChimeSDKMediaPipelines::AudioArtifactsConcatenationState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::AudioArtifactsConcatenationState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::AudioMuxType, AudioMuxType,
    {AudioOnly, "AudioOnly", ""},
    {AudioWithActiveSpeakerVideo, "AudioWithActiveSpeakerVideo", ""},
    {AudioWithCompositedVideo, "AudioWithCompositedVideo", ""},
  )

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The input parameters don't match the service's restrictions.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::BorderColor, BorderColor,
    {Black, "Black", ""},
    {Blue, "Blue", ""},
    {Red, "Red", ""},
    {Green, "Green", ""},
    {White, "White", ""},
    {Yellow, "Yellow", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::CallAnalyticsLanguageCode, CallAnalyticsLanguageCode,
    {EnUs, "en-US", ""},
    {EnGb, "en-GB", ""},
    {EsUs, "es-US", ""},
    {FrCa, "fr-CA", ""},
    {FrFr, "fr-FR", ""},
    {EnAu, "en-AU", ""},
    {ItIt, "it-IT", ""},
    {DeDe, "de-DE", ""},
    {PtBr, "pt-BR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::CanvasOrientation, CanvasOrientation,
    {Landscape, "Landscape", ""},
    {Portrait, "Portrait", ""},
  )

  # Defines an audio channel in a Kinesis video stream.
  class ChannelDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The channel ID.
    member channel_id : ::Int32, "ChannelId", default: 0, required: true

    # Specifies whether the audio in a channel belongs to the `AGENT` or
    # `CUSTOMER`.
    member participant_role : (AWS::ChimeSDKMediaPipelines::ParticipantRole | ::String), "ParticipantRole", converter: AWS::ChimeSDKMediaPipelines::Converters::ParticipantRole

    define_shape_methods
  end

  # The configuration object of the Amazon Chime SDK meeting concatenation
  # for a specified media pipeline.
  class ChimeSdkMeetingConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for the artifacts in an Amazon Chime SDK meeting
    # concatenation.
    member artifacts_configuration : AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationConfiguration, "ArtifactsConfiguration", required: true

    define_shape_methods
  end

  # The configuration object of the Amazon Chime SDK meeting for a specified
  # media pipeline. `SourceType` must be `ChimeSdkMeeting`.
  class ChimeSdkMeetingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The source configuration for a specified media pipeline.
    member source_configuration : AWS::ChimeSDKMediaPipelines::SourceConfiguration, "SourceConfiguration"

    # The configuration for the artifacts in an Amazon Chime SDK meeting.
    member artifacts_configuration : AWS::ChimeSDKMediaPipelines::ArtifactsConfiguration, "ArtifactsConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_configuration="
      io << "[REDACTED]"
      io << ", artifacts_configuration="
      @artifacts_configuration.inspect(io)
      io << ">"
    end
  end

  # The media pipeline's configuration object.
  class ChimeSdkMeetingLiveConnectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration object's Chime SDK meeting ARN.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The configuration object's multiplex type.
    member mux_type : (AWS::ChimeSDKMediaPipelines::LiveConnectorMuxType | ::String), "MuxType", converter: AWS::ChimeSDKMediaPipelines::Converters::LiveConnectorMuxType, required: true

    # The media pipeline's composited video.
    member composited_video : AWS::ChimeSDKMediaPipelines::CompositedVideoArtifactsConfiguration, "CompositedVideo"

    # The source configuration settings of the media pipeline's
    # configuration object.
    member source_configuration : AWS::ChimeSDKMediaPipelines::SourceConfiguration, "SourceConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      io << "[REDACTED]"
      io << ", mux_type="
      @mux_type.inspect(io)
      io << ", composited_video="
      @composited_video.inspect(io)
      io << ", source_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the configuration for compositing video artifacts.
  class CompositedVideoArtifactsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `GridView` configuration setting.
    member grid_view_configuration : AWS::ChimeSDKMediaPipelines::GridViewConfiguration, "GridViewConfiguration", required: true

    # The layout setting, such as `GridView` in the configuration object.
    member layout : (AWS::ChimeSDKMediaPipelines::LayoutOption | ::String), "Layout", converter: AWS::ChimeSDKMediaPipelines::Converters::LayoutOption

    # The video resolution setting in the configuration object. Default: HD
    # at 1280 x 720. FHD resolution: 1920 x 1080.
    member resolution : (AWS::ChimeSDKMediaPipelines::ResolutionOption | ::String), "Resolution", converter: AWS::ChimeSDKMediaPipelines::Converters::ResolutionOption

    define_shape_methods
  end

  # The composited video configuration object for a specified media
  # pipeline. `SourceType` must be `ChimeSdkMeeting`.
  class CompositedVideoConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables or disables the configuration object.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsConcatenationState, required: true

    define_shape_methods
  end

  # The data sink of the configuration object.
  class ConcatenationSink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of data sink in the configuration object.
    member type_ : (AWS::ChimeSDKMediaPipelines::ConcatenationSinkType | ::String), "Type", converter: AWS::ChimeSDKMediaPipelines::Converters::ConcatenationSinkType, required: true

    # **Required.**
    # The configuration settings for an Amazon S3 bucket sink.
    member s3_bucket_sink_configuration : AWS::ChimeSDKMediaPipelines::S3BucketSinkConfiguration, "S3BucketSinkConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", s3_bucket_sink_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ConcatenationSinkType, ConcatenationSinkType,
    {S3Bucket, "S3Bucket", ""},
  )

  # The source type and media pipeline configuration settings in a
  # configuration object.
  class ConcatenationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of concatenation source in a configuration object.
    member type_ : (AWS::ChimeSDKMediaPipelines::ConcatenationSourceType | ::String), "Type", converter: AWS::ChimeSDKMediaPipelines::Converters::ConcatenationSourceType, required: true

    # **Required.**
    # The concatenation settings for the media pipeline in a configuration
    # object.
    member media_capture_pipeline_source_configuration : AWS::ChimeSDKMediaPipelines::MediaCapturePipelineSourceConfiguration, "MediaCapturePipelineSourceConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", media_capture_pipeline_source_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ConcatenationSourceType, ConcatenationSourceType,
    {MediaCapturePipeline, "MediaCapturePipeline", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # The content artifact object.
  class ContentArtifactsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the content artifact is enabled or disabled.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsState, required: true

    # The MUX type of the artifact configuration.
    member mux_type : (AWS::ChimeSDKMediaPipelines::ContentMuxType | ::String), "MuxType", converter: AWS::ChimeSDKMediaPipelines::Converters::ContentMuxType

    define_shape_methods
  end

  # The composited content configuration object for a specified media
  # pipeline.
  class ContentConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables or disables the configuration object.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsConcatenationState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ContentMuxType, ContentMuxType,
    {ContentOnly, "ContentOnly", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ContentRedactionOutput, ContentRedactionOutput,
    {Redacted, "redacted", ""},
    {RedactedAndUnredacted, "redacted_and_unredacted", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ContentShareLayoutOption, ContentShareLayoutOption,
    {PresenterOnly, "PresenterOnly", ""},
    {Horizontal, "Horizontal", ""},
    {Vertical, "Vertical", ""},
    {ActiveSpeakerOnly, "ActiveSpeakerOnly", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ContentType, ContentType,
    {Pii, "PII", ""},
  )

  class CreateMediaCapturePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Source type from which the media artifacts are captured. A Chime SDK
    # Meeting is the only supported source.
    member source_type : (AWS::ChimeSDKMediaPipelines::MediaPipelineSourceType | ::String), "SourceType", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineSourceType, required: true

    # **Required.**
    # ARN of the source from which the media artifacts are captured.
    member source_arn : ::String, "SourceArn", required: true

    # **Required.**
    # Destination type to which the media artifacts are saved. You must use
    # an S3 bucket.
    member sink_type : (AWS::ChimeSDKMediaPipelines::MediaPipelineSinkType | ::String), "SinkType", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineSinkType, required: true

    # **Required.**
    # The ARN of the sink type.
    member sink_arn : ::String, "SinkArn", required: true

    # The unique identifier for the client request. The token makes the API
    # request idempotent. Use a unique token for each media pipeline
    # request.
    member client_request_token : ::String, "ClientRequestToken"

    # The configuration for a specified media pipeline. `SourceType` must be
    # `ChimeSdkMeeting`.
    member chime_sdk_meeting_configuration : AWS::ChimeSDKMediaPipelines::ChimeSdkMeetingConfiguration, "ChimeSdkMeetingConfiguration"

    # An object that contains server side encryption parameters to be used
    # by media capture pipeline. The parameters can also be used by media
    # concatenation pipeline taking media capture pipeline as a media
    # source.
    member sse_aws_key_management_params : AWS::ChimeSDKMediaPipelines::SseAwsKeyManagementParams, "SseAwsKeyManagementParams"

    # The Amazon Resource Name (ARN) of the sink role to be used with
    # `AwsKmsKeyId` in `SseAwsKeyManagementParams`. Can only interact with
    # `S3Bucket` sink type. The role must belong to the caller’s account
    # and be able to act on behalf of the caller during the API call. All
    # minimum policy permissions requirements for the caller to perform
    # sink-related actions are the same for `SinkIamRoleArn`.
    #
    # Additionally, the role must have permission to `kms:GenerateDataKey`
    # using KMS key supplied as `AwsKmsKeyId` in
    # `SseAwsKeyManagementParams`. If media concatenation will be required
    # later, the role must also have permission to `kms:Decrypt` for the
    # same KMS key.
    member sink_iam_role_arn : ::String, "SinkIamRoleArn"

    # The tag key-value pairs.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_type="
      @source_type.inspect(io)
      io << ", source_arn="
      io << "[REDACTED]"
      io << ", sink_type="
      @sink_type.inspect(io)
      io << ", sink_arn="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ", chime_sdk_meeting_configuration="
      io << "[REDACTED]"
      io << ", sse_aws_key_management_params="
      @sse_aws_key_management_params.inspect(io)
      io << ", sink_iam_role_arn="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMediaCapturePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A media pipeline object, the ID, source type, source ARN, sink type,
    # and sink ARN of a media pipeline object.
    member media_capture_pipeline : AWS::ChimeSDKMediaPipelines::MediaCapturePipeline, "MediaCapturePipeline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_capture_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaConcatenationPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that specifies the sources for the media concatenation
    # pipeline.
    member sources : ::Array(AWS::ChimeSDKMediaPipelines::ConcatenationSource), "Sources", required: true

    # **Required.**
    # An object that specifies the data sinks for the media concatenation
    # pipeline.
    member sinks : ::Array(AWS::ChimeSDKMediaPipelines::ConcatenationSink), "Sinks", required: true

    # The unique identifier for the client request. The token makes the API
    # request idempotent. Use a unique token for each media concatenation
    # pipeline request.
    member client_request_token : ::String, "ClientRequestToken"

    # The tags associated with the media concatenation pipeline.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sources="
      io << "[REDACTED]"
      io << ", sinks="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMediaConcatenationPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A media concatenation pipeline object, the ID, source type,
    # `MediaPipelineARN`, and sink of a media concatenation pipeline object.
    member media_concatenation_pipeline : AWS::ChimeSDKMediaPipelines::MediaConcatenationPipeline, "MediaConcatenationPipeline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_concatenation_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaInsightsPipelineConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the media insights pipeline configuration.
    member media_insights_pipeline_configuration_name : ::String, "MediaInsightsPipelineConfigurationName", required: true

    # **Required.**
    # The ARN of the role used by the service to access Amazon Web Services
    # resources, including `Transcribe` and `Transcribe Call Analytics`, on
    # the caller’s behalf.
    member resource_access_role_arn : ::String, "ResourceAccessRoleArn", required: true

    # The configuration settings for the real-time alerts in a media
    # insights pipeline configuration.
    member real_time_alert_configuration : AWS::ChimeSDKMediaPipelines::RealTimeAlertConfiguration, "RealTimeAlertConfiguration"

    # **Required.**
    # The elements in the request, such as a processor for Amazon Transcribe
    # or a sink for a Kinesis Data Stream.
    member elements : ::Array(AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfigurationElement), "Elements", required: true

    # The tags assigned to the media insights pipeline configuration.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    # The unique identifier for the media insights pipeline configuration
    # request.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configuration_name="
      @media_insights_pipeline_configuration_name.inspect(io)
      io << ", resource_access_role_arn="
      io << "[REDACTED]"
      io << ", real_time_alert_configuration="
      @real_time_alert_configuration.inspect(io)
      io << ", elements="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaInsightsPipelineConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration settings for the media insights pipeline.
    member media_insights_pipeline_configuration : AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfiguration, "MediaInsightsPipelineConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaInsightsPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the pipeline's configuration.
    member media_insights_pipeline_configuration_arn : ::String, "MediaInsightsPipelineConfigurationArn", required: true

    # The runtime configuration for the Kinesis video stream source of the
    # media insights pipeline.
    member kinesis_video_stream_source_runtime_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamSourceRuntimeConfiguration, "KinesisVideoStreamSourceRuntimeConfiguration"

    # The runtime metadata for the media insights pipeline. Consists of a
    # key-value map of strings.
    member media_insights_runtime_metadata : ::Hash(::String, ::String), "MediaInsightsRuntimeMetadata"

    # The runtime configuration for the Kinesis video recording stream
    # source.
    member kinesis_video_stream_recording_source_runtime_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamRecordingSourceRuntimeConfiguration, "KinesisVideoStreamRecordingSourceRuntimeConfiguration"

    # The runtime configuration for the S3 recording sink. If specified, the
    # settings in this structure override any settings in
    # `S3RecordingSinkConfiguration`.
    member s3_recording_sink_runtime_configuration : AWS::ChimeSDKMediaPipelines::S3RecordingSinkRuntimeConfiguration, "S3RecordingSinkRuntimeConfiguration"

    # The tags assigned to the media insights pipeline.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    # The unique identifier for the media insights pipeline request.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configuration_arn="
      io << "[REDACTED]"
      io << ", kinesis_video_stream_source_runtime_configuration="
      @kinesis_video_stream_source_runtime_configuration.inspect(io)
      io << ", media_insights_runtime_metadata="
      io << "[REDACTED]"
      io << ", kinesis_video_stream_recording_source_runtime_configuration="
      @kinesis_video_stream_recording_source_runtime_configuration.inspect(io)
      io << ", s3_recording_sink_runtime_configuration="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaInsightsPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The media insights pipeline object.
    member media_insights_pipeline : AWS::ChimeSDKMediaPipelines::MediaInsightsPipeline, "MediaInsightsPipeline", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaLiveConnectorPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The media live connector pipeline's data sources.
    member sources : ::Array(AWS::ChimeSDKMediaPipelines::LiveConnectorSourceConfiguration), "Sources", required: true

    # **Required.**
    # The media live connector pipeline's data sinks.
    member sinks : ::Array(AWS::ChimeSDKMediaPipelines::LiveConnectorSinkConfiguration), "Sinks", required: true

    # The token assigned to the client making the request.
    member client_request_token : ::String, "ClientRequestToken"

    # The tags associated with the media live connector pipeline.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sources="
      io << "[REDACTED]"
      io << ", sinks="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMediaLiveConnectorPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new media live connector pipeline.
    member media_live_connector_pipeline : AWS::ChimeSDKMediaPipelines::MediaLiveConnectorPipeline, "MediaLiveConnectorPipeline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_live_connector_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaPipelineKinesisVideoStreamPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration settings for the stream.
    member stream_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamConfiguration, "StreamConfiguration", required: true

    # **Required.**
    # The name of the pool.
    member pool_name : ::String, "PoolName", required: true

    # The token assigned to the client making the request.
    member client_request_token : ::String, "ClientRequestToken"

    # The tags assigned to the stream pool.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream_configuration="
      @stream_configuration.inspect(io)
      io << ", pool_name="
      @pool_name.inspect(io)
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMediaPipelineKinesisVideoStreamPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for applying the streams to the pool.
    #
    # **Note:**
    member kinesis_video_stream_pool_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamPoolConfiguration, "KinesisVideoStreamPoolConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kinesis_video_stream_pool_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMediaStreamPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data sources for the media pipeline.
    member sources : ::Array(AWS::ChimeSDKMediaPipelines::MediaStreamSource), "Sources", required: true

    # **Required.**
    # The data sink for the media pipeline.
    member sinks : ::Array(AWS::ChimeSDKMediaPipelines::MediaStreamSink), "Sinks", required: true

    # The token assigned to the client making the request.
    member client_request_token : ::String, "ClientRequestToken"

    # The tags assigned to the media pipeline.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sources="
      io << "[REDACTED]"
      io << ", sinks="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMediaStreamPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested media pipeline.
    member media_stream_pipeline : AWS::ChimeSDKMediaPipelines::MediaStreamPipeline, "MediaStreamPipeline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_stream_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content configuration object's data channel.
  class DataChannelConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables or disables the configuration object.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsConcatenationState, required: true

    define_shape_methods
  end

  class DeleteMediaCapturePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the media pipeline being deleted.
    member media_pipeline_id : ::String, "MediaPipelineId", ignore_serialize: true, required: true, http: {location: :label, wire: "MediaPipelineId"}

    define_shape_methods
  end

  class DeleteMediaInsightsPipelineConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be deleted. Valid values
    # include the name and ARN of the media insights pipeline configuration.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteMediaPipelineKinesisVideoStreamPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the requested resource. Valid values include
    # the name and ARN of the media pipeline Kinesis Video Stream pool.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteMediaPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the media pipeline to delete.
    member media_pipeline_id : ::String, "MediaPipelineId", ignore_serialize: true, required: true, http: {location: :label, wire: "MediaPipelineId"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ErrorCode, ErrorCode,
    {BadRequest, "BadRequest", ""},
    {Forbidden, "Forbidden", ""},
    {NotFound, "NotFound", ""},
    {ResourceLimitExceeded, "ResourceLimitExceeded", ""},
    {ServiceFailure, "ServiceFailure", ""},
    {ServiceUnavailable, "ServiceUnavailable", ""},
    {Throttling, "Throttling", ""},
  )

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request id associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The client is permanently forbidden from making the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  # Describes the timestamp range and timestamp origin of a range of
  # fragments.
  #
  # Only fragments with a start timestamp greater than or equal to the given
  # start time and less than or equal to the end time are returned. For
  # example, say a stream contains fragments with the following start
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
    # The origin of the timestamps to use, `Server` or `Producer`. For more
    # information, see
    # [StartSelectorType](https://docs.aws.amazon.com/kinesisvideostreams/latest/dg/API_dataplane_StartSelector.html)
    # in the *Amazon Kinesis Video Streams Developer Guide*.
    member fragment_selector_type : (AWS::ChimeSDKMediaPipelines::FragmentSelectorType | ::String), "FragmentSelectorType", converter: AWS::ChimeSDKMediaPipelines::Converters::FragmentSelectorType, required: true

    # **Required.**
    # The range of timestamps to return.
    member timestamp_range : AWS::ChimeSDKMediaPipelines::TimestampRange, "TimestampRange", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::FragmentSelectorType, FragmentSelectorType,
    {ProducerTimestamp, "ProducerTimestamp", ""},
    {ServerTimestamp, "ServerTimestamp", ""},
  )

  class GetMediaCapturePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the pipeline that you want to get.
    member media_pipeline_id : ::String, "MediaPipelineId", ignore_serialize: true, required: true, http: {location: :label, wire: "MediaPipelineId"}

    define_shape_methods
  end

  class GetMediaCapturePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The media pipeline object.
    member media_capture_pipeline : AWS::ChimeSDKMediaPipelines::MediaCapturePipeline, "MediaCapturePipeline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_capture_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMediaInsightsPipelineConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the requested resource. Valid values include
    # the name and ARN of the media insights pipeline configuration.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetMediaInsightsPipelineConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested media insights pipeline configuration.
    member media_insights_pipeline_configuration : AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfiguration, "MediaInsightsPipelineConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMediaPipelineKinesisVideoStreamPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the requested resource. Valid values include
    # the name and ARN of the media pipeline Kinesis Video Stream pool.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetMediaPipelineKinesisVideoStreamPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The video stream pool configuration object.
    member kinesis_video_stream_pool_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamPoolConfiguration, "KinesisVideoStreamPoolConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kinesis_video_stream_pool_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMediaPipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the pipeline that you want to get.
    member media_pipeline_id : ::String, "MediaPipelineId", ignore_serialize: true, required: true, http: {location: :label, wire: "MediaPipelineId"}

    define_shape_methods
  end

  class GetMediaPipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The media pipeline object.
    member media_pipeline : AWS::ChimeSDKMediaPipelines::MediaPipeline, "MediaPipeline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSpeakerSearchTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be updated. Valid values
    # include the ID and ARN of the media insights pipeline.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The ID of the speaker search task.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "SpeakerSearchTaskId"}

    define_shape_methods
  end

  class GetSpeakerSearchTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the speaker search task.
    member speaker_search_task : AWS::ChimeSDKMediaPipelines::SpeakerSearchTask, "SpeakerSearchTask"

    define_shape_methods
  end

  class GetVoiceToneAnalysisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be updated. Valid values
    # include the ID and ARN of the media insights pipeline.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The ID of the voice tone analysis task.
    member voice_tone_analysis_task_id : ::String, "VoiceToneAnalysisTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceToneAnalysisTaskId"}

    define_shape_methods
  end

  class GetVoiceToneAnalysisTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the voice tone analysis task.
    member voice_tone_analysis_task : AWS::ChimeSDKMediaPipelines::VoiceToneAnalysisTask, "VoiceToneAnalysisTask"

    define_shape_methods
  end

  # Specifies the type of grid layout.
  class GridViewConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the layout of the video tiles when content sharing is enabled.
    member content_share_layout : (AWS::ChimeSDKMediaPipelines::ContentShareLayoutOption | ::String), "ContentShareLayout", converter: AWS::ChimeSDKMediaPipelines::Converters::ContentShareLayoutOption, required: true

    # Defines the configuration options for a presenter only video tile.
    member presenter_only_configuration : AWS::ChimeSDKMediaPipelines::PresenterOnlyConfiguration, "PresenterOnlyConfiguration"

    # The configuration settings for an `ActiveSpeakerOnly` video tile.
    member active_speaker_only_configuration : AWS::ChimeSDKMediaPipelines::ActiveSpeakerOnlyConfiguration, "ActiveSpeakerOnlyConfiguration"

    # The configuration settings for a horizontal layout.
    member horizontal_layout_configuration : AWS::ChimeSDKMediaPipelines::HorizontalLayoutConfiguration, "HorizontalLayoutConfiguration"

    # The configuration settings for a vertical layout.
    member vertical_layout_configuration : AWS::ChimeSDKMediaPipelines::VerticalLayoutConfiguration, "VerticalLayoutConfiguration"

    # The attribute settings for the video tiles.
    member video_attribute : AWS::ChimeSDKMediaPipelines::VideoAttribute, "VideoAttribute"

    # The orientation setting, horizontal or vertical.
    member canvas_orientation : (AWS::ChimeSDKMediaPipelines::CanvasOrientation | ::String), "CanvasOrientation", converter: AWS::ChimeSDKMediaPipelines::Converters::CanvasOrientation

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::HighlightColor, HighlightColor,
    {Black, "Black", ""},
    {Blue, "Blue", ""},
    {Red, "Red", ""},
    {Green, "Green", ""},
    {White, "White", ""},
    {Yellow, "Yellow", ""},
  )

  # Defines the configuration settings for the horizontal layout.
  class HorizontalLayoutConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Sets the automatic ordering of the video tiles.
    member tile_order : (AWS::ChimeSDKMediaPipelines::TileOrder | ::String), "TileOrder", converter: AWS::ChimeSDKMediaPipelines::Converters::TileOrder

    # Sets the position of horizontal tiles.
    member tile_position : (AWS::ChimeSDKMediaPipelines::HorizontalTilePosition | ::String), "TilePosition", converter: AWS::ChimeSDKMediaPipelines::Converters::HorizontalTilePosition

    # The maximum number of video tiles to display.
    member tile_count : ::Int32, "TileCount"

    # Specifies the aspect ratio of all video tiles.
    member tile_aspect_ratio : ::String, "TileAspectRatio"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::HorizontalTilePosition, HorizontalTilePosition,
    {Top, "Top", ""},
    {Bottom, "Bottom", ""},
  )

  # A structure that contains the configuration settings for an issue
  # detection task.
  class IssueDetectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the issue detection rule.
    member rule_name : ::String, "RuleName", required: true

    define_shape_methods
  end

  # A structure that contains the settings for a keyword match task.
  class KeywordMatchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the keyword match rule.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The keywords or phrases that you want to match.
    member keywords : ::Array(::String), "Keywords", required: true

    # Matches keywords or phrases on their presence or absence. If set to
    # `TRUE`, the rule matches when all the specified keywords or phrases
    # are absent. Default: `FALSE`.
    member negate : ::Bool, "Negate", default: false

    define_shape_methods
  end

  # A structure that contains the configuration settings for a Kinesis Data
  # Stream sink.
  class KinesisDataStreamSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the sink.
    member insights_target : ::String, "InsightsTarget"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " insights_target="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of an Kinesis video stream.
  #
  # **Note:**
  #
  # If a meeting uses an opt-in Region as its
  # [MediaRegion](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_CreateMeeting.html#chimesdk-meeting-chime_CreateMeeting-request-MediaRegion),
  # the KVS stream must be in that same Region. For example, if a meeting
  # uses the `af-south-1` Region, the KVS stream must also be in
  # `af-south-1`. However, if the meeting uses a Region that AWS turns on by
  # default, the KVS stream can be in any available Region, including an
  # opt-in Region. For example, if the meeting uses `ca-central-1`, the KVS
  # stream can be in `eu-west-2`, `us-east-1`, `af-south-1`, or any other
  # Region that the Amazon Chime SDK supports.
  #
  # To learn which AWS Region a meeting uses, call the
  # [GetMeeting](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_GetMeeting.html)
  # API and use the
  # [MediaRegion](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_CreateMeeting.html#chimesdk-meeting-chime_CreateMeeting-request-MediaRegion)
  # parameter from the response.
  #
  # For more information about opt-in Regions, refer to [Available
  # Regions](https://docs.aws.amazon.com/chime-sdk/latest/dg/sdk-available-regions.html)
  # in the *Amazon Chime SDK Developer Guide*, and [Specify which AWS
  # Regions your account can
  # use](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-regions.html#rande-manage-enable.html),
  # in the *AWS Account Management Reference Guide*.
  class KinesisVideoStreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services Region of the video stream.
    member region : ::String, "Region", required: true

    # The amount of time that data is retained.
    member data_retention_in_hours : ::Int32, "DataRetentionInHours"

    define_shape_methods
  end

  # The updated Kinesis video stream configuration object.
  class KinesisVideoStreamConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated time that data is retained.
    member data_retention_in_hours : ::Int32, "DataRetentionInHours"

    define_shape_methods
  end

  # The video stream pool configuration object.
  class KinesisVideoStreamPoolConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the video stream pool configuration.
    member pool_arn : ::String, "PoolArn"

    # The name of the video stream pool configuration.
    member pool_name : ::String, "PoolName"

    # The ID of the video stream pool in the configuration.
    member pool_id : ::String, "PoolId"

    # The status of the video stream pool in the configuration.
    member pool_status : (AWS::ChimeSDKMediaPipelines::KinesisVideoStreamPoolStatus | ::String), "PoolStatus", converter: AWS::ChimeSDKMediaPipelines::Converters::KinesisVideoStreamPoolStatus

    # The size of the video stream pool in the configuration.
    member pool_size : ::Int32, "PoolSize"

    # The Kinesis video stream pool configuration object.
    member stream_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamConfiguration, "StreamConfiguration"

    # The time at which the configuration was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the configuration was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pool_arn="
      io << "[REDACTED]"
      io << ", pool_name="
      @pool_name.inspect(io)
      io << ", pool_id="
      @pool_id.inspect(io)
      io << ", pool_status="
      @pool_status.inspect(io)
      io << ", pool_size="
      @pool_size.inspect(io)
      io << ", stream_configuration="
      @stream_configuration.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::KinesisVideoStreamPoolStatus, KinesisVideoStreamPoolStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of the Kinesis video stream pool.
  class KinesisVideoStreamPoolSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the video stream pool.
    member pool_name : ::String, "PoolName"

    # The ID of the video stream pool.
    member pool_id : ::String, "PoolId"

    # The ARN of the video stream pool.
    member pool_arn : ::String, "PoolArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pool_name="
      @pool_name.inspect(io)
      io << ", pool_id="
      @pool_id.inspect(io)
      io << ", pool_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure that contains the runtime settings for recording a Kinesis
  # video stream.
  class KinesisVideoStreamRecordingSourceRuntimeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The stream or streams to be recorded.
    member streams : ::Array(AWS::ChimeSDKMediaPipelines::RecordingStreamConfiguration), "Streams", required: true

    # **Required.**
    # Describes the timestamp range and timestamp origin of a range of
    # fragments in the Kinesis video stream.
    member fragment_selector : AWS::ChimeSDKMediaPipelines::FragmentSelector, "FragmentSelector", required: true

    define_shape_methods
  end

  # The runtime configuration settings for the Kinesis video stream source.
  class KinesisVideoStreamSourceRuntimeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The streams in the source runtime configuration of a Kinesis video
    # stream.
    member streams : ::Array(AWS::ChimeSDKMediaPipelines::StreamConfiguration), "Streams", required: true

    # **Required.**
    # Specifies the encoding of your input audio. Supported format: PCM
    # (only signed 16-bit little-endian audio formats, which does not
    # include WAV)
    #
    # For more information, see [Media
    # formats](https://docs.aws.amazon.com/transcribe/latest/dg/how-input.html#how-input-audio)
    # in the *Amazon Transcribe Developer Guide*.
    member media_encoding : (AWS::ChimeSDKMediaPipelines::MediaEncoding | ::String), "MediaEncoding", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaEncoding, required: true

    # **Required.**
    # The sample rate of the input audio (in hertz). Low-quality audio, such
    # as telephone audio, is typically around 8,000 Hz. High-quality audio
    # typically ranges from 16,000 Hz to 48,000 Hz. Note that the sample
    # rate you specify must match that of your audio.
    #
    # Valid Range: Minimum value of 8000. Maximum value of 48000.
    member media_sample_rate : ::Int32, "MediaSampleRate", required: true

    define_shape_methods
  end

  # The task configuration settings for the Kinesis video stream source.
  class KinesisVideoStreamSourceTaskConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the stream.
    member stream_arn : ::String, "StreamArn", required: true

    # **Required.**
    # The channel ID.
    member channel_id : ::Int32, "ChannelId", default: 0, required: true

    # The unique identifier of the fragment to begin processing.
    member fragment_number : ::String, "FragmentNumber"

    define_shape_methods
  end

  # A structure that contains the configuration settings for an AWS Lambda
  # function's data sink.
  class LambdaFunctionSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the sink.
    member insights_target : ::String, "InsightsTarget"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " insights_target="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::LayoutOption, LayoutOption,
    {GridView, "GridView", ""},
  )

  class ListMediaCapturePipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call. Valid Range:
    # 1 - 99.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListMediaCapturePipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The media pipeline objects in the list.
    member media_capture_pipelines : ::Array(AWS::ChimeSDKMediaPipelines::MediaCapturePipelineSummary), "MediaCapturePipelines"

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMediaInsightsPipelineConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListMediaInsightsPipelineConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested list of media insights pipeline configurations.
    member media_insights_pipeline_configurations : ::Array(AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfigurationSummary), "MediaInsightsPipelineConfigurations"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configurations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMediaPipelineKinesisVideoStreamPoolsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListMediaPipelineKinesisVideoStreamPoolsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of video stream pools.
    member kinesis_video_stream_pools : ::Array(AWS::ChimeSDKMediaPipelines::KinesisVideoStreamPoolSummary), "KinesisVideoStreamPools"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kinesis_video_stream_pools="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMediaPipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call. Valid Range:
    # 1 - 99.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListMediaPipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The media pipeline objects in the list.
    member media_pipelines : ::Array(AWS::ChimeSDKMediaPipelines::MediaPipelineSummary), "MediaPipelines"

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the media pipeline associated with any tags. The ARN
    # consists of the pipeline's region, resource ID, and pipeline ID.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the specified media pipeline.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::LiveConnectorMuxType, LiveConnectorMuxType,
    {AudioWithCompositedVideo, "AudioWithCompositedVideo", ""},
    {AudioWithActiveSpeakerVideo, "AudioWithActiveSpeakerVideo", ""},
  )

  # The media pipeline's RTMP configuration object.
  class LiveConnectorRTMPConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the RTMP configuration.
    member url : ::String, "Url", required: true

    # The audio channels set for the RTMP configuration
    member audio_channels : (AWS::ChimeSDKMediaPipelines::AudioChannelsOption | ::String), "AudioChannels", converter: AWS::ChimeSDKMediaPipelines::Converters::AudioChannelsOption

    # The audio sample rate set for the RTMP configuration. Default: 48000.
    member audio_sample_rate : ::String, "AudioSampleRate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", audio_channels="
      @audio_channels.inspect(io)
      io << ", audio_sample_rate="
      @audio_sample_rate.inspect(io)
      io << ">"
    end
  end

  # The media pipeline's sink configuration settings.
  class LiveConnectorSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sink configuration's sink type.
    member sink_type : (AWS::ChimeSDKMediaPipelines::LiveConnectorSinkType | ::String), "SinkType", converter: AWS::ChimeSDKMediaPipelines::Converters::LiveConnectorSinkType, required: true

    # **Required.**
    # The sink configuration's RTMP configuration settings.
    member rtmp_configuration : AWS::ChimeSDKMediaPipelines::LiveConnectorRTMPConfiguration, "RTMPConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sink_type="
      @sink_type.inspect(io)
      io << ", rtmp_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::LiveConnectorSinkType, LiveConnectorSinkType,
    {Rtmp, "RTMP", ""},
  )

  # The data source configuration object of a streaming media pipeline.
  class LiveConnectorSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source configuration's media source type.
    member source_type : (AWS::ChimeSDKMediaPipelines::LiveConnectorSourceType | ::String), "SourceType", converter: AWS::ChimeSDKMediaPipelines::Converters::LiveConnectorSourceType, required: true

    # **Required.**
    # The configuration settings of the connector pipeline.
    member chime_sdk_meeting_live_connector_configuration : AWS::ChimeSDKMediaPipelines::ChimeSdkMeetingLiveConnectorConfiguration, "ChimeSdkMeetingLiveConnectorConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_type="
      @source_type.inspect(io)
      io << ", chime_sdk_meeting_live_connector_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::LiveConnectorSourceType, LiveConnectorSourceType,
    {ChimeSdkMeeting, "ChimeSdkMeeting", ""},
  )

  # A media pipeline object consisting of an ID, source type, source ARN, a
  # sink type, a sink ARN, and a configuration object.
  class MediaCapturePipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a media pipeline.
    member media_pipeline_id : ::String, "MediaPipelineId"

    # The ARN of the media capture pipeline
    member media_pipeline_arn : ::String, "MediaPipelineArn"

    # Source type from which media artifacts are saved. You must use
    # `ChimeMeeting`.
    member source_type : (AWS::ChimeSDKMediaPipelines::MediaPipelineSourceType | ::String), "SourceType", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineSourceType

    # ARN of the source from which the media artifacts are saved.
    member source_arn : ::String, "SourceArn"

    # The status of the media pipeline.
    member status : (AWS::ChimeSDKMediaPipelines::MediaPipelineStatus | ::String), "Status", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineStatus

    # Destination type to which the media artifacts are saved. You must use
    # an S3 Bucket.
    member sink_type : (AWS::ChimeSDKMediaPipelines::MediaPipelineSinkType | ::String), "SinkType", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineSinkType

    # ARN of the destination to which the media artifacts are saved.
    member sink_arn : ::String, "SinkArn"

    # The time at which the pipeline was created, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the pipeline was updated, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The configuration for a specified media pipeline. `SourceType` must be
    # `ChimeSdkMeeting`.
    member chime_sdk_meeting_configuration : AWS::ChimeSDKMediaPipelines::ChimeSdkMeetingConfiguration, "ChimeSdkMeetingConfiguration"

    # An object that contains server side encryption parameters to be used
    # by media capture pipeline. The parameters can also be used by media
    # concatenation pipeline taking media capture pipeline as a media
    # source.
    member sse_aws_key_management_params : AWS::ChimeSDKMediaPipelines::SseAwsKeyManagementParams, "SseAwsKeyManagementParams"

    # The Amazon Resource Name (ARN) of the sink role to be used with
    # `AwsKmsKeyId` in `SseAwsKeyManagementParams`.
    member sink_iam_role_arn : ::String, "SinkIamRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_pipeline_id="
      @media_pipeline_id.inspect(io)
      io << ", media_pipeline_arn="
      @media_pipeline_arn.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_arn="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", sink_type="
      @sink_type.inspect(io)
      io << ", sink_arn="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", chime_sdk_meeting_configuration="
      io << "[REDACTED]"
      io << ", sse_aws_key_management_params="
      @sse_aws_key_management_params.inspect(io)
      io << ", sink_iam_role_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source configuration object of a media capture pipeline.
  class MediaCapturePipelineSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The media pipeline ARN in the configuration object of a media capture
    # pipeline.
    member media_pipeline_arn : ::String, "MediaPipelineArn", required: true

    # **Required.**
    # The meeting configuration settings in a media capture pipeline
    # configuration object.
    member chime_sdk_meeting_configuration : AWS::ChimeSDKMediaPipelines::ChimeSdkMeetingConcatenationConfiguration, "ChimeSdkMeetingConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_pipeline_arn="
      io << "[REDACTED]"
      io << ", chime_sdk_meeting_configuration="
      @chime_sdk_meeting_configuration.inspect(io)
      io << ">"
    end
  end

  # The summary data of a media capture pipeline.
  class MediaCapturePipelineSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the media pipeline in the summary.
    member media_pipeline_id : ::String, "MediaPipelineId"

    # The ARN of the media pipeline in the summary.
    member media_pipeline_arn : ::String, "MediaPipelineArn"

    define_shape_methods
  end

  # Concatenates audio and video data from one or more data streams.
  class MediaConcatenationPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the media pipeline being concatenated.
    member media_pipeline_id : ::String, "MediaPipelineId"

    # The ARN of the media pipeline that you specify in the
    # `SourceConfiguration` object.
    member media_pipeline_arn : ::String, "MediaPipelineArn"

    # The data sources being concatenated.
    member sources : ::Array(AWS::ChimeSDKMediaPipelines::ConcatenationSource), "Sources"

    # The data sinks of the concatenation pipeline.
    member sinks : ::Array(AWS::ChimeSDKMediaPipelines::ConcatenationSink), "Sinks"

    # The status of the concatenation pipeline.
    member status : (AWS::ChimeSDKMediaPipelines::MediaPipelineStatus | ::String), "Status", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineStatus

    # The time at which the concatenation pipeline was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the concatenation pipeline was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_pipeline_id="
      @media_pipeline_id.inspect(io)
      io << ", media_pipeline_arn="
      @media_pipeline_arn.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", sinks="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaEncoding, MediaEncoding,
    {Pcm, "pcm", ""},
  )

  # A media pipeline that streams call analytics data.
  class MediaInsightsPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a media insights pipeline.
    member media_pipeline_id : ::String, "MediaPipelineId"

    # The ARN of a media insights pipeline.
    member media_pipeline_arn : ::String, "MediaPipelineArn"

    # The ARN of a media insight pipeline's configuration settings.
    member media_insights_pipeline_configuration_arn : ::String, "MediaInsightsPipelineConfigurationArn"

    # The status of a media insights pipeline.
    member status : (AWS::ChimeSDKMediaPipelines::MediaPipelineStatus | ::String), "Status", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineStatus

    # The configuration settings for a Kinesis runtime video stream in a
    # media insights pipeline.
    member kinesis_video_stream_source_runtime_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamSourceRuntimeConfiguration, "KinesisVideoStreamSourceRuntimeConfiguration"

    # The runtime metadata of a media insights pipeline.
    member media_insights_runtime_metadata : ::Hash(::String, ::String), "MediaInsightsRuntimeMetadata"

    # The runtime configuration settings for a Kinesis recording video
    # stream in a media insights pipeline.
    member kinesis_video_stream_recording_source_runtime_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamRecordingSourceRuntimeConfiguration, "KinesisVideoStreamRecordingSourceRuntimeConfiguration"

    # The runtime configuration of the Amazon S3 bucket that stores
    # recordings in a media insights pipeline.
    member s3_recording_sink_runtime_configuration : AWS::ChimeSDKMediaPipelines::S3RecordingSinkRuntimeConfiguration, "S3RecordingSinkRuntimeConfiguration"

    # The time at which the media insights pipeline was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The statuses that the elements in a media insights pipeline can have
    # during data processing.
    member element_statuses : ::Array(AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineElementStatus), "ElementStatuses"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_pipeline_id="
      @media_pipeline_id.inspect(io)
      io << ", media_pipeline_arn="
      io << "[REDACTED]"
      io << ", media_insights_pipeline_configuration_arn="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", kinesis_video_stream_source_runtime_configuration="
      @kinesis_video_stream_source_runtime_configuration.inspect(io)
      io << ", media_insights_runtime_metadata="
      io << "[REDACTED]"
      io << ", kinesis_video_stream_recording_source_runtime_configuration="
      @kinesis_video_stream_recording_source_runtime_configuration.inspect(io)
      io << ", s3_recording_sink_runtime_configuration="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", element_statuses="
      @element_statuses.inspect(io)
      io << ">"
    end
  end

  # A structure that contains the configuration settings for a media
  # insights pipeline.
  class MediaInsightsPipelineConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the configuration.
    member media_insights_pipeline_configuration_name : ::String, "MediaInsightsPipelineConfigurationName"

    # The ARN of the configuration.
    member media_insights_pipeline_configuration_arn : ::String, "MediaInsightsPipelineConfigurationArn"

    # The ARN of the role used by the service to access Amazon Web Services
    # resources.
    member resource_access_role_arn : ::String, "ResourceAccessRoleArn"

    # Lists the rules that trigger a real-time alert.
    member real_time_alert_configuration : AWS::ChimeSDKMediaPipelines::RealTimeAlertConfiguration, "RealTimeAlertConfiguration"

    # The elements in the configuration.
    member elements : ::Array(AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfigurationElement), "Elements"

    # The ID of the configuration.
    member media_insights_pipeline_configuration_id : ::String, "MediaInsightsPipelineConfigurationId"

    # The time at which the configuration was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the configuration was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configuration_name="
      @media_insights_pipeline_configuration_name.inspect(io)
      io << ", media_insights_pipeline_configuration_arn="
      io << "[REDACTED]"
      io << ", resource_access_role_arn="
      io << "[REDACTED]"
      io << ", real_time_alert_configuration="
      @real_time_alert_configuration.inspect(io)
      io << ", elements="
      io << "[REDACTED]"
      io << ", media_insights_pipeline_configuration_id="
      @media_insights_pipeline_configuration_id.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  # An element in a media insights pipeline configuration.
  class MediaInsightsPipelineConfigurationElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The element type.
    member type_ : (AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfigurationElementType | ::String), "Type", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaInsightsPipelineConfigurationElementType, required: true

    # The analytics configuration settings for transcribing audio in a media
    # insights pipeline configuration element.
    member amazon_transcribe_call_analytics_processor_configuration : AWS::ChimeSDKMediaPipelines::AmazonTranscribeCallAnalyticsProcessorConfiguration, "AmazonTranscribeCallAnalyticsProcessorConfiguration"

    # The transcription processor configuration settings in a media insights
    # pipeline configuration element.
    member amazon_transcribe_processor_configuration : AWS::ChimeSDKMediaPipelines::AmazonTranscribeProcessorConfiguration, "AmazonTranscribeProcessorConfiguration"

    # The configuration settings for the Kinesis Data Stream Sink in a media
    # insights pipeline configuration element.
    member kinesis_data_stream_sink_configuration : AWS::ChimeSDKMediaPipelines::KinesisDataStreamSinkConfiguration, "KinesisDataStreamSinkConfiguration"

    # The configuration settings for the Amazon S3 recording bucket in a
    # media insights pipeline configuration element.
    member s3_recording_sink_configuration : AWS::ChimeSDKMediaPipelines::S3RecordingSinkConfiguration, "S3RecordingSinkConfiguration"

    # The voice analytics configuration settings in a media insights
    # pipeline configuration element.
    member voice_analytics_processor_configuration : AWS::ChimeSDKMediaPipelines::VoiceAnalyticsProcessorConfiguration, "VoiceAnalyticsProcessorConfiguration"

    # The configuration settings for the Amazon Web Services Lambda sink in
    # a media insights pipeline configuration element.
    member lambda_function_sink_configuration : AWS::ChimeSDKMediaPipelines::LambdaFunctionSinkConfiguration, "LambdaFunctionSinkConfiguration"

    # The configuration settings for an SQS queue sink in a media insights
    # pipeline configuration element.
    member sqs_queue_sink_configuration : AWS::ChimeSDKMediaPipelines::SqsQueueSinkConfiguration, "SqsQueueSinkConfiguration"

    # The configuration settings for an SNS topic sink in a media insights
    # pipeline configuration element.
    member sns_topic_sink_configuration : AWS::ChimeSDKMediaPipelines::SnsTopicSinkConfiguration, "SnsTopicSinkConfiguration"

    # The configuration settings for voice enhancement sink in a media
    # insights pipeline configuration element.
    member voice_enhancement_sink_configuration : AWS::ChimeSDKMediaPipelines::VoiceEnhancementSinkConfiguration, "VoiceEnhancementSinkConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", amazon_transcribe_call_analytics_processor_configuration="
      @amazon_transcribe_call_analytics_processor_configuration.inspect(io)
      io << ", amazon_transcribe_processor_configuration="
      @amazon_transcribe_processor_configuration.inspect(io)
      io << ", kinesis_data_stream_sink_configuration="
      io << "[REDACTED]"
      io << ", s3_recording_sink_configuration="
      io << "[REDACTED]"
      io << ", voice_analytics_processor_configuration="
      @voice_analytics_processor_configuration.inspect(io)
      io << ", lambda_function_sink_configuration="
      io << "[REDACTED]"
      io << ", sqs_queue_sink_configuration="
      io << "[REDACTED]"
      io << ", sns_topic_sink_configuration="
      io << "[REDACTED]"
      io << ", voice_enhancement_sink_configuration="
      @voice_enhancement_sink_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfigurationElementType, MediaInsightsPipelineConfigurationElementType,
    {AmazonTranscribeCallAnalyticsProcessor, "AmazonTranscribeCallAnalyticsProcessor", ""},
    {VoiceAnalyticsProcessor, "VoiceAnalyticsProcessor", ""},
    {AmazonTranscribeProcessor, "AmazonTranscribeProcessor", ""},
    {KinesisDataStreamSink, "KinesisDataStreamSink", ""},
    {LambdaFunctionSink, "LambdaFunctionSink", ""},
    {SqsQueueSink, "SqsQueueSink", ""},
    {SnsTopicSink, "SnsTopicSink", ""},
    {S3RecordingSink, "S3RecordingSink", ""},
    {VoiceEnhancementSink, "VoiceEnhancementSink", ""},
  )

  # A summary of the media insights pipeline configuration.
  class MediaInsightsPipelineConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the media insights pipeline configuration.
    member media_insights_pipeline_configuration_name : ::String, "MediaInsightsPipelineConfigurationName"

    # The ID of the media insights pipeline configuration.
    member media_insights_pipeline_configuration_id : ::String, "MediaInsightsPipelineConfigurationId"

    # The ARN of the media insights pipeline configuration.
    member media_insights_pipeline_configuration_arn : ::String, "MediaInsightsPipelineConfigurationArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configuration_name="
      @media_insights_pipeline_configuration_name.inspect(io)
      io << ", media_insights_pipeline_configuration_id="
      @media_insights_pipeline_configuration_id.inspect(io)
      io << ", media_insights_pipeline_configuration_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The status of the pipeline element.
  class MediaInsightsPipelineElementStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of status.
    member type_ : (AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfigurationElementType | ::String), "Type", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaInsightsPipelineConfigurationElementType

    # The element's status.
    member status : (AWS::ChimeSDKMediaPipelines::MediaPipelineElementStatus | ::String), "Status", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineElementStatus

    define_shape_methods
  end

  # The connector pipeline.
  class MediaLiveConnectorPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connector pipeline's data sources.
    member sources : ::Array(AWS::ChimeSDKMediaPipelines::LiveConnectorSourceConfiguration), "Sources"

    # The connector pipeline's data sinks.
    member sinks : ::Array(AWS::ChimeSDKMediaPipelines::LiveConnectorSinkConfiguration), "Sinks"

    # The connector pipeline's ID.
    member media_pipeline_id : ::String, "MediaPipelineId"

    # The connector pipeline's ARN.
    member media_pipeline_arn : ::String, "MediaPipelineArn"

    # The connector pipeline's status.
    member status : (AWS::ChimeSDKMediaPipelines::MediaPipelineStatus | ::String), "Status", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineStatus

    # The time at which the connector pipeline was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the connector pipeline was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sources="
      io << "[REDACTED]"
      io << ", sinks="
      io << "[REDACTED]"
      io << ", media_pipeline_id="
      @media_pipeline_id.inspect(io)
      io << ", media_pipeline_arn="
      @media_pipeline_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  # A pipeline consisting of a media capture, media concatenation, or
  # live-streaming pipeline.
  class MediaPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A pipeline that enables users to capture audio and video.
    member media_capture_pipeline : AWS::ChimeSDKMediaPipelines::MediaCapturePipeline, "MediaCapturePipeline"

    # The connector pipeline of the media pipeline.
    member media_live_connector_pipeline : AWS::ChimeSDKMediaPipelines::MediaLiveConnectorPipeline, "MediaLiveConnectorPipeline"

    # The media concatenation pipeline in a media pipeline.
    member media_concatenation_pipeline : AWS::ChimeSDKMediaPipelines::MediaConcatenationPipeline, "MediaConcatenationPipeline"

    # The media insights pipeline of a media pipeline.
    member media_insights_pipeline : AWS::ChimeSDKMediaPipelines::MediaInsightsPipeline, "MediaInsightsPipeline"

    # Designates a media pipeline as a media stream pipeline.
    member media_stream_pipeline : AWS::ChimeSDKMediaPipelines::MediaStreamPipeline, "MediaStreamPipeline"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_capture_pipeline="
      io << "[REDACTED]"
      io << ", media_live_connector_pipeline="
      io << "[REDACTED]"
      io << ", media_concatenation_pipeline="
      io << "[REDACTED]"
      io << ", media_insights_pipeline="
      io << "[REDACTED]"
      io << ", media_stream_pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaPipelineElementStatus, MediaPipelineElementStatus,
    {NotStarted, "NotStarted", ""},
    {NotSupported, "NotSupported", ""},
    {Initializing, "Initializing", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {Paused, "Paused", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaPipelineSinkType, MediaPipelineSinkType,
    {S3Bucket, "S3Bucket", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaPipelineSourceType, MediaPipelineSourceType,
    {ChimeSdkMeeting, "ChimeSdkMeeting", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaPipelineStatus, MediaPipelineStatus,
    {Initializing, "Initializing", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {Paused, "Paused", ""},
    {NotStarted, "NotStarted", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaPipelineStatusUpdate, MediaPipelineStatusUpdate,
    {Pause, "Pause", ""},
    {Resume, "Resume", ""},
  )

  # The summary of the media pipeline.
  class MediaPipelineSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the media pipeline in the summary.
    member media_pipeline_id : ::String, "MediaPipelineId"

    # The ARN of the media pipeline in the summary.
    member media_pipeline_arn : ::String, "MediaPipelineArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaPipelineTaskStatus, MediaPipelineTaskStatus,
    {NotStarted, "NotStarted", ""},
    {Initializing, "Initializing", ""},
    {InProgress, "InProgress", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
  )

  # Structure that contains the settings for a media stream pipeline.
  class MediaStreamPipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the media stream pipeline
    member media_pipeline_id : ::String, "MediaPipelineId"

    # The ARN of the media stream pipeline.
    member media_pipeline_arn : ::String, "MediaPipelineArn"

    # The time at which the media stream pipeline was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the media stream pipeline was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The status of the media stream pipeline.
    member status : (AWS::ChimeSDKMediaPipelines::MediaPipelineStatus | ::String), "Status", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineStatus

    # The media stream pipeline's data sources.
    member sources : ::Array(AWS::ChimeSDKMediaPipelines::MediaStreamSource), "Sources"

    # The media stream pipeline's data sinks.
    member sinks : ::Array(AWS::ChimeSDKMediaPipelines::MediaStreamSink), "Sinks"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_pipeline_id="
      @media_pipeline_id.inspect(io)
      io << ", media_pipeline_arn="
      @media_pipeline_arn.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", sinks="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaStreamPipelineSinkType, MediaStreamPipelineSinkType,
    {KinesisVideoStreamPool, "KinesisVideoStreamPool", ""},
  )

  # Structure that contains the settings for a media stream sink.
  class MediaStreamSink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Kinesis Video Stream pool returned by the
    # CreateMediaPipelineKinesisVideoStreamPool API.
    member sink_arn : ::String, "SinkArn", required: true

    # **Required.**
    # The media stream sink's type.
    member sink_type : (AWS::ChimeSDKMediaPipelines::MediaStreamPipelineSinkType | ::String), "SinkType", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaStreamPipelineSinkType, required: true

    # **Required.**
    # Specifies the number of streams that the sink can accept.
    member reserved_stream_capacity : ::Int32, "ReservedStreamCapacity", required: true

    # **Required.**
    # The media stream sink's media stream type.
    member media_stream_type : (AWS::ChimeSDKMediaPipelines::MediaStreamType | ::String), "MediaStreamType", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaStreamType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sink_arn="
      io << "[REDACTED]"
      io << ", sink_type="
      @sink_type.inspect(io)
      io << ", reserved_stream_capacity="
      @reserved_stream_capacity.inspect(io)
      io << ", media_stream_type="
      @media_stream_type.inspect(io)
      io << ">"
    end
  end

  # Structure that contains the settings for media stream sources.
  class MediaStreamSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of media stream source.
    member source_type : (AWS::ChimeSDKMediaPipelines::MediaPipelineSourceType | ::String), "SourceType", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineSourceType, required: true

    # **Required.**
    # The ARN of the meeting.
    member source_arn : ::String, "SourceArn", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_type="
      @source_type.inspect(io)
      io << ", source_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::MediaStreamType, MediaStreamType,
    {MixedAudio, "MixedAudio", ""},
    {IndividualAudio, "IndividualAudio", ""},
  )

  # The configuration object for an event concatenation pipeline.
  class MeetingEventsConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables or disables the configuration object.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsConcatenationState, required: true

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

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

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::PartialResultsStability, PartialResultsStability,
    {High, "high", ""},
    {Medium, "medium", ""},
    {Low, "low", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ParticipantRole, ParticipantRole,
    {Agent, "AGENT", ""},
    {Customer, "CUSTOMER", ""},
  )

  # Allows you to specify additional settings for your Call Analytics
  # post-call request, including output locations for your redacted
  # transcript, which IAM role to use, and which encryption key to use.
  #
  # `DataAccessRoleArn` and `OutputLocation` are required fields.
  #
  # `PostCallAnalyticsSettings` provides the same insights as a Call
  # Analytics post-call transcription. For more information, refer to
  # [Post-call analytics with real-time
  # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-post-call.html)
  # in the *Amazon Transcribe Developer Guide*.
  class PostCallAnalyticsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the Amazon S3 bucket that contains the post-call data.
    member output_location : ::String, "OutputLocation", required: true

    # **Required.**
    # The ARN of the role used by Amazon Web Services Transcribe to upload
    # your post call analysis. For more information, see [Post-call
    # analytics with real-time
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-post-call.html)
    # in the *Amazon Transcribe Developer Guide*.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The content redaction output settings for a post-call analysis task.
    member content_redaction_output : (AWS::ChimeSDKMediaPipelines::ContentRedactionOutput | ::String), "ContentRedactionOutput", converter: AWS::ChimeSDKMediaPipelines::Converters::ContentRedactionOutput

    # The ID of the KMS (Key Management Service) key used to encrypt the
    # output.
    member output_encryption_kms_key_id : ::String, "OutputEncryptionKMSKeyId"

    define_shape_methods
  end

  # Defines the configuration for a presenter-only video tile.
  class PresenterOnlyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines the position of the presenter video tile. Default: `TopRight`.
    member presenter_position : (AWS::ChimeSDKMediaPipelines::PresenterPosition | ::String), "PresenterPosition", converter: AWS::ChimeSDKMediaPipelines::Converters::PresenterPosition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::PresenterPosition, PresenterPosition,
    {TopLeft, "TopLeft", ""},
    {TopRight, "TopRight", ""},
    {BottomLeft, "BottomLeft", ""},
    {BottomRight, "BottomRight", ""},
  )

  # A structure that contains the configuration settings for real-time
  # alerts.
  class RealTimeAlertConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Turns off real-time alerts.
    member disabled : ::Bool, "Disabled", default: false

    # The rules in the alert. Rules specify the words or phrases that you
    # want to be notified about.
    member rules : ::Array(AWS::ChimeSDKMediaPipelines::RealTimeAlertRule), "Rules"

    define_shape_methods
  end

  # Specifies the words or phrases that trigger an alert.
  class RealTimeAlertRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of alert rule.
    member type_ : (AWS::ChimeSDKMediaPipelines::RealTimeAlertRuleType | ::String), "Type", converter: AWS::ChimeSDKMediaPipelines::Converters::RealTimeAlertRuleType, required: true

    # Specifies the settings for matching the keywords in a real-time alert
    # rule.
    member keyword_match_configuration : AWS::ChimeSDKMediaPipelines::KeywordMatchConfiguration, "KeywordMatchConfiguration"

    # Specifies the settings for predicting sentiment in a real-time alert
    # rule.
    member sentiment_configuration : AWS::ChimeSDKMediaPipelines::SentimentConfiguration, "SentimentConfiguration"

    # Specifies the issue detection settings for a real-time alert rule.
    member issue_detection_configuration : AWS::ChimeSDKMediaPipelines::IssueDetectionConfiguration, "IssueDetectionConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::RealTimeAlertRuleType, RealTimeAlertRuleType,
    {KeywordMatch, "KeywordMatch", ""},
    {Sentiment, "Sentiment", ""},
    {IssueDetection, "IssueDetection", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::RecordingFileFormat, RecordingFileFormat,
    {Wav, "Wav", ""},
    {Opus, "Opus", ""},
  )

  # A structure that holds the settings for recording media.
  class RecordingStreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the recording stream.
    member stream_arn : ::String, "StreamArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::ResolutionOption, ResolutionOption,
    {Hd, "HD", ""},
    {Fhd, "FHD", ""},
  )

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The request exceeds the resource limit.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The configuration settings for the S3 bucket.
  class S3BucketSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination URL of the S3 bucket.
    member destination : ::String, "Destination", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The structure that holds the settings for transmitting media to the
  # Amazon S3 bucket. These values are used as defaults if
  # `S3RecordingSinkRuntimeConfiguration` is not specified.
  class S3RecordingSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default URI of the Amazon S3 bucket used as the recording sink.
    member destination : ::String, "Destination"

    # The default file format for the media files sent to the Amazon S3
    # bucket.
    member recording_file_format : (AWS::ChimeSDKMediaPipelines::RecordingFileFormat | ::String), "RecordingFileFormat", converter: AWS::ChimeSDKMediaPipelines::Converters::RecordingFileFormat

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination="
      io << "[REDACTED]"
      io << ", recording_file_format="
      @recording_file_format.inspect(io)
      io << ">"
    end
  end

  # A structure that holds the settings for transmitting media files to the
  # Amazon S3 bucket. If specified, the settings in this structure override
  # any settings in `S3RecordingSinkConfiguration`.
  class S3RecordingSinkRuntimeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URI of the S3 bucket used as the sink.
    member destination : ::String, "Destination", required: true

    # **Required.**
    # The file format for the media files sent to the Amazon S3 bucket.
    member recording_file_format : (AWS::ChimeSDKMediaPipelines::RecordingFileFormat | ::String), "RecordingFileFormat", converter: AWS::ChimeSDKMediaPipelines::Converters::RecordingFileFormat, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination="
      io << "[REDACTED]"
      io << ", recording_file_format="
      @recording_file_format.inspect(io)
      io << ">"
    end
  end

  # The video streams for a specified media pipeline. The total number of
  # video streams can't exceed 25.
  class SelectedVideoStreams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The attendee IDs of the streams selected for a media pipeline.
    member attendee_ids : ::Array(::String), "AttendeeIds"

    # The external user IDs of the streams selected for a media pipeline.
    member external_user_ids : ::Array(::String), "ExternalUserIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attendee_ids="
      @attendee_ids.inspect(io)
      io << ", external_user_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure that contains the configuration settings for a sentiment
  # analysis task.
  class SentimentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule in the sentiment configuration.
    member rule_name : ::String, "RuleName", required: true

    # **Required.**
    # The type of sentiment, `POSITIVE`, `NEGATIVE`, or `NEUTRAL`.
    member sentiment_type : (AWS::ChimeSDKMediaPipelines::SentimentType | ::String), "SentimentType", converter: AWS::ChimeSDKMediaPipelines::Converters::SentimentType, required: true

    # **Required.**
    # Specifies the analysis interval.
    member time_period : ::Int32, "TimePeriod", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::SentimentType, SentimentType,
    {Negative, "NEGATIVE", ""},
  )

  struct ServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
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

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The service is currently unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # The configuration settings for the SNS topic sink.
  class SnsTopicSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the SNS sink.
    member insights_target : ::String, "InsightsTarget"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " insights_target="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Source configuration for a specified media pipeline.
  class SourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The selected video streams for a specified media pipeline. The number
    # of video streams can't exceed 25.
    member selected_video_streams : AWS::ChimeSDKMediaPipelines::SelectedVideoStreams, "SelectedVideoStreams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " selected_video_streams="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A representation of an asynchronous request to perform speaker search
  # analysis on a media insights pipeline.
  class SpeakerSearchTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The speaker search task ID.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId"

    # The status of the speaker search task.
    member speaker_search_task_status : (AWS::ChimeSDKMediaPipelines::MediaPipelineTaskStatus | ::String), "SpeakerSearchTaskStatus", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineTaskStatus

    # The time at which a speaker search task was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which a speaker search task was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The configuration settings for the SQS sink.
  class SqsQueueSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the SQS sink.
    member insights_target : ::String, "InsightsTarget"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " insights_target="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains server side encryption parameters to be used by media capture
  # pipeline. The parameters can also be used by media concatenation
  # pipeline taking media capture pipeline as a media source.
  class SseAwsKeyManagementParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The KMS key you want to use to encrypt your media pipeline output.
    # Decryption is required for concatenation pipeline. If using a key
    # located in the current Amazon Web Services account, you can specify
    # your KMS key in one of four ways:
    #
    # - Use the KMS key ID itself. For example,
    #   `1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Use an alias for the KMS key ID. For example, `alias/ExampleAlias`.
    # - Use the Amazon Resource Name (ARN) for the KMS key ID. For example,
    #   `arn:aws:kms:region:account-ID:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Use the ARN for the KMS key alias. For example,
    #   `arn:aws:kms:region:account-ID:alias/ExampleAlias`.
    #
    # If using a key located in a different Amazon Web Services account than
    # the current Amazon Web Services account, you can specify your KMS key
    # in one of two ways:
    #
    # - Use the ARN for the KMS key ID. For example,
    #   `arn:aws:kms:region:account-ID:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Use the ARN for the KMS key alias. For example,
    #   `arn:aws:kms:region:account-ID:alias/ExampleAlias`.
    #
    # If you don't specify an encryption key, your output is encrypted with
    # the default Amazon S3 key (SSE-S3).
    #
    # Note that the role specified in the `SinkIamRoleArn` request parameter
    # must have permission to use the specified KMS key.
    member aws_kms_key_id : ::String, "AwsKmsKeyId", required: true

    # Base64-encoded string of a UTF-8 encoded JSON, which contains the
    # encryption context as non-secret key-value pair known as encryption
    # context pairs, that provides an added layer of security for your data.
    # For more information, see [KMS encryption
    # context](https://docs.aws.amazon.com/kms/latest/developerguide/encrypt_context.html)
    # and [Asymmetric keys in
    # KMS](https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html)
    # in the *Key Management Service Developer Guide*.
    member aws_kms_encryption_context : ::String, "AwsKmsEncryptionContext"

    define_shape_methods
  end

  class StartSpeakerSearchTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be updated. Valid values
    # include the ID and ARN of the media insights pipeline.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The ARN of the voice profile domain that will store the voice profile.
    member voice_profile_domain_arn : ::String, "VoiceProfileDomainArn", required: true

    # The task configuration for the Kinesis video stream source of the
    # media insights pipeline.
    member kinesis_video_stream_source_task_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamSourceTaskConfiguration, "KinesisVideoStreamSourceTaskConfiguration"

    # The unique identifier for the client request. Use a different token
    # for different speaker search tasks.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", voice_profile_domain_arn="
      io << "[REDACTED]"
      io << ", kinesis_video_stream_source_task_configuration="
      @kinesis_video_stream_source_task_configuration.inspect(io)
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartSpeakerSearchTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the speaker search task.
    member speaker_search_task : AWS::ChimeSDKMediaPipelines::SpeakerSearchTask, "SpeakerSearchTask"

    define_shape_methods
  end

  class StartVoiceToneAnalysisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be updated. Valid values
    # include the ID and ARN of the media insights pipeline.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The language code.
    member language_code : (AWS::ChimeSDKMediaPipelines::VoiceAnalyticsLanguageCode | ::String), "LanguageCode", converter: AWS::ChimeSDKMediaPipelines::Converters::VoiceAnalyticsLanguageCode, required: true

    # The task configuration for the Kinesis video stream source of the
    # media insights pipeline.
    member kinesis_video_stream_source_task_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamSourceTaskConfiguration, "KinesisVideoStreamSourceTaskConfiguration"

    # The unique identifier for the client request. Use a different token
    # for different voice tone analysis tasks.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", kinesis_video_stream_source_task_configuration="
      @kinesis_video_stream_source_task_configuration.inspect(io)
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartVoiceToneAnalysisTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the voice tone analysis task.
    member voice_tone_analysis_task : AWS::ChimeSDKMediaPipelines::VoiceToneAnalysisTask, "VoiceToneAnalysisTask"

    define_shape_methods
  end

  class StopSpeakerSearchTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be updated. Valid values
    # include the ID and ARN of the media insights pipeline.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The speaker search task ID.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "SpeakerSearchTaskId"}

    define_shape_methods
  end

  class StopVoiceToneAnalysisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be updated. Valid values
    # include the ID and ARN of the media insights pipeline.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The ID of the voice tone analysis task.
    member voice_tone_analysis_task_id : ::String, "VoiceToneAnalysisTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceToneAnalysisTaskId"}

    define_shape_methods
  end

  # Defines a streaming channel.
  class StreamChannelDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of channels in a streaming channel.
    member number_of_channels : ::Int32, "NumberOfChannels", required: true

    # The definitions of the channels in a streaming channel.
    member channel_definitions : ::Array(AWS::ChimeSDKMediaPipelines::ChannelDefinition), "ChannelDefinitions"

    define_shape_methods
  end

  # The configuration settings for a stream.
  class StreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the stream.
    member stream_arn : ::String, "StreamArn", required: true

    # **Required.**
    # The streaming channel definition in the stream configuration.
    member stream_channel_definition : AWS::ChimeSDKMediaPipelines::StreamChannelDefinition, "StreamChannelDefinition", required: true

    # The unique identifier of the fragment to begin processing.
    member fragment_number : ::String, "FragmentNumber"

    define_shape_methods
  end

  # A key/value pair that grants users access to meeting resources.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key half of a tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value half of a tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the media pipeline associated with any tags. The ARN
    # consists of the pipeline's endpoint region, resource ID, and pipeline
    # ID.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tags associated with the specified media pipeline.
    member tags : ::Array(AWS::ChimeSDKMediaPipelines::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottledClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The client exceeded its request rate limit.
  class ThrottledClientException < ServiceError
    json_error ThrottledClientExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::TileOrder, TileOrder,
    {JoinSequence, "JoinSequence", ""},
    {SpeakerSequence, "SpeakerSequence", ""},
  )

  # The range of timestamps to return.
  class TimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The starting timestamp for the specified range.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ending timestamp for the specified range.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The configuration object for concatenating transcription messages.
  class TranscriptionMessagesConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables or disables the configuration object.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsConcatenationState, required: true

    define_shape_methods
  end

  struct UnauthorizedClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKMediaPipelines::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKMediaPipelines::Converters::ErrorCode

    member message : ::String, "Message"

    # The request ID associated with the call responsible for the exception.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The client is not currently authorized to make the request.
  class UnauthorizedClientException < ServiceError
    json_error UnauthorizedClientExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the pipeline that you want to untag.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The key/value pairs in the tag that you want to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMediaInsightsPipelineConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the resource to be updated. Valid values
    # include the name and ARN of the media insights pipeline configuration.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The ARN of the role used by the service to access Amazon Web Services
    # resources.
    member resource_access_role_arn : ::String, "ResourceAccessRoleArn", required: true

    # The configuration settings for real-time alerts for the media insights
    # pipeline.
    member real_time_alert_configuration : AWS::ChimeSDKMediaPipelines::RealTimeAlertConfiguration, "RealTimeAlertConfiguration"

    # **Required.**
    # The elements in the request, such as a processor for Amazon Transcribe
    # or a sink for a Kinesis Data Stream..
    member elements : ::Array(AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfigurationElement), "Elements", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", resource_access_role_arn="
      io << "[REDACTED]"
      io << ", real_time_alert_configuration="
      @real_time_alert_configuration.inspect(io)
      io << ", elements="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMediaInsightsPipelineConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated configuration settings.
    member media_insights_pipeline_configuration : AWS::ChimeSDKMediaPipelines::MediaInsightsPipelineConfiguration, "MediaInsightsPipelineConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_insights_pipeline_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMediaInsightsPipelineStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the resource to be updated. Valid values
    # include the ID and ARN of the media insights pipeline.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The requested status of the media insights pipeline.
    member update_status : (AWS::ChimeSDKMediaPipelines::MediaPipelineStatusUpdate | ::String), "UpdateStatus", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineStatusUpdate, required: true

    define_shape_methods
  end

  class UpdateMediaPipelineKinesisVideoStreamPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the requested resource. Valid values include
    # the name and ARN of the media pipeline Kinesis Video Stream pool.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The configuration settings for the video stream.
    member stream_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamConfigurationUpdate, "StreamConfiguration"

    define_shape_methods
  end

  class UpdateMediaPipelineKinesisVideoStreamPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The video stream pool configuration object.
    member kinesis_video_stream_pool_configuration : AWS::ChimeSDKMediaPipelines::KinesisVideoStreamPoolConfiguration, "KinesisVideoStreamPoolConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kinesis_video_stream_pool_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines the configuration settings for a vertical layout.
  class VerticalLayoutConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Sets the automatic ordering of the video tiles.
    member tile_order : (AWS::ChimeSDKMediaPipelines::TileOrder | ::String), "TileOrder", converter: AWS::ChimeSDKMediaPipelines::Converters::TileOrder

    # Sets the position of vertical tiles.
    member tile_position : (AWS::ChimeSDKMediaPipelines::VerticalTilePosition | ::String), "TilePosition", converter: AWS::ChimeSDKMediaPipelines::Converters::VerticalTilePosition

    # The maximum number of tiles to display.
    member tile_count : ::Int32, "TileCount"

    # Sets the aspect ratio of the video tiles, such as 16:9.
    member tile_aspect_ratio : ::String, "TileAspectRatio"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::VerticalTilePosition, VerticalTilePosition,
    {Left, "Left", ""},
    {Right, "Right", ""},
  )

  # The video artifact configuration object.
  class VideoArtifactsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the video artifact is enabled or disabled.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsState, required: true

    # The MUX type of the video artifact configuration object.
    member mux_type : (AWS::ChimeSDKMediaPipelines::VideoMuxType | ::String), "MuxType", converter: AWS::ChimeSDKMediaPipelines::Converters::VideoMuxType

    define_shape_methods
  end

  # Defines the settings for a video tile.
  class VideoAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Sets the corner radius of all video tiles.
    member corner_radius : ::Int32, "CornerRadius"

    # Defines the border color of all video tiles.
    member border_color : (AWS::ChimeSDKMediaPipelines::BorderColor | ::String), "BorderColor", converter: AWS::ChimeSDKMediaPipelines::Converters::BorderColor

    # Defines the highlight color for the active video tile.
    member highlight_color : (AWS::ChimeSDKMediaPipelines::HighlightColor | ::String), "HighlightColor", converter: AWS::ChimeSDKMediaPipelines::Converters::HighlightColor

    # Defines the border thickness for all video tiles.
    member border_thickness : ::Int32, "BorderThickness"

    define_shape_methods
  end

  # The configuration object of a video concatenation pipeline.
  class VideoConcatenationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables or disables the configuration object.
    member state : (AWS::ChimeSDKMediaPipelines::ArtifactsConcatenationState | ::String), "State", converter: AWS::ChimeSDKMediaPipelines::Converters::ArtifactsConcatenationState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::VideoMuxType, VideoMuxType,
    {VideoOnly, "VideoOnly", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::VocabularyFilterMethod, VocabularyFilterMethod,
    {Remove, "remove", ""},
    {Mask, "mask", ""},
    {Tag, "tag", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::VoiceAnalyticsConfigurationStatus, VoiceAnalyticsConfigurationStatus,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKMediaPipelines::VoiceAnalyticsLanguageCode, VoiceAnalyticsLanguageCode,
    {EnUs, "en-US", ""},
  )

  # The configuration settings for a voice analytics processor.
  class VoiceAnalyticsProcessorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the speaker search task.
    member speaker_search_status : (AWS::ChimeSDKMediaPipelines::VoiceAnalyticsConfigurationStatus | ::String), "SpeakerSearchStatus", converter: AWS::ChimeSDKMediaPipelines::Converters::VoiceAnalyticsConfigurationStatus

    # The status of the voice tone analysis task.
    member voice_tone_analysis_status : (AWS::ChimeSDKMediaPipelines::VoiceAnalyticsConfigurationStatus | ::String), "VoiceToneAnalysisStatus", converter: AWS::ChimeSDKMediaPipelines::Converters::VoiceAnalyticsConfigurationStatus

    define_shape_methods
  end

  # A static structure that contains the configuration data for a
  # `VoiceEnhancementSinkConfiguration` element.
  class VoiceEnhancementSinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Disables the `VoiceEnhancementSinkConfiguration` element.
    member disabled : ::Bool, "Disabled", default: false

    define_shape_methods
  end

  # A representation of an asynchronous request to perform voice tone
  # analysis on a media insights pipeline.
  class VoiceToneAnalysisTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the voice tone analysis task.
    member voice_tone_analysis_task_id : ::String, "VoiceToneAnalysisTaskId"

    # The status of a voice tone analysis task.
    member voice_tone_analysis_task_status : (AWS::ChimeSDKMediaPipelines::MediaPipelineTaskStatus | ::String), "VoiceToneAnalysisTaskStatus", converter: AWS::ChimeSDKMediaPipelines::Converters::MediaPipelineTaskStatus

    # The time at which a voice tone analysis task was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which a voice tone analysis task was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end
end
