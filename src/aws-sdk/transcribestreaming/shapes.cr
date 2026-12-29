require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::TranscribeStreaming
  # A list of possible alternative transcriptions for the input audio. Each
  # alternative may contain one or more of `Items`, `Entities`, or
  # `Transcript`.
  class Alternative
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains transcribed text.
    member transcript : ::String, "Transcript"

    # Contains words, phrases, or punctuation marks in your transcription
    # output.
    member items : ::Array(AWS::TranscribeStreaming::Item), "Items"

    # Contains entities identified as personally identifiable information
    # (PII) in your transcription output.
    member entities : ::Array(AWS::TranscribeStreaming::Entity), "Entities"

    define_shape_methods
  end

  # A wrapper for your audio chunks. Your audio stream consists of one or
  # more audio events, which consist of one or more audio chunks.
  #
  # For more information, see [Event stream
  # encoding](https://docs.aws.amazon.com/transcribe/latest/dg/event-stream.html).
  class AudioEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An audio blob containing the next segment of audio from your
    # application, with a maximum duration of 1 second. The maximum size in
    # bytes varies based on audio properties.
    #
    # Find recommended size in [Transcribing streaming best
    # practices](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#best-practices).
    #
    # Size calculation: `Duration (s) * Sample Rate (Hz) * Number of
    # Channels * 2 (Bytes per Sample)`
    #
    # For example, a 1-second chunk of 16 kHz, 2-channel, 16-bit audio would
    # be `1 * 16000 * 2 * 2 = 64000 bytes`.
    #
    # For 8 kHz, 1-channel, 16-bit audio, a 1-second chunk would be `1 *
    # 8000 * 1 * 2 = 16000 bytes`.
    member audio_chunk : ::Bytes, "AudioChunk", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # An encoded stream of audio blobs. Audio streams are encoded as either
  # HTTP/2 or WebSocket data frames.
  #
  # For more information, see [Transcribing streaming
  # audio](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html).
  module AudioStream
    module Readers
      define_variant_readers(
        {as_audio_event, Variants::AudioEvent, AWS::TranscribeStreaming::AudioEvent},
        {as_configuration_event, Variants::ConfigurationEvent, AWS::TranscribeStreaming::ConfigurationEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A blob of audio from your application. Your audio stream consists of
      # one or more audio events.
      #
      # For more information, see [Event stream
      # encoding](https://docs.aws.amazon.com/transcribe/latest/dg/event-stream.html).
      class AudioEvent
        getter value : AWS::TranscribeStreaming::AudioEvent

        def initialize(@value : AWS::TranscribeStreaming::AudioEvent)
        end

        include Readers
        override_variant_reader(as_audio_event, AWS::TranscribeStreaming::AudioEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::AudioEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains audio channel definitions and post-call analytics settings.
      class ConfigurationEvent
        getter value : AWS::TranscribeStreaming::ConfigurationEvent

        def initialize(@value : AWS::TranscribeStreaming::ConfigurationEvent)
        end

        include Readers
        override_variant_reader(as_configuration_event, AWS::TranscribeStreaming::ConfigurationEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ConfigurationEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AudioEvent | Variants::ConfigurationEvent | Unknown

    define_variant_factories(
      {audio_event, AudioEvent, AWS::TranscribeStreaming::AudioEvent},
      {configuration_event, ConfigurationEvent, AWS::TranscribeStreaming::ConfigurationEvent},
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
                 when "AudioEvent"         then Variants::AudioEvent.new(pull)
                 when "ConfigurationEvent" then Variants::ConfigurationEvent.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AudioStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AudioStream",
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
              in Variants::AudioEvent         then "AudioEvent"
              in Variants::ConfigurationEvent then "ConfigurationEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TranscribeStreaming::AudioStream::Unknown"))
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
        pull.read_array { arr << ::AWS::TranscribeStreaming::AudioStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TranscribeStreaming::AudioStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TranscribeStreaming::AudioStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TranscribeStreaming::AudioStream.to_json(__v, json) } }
        end
      end
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more arguments to the `StartStreamTranscription`,
  # `StartMedicalStreamTranscription`, or
  # `StartCallAnalyticsStreamTranscription` operation was not valid. For
  # example, `MediaEncoding` or `LanguageCode` used unsupported values.
  # Check the specified parameters and try your request again.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # Contains entities identified as personally identifiable information
  # (PII) in your transcription output, along with various associated
  # attributes. Examples include category, confidence score, content, type,
  # and start and end times.
  class CallAnalyticsEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds, from the beginning of the audio stream to
    # the start of the identified entity.
    member begin_offset_millis : ::Int64, "BeginOffsetMillis"

    # The time, in milliseconds, from the beginning of the audio stream to
    # the end of the identified entity.
    member end_offset_millis : ::Int64, "EndOffsetMillis"

    # The category of information identified. For example, `PII`.
    member category : ::String, "Category"

    # The type of PII identified. For example, `NAME` or
    # `CREDIT_DEBIT_NUMBER`.
    member type_ : ::String, "Type"

    # The word or words that represent the identified entity.
    member content : ::String, "Content"

    # The confidence score associated with the identification of an entity
    # in your transcript.
    #
    # Confidence scores are values between 0 and 1. A larger value indicates
    # a higher probability that the identified entity correctly matches the
    # entity spoken in your media.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A word, phrase, or punctuation mark in your Call Analytics transcription
  # output, along with various associated attributes, such as confidence
  # score, type, and start and end times.
  class CallAnalyticsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds, from the beginning of the audio stream to
    # the start of the identified item.
    member begin_offset_millis : ::Int64, "BeginOffsetMillis"

    # The time, in milliseconds, from the beginning of the audio stream to
    # the end of the identified item.
    member end_offset_millis : ::Int64, "EndOffsetMillis"

    # The type of item identified. Options are: `PRONUNCIATION` (spoken
    # words) and `PUNCTUATION`.
    member type_ : (AWS::TranscribeStreaming::ItemType | ::String), "Type", converter: AWS::TranscribeStreaming::Converters::ItemType

    # The word or punctuation that was transcribed.
    member content : ::String, "Content"

    # The confidence score associated with a word or phrase in your
    # transcript.
    #
    # Confidence scores are values between 0 and 1. A larger value indicates
    # a higher probability that the identified item correctly matches the
    # item spoken in your media.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter

    # Indicates whether the specified item matches a word in the vocabulary
    # filter included in your Call Analytics request. If `true`, there is a
    # vocabulary filter match.
    member vocabulary_filter_match : ::Bool, "VocabularyFilterMatch", default: false

    # If partial result stabilization is enabled, `Stable` indicates whether
    # the specified item is stable (`true`) or if it may change when the
    # segment is complete (`false`).
    member stable : ::Bool, "Stable"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::CallAnalyticsLanguageCode, CallAnalyticsLanguageCode,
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

  # The language code that represents the language identified in your audio,
  # including the associated confidence score.
  class CallAnalyticsLanguageWithScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The language code of the identified language.
    member language_code : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String), "LanguageCode", converter: AWS::TranscribeStreaming::Converters::CallAnalyticsLanguageCode

    # The confidence score associated with the identified language code.
    # Confidence scores are values between zero and one; larger values
    # indicate a higher confidence in the identified language.
    member score : ::Float64, "Score", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Contains detailed information about your real-time Call Analytics session.
  # These details are provided in the `UtteranceEvent` and `CategoryEvent`
  # objects.
  module CallAnalyticsTranscriptResultStream
    module Readers
      define_variant_readers(
        {as_utterance_event, Variants::UtteranceEvent, AWS::TranscribeStreaming::UtteranceEvent},
        {as_category_event, Variants::CategoryEvent, AWS::TranscribeStreaming::CategoryEvent},
        {as_bad_request_exception, Variants::BadRequestException, AWS::TranscribeStreaming::BadRequestException},
        {as_limit_exceeded_exception, Variants::LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
        {as_internal_failure_exception, Variants::InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
        {as_conflict_exception, Variants::ConflictException, AWS::TranscribeStreaming::ConflictException},
        {as_service_unavailable_exception, Variants::ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains set of transcription results from one or more audio segments,
      # along with additional information per your request parameters. This
      # can include information relating to channel definitions, partial
      # result stabilization, sentiment, issue detection, and other
      # transcription-related data.
      class UtteranceEvent
        getter value : AWS::TranscribeStreaming::UtteranceEvent

        def initialize(@value : AWS::TranscribeStreaming::UtteranceEvent)
        end

        include Readers
        override_variant_reader(as_utterance_event, AWS::TranscribeStreaming::UtteranceEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::UtteranceEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information on matched categories that were used to generate
      # real-time supervisor alerts.
      class CategoryEvent
        getter value : AWS::TranscribeStreaming::CategoryEvent

        def initialize(@value : AWS::TranscribeStreaming::CategoryEvent)
        end

        include Readers
        override_variant_reader(as_category_event, AWS::TranscribeStreaming::CategoryEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::CategoryEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class BadRequestException
        getter value : AWS::TranscribeStreaming::BadRequestException

        def initialize(@value : AWS::TranscribeStreaming::BadRequestException)
        end

        include Readers
        override_variant_reader(as_bad_request_exception, AWS::TranscribeStreaming::BadRequestException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::BadRequestException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class LimitExceededException
        getter value : AWS::TranscribeStreaming::LimitExceededException

        def initialize(@value : AWS::TranscribeStreaming::LimitExceededException)
        end

        include Readers
        override_variant_reader(as_limit_exceeded_exception, AWS::TranscribeStreaming::LimitExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::LimitExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalFailureException
        getter value : AWS::TranscribeStreaming::InternalFailureException

        def initialize(@value : AWS::TranscribeStreaming::InternalFailureException)
        end

        include Readers
        override_variant_reader(as_internal_failure_exception, AWS::TranscribeStreaming::InternalFailureException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::InternalFailureException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConflictException
        getter value : AWS::TranscribeStreaming::ConflictException

        def initialize(@value : AWS::TranscribeStreaming::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::TranscribeStreaming::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ServiceUnavailableException
        getter value : AWS::TranscribeStreaming::ServiceUnavailableException

        def initialize(@value : AWS::TranscribeStreaming::ServiceUnavailableException)
        end

        include Readers
        override_variant_reader(as_service_unavailable_exception, AWS::TranscribeStreaming::ServiceUnavailableException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ServiceUnavailableException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UtteranceEvent | Variants::CategoryEvent | Variants::BadRequestException | Variants::LimitExceededException | Variants::InternalFailureException | Variants::ConflictException | Variants::ServiceUnavailableException | Unknown

    define_variant_factories(
      {utterance_event, UtteranceEvent, AWS::TranscribeStreaming::UtteranceEvent},
      {category_event, CategoryEvent, AWS::TranscribeStreaming::CategoryEvent},
      {bad_request_exception, BadRequestException, AWS::TranscribeStreaming::BadRequestException},
      {limit_exceeded_exception, LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
      {internal_failure_exception, InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
      {conflict_exception, ConflictException, AWS::TranscribeStreaming::ConflictException},
      {service_unavailable_exception, ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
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
                 when "UtteranceEvent"              then Variants::UtteranceEvent.new(pull)
                 when "CategoryEvent"               then Variants::CategoryEvent.new(pull)
                 when "BadRequestException"         then Variants::BadRequestException.new(pull)
                 when "LimitExceededException"      then Variants::LimitExceededException.new(pull)
                 when "InternalFailureException"    then Variants::InternalFailureException.new(pull)
                 when "ConflictException"           then Variants::ConflictException.new(pull)
                 when "ServiceUnavailableException" then Variants::ServiceUnavailableException.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CallAnalyticsTranscriptResultStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CallAnalyticsTranscriptResultStream",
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
              in Variants::UtteranceEvent              then "UtteranceEvent"
              in Variants::CategoryEvent               then "CategoryEvent"
              in Variants::BadRequestException         then "BadRequestException"
              in Variants::LimitExceededException      then "LimitExceededException"
              in Variants::InternalFailureException    then "InternalFailureException"
              in Variants::ConflictException           then "ConflictException"
              in Variants::ServiceUnavailableException then "ServiceUnavailableException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TranscribeStreaming::CallAnalyticsTranscriptResultStream::Unknown"))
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
        pull.read_array { arr << ::AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream.to_json(__v, json) } }
        end
      end
    end
  end

  # Provides information on any `TranscriptFilterType` categories that
  # matched your transcription output. Matches are identified for each
  # segment upon completion of that segment.
  class CategoryEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the categories that were matched in your audio segment.
    member matched_categories : ::Array(::String), "MatchedCategories"

    # Contains information about the matched categories, including category
    # names and timestamps.
    member matched_details : ::Hash(::String, AWS::TranscribeStreaming::PointsOfInterest), "MatchedDetails"

    define_shape_methods
  end

  # Makes it possible to specify which speaker is on which audio channel.
  # For example, if your agent is the first participant to speak, you would
  # set `ChannelId` to `0` (to indicate the first channel) and
  # `ParticipantRole` to `AGENT` (to indicate that it's the agent speaking).
  class ChannelDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the audio channel you want to define.
    member channel_id : ::Int32, "ChannelId", default: 0, required: true

    # **Required.**
    # Specify the speaker you want to define. Omitting this parameter is
    # equivalent to specifying both participants.
    member participant_role : (AWS::TranscribeStreaming::ParticipantRole | ::String), "ParticipantRole", converter: AWS::TranscribeStreaming::Converters::ParticipantRole, required: true

    define_shape_methods
  end

  # Provides the location, using character count, in your transcript where a
  # match is identified. For example, the location of an issue or a category
  # match within a segment.
  class CharacterOffsets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the character count of the first character where a match is
    # identified. For example, the first character associated with an issue
    # or a category match in a segment transcript.
    member begin_ : ::Int32, "Begin"

    # Provides the character count of the last character where a match is
    # identified. For example, the last character associated with an issue
    # or a category match in a segment transcript.
    member end_ : ::Int32, "End"

    define_shape_methods
  end

  # The details for clinical note generation, including status, and output
  # locations for clinical note and aggregated transcript if the analytics
  # completed, or failure reason if the analytics failed.
  class ClinicalNoteGenerationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Holds the Amazon S3 URI for the output Clinical Note.
    member clinical_note_output_location : ::String, "ClinicalNoteOutputLocation"

    # Holds the Amazon S3 URI for the output Transcript.
    member transcript_output_location : ::String, "TranscriptOutputLocation"

    # The status of the clinical note generation.
    #
    # Possible Values:
    #
    # - `IN_PROGRESS`
    # - `FAILED`
    # - `COMPLETED`
    #
    # After audio streaming finishes, and you send a
    # `MedicalScribeSessionControlEvent` event (with END_OF_SESSION as the
    # Type), the status is set to `IN_PROGRESS`. If the status is
    # `COMPLETED`, the analytics completed successfully, and you can find
    # the results at the locations specified in `ClinicalNoteOutputLocation`
    # and `TranscriptOutputLocation`. If the status is `FAILED`,
    # `FailureReason` provides details about the failure.
    member status : (AWS::TranscribeStreaming::ClinicalNoteGenerationStatus | ::String), "Status", converter: AWS::TranscribeStreaming::Converters::ClinicalNoteGenerationStatus

    # If `ClinicalNoteGenerationResult` is `FAILED`, information about why
    # it failed.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  # The output configuration for aggregated transcript and clinical note
  # generation.
  class ClinicalNoteGenerationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket where you want the output of Amazon
    # Web Services HealthScribe post-stream analytics stored. Don't include
    # the `S3://` prefix of the specified bucket.
    #
    # HealthScribe outputs transcript and clinical note files under the
    # prefix:
    # `S3://$output-bucket-name/healthscribe-streaming/session-id/post-stream-analytics/clinical-notes`
    #
    # The role `ResourceAccessRoleArn` specified in the
    # `MedicalScribeConfigurationEvent` must have permission to use the
    # specified location. You can change Amazon S3 permissions using the
    # [Amazon Web Services Management
    # Console](https://console.aws.amazon.com/s3). See also [Permissions
    # Required for IAM User
    # Roles](https://docs.aws.amazon.com/transcribe/latest/dg/security_iam_id-based-policy-examples.html#auth-role-iam-user)
    # .
    member output_bucket_name : ::String, "OutputBucketName", required: true

    # Specify one of the following templates to use for the clinical note
    # summary. The default is `HISTORY_AND_PHYSICAL`.
    #
    # - HISTORY_AND_PHYSICAL: Provides summaries for key sections of the
    #   clinical documentation. Examples of sections include Chief
    #   Complaint, History of Present Illness, Review of Systems, Past
    #   Medical History, Assessment, and Plan.
    # - GIRPP: Provides summaries based on the patients progress toward
    #   goals. Examples of sections include Goal, Intervention, Response,
    #   Progress, and Plan.
    # - BIRP: Focuses on the patient's behavioral patterns and responses.
    #   Examples of sections include Behavior, Intervention, Response, and
    #   Plan.
    # - SIRP: Emphasizes the situational context of therapy. Examples of
    #   sections include Situation, Intervention, Response, and Plan.
    # - DAP: Provides a simplified format for clinical documentation.
    #   Examples of sections include Data, Assessment, and Plan.
    # - BEHAVIORAL_SOAP: Behavioral health focused documentation format.
    #   Examples of sections include Subjective, Objective, Assessment, and
    #   Plan.
    # - PHYSICAL_SOAP: Physical health focused documentation format.
    #   Examples of sections include Subjective, Objective, Assessment, and
    #   Plan.
    member note_template : (AWS::TranscribeStreaming::MedicalScribeNoteTemplate | ::String), "NoteTemplate", converter: AWS::TranscribeStreaming::Converters::MedicalScribeNoteTemplate

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::ClinicalNoteGenerationStatus, ClinicalNoteGenerationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Allows you to set audio channel definitions and post-call analytics
  # settings.
  class ConfigurationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates which speaker is on which audio channel.
    member channel_definitions : ::Array(AWS::TranscribeStreaming::ChannelDefinition), "ChannelDefinitions"

    # Provides additional optional settings for your Call Analytics
    # post-call request, including encryption and output locations for your
    # redacted transcript.
    #
    # `PostCallAnalyticsSettings` provides you with the same insights as a
    # Call Analytics post-call transcription. Refer to [Post-call
    # analytics](https://docs.aws.amazon.com/transcribe/latest/dg/tca-post-call.html)
    # for more information on this feature.
    member post_call_analytics_settings : AWS::TranscribeStreaming::PostCallAnalyticsSettings, "PostCallAnalyticsSettings"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A new stream started with the same session ID. The current stream has
  # been terminated.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::ContentIdentificationType, ContentIdentificationType,
    {Pii, "PII", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::ContentRedactionOutput, ContentRedactionOutput,
    {Redacted, "redacted", ""},
    {RedactedAndUnredacted, "redacted_and_unredacted", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::ContentRedactionType, ContentRedactionType,
    {Pii, "PII", ""},
  )

  # Contains entities identified as personally identifiable information
  # (PII) in your transcription output, along with various associated
  # attributes. Examples include category, confidence score, type, stability
  # score, and start and end times.
  class Entity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time of the utterance that was identified as PII in seconds,
    # with millisecond precision (e.g., 1.056)
    member start_time : ::Float64, "StartTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time of the utterance that was identified as PII in seconds,
    # with millisecond precision (e.g., 1.056)
    member end_time : ::Float64, "EndTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The category of information identified. The only category is `PII`.
    member category : ::String, "Category"

    # The type of PII identified. For example, `NAME` or
    # `CREDIT_DEBIT_NUMBER`.
    member type_ : ::String, "Type"

    # The word or words identified as PII.
    member content : ::String, "Content"

    # The confidence score associated with the identified PII entity in your
    # audio.
    #
    # Confidence scores are values between 0 and 1. A larger value indicates
    # a higher probability that the identified entity correctly matches the
    # entity spoken in your media.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class GetMedicalScribeStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the HealthScribe streaming session you want
    # information about.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class GetMedicalScribeStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides details about a HealthScribe streaming session.
    member medical_scribe_stream_details : AWS::TranscribeStreaming::MedicalScribeStreamDetails, "MedicalScribeStreamDetails"

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A problem occurred while processing the audio. Amazon Transcribe
  # terminated processing.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "Message"
  end

  # Lists the issues that were identified in your audio segment.
  class IssueDetected
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the timestamps that identify when in an audio segment the
    # specified issue occurs.
    member character_offsets : AWS::TranscribeStreaming::CharacterOffsets, "CharacterOffsets"

    define_shape_methods
  end

  # A word, phrase, or punctuation mark in your transcription output, along
  # with various associated attributes, such as confidence score, type, and
  # start and end times.
  class Item
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time of the transcribed item in seconds, with millisecond
    # precision (e.g., 1.056)
    member start_time : ::Float64, "StartTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time of the transcribed item in seconds, with millisecond
    # precision (e.g., 1.056)
    member end_time : ::Float64, "EndTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The type of item identified. Options are: `PRONUNCIATION` (spoken
    # words) and `PUNCTUATION`.
    member type_ : (AWS::TranscribeStreaming::ItemType | ::String), "Type", converter: AWS::TranscribeStreaming::Converters::ItemType

    # The word or punctuation that was transcribed.
    member content : ::String, "Content"

    # Indicates whether the specified item matches a word in the vocabulary
    # filter included in your request. If `true`, there is a vocabulary
    # filter match.
    member vocabulary_filter_match : ::Bool, "VocabularyFilterMatch", default: false

    # If speaker partitioning is enabled, `Speaker` labels the speaker of
    # the specified item.
    member speaker : ::String, "Speaker"

    # The confidence score associated with a word or phrase in your
    # transcript.
    #
    # Confidence scores are values between 0 and 1. A larger value indicates
    # a higher probability that the identified item correctly matches the
    # item spoken in your media.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter

    # If partial result stabilization is enabled, `Stable` indicates whether
    # the specified item is stable (`true`) or if it may change when the
    # segment is complete (`false`).
    member stable : ::Bool, "Stable"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::ItemType, ItemType,
    {Pronunciation, "pronunciation", ""},
    {Punctuation, "punctuation", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::LanguageCode, LanguageCode,
    {EnUs, "en-US", ""},
    {EnGb, "en-GB", ""},
    {EsUs, "es-US", ""},
    {FrCa, "fr-CA", ""},
    {FrFr, "fr-FR", ""},
    {EnAu, "en-AU", ""},
    {ItIt, "it-IT", ""},
    {DeDe, "de-DE", ""},
    {PtBr, "pt-BR", ""},
    {JaJp, "ja-JP", ""},
    {KoKr, "ko-KR", ""},
    {ZhCn, "zh-CN", ""},
    {ThTh, "th-TH", ""},
    {EsEs, "es-ES", ""},
    {ArSa, "ar-SA", ""},
    {PtPt, "pt-PT", ""},
    {CaEs, "ca-ES", ""},
    {ArAe, "ar-AE", ""},
    {HiIn, "hi-IN", ""},
    {ZhHk, "zh-HK", ""},
    {NlNl, "nl-NL", ""},
    {NoNo, "no-NO", ""},
    {SvSe, "sv-SE", ""},
    {PlPl, "pl-PL", ""},
    {FiFi, "fi-FI", ""},
    {ZhTw, "zh-TW", ""},
    {EnIn, "en-IN", ""},
    {EnIe, "en-IE", ""},
    {EnNz, "en-NZ", ""},
    {EnAb, "en-AB", ""},
    {EnZa, "en-ZA", ""},
    {EnWl, "en-WL", ""},
    {DeCh, "de-CH", ""},
    {AfZa, "af-ZA", ""},
    {EuEs, "eu-ES", ""},
    {HrHr, "hr-HR", ""},
    {CsCz, "cs-CZ", ""},
    {DaDk, "da-DK", ""},
    {FaIr, "fa-IR", ""},
    {GlEs, "gl-ES", ""},
    {ElGr, "el-GR", ""},
    {HeIl, "he-IL", ""},
    {IdId, "id-ID", ""},
    {LvLv, "lv-LV", ""},
    {MsMy, "ms-MY", ""},
    {RoRo, "ro-RO", ""},
    {RuRu, "ru-RU", ""},
    {SrRs, "sr-RS", ""},
    {SkSk, "sk-SK", ""},
    {SoSo, "so-SO", ""},
    {TlPh, "tl-PH", ""},
    {UkUa, "uk-UA", ""},
    {ViVn, "vi-VN", ""},
    {ZuZa, "zu-ZA", ""},
    {AmEt, "am-ET", ""},
    {BeBy, "be-BY", ""},
    {BgBg, "bg-BG", ""},
    {BnIn, "bn-IN", ""},
    {BsBa, "bs-BA", ""},
    {CkbIq, "ckb-IQ", ""},
    {CkbIr, "ckb-IR", ""},
    {CyWl, "cy-WL", ""},
    {EsMx, "es-MX", ""},
    {EtEt, "et-ET", ""},
    {FaAf, "fa-AF", ""},
    {GuIn, "gu-IN", ""},
    {HtHt, "ht-HT", ""},
    {HuHu, "hu-HU", ""},
    {HyAm, "hy-AM", ""},
    {IsIs, "is-IS", ""},
    {JvId, "jv-ID", ""},
    {KaGe, "ka-GE", ""},
    {KabDz, "kab-DZ", ""},
    {KkKz, "kk-KZ", ""},
    {KmKh, "km-KH", ""},
    {KnIn, "kn-IN", ""},
    {LgIn, "lg-IN", ""},
    {LtLt, "lt-LT", ""},
    {MkMk, "mk-MK", ""},
    {MlIn, "ml-IN", ""},
    {MrIn, "mr-IN", ""},
    {MyMm, "my-MM", ""},
    {NeNp, "ne-NP", ""},
    {OrIn, "or-IN", ""},
    {PaIn, "pa-IN", ""},
    {PsAf, "ps-AF", ""},
    {SiLk, "si-LK", ""},
    {SlSi, "sl-SI", ""},
    {SqAl, "sq-AL", ""},
    {SuId, "su-ID", ""},
    {SwBi, "sw-BI", ""},
    {SwKe, "sw-KE", ""},
    {SwRw, "sw-RW", ""},
    {SwTz, "sw-TZ", ""},
    {SwUg, "sw-UG", ""},
    {TaIn, "ta-IN", ""},
    {TeIn, "te-IN", ""},
    {TrTr, "tr-TR", ""},
    {UzUz, "uz-UZ", ""},
  )

  # The language code that represents the language identified in your audio,
  # including the associated confidence score. If you enabled channel
  # identification in your request and each channel contained a different
  # language, you will have more than one `LanguageWithScore` result.
  class LanguageWithScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The language code of the identified language.
    member language_code : (AWS::TranscribeStreaming::LanguageCode | ::String), "LanguageCode", converter: AWS::TranscribeStreaming::Converters::LanguageCode

    # The confidence score associated with the identified language code.
    # Confidence scores are values between zero and one; larger values
    # indicate a higher confidence in the identified language.
    member score : ::Float64, "Score", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your client has exceeded one of the Amazon Transcribe limits, typically
  # the concurrent stream service quota. This error can also occur if a
  # stream exceeds the maximum session duration. In rare cases, this error
  # can also occur if you increase your number of concurrent streams too
  # quickly. Reduce your number of concurrent streams and try your request
  # again using an exponential backoff strategy.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MediaEncoding, MediaEncoding,
    {Pcm, "pcm", ""},
    {OggOpus, "ogg-opus", ""},
    {Flac, "flac", ""},
    {G711Alaw, "g711-alaw", ""},
    {G711Ulaw, "g711-ulaw", ""},
    {G729, "g729", ""},
  )

  # A list of possible alternative transcriptions for the input audio. Each
  # alternative may contain one or more of `Items`, `Entities`, or
  # `Transcript`.
  class MedicalAlternative
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains transcribed text.
    member transcript : ::String, "Transcript"

    # Contains words, phrases, or punctuation marks in your transcription
    # output.
    member items : ::Array(AWS::TranscribeStreaming::MedicalItem), "Items"

    # Contains entities identified as personal health information (PHI) in
    # your transcription output.
    member entities : ::Array(AWS::TranscribeStreaming::MedicalEntity), "Entities"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalContentIdentificationType, MedicalContentIdentificationType,
    {Phi, "PHI", ""},
  )

  # Contains entities identified as personal health information (PHI) in
  # your transcription output, along with various associated attributes.
  # Examples include category, confidence score, type, stability score, and
  # start and end times.
  class MedicalEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time, in seconds, of the utterance that was identified as
    # PHI.
    member start_time : ::Float64, "StartTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time, in seconds, of the utterance that was identified as PHI.
    member end_time : ::Float64, "EndTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The category of information identified. The only category is `PHI`.
    member category : ::String, "Category"

    # The word or words identified as PHI.
    member content : ::String, "Content"

    # The confidence score associated with the identified PHI entity in your
    # audio.
    #
    # Confidence scores are values between 0 and 1. A larger value indicates
    # a higher probability that the identified entity correctly matches the
    # entity spoken in your media.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A word, phrase, or punctuation mark in your transcription output, along
  # with various associated attributes, such as confidence score, type, and
  # start and end times.
  class MedicalItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time, in seconds, of the transcribed item.
    member start_time : ::Float64, "StartTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time, in seconds, of the transcribed item.
    member end_time : ::Float64, "EndTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The type of item identified. Options are: `PRONUNCIATION` (spoken
    # words) and `PUNCTUATION`.
    member type_ : (AWS::TranscribeStreaming::ItemType | ::String), "Type", converter: AWS::TranscribeStreaming::Converters::ItemType

    # The word or punctuation that was transcribed.
    member content : ::String, "Content"

    # The confidence score associated with a word or phrase in your
    # transcript.
    #
    # Confidence scores are values between 0 and 1. A larger value indicates
    # a higher probability that the identified item correctly matches the
    # item spoken in your media.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter

    # If speaker partitioning is enabled, `Speaker` labels the speaker of
    # the specified item.
    member speaker : ::String, "Speaker"

    define_shape_methods
  end

  # The `Result` associated with a .
  #
  # Contains a set of transcription results from one or more audio segments,
  # along with additional information per your request parameters. This can
  # include information relating to alternative transcriptions, channel
  # identification, partial result stabilization, language identification,
  # and other transcription-related data.
  class MedicalResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides a unique identifier for the `Result`.
    member result_id : ::String, "ResultId"

    # The start time, in seconds, of the `Result`.
    member start_time : ::Float64, "StartTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time, in seconds, of the `Result`.
    member end_time : ::Float64, "EndTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # Indicates if the segment is complete.
    #
    # If `IsPartial` is `true`, the segment is not complete. If `IsPartial`
    # is `false`, the segment is complete.
    member is_partial : ::Bool, "IsPartial", default: false

    # A list of possible alternative transcriptions for the input audio.
    # Each alternative may contain one or more of `Items`, `Entities`, or
    # `Transcript`.
    member alternatives : ::Array(AWS::TranscribeStreaming::MedicalAlternative), "Alternatives"

    # Indicates the channel identified for the `Result`.
    member channel_id : ::String, "ChannelId"

    define_shape_methods
  end

  # A wrapper for your audio chunks
  #
  # For more information, see [Event stream
  # encoding](https://docs.aws.amazon.com/transcribe/latest/dg/event-stream.html).
  class MedicalScribeAudioEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An audio blob containing the next segment of audio from your
    # application, with a maximum duration of 1 second. The maximum size in
    # bytes varies based on audio properties.
    #
    # Find recommended size in [Transcribing streaming best
    # practices](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#best-practices).
    #
    # Size calculation: `Duration (s) * Sample Rate (Hz) * Number of
    # Channels * 2 (Bytes per Sample)`
    #
    # For example, a 1-second chunk of 16 kHz, 2-channel, 16-bit audio would
    # be `1 * 16000 * 2 * 2 = 64000 bytes`.
    #
    # For 8 kHz, 1-channel, 16-bit audio, a 1-second chunk would be `1 *
    # 8000 * 1 * 2 = 16000 bytes`.
    member audio_chunk : ::Bytes, "AudioChunk", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Makes it possible to specify which speaker is on which channel. For
  # example, if the clinician is the first participant to speak, you would
  # set the `ChannelId` of the first `ChannelDefinition` in the list to `0`
  # (to indicate the first channel) and `ParticipantRole` to `CLINICIAN` (to
  # indicate that it's the clinician speaking). Then you would set the
  # `ChannelId` of the second `ChannelDefinition` in the list to `1` (to
  # indicate the second channel) and `ParticipantRole` to `PATIENT` (to
  # indicate that it's the patient speaking).
  #
  # If you don't specify a channel definition, HealthScribe will diarize the
  # transcription and identify speaker roles for each speaker.
  class MedicalScribeChannelDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the audio channel you want to define.
    member channel_id : ::Int32, "ChannelId", default: 0, required: true

    # **Required.**
    # Specify the participant that you want to flag. The allowed options are
    # `CLINICIAN` and `PATIENT`.
    member participant_role : (AWS::TranscribeStreaming::MedicalScribeParticipantRole | ::String), "ParticipantRole", converter: AWS::TranscribeStreaming::Converters::MedicalScribeParticipantRole, required: true

    define_shape_methods
  end

  # Specify details to configure the streaming session, including channel
  # definitions, encryption settings, post-stream analytics settings,
  # resource access role ARN and vocabulary settings.
  #
  # Whether you are starting a new session or resuming an existing session,
  # your first event must be a `MedicalScribeConfigurationEvent`. If you are
  # resuming a session, then this event must have the same configurations
  # that you provided to start the session.
  class MedicalScribeConfigurationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 output bucket you specified, and use your KMS key
    # if supplied. If the role that you specify doesn’t have the
    # appropriate permissions, your request fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [Amazon Web Services
    # HealthScribe](https://docs.aws.amazon.com/transcribe/latest/dg/health-scribe-streaming.html).
    member resource_access_role_arn : ::String, "ResourceAccessRoleArn", required: true

    # **Required.**
    # Specify settings for post-stream analytics.
    member post_stream_analytics_settings : AWS::TranscribeStreaming::MedicalScribePostStreamAnalyticsSettings, "PostStreamAnalyticsSettings", required: true

    # Specify the name of the custom vocabulary you want to use for your
    # streaming session. Custom vocabulary names are case-sensitive.
    member vocabulary_name : ::String, "VocabularyName"

    # Specify the name of the custom vocabulary filter you want to include
    # in your streaming session. Custom vocabulary filter names are
    # case-sensitive.
    #
    # If you include `VocabularyFilterName` in the
    # `MedicalScribeConfigurationEvent`, you must also include
    # `VocabularyFilterMethod`.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # Specify how you want your custom vocabulary filter applied to the
    # streaming session.
    #
    # To replace words with `***`, specify `mask`.
    #
    # To delete words, specify `remove`.
    #
    # To flag words without changing them, specify `tag`.
    member vocabulary_filter_method : (AWS::TranscribeStreaming::MedicalScribeVocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::TranscribeStreaming::Converters::MedicalScribeVocabularyFilterMethod

    # Specify which speaker is on which audio channel.
    member channel_definitions : ::Array(AWS::TranscribeStreaming::MedicalScribeChannelDefinition), "ChannelDefinitions"

    # Specify the encryption settings for your streaming session.
    member encryption_settings : AWS::TranscribeStreaming::MedicalScribeEncryptionSettings, "EncryptionSettings"

    # The `MedicalScribeContext` object that contains contextual information
    # used to generate customized clinical notes.
    member medical_scribe_context : AWS::TranscribeStreaming::MedicalScribeContext, "MedicalScribeContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_access_role_arn="
      @resource_access_role_arn.inspect(io)
      io << ", post_stream_analytics_settings="
      @post_stream_analytics_settings.inspect(io)
      io << ", vocabulary_name="
      @vocabulary_name.inspect(io)
      io << ", vocabulary_filter_name="
      @vocabulary_filter_name.inspect(io)
      io << ", vocabulary_filter_method="
      @vocabulary_filter_method.inspect(io)
      io << ", channel_definitions="
      @channel_definitions.inspect(io)
      io << ", encryption_settings="
      @encryption_settings.inspect(io)
      io << ", medical_scribe_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The `MedicalScribeContext` object that contains contextual information
  # which is used during clinical note generation to add relevant context to
  # the note.
  class MedicalScribeContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains patient-specific information used to customize the clinical
    # note generation.
    member patient_context : AWS::TranscribeStreaming::MedicalScribePatientContext, "PatientContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " patient_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains encryption related settings to be used for data encryption with
  # Key Management Service, including KmsEncryptionContext and KmsKeyId. The
  # KmsKeyId is required, while KmsEncryptionContext is optional for
  # additional layer of security.
  #
  # By default, Amazon Web Services HealthScribe provides encryption at rest
  # to protect sensitive customer data using Amazon S3-managed keys.
  # HealthScribe uses the KMS key you specify as a second layer of
  # encryption.
  #
  # Your `ResourceAccessRoleArn` must permission to use your KMS key. For
  # more information, see [Data Encryption at rest for Amazon Web Services
  # HealthScribe](https://docs.aws.amazon.com/transcribe/latest/dg/health-scribe-encryption.html).
  class MedicalScribeEncryptionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the KMS key you want to use for your streaming session. You
    # can specify its KMS key ID, key Amazon Resource Name (ARN), alias
    # name, or alias ARN. When using an alias name, prefix it with
    # `"alias/"`. To specify a KMS key in a different Amazon Web Services
    # account, you must use the key ARN or alias ARN.
    #
    # For example:
    #
    # - Key ID: 1234abcd-12ab-34cd-56ef-1234567890ab
    # - Key ARN:
    #   arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab
    # - Alias name: alias/ExampleAlias
    # - Alias ARN: arn:aws:kms:us-east-2:111122223333:alias/ExampleAlias
    #
    # To get the key ID and key ARN for a KMS key, use the
    # [ListKeys](https://docs.aws.amazon.com/kms/latest/APIReference/API_ListKeys.html)
    # or
    # [DescribeKey](https://docs.aws.amazon.com/kms/latest/APIReference/API_DescribeKey.html)
    # KMS API operations. To get the alias name and alias ARN, use
    # [ListKeys](https://docs.aws.amazon.com/kms/latest/APIReference/API_ListAliases.html)
    # API operation.
    member kms_key_id : ::String, "KmsKeyId", required: true

    # A map of plain text, non-secret key:value pairs, known as encryption
    # context pairs, that provide an added layer of security for your data.
    # For more information, see [KMSencryption
    # context](https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context)
    # and [Asymmetric keys in
    # KMS](https://docs.aws.amazon.com/transcribe/latest/dg/symmetric-asymmetric.html).
    member kms_encryption_context : ::Hash(::String, ::String), "KmsEncryptionContext"

    define_shape_methods
  end

  # An encoded stream of events. The stream is encoded as HTTP/2 data frames.
  #
  # An input stream consists of the following types of events. The first
  # element of the input stream must be the `MedicalScribeConfigurationEvent`
  # event type.
  #
  # - `MedicalScribeConfigurationEvent`
  # - `MedicalScribeAudioEvent`
  # - `MedicalScribeSessionControlEvent`
  module MedicalScribeInputStream
    module Readers
      define_variant_readers(
        {as_audio_event, Variants::AudioEvent, AWS::TranscribeStreaming::MedicalScribeAudioEvent},
        {as_session_control_event, Variants::SessionControlEvent, AWS::TranscribeStreaming::MedicalScribeSessionControlEvent},
        {as_configuration_event, Variants::ConfigurationEvent, AWS::TranscribeStreaming::MedicalScribeConfigurationEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class AudioEvent
        getter value : AWS::TranscribeStreaming::MedicalScribeAudioEvent

        def initialize(@value : AWS::TranscribeStreaming::MedicalScribeAudioEvent)
        end

        include Readers
        override_variant_reader(as_audio_event, AWS::TranscribeStreaming::MedicalScribeAudioEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::MedicalScribeAudioEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specify the lifecycle of your streaming session, such as ending the
      # session.
      class SessionControlEvent
        getter value : AWS::TranscribeStreaming::MedicalScribeSessionControlEvent

        def initialize(@value : AWS::TranscribeStreaming::MedicalScribeSessionControlEvent)
        end

        include Readers
        override_variant_reader(as_session_control_event, AWS::TranscribeStreaming::MedicalScribeSessionControlEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::MedicalScribeSessionControlEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specify additional streaming session configurations beyond those
      # provided in your initial start request headers. For example, specify
      # channel definitions, encryption settings, and post-stream analytics
      # settings.
      #
      # Whether you are starting a new session or resuming an existing
      # session, your first event must be a `MedicalScribeConfigurationEvent`.
      class ConfigurationEvent
        getter value : AWS::TranscribeStreaming::MedicalScribeConfigurationEvent

        def initialize(@value : AWS::TranscribeStreaming::MedicalScribeConfigurationEvent)
        end

        include Readers
        override_variant_reader(as_configuration_event, AWS::TranscribeStreaming::MedicalScribeConfigurationEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::MedicalScribeConfigurationEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AudioEvent | Variants::SessionControlEvent | Variants::ConfigurationEvent | Unknown

    define_variant_factories(
      {audio_event, AudioEvent, AWS::TranscribeStreaming::MedicalScribeAudioEvent},
      {session_control_event, SessionControlEvent, AWS::TranscribeStreaming::MedicalScribeSessionControlEvent},
      {configuration_event, ConfigurationEvent, AWS::TranscribeStreaming::MedicalScribeConfigurationEvent},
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
                 when "AudioEvent"          then Variants::AudioEvent.new(pull)
                 when "SessionControlEvent" then Variants::SessionControlEvent.new(pull)
                 when "ConfigurationEvent"  then Variants::ConfigurationEvent.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MedicalScribeInputStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MedicalScribeInputStream",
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
              in Variants::AudioEvent          then "AudioEvent"
              in Variants::SessionControlEvent then "SessionControlEvent"
              in Variants::ConfigurationEvent  then "ConfigurationEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TranscribeStreaming::MedicalScribeInputStream::Unknown"))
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
        pull.read_array { arr << ::AWS::TranscribeStreaming::MedicalScribeInputStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TranscribeStreaming::MedicalScribeInputStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TranscribeStreaming::MedicalScribeInputStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TranscribeStreaming::MedicalScribeInputStream.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeLanguageCode, MedicalScribeLanguageCode,
    {EnUs, "en-US", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeMediaEncoding, MedicalScribeMediaEncoding,
    {Pcm, "pcm", ""},
    {OggOpus, "ogg-opus", ""},
    {Flac, "flac", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeNoteTemplate, MedicalScribeNoteTemplate,
    {HistoryAndPhysical, "HISTORY_AND_PHYSICAL", ""},
    {Girpp, "GIRPP", ""},
    {Dap, "DAP", ""},
    {Sirp, "SIRP", ""},
    {Birp, "BIRP", ""},
    {BehavioralSoap, "BEHAVIORAL_SOAP", ""},
    {PhysicalSoap, "PHYSICAL_SOAP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeParticipantRole, MedicalScribeParticipantRole,
    {Patient, "PATIENT", ""},
    {Clinician, "CLINICIAN", ""},
  )

  # Contains patient-specific information.
  class MedicalScribePatientContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The patient's preferred pronouns that the user wants to provide as a
    # context for clinical note generation .
    member pronouns : (AWS::TranscribeStreaming::Pronouns | ::String), "Pronouns", converter: AWS::TranscribeStreaming::Converters::Pronouns

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pronouns="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details for the result of post-stream analytics.
  class MedicalScribePostStreamAnalyticsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the Clinical Note Generation result for post-stream
    # analytics.
    member clinical_note_generation_result : AWS::TranscribeStreaming::ClinicalNoteGenerationResult, "ClinicalNoteGenerationResult"

    define_shape_methods
  end

  # The settings for post-stream analytics.
  class MedicalScribePostStreamAnalyticsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify settings for the post-stream clinical note generation.
    member clinical_note_generation_settings : AWS::TranscribeStreaming::ClinicalNoteGenerationSettings, "ClinicalNoteGenerationSettings", required: true

    define_shape_methods
  end

  # Result stream where you will receive the output events. The details are
  # provided in the `MedicalScribeTranscriptEvent` object.
  module MedicalScribeResultStream
    module Readers
      define_variant_readers(
        {as_transcript_event, Variants::TranscriptEvent, AWS::TranscribeStreaming::MedicalScribeTranscriptEvent},
        {as_bad_request_exception, Variants::BadRequestException, AWS::TranscribeStreaming::BadRequestException},
        {as_limit_exceeded_exception, Variants::LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
        {as_internal_failure_exception, Variants::InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
        {as_conflict_exception, Variants::ConflictException, AWS::TranscribeStreaming::ConflictException},
        {as_service_unavailable_exception, Variants::ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The transcript event that contains real-time transcription results.
      class TranscriptEvent
        getter value : AWS::TranscribeStreaming::MedicalScribeTranscriptEvent

        def initialize(@value : AWS::TranscribeStreaming::MedicalScribeTranscriptEvent)
        end

        include Readers
        override_variant_reader(as_transcript_event, AWS::TranscribeStreaming::MedicalScribeTranscriptEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::MedicalScribeTranscriptEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class BadRequestException
        getter value : AWS::TranscribeStreaming::BadRequestException

        def initialize(@value : AWS::TranscribeStreaming::BadRequestException)
        end

        include Readers
        override_variant_reader(as_bad_request_exception, AWS::TranscribeStreaming::BadRequestException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::BadRequestException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class LimitExceededException
        getter value : AWS::TranscribeStreaming::LimitExceededException

        def initialize(@value : AWS::TranscribeStreaming::LimitExceededException)
        end

        include Readers
        override_variant_reader(as_limit_exceeded_exception, AWS::TranscribeStreaming::LimitExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::LimitExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalFailureException
        getter value : AWS::TranscribeStreaming::InternalFailureException

        def initialize(@value : AWS::TranscribeStreaming::InternalFailureException)
        end

        include Readers
        override_variant_reader(as_internal_failure_exception, AWS::TranscribeStreaming::InternalFailureException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::InternalFailureException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConflictException
        getter value : AWS::TranscribeStreaming::ConflictException

        def initialize(@value : AWS::TranscribeStreaming::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::TranscribeStreaming::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ServiceUnavailableException
        getter value : AWS::TranscribeStreaming::ServiceUnavailableException

        def initialize(@value : AWS::TranscribeStreaming::ServiceUnavailableException)
        end

        include Readers
        override_variant_reader(as_service_unavailable_exception, AWS::TranscribeStreaming::ServiceUnavailableException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ServiceUnavailableException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TranscriptEvent | Variants::BadRequestException | Variants::LimitExceededException | Variants::InternalFailureException | Variants::ConflictException | Variants::ServiceUnavailableException | Unknown

    define_variant_factories(
      {transcript_event, TranscriptEvent, AWS::TranscribeStreaming::MedicalScribeTranscriptEvent},
      {bad_request_exception, BadRequestException, AWS::TranscribeStreaming::BadRequestException},
      {limit_exceeded_exception, LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
      {internal_failure_exception, InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
      {conflict_exception, ConflictException, AWS::TranscribeStreaming::ConflictException},
      {service_unavailable_exception, ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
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
                 when "TranscriptEvent"             then Variants::TranscriptEvent.new(pull)
                 when "BadRequestException"         then Variants::BadRequestException.new(pull)
                 when "LimitExceededException"      then Variants::LimitExceededException.new(pull)
                 when "InternalFailureException"    then Variants::InternalFailureException.new(pull)
                 when "ConflictException"           then Variants::ConflictException.new(pull)
                 when "ServiceUnavailableException" then Variants::ServiceUnavailableException.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MedicalScribeResultStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MedicalScribeResultStream",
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
              in Variants::TranscriptEvent             then "TranscriptEvent"
              in Variants::BadRequestException         then "BadRequestException"
              in Variants::LimitExceededException      then "LimitExceededException"
              in Variants::InternalFailureException    then "InternalFailureException"
              in Variants::ConflictException           then "ConflictException"
              in Variants::ServiceUnavailableException then "ServiceUnavailableException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TranscribeStreaming::MedicalScribeResultStream::Unknown"))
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
        pull.read_array { arr << ::AWS::TranscribeStreaming::MedicalScribeResultStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TranscribeStreaming::MedicalScribeResultStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TranscribeStreaming::MedicalScribeResultStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TranscribeStreaming::MedicalScribeResultStream.to_json(__v, json) } }
        end
      end
    end
  end

  # Specify the lifecycle of your streaming session.
  class MedicalScribeSessionControlEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of `MedicalScribeSessionControlEvent`.
    #
    # Possible Values:
    #
    # - `END_OF_SESSION` - Indicates the audio streaming is complete. After
    #   you send an END_OF_SESSION event, Amazon Web Services HealthScribe
    #   starts the post-stream analytics. The session can't be resumed after
    #   this event is sent. After Amazon Web Services HealthScribe processes
    #   the event, the real-time `StreamStatus` is `COMPLETED`. You get the
    #   `StreamStatus` and other stream details with the
    #   [GetMedicalScribeStream](https://docs.aws.amazon.com/transcribe/latest/APIReference/API_streaming_GetMedicalScribeStream.html)
    #   API operation. For more information about different streaming
    #   statuses, see the `StreamStatus` description in the
    #   [MedicalScribeStreamDetails](https://docs.aws.amazon.com/transcribe/latest/APIReference/API_streaming_MedicalScribeStreamDetails.html).
    member type_ : (AWS::TranscribeStreaming::MedicalScribeSessionControlEventType | ::String), "Type", converter: AWS::TranscribeStreaming::Converters::MedicalScribeSessionControlEventType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeSessionControlEventType, MedicalScribeSessionControlEventType,
    {EndOfSession, "END_OF_SESSION", ""},
  )

  # Contains details about a Amazon Web Services HealthScribe streaming
  # session.
  class MedicalScribeStreamDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the HealthScribe streaming session.
    member session_id : ::String, "SessionId"

    # The date and time when the HealthScribe streaming session was created.
    member stream_created_at : ::Time, "StreamCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the HealthScribe streaming session was ended.
    member stream_ended_at : ::Time, "StreamEndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Language Code of the HealthScribe streaming session.
    member language_code : (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String), "LanguageCode", converter: AWS::TranscribeStreaming::Converters::MedicalScribeLanguageCode

    # The sample rate (in hertz) of the HealthScribe streaming session.
    member media_sample_rate_hertz : ::Int32, "MediaSampleRateHertz"

    # The Media Encoding of the HealthScribe streaming session.
    member media_encoding : (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String), "MediaEncoding", converter: AWS::TranscribeStreaming::Converters::MedicalScribeMediaEncoding

    # The vocabulary name of the HealthScribe streaming session.
    member vocabulary_name : ::String, "VocabularyName"

    # The name of the vocabulary filter used for the HealthScribe streaming
    # session .
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The method of the vocabulary filter for the HealthScribe streaming
    # session.
    member vocabulary_filter_method : (AWS::TranscribeStreaming::MedicalScribeVocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::TranscribeStreaming::Converters::MedicalScribeVocabularyFilterMethod

    # The Amazon Resource Name (ARN) of the role used in the HealthScribe
    # streaming session.
    member resource_access_role_arn : ::String, "ResourceAccessRoleArn"

    # The Channel Definitions of the HealthScribe streaming session.
    member channel_definitions : ::Array(AWS::TranscribeStreaming::MedicalScribeChannelDefinition), "ChannelDefinitions"

    # The Encryption Settings of the HealthScribe streaming session.
    member encryption_settings : AWS::TranscribeStreaming::MedicalScribeEncryptionSettings, "EncryptionSettings"

    # The streaming status of the HealthScribe streaming session.
    #
    # Possible Values:
    #
    # - `IN_PROGRESS`
    # - `PAUSED`
    # - `FAILED`
    # - `COMPLETED`
    #
    # **Note:**
    #
    # This status is specific to real-time streaming. A `COMPLETED` status
    # doesn't mean that the post-stream analytics is complete. To get status
    # of an analytics result, check the `Status` field for the analytics
    # result within the `MedicalScribePostStreamAnalyticsResult`. For
    # example, you can view the status of the
    # `ClinicalNoteGenerationResult`.
    member stream_status : (AWS::TranscribeStreaming::MedicalScribeStreamStatus | ::String), "StreamStatus", converter: AWS::TranscribeStreaming::Converters::MedicalScribeStreamStatus

    # The post-stream analytics settings of the HealthScribe streaming
    # session.
    member post_stream_analytics_settings : AWS::TranscribeStreaming::MedicalScribePostStreamAnalyticsSettings, "PostStreamAnalyticsSettings"

    # The result of post-stream analytics for the HealthScribe streaming
    # session.
    member post_stream_analytics_result : AWS::TranscribeStreaming::MedicalScribePostStreamAnalyticsResult, "PostStreamAnalyticsResult"

    # Indicates whether the `MedicalScribeContext` object was provided when
    # the stream was started.
    member medical_scribe_context_provided : ::Bool, "MedicalScribeContextProvided"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeStreamStatus, MedicalScribeStreamStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Paused, "PAUSED", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # The event associated with `MedicalScribeResultStream`.
  #
  # Contains `MedicalScribeTranscriptSegment`, which contains segment
  # related information.
  class MedicalScribeTranscriptEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `TranscriptSegment` associated with a
    # `MedicalScribeTranscriptEvent`.
    member transcript_segment : AWS::TranscribeStreaming::MedicalScribeTranscriptSegment, "TranscriptSegment"

    define_shape_methods
  end

  # A word, phrase, or punctuation mark in your transcription output, along
  # with various associated attributes, such as confidence score, type, and
  # start and end times.
  class MedicalScribeTranscriptItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time, in milliseconds, of the transcribed item.
    member begin_audio_time : ::Float64, "BeginAudioTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time, in milliseconds, of the transcribed item.
    member end_audio_time : ::Float64, "EndAudioTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The type of item identified. Options are: `PRONUNCIATION` (spoken
    # words) and `PUNCTUATION`.
    member type_ : (AWS::TranscribeStreaming::MedicalScribeTranscriptItemType | ::String), "Type", converter: AWS::TranscribeStreaming::Converters::MedicalScribeTranscriptItemType

    # The confidence score associated with a word or phrase in your
    # transcript.
    #
    # Confidence scores are values between 0 and 1. A larger value indicates
    # a higher probability that the identified item correctly matches the
    # item spoken in your media.
    member confidence : ::Float64, "Confidence", converter: AWS::JSON::Float64Converter

    # The word, phrase or punctuation mark that was transcribed.
    member content : ::String, "Content"

    # Indicates whether the specified item matches a word in the vocabulary
    # filter included in your configuration event. If `true`, there is a
    # vocabulary filter match.
    member vocabulary_filter_match : ::Bool, "VocabularyFilterMatch"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeTranscriptItemType, MedicalScribeTranscriptItemType,
    {Pronunciation, "pronunciation", ""},
    {Punctuation, "punctuation", ""},
  )

  # Contains a set of transcription results, along with additional
  # information of the segment.
  class MedicalScribeTranscriptSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the segment.
    member segment_id : ::String, "SegmentId"

    # The start time, in milliseconds, of the segment.
    member begin_audio_time : ::Float64, "BeginAudioTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time, in milliseconds, of the segment.
    member end_audio_time : ::Float64, "EndAudioTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # Contains transcribed text of the segment.
    member content : ::String, "Content"

    # Contains words, phrases, or punctuation marks in your segment.
    member items : ::Array(AWS::TranscribeStreaming::MedicalScribeTranscriptItem), "Items"

    # Indicates if the segment is complete.
    #
    # If `IsPartial` is `true`, the segment is not complete. If `IsPartial`
    # is `false`, the segment is complete.
    member is_partial : ::Bool, "IsPartial", default: false

    # Indicates which audio channel is associated with the
    # `MedicalScribeTranscriptSegment`.
    #
    # If `MedicalScribeChannelDefinition` is not provided in the
    # `MedicalScribeConfigurationEvent`, then this field will not be
    # included.
    member channel_id : ::String, "ChannelId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::MedicalScribeVocabularyFilterMethod, MedicalScribeVocabularyFilterMethod,
    {Remove, "remove", ""},
    {Mask, "mask", ""},
    {Tag, "tag", ""},
  )

  # The `MedicalTranscript` associated with a .
  #
  # `MedicalTranscript` contains `Results`, which contains a set of
  # transcription results from one or more audio segments, along with
  # additional information per your request parameters.
  class MedicalTranscript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a set of transcription results from one or more audio
    # segments, along with additional information per your request
    # parameters. This can include information relating to alternative
    # transcriptions, channel identification, partial result stabilization,
    # language identification, and other transcription-related data.
    member results : ::Array(AWS::TranscribeStreaming::MedicalResult), "Results"

    define_shape_methods
  end

  # The `MedicalTranscriptEvent` associated with a
  # `MedicalTranscriptResultStream`.
  #
  # Contains a set of transcription results from one or more audio segments,
  # along with additional information per your request parameters.
  class MedicalTranscriptEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains `Results`, which contains a set of transcription results from
    # one or more audio segments, along with additional information per your
    # request parameters. This can include information relating to
    # alternative transcriptions, channel identification, partial result
    # stabilization, language identification, and other
    # transcription-related data.
    member transcript : AWS::TranscribeStreaming::MedicalTranscript, "Transcript"

    define_shape_methods
  end

  # Contains detailed information about your streaming session.
  module MedicalTranscriptResultStream
    module Readers
      define_variant_readers(
        {as_transcript_event, Variants::TranscriptEvent, AWS::TranscribeStreaming::MedicalTranscriptEvent},
        {as_bad_request_exception, Variants::BadRequestException, AWS::TranscribeStreaming::BadRequestException},
        {as_limit_exceeded_exception, Variants::LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
        {as_internal_failure_exception, Variants::InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
        {as_conflict_exception, Variants::ConflictException, AWS::TranscribeStreaming::ConflictException},
        {as_service_unavailable_exception, Variants::ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The `MedicalTranscriptEvent` associated with a
      # `MedicalTranscriptResultStream`.
      #
      # Contains a set of transcription results from one or more audio
      # segments, along with additional information per your request
      # parameters. This can include information relating to alternative
      # transcriptions, channel identification, partial result stabilization,
      # language identification, and other transcription-related data.
      class TranscriptEvent
        getter value : AWS::TranscribeStreaming::MedicalTranscriptEvent

        def initialize(@value : AWS::TranscribeStreaming::MedicalTranscriptEvent)
        end

        include Readers
        override_variant_reader(as_transcript_event, AWS::TranscribeStreaming::MedicalTranscriptEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::MedicalTranscriptEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class BadRequestException
        getter value : AWS::TranscribeStreaming::BadRequestException

        def initialize(@value : AWS::TranscribeStreaming::BadRequestException)
        end

        include Readers
        override_variant_reader(as_bad_request_exception, AWS::TranscribeStreaming::BadRequestException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::BadRequestException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class LimitExceededException
        getter value : AWS::TranscribeStreaming::LimitExceededException

        def initialize(@value : AWS::TranscribeStreaming::LimitExceededException)
        end

        include Readers
        override_variant_reader(as_limit_exceeded_exception, AWS::TranscribeStreaming::LimitExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::LimitExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalFailureException
        getter value : AWS::TranscribeStreaming::InternalFailureException

        def initialize(@value : AWS::TranscribeStreaming::InternalFailureException)
        end

        include Readers
        override_variant_reader(as_internal_failure_exception, AWS::TranscribeStreaming::InternalFailureException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::InternalFailureException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConflictException
        getter value : AWS::TranscribeStreaming::ConflictException

        def initialize(@value : AWS::TranscribeStreaming::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::TranscribeStreaming::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ServiceUnavailableException
        getter value : AWS::TranscribeStreaming::ServiceUnavailableException

        def initialize(@value : AWS::TranscribeStreaming::ServiceUnavailableException)
        end

        include Readers
        override_variant_reader(as_service_unavailable_exception, AWS::TranscribeStreaming::ServiceUnavailableException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ServiceUnavailableException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TranscriptEvent | Variants::BadRequestException | Variants::LimitExceededException | Variants::InternalFailureException | Variants::ConflictException | Variants::ServiceUnavailableException | Unknown

    define_variant_factories(
      {transcript_event, TranscriptEvent, AWS::TranscribeStreaming::MedicalTranscriptEvent},
      {bad_request_exception, BadRequestException, AWS::TranscribeStreaming::BadRequestException},
      {limit_exceeded_exception, LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
      {internal_failure_exception, InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
      {conflict_exception, ConflictException, AWS::TranscribeStreaming::ConflictException},
      {service_unavailable_exception, ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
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
                 when "TranscriptEvent"             then Variants::TranscriptEvent.new(pull)
                 when "BadRequestException"         then Variants::BadRequestException.new(pull)
                 when "LimitExceededException"      then Variants::LimitExceededException.new(pull)
                 when "InternalFailureException"    then Variants::InternalFailureException.new(pull)
                 when "ConflictException"           then Variants::ConflictException.new(pull)
                 when "ServiceUnavailableException" then Variants::ServiceUnavailableException.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MedicalTranscriptResultStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MedicalTranscriptResultStream",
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
              in Variants::TranscriptEvent             then "TranscriptEvent"
              in Variants::BadRequestException         then "BadRequestException"
              in Variants::LimitExceededException      then "LimitExceededException"
              in Variants::InternalFailureException    then "InternalFailureException"
              in Variants::ConflictException           then "ConflictException"
              in Variants::ServiceUnavailableException then "ServiceUnavailableException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TranscribeStreaming::MedicalTranscriptResultStream::Unknown"))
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
        pull.read_array { arr << ::AWS::TranscribeStreaming::MedicalTranscriptResultStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TranscribeStreaming::MedicalTranscriptResultStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TranscribeStreaming::MedicalTranscriptResultStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TranscribeStreaming::MedicalTranscriptResultStream.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::PartialResultsStability, PartialResultsStability,
    {High, "high", ""},
    {Medium, "medium", ""},
    {Low, "low", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::ParticipantRole, ParticipantRole,
    {Agent, "AGENT", ""},
    {Customer, "CUSTOMER", ""},
  )

  # Contains the timestamps of matched categories.
  class PointsOfInterest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the timestamp ranges (start time through end time) of matched
    # categories and rules.
    member timestamp_ranges : ::Array(AWS::TranscribeStreaming::TimestampRange), "TimestampRanges"

    define_shape_methods
  end

  # Allows you to specify additional settings for your Call Analytics
  # post-call request, including output locations for your redacted
  # transcript, which IAM role to use, and which encryption key to use.
  #
  # `DataAccessRoleArn` and `OutputLocation` are required fields.
  #
  # `PostCallAnalyticsSettings` provides you with the same insights as a
  # Call Analytics post-call transcription. Refer to [Post-call
  # analytics](https://docs.aws.amazon.com/transcribe/latest/dg/tca-post-call.html)
  # for more information on this feature.
  class PostCallAnalyticsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location where you want your Call Analytics post-call
    # transcription output stored. You can use any of the following formats
    # to specify the output location:
    #
    # - s3://DOC-EXAMPLE-BUCKET
    # - s3://DOC-EXAMPLE-BUCKET/my-output-folder/
    # - s3://DOC-EXAMPLE-BUCKET/my-output-folder/my-call-analytics-job.json
    member output_location : ::String, "OutputLocation", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files. If the
    # role that you specify doesn’t have the appropriate permissions to
    # access the specified Amazon S3 location, your request fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`. For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # Specify whether you want only a redacted transcript or both a redacted
    # and an unredacted transcript. If you choose redacted and unredacted,
    # two JSON files are generated and stored in the Amazon S3 output
    # location you specify.
    #
    # Note that to include `ContentRedactionOutput` in your request, you
    # must enable content redaction (`ContentRedactionType`).
    member content_redaction_output : (AWS::TranscribeStreaming::ContentRedactionOutput | ::String), "ContentRedactionOutput", converter: AWS::TranscribeStreaming::Converters::ContentRedactionOutput

    # The KMS key you want to use to encrypt your Call Analytics post-call
    # output.
    #
    # If using a key located in the **current** Amazon Web Services account,
    # you can specify your KMS key in one of four ways:
    #
    # - Use the KMS key ID itself. For example,
    #   `1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Use an alias for the KMS key ID. For example, `alias/ExampleAlias`.
    # - Use the Amazon Resource Name (ARN) for the KMS key ID. For example,
    #   `arn:aws:kms:region:account-ID:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Use the ARN for the KMS key alias. For example,
    #   `arn:aws:kms:region:account-ID:alias/ExampleAlias`.
    #
    # If using a key located in a **different** Amazon Web Services account
    # than the current Amazon Web Services account, you can specify your KMS
    # key in one of two ways:
    #
    # - Use the ARN for the KMS key ID. For example,
    #   `arn:aws:kms:region:account-ID:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # - Use the ARN for the KMS key alias. For example,
    #   `arn:aws:kms:region:account-ID:alias/ExampleAlias`.
    #
    # Note that the role making the request must have permission to use the
    # specified KMS key.
    member output_encryption_kms_key_id : ::String, "OutputEncryptionKMSKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::Pronouns, Pronouns,
    {HeHim, "HE_HIM", ""},
    {SheHer, "SHE_HER", ""},
    {TheyThem, "THEY_THEM", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request references a resource which doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The `Result` associated with a .
  #
  # Contains a set of transcription results from one or more audio segments,
  # along with additional information per your request parameters. This can
  # include information relating to alternative transcriptions, channel
  # identification, partial result stabilization, language identification,
  # and other transcription-related data.
  class Result
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides a unique identifier for the `Result`.
    member result_id : ::String, "ResultId"

    # The start time of the `Result` in seconds, with millisecond precision
    # (e.g., 1.056).
    member start_time : ::Float64, "StartTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # The end time of the `Result` in seconds, with millisecond precision
    # (e.g., 1.056).
    member end_time : ::Float64, "EndTime", default: 0.0, converter: AWS::JSON::Float64Converter

    # Indicates if the segment is complete.
    #
    # If `IsPartial` is `true`, the segment is not complete. If `IsPartial`
    # is `false`, the segment is complete.
    member is_partial : ::Bool, "IsPartial", default: false

    # A list of possible alternative transcriptions for the input audio.
    # Each alternative may contain one or more of `Items`, `Entities`, or
    # `Transcript`.
    member alternatives : ::Array(AWS::TranscribeStreaming::Alternative), "Alternatives"

    # Indicates which audio channel is associated with the `Result`.
    member channel_id : ::String, "ChannelId"

    # The language code that represents the language spoken in your audio
    # stream.
    member language_code : (AWS::TranscribeStreaming::LanguageCode | ::String), "LanguageCode", converter: AWS::TranscribeStreaming::Converters::LanguageCode

    # The language code of the dominant language identified in your stream.
    #
    # If you enabled channel identification and each channel of your audio
    # contains a different language, you may have more than one result.
    member language_identification : ::Array(AWS::TranscribeStreaming::LanguageWithScore), "LanguageIdentification"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::Sentiment, Sentiment,
    {Positive, "POSITIVE", ""},
    {Negative, "NEGATIVE", ""},
    {Mixed, "MIXED", ""},
    {Neutral, "NEUTRAL", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is currently unavailable. Try your request later.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::Specialty, Specialty,
    {Primarycare, "PRIMARYCARE", ""},
    {Cardiology, "CARDIOLOGY", ""},
    {Neurology, "NEUROLOGY", ""},
    {Oncology, "ONCOLOGY", ""},
    {Radiology, "RADIOLOGY", ""},
    {Urology, "UROLOGY", ""},
  )

  class StartCallAnalyticsStreamTranscriptionRequest
    include ::JSON::Serializable

    # Specify the language code that represents the language spoken in your
    # audio.
    #
    # For a list of languages supported with real-time Call Analytics, refer
    # to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::CallAnalyticsLanguageCode)]
    @language_code : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))

    # **Required.**
    # The sample rate of the input audio (in hertz). Low-quality audio, such
    # as telephone audio, is typically around 8,000 Hz. High-quality audio
    # typically ranges from 16,000 Hz to 48,000 Hz. Note that the sample
    # rate you specify must match that of your audio.
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # **Required.**
    # Specify the encoding of your input audio. Supported formats are:
    #
    # - FLAC
    # - OPUS-encoded audio in an Ogg container
    # - PCM (only signed 16-bit little-endian audio formats, which does not
    #   include WAV)
    #
    # For more information, see [Media
    # formats](https://docs.aws.amazon.com/transcribe/latest/dg/how-input.html#how-input-audio).
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MediaEncoding | ::String))

    # Specify the name of the custom vocabulary that you want to use when
    # processing your transcription. Note that vocabulary names are case
    # sensitive.
    #
    # If the language of the specified custom vocabulary doesn't match the
    # language identified in your media, the custom vocabulary is not
    # applied to your transcription.
    #
    # For more information, see [Custom
    # vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html).
    @[::JSON::Field(key: "VocabularyName", ignore_serialize: true)]
    @vocabulary_name : ::String? = nil
    define_field_accessors(vocabulary_name, ::String)

    # Specify a name for your Call Analytics transcription session. If you
    # don't include this parameter in your request, Amazon Transcribe
    # generates an ID and returns it in the response.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # **Required.**
    # An encoded stream of audio blobs. Audio streams are encoded as either
    # HTTP/2 or WebSocket data frames.
    #
    # For more information, see [Transcribing streaming
    # audio](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html).
    @[::JSON::Field(key: "AudioStream", ignore: true)]
    @audio_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type)? = nil
    define_field_accessors(audio_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type))

    # Specify the name of the custom vocabulary filter that you want to use
    # when processing your transcription. Note that vocabulary filter names
    # are case sensitive.
    #
    # If the language of the specified custom vocabulary filter doesn't
    # match the language identified in your media, the vocabulary filter is
    # not applied to your transcription.
    #
    # For more information, see [Using vocabulary filtering with unwanted
    # words](https://docs.aws.amazon.com/transcribe/latest/dg/vocabulary-filtering.html).
    @[::JSON::Field(key: "VocabularyFilterName", ignore_serialize: true)]
    @vocabulary_filter_name : ::String? = nil
    define_field_accessors(vocabulary_filter_name, ::String)

    # Specify how you want your vocabulary filter applied to your
    # transcript.
    #
    # To replace words with `***`, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    @[::JSON::Field(key: "VocabularyFilterMethod", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::VocabularyFilterMethod)]
    @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil
    define_field_accessors(vocabulary_filter_method, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))

    # Specify the name of the custom language model that you want to use
    # when processing your transcription. Note that language model names are
    # case sensitive.
    #
    # The language of the specified language model must match the language
    # code you specify in your transcription request. If the languages don't
    # match, the custom language model isn't applied. There are no errors or
    # warnings associated with a language mismatch.
    #
    # For more information, see [Custom language
    # models](https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html).
    @[::JSON::Field(key: "LanguageModelName", ignore_serialize: true)]
    @language_model_name : ::String? = nil
    define_field_accessors(language_model_name, ::String)

    # Enables automatic language identification for your Call Analytics
    # transcription.
    #
    # If you include `IdentifyLanguage`, you must include a list of language
    # codes, using `LanguageOptions`, that you think may be present in your
    # audio stream. You must provide a minimum of two language selections.
    #
    # You can also include a preferred language using `PreferredLanguage`.
    # Adding a preferred language can help Amazon Transcribe identify the
    # language faster than if you omit this parameter.
    #
    # Note that you must include either `LanguageCode` or `IdentifyLanguage`
    # in your request. If you include both parameters, your transcription
    # job fails.
    @[::JSON::Field(key: "IdentifyLanguage", ignore_serialize: true)]
    @identify_language : ::Bool? = nil
    define_field_accessors(identify_language, ::Bool)

    # Specify two or more language codes that represent the languages you
    # think may be present in your media.
    #
    # Including language options can improve the accuracy of language
    # identification.
    #
    # If you include `LanguageOptions` in your request, you must also
    # include `IdentifyLanguage`.
    #
    # For a list of languages supported with Call Analytics streaming, refer
    # to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    #
    # **Important:**
    #
    # You can only include one language dialect per language per stream. For
    # example, you cannot include `en-US` and `en-AU` in the same request.
    @[::JSON::Field(key: "LanguageOptions", ignore_serialize: true)]
    @language_options : ::String? = nil
    define_field_accessors(language_options, ::String)

    # Specify a preferred language from the subset of languages codes you
    # specified in `LanguageOptions`.
    #
    # You can only use this parameter if you've included `IdentifyLanguage`
    # and `LanguageOptions` in your request.
    @[::JSON::Field(key: "PreferredLanguage", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::CallAnalyticsLanguageCode)]
    @preferred_language : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil
    define_field_accessors(preferred_language, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))

    # Specify the names of the custom vocabularies that you want to use when
    # processing your Call Analytics transcription. Note that vocabulary
    # names are case sensitive.
    #
    # If the custom vocabulary's language doesn't match the identified media
    # language, it won't be applied to the transcription.
    #
    # **Important:**
    #
    # This parameter is only intended for use **with** the
    # `IdentifyLanguage` parameter. If you're **not** including
    # `IdentifyLanguage` in your request and want to use a custom vocabulary
    # with your transcription, use the `VocabularyName` parameter instead.
    #
    # For more information, see [Custom
    # vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html).
    @[::JSON::Field(key: "VocabularyNames", ignore_serialize: true)]
    @vocabulary_names : ::String? = nil
    define_field_accessors(vocabulary_names, ::String)

    # Specify the names of the custom vocabulary filters that you want to
    # use when processing your Call Analytics transcription. Note that
    # vocabulary filter names are case sensitive.
    #
    # These filters serve to customize the transcript output.
    #
    # **Important:**
    #
    # This parameter is only intended for use **with** the
    # `IdentifyLanguage` parameter. If you're **not** including
    # `IdentifyLanguage` in your request and want to use a custom vocabulary
    # filter with your transcription, use the `VocabularyFilterName`
    # parameter instead.
    #
    # For more information, see [Using vocabulary filtering with unwanted
    # words](https://docs.aws.amazon.com/transcribe/latest/dg/vocabulary-filtering.html).
    @[::JSON::Field(key: "VocabularyFilterNames", ignore_serialize: true)]
    @vocabulary_filter_names : ::String? = nil
    define_field_accessors(vocabulary_filter_names, ::String)

    # Enables partial result stabilization for your transcription. Partial
    # result stabilization can reduce latency in your output, but may impact
    # accuracy. For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization).
    @[::JSON::Field(key: "EnablePartialResultsStabilization", ignore_serialize: true)]
    @enable_partial_results_stabilization : ::Bool? = nil
    define_field_accessors(enable_partial_results_stabilization, ::Bool)

    # Specify the level of stability to use when you enable partial results
    # stabilization (`EnablePartialResultsStabilization`).
    #
    # Low stability provides the highest accuracy. High stability
    # transcribes faster, but with slightly lower accuracy.
    #
    # For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization).
    @[::JSON::Field(key: "PartialResultsStability", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::PartialResultsStability)]
    @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil
    define_field_accessors(partial_results_stability, (AWS::TranscribeStreaming::PartialResultsStability | ::String))

    # Labels all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content identification is performed at the segment level; PII
    # specified in `PiiEntityTypes` is flagged upon complete transcription
    # of an audio segment. If you don't include `PiiEntityTypes` in your
    # request, all PII is identified.
    #
    # You can’t set `ContentIdentificationType` and `ContentRedactionType`
    # in the same request. If you set both, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html).
    @[::JSON::Field(key: "ContentIdentificationType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentIdentificationType)]
    @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil
    define_field_accessors(content_identification_type, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))

    # Redacts all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content redaction is performed at the segment level; PII specified in
    # `PiiEntityTypes` is redacted upon complete transcription of an audio
    # segment. If you don't include `PiiEntityTypes` in your request, all
    # PII is redacted.
    #
    # You can’t set `ContentRedactionType` and `ContentIdentificationType`
    # in the same request. If you set both, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html).
    @[::JSON::Field(key: "ContentRedactionType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentRedactionType)]
    @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil
    define_field_accessors(content_redaction_type, (AWS::TranscribeStreaming::ContentRedactionType | ::String))

    # Specify which types of personally identifiable information (PII) you
    # want to redact in your transcript. You can include as many types as
    # you'd like, or you can select `ALL`.
    #
    # Values must be comma-separated and can include: `ADDRESS`,
    # `BANK_ACCOUNT_NUMBER`, `BANK_ROUTING`, `CREDIT_DEBIT_CVV`,
    # `CREDIT_DEBIT_EXPIRY`, `CREDIT_DEBIT_NUMBER`, `EMAIL`, `NAME`,
    # `PHONE`, `PIN`, `SSN`, or `ALL`.
    #
    # Note that if you include `PiiEntityTypes` in your request, you must
    # also include `ContentIdentificationType` or `ContentRedactionType`.
    #
    # If you include `ContentRedactionType` or `ContentIdentificationType`
    # in your request, but do not include `PiiEntityTypes`, all PII is
    # redacted or identified.
    @[::JSON::Field(key: "PiiEntityTypes", ignore_serialize: true)]
    @pii_entity_types : ::String? = nil
    define_field_accessors(pii_entity_types, ::String)

    def initialize(
      @language_code : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil,
      @vocabulary_name : ::String? = nil,
      @session_id : ::String? = nil,
      @audio_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type)? = nil,
      @vocabulary_filter_name : ::String? = nil,
      @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil,
      @language_model_name : ::String? = nil,
      @identify_language : ::Bool? = nil,
      @language_options : ::String? = nil,
      @preferred_language : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil,
      @vocabulary_names : ::String? = nil,
      @vocabulary_filter_names : ::String? = nil,
      @enable_partial_results_stabilization : ::Bool? = nil,
      @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil,
      @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil,
      @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil,
      @pii_entity_types : ::String? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __language_code = @language_code
      headers.add("x-amzn-transcribe-language-code", AWS::Core::HttpField.to_header(__language_code)) unless __language_code.nil?
      __media_sample_rate_hertz = @media_sample_rate_hertz
      headers.add("x-amzn-transcribe-sample-rate", AWS::Core::HttpField.to_header(__media_sample_rate_hertz)) unless __media_sample_rate_hertz.nil?
      __media_encoding = @media_encoding
      headers.add("x-amzn-transcribe-media-encoding", AWS::Core::HttpField.to_header(__media_encoding)) unless __media_encoding.nil?
      __vocabulary_name = @vocabulary_name
      headers.add("x-amzn-transcribe-vocabulary-name", AWS::Core::HttpField.to_header(__vocabulary_name)) unless __vocabulary_name.nil?
      __session_id = @session_id
      headers.add("x-amzn-transcribe-session-id", AWS::Core::HttpField.to_header(__session_id)) unless __session_id.nil?
      __vocabulary_filter_name = @vocabulary_filter_name
      headers.add("x-amzn-transcribe-vocabulary-filter-name", AWS::Core::HttpField.to_header(__vocabulary_filter_name)) unless __vocabulary_filter_name.nil?
      __vocabulary_filter_method = @vocabulary_filter_method
      headers.add("x-amzn-transcribe-vocabulary-filter-method", AWS::Core::HttpField.to_header(__vocabulary_filter_method)) unless __vocabulary_filter_method.nil?
      __language_model_name = @language_model_name
      headers.add("x-amzn-transcribe-language-model-name", AWS::Core::HttpField.to_header(__language_model_name)) unless __language_model_name.nil?
      __identify_language = @identify_language
      headers.add("x-amzn-transcribe-identify-language", AWS::Core::HttpField.to_header(__identify_language)) unless __identify_language.nil?
      __language_options = @language_options
      headers.add("x-amzn-transcribe-language-options", AWS::Core::HttpField.to_header(__language_options)) unless __language_options.nil?
      __preferred_language = @preferred_language
      headers.add("x-amzn-transcribe-preferred-language", AWS::Core::HttpField.to_header(__preferred_language)) unless __preferred_language.nil?
      __vocabulary_names = @vocabulary_names
      headers.add("x-amzn-transcribe-vocabulary-names", AWS::Core::HttpField.to_header(__vocabulary_names)) unless __vocabulary_names.nil?
      __vocabulary_filter_names = @vocabulary_filter_names
      headers.add("x-amzn-transcribe-vocabulary-filter-names", AWS::Core::HttpField.to_header(__vocabulary_filter_names)) unless __vocabulary_filter_names.nil?
      __enable_partial_results_stabilization = @enable_partial_results_stabilization
      headers.add("x-amzn-transcribe-enable-partial-results-stabilization", AWS::Core::HttpField.to_header(__enable_partial_results_stabilization)) unless __enable_partial_results_stabilization.nil?
      __partial_results_stability = @partial_results_stability
      headers.add("x-amzn-transcribe-partial-results-stability", AWS::Core::HttpField.to_header(__partial_results_stability)) unless __partial_results_stability.nil?
      __content_identification_type = @content_identification_type
      headers.add("x-amzn-transcribe-content-identification-type", AWS::Core::HttpField.to_header(__content_identification_type)) unless __content_identification_type.nil?
      __content_redaction_type = @content_redaction_type
      headers.add("x-amzn-transcribe-content-redaction-type", AWS::Core::HttpField.to_header(__content_redaction_type)) unless __content_redaction_type.nil?
      __pii_entity_types = @pii_entity_types
      headers.add("x-amzn-transcribe-pii-entity-types", AWS::Core::HttpField.to_header(__pii_entity_types)) unless __pii_entity_types.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("StartCallAnalyticsStreamTranscriptionRequest", "media_sample_rate_hertz") if @media_sample_rate_hertz.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartCallAnalyticsStreamTranscriptionRequest", "media_encoding") if @media_encoding.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartCallAnalyticsStreamTranscriptionRequest", "audio_stream") if @audio_stream.nil?
      @audio_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::TranscribeStreaming::AudioStream::Variants::AudioEvent
            __u1.value.validate!
          when AWS::TranscribeStreaming::AudioStream::Variants::ConfigurationEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MediaEncoding | ::String))
      result.vocabulary_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-name"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.audio_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::TranscribeStreaming::AudioStream.from_json(payload_body) : nil
      result.vocabulary_filter_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-name"]?, ::String)
      result.vocabulary_filter_method = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-method"]?, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))
      result.language_model_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-model-name"]?, ::String)
      result.identify_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-identify-language"]?, ::Bool)
      result.language_options = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-options"]?, ::String)
      result.preferred_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-preferred-language"]?, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))
      result.vocabulary_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-names"]?, ::String)
      result.vocabulary_filter_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-names"]?, ::String)
      result.enable_partial_results_stabilization = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-partial-results-stabilization"]?, ::Bool)
      result.partial_results_stability = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-partial-results-stability"]?, (AWS::TranscribeStreaming::PartialResultsStability | ::String))
      result.content_identification_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-identification-type"]?, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))
      result.content_redaction_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-redaction-type"]?, (AWS::TranscribeStreaming::ContentRedactionType | ::String))
      result.pii_entity_types = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-pii-entity-types"]?, ::String)
      result
    end
  end

  class StartCallAnalyticsStreamTranscriptionResponse
    include ::JSON::Serializable

    # Provides the identifier for your real-time Call Analytics request.
    @[::JSON::Field(key: "RequestId", ignore_serialize: true)]
    @request_id : ::String? = nil
    define_field_accessors(request_id, ::String)

    # Provides the language code that you specified in your Call Analytics
    # request.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::CallAnalyticsLanguageCode)]
    @language_code : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))

    # Provides the sample rate that you specified in your Call Analytics
    # request.
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # Provides the media encoding you specified in your Call Analytics
    # request.
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MediaEncoding | ::String))

    # Provides the name of the custom vocabulary that you specified in your
    # Call Analytics request.
    @[::JSON::Field(key: "VocabularyName", ignore_serialize: true)]
    @vocabulary_name : ::String? = nil
    define_field_accessors(vocabulary_name, ::String)

    # Provides the identifier for your Call Analytics transcription session.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # Provides detailed information about your real-time Call Analytics
    # session.
    @[::JSON::Field(key: "CallAnalyticsTranscriptResultStream", ignore: true)]
    @call_analytics_transcript_result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream::Type)? = nil
    define_field_accessors(call_analytics_transcript_result_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream::Type))

    # Provides the name of the custom vocabulary filter that you specified
    # in your Call Analytics request.
    @[::JSON::Field(key: "VocabularyFilterName", ignore_serialize: true)]
    @vocabulary_filter_name : ::String? = nil
    define_field_accessors(vocabulary_filter_name, ::String)

    # Provides the vocabulary filtering method used in your Call Analytics
    # transcription.
    @[::JSON::Field(key: "VocabularyFilterMethod", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::VocabularyFilterMethod)]
    @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil
    define_field_accessors(vocabulary_filter_method, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))

    # Provides the name of the custom language model that you specified in
    # your Call Analytics request.
    @[::JSON::Field(key: "LanguageModelName", ignore_serialize: true)]
    @language_model_name : ::String? = nil
    define_field_accessors(language_model_name, ::String)

    # Shows whether automatic language identification was enabled for your
    # Call Analytics transcription.
    @[::JSON::Field(key: "IdentifyLanguage", ignore_serialize: true)]
    @identify_language : ::Bool? = false
    define_field_accessors(identify_language, ::Bool)

    # Provides the language codes that you specified in your Call Analytics
    # request.
    @[::JSON::Field(key: "LanguageOptions", ignore_serialize: true)]
    @language_options : ::String? = nil
    define_field_accessors(language_options, ::String)

    # Provides the preferred language that you specified in your Call
    # Analytics request.
    @[::JSON::Field(key: "PreferredLanguage", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::CallAnalyticsLanguageCode)]
    @preferred_language : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil
    define_field_accessors(preferred_language, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))

    # Provides the names of the custom vocabularies that you specified in
    # your Call Analytics request.
    @[::JSON::Field(key: "VocabularyNames", ignore_serialize: true)]
    @vocabulary_names : ::String? = nil
    define_field_accessors(vocabulary_names, ::String)

    # Provides the names of the custom vocabulary filters that you specified
    # in your Call Analytics request.
    @[::JSON::Field(key: "VocabularyFilterNames", ignore_serialize: true)]
    @vocabulary_filter_names : ::String? = nil
    define_field_accessors(vocabulary_filter_names, ::String)

    # Shows whether partial results stabilization was enabled for your Call
    # Analytics transcription.
    @[::JSON::Field(key: "EnablePartialResultsStabilization", ignore_serialize: true)]
    @enable_partial_results_stabilization : ::Bool? = false
    define_field_accessors(enable_partial_results_stabilization, ::Bool)

    # Provides the stabilization level used for your transcription.
    @[::JSON::Field(key: "PartialResultsStability", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::PartialResultsStability)]
    @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil
    define_field_accessors(partial_results_stability, (AWS::TranscribeStreaming::PartialResultsStability | ::String))

    # Shows whether content identification was enabled for your Call
    # Analytics transcription.
    @[::JSON::Field(key: "ContentIdentificationType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentIdentificationType)]
    @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil
    define_field_accessors(content_identification_type, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))

    # Shows whether content redaction was enabled for your Call Analytics
    # transcription.
    @[::JSON::Field(key: "ContentRedactionType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentRedactionType)]
    @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil
    define_field_accessors(content_redaction_type, (AWS::TranscribeStreaming::ContentRedactionType | ::String))

    # Lists the PII entity types you specified in your Call Analytics
    # request.
    @[::JSON::Field(key: "PiiEntityTypes", ignore_serialize: true)]
    @pii_entity_types : ::String? = nil
    define_field_accessors(pii_entity_types, ::String)

    def initialize(
      @request_id : ::String? = nil,
      @language_code : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil,
      @vocabulary_name : ::String? = nil,
      @session_id : ::String? = nil,
      @call_analytics_transcript_result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream::Type)? = nil,
      @vocabulary_filter_name : ::String? = nil,
      @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil,
      @language_model_name : ::String? = nil,
      @identify_language : ::Bool? = false,
      @language_options : ::String? = nil,
      @preferred_language : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String)? = nil,
      @vocabulary_names : ::String? = nil,
      @vocabulary_filter_names : ::String? = nil,
      @enable_partial_results_stabilization : ::Bool? = false,
      @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil,
      @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil,
      @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil,
      @pii_entity_types : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::CallAnalyticsTranscriptResultStream::Type)) : self
      result = new
      result.call_analytics_transcript_result_stream = event_stream
      result.request_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-request-id"]?, ::String)
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MediaEncoding | ::String))
      result.vocabulary_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-name"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.vocabulary_filter_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-name"]?, ::String)
      result.vocabulary_filter_method = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-method"]?, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))
      result.language_model_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-model-name"]?, ::String)
      result.identify_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-identify-language"]?, ::Bool)
      result.language_options = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-options"]?, ::String)
      result.preferred_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-preferred-language"]?, (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String))
      result.vocabulary_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-names"]?, ::String)
      result.vocabulary_filter_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-names"]?, ::String)
      result.enable_partial_results_stabilization = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-partial-results-stabilization"]?, ::Bool)
      result.partial_results_stability = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-partial-results-stability"]?, (AWS::TranscribeStreaming::PartialResultsStability | ::String))
      result.content_identification_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-identification-type"]?, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))
      result.content_redaction_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-redaction-type"]?, (AWS::TranscribeStreaming::ContentRedactionType | ::String))
      result.pii_entity_types = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-pii-entity-types"]?, ::String)
      result
    end
  end

  class StartMedicalScribeStreamRequest
    include ::JSON::Serializable

    # Specify an identifier for your streaming session (in UUID format). If
    # you don't include a SessionId in your request, Amazon Web Services
    # HealthScribe generates an ID and returns it in the response.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # **Required.**
    # Specify the language code for your HealthScribe streaming session.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MedicalScribeLanguageCode)]
    @language_code : (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String))

    # **Required.**
    # Specify the sample rate of the input audio (in hertz). Amazon Web
    # Services HealthScribe supports a range from 16,000 Hz to 48,000 Hz.
    # The sample rate you specify must match that of your audio.
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # **Required.**
    # Specify the encoding used for the input audio.
    #
    # Supported formats are:
    #
    # - FLAC
    # - OPUS-encoded audio in an Ogg container
    # - PCM (only signed 16-bit little-endian audio formats, which does not
    #   include WAV)
    #
    # For more information, see [Media
    # formats](https://docs.aws.amazon.com/transcribe/latest/dg/how-input.html#how-input-audio).
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MedicalScribeMediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String))

    # **Required.**
    # Specify the input stream where you will send events in real time.
    #
    # The first element of the input stream must be a
    # `MedicalScribeConfigurationEvent`.
    @[::JSON::Field(key: "InputStream", ignore: true)]
    @input_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalScribeInputStream::Type)? = nil
    define_field_accessors(input_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalScribeInputStream::Type))

    def initialize(
      @session_id : ::String? = nil,
      @language_code : (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String)? = nil,
      @input_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalScribeInputStream::Type)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __session_id = @session_id
      headers.add("x-amzn-transcribe-session-id", AWS::Core::HttpField.to_header(__session_id)) unless __session_id.nil?
      __language_code = @language_code
      headers.add("x-amzn-transcribe-language-code", AWS::Core::HttpField.to_header(__language_code)) unless __language_code.nil?
      __media_sample_rate_hertz = @media_sample_rate_hertz
      headers.add("x-amzn-transcribe-sample-rate", AWS::Core::HttpField.to_header(__media_sample_rate_hertz)) unless __media_sample_rate_hertz.nil?
      __media_encoding = @media_encoding
      headers.add("x-amzn-transcribe-media-encoding", AWS::Core::HttpField.to_header(__media_encoding)) unless __media_encoding.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeStreamRequest", "language_code") if @language_code.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeStreamRequest", "media_sample_rate_hertz") if @media_sample_rate_hertz.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeStreamRequest", "media_encoding") if @media_encoding.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalScribeStreamRequest", "input_stream") if @input_stream.nil?
      @input_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::TranscribeStreaming::MedicalScribeInputStream::Variants::AudioEvent
            __u1.value.validate!
          when AWS::TranscribeStreaming::MedicalScribeInputStream::Variants::SessionControlEvent
            __u1.value.validate!
          when AWS::TranscribeStreaming::MedicalScribeInputStream::Variants::ConfigurationEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String))
      result.input_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::TranscribeStreaming::MedicalScribeInputStream.from_json(payload_body) : nil
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", media_sample_rate_hertz="
      @media_sample_rate_hertz.inspect(io)
      io << ", media_encoding="
      @media_encoding.inspect(io)
      io << ", input_stream="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMedicalScribeStreamResponse
    include ::JSON::Serializable

    # The identifier (in UUID format) for your streaming session.
    #
    # If you already started streaming, this is same ID as the one you
    # specified in your initial `StartMedicalScribeStreamRequest`.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # The unique identifier for your streaming request.
    @[::JSON::Field(key: "RequestId", ignore_serialize: true)]
    @request_id : ::String? = nil
    define_field_accessors(request_id, ::String)

    # The Language Code that you specified in your request. Same as provided
    # in the `StartMedicalScribeStreamRequest`.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MedicalScribeLanguageCode)]
    @language_code : (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String))

    # The sample rate (in hertz) that you specified in your request. Same as
    # provided in the `StartMedicalScribeStreamRequest`
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # The Media Encoding you specified in your request. Same as provided in
    # the `StartMedicalScribeStreamRequest`
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MedicalScribeMediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String))

    # The result stream where you will receive the output events.
    @[::JSON::Field(key: "ResultStream", ignore: true)]
    @result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalScribeResultStream::Type)? = nil
    define_field_accessors(result_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalScribeResultStream::Type))

    def initialize(
      @session_id : ::String? = nil,
      @request_id : ::String? = nil,
      @language_code : (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String)? = nil,
      @result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalScribeResultStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalScribeResultStream::Type)) : self
      result = new
      result.result_stream = event_stream
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.request_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-request-id"]?, ::String)
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::MedicalScribeLanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MedicalScribeMediaEncoding | ::String))
      result
    end
  end

  class StartMedicalStreamTranscriptionRequest
    include ::JSON::Serializable

    # **Required.**
    # Specify the language code that represents the language spoken in your
    # audio.
    #
    # **Important:**
    #
    # Amazon Transcribe Medical only supports US English (`en-US`).
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::LanguageCode)]
    @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::LanguageCode | ::String))

    # **Required.**
    # The sample rate of the input audio (in hertz). Amazon Transcribe
    # Medical supports a range from 16,000 Hz to 48,000 Hz. Note that the
    # sample rate you specify must match that of your audio.
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # **Required.**
    # Specify the encoding used for the input audio. Supported formats are:
    #
    # - FLAC
    # - OPUS-encoded audio in an Ogg container
    # - PCM (only signed 16-bit little-endian audio formats, which does not
    #   include WAV)
    #
    # For more information, see [Media
    # formats](https://docs.aws.amazon.com/transcribe/latest/dg/how-input.html#how-input-audio).
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MediaEncoding | ::String))

    # Specify the name of the custom vocabulary that you want to use when
    # processing your transcription. Note that vocabulary names are case
    # sensitive.
    @[::JSON::Field(key: "VocabularyName", ignore_serialize: true)]
    @vocabulary_name : ::String? = nil
    define_field_accessors(vocabulary_name, ::String)

    # **Required.**
    # Specify the medical specialty contained in your audio.
    @[::JSON::Field(key: "Specialty", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::Specialty)]
    @specialty : (AWS::TranscribeStreaming::Specialty | ::String)? = nil
    define_field_accessors(specialty, (AWS::TranscribeStreaming::Specialty | ::String))

    # **Required.**
    # Specify the type of input audio. For example, choose `DICTATION` for a
    # provider dictating patient notes and `CONVERSATION` for a dialogue
    # between a patient and a medical professional.
    @[::JSON::Field(key: "Type", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::Type)]
    @type_ : (AWS::TranscribeStreaming::Type | ::String)? = nil
    define_field_accessors(type_, (AWS::TranscribeStreaming::Type | ::String))

    # Enables speaker partitioning (diarization) in your transcription
    # output. Speaker partitioning labels the speech from individual
    # speakers in your media file.
    #
    # For more information, see [Partitioning speakers
    # (diarization)](https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html).
    @[::JSON::Field(key: "ShowSpeakerLabel", ignore_serialize: true)]
    @show_speaker_label : ::Bool? = nil
    define_field_accessors(show_speaker_label, ::Bool)

    # Specify a name for your transcription session. If you don't include
    # this parameter in your request, Amazon Transcribe Medical generates an
    # ID and returns it in the response.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # **Required.**
    @[::JSON::Field(key: "AudioStream", ignore: true)]
    @audio_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type)? = nil
    define_field_accessors(audio_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type))

    # Enables channel identification in multi-channel audio.
    #
    # Channel identification transcribes the audio on each channel
    # independently, then appends the output for each channel into one
    # transcript.
    #
    # If you have multi-channel audio and do not enable channel
    # identification, your audio is transcribed in a continuous manner and
    # your transcript is not separated by channel.
    #
    # If you include `EnableChannelIdentification` in your request, you must
    # also include `NumberOfChannels`.
    #
    # For more information, see [Transcribing multi-channel
    # audio](https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html).
    @[::JSON::Field(key: "EnableChannelIdentification", ignore_serialize: true)]
    @enable_channel_identification : ::Bool? = nil
    define_field_accessors(enable_channel_identification, ::Bool)

    # Specify the number of channels in your audio stream. This value must
    # be `2`, as only two channels are supported. If your audio doesn't
    # contain multiple channels, do not include this parameter in your
    # request.
    #
    # If you include `NumberOfChannels` in your request, you must also
    # include `EnableChannelIdentification`.
    @[::JSON::Field(key: "NumberOfChannels", ignore_serialize: true)]
    @number_of_channels : ::Int32? = nil
    define_field_accessors(number_of_channels, ::Int32)

    # Labels all personal health information (PHI) identified in your
    # transcript.
    #
    # Content identification is performed at the segment level; PHI is
    # flagged upon complete transcription of an audio segment.
    #
    # For more information, see [Identifying personal health information
    # (PHI) in a
    # transcription](https://docs.aws.amazon.com/transcribe/latest/dg/phi-id.html).
    @[::JSON::Field(key: "ContentIdentificationType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MedicalContentIdentificationType)]
    @content_identification_type : (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String)? = nil
    define_field_accessors(content_identification_type, (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String))

    def initialize(
      @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil,
      @vocabulary_name : ::String? = nil,
      @specialty : (AWS::TranscribeStreaming::Specialty | ::String)? = nil,
      @type_ : (AWS::TranscribeStreaming::Type | ::String)? = nil,
      @show_speaker_label : ::Bool? = nil,
      @session_id : ::String? = nil,
      @audio_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type)? = nil,
      @enable_channel_identification : ::Bool? = nil,
      @number_of_channels : ::Int32? = nil,
      @content_identification_type : (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __language_code = @language_code
      headers.add("x-amzn-transcribe-language-code", AWS::Core::HttpField.to_header(__language_code)) unless __language_code.nil?
      __media_sample_rate_hertz = @media_sample_rate_hertz
      headers.add("x-amzn-transcribe-sample-rate", AWS::Core::HttpField.to_header(__media_sample_rate_hertz)) unless __media_sample_rate_hertz.nil?
      __media_encoding = @media_encoding
      headers.add("x-amzn-transcribe-media-encoding", AWS::Core::HttpField.to_header(__media_encoding)) unless __media_encoding.nil?
      __vocabulary_name = @vocabulary_name
      headers.add("x-amzn-transcribe-vocabulary-name", AWS::Core::HttpField.to_header(__vocabulary_name)) unless __vocabulary_name.nil?
      __specialty = @specialty
      headers.add("x-amzn-transcribe-specialty", AWS::Core::HttpField.to_header(__specialty)) unless __specialty.nil?
      __type_ = @type_
      headers.add("x-amzn-transcribe-type", AWS::Core::HttpField.to_header(__type_)) unless __type_.nil?
      __show_speaker_label = @show_speaker_label
      headers.add("x-amzn-transcribe-show-speaker-label", AWS::Core::HttpField.to_header(__show_speaker_label)) unless __show_speaker_label.nil?
      __session_id = @session_id
      headers.add("x-amzn-transcribe-session-id", AWS::Core::HttpField.to_header(__session_id)) unless __session_id.nil?
      __enable_channel_identification = @enable_channel_identification
      headers.add("x-amzn-transcribe-enable-channel-identification", AWS::Core::HttpField.to_header(__enable_channel_identification)) unless __enable_channel_identification.nil?
      __number_of_channels = @number_of_channels
      headers.add("x-amzn-transcribe-number-of-channels", AWS::Core::HttpField.to_header(__number_of_channels)) unless __number_of_channels.nil?
      __content_identification_type = @content_identification_type
      headers.add("x-amzn-transcribe-content-identification-type", AWS::Core::HttpField.to_header(__content_identification_type)) unless __content_identification_type.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalStreamTranscriptionRequest", "language_code") if @language_code.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalStreamTranscriptionRequest", "media_sample_rate_hertz") if @media_sample_rate_hertz.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalStreamTranscriptionRequest", "media_encoding") if @media_encoding.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalStreamTranscriptionRequest", "specialty") if @specialty.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalStreamTranscriptionRequest", "type_") if @type_.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartMedicalStreamTranscriptionRequest", "audio_stream") if @audio_stream.nil?
      @audio_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::TranscribeStreaming::AudioStream::Variants::AudioEvent
            __u1.value.validate!
          when AWS::TranscribeStreaming::AudioStream::Variants::ConfigurationEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::LanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MediaEncoding | ::String))
      result.vocabulary_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-name"]?, ::String)
      result.specialty = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-specialty"]?, (AWS::TranscribeStreaming::Specialty | ::String))
      result.type_ = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-type"]?, (AWS::TranscribeStreaming::Type | ::String))
      result.show_speaker_label = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-show-speaker-label"]?, ::Bool)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.audio_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::TranscribeStreaming::AudioStream.from_json(payload_body) : nil
      result.enable_channel_identification = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-channel-identification"]?, ::Bool)
      result.number_of_channels = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-number-of-channels"]?, ::Int32)
      result.content_identification_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-identification-type"]?, (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String))
      result
    end
  end

  class StartMedicalStreamTranscriptionResponse
    include ::JSON::Serializable

    # Provides the identifier for your streaming request.
    @[::JSON::Field(key: "RequestId", ignore_serialize: true)]
    @request_id : ::String? = nil
    define_field_accessors(request_id, ::String)

    # Provides the language code that you specified in your request. This
    # must be `en-US`.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::LanguageCode)]
    @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::LanguageCode | ::String))

    # Provides the sample rate that you specified in your request.
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # Provides the media encoding you specified in your request.
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MediaEncoding | ::String))

    # Provides the name of the custom vocabulary that you specified in your
    # request.
    @[::JSON::Field(key: "VocabularyName", ignore_serialize: true)]
    @vocabulary_name : ::String? = nil
    define_field_accessors(vocabulary_name, ::String)

    # Provides the medical specialty that you specified in your request.
    @[::JSON::Field(key: "Specialty", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::Specialty)]
    @specialty : (AWS::TranscribeStreaming::Specialty | ::String)? = nil
    define_field_accessors(specialty, (AWS::TranscribeStreaming::Specialty | ::String))

    # Provides the type of audio you specified in your request.
    @[::JSON::Field(key: "Type", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::Type)]
    @type_ : (AWS::TranscribeStreaming::Type | ::String)? = nil
    define_field_accessors(type_, (AWS::TranscribeStreaming::Type | ::String))

    # Shows whether speaker partitioning was enabled for your transcription.
    @[::JSON::Field(key: "ShowSpeakerLabel", ignore_serialize: true)]
    @show_speaker_label : ::Bool? = false
    define_field_accessors(show_speaker_label, ::Bool)

    # Provides the identifier for your transcription session.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # Provides detailed information about your streaming session.
    @[::JSON::Field(key: "TranscriptResultStream", ignore: true)]
    @transcript_result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalTranscriptResultStream::Type)? = nil
    define_field_accessors(transcript_result_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalTranscriptResultStream::Type))

    # Shows whether channel identification was enabled for your
    # transcription.
    @[::JSON::Field(key: "EnableChannelIdentification", ignore_serialize: true)]
    @enable_channel_identification : ::Bool? = false
    define_field_accessors(enable_channel_identification, ::Bool)

    # Provides the number of channels that you specified in your request.
    @[::JSON::Field(key: "NumberOfChannels", ignore_serialize: true)]
    @number_of_channels : ::Int32? = nil
    define_field_accessors(number_of_channels, ::Int32)

    # Shows whether content identification was enabled for your
    # transcription.
    @[::JSON::Field(key: "ContentIdentificationType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MedicalContentIdentificationType)]
    @content_identification_type : (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String)? = nil
    define_field_accessors(content_identification_type, (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String))

    def initialize(
      @request_id : ::String? = nil,
      @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil,
      @vocabulary_name : ::String? = nil,
      @specialty : (AWS::TranscribeStreaming::Specialty | ::String)? = nil,
      @type_ : (AWS::TranscribeStreaming::Type | ::String)? = nil,
      @show_speaker_label : ::Bool? = false,
      @session_id : ::String? = nil,
      @transcript_result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalTranscriptResultStream::Type)? = nil,
      @enable_channel_identification : ::Bool? = false,
      @number_of_channels : ::Int32? = nil,
      @content_identification_type : (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::MedicalTranscriptResultStream::Type)) : self
      result = new
      result.transcript_result_stream = event_stream
      result.request_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-request-id"]?, ::String)
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::LanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MediaEncoding | ::String))
      result.vocabulary_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-name"]?, ::String)
      result.specialty = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-specialty"]?, (AWS::TranscribeStreaming::Specialty | ::String))
      result.type_ = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-type"]?, (AWS::TranscribeStreaming::Type | ::String))
      result.show_speaker_label = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-show-speaker-label"]?, ::Bool)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.enable_channel_identification = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-channel-identification"]?, ::Bool)
      result.number_of_channels = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-number-of-channels"]?, ::Int32)
      result.content_identification_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-identification-type"]?, (AWS::TranscribeStreaming::MedicalContentIdentificationType | ::String))
      result
    end
  end

  class StartStreamTranscriptionRequest
    include ::JSON::Serializable

    # Specify the language code that represents the language spoken in your
    # audio.
    #
    # If you're unsure of the language spoken in your audio, consider using
    # `IdentifyLanguage` to enable automatic language identification.
    #
    # For a list of languages supported with Amazon Transcribe streaming,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::LanguageCode)]
    @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::LanguageCode | ::String))

    # **Required.**
    # The sample rate of the input audio (in hertz). Low-quality audio, such
    # as telephone audio, is typically around 8,000 Hz. High-quality audio
    # typically ranges from 16,000 Hz to 48,000 Hz. Note that the sample
    # rate you specify must match that of your audio.
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # **Required.**
    # Specify the encoding of your input audio. Supported formats are:
    #
    # - FLAC
    # - OPUS-encoded audio in an Ogg container
    # - PCM (only signed 16-bit little-endian audio formats, which does not
    #   include WAV)
    #
    # For more information, see [Media
    # formats](https://docs.aws.amazon.com/transcribe/latest/dg/how-input.html#how-input-audio).
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MediaEncoding | ::String))

    # Specify the name of the custom vocabulary that you want to use when
    # processing your transcription. Note that vocabulary names are case
    # sensitive.
    #
    # If the language of the specified custom vocabulary doesn't match the
    # language identified in your media, the custom vocabulary is not
    # applied to your transcription.
    #
    # **Important:**
    #
    # This parameter is **not** intended for use with the `IdentifyLanguage`
    # parameter. If you're including `IdentifyLanguage` in your request and
    # want to use one or more custom vocabularies with your transcription,
    # use the `VocabularyNames` parameter instead.
    #
    # For more information, see [Custom
    # vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html).
    @[::JSON::Field(key: "VocabularyName", ignore_serialize: true)]
    @vocabulary_name : ::String? = nil
    define_field_accessors(vocabulary_name, ::String)

    # Specify a name for your transcription session. If you don't include
    # this parameter in your request, Amazon Transcribe generates an ID and
    # returns it in the response.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # **Required.**
    # An encoded stream of audio blobs. Audio streams are encoded as either
    # HTTP/2 or WebSocket data frames.
    #
    # For more information, see [Transcribing streaming
    # audio](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html).
    @[::JSON::Field(key: "AudioStream", ignore: true)]
    @audio_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type)? = nil
    define_field_accessors(audio_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type))

    # Specify the name of the custom vocabulary filter that you want to use
    # when processing your transcription. Note that vocabulary filter names
    # are case sensitive.
    #
    # If the language of the specified custom vocabulary filter doesn't
    # match the language identified in your media, the vocabulary filter is
    # not applied to your transcription.
    #
    # **Important:**
    #
    # This parameter is **not** intended for use with the `IdentifyLanguage`
    # parameter. If you're including `IdentifyLanguage` in your request and
    # want to use one or more vocabulary filters with your transcription,
    # use the `VocabularyFilterNames` parameter instead.
    #
    # For more information, see [Using vocabulary filtering with unwanted
    # words](https://docs.aws.amazon.com/transcribe/latest/dg/vocabulary-filtering.html).
    @[::JSON::Field(key: "VocabularyFilterName", ignore_serialize: true)]
    @vocabulary_filter_name : ::String? = nil
    define_field_accessors(vocabulary_filter_name, ::String)

    # Specify how you want your vocabulary filter applied to your
    # transcript.
    #
    # To replace words with `***`, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    @[::JSON::Field(key: "VocabularyFilterMethod", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::VocabularyFilterMethod)]
    @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil
    define_field_accessors(vocabulary_filter_method, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))

    # Enables speaker partitioning (diarization) in your transcription
    # output. Speaker partitioning labels the speech from individual
    # speakers in your media file.
    #
    # For more information, see [Partitioning speakers
    # (diarization)](https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html).
    @[::JSON::Field(key: "ShowSpeakerLabel", ignore_serialize: true)]
    @show_speaker_label : ::Bool? = nil
    define_field_accessors(show_speaker_label, ::Bool)

    # Enables channel identification in multi-channel audio.
    #
    # Channel identification transcribes the audio on each channel
    # independently, then appends the output for each channel into one
    # transcript.
    #
    # If you have multi-channel audio and do not enable channel
    # identification, your audio is transcribed in a continuous manner and
    # your transcript is not separated by channel.
    #
    # If you include `EnableChannelIdentification` in your request, you must
    # also include `NumberOfChannels`.
    #
    # For more information, see [Transcribing multi-channel
    # audio](https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html).
    @[::JSON::Field(key: "EnableChannelIdentification", ignore_serialize: true)]
    @enable_channel_identification : ::Bool? = nil
    define_field_accessors(enable_channel_identification, ::Bool)

    # Specify the number of channels in your audio stream. This value must
    # be `2`, as only two channels are supported. If your audio doesn't
    # contain multiple channels, do not include this parameter in your
    # request.
    #
    # If you include `NumberOfChannels` in your request, you must also
    # include `EnableChannelIdentification`.
    @[::JSON::Field(key: "NumberOfChannels", ignore_serialize: true)]
    @number_of_channels : ::Int32? = nil
    define_field_accessors(number_of_channels, ::Int32)

    # Enables partial result stabilization for your transcription. Partial
    # result stabilization can reduce latency in your output, but may impact
    # accuracy. For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization).
    @[::JSON::Field(key: "EnablePartialResultsStabilization", ignore_serialize: true)]
    @enable_partial_results_stabilization : ::Bool? = nil
    define_field_accessors(enable_partial_results_stabilization, ::Bool)

    # Specify the level of stability to use when you enable partial results
    # stabilization (`EnablePartialResultsStabilization`).
    #
    # Low stability provides the highest accuracy. High stability
    # transcribes faster, but with slightly lower accuracy.
    #
    # For more information, see [Partial-result
    # stabilization](https://docs.aws.amazon.com/transcribe/latest/dg/streaming.html#streaming-partial-result-stabilization).
    @[::JSON::Field(key: "PartialResultsStability", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::PartialResultsStability)]
    @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil
    define_field_accessors(partial_results_stability, (AWS::TranscribeStreaming::PartialResultsStability | ::String))

    # Labels all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content identification is performed at the segment level; PII
    # specified in `PiiEntityTypes` is flagged upon complete transcription
    # of an audio segment. If you don't include `PiiEntityTypes` in your
    # request, all PII is identified.
    #
    # You can’t set `ContentIdentificationType` and `ContentRedactionType`
    # in the same request. If you set both, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html).
    @[::JSON::Field(key: "ContentIdentificationType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentIdentificationType)]
    @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil
    define_field_accessors(content_identification_type, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))

    # Redacts all personally identifiable information (PII) identified in
    # your transcript.
    #
    # Content redaction is performed at the segment level; PII specified in
    # `PiiEntityTypes` is redacted upon complete transcription of an audio
    # segment. If you don't include `PiiEntityTypes` in your request, all
    # PII is redacted.
    #
    # You can’t set `ContentRedactionType` and `ContentIdentificationType`
    # in the same request. If you set both, your request returns a
    # `BadRequestException`.
    #
    # For more information, see [Redacting or identifying personally
    # identifiable
    # information](https://docs.aws.amazon.com/transcribe/latest/dg/pii-redaction.html).
    @[::JSON::Field(key: "ContentRedactionType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentRedactionType)]
    @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil
    define_field_accessors(content_redaction_type, (AWS::TranscribeStreaming::ContentRedactionType | ::String))

    # Specify which types of personally identifiable information (PII) you
    # want to redact in your transcript. You can include as many types as
    # you'd like, or you can select `ALL`.
    #
    # Values must be comma-separated and can include: `ADDRESS`,
    # `BANK_ACCOUNT_NUMBER`, `BANK_ROUTING`, `CREDIT_DEBIT_CVV`,
    # `CREDIT_DEBIT_EXPIRY`, `CREDIT_DEBIT_NUMBER`, `EMAIL`, `NAME`,
    # `PHONE`, `PIN`, `SSN`, `AGE`, `DATE_TIME`, `LICENSE_PLATE`,
    # `PASSPORT_NUMBER`, `PASSWORD`, `USERNAME`,
    # `VEHICLE_IDENTIFICATION_NUMBER`, or `ALL`.
    #
    # Note that if you include `PiiEntityTypes` in your request, you must
    # also include `ContentIdentificationType` or `ContentRedactionType`.
    #
    # If you include `ContentRedactionType` or `ContentIdentificationType`
    # in your request, but do not include `PiiEntityTypes`, all PII is
    # redacted or identified.
    @[::JSON::Field(key: "PiiEntityTypes", ignore_serialize: true)]
    @pii_entity_types : ::String? = nil
    define_field_accessors(pii_entity_types, ::String)

    # Specify the name of the custom language model that you want to use
    # when processing your transcription. Note that language model names are
    # case sensitive.
    #
    # The language of the specified language model must match the language
    # code you specify in your transcription request. If the languages don't
    # match, the custom language model isn't applied. There are no errors or
    # warnings associated with a language mismatch.
    #
    # For more information, see [Custom language
    # models](https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html).
    @[::JSON::Field(key: "LanguageModelName", ignore_serialize: true)]
    @language_model_name : ::String? = nil
    define_field_accessors(language_model_name, ::String)

    # Enables automatic language identification for your transcription.
    #
    # If you include `IdentifyLanguage`, you must include a list of language
    # codes, using `LanguageOptions`, that you think may be present in your
    # audio stream.
    #
    # You can also include a preferred language using `PreferredLanguage`.
    # Adding a preferred language can help Amazon Transcribe identify the
    # language faster than if you omit this parameter.
    #
    # If you have multi-channel audio that contains different languages on
    # each channel, and you've enabled channel identification, automatic
    # language identification identifies the dominant language on each audio
    # channel.
    #
    # Note that you must include either `LanguageCode` or `IdentifyLanguage`
    # or `IdentifyMultipleLanguages` in your request. If you include more
    # than one of these parameters, your transcription job fails.
    #
    # Streaming language identification can't be combined with custom
    # language models or redaction.
    @[::JSON::Field(key: "IdentifyLanguage", ignore_serialize: true)]
    @identify_language : ::Bool? = nil
    define_field_accessors(identify_language, ::Bool)

    # Specify two or more language codes that represent the languages you
    # think may be present in your media; including more than five is not
    # recommended.
    #
    # Including language options can improve the accuracy of language
    # identification.
    #
    # If you include `LanguageOptions` in your request, you must also
    # include `IdentifyLanguage` or `IdentifyMultipleLanguages`.
    #
    # For a list of languages supported with Amazon Transcribe streaming,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    #
    # **Important:**
    #
    # You can only include one language dialect per language per stream. For
    # example, you cannot include `en-US` and `en-AU` in the same request.
    @[::JSON::Field(key: "LanguageOptions", ignore_serialize: true)]
    @language_options : ::String? = nil
    define_field_accessors(language_options, ::String)

    # Specify a preferred language from the subset of languages codes you
    # specified in `LanguageOptions`.
    #
    # You can only use this parameter if you've included `IdentifyLanguage`
    # and `LanguageOptions` in your request.
    @[::JSON::Field(key: "PreferredLanguage", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::LanguageCode)]
    @preferred_language : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil
    define_field_accessors(preferred_language, (AWS::TranscribeStreaming::LanguageCode | ::String))

    # Enables automatic multi-language identification in your transcription
    # job request. Use this parameter if your stream contains more than one
    # language. If your stream contains only one language, use
    # IdentifyLanguage instead.
    #
    # If you include `IdentifyMultipleLanguages`, you must include a list of
    # language codes, using `LanguageOptions`, that you think may be present
    # in your stream.
    #
    # If you want to apply a custom vocabulary or a custom vocabulary filter
    # to your automatic multiple language identification request, include
    # `VocabularyNames` or `VocabularyFilterNames`.
    #
    # Note that you must include one of `LanguageCode`, `IdentifyLanguage`,
    # or `IdentifyMultipleLanguages` in your request. If you include more
    # than one of these parameters, your transcription job fails.
    @[::JSON::Field(key: "IdentifyMultipleLanguages", ignore_serialize: true)]
    @identify_multiple_languages : ::Bool? = nil
    define_field_accessors(identify_multiple_languages, ::Bool)

    # Specify the names of the custom vocabularies that you want to use when
    # processing your transcription. Note that vocabulary names are case
    # sensitive.
    #
    # If none of the languages of the specified custom vocabularies match
    # the language identified in your media, your job fails.
    #
    # **Important:**
    #
    # This parameter is only intended for use **with** the
    # `IdentifyLanguage` parameter. If you're **not** including
    # `IdentifyLanguage` in your request and want to use a custom vocabulary
    # with your transcription, use the `VocabularyName` parameter instead.
    #
    # For more information, see [Custom
    # vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html).
    @[::JSON::Field(key: "VocabularyNames", ignore_serialize: true)]
    @vocabulary_names : ::String? = nil
    define_field_accessors(vocabulary_names, ::String)

    # Specify the names of the custom vocabulary filters that you want to
    # use when processing your transcription. Note that vocabulary filter
    # names are case sensitive.
    #
    # If none of the languages of the specified custom vocabulary filters
    # match the language identified in your media, your job fails.
    #
    # **Important:**
    #
    # This parameter is only intended for use **with** the
    # `IdentifyLanguage` parameter. If you're **not** including
    # `IdentifyLanguage` in your request and want to use a custom vocabulary
    # filter with your transcription, use the `VocabularyFilterName`
    # parameter instead.
    #
    # For more information, see [Using vocabulary filtering with unwanted
    # words](https://docs.aws.amazon.com/transcribe/latest/dg/vocabulary-filtering.html).
    @[::JSON::Field(key: "VocabularyFilterNames", ignore_serialize: true)]
    @vocabulary_filter_names : ::String? = nil
    define_field_accessors(vocabulary_filter_names, ::String)

    # Specify the time window, in minutes, during which your transcription
    # session can be resumed, measured from the stream start time. This
    # optional parameter accepts integer values from 1 to 300 (5 hours).
    #
    # For example, if your stream starts at 1 PM and you specify a
    # `SessionResumeWindow` of 30 minutes, you can reconnect to the session
    # as many times as you want until 1:30 PM.
    @[::JSON::Field(key: "SessionResumeWindow", ignore_serialize: true)]
    @session_resume_window : ::Int32? = nil
    define_field_accessors(session_resume_window, ::Int32)

    # Specify how numbers, dates, and other alphanumeric entities are
    # rendered in your transcription results.
    #
    # - `WRITTEN` renders these entities in their standard written form (for
    #   example, `$50`, `10:30 AM`, and `101`).
    # - `SPOKEN` renders these entities as words, exactly as they were
    #   spoken (for example, `fifty dollars`, `ten thirty a m`, and `one oh
    #   one`).
    #
    # If you don't specify a value, Amazon Transcribe uses `WRITTEN` by
    # default.
    @[::JSON::Field(key: "TranscriptFormat", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::TranscriptFormat)]
    @transcript_format : (AWS::TranscribeStreaming::TranscriptFormat | ::String)? = nil
    define_field_accessors(transcript_format, (AWS::TranscribeStreaming::TranscriptFormat | ::String))

    def initialize(
      @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil,
      @vocabulary_name : ::String? = nil,
      @session_id : ::String? = nil,
      @audio_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::AudioStream::Type)? = nil,
      @vocabulary_filter_name : ::String? = nil,
      @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil,
      @show_speaker_label : ::Bool? = nil,
      @enable_channel_identification : ::Bool? = nil,
      @number_of_channels : ::Int32? = nil,
      @enable_partial_results_stabilization : ::Bool? = nil,
      @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil,
      @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil,
      @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil,
      @pii_entity_types : ::String? = nil,
      @language_model_name : ::String? = nil,
      @identify_language : ::Bool? = nil,
      @language_options : ::String? = nil,
      @preferred_language : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil,
      @identify_multiple_languages : ::Bool? = nil,
      @vocabulary_names : ::String? = nil,
      @vocabulary_filter_names : ::String? = nil,
      @session_resume_window : ::Int32? = nil,
      @transcript_format : (AWS::TranscribeStreaming::TranscriptFormat | ::String)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __language_code = @language_code
      headers.add("x-amzn-transcribe-language-code", AWS::Core::HttpField.to_header(__language_code)) unless __language_code.nil?
      __media_sample_rate_hertz = @media_sample_rate_hertz
      headers.add("x-amzn-transcribe-sample-rate", AWS::Core::HttpField.to_header(__media_sample_rate_hertz)) unless __media_sample_rate_hertz.nil?
      __media_encoding = @media_encoding
      headers.add("x-amzn-transcribe-media-encoding", AWS::Core::HttpField.to_header(__media_encoding)) unless __media_encoding.nil?
      __vocabulary_name = @vocabulary_name
      headers.add("x-amzn-transcribe-vocabulary-name", AWS::Core::HttpField.to_header(__vocabulary_name)) unless __vocabulary_name.nil?
      __session_id = @session_id
      headers.add("x-amzn-transcribe-session-id", AWS::Core::HttpField.to_header(__session_id)) unless __session_id.nil?
      __vocabulary_filter_name = @vocabulary_filter_name
      headers.add("x-amzn-transcribe-vocabulary-filter-name", AWS::Core::HttpField.to_header(__vocabulary_filter_name)) unless __vocabulary_filter_name.nil?
      __vocabulary_filter_method = @vocabulary_filter_method
      headers.add("x-amzn-transcribe-vocabulary-filter-method", AWS::Core::HttpField.to_header(__vocabulary_filter_method)) unless __vocabulary_filter_method.nil?
      __show_speaker_label = @show_speaker_label
      headers.add("x-amzn-transcribe-show-speaker-label", AWS::Core::HttpField.to_header(__show_speaker_label)) unless __show_speaker_label.nil?
      __enable_channel_identification = @enable_channel_identification
      headers.add("x-amzn-transcribe-enable-channel-identification", AWS::Core::HttpField.to_header(__enable_channel_identification)) unless __enable_channel_identification.nil?
      __number_of_channels = @number_of_channels
      headers.add("x-amzn-transcribe-number-of-channels", AWS::Core::HttpField.to_header(__number_of_channels)) unless __number_of_channels.nil?
      __enable_partial_results_stabilization = @enable_partial_results_stabilization
      headers.add("x-amzn-transcribe-enable-partial-results-stabilization", AWS::Core::HttpField.to_header(__enable_partial_results_stabilization)) unless __enable_partial_results_stabilization.nil?
      __partial_results_stability = @partial_results_stability
      headers.add("x-amzn-transcribe-partial-results-stability", AWS::Core::HttpField.to_header(__partial_results_stability)) unless __partial_results_stability.nil?
      __content_identification_type = @content_identification_type
      headers.add("x-amzn-transcribe-content-identification-type", AWS::Core::HttpField.to_header(__content_identification_type)) unless __content_identification_type.nil?
      __content_redaction_type = @content_redaction_type
      headers.add("x-amzn-transcribe-content-redaction-type", AWS::Core::HttpField.to_header(__content_redaction_type)) unless __content_redaction_type.nil?
      __pii_entity_types = @pii_entity_types
      headers.add("x-amzn-transcribe-pii-entity-types", AWS::Core::HttpField.to_header(__pii_entity_types)) unless __pii_entity_types.nil?
      __language_model_name = @language_model_name
      headers.add("x-amzn-transcribe-language-model-name", AWS::Core::HttpField.to_header(__language_model_name)) unless __language_model_name.nil?
      __identify_language = @identify_language
      headers.add("x-amzn-transcribe-identify-language", AWS::Core::HttpField.to_header(__identify_language)) unless __identify_language.nil?
      __language_options = @language_options
      headers.add("x-amzn-transcribe-language-options", AWS::Core::HttpField.to_header(__language_options)) unless __language_options.nil?
      __preferred_language = @preferred_language
      headers.add("x-amzn-transcribe-preferred-language", AWS::Core::HttpField.to_header(__preferred_language)) unless __preferred_language.nil?
      __identify_multiple_languages = @identify_multiple_languages
      headers.add("x-amzn-transcribe-identify-multiple-languages", AWS::Core::HttpField.to_header(__identify_multiple_languages)) unless __identify_multiple_languages.nil?
      __vocabulary_names = @vocabulary_names
      headers.add("x-amzn-transcribe-vocabulary-names", AWS::Core::HttpField.to_header(__vocabulary_names)) unless __vocabulary_names.nil?
      __vocabulary_filter_names = @vocabulary_filter_names
      headers.add("x-amzn-transcribe-vocabulary-filter-names", AWS::Core::HttpField.to_header(__vocabulary_filter_names)) unless __vocabulary_filter_names.nil?
      __session_resume_window = @session_resume_window
      headers.add("x-amzn-transcribe-session-resume-window", AWS::Core::HttpField.to_header(__session_resume_window)) unless __session_resume_window.nil?
      __transcript_format = @transcript_format
      headers.add("x-amzn-transcribe-transcript-format", AWS::Core::HttpField.to_header(__transcript_format)) unless __transcript_format.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("StartStreamTranscriptionRequest", "media_sample_rate_hertz") if @media_sample_rate_hertz.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartStreamTranscriptionRequest", "media_encoding") if @media_encoding.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartStreamTranscriptionRequest", "audio_stream") if @audio_stream.nil?
      @audio_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::TranscribeStreaming::AudioStream::Variants::AudioEvent
            __u1.value.validate!
          when AWS::TranscribeStreaming::AudioStream::Variants::ConfigurationEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::LanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MediaEncoding | ::String))
      result.vocabulary_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-name"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.audio_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::TranscribeStreaming::AudioStream.from_json(payload_body) : nil
      result.vocabulary_filter_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-name"]?, ::String)
      result.vocabulary_filter_method = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-method"]?, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))
      result.show_speaker_label = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-show-speaker-label"]?, ::Bool)
      result.enable_channel_identification = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-channel-identification"]?, ::Bool)
      result.number_of_channels = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-number-of-channels"]?, ::Int32)
      result.enable_partial_results_stabilization = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-partial-results-stabilization"]?, ::Bool)
      result.partial_results_stability = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-partial-results-stability"]?, (AWS::TranscribeStreaming::PartialResultsStability | ::String))
      result.content_identification_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-identification-type"]?, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))
      result.content_redaction_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-redaction-type"]?, (AWS::TranscribeStreaming::ContentRedactionType | ::String))
      result.pii_entity_types = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-pii-entity-types"]?, ::String)
      result.language_model_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-model-name"]?, ::String)
      result.identify_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-identify-language"]?, ::Bool)
      result.language_options = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-options"]?, ::String)
      result.preferred_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-preferred-language"]?, (AWS::TranscribeStreaming::LanguageCode | ::String))
      result.identify_multiple_languages = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-identify-multiple-languages"]?, ::Bool)
      result.vocabulary_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-names"]?, ::String)
      result.vocabulary_filter_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-names"]?, ::String)
      result.session_resume_window = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-resume-window"]?, ::Int32)
      result.transcript_format = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-transcript-format"]?, (AWS::TranscribeStreaming::TranscriptFormat | ::String))
      result
    end
  end

  class StartStreamTranscriptionResponse
    include ::JSON::Serializable

    # Provides the identifier for your streaming request.
    @[::JSON::Field(key: "RequestId", ignore_serialize: true)]
    @request_id : ::String? = nil
    define_field_accessors(request_id, ::String)

    # Provides the language code that you specified in your request.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::LanguageCode)]
    @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::TranscribeStreaming::LanguageCode | ::String))

    # Provides the sample rate that you specified in your request.
    @[::JSON::Field(key: "MediaSampleRateHertz", ignore_serialize: true)]
    @media_sample_rate_hertz : ::Int32? = nil
    define_field_accessors(media_sample_rate_hertz, ::Int32)

    # Provides the media encoding you specified in your request.
    @[::JSON::Field(key: "MediaEncoding", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::MediaEncoding)]
    @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil
    define_field_accessors(media_encoding, (AWS::TranscribeStreaming::MediaEncoding | ::String))

    # Provides the name of the custom vocabulary that you specified in your
    # request.
    @[::JSON::Field(key: "VocabularyName", ignore_serialize: true)]
    @vocabulary_name : ::String? = nil
    define_field_accessors(vocabulary_name, ::String)

    # Provides the identifier for your transcription session.
    @[::JSON::Field(key: "SessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # Provides detailed information about your streaming session.
    @[::JSON::Field(key: "TranscriptResultStream", ignore: true)]
    @transcript_result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::TranscriptResultStream::Type)? = nil
    define_field_accessors(transcript_result_stream, ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::TranscriptResultStream::Type))

    # Provides the name of the custom vocabulary filter that you specified
    # in your request.
    @[::JSON::Field(key: "VocabularyFilterName", ignore_serialize: true)]
    @vocabulary_filter_name : ::String? = nil
    define_field_accessors(vocabulary_filter_name, ::String)

    # Provides the vocabulary filtering method used in your transcription.
    @[::JSON::Field(key: "VocabularyFilterMethod", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::VocabularyFilterMethod)]
    @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil
    define_field_accessors(vocabulary_filter_method, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))

    # Shows whether speaker partitioning was enabled for your transcription.
    @[::JSON::Field(key: "ShowSpeakerLabel", ignore_serialize: true)]
    @show_speaker_label : ::Bool? = false
    define_field_accessors(show_speaker_label, ::Bool)

    # Shows whether channel identification was enabled for your
    # transcription.
    @[::JSON::Field(key: "EnableChannelIdentification", ignore_serialize: true)]
    @enable_channel_identification : ::Bool? = false
    define_field_accessors(enable_channel_identification, ::Bool)

    # Provides the number of channels that you specified in your request.
    @[::JSON::Field(key: "NumberOfChannels", ignore_serialize: true)]
    @number_of_channels : ::Int32? = nil
    define_field_accessors(number_of_channels, ::Int32)

    # Shows whether partial results stabilization was enabled for your
    # transcription.
    @[::JSON::Field(key: "EnablePartialResultsStabilization", ignore_serialize: true)]
    @enable_partial_results_stabilization : ::Bool? = false
    define_field_accessors(enable_partial_results_stabilization, ::Bool)

    # Provides the stabilization level used for your transcription.
    @[::JSON::Field(key: "PartialResultsStability", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::PartialResultsStability)]
    @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil
    define_field_accessors(partial_results_stability, (AWS::TranscribeStreaming::PartialResultsStability | ::String))

    # Shows whether content identification was enabled for your
    # transcription.
    @[::JSON::Field(key: "ContentIdentificationType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentIdentificationType)]
    @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil
    define_field_accessors(content_identification_type, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))

    # Shows whether content redaction was enabled for your transcription.
    @[::JSON::Field(key: "ContentRedactionType", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::ContentRedactionType)]
    @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil
    define_field_accessors(content_redaction_type, (AWS::TranscribeStreaming::ContentRedactionType | ::String))

    # Lists the PII entity types you specified in your request.
    @[::JSON::Field(key: "PiiEntityTypes", ignore_serialize: true)]
    @pii_entity_types : ::String? = nil
    define_field_accessors(pii_entity_types, ::String)

    # Provides the name of the custom language model that you specified in
    # your request.
    @[::JSON::Field(key: "LanguageModelName", ignore_serialize: true)]
    @language_model_name : ::String? = nil
    define_field_accessors(language_model_name, ::String)

    # Shows whether automatic language identification was enabled for your
    # transcription.
    @[::JSON::Field(key: "IdentifyLanguage", ignore_serialize: true)]
    @identify_language : ::Bool? = false
    define_field_accessors(identify_language, ::Bool)

    # Provides the language codes that you specified in your request.
    @[::JSON::Field(key: "LanguageOptions", ignore_serialize: true)]
    @language_options : ::String? = nil
    define_field_accessors(language_options, ::String)

    # Provides the preferred language that you specified in your request.
    @[::JSON::Field(key: "PreferredLanguage", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::LanguageCode)]
    @preferred_language : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil
    define_field_accessors(preferred_language, (AWS::TranscribeStreaming::LanguageCode | ::String))

    # Shows whether automatic multi-language identification was enabled for
    # your transcription.
    @[::JSON::Field(key: "IdentifyMultipleLanguages", ignore_serialize: true)]
    @identify_multiple_languages : ::Bool? = false
    define_field_accessors(identify_multiple_languages, ::Bool)

    # Provides the names of the custom vocabularies that you specified in
    # your request.
    @[::JSON::Field(key: "VocabularyNames", ignore_serialize: true)]
    @vocabulary_names : ::String? = nil
    define_field_accessors(vocabulary_names, ::String)

    # Provides the names of the custom vocabulary filters that you specified
    # in your request.
    @[::JSON::Field(key: "VocabularyFilterNames", ignore_serialize: true)]
    @vocabulary_filter_names : ::String? = nil
    define_field_accessors(vocabulary_filter_names, ::String)

    # Provides the session resume window, in minutes, that you specified in
    # your request.
    @[::JSON::Field(key: "SessionResumeWindow", ignore_serialize: true)]
    @session_resume_window : ::Int32? = nil
    define_field_accessors(session_resume_window, ::Int32)

    # Provides the transcript format that you specified in your request.
    @[::JSON::Field(key: "TranscriptFormat", ignore_serialize: true, converter: AWS::TranscribeStreaming::Converters::TranscriptFormat)]
    @transcript_format : (AWS::TranscribeStreaming::TranscriptFormat | ::String)? = nil
    define_field_accessors(transcript_format, (AWS::TranscribeStreaming::TranscriptFormat | ::String))

    def initialize(
      @request_id : ::String? = nil,
      @language_code : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil,
      @media_sample_rate_hertz : ::Int32? = nil,
      @media_encoding : (AWS::TranscribeStreaming::MediaEncoding | ::String)? = nil,
      @vocabulary_name : ::String? = nil,
      @session_id : ::String? = nil,
      @transcript_result_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::TranscriptResultStream::Type)? = nil,
      @vocabulary_filter_name : ::String? = nil,
      @vocabulary_filter_method : (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String)? = nil,
      @show_speaker_label : ::Bool? = false,
      @enable_channel_identification : ::Bool? = false,
      @number_of_channels : ::Int32? = nil,
      @enable_partial_results_stabilization : ::Bool? = false,
      @partial_results_stability : (AWS::TranscribeStreaming::PartialResultsStability | ::String)? = nil,
      @content_identification_type : (AWS::TranscribeStreaming::ContentIdentificationType | ::String)? = nil,
      @content_redaction_type : (AWS::TranscribeStreaming::ContentRedactionType | ::String)? = nil,
      @pii_entity_types : ::String? = nil,
      @language_model_name : ::String? = nil,
      @identify_language : ::Bool? = false,
      @language_options : ::String? = nil,
      @preferred_language : (AWS::TranscribeStreaming::LanguageCode | ::String)? = nil,
      @identify_multiple_languages : ::Bool? = false,
      @vocabulary_names : ::String? = nil,
      @vocabulary_filter_names : ::String? = nil,
      @session_resume_window : ::Int32? = nil,
      @transcript_format : (AWS::TranscribeStreaming::TranscriptFormat | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::TranscribeStreaming::TranscriptResultStream::Type)) : self
      result = new
      result.transcript_result_stream = event_stream
      result.request_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-request-id"]?, ::String)
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-code"]?, (AWS::TranscribeStreaming::LanguageCode | ::String))
      result.media_sample_rate_hertz = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-sample-rate"]?, ::Int32)
      result.media_encoding = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-media-encoding"]?, (AWS::TranscribeStreaming::MediaEncoding | ::String))
      result.vocabulary_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-name"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-id"]?, ::String)
      result.vocabulary_filter_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-name"]?, ::String)
      result.vocabulary_filter_method = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-method"]?, (AWS::TranscribeStreaming::VocabularyFilterMethod | ::String))
      result.show_speaker_label = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-show-speaker-label"]?, ::Bool)
      result.enable_channel_identification = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-channel-identification"]?, ::Bool)
      result.number_of_channels = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-number-of-channels"]?, ::Int32)
      result.enable_partial_results_stabilization = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-enable-partial-results-stabilization"]?, ::Bool)
      result.partial_results_stability = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-partial-results-stability"]?, (AWS::TranscribeStreaming::PartialResultsStability | ::String))
      result.content_identification_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-identification-type"]?, (AWS::TranscribeStreaming::ContentIdentificationType | ::String))
      result.content_redaction_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-content-redaction-type"]?, (AWS::TranscribeStreaming::ContentRedactionType | ::String))
      result.pii_entity_types = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-pii-entity-types"]?, ::String)
      result.language_model_name = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-model-name"]?, ::String)
      result.identify_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-identify-language"]?, ::Bool)
      result.language_options = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-language-options"]?, ::String)
      result.preferred_language = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-preferred-language"]?, (AWS::TranscribeStreaming::LanguageCode | ::String))
      result.identify_multiple_languages = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-identify-multiple-languages"]?, ::Bool)
      result.vocabulary_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-names"]?, ::String)
      result.vocabulary_filter_names = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-vocabulary-filter-names"]?, ::String)
      result.session_resume_window = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-session-resume-window"]?, ::Int32)
      result.transcript_format = AWS::Core::HttpField.from_header(response.headers["x-amzn-transcribe-transcript-format"]?, (AWS::TranscribeStreaming::TranscriptFormat | ::String))
      result
    end
  end

  # Contains the timestamp range (start time through end time) of a matched
  # category.
  class TimestampRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds, from the beginning of the audio stream to
    # the start of the category match.
    member begin_offset_millis : ::Int64, "BeginOffsetMillis"

    # The time, in milliseconds, from the beginning of the audio stream to
    # the end of the category match.
    member end_offset_millis : ::Int64, "EndOffsetMillis"

    define_shape_methods
  end

  # The `Transcript` associated with a .
  #
  # `Transcript` contains `Results`, which contains a set of transcription
  # results from one or more audio segments, along with additional
  # information per your request parameters.
  class Transcript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a set of transcription results from one or more audio
    # segments, along with additional information per your request
    # parameters. This can include information relating to alternative
    # transcriptions, channel identification, partial result stabilization,
    # language identification, and other transcription-related data.
    member results : ::Array(AWS::TranscribeStreaming::Result), "Results"

    define_shape_methods
  end

  # The `TranscriptEvent` associated with a `TranscriptResultStream`.
  #
  # Contains a set of transcription results from one or more audio segments,
  # along with additional information per your request parameters.
  class TranscriptEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains `Results`, which contains a set of transcription results from
    # one or more audio segments, along with additional information per your
    # request parameters. This can include information relating to
    # alternative transcriptions, channel identification, partial result
    # stabilization, language identification, and other
    # transcription-related data.
    member transcript : AWS::TranscribeStreaming::Transcript, "Transcript"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::TranscriptFormat, TranscriptFormat,
    {Spoken, "spoken", ""},
    {Written, "written", ""},
  )

  # Contains detailed information about your streaming session.
  module TranscriptResultStream
    module Readers
      define_variant_readers(
        {as_transcript_event, Variants::TranscriptEvent, AWS::TranscribeStreaming::TranscriptEvent},
        {as_bad_request_exception, Variants::BadRequestException, AWS::TranscribeStreaming::BadRequestException},
        {as_limit_exceeded_exception, Variants::LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
        {as_internal_failure_exception, Variants::InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
        {as_conflict_exception, Variants::ConflictException, AWS::TranscribeStreaming::ConflictException},
        {as_service_unavailable_exception, Variants::ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains `Transcript`, which contains `Results`. The object contains a
      # set of transcription results from one or more audio segments, along
      # with additional information per your request parameters.
      class TranscriptEvent
        getter value : AWS::TranscribeStreaming::TranscriptEvent

        def initialize(@value : AWS::TranscribeStreaming::TranscriptEvent)
        end

        include Readers
        override_variant_reader(as_transcript_event, AWS::TranscribeStreaming::TranscriptEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::TranscriptEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A client error occurred when the stream was created. Check the
      # parameters of the request and try your request again.
      class BadRequestException
        getter value : AWS::TranscribeStreaming::BadRequestException

        def initialize(@value : AWS::TranscribeStreaming::BadRequestException)
        end

        include Readers
        override_variant_reader(as_bad_request_exception, AWS::TranscribeStreaming::BadRequestException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::BadRequestException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Your client has exceeded one of the Amazon Transcribe limits,
      # typically the concurrent stream service quota. This error can also
      # occur if a stream exceeds the maximum session duration. In rare cases,
      # this error can also occur if you increase your number of concurrent
      # streams too quickly. Reduce your number of concurrent streams and try
      # your request again using an exponential backoff strategy.
      class LimitExceededException
        getter value : AWS::TranscribeStreaming::LimitExceededException

        def initialize(@value : AWS::TranscribeStreaming::LimitExceededException)
        end

        include Readers
        override_variant_reader(as_limit_exceeded_exception, AWS::TranscribeStreaming::LimitExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::LimitExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A problem occurred while processing the audio. Amazon Transcribe
      # terminated processing.
      class InternalFailureException
        getter value : AWS::TranscribeStreaming::InternalFailureException

        def initialize(@value : AWS::TranscribeStreaming::InternalFailureException)
        end

        include Readers
        override_variant_reader(as_internal_failure_exception, AWS::TranscribeStreaming::InternalFailureException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::InternalFailureException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A new stream started with the same session ID. The current stream has
      # been terminated.
      class ConflictException
        getter value : AWS::TranscribeStreaming::ConflictException

        def initialize(@value : AWS::TranscribeStreaming::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::TranscribeStreaming::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The service is currently unavailable. Try your request later.
      class ServiceUnavailableException
        getter value : AWS::TranscribeStreaming::ServiceUnavailableException

        def initialize(@value : AWS::TranscribeStreaming::ServiceUnavailableException)
        end

        include Readers
        override_variant_reader(as_service_unavailable_exception, AWS::TranscribeStreaming::ServiceUnavailableException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::TranscribeStreaming::ServiceUnavailableException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TranscriptEvent | Variants::BadRequestException | Variants::LimitExceededException | Variants::InternalFailureException | Variants::ConflictException | Variants::ServiceUnavailableException | Unknown

    define_variant_factories(
      {transcript_event, TranscriptEvent, AWS::TranscribeStreaming::TranscriptEvent},
      {bad_request_exception, BadRequestException, AWS::TranscribeStreaming::BadRequestException},
      {limit_exceeded_exception, LimitExceededException, AWS::TranscribeStreaming::LimitExceededException},
      {internal_failure_exception, InternalFailureException, AWS::TranscribeStreaming::InternalFailureException},
      {conflict_exception, ConflictException, AWS::TranscribeStreaming::ConflictException},
      {service_unavailable_exception, ServiceUnavailableException, AWS::TranscribeStreaming::ServiceUnavailableException},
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
                 when "TranscriptEvent"             then Variants::TranscriptEvent.new(pull)
                 when "BadRequestException"         then Variants::BadRequestException.new(pull)
                 when "LimitExceededException"      then Variants::LimitExceededException.new(pull)
                 when "InternalFailureException"    then Variants::InternalFailureException.new(pull)
                 when "ConflictException"           then Variants::ConflictException.new(pull)
                 when "ServiceUnavailableException" then Variants::ServiceUnavailableException.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TranscriptResultStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TranscriptResultStream",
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
              in Variants::TranscriptEvent             then "TranscriptEvent"
              in Variants::BadRequestException         then "BadRequestException"
              in Variants::LimitExceededException      then "LimitExceededException"
              in Variants::InternalFailureException    then "InternalFailureException"
              in Variants::ConflictException           then "ConflictException"
              in Variants::ServiceUnavailableException then "ServiceUnavailableException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("TranscribeStreaming::TranscriptResultStream::Unknown"))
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
        pull.read_array { arr << ::AWS::TranscribeStreaming::TranscriptResultStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::TranscribeStreaming::TranscriptResultStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::TranscribeStreaming::TranscriptResultStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::TranscribeStreaming::TranscriptResultStream.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::Type, Type,
    {Conversation, "CONVERSATION", ""},
    {Dictation, "DICTATION", ""},
  )

  # Contains set of transcription results from one or more audio segments,
  # along with additional information about the parameters included in your
  # request. For example, channel definitions, partial result stabilization,
  # sentiment, and issue detection.
  class UtteranceEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier that is associated with the specified
    # `UtteranceEvent`.
    member utterance_id : ::String, "UtteranceId"

    # Indicates whether the segment in the `UtteranceEvent` is complete
    # (`FALSE`) or partial (`TRUE`).
    member is_partial : ::Bool, "IsPartial", default: false

    # Provides the role of the speaker for each audio channel, either
    # `CUSTOMER` or `AGENT`.
    member participant_role : (AWS::TranscribeStreaming::ParticipantRole | ::String), "ParticipantRole", converter: AWS::TranscribeStreaming::Converters::ParticipantRole

    # The time, in milliseconds, from the beginning of the audio stream to
    # the start of the `UtteranceEvent`.
    member begin_offset_millis : ::Int64, "BeginOffsetMillis"

    # The time, in milliseconds, from the beginning of the audio stream to
    # the start of the `UtteranceEvent`.
    member end_offset_millis : ::Int64, "EndOffsetMillis"

    # Contains transcribed text.
    member transcript : ::String, "Transcript"

    # Contains words, phrases, or punctuation marks that are associated with
    # the specified `UtteranceEvent`.
    member items : ::Array(AWS::TranscribeStreaming::CallAnalyticsItem), "Items"

    # Contains entities identified as personally identifiable information
    # (PII) in your transcription output.
    member entities : ::Array(AWS::TranscribeStreaming::CallAnalyticsEntity), "Entities"

    # Provides the sentiment that was detected in the specified segment.
    member sentiment : (AWS::TranscribeStreaming::Sentiment | ::String), "Sentiment", converter: AWS::TranscribeStreaming::Converters::Sentiment

    # Provides the issue that was detected in the specified segment.
    member issues_detected : ::Array(AWS::TranscribeStreaming::IssueDetected), "IssuesDetected"

    # The language code that represents the language spoken in your audio
    # stream.
    member language_code : (AWS::TranscribeStreaming::CallAnalyticsLanguageCode | ::String), "LanguageCode", converter: AWS::TranscribeStreaming::Converters::CallAnalyticsLanguageCode

    # The language code of the dominant language identified in your stream.
    member language_identification : ::Array(AWS::TranscribeStreaming::CallAnalyticsLanguageWithScore), "LanguageIdentification"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::TranscribeStreaming::VocabularyFilterMethod, VocabularyFilterMethod,
    {Remove, "remove", ""},
    {Mask, "mask", ""},
    {Tag, "tag", ""},
  )
end
