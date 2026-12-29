require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Transcribe
  # A time range, in milliseconds, between two points in your media file.
  #
  # You can use `StartTime` and `EndTime` to search a custom segment. For
  # example, setting `StartTime` to 10000 and `EndTime` to 50000 only
  # searches for your specified criteria in the audio contained between the
  # 10,000 millisecond mark and the 50,000 millisecond mark of your media
  # file. You must use `StartTime` and `EndTime` as a set; that is, if you
  # include one, you must include both.
  #
  # You can use also `First` to search from the start of the audio until the
  # time that you specify, or `Last` to search from the time that you
  # specify until the end of the audio. For example, setting `First` to
  # 50000 only searches for your specified criteria in the audio contained
  # between the start of the media file to the 50,000 millisecond mark. You
  # can use `First` and `Last` independently of each other.
  #
  # If you prefer to use percentage instead of milliseconds, see .
  class AbsoluteTimeRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time, in milliseconds, when Amazon Transcribe starts searching for
    # the specified criteria in your audio. If you include `StartTime` in
    # your request, you must also include `EndTime`.
    member start_time : ::Int64, "StartTime"

    # The time, in milliseconds, when Amazon Transcribe stops searching for
    # the specified criteria in your audio. If you include `EndTime` in your
    # request, you must also include `StartTime`.
    member end_time : ::Int64, "EndTime"

    # The time, in milliseconds, from the start of your media file until the
    # specified value. Amazon Transcribe searches for your specified
    # criteria in this time segment.
    member first : ::Int64, "First"

    # The time, in milliseconds, from the specified value until the end of
    # your media file. Amazon Transcribe searches for your specified
    # criteria in this time segment.
    member last : ::Int64, "Last"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # A code that identifies why the audio in your request was rejected.
    # Currently, `TranscribeAudio` returns this field, and only for problems
    # with your audio. It isn't returned for other validation errors.
    #
    # Possible values:
    #
    # - `audioTooLong`: The audio is longer than the maximum duration of 1
    #   hour.
    # - `audioTooShort`: The audio is shorter than 0.5 seconds.
    # - `audioFileTooLarge`: The audio is larger than the maximum size.
    # - `unsupportedAudioFormat`: The media format isn't supported.
    # - `unsupportedChannelCount`: You enabled `ChannelIdentification` and
    #   the audio has more than two channels.
    # - `invalidAudio`: Amazon Transcribe couldn't decode the audio.
    # - `mediaDownloadFailed`: Amazon Transcribe couldn't download the audio
    #   at your `MediaFileUri`.
    member reason : (AWS::Transcribe::BadRequestExceptionReason | ::String), "Reason", converter: AWS::Transcribe::Converters::BadRequestExceptionReason

    define_shape_methods
  end

  # Your request didn't pass one or more validation tests. This can occur
  # when a parameter has an invalid value, when you combine parameters in a
  # way that isn't supported, when the entity you're trying to delete
  # doesn't exist, or if it's in a non-terminal state (such as `IN
  # PROGRESS`). See the exception message field for more information.
  class BadRequestException < ServiceError
    cbor_error BadRequestExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::BadRequestExceptionReason, BadRequestExceptionReason,
    {AudioTooLong, "audioTooLong", ""},
    {AudioTooShort, "audioTooShort", ""},
    {UnsupportedAudioFormat, "unsupportedAudioFormat", ""},
    {UnsupportedChannelCount, "unsupportedChannelCount", ""},
    {InvalidAudio, "invalidAudio", ""},
    {AudioFileTooLarge, "audioFileTooLarge", ""},
    {MediaDownloadFailed, "mediaDownloadFailed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::BaseModelName, BaseModelName,
    {NarrowBand, "NarrowBand", ""},
    {WideBand, "WideBand", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::CLMLanguageCode, CLMLanguageCode,
    {EnUs, "en-US", ""},
    {HiIn, "hi-IN", ""},
    {EsUs, "es-US", ""},
    {EnGb, "en-GB", ""},
    {EnAu, "en-AU", ""},
    {DeDe, "de-DE", ""},
    {JaJp, "ja-JP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::CallAnalyticsFeature, CallAnalyticsFeature,
    {GenerativeSummarization, "GENERATIVE_SUMMARIZATION", ""},
  )

  # Provides detailed information about a Call Analytics job.
  #
  # To view the job's status, refer to `CallAnalyticsJobStatus`. If the
  # status is `COMPLETED`, the job is finished. You can find your completed
  # transcript at the URI specified in `TranscriptFileUri`. If the status is
  # `FAILED`, `FailureReason` provides details on why your transcription job
  # failed.
  #
  # If you enabled personally identifiable information (PII) redaction, the
  # redacted transcript appears at the location specified in
  # `RedactedTranscriptFileUri`.
  #
  # If you chose to redact the audio in your media file, you can find your
  # redacted media file at the location specified in the
  # `RedactedMediaFileUri` field of your response.
  class CallAnalyticsJob
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Call Analytics job. Job names are case sensitive and
    # must be unique within an Amazon Web Services account.
    member call_analytics_job_name : ::String, "CallAnalyticsJobName"

    # Provides the status of the specified Call Analytics job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `TranscriptFileUri` (or
    # `RedactedTranscriptFileUri`, if you requested transcript redaction).
    # If the status is `FAILED`, `FailureReason` provides details on why
    # your transcription job failed.
    member call_analytics_job_status : (AWS::Transcribe::CallAnalyticsJobStatus | ::String), "CallAnalyticsJobStatus", converter: AWS::Transcribe::Converters::CallAnalyticsJobStatus

    # Provides detailed information about a call analytics job, including
    # information about skipped analytics features.
    member call_analytics_job_details : AWS::Transcribe::CallAnalyticsJobDetails, "CallAnalyticsJobDetails"

    # The language code used to create your Call Analytics job. For a list
    # of supported languages and their associated language codes, refer to
    # the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    #
    # If you do not know the language spoken in your media file, you can
    # omit this field and let Amazon Transcribe automatically identify the
    # language of your media. To improve the accuracy of language
    # identification, you can include several language codes and Amazon
    # Transcribe chooses the closest match for your transcription.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The sample rate, in hertz, of the audio track in your input media
    # file.
    member media_sample_rate_hertz : ::Int32, "MediaSampleRateHertz"

    # The format of the input media file.
    member media_format : (AWS::Transcribe::MediaFormat | ::String), "MediaFormat", converter: AWS::Transcribe::Converters::MediaFormat

    # Provides the Amazon S3 location of the media file you used in your
    # Call Analytics request.
    member media : AWS::Transcribe::Media, "Media"

    member transcript : AWS::Transcribe::Transcript, "Transcript"

    # The date and time the specified Call Analytics job began processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified Call Analytics job request was made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified Call Analytics job finished
    # processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:33:13.922000-07:00` represents a transcription
    # job that started processing at 12:33 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # If `CallAnalyticsJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the Call Analytics job request failed.
    #
    # The `FailureReason` field contains one of the following values:
    #
    # - `Unsupported media format`. The media format specified in
    #   `MediaFormat` isn't valid. Refer to refer to the `MediaFormat`
    #   parameter for a list of supported formats.
    # - `The media format provided does not match the detected media
    #   format`. The media format specified in `MediaFormat` doesn't match
    #   the format of the input file. Check the media format of your media
    #   file and correct the specified value.
    # - `Invalid sample rate for audio file`. The sample rate specified in
    #   `MediaSampleRateHertz` isn't valid. The sample rate must be between
    #   8,000 and 48,000 hertz.
    # - `The sample rate provided does not match the detected sample rate`.
    #   The sample rate specified in `MediaSampleRateHertz` doesn't match
    #   the sample rate detected in your input media file. Check the sample
    #   rate of your media file and correct the specified value.
    # - `Invalid file size: file size too large`. The size of your media
    #   file is larger than what Amazon Transcribe can process. For more
    #   information, refer to [Service
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe).
    # - `Invalid number of channels: number of channels too large`. Your
    #   audio contains more channels than Amazon Transcribe is able to
    #   process. For more information, refer to [Service
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe).
    member failure_reason : ::String, "FailureReason"

    # The Amazon Resource Name (ARN) you included in your request.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The confidence score associated with the language identified in your
    # media file.
    #
    # Confidence scores are values between 0 and 1; a larger value indicates
    # a higher probability that the identified language correctly matches
    # the language spoken in your media.
    member identified_language_score : ::Float32, "IdentifiedLanguageScore", converter: AWS::JSON::Float32Converter

    # Provides information on any additional settings that were included in
    # your request. Additional settings include content redaction and
    # language identification settings.
    member settings : AWS::Transcribe::CallAnalyticsJobSettings, "Settings"

    # Indicates which speaker is on which channel.
    member channel_definitions : ::Array(AWS::Transcribe::ChannelDefinition), "ChannelDefinitions"

    # The tags, each in the form of a key:value pair, assigned to the
    # specified call analytics job.
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    define_shape_methods
  end

  # Contains details about a call analytics job, including information about
  # skipped analytics features.
  class CallAnalyticsJobDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains information about any skipped analytics features during the
    # analysis of a call analytics job.
    #
    # This array lists all the analytics features that were skipped, along
    # with their corresponding reason code and message.
    member skipped : ::Array(AWS::Transcribe::CallAnalyticsSkippedFeature), "Skipped"

    define_shape_methods
  end

  # Provides additional optional settings for your request, including
  # content redaction, automatic language identification; allows you to
  # apply custom language models, custom vocabulary filters, and custom
  # vocabularies.
  class CallAnalyticsJobSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom vocabulary you want to include in your Call
    # Analytics transcription request. Custom vocabulary names are case
    # sensitive.
    member vocabulary_name : ::String, "VocabularyName"

    # The name of the custom vocabulary filter you want to include in your
    # Call Analytics transcription request. Custom vocabulary filter names
    # are case sensitive.
    #
    # Note that if you include `VocabularyFilterName` in your request, you
    # must also include `VocabularyFilterMethod`.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # Specify how you want your custom vocabulary filter applied to your
    # transcript.
    #
    # To replace words with `***`, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    member vocabulary_filter_method : (AWS::Transcribe::VocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::Transcribe::Converters::VocabularyFilterMethod

    # The name of the custom language model you want to use when processing
    # your Call Analytics job. Note that custom language model names are
    # case sensitive.
    #
    # The language of the specified custom language model must match the
    # language code that you specify in your transcription request. If the
    # languages do not match, the custom language model isn't applied. There
    # are no errors or warnings associated with a language mismatch.
    member language_model_name : ::String, "LanguageModelName"

    member content_redaction : AWS::Transcribe::ContentRedaction, "ContentRedaction"

    # You can specify two or more language codes that represent the
    # languages you think may be present in your media. Including more than
    # five is not recommended. If you're unsure what languages are present,
    # do not include this parameter.
    #
    # Including language options can improve the accuracy of language
    # identification.
    #
    # For a list of languages supported with Call Analytics, refer to the
    # [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    #
    # To transcribe speech in Modern Standard Arabic (`ar-SA`) in Amazon Web
    # Services GovCloud (US) (US-West, us-gov-west-1), Amazon Web Services
    # GovCloud (US) (US-East, us-gov-east-1), Canada (Calgary) ca-west-1 and
    # Africa (Cape Town) af-south-1, your media file must be encoded at a
    # sample rate of 16,000 Hz or higher.
    member language_options : ::Array((AWS::Transcribe::LanguageCode | ::String)), "LanguageOptions", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::LanguageCode)

    # If using automatic language identification in your request and you
    # want to apply a custom language model, a custom vocabulary, or a
    # custom vocabulary filter, include `LanguageIdSettings` with the
    # relevant sub-parameters (`VocabularyName`, `LanguageModelName`, and
    # `VocabularyFilterName`).
    #
    # `LanguageIdSettings` supports two to five language codes. Each
    # language code you include can have an associated custom language
    # model, custom vocabulary, and custom vocabulary filter. The language
    # codes that you specify must match the languages of the associated
    # custom language models, custom vocabularies, and custom vocabulary
    # filters.
    #
    # It's recommended that you include `LanguageOptions` when using
    # `LanguageIdSettings` to ensure that the correct language dialect is
    # identified. For example, if you specify a custom vocabulary that is in
    # `en-US` but Amazon Transcribe determines that the language spoken in
    # your media is `en-AU`, your custom vocabulary *is not* applied to your
    # transcription. If you include `LanguageOptions` and include `en-US` as
    # the only English language dialect, your custom vocabulary *is* applied
    # to your transcription.
    #
    # If you want to include a custom language model, custom vocabulary, or
    # custom vocabulary filter with your request but **do not** want to use
    # automatic language identification, use instead the parameter with the
    # `LanguageModelName`, `VocabularyName`, or `VocabularyFilterName`
    # sub-parameters.
    #
    # For a list of languages supported with Call Analytics, refer to
    # [Supported languages and language-specific
    # features](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html).
    member language_id_settings : ::Hash((AWS::Transcribe::LanguageCode | ::String), AWS::Transcribe::LanguageIdSettings), "LanguageIdSettings", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Transcribe::LanguageCode, AWS::JSON::IdentityConverter(AWS::Transcribe::LanguageIdSettings))

    # Contains `GenerateAbstractiveSummary`, which is a required parameter
    # if you 	 want to enable Generative call summarization in your Call
    # Analytics request.
    member summarization : AWS::Transcribe::Summarization, "Summarization"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::CallAnalyticsJobStatus, CallAnalyticsJobStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Provides detailed information about a specific Call Analytics job.
  class CallAnalyticsJobSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Call Analytics job. Job names are case sensitive and
    # must be unique within an Amazon Web Services account.
    member call_analytics_job_name : ::String, "CallAnalyticsJobName"

    # The date and time the specified Call Analytics job request was made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time your Call Analytics job began processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified Call Analytics job finished
    # processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:33:13.922000-07:00` represents a transcription
    # job that started processing at 12:33 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The language code used to create your Call Analytics transcription.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # Provides the status of your Call Analytics job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `TranscriptFileUri` (or
    # `RedactedTranscriptFileUri`, if you requested transcript redaction).
    # If the status is `FAILED`, `FailureReason` provides details on why
    # your transcription job failed.
    member call_analytics_job_status : (AWS::Transcribe::CallAnalyticsJobStatus | ::String), "CallAnalyticsJobStatus", converter: AWS::Transcribe::Converters::CallAnalyticsJobStatus

    # Provides detailed information about a call analytics job, including
    # information about skipped analytics features.
    member call_analytics_job_details : AWS::Transcribe::CallAnalyticsJobDetails, "CallAnalyticsJobDetails"

    # If `CallAnalyticsJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the Call Analytics job failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  # Represents a skipped analytics feature during the analysis of a call
  # analytics job.
  #
  # The `Feature` field indicates the type of analytics feature that was
  # skipped.
  #
  # The `Message` field contains additional information or a message
  # explaining why the analytics feature was skipped.
  #
  # The `ReasonCode` field provides a code indicating the reason why the
  # analytics feature was skipped.
  class CallAnalyticsSkippedFeature
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the type of analytics feature that was skipped during the
    # analysis of a call analytics job.
    member feature : (AWS::Transcribe::CallAnalyticsFeature | ::String), "Feature", converter: AWS::Transcribe::Converters::CallAnalyticsFeature

    # Provides a code indicating the reason why a specific analytics feature
    # was skipped during the analysis of a call analytics job.
    member reason_code : (AWS::Transcribe::CallAnalyticsSkippedReasonCode | ::String), "ReasonCode", converter: AWS::Transcribe::Converters::CallAnalyticsSkippedReasonCode

    # Contains additional information or a message explaining why a specific
    # analytics feature was skipped during the analysis of a call analytics
    # job.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::CallAnalyticsSkippedReasonCode, CallAnalyticsSkippedReasonCode,
    {InsufficientConversationContent, "INSUFFICIENT_CONVERSATION_CONTENT", ""},
    {FailedSafetyGuidelines, "FAILED_SAFETY_GUIDELINES", ""},
  )

  # Provides you with the properties of the Call Analytics category you
  # specified in your request. This includes the list of rules that define
  # the specified category.
  class CategoryProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Call Analytics category. Category names are case
    # sensitive and must be unique within an Amazon Web Services account.
    member category_name : ::String, "CategoryName"

    # The rules used to define a Call Analytics category. Each category can
    # have between 1 and 20 rules.
    member rules : ::Array(AWS::Transcribe::Rule::Type), "Rules", converter: AWS::Transcribe::Rule::JSONArrayConverter

    # The date and time the specified Call Analytics category was created.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified Call Analytics category was last
    # updated.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-05T12:45:32.691000-07:00` represents 12:45 PM UTC-7
    # on May 5, 2022.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The tags, each in the form of a key:value pair, assigned to the
    # specified call analytics category.
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # The input type associated with the specified category. `POST_CALL`
    # refers to a category that is applied to batch transcriptions;
    # `REAL_TIME` refers to a category that is applied to streaming
    # transcriptions.
    member input_type : (AWS::Transcribe::InputType | ::String), "InputType", converter: AWS::Transcribe::Converters::InputType

    define_shape_methods
  end

  # Makes it possible to specify which speaker is on which channel. For
  # example, if your agent is the first participant to speak, you would set
  # `ChannelId` to `0` (to indicate the first channel) and `ParticipantRole`
  # to `AGENT` (to indicate that it's the agent speaking).
  class ChannelDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specify the audio channel you want to define.
    member channel_id : ::Int32, "ChannelId", default: 0

    # Specify the speaker you want to define. Omitting this parameter is
    # equivalent to specifying both participants.
    member participant_role : (AWS::Transcribe::ParticipantRole | ::String), "ParticipantRole", converter: AWS::Transcribe::Converters::ParticipantRole

    define_shape_methods
  end

  # The output configuration for clinical note generation.
  class ClinicalNoteGenerationSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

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
    member note_template : (AWS::Transcribe::MedicalScribeNoteTemplate | ::String), "NoteTemplate", converter: AWS::Transcribe::Converters::MedicalScribeNoteTemplate

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource already exists with this name. Resource names must be unique
  # within an Amazon Web Services account.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Makes it possible to redact specified personally identifiable
  # information (PII) in your transcript. If you use `ContentRedaction`, you
  # must also include the sub-parameters: `RedactionOutput` and
  # `RedactionType`. You can optionally include `PiiEntityTypes` to choose
  # which types of PII you want to redact.
  class ContentRedaction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify the category of information you want to redact; `PII`
    # (personally identifiable information) is the only valid value. You can
    # use `PiiEntityTypes` to choose which types of PII you want to redact.
    # If you do not include `PiiEntityTypes` in your request, all PII is
    # redacted.
    member redaction_type : (AWS::Transcribe::RedactionType | ::String), "RedactionType", converter: AWS::Transcribe::Converters::RedactionType, required: true

    # **Required.**
    # Specify if you want only a redacted transcript, or if you want a
    # redacted and an unredacted transcript.
    #
    # When you choose `redacted` Amazon Transcribe creates only a redacted
    # transcript.
    #
    # When you choose `redacted_and_unredacted` Amazon Transcribe creates a
    # redacted and an unredacted transcript. For batch jobs, Amazon
    # Transcribe creates two separate files. For `TranscribeAudio`, Amazon
    # Transcribe returns them in `RedactedResults` and `Results`, or writes
    # them as two separate files if you use `OutputConfiguration`.
    member redaction_output : (AWS::Transcribe::RedactionOutput | ::String), "RedactionOutput", converter: AWS::Transcribe::Converters::RedactionOutput, required: true

    # Specify which types of personally identifiable information (PII) you
    # want to redact in your transcript. You can include as many types as
    # you'd like, or you can select `ALL`. If you do not include
    # `PiiEntityTypes` in your request, all PII is redacted.
    member pii_entity_types : ::Array((AWS::Transcribe::PiiEntityType | ::String)), "PiiEntityTypes", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::PiiEntityType)

    define_shape_methods
  end

  class CreateCallAnalyticsCategoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your Call Analytics category. It's
    # helpful to use a detailed naming system that will make sense to you in
    # the future. For example, it's better to use
    # `sentiment-positive-last30seconds` for a category over a generic name
    # like `test-category`.
    #
    # Category names are case sensitive.
    member category_name : ::String, "CategoryName", required: true

    # **Required.**
    # Rules define a Call Analytics category. When creating a new category,
    # you must create between 1 and 20 rules for that category. For each
    # rule, you specify a filter you want applied to the attributes of a
    # call. For example, you can choose a sentiment filter that detects if a
    # customer's sentiment was positive during the last 30 seconds of the
    # call.
    member rules : ::Array(AWS::Transcribe::Rule::Type), "Rules", converter: AWS::Transcribe::Rule::JSONArrayConverter, required: true

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new call analytics category at the time you start this new job.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # Choose whether you want to create a real-time or a post-call category
    # for your Call Analytics transcription.
    #
    # Specifying `POST_CALL` assigns your category to post-call
    # transcriptions; categories with this input type cannot be applied to
    # streaming (real-time) transcriptions.
    #
    # Specifying `REAL_TIME` assigns your category to streaming
    # transcriptions; categories with this input type cannot be applied to
    # post-call transcriptions.
    #
    # If you do not include `InputType`, your category is created as a
    # post-call category by default.
    member input_type : (AWS::Transcribe::InputType | ::String), "InputType", converter: AWS::Transcribe::Converters::InputType

    define_shape_methods
  end

  class CreateCallAnalyticsCategoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides you with the properties of your new category, including its
    # associated rules.
    member category_properties : AWS::Transcribe::CategoryProperties, "CategoryProperties"

    define_shape_methods
  end

  class CreateLanguageModelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The language code that represents the language of your model. Each
    # custom language model must contain terms in only one language, and the
    # language you select for your custom language model must match the
    # language of your training and tuning data.
    #
    # For a list of supported languages and their associated language codes,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table. Note that US English (`en-US`) is the only language supported
    # with Amazon Transcribe Medical.
    #
    # A custom language model can only be used to transcribe files in the
    # same language as the model. For example, if you create a custom
    # language model using US English (`en-US`), you can only apply this
    # model to files that contain English audio.
    member language_code : (AWS::Transcribe::CLMLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::CLMLanguageCode, required: true

    # **Required.**
    # The Amazon Transcribe standard language model, or base model, used to
    # create your custom language model. Amazon Transcribe offers two
    # options for base models: Wideband and Narrowband.
    #
    # If the audio you want to transcribe has a sample rate of 16,000 Hz or
    # greater, choose `WideBand`. To transcribe audio with a sample rate
    # less than 16,000 Hz, choose `NarrowBand`.
    member base_model_name : (AWS::Transcribe::BaseModelName | ::String), "BaseModelName", converter: AWS::Transcribe::Converters::BaseModelName, required: true

    # **Required.**
    # A unique name, chosen by you, for your custom language model.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new
    # custom language model with the same name as an existing custom
    # language model, you get a `ConflictException` error.
    member model_name : ::String, "ModelName", required: true

    # **Required.**
    # Contains the Amazon S3 location of the training data you want to use
    # to create a new custom language model, and permissions to access this
    # location.
    #
    # When using `InputDataConfig`, you must include these sub-parameters:
    # `S3Uri`, which is the Amazon S3 location of your training data, and
    # `DataAccessRoleArn`, which is the Amazon Resource Name (ARN) of the
    # role that has permission to access your specified Amazon S3 location.
    # You can optionally include `TuningDataS3Uri`, which is the Amazon S3
    # location of your tuning data. If you specify different Amazon S3
    # locations for training and tuning data, the ARN you use must have
    # permissions to access both locations.
    member input_data_config : AWS::Transcribe::InputDataConfig, "InputDataConfig", required: true

    # Specifies the encryption configuration for your custom language model.
    # Your model artifacts are encrypted with the specified KMS key or with
    # an Amazon Web Services owned key if a key is not supplied.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new custom language model at the time you create this new model.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    define_shape_methods
  end

  class CreateLanguageModelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code you selected for your custom language model.
    member language_code : (AWS::Transcribe::CLMLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::CLMLanguageCode

    # The Amazon Transcribe standard language model, or base model, you
    # specified when creating your custom language model.
    member base_model_name : (AWS::Transcribe::BaseModelName | ::String), "BaseModelName", converter: AWS::Transcribe::Converters::BaseModelName

    # The name of your custom language model.
    member model_name : ::String, "ModelName"

    # Lists your data access role ARN (Amazon Resource Name) and the Amazon
    # S3 locations you provided for your training (`S3Uri`) and tuning
    # (`TuningDataS3Uri`) data.
    member input_data_config : AWS::Transcribe::InputDataConfig, "InputDataConfig"

    # The status of your custom language model. When the status displays as
    # `COMPLETED`, your model is ready to use.
    member model_status : (AWS::Transcribe::ModelStatus | ::String), "ModelStatus", converter: AWS::Transcribe::Converters::ModelStatus

    define_shape_methods
  end

  class CreateMedicalVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your new custom medical vocabulary.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new
    # custom medical vocabulary with the same name as an existing custom
    # medical vocabulary, you get a `ConflictException` error.
    member vocabulary_name : ::String, "VocabularyName", required: true

    # **Required.**
    # The language code that represents the language of the entries in your
    # custom vocabulary. US English (`en-US`) is the only language supported
    # with Amazon Transcribe Medical.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode, required: true

    # **Required.**
    # The Amazon S3 location (URI) of the text file that contains your
    # custom medical vocabulary. The URI must be in the same Amazon Web
    # Services Region as the resource you're calling.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt`
    member vocabulary_file_uri : ::String, "VocabularyFileUri", required: true

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new custom medical vocabulary at the time you create this new custom
    # vocabulary.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    define_shape_methods
  end

  class CreateMedicalVocabularyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name you chose for your custom medical vocabulary.
    member vocabulary_name : ::String, "VocabularyName"

    # The language code you selected for your custom medical vocabulary. US
    # English (`en-US`) is the only language supported with Amazon
    # Transcribe Medical.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The processing state of your custom medical vocabulary. If the state
    # is `READY`, you can use the custom vocabulary in a
    # `StartMedicalTranscriptionJob` request.
    member vocabulary_state : (AWS::Transcribe::VocabularyState | ::String), "VocabularyState", converter: AWS::Transcribe::Converters::VocabularyState

    # The date and time you created your custom medical vocabulary.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # If `VocabularyState` is `FAILED`, `FailureReason` contains information
    # about why the medical transcription job request failed. See also:
    # [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  class CreateVocabularyFilterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your new custom vocabulary filter.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new
    # custom vocabulary filter with the same name as an existing custom
    # vocabulary filter, you get a `ConflictException` error.
    member vocabulary_filter_name : ::String, "VocabularyFilterName", required: true

    # **Required.**
    # The language code that represents the language of the entries in your
    # vocabulary filter. Each custom vocabulary filter must contain terms in
    # only one language.
    #
    # A custom vocabulary filter can only be used to transcribe files in the
    # same language as the filter. For example, if you create a custom
    # vocabulary filter using US English (`en-US`), you can only apply this
    # filter to files that contain English audio.
    #
    # For a list of supported languages and their associated language codes,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode, required: true

    # Use this parameter if you want to create your custom vocabulary filter
    # by including all desired terms, as comma-separated values, within your
    # request. The other option for creating your vocabulary filter is to
    # save your entries in a text file and upload them to an Amazon S3
    # bucket, then specify the location of your file using the
    # `VocabularyFilterFileUri` parameter.
    #
    # Note that if you include `Words` in your request, you cannot use
    # `VocabularyFilterFileUri`; you must choose one or the other.
    #
    # Each language has a character set that contains all allowed characters
    # for that specific language. If you use unsupported characters, your
    # custom vocabulary filter request fails. Refer to [Character Sets for
    # Custom
    # Vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html)
    # to get the character set for your language.
    member words : ::Array(::String), "Words"

    # The Amazon S3 location of the text file that contains your custom
    # vocabulary filter terms. The URI must be located in the same Amazon
    # Web Services Region as the resource you're calling.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-vocab-filter-file.txt`
    #
    # Note that if you include `VocabularyFilterFileUri` in your request,
    # you cannot use `Words`; you must choose one or the other.
    member vocabulary_filter_file_uri : ::String, "VocabularyFilterFileUri"

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new custom vocabulary filter at the time you create this new
    # vocabulary filter.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files (in this
    # case, your custom vocabulary filter). If you include
    # `EncryptionConfiguration` in your request, this role must also have
    # permissions to access the specified KMS key. If the role that you
    # specify doesn’t have the appropriate permissions, your request
    # fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Specifies the encryption configuration for your custom vocabulary
    # filter. Your vocabulary filter artifacts are encrypted with the
    # specified KMS key or with an Amazon Web Services owned key if a key is
    # not supplied.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class CreateVocabularyFilterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name you chose for your custom vocabulary filter.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The language code you selected for your custom vocabulary filter.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The date and time you created your custom vocabulary filter.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your new custom vocabulary.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new
    # custom vocabulary with the same name as an existing custom vocabulary,
    # you get a `ConflictException` error.
    member vocabulary_name : ::String, "VocabularyName", required: true

    # **Required.**
    # The language code that represents the language of the entries in your
    # custom vocabulary. Each custom vocabulary must contain terms in only
    # one language.
    #
    # A custom vocabulary can only be used to transcribe files in the same
    # language as the custom vocabulary. For example, if you create a custom
    # vocabulary using US English (`en-US`), you can only apply this custom
    # vocabulary to files that contain English audio.
    #
    # For a list of supported languages and their associated language codes,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode, required: true

    # Use this parameter if you want to create your custom vocabulary by
    # including all desired terms, as comma-separated values, within your
    # request. The other option for creating your custom vocabulary is to
    # save your entries in a text file and upload them to an Amazon S3
    # bucket, then specify the location of your file using the
    # `VocabularyFileUri` parameter.
    #
    # Note that if you include `Phrases` in your request, you cannot use
    # `VocabularyFileUri`; you must choose one or the other.
    #
    # Each language has a character set that contains all allowed characters
    # for that specific language. If you use unsupported characters, your
    # custom vocabulary filter request fails. Refer to [Character Sets for
    # Custom
    # Vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html)
    # to get the character set for your language.
    member phrases : ::Array(::String), "Phrases"

    # The Amazon S3 location of the text file that contains your custom
    # vocabulary. The URI must be located in the same Amazon Web Services
    # Region as the resource you're calling.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt`
    #
    # Note that if you include `VocabularyFileUri` in your request, you
    # cannot use the `Phrases` flag; you must choose one or the other.
    member vocabulary_file_uri : ::String, "VocabularyFileUri"

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new custom vocabulary at the time you create this new custom
    # vocabulary.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files (in this
    # case, your custom vocabulary). If you include
    # `EncryptionConfiguration` in your request, this role must also have
    # permissions to access the specified KMS key. If the role that you
    # specify doesn’t have the appropriate permissions, your request
    # fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Specifies the encryption configuration for your custom vocabulary.
    # Your vocabulary artifacts are encrypted with the specified KMS key or
    # with an Amazon Web Services owned key if a key is not supplied.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class CreateVocabularyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name you chose for your custom vocabulary.
    member vocabulary_name : ::String, "VocabularyName"

    # The language code you selected for your custom vocabulary.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The processing state of your custom vocabulary. If the state is
    # `READY`, you can use the custom vocabulary in a
    # `StartTranscriptionJob` request.
    member vocabulary_state : (AWS::Transcribe::VocabularyState | ::String), "VocabularyState", converter: AWS::Transcribe::Converters::VocabularyState

    # The date and time you created your custom vocabulary.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # If `VocabularyState` is `FAILED`, `FailureReason` contains information
    # about why the custom vocabulary request failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  class DeleteCallAnalyticsCategoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Call Analytics category you want to delete. Category
    # names are case sensitive.
    member category_name : ::String, "CategoryName", required: true

    define_shape_methods
  end

  class DeleteCallAnalyticsCategoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteCallAnalyticsJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Call Analytics job you want to delete. Job names are
    # case sensitive.
    member call_analytics_job_name : ::String, "CallAnalyticsJobName", required: true

    define_shape_methods
  end

  class DeleteCallAnalyticsJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteLanguageModelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom language model you want to delete. Model names
    # are case sensitive.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class DeleteMedicalScribeJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Medical Scribe job you want to delete. Job names are
    # case sensitive.
    member medical_scribe_job_name : ::String, "MedicalScribeJobName", required: true

    define_shape_methods
  end

  class DeleteMedicalTranscriptionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the medical transcription job you want to delete. Job
    # names are case sensitive.
    member medical_transcription_job_name : ::String, "MedicalTranscriptionJobName", required: true

    define_shape_methods
  end

  class DeleteMedicalVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom medical vocabulary you want to delete. Custom
    # medical vocabulary names are case sensitive.
    member vocabulary_name : ::String, "VocabularyName", required: true

    define_shape_methods
  end

  class DeleteTranscriptionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the transcription job you want to delete. Job names are
    # case sensitive.
    member transcription_job_name : ::String, "TranscriptionJobName", required: true

    define_shape_methods
  end

  class DeleteVocabularyFilterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom vocabulary filter you want to delete. Custom
    # vocabulary filter names are case sensitive.
    member vocabulary_filter_name : ::String, "VocabularyFilterName", required: true

    define_shape_methods
  end

  class DeleteVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom vocabulary you want to delete. Custom
    # vocabulary names are case sensitive.
    member vocabulary_name : ::String, "VocabularyName", required: true

    define_shape_methods
  end

  class DescribeLanguageModelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom language model you want information about.
    # Model names are case sensitive.
    member model_name : ::String, "ModelName", required: true

    define_shape_methods
  end

  class DescribeLanguageModelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides information about the specified custom language model.
    #
    # This parameter also shows if the base language model you used to
    # create your custom language model has been updated. If Amazon
    # Transcribe has updated the base model, you can create a new custom
    # language model using the updated base model.
    #
    # If you tried to create a new custom language model and the request
    # wasn't successful, you can use this `DescribeLanguageModel` to help
    # identify the reason for this failure.
    member language_model : AWS::Transcribe::LanguageModel, "LanguageModel"

    define_shape_methods
  end

  # The encryption configuration for your custom resource. Specify a
  # customer managed KMS key, and optionally an encryption context, to
  # encrypt your custom vocabulary, custom vocabulary filter, or custom
  # language model artifacts at rest. If you do not provide a key, your
  # artifacts are encrypted with an Amazon Web Services owned key.
  class EncryptionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the KMS key you want to use to
    # encrypt your resource artifacts. Only full KMS key ARN format is
    # supported.
    #
    # KMS key ARNs have the format
    # `arn:partition:kms:region:account:key/key-id`. For example:
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    #
    # For more information, see [KMS key
    # ARNs](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN).
    member kms_key : ::String, "KMSKey", required: true

    # A map of plain text, non-secret key:value pairs, known as encryption
    # context pairs, that provide an added layer of security for your data.
    # For more information, see [KMS encryption
    # context](https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context).
    member kms_encryption_context : ::Hash(::String, ::String), "KMSEncryptionContext"

    define_shape_methods
  end

  class GetCallAnalyticsCategoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Call Analytics category you want information about.
    # Category names are case sensitive.
    member category_name : ::String, "CategoryName", required: true

    define_shape_methods
  end

  class GetCallAnalyticsCategoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides you with the properties of the Call Analytics category you
    # specified in your `GetCallAnalyticsCategory` request.
    member category_properties : AWS::Transcribe::CategoryProperties, "CategoryProperties"

    define_shape_methods
  end

  class GetCallAnalyticsJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Call Analytics job you want information about. Job
    # names are case sensitive.
    member call_analytics_job_name : ::String, "CallAnalyticsJobName", required: true

    define_shape_methods
  end

  class GetCallAnalyticsJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the specified Call Analytics job,
    # including job status and, if applicable, failure reason.
    member call_analytics_job : AWS::Transcribe::CallAnalyticsJob, "CallAnalyticsJob"

    define_shape_methods
  end

  class GetMedicalScribeJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Medical Scribe job you want information about. Job
    # names are case sensitive.
    member medical_scribe_job_name : ::String, "MedicalScribeJobName", required: true

    define_shape_methods
  end

  class GetMedicalScribeJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the specified Medical Scribe job,
    # including job status and, if applicable, failure reason
    member medical_scribe_job : AWS::Transcribe::MedicalScribeJob, "MedicalScribeJob"

    define_shape_methods
  end

  class GetMedicalTranscriptionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the medical transcription job you want information about.
    # Job names are case sensitive.
    member medical_transcription_job_name : ::String, "MedicalTranscriptionJobName", required: true

    define_shape_methods
  end

  class GetMedicalTranscriptionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the specified medical
    # transcription job, including job status and, if applicable, failure
    # reason.
    member medical_transcription_job : AWS::Transcribe::MedicalTranscriptionJob, "MedicalTranscriptionJob"

    define_shape_methods
  end

  class GetMedicalVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom medical vocabulary you want information about.
    # Custom medical vocabulary names are case sensitive.
    member vocabulary_name : ::String, "VocabularyName", required: true

    define_shape_methods
  end

  class GetMedicalVocabularyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom medical vocabulary you requested information
    # about.
    member vocabulary_name : ::String, "VocabularyName"

    # The language code you selected for your custom medical vocabulary. US
    # English (`en-US`) is the only language supported with Amazon
    # Transcribe Medical.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The processing state of your custom medical vocabulary. If the state
    # is `READY`, you can use the custom vocabulary in a
    # `StartMedicalTranscriptionJob` request.
    member vocabulary_state : (AWS::Transcribe::VocabularyState | ::String), "VocabularyState", converter: AWS::Transcribe::Converters::VocabularyState

    # The date and time the specified custom medical vocabulary was last
    # modified.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # If `VocabularyState` is `FAILED`, `FailureReason` contains information
    # about why the custom medical vocabulary request failed. See also:
    # [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    # The Amazon S3 location where the specified custom medical vocabulary
    # is stored; use this URI to view or download the custom vocabulary.
    member download_uri : ::String, "DownloadUri"

    define_shape_methods
  end

  class GetTranscriptionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the transcription job you want information about. Job
    # names are case sensitive.
    member transcription_job_name : ::String, "TranscriptionJobName", required: true

    define_shape_methods
  end

  class GetTranscriptionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the specified transcription job,
    # including job status and, if applicable, failure reason.
    member transcription_job : AWS::Transcribe::TranscriptionJob, "TranscriptionJob"

    define_shape_methods
  end

  class GetVocabularyFilterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom vocabulary filter you want information about.
    # Custom vocabulary filter names are case sensitive.
    member vocabulary_filter_name : ::String, "VocabularyFilterName", required: true

    define_shape_methods
  end

  class GetVocabularyFilterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom vocabulary filter you requested information
    # about.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The language code you selected for your custom vocabulary filter.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The date and time the specified custom vocabulary filter was last
    # modified.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon S3 location where the custom vocabulary filter is stored;
    # use this URI to view or download the custom vocabulary filter.
    member download_uri : ::String, "DownloadUri"

    # The Amazon Resource Name (ARN) of the IAM role used to access the
    # Amazon S3 bucket that contains your input files and, if applicable,
    # the KMS key specified in `EncryptionConfiguration`.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The encryption configuration used for your custom vocabulary filter.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class GetVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom vocabulary you want information about. Custom
    # vocabulary names are case sensitive.
    member vocabulary_name : ::String, "VocabularyName", required: true

    define_shape_methods
  end

  class GetVocabularyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom vocabulary you requested information about.
    member vocabulary_name : ::String, "VocabularyName"

    # The language code you selected for your custom vocabulary.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The processing state of your custom vocabulary. If the state is
    # `READY`, you can use the custom vocabulary in a
    # `StartTranscriptionJob` request.
    member vocabulary_state : (AWS::Transcribe::VocabularyState | ::String), "VocabularyState", converter: AWS::Transcribe::Converters::VocabularyState

    # The date and time the specified custom vocabulary was last modified.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # If `VocabularyState` is `FAILED`, `FailureReason` contains information
    # about why the custom vocabulary request failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    # The Amazon S3 location where the custom vocabulary is stored; use this
    # URI to view or download the custom vocabulary.
    member download_uri : ::String, "DownloadUri"

    # The Amazon Resource Name (ARN) of the IAM role used to access the
    # Amazon S3 bucket that contains your input files and, if applicable,
    # the KMS key specified in `EncryptionConfiguration`.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The encryption configuration used for your custom vocabulary.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  # Contains the Amazon S3 location of the training data you want to use to
  # create a new custom language model, and permissions to access this
  # location.
  #
  # When using `InputDataConfig`, you must include these sub-parameters:
  # `S3Uri` and `DataAccessRoleArn`. You can optionally include
  # `TuningDataS3Uri`.
  class InputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 location (URI) of the text files you want to use to
    # train your custom language model.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-model-training-data/`
    member s3_uri : ::String, "S3Uri", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files. If the
    # role that you specify doesn’t have the appropriate permissions to
    # access the specified Amazon S3 location, your request fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The Amazon S3 location (URI) of the text files you want to use to tune
    # your custom language model.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-model-tuning-data/`
    member tuning_data_s3_uri : ::String, "TuningDataS3Uri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::InputType, InputType,
    {RealTime, "REAL_TIME", ""},
    {PostCall, "POST_CALL", ""},
  )

  struct InternalFailureExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an internal error. Check the error message, correct the issue,
  # and try your request again.
  class InternalFailureException < ServiceError
    cbor_error InternalFailureExceptionPayload, message: message
  end

  # Flag the presence or absence of interruptions in your Call Analytics
  # transcription output.
  #
  # Rules using `InterruptionFilter` are designed to match:
  #
  # - Instances where an agent interrupts a customer
  # - Instances where a customer interrupts an agent
  # - Either participant interrupting the other
  # - A lack of interruptions
  #
  # See [Rule criteria for post-call
  # categories](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch)
  # for usage examples.
  class InterruptionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specify the duration of the interruptions in milliseconds. For
    # example, you can flag speech that contains more than 10,000
    # milliseconds of interruptions.
    member threshold : ::Int64, "Threshold"

    # Specify the interrupter that you want to flag. Omitting this parameter
    # is equivalent to specifying both participants.
    member participant_role : (AWS::Transcribe::ParticipantRole | ::String), "ParticipantRole", converter: AWS::Transcribe::Converters::ParticipantRole

    # Makes it possible to specify a time range (in milliseconds) in your
    # audio, during which you want to search for an interruption. See for
    # more detail.
    member absolute_time_range : AWS::Transcribe::AbsoluteTimeRange, "AbsoluteTimeRange"

    # Makes it possible to specify a time range (in percentage) in your
    # media file, during which you want to search for an interruption. See
    # for more detail.
    member relative_time_range : AWS::Transcribe::RelativeTimeRange, "RelativeTimeRange"

    # Set to `TRUE` to flag speech that does not contain interruptions. Set
    # to `FALSE` to flag speech that contains interruptions.
    member negate : ::Bool, "Negate"

    define_shape_methods
  end

  # Makes it possible to control how your transcription job is processed.
  # Currently, the only `JobExecutionSettings` modification you can choose
  # is enabling job queueing using the `AllowDeferredExecution`
  # sub-parameter.
  #
  # If you include `JobExecutionSettings` in your request, you must also
  # include the sub-parameters: `AllowDeferredExecution` and
  # `DataAccessRoleArn`.
  class JobExecutionSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Makes it possible to enable job queuing when your concurrent request
    # limit is exceeded. When `AllowDeferredExecution` is set to `true`,
    # transcription job requests are placed in a queue until the number of
    # jobs falls below the concurrent request limit. If
    # `AllowDeferredExecution` is set to `false` and the number of
    # transcription job requests exceed the concurrent request limit, you
    # get a `LimitExceededException` error.
    #
    # If you include `AllowDeferredExecution` in your request, you must also
    # include `DataAccessRoleArn`.
    member allow_deferred_execution : ::Bool, "AllowDeferredExecution"

    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files. If the
    # role that you specify doesn’t have the appropriate permissions to
    # access the specified Amazon S3 location, your request fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`. For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    #
    # Note that if you include `DataAccessRoleArn` in your request, you must
    # also include `AllowDeferredExecution`.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::LanguageCode, LanguageCode,
    {AfZa, "af-ZA", ""},
    {ArAe, "ar-AE", ""},
    {ArSa, "ar-SA", ""},
    {AmEt, "am-ET", ""},
    {CyGb, "cy-GB", ""},
    {DaDk, "da-DK", ""},
    {DeCh, "de-CH", ""},
    {DeDe, "de-DE", ""},
    {EnAb, "en-AB", ""},
    {EnAu, "en-AU", ""},
    {EnGb, "en-GB", ""},
    {EnIe, "en-IE", ""},
    {EnIn, "en-IN", ""},
    {EnUs, "en-US", ""},
    {EnWl, "en-WL", ""},
    {EsEs, "es-ES", ""},
    {EsMx, "es-MX", ""},
    {EsUs, "es-US", ""},
    {FaAf, "fa-AF", ""},
    {FaIr, "fa-IR", ""},
    {FrCa, "fr-CA", ""},
    {FrFr, "fr-FR", ""},
    {GaIe, "ga-IE", ""},
    {GdGb, "gd-GB", ""},
    {HeIl, "he-IL", ""},
    {HiIn, "hi-IN", ""},
    {HtHt, "ht-HT", ""},
    {IdId, "id-ID", ""},
    {ItIt, "it-IT", ""},
    {JaJp, "ja-JP", ""},
    {JvId, "jv-ID", ""},
    {KmKh, "km-KH", ""},
    {KoKr, "ko-KR", ""},
    {MyMm, "my-MM", ""},
    {MsMy, "ms-MY", ""},
    {NlNl, "nl-NL", ""},
    {PtBr, "pt-BR", ""},
    {PtPt, "pt-PT", ""},
    {RuRu, "ru-RU", ""},
    {TaIn, "ta-IN", ""},
    {TeIn, "te-IN", ""},
    {TrTr, "tr-TR", ""},
    {ZhCn, "zh-CN", ""},
    {ZhTw, "zh-TW", ""},
    {ThTh, "th-TH", ""},
    {EnZa, "en-ZA", ""},
    {EnNz, "en-NZ", ""},
    {ViVn, "vi-VN", ""},
    {SvSe, "sv-SE", ""},
    {AbGe, "ab-GE", ""},
    {AstEs, "ast-ES", ""},
    {AzAz, "az-AZ", ""},
    {BaRu, "ba-RU", ""},
    {BeBy, "be-BY", ""},
    {BgBg, "bg-BG", ""},
    {BnIn, "bn-IN", ""},
    {BsBa, "bs-BA", ""},
    {CaEs, "ca-ES", ""},
    {CkbIq, "ckb-IQ", ""},
    {CkbIr, "ckb-IR", ""},
    {CsCz, "cs-CZ", ""},
    {CyWl, "cy-WL", ""},
    {ElGr, "el-GR", ""},
    {EtEe, "et-EE", ""},
    {EtEt, "et-ET", ""},
    {EuEs, "eu-ES", ""},
    {FiFi, "fi-FI", ""},
    {GlEs, "gl-ES", ""},
    {GuIn, "gu-IN", ""},
    {HaNg, "ha-NG", ""},
    {HrHr, "hr-HR", ""},
    {HuHu, "hu-HU", ""},
    {HyAm, "hy-AM", ""},
    {IsIs, "is-IS", ""},
    {KaGe, "ka-GE", ""},
    {KabDz, "kab-DZ", ""},
    {KkKz, "kk-KZ", ""},
    {KnIn, "kn-IN", ""},
    {KyKg, "ky-KG", ""},
    {LgIn, "lg-IN", ""},
    {LtLt, "lt-LT", ""},
    {LvLv, "lv-LV", ""},
    {MhrRu, "mhr-RU", ""},
    {MiNz, "mi-NZ", ""},
    {MkMk, "mk-MK", ""},
    {MlIn, "ml-IN", ""},
    {MnMn, "mn-MN", ""},
    {MrIn, "mr-IN", ""},
    {MtMt, "mt-MT", ""},
    {NoNo, "no-NO", ""},
    {NeNp, "ne-NP", ""},
    {OrIn, "or-IN", ""},
    {PaIn, "pa-IN", ""},
    {PlPl, "pl-PL", ""},
    {PsAf, "ps-AF", ""},
    {RoRo, "ro-RO", ""},
    {RwRw, "rw-RW", ""},
    {SiLk, "si-LK", ""},
    {SkSk, "sk-SK", ""},
    {SlSi, "sl-SI", ""},
    {SoSo, "so-SO", ""},
    {SqAl, "sq-AL", ""},
    {SrRs, "sr-RS", ""},
    {SuId, "su-ID", ""},
    {SwBi, "sw-BI", ""},
    {SwKe, "sw-KE", ""},
    {SwRw, "sw-RW", ""},
    {SwTz, "sw-TZ", ""},
    {SwUg, "sw-UG", ""},
    {TlPh, "tl-PH", ""},
    {TtRu, "tt-RU", ""},
    {UgCn, "ug-CN", ""},
    {UkUa, "uk-UA", ""},
    {UzUz, "uz-UZ", ""},
    {WoSn, "wo-SN", ""},
    {ZhHk, "zh-HK", ""},
    {ZuZa, "zu-ZA", ""},
  )

  # Provides information on the speech contained in a discreet utterance
  # when multi-language identification is enabled in your request. This
  # utterance represents a block of speech consisting of one language,
  # preceded or followed by a block of speech in a different language.
  class LanguageCodeItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides the language code for each language identified in your media.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # Provides the total time, in seconds, each identified language is
    # spoken in your media.
    member duration_in_seconds : ::Float32, "DurationInSeconds", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::LanguageDetectionMode, LanguageDetectionMode,
    {IdentifyLanguage, "IDENTIFY_LANGUAGE", ""},
  )

  # If using automatic language identification in your request and you want
  # to apply a custom language model, a custom vocabulary, or a custom
  # vocabulary filter, include `LanguageIdSettings` with the relevant
  # sub-parameters (`VocabularyName`, `LanguageModelName`, and
  # `VocabularyFilterName`). Note that multi-language identification
  # (`IdentifyMultipleLanguages`) doesn't support custom language models.
  #
  # `LanguageIdSettings` supports two to five language codes. Each language
  # code you include can have an associated custom language model, custom
  # vocabulary, and custom vocabulary filter. The language codes that you
  # specify must match the languages of the associated custom language
  # models, custom vocabularies, and custom vocabulary filters.
  #
  # It's recommended that you include `LanguageOptions` when using
  # `LanguageIdSettings` to ensure that the correct language dialect is
  # identified. For example, if you specify a custom vocabulary that is in
  # `en-US` but Amazon Transcribe determines that the language spoken in
  # your media is `en-AU`, your custom vocabulary *is not* applied to your
  # transcription. If you include `LanguageOptions` and include `en-US` as
  # the only English language dialect, your custom vocabulary *is* applied
  # to your transcription.
  #
  # If you want to include a custom language model with your request but
  # **do not** want to use automatic language identification, use instead
  # the parameter with the `LanguageModelName` sub-parameter. If you want to
  # include a custom vocabulary or a custom vocabulary filter (or both) with
  # your request but **do not** want to use automatic language
  # identification, use instead the parameter with the `VocabularyName` or
  # `VocabularyFilterName` (or both) sub-parameter.
  class LanguageIdSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom vocabulary you want to use when processing your
    # transcription job. Custom vocabulary names are case sensitive.
    #
    # The language of the specified custom vocabulary must match the
    # language code that you specify in your transcription request. If the
    # languages do not match, the custom vocabulary isn't applied. There are
    # no errors or warnings associated with a language mismatch.
    member vocabulary_name : ::String, "VocabularyName"

    # The name of the custom vocabulary filter you want to use when
    # processing your transcription job. Custom vocabulary filter names are
    # case sensitive.
    #
    # The language of the specified custom vocabulary filter must match the
    # language code that you specify in your transcription request. If the
    # languages do not match, the custom vocabulary filter isn't applied.
    # There are no errors or warnings associated with a language mismatch.
    #
    # Note that if you include `VocabularyFilterName` in your request, you
    # must also include `VocabularyFilterMethod`.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The name of the custom language model you want to use when processing
    # your transcription job. Note that custom language model names are case
    # sensitive.
    #
    # The language of the specified custom language model must match the
    # language code that you specify in your transcription request. If the
    # languages do not match, the custom language model isn't applied. There
    # are no errors or warnings associated with a language mismatch.
    member language_model_name : ::String, "LanguageModelName"

    define_shape_methods
  end

  # Provides information about a custom language model, including:
  #
  # - The base model name
  # - When the model was created
  # - The location of the files used to train the model
  # - When the model was last modified
  # - The name you chose for the model
  # - The model's language
  # - The model's processing state
  # - Any available upgrades for the base model
  class LanguageModel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique name, chosen by you, for your custom language model.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account.
    member model_name : ::String, "ModelName"

    # The date and time the specified custom language model was created.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified custom language model was last
    # modified.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The language code used to create your custom language model. Each
    # custom language model must contain terms in only one language, and the
    # language you select for your custom language model must match the
    # language of your training and tuning data.
    #
    # For a list of supported languages and their associated language codes,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table. Note that US English (`en-US`) is the only language supported
    # with Amazon Transcribe Medical.
    member language_code : (AWS::Transcribe::CLMLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::CLMLanguageCode

    # The Amazon Transcribe standard language model, or base model, used to
    # create your custom language model.
    member base_model_name : (AWS::Transcribe::BaseModelName | ::String), "BaseModelName", converter: AWS::Transcribe::Converters::BaseModelName

    # The status of the specified custom language model. When the status
    # displays as `COMPLETED` the model is ready for use.
    member model_status : (AWS::Transcribe::ModelStatus | ::String), "ModelStatus", converter: AWS::Transcribe::Converters::ModelStatus

    # Shows if a more current base model is available for use with the
    # specified custom language model.
    #
    # If `false`, your custom language model is using the most up-to-date
    # base model.
    #
    # If `true`, there is a newer base model available than the one your
    # language model is using.
    #
    # Note that to update a base model, you must recreate the custom
    # language model using the new base model. Base model upgrades for
    # existing custom language models are not supported.
    member upgrade_availability : ::Bool, "UpgradeAvailability"

    # If `ModelStatus` is `FAILED`, `FailureReason` contains information
    # about why the custom language model request failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    # The Amazon S3 location of the input files used to train and tune your
    # custom language model, in addition to the data access role ARN (Amazon
    # Resource Name) that has permissions to access these data.
    member input_data_config : AWS::Transcribe::InputDataConfig, "InputDataConfig"

    # The encryption configuration used for your custom language model.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # You've either sent too many requests or your input file is too long.
  # Wait before retrying your request, or use a smaller file and try your
  # request again.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListCallAnalyticsCategoriesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If your `ListCallAnalyticsCategories` request returns more results
    # than can be displayed, `NextToken` is displayed in the response with
    # an associated string. To get the next page of results, copy this
    # string and repeat your request, including `NextToken` with the value
    # of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of Call Analytics categories to return in each page
    # of results. If there are fewer results than the value that you
    # specify, only the actual results are returned. If you do not specify a
    # value, a default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCallAnalyticsCategoriesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides detailed information about your Call Analytics categories,
    # including all the rules associated with each category.
    member categories : ::Array(AWS::Transcribe::CategoryProperties), "Categories"

    define_shape_methods
  end

  class ListCallAnalyticsJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Returns only Call Analytics jobs with the specified status. Jobs are
    # ordered by creation date, with the newest job first. If you do not
    # include `Status`, all Call Analytics jobs are returned.
    member status : (AWS::Transcribe::CallAnalyticsJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::CallAnalyticsJobStatus

    # Returns only the Call Analytics jobs that contain the specified
    # string. The search is not case sensitive.
    member job_name_contains : ::String, "JobNameContains"

    # If your `ListCallAnalyticsJobs` request returns more results than can
    # be displayed, `NextToken` is displayed in the response with an
    # associated string. To get the next page of results, copy this string
    # and repeat your request, including `NextToken` with the value of the
    # copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of Call Analytics jobs to return in each page of
    # results. If there are fewer results than the value that you specify,
    # only the actual results are returned. If you do not specify a value, a
    # default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCallAnalyticsJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists all Call Analytics jobs that have the status specified in your
    # request. Jobs are ordered by creation date, with the newest job first.
    member status : (AWS::Transcribe::CallAnalyticsJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::CallAnalyticsJobStatus

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides a summary of information about each result.
    member call_analytics_job_summaries : ::Array(AWS::Transcribe::CallAnalyticsJobSummary), "CallAnalyticsJobSummaries"

    define_shape_methods
  end

  class ListLanguageModelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Returns only custom language models with the specified status.
    # Language models are ordered by creation date, with the newest model
    # first. If you do not include `StatusEquals`, all custom language
    # models are returned.
    member status_equals : (AWS::Transcribe::ModelStatus | ::String), "StatusEquals", converter: AWS::Transcribe::Converters::ModelStatus

    # Returns only the custom language models that contain the specified
    # string. The search is not case sensitive.
    member name_contains : ::String, "NameContains"

    # If your `ListLanguageModels` request returns more results than can be
    # displayed, `NextToken` is displayed in the response with an associated
    # string. To get the next page of results, copy this string and repeat
    # your request, including `NextToken` with the value of the copied
    # string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of custom language models to return in each page of
    # results. If there are fewer results than the value that you specify,
    # only the actual results are returned. If you do not specify a value, a
    # default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListLanguageModelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides information about the custom language models that match the
    # criteria specified in your request.
    member models : ::Array(AWS::Transcribe::LanguageModel), "Models"

    define_shape_methods
  end

  class ListMedicalScribeJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Returns only Medical Scribe jobs with the specified status. Jobs are
    # ordered by creation date, with the newest job first. If you do not
    # include `Status`, all Medical Scribe jobs are returned.
    member status : (AWS::Transcribe::MedicalScribeJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::MedicalScribeJobStatus

    # Returns only the Medical Scribe jobs that contain the specified
    # string. The search is not case sensitive.
    member job_name_contains : ::String, "JobNameContains"

    # If your `ListMedicalScribeJobs` request returns more results than can
    # be displayed, `NextToken` is displayed in the response with an
    # associated string. To get the next page of results, copy this string
    # and repeat your request, including `NextToken` with the value of the
    # copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of Medical Scribe jobs to return in each page of
    # results. If there are fewer results than the value that you specify,
    # only the actual results are returned. If you do not specify a value, a
    # default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMedicalScribeJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists all Medical Scribe jobs that have the status specified in your
    # request. Jobs are ordered by creation date, with the newest job first.
    member status : (AWS::Transcribe::MedicalScribeJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::MedicalScribeJobStatus

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides a summary of information about each result.
    member medical_scribe_job_summaries : ::Array(AWS::Transcribe::MedicalScribeJobSummary), "MedicalScribeJobSummaries"

    define_shape_methods
  end

  class ListMedicalTranscriptionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Returns only medical transcription jobs with the specified status.
    # Jobs are ordered by creation date, with the newest job first. If you
    # do not include `Status`, all medical transcription jobs are returned.
    member status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # Returns only the medical transcription jobs that contain the specified
    # string. The search is not case sensitive.
    member job_name_contains : ::String, "JobNameContains"

    # If your `ListMedicalTranscriptionJobs` request returns more results
    # than can be displayed, `NextToken` is displayed in the response with
    # an associated string. To get the next page of results, copy this
    # string and repeat your request, including `NextToken` with the value
    # of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of medical transcription jobs to return in each
    # page of results. If there are fewer results than the value that you
    # specify, only the actual results are returned. If you do not specify a
    # value, a default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMedicalTranscriptionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists all medical transcription jobs that have the status specified in
    # your request. Jobs are ordered by creation date, with the newest job
    # first.
    member status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides a summary of information about each result.
    member medical_transcription_job_summaries : ::Array(AWS::Transcribe::MedicalTranscriptionJobSummary), "MedicalTranscriptionJobSummaries"

    define_shape_methods
  end

  class ListMedicalVocabulariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If your `ListMedicalVocabularies` request returns more results than
    # can be displayed, `NextToken` is displayed in the response with an
    # associated string. To get the next page of results, copy this string
    # and repeat your request, including `NextToken` with the value of the
    # copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of custom medical vocabularies to return in each
    # page of results. If there are fewer results than the value that you
    # specify, only the actual results are returned. If you do not specify a
    # value, a default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    # Returns only custom medical vocabularies with the specified state.
    # Custom vocabularies are ordered by creation date, with the newest
    # vocabulary first. If you do not include `StateEquals`, all custom
    # medical vocabularies are returned.
    member state_equals : (AWS::Transcribe::VocabularyState | ::String), "StateEquals", converter: AWS::Transcribe::Converters::VocabularyState

    # Returns only the custom medical vocabularies that contain the
    # specified string. The search is not case sensitive.
    member name_contains : ::String, "NameContains"

    define_shape_methods
  end

  class ListMedicalVocabulariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists all custom medical vocabularies that have the status specified
    # in your request. Custom vocabularies are ordered by creation date,
    # with the newest vocabulary first.
    member status : (AWS::Transcribe::VocabularyState | ::String), "Status", converter: AWS::Transcribe::Converters::VocabularyState

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides information about the custom medical vocabularies that match
    # the criteria specified in your request.
    member vocabularies : ::Array(AWS::Transcribe::VocabularyInfo), "Vocabularies"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Returns a list of all tags associated with the specified Amazon
    # Resource Name (ARN). ARNs have the format
    # `arn:partition:service:region:account-id:resource-type/resource-id`.
    #
    # For example,
    # `arn:aws:transcribe:us-west-2:111122223333:transcription-job/transcription-job-name`.
    #
    # Valid values for `resource-type` are: `transcription-job`,
    # `medical-transcription-job`, `vocabulary`, `medical-vocabulary`,
    # `vocabulary-filter`, and `language-model`.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) specified in your request.
    member resource_arn : ::String, "ResourceArn"

    # Lists all tags associated with the given transcription job,
    # vocabulary, model, or resource.
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    define_shape_methods
  end

  class ListTranscriptionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Returns only transcription jobs with the specified status. Jobs are
    # ordered by creation date, with the newest job first. If you do not
    # include `Status`, all transcription jobs are returned.
    member status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # Returns only the transcription jobs that contain the specified string.
    # The search is not case sensitive.
    member job_name_contains : ::String, "JobNameContains"

    # If your `ListTranscriptionJobs` request returns more results than can
    # be displayed, `NextToken` is displayed in the response with an
    # associated string. To get the next page of results, copy this string
    # and repeat your request, including `NextToken` with the value of the
    # copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of transcription jobs to return in each page of
    # results. If there are fewer results than the value that you specify,
    # only the actual results are returned. If you do not specify a value, a
    # default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTranscriptionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists all transcription jobs that have the status specified in your
    # request. Jobs are ordered by creation date, with the newest job first.
    member status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "Status", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides a summary of information about each result.
    member transcription_job_summaries : ::Array(AWS::Transcribe::TranscriptionJobSummary), "TranscriptionJobSummaries"

    define_shape_methods
  end

  class ListVocabulariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If your `ListVocabularies` request returns more results than can be
    # displayed, `NextToken` is displayed in the response with an associated
    # string. To get the next page of results, copy this string and repeat
    # your request, including `NextToken` with the value of the copied
    # string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of custom vocabularies to return in each page of
    # results. If there are fewer results than the value that you specify,
    # only the actual results are returned. If you do not specify a value, a
    # default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    # Returns only custom vocabularies with the specified state.
    # Vocabularies are ordered by creation date, with the newest vocabulary
    # first. If you do not include `StateEquals`, all custom medical
    # vocabularies are returned.
    member state_equals : (AWS::Transcribe::VocabularyState | ::String), "StateEquals", converter: AWS::Transcribe::Converters::VocabularyState

    # Returns only the custom vocabularies that contain the specified
    # string. The search is not case sensitive.
    member name_contains : ::String, "NameContains"

    define_shape_methods
  end

  class ListVocabulariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Lists all custom vocabularies that have the status specified in your
    # request. Vocabularies are ordered by creation date, with the newest
    # vocabulary first.
    member status : (AWS::Transcribe::VocabularyState | ::String), "Status", converter: AWS::Transcribe::Converters::VocabularyState

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides information about the custom vocabularies that match the
    # criteria specified in your request.
    member vocabularies : ::Array(AWS::Transcribe::VocabularyInfo), "Vocabularies"

    define_shape_methods
  end

  class ListVocabularyFiltersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If your `ListVocabularyFilters` request returns more results than can
    # be displayed, `NextToken` is displayed in the response with an
    # associated string. To get the next page of results, copy this string
    # and repeat your request, including `NextToken` with the value of the
    # copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # The maximum number of custom vocabulary filters to return in each page
    # of results. If there are fewer results than the value that you
    # specify, only the actual results are returned. If you do not specify a
    # value, a default of 5 is used.
    member max_results : ::Int32, "MaxResults"

    # Returns only the custom vocabulary filters that contain the specified
    # string. The search is not case sensitive.
    member name_contains : ::String, "NameContains"

    define_shape_methods
  end

  class ListVocabularyFiltersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If `NextToken` is present in your response, it indicates that not all
    # results are displayed. To view the next set of results, copy the
    # string associated with the `NextToken` parameter in your results
    # output, then run your request again including `NextToken` with the
    # value of the copied string. Repeat as needed to view all your results.
    member next_token : ::String, "NextToken"

    # Provides information about the custom vocabulary filters that match
    # the criteria specified in your request.
    member vocabulary_filters : ::Array(AWS::Transcribe::VocabularyFilterInfo), "VocabularyFilters"

    define_shape_methods
  end

  # Describes the Amazon S3 location of the media file you want to use in
  # your request.
  #
  # For information on supported media formats, refer to the `MediaFormat`
  # parameter or the [Media
  # formats](https://docs.aws.amazon.com/transcribe/latest/dg/how-input.html#how-input-audio)
  # section in the Amazon S3 Developer Guide.
  class Media
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 location of the media file you want to transcribe. For
    # example:
    #
    # - `s3://DOC-EXAMPLE-BUCKET/my-media-file.flac`
    # - `s3://DOC-EXAMPLE-BUCKET/media-files/my-media-file.flac`
    #
    # Note that the Amazon S3 bucket that contains your input media must be
    # located in the same Amazon Web Services Region where you're making
    # your transcription request.
    member media_file_uri : ::String, "MediaFileUri"

    # The Amazon S3 location of the media file you want to redact. For
    # example:
    #
    # - `s3://DOC-EXAMPLE-BUCKET/my-media-file.flac`
    # - `s3://DOC-EXAMPLE-BUCKET/media-files/my-media-file.flac`
    #
    # Note that the Amazon S3 bucket that contains your input media must be
    # located in the same Amazon Web Services Region where you're making
    # your transcription request.
    #
    # **Important:**
    #
    # `RedactedMediaFileUri` produces a redacted audio file in addition to a
    # redacted transcript. It is only supported for Call Analytics
    # (`StartCallAnalyticsJob`) transcription requests.
    member redacted_media_file_uri : ::String, "RedactedMediaFileUri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::MediaFormat, MediaFormat,
    {Mp3, "mp3", ""},
    {Mp4, "mp4", ""},
    {Wav, "wav", ""},
    {Flac, "flac", ""},
    {Ogg, "ogg", ""},
    {Amr, "amr", ""},
    {Webm, "webm", ""},
    {M4A, "m4a", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::MedicalContentIdentificationType, MedicalContentIdentificationType,
    {Phi, "PHI", ""},
  )

  # Indicates which speaker is on which channel. The options are `CLINICIAN`
  # and `PATIENT`
  class MedicalScribeChannelDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify the audio channel you want to define.
    member channel_id : ::Int32, "ChannelId", default: 0, required: true

    # **Required.**
    # Specify the participant that you want to flag. The options are
    # `CLINICIAN` and `PATIENT`
    member participant_role : (AWS::Transcribe::MedicalScribeParticipantRole | ::String), "ParticipantRole", converter: AWS::Transcribe::Converters::MedicalScribeParticipantRole, required: true

    define_shape_methods
  end

  # The `MedicalScribeContext` object that contains contextual information
  # used to generate customized clinical notes.
  class MedicalScribeContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains patient-specific information.
    member patient_context : AWS::Transcribe::MedicalScribePatientContext, "PatientContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " patient_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides detailed information about a Medical Scribe job.
  #
  # To view the status of the specified Medical Scribe job, check the
  # `MedicalScribeJobStatus` field. If the status is `COMPLETED`, the job is
  # finished and you can find the results at the locations specified in
  # `MedicalScribeOutput`. If the status is `FAILED`, `FailureReason`
  # provides details on why your Medical Scribe job failed.
  class MedicalScribeJob
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Medical Scribe job. Job names are case sensitive and
    # must be unique within an Amazon Web Services account.
    member medical_scribe_job_name : ::String, "MedicalScribeJobName"

    # Provides the status of the specified Medical Scribe job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `MedicalScribeOutput` If the
    # status is `FAILED`, `FailureReason` provides details on why your
    # Medical Scribe job failed.
    member medical_scribe_job_status : (AWS::Transcribe::MedicalScribeJobStatus | ::String), "MedicalScribeJobStatus", converter: AWS::Transcribe::Converters::MedicalScribeJobStatus

    # The language code used to create your Medical Scribe job. US English
    # (`en-US`) is the only supported language for Medical Scribe jobs.
    member language_code : (AWS::Transcribe::MedicalScribeLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::MedicalScribeLanguageCode

    member media : AWS::Transcribe::Media, "Media"

    # The location of the output of your Medical Scribe job.
    # `ClinicalDocumentUri` holds the Amazon S3 URI for the Clinical
    # Document and `TranscriptFileUri` holds the Amazon S3 URI for the
    # Transcript.
    member medical_scribe_output : AWS::Transcribe::MedicalScribeOutput, "MedicalScribeOutput"

    # The date and time your Medical Scribe job began processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a Medical
    # Scribe job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified Medical Scribe job request was made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a Medical
    # Scribe job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified Medical Scribe job finished
    # processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a Medical
    # Scribe job that finished processing at 12:32 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # If `MedicalScribeJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the transcription job failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    # Makes it possible to control how your Medical Scribe job is processed
    # using a `MedicalScribeSettings` object. Specify
    # `ChannelIdentification` if `ChannelDefinitions` are set. Enabled
    # `ShowSpeakerLabels` if `ChannelIdentification` and
    # `ChannelDefinitions` are not set. One and only one of
    # `ChannelIdentification` and `ShowSpeakerLabels` must be set. If
    # `ShowSpeakerLabels` is set, `MaxSpeakerLabels` must also be set. Use
    # `Settings` to specify a vocabulary or vocabulary filter or both using
    # `VocabularyName`, `VocabularyFilterName`. `VocabularyFilterMethod`
    # must be specified if `VocabularyFilterName` is set.
    member settings : AWS::Transcribe::MedicalScribeSettings, "Settings"

    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files, write to
    # the output bucket, and use your KMS key if supplied. If the role that
    # you specify doesn’t have the appropriate permissions your request
    # fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Makes it possible to specify which speaker is on which channel. For
    # example, if the clinician is the first participant to speak, you would
    # set `ChannelId` of the first `ChannelDefinition` in the list to `0`
    # (to indicate the first channel) and `ParticipantRole` to `CLINICIAN`
    # (to indicate that it's the clinician speaking). Then you would set the
    # `ChannelId` of the second `ChannelDefinition` in the list to `1` (to
    # indicate the second channel) and `ParticipantRole` to `PATIENT` (to
    # indicate that it's the patient speaking).
    member channel_definitions : ::Array(AWS::Transcribe::MedicalScribeChannelDefinition), "ChannelDefinitions"

    # Indicates whether the `MedicalScribeContext` object was provided when
    # the Medical Scribe job was started.
    member medical_scribe_context_provided : ::Bool, "MedicalScribeContextProvided"

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # the Medical Scribe job.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::MedicalScribeJobStatus, MedicalScribeJobStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Provides detailed information about a specific Medical Scribe job.
  class MedicalScribeJobSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Medical Scribe job. Job names are case sensitive and
    # must be unique within an Amazon Web Services account.
    member medical_scribe_job_name : ::String, "MedicalScribeJobName"

    # The date and time the specified Medical Scribe job request was made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a Medical
    # Scribe job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time your Medical Scribe job began processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a Medical
    # Scribe job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified Medical Scribe job finished
    # processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a Medical
    # Scribe job that finished processing at 12:32 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The language code used to create your Medical Scribe job. US English
    # (`en-US`) is the only supported language for Medical Scribe jobs.
    member language_code : (AWS::Transcribe::MedicalScribeLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::MedicalScribeLanguageCode

    # Provides the status of the specified Medical Scribe job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `MedicalScribeOutput` If the
    # status is `FAILED`, `FailureReason` provides details on why your
    # Medical Scribe job failed.
    member medical_scribe_job_status : (AWS::Transcribe::MedicalScribeJobStatus | ::String), "MedicalScribeJobStatus", converter: AWS::Transcribe::Converters::MedicalScribeJobStatus

    # If `MedicalScribeJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the transcription job failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::MedicalScribeLanguageCode, MedicalScribeLanguageCode,
    {EnUs, "en-US", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::MedicalScribeNoteTemplate, MedicalScribeNoteTemplate,
    {HistoryAndPhysical, "HISTORY_AND_PHYSICAL", ""},
    {Girpp, "GIRPP", ""},
    {Birp, "BIRP", ""},
    {Sirp, "SIRP", ""},
    {Dap, "DAP", ""},
    {BehavioralSoap, "BEHAVIORAL_SOAP", ""},
    {PhysicalSoap, "PHYSICAL_SOAP", ""},
  )

  # The location of the output of your Medical Scribe job.
  # `ClinicalDocumentUri` holds the Amazon S3 URI for the Clinical Document
  # and `TranscriptFileUri` holds the Amazon S3 URI for the Transcript.
  class MedicalScribeOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Holds the Amazon S3 URI for the Transcript.
    member transcript_file_uri : ::String, "TranscriptFileUri", required: true

    # **Required.**
    # Holds the Amazon S3 URI for the Clinical Document.
    member clinical_document_uri : ::String, "ClinicalDocumentUri", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::MedicalScribeParticipantRole, MedicalScribeParticipantRole,
    {Patient, "PATIENT", ""},
    {Clinician, "CLINICIAN", ""},
  )

  # Contains patient-specific information used to customize the clinical
  # note generation.
  class MedicalScribePatientContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The patient's preferred pronouns that the user wants to provide as a
    # context for clinical note generation.
    member pronouns : (AWS::Transcribe::Pronouns | ::String), "Pronouns", converter: AWS::Transcribe::Converters::Pronouns

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pronouns="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Makes it possible to control how your Medical Scribe job is processed
  # using a `MedicalScribeSettings` object. Specify `ChannelIdentification`
  # if `ChannelDefinitions` are set. Enabled `ShowSpeakerLabels` if
  # `ChannelIdentification` and `ChannelDefinitions` are not set. One and
  # only one of `ChannelIdentification` and `ShowSpeakerLabels` must be set.
  # If `ShowSpeakerLabels` is set, `MaxSpeakerLabels` must also be set. Use
  # `Settings` to specify a vocabulary or vocabulary filter or both using
  # `VocabularyName`, `VocabularyFilterName`. `VocabularyFilterMethod` must
  # be specified if `VocabularyFilterName` is set.
  class MedicalScribeSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables speaker partitioning (diarization) in your Medical Scribe
    # output. Speaker partitioning labels the speech from individual
    # speakers in your media file.
    #
    # If you enable `ShowSpeakerLabels` in your request, you must also
    # include `MaxSpeakerLabels`.
    #
    # For more information, see [Partitioning speakers
    # (diarization)](https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html).
    member show_speaker_labels : ::Bool, "ShowSpeakerLabels"

    # Specify the maximum number of speakers you want to partition in your
    # media.
    #
    # Note that if your media contains more speakers than the specified
    # number, multiple speakers are treated as a single speaker.
    #
    # If you specify the `MaxSpeakerLabels` field, you must set the
    # `ShowSpeakerLabels` field to true.
    member max_speaker_labels : ::Int32, "MaxSpeakerLabels"

    # Enables channel identification in multi-channel audio.
    #
    # Channel identification transcribes the audio on each channel
    # independently, then appends the output for each channel into one
    # transcript.
    #
    # For more information, see [Transcribing multi-channel
    # audio](https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html).
    member channel_identification : ::Bool, "ChannelIdentification"

    # The name of the custom vocabulary you want to include in your Medical
    # Scribe request. Custom vocabulary names are case sensitive.
    member vocabulary_name : ::String, "VocabularyName"

    # The name of the custom vocabulary filter you want to include in your
    # Medical Scribe request. Custom vocabulary filter names are case
    # sensitive.
    #
    # Note that if you include `VocabularyFilterName` in your request, you
    # must also include `VocabularyFilterMethod`.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # Specify how you want your custom vocabulary filter applied to your
    # transcript.
    #
    # To replace words with `***`, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    member vocabulary_filter_method : (AWS::Transcribe::VocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::Transcribe::Converters::VocabularyFilterMethod

    # Specify settings for the clinical note generation.
    member clinical_note_generation_settings : AWS::Transcribe::ClinicalNoteGenerationSettings, "ClinicalNoteGenerationSettings"

    define_shape_methods
  end

  # Provides you with the Amazon S3 URI you can use to access your
  # transcript.
  class MedicalTranscript
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 location of your transcript. You can use this URI to
    # access or download your transcript.
    #
    # Note that this is the Amazon S3 location you specified in your request
    # using the `OutputBucketName` parameter.
    member transcript_file_uri : ::String, "TranscriptFileUri"

    define_shape_methods
  end

  # Provides detailed information about a medical transcription job.
  #
  # To view the status of the specified medical transcription job, check the
  # `TranscriptionJobStatus` field. If the status is `COMPLETED`, the job is
  # finished and you can find the results at the location specified in
  # `TranscriptFileUri`. If the status is `FAILED`, `FailureReason` provides
  # details on why your transcription job failed.
  class MedicalTranscriptionJob
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the medical transcription job. Job names are case
    # sensitive and must be unique within an Amazon Web Services account.
    member medical_transcription_job_name : ::String, "MedicalTranscriptionJobName"

    # Provides the status of the specified medical transcription job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `TranscriptFileUri`. If the
    # status is `FAILED`, `FailureReason` provides details on why your
    # transcription job failed.
    member transcription_job_status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "TranscriptionJobStatus", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # The language code used to create your medical transcription job. US
    # English (`en-US`) is the only supported language for medical
    # transcriptions.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The sample rate, in hertz, of the audio track in your input media
    # file.
    member media_sample_rate_hertz : ::Int32, "MediaSampleRateHertz"

    # The format of the input media file.
    member media_format : (AWS::Transcribe::MediaFormat | ::String), "MediaFormat", converter: AWS::Transcribe::Converters::MediaFormat

    member media : AWS::Transcribe::Media, "Media"

    # Provides you with the Amazon S3 URI you can use to access your
    # transcript.
    member transcript : AWS::Transcribe::MedicalTranscript, "Transcript"

    # The date and time the specified medical transcription job began
    # processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified medical transcription job request was
    # made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified medical transcription job finished
    # processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:33:13.922000-07:00` represents a transcription
    # job that started processing at 12:33 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # If `TranscriptionJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the transcription job request failed.
    #
    # The `FailureReason` field contains one of the following values:
    #
    # - `Unsupported media format`. The media format specified in
    #   `MediaFormat` isn't valid. Refer to refer to the `MediaFormat`
    #   parameter for a list of supported formats.
    # - `The media format provided does not match the detected media
    #   format`. The media format specified in `MediaFormat` doesn't match
    #   the format of the input file. Check the media format of your media
    #   file and correct the specified value.
    # - `Invalid sample rate for audio file`. The sample rate specified in
    #   `MediaSampleRateHertz` isn't valid. The sample rate must be between
    #   16,000 and 48,000 hertz.
    # - `The sample rate provided does not match the detected sample rate`.
    #   The sample rate specified in `MediaSampleRateHertz` doesn't match
    #   the sample rate detected in your input media file. Check the sample
    #   rate of your media file and correct the specified value.
    # - `Invalid file size: file size too large`. The size of your media
    #   file is larger than what Amazon Transcribe can process. For more
    #   information, refer to [Service
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe).
    # - `Invalid number of channels: number of channels too large`. Your
    #   audio contains more channels than Amazon Transcribe is able to
    #   process. For more information, refer to [Service
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe).
    member failure_reason : ::String, "FailureReason"

    # Provides information on any additional settings that were included in
    # your request. Additional settings include channel identification,
    # alternative transcriptions, speaker partitioning, custom vocabularies,
    # and custom vocabulary filters.
    member settings : AWS::Transcribe::MedicalTranscriptionSetting, "Settings"

    # Indicates whether content identification was enabled for your
    # transcription request.
    member content_identification_type : (AWS::Transcribe::MedicalContentIdentificationType | ::String), "ContentIdentificationType", converter: AWS::Transcribe::Converters::MedicalContentIdentificationType

    # Describes the medical specialty represented in your media.
    member specialty : (AWS::Transcribe::Specialty | ::String), "Specialty", converter: AWS::Transcribe::Converters::Specialty

    # Indicates whether the input media is a dictation or a conversation, as
    # specified in the `StartMedicalTranscriptionJob` request.
    member type_ : (AWS::Transcribe::Type | ::String), "Type", converter: AWS::Transcribe::Converters::Type

    # The tags, each in the form of a key:value pair, assigned to the
    # specified medical transcription job.
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    define_shape_methods
  end

  # Provides detailed information about a specific medical transcription
  # job.
  class MedicalTranscriptionJobSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the medical transcription job. Job names are case
    # sensitive and must be unique within an Amazon Web Services account.
    member medical_transcription_job_name : ::String, "MedicalTranscriptionJobName"

    # The date and time the specified medical transcription job request was
    # made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time your medical transcription job began processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified medical transcription job finished
    # processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:33:13.922000-07:00` represents a transcription
    # job that started processing at 12:33 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The language code used to create your medical transcription. US
    # English (`en-US`) is the only supported language for medical
    # transcriptions.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # Provides the status of your medical transcription job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `TranscriptFileUri`. If the
    # status is `FAILED`, `FailureReason` provides details on why your
    # transcription job failed.
    member transcription_job_status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "TranscriptionJobStatus", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # If `TranscriptionJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the transcription job failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    # Indicates where the specified medical transcription output is stored.
    #
    # If the value is `CUSTOMER_BUCKET`, the location is the Amazon S3
    # bucket you specified using the `OutputBucketName` parameter in your
    # request. If you also included `OutputKey` in your request, your output
    # is located in the path you specified in your request.
    #
    # If the value is `SERVICE_BUCKET`, the location is a service-managed
    # Amazon S3 bucket. To access a transcript stored in a service-managed
    # bucket, use the URI shown in the `TranscriptFileUri` field.
    member output_location_type : (AWS::Transcribe::OutputLocationType | ::String), "OutputLocationType", converter: AWS::Transcribe::Converters::OutputLocationType

    # Provides the medical specialty represented in your media.
    member specialty : (AWS::Transcribe::Specialty | ::String), "Specialty", converter: AWS::Transcribe::Converters::Specialty

    # Labels all personal health information (PHI) identified in your
    # transcript. For more information, see [Identifying personal health
    # information (PHI) in a
    # transcription](https://docs.aws.amazon.com/transcribe/latest/dg/phi-id.html).
    member content_identification_type : (AWS::Transcribe::MedicalContentIdentificationType | ::String), "ContentIdentificationType", converter: AWS::Transcribe::Converters::MedicalContentIdentificationType

    # Indicates whether the input media is a dictation or a conversation, as
    # specified in the `StartMedicalTranscriptionJob` request.
    member type_ : (AWS::Transcribe::Type | ::String), "Type", converter: AWS::Transcribe::Converters::Type

    define_shape_methods
  end

  # Allows additional optional settings in your request, including channel
  # identification, alternative transcriptions, and speaker partitioning.
  # You can use that to apply custom vocabularies to your medical
  # transcription job.
  class MedicalTranscriptionSetting
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Enables speaker partitioning (diarization) in your transcription
    # output. Speaker partitioning labels the speech from individual
    # speakers in your media file.
    #
    # If you enable `ShowSpeakerLabels` in your request, you must also
    # include `MaxSpeakerLabels`.
    #
    # For more information, see [Partitioning speakers
    # (diarization)](https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html).
    member show_speaker_labels : ::Bool, "ShowSpeakerLabels"

    # Specify the maximum number of speakers you want to partition in your
    # media.
    #
    # Note that if your media contains more speakers than the specified
    # number, multiple speakers are treated as a single speaker.
    #
    # If you specify the `MaxSpeakerLabels` field, you must set the
    # `ShowSpeakerLabels` field to true.
    member max_speaker_labels : ::Int32, "MaxSpeakerLabels"

    # Enables channel identification in multi-channel audio.
    #
    # Channel identification transcribes the audio on each channel
    # independently, then appends the output for each channel into one
    # transcript.
    #
    # If you have multi-channel audio and do not enable channel
    # identification, your audio is transcribed in a continuous manner and
    # your transcript does not separate the speech by channel.
    #
    # For more information, see [Transcribing multi-channel
    # audio](https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html).
    member channel_identification : ::Bool, "ChannelIdentification"

    # To include alternative transcriptions within your transcription
    # output, include `ShowAlternatives` in your transcription request.
    #
    # If you include `ShowAlternatives`, you must also include
    # `MaxAlternatives`, which is the maximum number of alternative
    # transcriptions you want Amazon Transcribe Medical to generate.
    #
    # For more information, see [Alternative
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html).
    member show_alternatives : ::Bool, "ShowAlternatives"

    # Indicate the maximum number of alternative transcriptions you want
    # Amazon Transcribe Medical to include in your transcript.
    #
    # If you select a number greater than the number of alternative
    # transcriptions generated by Amazon Transcribe Medical, only the actual
    # number of alternative transcriptions are included.
    #
    # If you include `MaxAlternatives` in your request, you must also
    # include `ShowAlternatives` with a value of `true`.
    #
    # For more information, see [Alternative
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html).
    member max_alternatives : ::Int32, "MaxAlternatives"

    # The name of the custom vocabulary you want to use when processing your
    # medical transcription job. Custom vocabulary names are case sensitive.
    #
    # The language of the specified custom vocabulary must match the
    # language code that you specify in your transcription request. If the
    # languages do not match, the custom vocabulary isn't applied. There are
    # no errors or warnings associated with a language mismatch. US English
    # (`en-US`) is the only valid language for Amazon Transcribe Medical.
    member vocabulary_name : ::String, "VocabularyName"

    define_shape_methods
  end

  # Provides the name of the custom language model that was included in the
  # specified transcription job.
  #
  # Only use `ModelSettings` with the `LanguageModelName` sub-parameter if
  # you're **not** using automatic language identification (). If using
  # `LanguageIdSettings` in your request, this parameter contains a
  # `LanguageModelName` sub-parameter.
  class ModelSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom language model you want to use when processing
    # your transcription job. Note that custom language model names are case
    # sensitive.
    #
    # The language of the specified custom language model must match the
    # language code that you specify in your transcription request. If the
    # languages do not match, the custom language model isn't applied. There
    # are no errors or warnings associated with a language mismatch.
    member language_model_name : ::String, "LanguageModelName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::ModelStatus, ModelStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Flag the presence or absence of periods of silence in your Call
  # Analytics transcription output.
  #
  # Rules using `NonTalkTimeFilter` are designed to match:
  #
  # - The presence of silence at specified periods throughout the call
  # - The presence of speech at specified periods throughout the call
  #
  # See [Rule criteria for post-call
  # categories](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch)
  # for usage examples.
  class NonTalkTimeFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specify the duration, in milliseconds, of the period of silence that
    # you want to flag. For example, you can flag a silent period that lasts
    # 30,000 milliseconds.
    member threshold : ::Int64, "Threshold"

    # Makes it possible to specify a time range (in milliseconds) in your
    # audio, during which you want to search for a period of silence. See
    # for more detail.
    member absolute_time_range : AWS::Transcribe::AbsoluteTimeRange, "AbsoluteTimeRange"

    # Makes it possible to specify a time range (in percentage) in your
    # media file, during which you want to search for a period of silence.
    # See for more detail.
    member relative_time_range : AWS::Transcribe::RelativeTimeRange, "RelativeTimeRange"

    # Set to `TRUE` to flag periods of speech. Set to `FALSE` to flag
    # periods of silence
    member negate : ::Bool, "Negate"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # We can't find the requested resource. Check that the specified name is
  # correct and try your request again.
  class NotFoundException < ServiceError
    cbor_error NotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::OutputLocationType, OutputLocationType,
    {CustomerBucket, "CUSTOMER_BUCKET", ""},
    {ServiceBucket, "SERVICE_BUCKET", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::ParticipantRole, ParticipantRole,
    {Agent, "AGENT", ""},
    {Customer, "CUSTOMER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::PiiEntityType, PiiEntityType,
    {BankAccountNumber, "BANK_ACCOUNT_NUMBER", ""},
    {BankRouting, "BANK_ROUTING", ""},
    {CreditDebitNumber, "CREDIT_DEBIT_NUMBER", ""},
    {CreditDebitCvv, "CREDIT_DEBIT_CVV", ""},
    {CreditDebitExpiry, "CREDIT_DEBIT_EXPIRY", ""},
    {Pin, "PIN", ""},
    {Email, "EMAIL", ""},
    {Address, "ADDRESS", ""},
    {Name, "NAME", ""},
    {Phone, "PHONE", ""},
    {Ssn, "SSN", ""},
    {DateTime, "DATE_TIME", ""},
    {PassportNumber, "PASSPORT_NUMBER", ""},
    {DriverId, "DRIVER_ID", ""},
    {Url, "URL", ""},
    {Age, "AGE", ""},
    {Username, "USERNAME", ""},
    {Password, "PASSWORD", ""},
    {AwsAccessKey, "AWS_ACCESS_KEY", ""},
    {AwsSecretKey, "AWS_SECRET_KEY", ""},
    {IpAddress, "IP_ADDRESS", ""},
    {MacAddress, "MAC_ADDRESS", ""},
    {LicensePlate, "LICENSE_PLATE", ""},
    {VehicleIdentificationNumber, "VEHICLE_IDENTIFICATION_NUMBER", ""},
    {UsIndividualTaxIdentificationNumber, "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER", ""},
    {CaHealthNumber, "CA_HEALTH_NUMBER", ""},
    {CaSocialInsuranceNumber, "CA_SOCIAL_INSURANCE_NUMBER", ""},
    {InternationalBankAccountNumber, "INTERNATIONAL_BANK_ACCOUNT_NUMBER", ""},
    {SwiftCode, "SWIFT_CODE", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::Pronouns, Pronouns,
    {HeHim, "HE_HIM", ""},
    {SheHer, "SHE_HER", ""},
    {TheyThem, "THEY_THEM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::RedactionOutput, RedactionOutput,
    {Redacted, "redacted", ""},
    {RedactedAndUnredacted, "redacted_and_unredacted", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::RedactionType, RedactionType,
    {Pii, "PII", ""},
  )

  # A time range, in percentage, between two points in your media file.
  #
  # You can use `StartPercentage` and `EndPercentage` to search a custom
  # segment. For example, setting `StartPercentage` to 10 and
  # `EndPercentage` to 50 only searches for your specified criteria in the
  # audio contained between the 10 percent mark and the 50 percent mark of
  # your media file.
  #
  # You can use also `First` to search from the start of the media file
  # until the time that you specify. Or use `Last` to search from the time
  # that you specify until the end of the media file. For example, setting
  # `First` to 10 only searches for your specified criteria in the audio
  # contained in the first 10 percent of the media file.
  #
  # If you prefer to use milliseconds instead of percentage, see .
  class RelativeTimeRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time, in percentage, when Amazon Transcribe starts searching for
    # the specified criteria in your media file. If you include
    # `StartPercentage` in your request, you must also include
    # `EndPercentage`.
    member start_percentage : ::Int32, "StartPercentage"

    # The time, in percentage, when Amazon Transcribe stops searching for
    # the specified criteria in your media file. If you include
    # `EndPercentage` in your request, you must also include
    # `StartPercentage`.
    member end_percentage : ::Int32, "EndPercentage"

    # The time, in percentage, from the start of your media file until the
    # specified value. Amazon Transcribe searches for your specified
    # criteria in this time segment.
    member first : ::Int32, "First"

    # The time, in percentage, from the specified value until the end of
    # your media file. Amazon Transcribe searches for your specified
    # criteria in this time segment.
    member last : ::Int32, "Last"

    define_shape_methods
  end

  # A rule is a set of criteria that you can specify to flag an attribute in
  # your Call Analytics output. Rules define a Call Analytics category.
  #
  # Rules can include these parameters: , , , and .
  #
  # To learn more about Call Analytics rules and categories, see [Creating
  # categories for post-call
  # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html)
  # and [Creating categories for real-time
  # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html).
  #
  # To learn more about Call Analytics, see [Analyzing call center audio with
  # Call
  # Analytics](https://docs.aws.amazon.com/transcribe/latest/dg/call-analytics.html).
  module Rule
    module Readers
      define_variant_readers(
        {as_non_talk_time_filter, Variants::NonTalkTimeFilter, AWS::Transcribe::NonTalkTimeFilter},
        {as_interruption_filter, Variants::InterruptionFilter, AWS::Transcribe::InterruptionFilter},
        {as_transcript_filter, Variants::TranscriptFilter, AWS::Transcribe::TranscriptFilter},
        {as_sentiment_filter, Variants::SentimentFilter, AWS::Transcribe::SentimentFilter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Flag the presence or absence of periods of silence in your Call
      # Analytics transcription output. Refer to for more detail.
      class NonTalkTimeFilter
        getter value : AWS::Transcribe::NonTalkTimeFilter

        def initialize(@value : AWS::Transcribe::NonTalkTimeFilter)
        end

        include Readers
        override_variant_reader(as_non_talk_time_filter, AWS::Transcribe::NonTalkTimeFilter)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("NonTalkTimeFilter")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Flag the presence or absence of interruptions in your Call Analytics
      # transcription output. Refer to for more detail.
      class InterruptionFilter
        getter value : AWS::Transcribe::InterruptionFilter

        def initialize(@value : AWS::Transcribe::InterruptionFilter)
        end

        include Readers
        override_variant_reader(as_interruption_filter, AWS::Transcribe::InterruptionFilter)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("InterruptionFilter")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Flag the presence or absence of specific words or phrases in your Call
      # Analytics transcription output. Refer to for more detail.
      class TranscriptFilter
        getter value : AWS::Transcribe::TranscriptFilter

        def initialize(@value : AWS::Transcribe::TranscriptFilter)
        end

        include Readers
        override_variant_reader(as_transcript_filter, AWS::Transcribe::TranscriptFilter)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("TranscriptFilter")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Flag the presence or absence of specific sentiments in your Call
      # Analytics transcription output. Refer to for more detail.
      class SentimentFilter
        getter value : AWS::Transcribe::SentimentFilter

        def initialize(@value : AWS::Transcribe::SentimentFilter)
        end

        include Readers
        override_variant_reader(as_sentiment_filter, AWS::Transcribe::SentimentFilter)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("SentimentFilter")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::NonTalkTimeFilter | Variants::InterruptionFilter | Variants::TranscriptFilter | Variants::SentimentFilter | Unknown

    define_variant_factories(
      {non_talk_time_filter, NonTalkTimeFilter, AWS::Transcribe::NonTalkTimeFilter},
      {interruption_filter, InterruptionFilter, AWS::Transcribe::InterruptionFilter},
      {transcript_filter, TranscriptFilter, AWS::Transcribe::TranscriptFilter},
      {sentiment_filter, SentimentFilter, AWS::Transcribe::SentimentFilter},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "NonTalkTimeFilter"  then Variants::NonTalkTimeFilter.new(::AWS::Core::CBOR.read_value(decoder, AWS::Transcribe::NonTalkTimeFilter))
                 when "InterruptionFilter" then Variants::InterruptionFilter.new(::AWS::Core::CBOR.read_value(decoder, AWS::Transcribe::InterruptionFilter))
                 when "TranscriptFilter"   then Variants::TranscriptFilter.new(::AWS::Core::CBOR.read_value(decoder, AWS::Transcribe::TranscriptFilter))
                 when "SentimentFilter"    then Variants::SentimentFilter.new(::AWS::Core::CBOR.read_value(decoder, AWS::Transcribe::SentimentFilter))
                 else                           (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Rule", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Rule", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Flag the presence or absence of specific sentiments detected in your
  # Call Analytics transcription output.
  #
  # Rules using `SentimentFilter` are designed to match:
  #
  # - The presence or absence of a positive sentiment felt by the customer,
  #   agent, or both at specified points in the call
  # - The presence or absence of a negative sentiment felt by the customer,
  #   agent, or both at specified points in the call
  # - The presence or absence of a neutral sentiment felt by the customer,
  #   agent, or both at specified points in the call
  # - The presence or absence of a mixed sentiment felt by the customer, the
  #   agent, or both at specified points in the call
  #
  # See [Rule criteria for post-call
  # categories](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch)
  # for usage examples.
  class SentimentFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify the sentiments that you want to flag.
    member sentiments : ::Array((AWS::Transcribe::SentimentValue | ::String)), "Sentiments", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::SentimentValue), required: true

    # Makes it possible to specify a time range (in milliseconds) in your
    # audio, during which you want to search for the specified sentiments.
    # See for more detail.
    member absolute_time_range : AWS::Transcribe::AbsoluteTimeRange, "AbsoluteTimeRange"

    # Makes it possible to specify a time range (in percentage) in your
    # media file, during which you want to search for the specified
    # sentiments. See for more detail.
    member relative_time_range : AWS::Transcribe::RelativeTimeRange, "RelativeTimeRange"

    # Specify the participant that you want to flag. Omitting this parameter
    # is equivalent to specifying both participants.
    member participant_role : (AWS::Transcribe::ParticipantRole | ::String), "ParticipantRole", converter: AWS::Transcribe::Converters::ParticipantRole

    # Set to `TRUE` to flag the sentiments that you didn't include in your
    # request. Set to `FALSE` to flag the sentiments that you specified in
    # your request.
    member negate : ::Bool, "Negate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::SentimentValue, SentimentValue,
    {Positive, "POSITIVE", ""},
    {Negative, "NEGATIVE", ""},
    {Neutral, "NEUTRAL", ""},
    {Mixed, "MIXED", ""},
  )

  # Allows additional optional settings in your request, including channel
  # identification, alternative transcriptions, and speaker partitioning.
  # You can use that to apply custom vocabularies to your transcription job.
  class Settings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom vocabulary you want to use in your
    # transcription job request. This name is case sensitive, cannot contain
    # spaces, and must be unique within an Amazon Web Services account.
    member vocabulary_name : ::String, "VocabularyName"

    # Enables speaker partitioning (diarization) in your transcription
    # output. Speaker partitioning labels the speech from individual
    # speakers in your media file.
    #
    # If you enable `ShowSpeakerLabels` in your request, you must also
    # include `MaxSpeakerLabels`.
    #
    # For more information, see [Partitioning speakers
    # (diarization)](https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html).
    member show_speaker_labels : ::Bool, "ShowSpeakerLabels"

    # Specify the maximum number of speakers you want to partition in your
    # media.
    #
    # Note that if your media contains more speakers than the specified
    # number, multiple speakers are treated as a single speaker.
    #
    # If you specify the `MaxSpeakerLabels` field, you must set the
    # `ShowSpeakerLabels` field to true.
    member max_speaker_labels : ::Int32, "MaxSpeakerLabels"

    # Enables channel identification in multi-channel audio.
    #
    # Channel identification transcribes the audio on each channel
    # independently, then appends the output for each channel into one
    # transcript.
    #
    # For more information, see [Transcribing multi-channel
    # audio](https://docs.aws.amazon.com/transcribe/latest/dg/channel-id.html).
    member channel_identification : ::Bool, "ChannelIdentification"

    # To include alternative transcriptions within your transcription
    # output, include `ShowAlternatives` in your transcription request.
    #
    # If you have multi-channel audio and do not enable channel
    # identification, your audio is transcribed in a continuous manner and
    # your transcript does not separate the speech by channel.
    #
    # If you include `ShowAlternatives`, you must also include
    # `MaxAlternatives`, which is the maximum number of alternative
    # transcriptions you want Amazon Transcribe to generate.
    #
    # For more information, see [Alternative
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html).
    member show_alternatives : ::Bool, "ShowAlternatives"

    # Indicate the maximum number of alternative transcriptions you want
    # Amazon Transcribe to include in your transcript.
    #
    # If you select a number greater than the number of alternative
    # transcriptions generated by Amazon Transcribe, only the actual number
    # of alternative transcriptions are included.
    #
    # If you include `MaxAlternatives` in your request, you must also
    # include `ShowAlternatives` with a value of `true`.
    #
    # For more information, see [Alternative
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/how-alternatives.html).
    member max_alternatives : ::Int32, "MaxAlternatives"

    # The name of the custom vocabulary filter you want to use in your
    # transcription job request. This name is case sensitive, cannot contain
    # spaces, and must be unique within an Amazon Web Services account.
    #
    # Note that if you include `VocabularyFilterName` in your request, you
    # must also include `VocabularyFilterMethod`.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # Specify how you want your custom vocabulary filter applied to your
    # transcript.
    #
    # To replace words with `***`, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    member vocabulary_filter_method : (AWS::Transcribe::VocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::Transcribe::Converters::VocabularyFilterMethod

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::Specialty, Specialty,
    {Primarycare, "PRIMARYCARE", ""},
  )

  class StartCallAnalyticsJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your Call Analytics job.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new job
    # with the same name as an existing job, you get a `ConflictException`
    # error.
    member call_analytics_job_name : ::String, "CallAnalyticsJobName", required: true

    # **Required.**
    # Describes the Amazon S3 location of the media file you want to use in
    # your Call Analytics request.
    member media : AWS::Transcribe::Media, "Media", required: true

    # The Amazon S3 location where you want your Call Analytics
    # transcription output stored. You can use any of the following formats
    # to specify the output location:
    #
    # - s3://DOC-EXAMPLE-BUCKET
    # - s3://DOC-EXAMPLE-BUCKET/my-output-folder/
    # - s3://DOC-EXAMPLE-BUCKET/my-output-folder/my-call-analytics-job.json
    #
    # Unless you specify a file name (option 3), the name of your output
    # file has a default value that matches the name you specified for your
    # transcription job using the `CallAnalyticsJobName` parameter.
    #
    # You can specify a KMS key to encrypt your output using the
    # `OutputEncryptionKMSKeyId` parameter. If you do not specify a KMS key,
    # Amazon Transcribe uses the default Amazon S3 key for server-side
    # encryption.
    #
    # If you do not specify `OutputLocation`, your transcript is placed in a
    # service-managed Amazon S3 bucket and you are provided with a URI to
    # access your transcript.
    member output_location : ::String, "OutputLocation"

    # The Amazon Resource Name (ARN) of a KMS key that you want to use to
    # encrypt your Call Analytics output.
    #
    # KMS key ARNs have the format
    # `arn:partition:kms:region:account:key/key-id`. For example:
    # 	`arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # For more information, see [KMS key
    # ARNs](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN).
    #
    # If you do not specify an encryption key, your output is encrypted with
    # the default Amazon S3 key (SSE-S3).
    #
    # Note that the role making the request and the role specified in 		the
    # `DataAccessRoleArn` request parameter (if present) must have
    # permission to use the 		specified KMS key.
    member output_encryption_kms_key_id : ::String, "OutputEncryptionKMSKeyId"

    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files. If the
    # role that you specify doesn’t have the appropriate permissions to
    # access the specified Amazon S3 location, your request fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Specify additional optional settings in your request, including
    # content redaction; allows you to apply custom language models,
    # vocabulary filters, and custom vocabularies to your Call Analytics
    # job.
    member settings : AWS::Transcribe::CallAnalyticsJobSettings, "Settings"

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new call analytics job at the time you start this new job.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # Makes it possible to specify which speaker is on which channel. For
    # example, if your agent is the first participant to speak, you would
    # set `ChannelId` to `0` (to indicate the first channel) and
    # `ParticipantRole` to `AGENT` (to indicate that it's the agent
    # speaking).
    member channel_definitions : ::Array(AWS::Transcribe::ChannelDefinition), "ChannelDefinitions"

    define_shape_methods
  end

  class StartCallAnalyticsJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the current Call Analytics job,
    # including job status and, if applicable, failure reason.
    member call_analytics_job : AWS::Transcribe::CallAnalyticsJob, "CallAnalyticsJob"

    define_shape_methods
  end

  class StartMedicalScribeJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your Medical Scribe job.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new job
    # with the same name as an existing job, you get a `ConflictException`
    # error.
    member medical_scribe_job_name : ::String, "MedicalScribeJobName", required: true

    # **Required.**
    member media : AWS::Transcribe::Media, "Media", required: true

    # **Required.**
    # The name of the Amazon S3 bucket where you want your Medical Scribe
    # output stored. Do not include the `S3://` prefix of the specified
    # bucket.
    #
    # Note that the role specified in the `DataAccessRoleArn` request
    # parameter must have permission to use the specified location. You can
    # change Amazon S3 permissions using the [Amazon Web Services Management
    # Console](https://console.aws.amazon.com/s3). See also [Permissions
    # Required for IAM User
    # Roles](https://docs.aws.amazon.com/transcribe/latest/dg/security_iam_id-based-policy-examples.html#auth-role-iam-user).
    member output_bucket_name : ::String, "OutputBucketName", required: true

    # The Amazon Resource Name (ARN) of a KMS key that you want to use to
    # encrypt your Medical Scribe output.
    #
    # KMS key ARNs have the format
    # `arn:partition:kms:region:account:key/key-id`. For example:
    # 		`arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # 	For more information, see [KMS key
    # ARNs](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN).
    #
    # If you do not specify an encryption key, your output is encrypted with
    # the default Amazon S3 key (SSE-S3).
    #
    # Note that the role making the request and the role specified in 		the
    # `DataAccessRoleArn` request parameter (if present) 		must have
    # permission to use the specified KMS key.
    member output_encryption_kms_key_id : ::String, "OutputEncryptionKMSKeyId"

    # A map of plain text, non-secret key:value pairs, known as encryption
    # context pairs, that provide an added layer of security for your data.
    # For more information, see [KMS encryption
    # context](https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context)
    # and [Asymmetric keys in
    # KMS](https://docs.aws.amazon.com/transcribe/latest/dg/symmetric-asymmetric.html).
    member kms_encryption_context : ::Hash(::String, ::String), "KMSEncryptionContext"

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files, write to
    # the output bucket, and use your KMS key if supplied. If the role that
    # you specify doesn’t have the appropriate permissions your request
    # fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # **Required.**
    # Makes it possible to control how your Medical Scribe job is processed
    # using a `MedicalScribeSettings` object. Specify
    # `ChannelIdentification` if `ChannelDefinitions` are set. Enabled
    # `ShowSpeakerLabels` if `ChannelIdentification` and
    # `ChannelDefinitions` are not set. One and only one of
    # `ChannelIdentification` and `ShowSpeakerLabels` must be set. If
    # `ShowSpeakerLabels` is set, `MaxSpeakerLabels` must also be set. Use
    # `Settings` to specify a vocabulary or vocabulary filter or both using
    # `VocabularyName`, `VocabularyFilterName`. `VocabularyFilterMethod`
    # must be specified if `VocabularyFilterName` is set.
    member settings : AWS::Transcribe::MedicalScribeSettings, "Settings", required: true

    # Makes it possible to specify which speaker is on which channel. For
    # example, if the clinician is the first participant to speak, you would
    # set `ChannelId` of the first `ChannelDefinition` in the list to `0`
    # (to indicate the first channel) and `ParticipantRole` to `CLINICIAN`
    # (to indicate that it's the clinician speaking). Then you would set the
    # `ChannelId` of the second `ChannelDefinition` in the list to `1` (to
    # indicate the second channel) and `ParticipantRole` to `PATIENT` (to
    # indicate that it's the patient speaking).
    member channel_definitions : ::Array(AWS::Transcribe::MedicalScribeChannelDefinition), "ChannelDefinitions"

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # the Medical Scribe job.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # The `MedicalScribeContext` object that contains contextual information
    # which is used during clinical note generation to add relevant context
    # to the note.
    member medical_scribe_context : AWS::Transcribe::MedicalScribeContext, "MedicalScribeContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " medical_scribe_job_name="
      @medical_scribe_job_name.inspect(io)
      io << ", media="
      @media.inspect(io)
      io << ", output_bucket_name="
      @output_bucket_name.inspect(io)
      io << ", output_encryption_kms_key_id="
      @output_encryption_kms_key_id.inspect(io)
      io << ", kms_encryption_context="
      @kms_encryption_context.inspect(io)
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", settings="
      @settings.inspect(io)
      io << ", channel_definitions="
      @channel_definitions.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", medical_scribe_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartMedicalScribeJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the current Medical Scribe job,
    # including job status and, if applicable, failure reason.
    member medical_scribe_job : AWS::Transcribe::MedicalScribeJob, "MedicalScribeJob"

    define_shape_methods
  end

  class StartMedicalTranscriptionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your medical transcription job. The
    # name that you specify is also used as the default name of your
    # transcription output file. If you want to specify a different name for
    # your transcription output, use the `OutputKey` parameter.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new job
    # with the same name as an existing job, you get a `ConflictException`
    # error.
    member medical_transcription_job_name : ::String, "MedicalTranscriptionJobName", required: true

    # **Required.**
    # The language code that represents the language spoken in the input
    # media file. US English (`en-US`) is the only valid value for medical
    # transcription jobs. Any other value you enter for language code
    # results in a `BadRequestException` error.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode, required: true

    # The sample rate, in hertz, of the audio track in your input media
    # file.
    #
    # If you do not specify the media sample rate, Amazon Transcribe Medical
    # determines it for you. If you specify the sample rate, it must match
    # the rate detected by Amazon Transcribe Medical; if there's a mismatch
    # between the value that you specify and the value detected, your job
    # fails. Therefore, in most cases, it's advised to omit
    # `MediaSampleRateHertz` and let Amazon Transcribe Medical determine the
    # sample rate.
    member media_sample_rate_hertz : ::Int32, "MediaSampleRateHertz"

    # Specify the format of your input media file.
    member media_format : (AWS::Transcribe::MediaFormat | ::String), "MediaFormat", converter: AWS::Transcribe::Converters::MediaFormat

    # **Required.**
    member media : AWS::Transcribe::Media, "Media", required: true

    # **Required.**
    # The name of the Amazon S3 bucket where you want your medical
    # transcription output stored. Do not include the `S3://` prefix of the
    # specified bucket.
    #
    # If you want your output to go to a sub-folder of this bucket, specify
    # it using the `OutputKey` parameter; `OutputBucketName` only accepts
    # the name of a bucket.
    #
    # For example, if you want your output stored in
    # `S3://DOC-EXAMPLE-BUCKET`, set `OutputBucketName` to
    # `DOC-EXAMPLE-BUCKET`. However, if you want your output stored in
    # `S3://DOC-EXAMPLE-BUCKET/test-files/`, set `OutputBucketName` to
    # `DOC-EXAMPLE-BUCKET` and `OutputKey` to `test-files/`.
    #
    # Note that Amazon Transcribe must have permission to use the specified
    # location. You can change Amazon S3 permissions using the [Amazon Web
    # Services Management Console](https://console.aws.amazon.com/s3). See
    # also [Permissions Required for IAM User
    # Roles](https://docs.aws.amazon.com/transcribe/latest/dg/security_iam_id-based-policy-examples.html#auth-role-iam-user).
    member output_bucket_name : ::String, "OutputBucketName", required: true

    # Use in combination with `OutputBucketName` to specify the output
    # location of your transcript and, optionally, a unique name for your
    # output file. The default name for your transcription output is the
    # same as the name you specified for your medical transcription job
    # (`MedicalTranscriptionJobName`).
    #
    # Here are some examples of how you can use `OutputKey`:
    #
    # - If you specify 'DOC-EXAMPLE-BUCKET' as the `OutputBucketName` and
    #   'my-transcript.json' as the `OutputKey`, your transcription output
    #   path is `s3://DOC-EXAMPLE-BUCKET/my-transcript.json`.
    # - If you specify 'my-first-transcription' as the
    #   `MedicalTranscriptionJobName`, 'DOC-EXAMPLE-BUCKET' as the
    #   `OutputBucketName`, and 'my-transcript' as the `OutputKey`, your
    #   transcription output path is
    #   `s3://DOC-EXAMPLE-BUCKET/my-transcript/my-first-transcription.json`.
    # - If you specify 'DOC-EXAMPLE-BUCKET' as the `OutputBucketName` and
    #   'test-files/my-transcript.json' as the `OutputKey`, your
    #   transcription output path is
    #   `s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript.json`.
    # - If you specify 'my-first-transcription' as the
    #   `MedicalTranscriptionJobName`, 'DOC-EXAMPLE-BUCKET' as the
    #   `OutputBucketName`, and 'test-files/my-transcript' as the
    #   `OutputKey`, your transcription output path is
    #   `s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript/my-first-transcription.json`.
    #
    # If you specify the name of an Amazon S3 bucket sub-folder that doesn't
    # exist, one is created for you.
    member output_key : ::String, "OutputKey"

    # The Amazon Resource Name (ARN) of a KMS key that you want to use to
    # encrypt your medical transcription output.
    #
    # KMS key ARNs have the format
    # `arn:partition:kms:region:account:key/key-id`. For example:
    # 	`arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # For more information, see [KMS key
    # ARNs](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN).
    #
    # If you do not specify an encryption key, your output is encrypted with
    # the default Amazon S3 key (SSE-S3).
    #
    # Note that the role making the request and the role specified 		in the
    # `DataAccessRoleArn` request parameter (if present) must have
    # permission to use the 		specified KMS key.
    member output_encryption_kms_key_id : ::String, "OutputEncryptionKMSKeyId"

    # A map of plain text, non-secret key:value pairs, known as encryption
    # context pairs, that provide an added layer of security for your data.
    # For more information, see [KMS encryption
    # context](https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context)
    # and [Asymmetric keys in
    # KMS](https://docs.aws.amazon.com/transcribe/latest/dg/symmetric-asymmetric.html).
    member kms_encryption_context : ::Hash(::String, ::String), "KMSEncryptionContext"

    # Specify additional optional settings in your request, including
    # channel identification, alternative transcriptions, and speaker
    # partitioning. You can use that to apply custom vocabularies to your
    # transcription job.
    member settings : AWS::Transcribe::MedicalTranscriptionSetting, "Settings"

    # Labels all personal health information (PHI) identified in your
    # transcript. For more information, see [Identifying personal health
    # information (PHI) in a
    # transcription](https://docs.aws.amazon.com/transcribe/latest/dg/phi-id.html).
    member content_identification_type : (AWS::Transcribe::MedicalContentIdentificationType | ::String), "ContentIdentificationType", converter: AWS::Transcribe::Converters::MedicalContentIdentificationType

    # **Required.**
    # Specify the predominant medical specialty represented in your media.
    # For batch transcriptions, `PRIMARYCARE` is the only valid value. If
    # you require additional specialties, refer to .
    member specialty : (AWS::Transcribe::Specialty | ::String), "Specialty", converter: AWS::Transcribe::Converters::Specialty, required: true

    # **Required.**
    # Specify whether your input media contains only one person
    # (`DICTATION`) or contains a conversation between two people
    # (`CONVERSATION`).
    #
    # For example, `DICTATION` could be used for a medical professional
    # wanting to transcribe voice memos; `CONVERSATION` could be used for
    # transcribing the doctor-patient dialogue during the patient's office
    # visit.
    member type_ : (AWS::Transcribe::Type | ::String), "Type", converter: AWS::Transcribe::Converters::Type, required: true

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new medical transcription job at the time you start this new job.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    define_shape_methods
  end

  class StartMedicalTranscriptionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the current medical transcription
    # job, including job status and, if applicable, failure reason.
    member medical_transcription_job : AWS::Transcribe::MedicalTranscriptionJob, "MedicalTranscriptionJob"

    define_shape_methods
  end

  class StartTranscriptionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique name, chosen by you, for your transcription job. The name
    # that you specify is also used as the default name of your
    # transcription output file. If you want to specify a different name for
    # your transcription output, use the `OutputKey` parameter.
    #
    # This name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account. If you try to create a new job
    # with the same name as an existing job, you get a `ConflictException`
    # error.
    member transcription_job_name : ::String, "TranscriptionJobName", required: true

    # The language code that represents the language spoken in the input
    # media file.
    #
    # If you're unsure of the language spoken in your media file, consider
    # using `IdentifyLanguage` or `IdentifyMultipleLanguages` to enable
    # automatic language identification.
    #
    # Note that you must include one of `LanguageCode`, `IdentifyLanguage`,
    # or `IdentifyMultipleLanguages` in your request. If you include more
    # than one of these parameters, your transcription job fails.
    #
    # For a list of supported languages and their associated language codes,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    #
    # **Note:**
    #
    # To transcribe speech in Modern Standard Arabic (`ar-SA`) in Amazon Web
    # Services GovCloud (US) (US-West, us-gov-west-1), Amazon Web Services
    # GovCloud (US) (US-East, us-gov-east-1), Canada (Calgary, ca-west-1)
    # and Africa (Cape Town, af-south-1), your media file must be encoded at
    # a sample rate of 16,000 Hz or higher.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The sample rate, in hertz, of the audio track in your input media
    # file.
    #
    # If you do not specify the media sample rate, Amazon Transcribe
    # determines it for you. If you specify the sample rate, it must match
    # the rate detected by Amazon Transcribe. If there's a mismatch between
    # the value that you specify and the value detected, your job fails. In
    # most cases, you can omit `MediaSampleRateHertz` and let Amazon
    # Transcribe determine the sample rate.
    member media_sample_rate_hertz : ::Int32, "MediaSampleRateHertz"

    # Specify the format of your input media file.
    member media_format : (AWS::Transcribe::MediaFormat | ::String), "MediaFormat", converter: AWS::Transcribe::Converters::MediaFormat

    # **Required.**
    # Describes the Amazon S3 location of the media file you want to use in
    # your request.
    member media : AWS::Transcribe::Media, "Media", required: true

    # The name of the Amazon S3 bucket where you want your transcription
    # output stored. Do not include the `S3://` prefix of the specified
    # bucket.
    #
    # If you want your output to go to a sub-folder of this bucket, specify
    # it using the `OutputKey` parameter; `OutputBucketName` only accepts
    # the name of a bucket.
    #
    # For example, if you want your output stored in
    # `S3://DOC-EXAMPLE-BUCKET`, set `OutputBucketName` to
    # `DOC-EXAMPLE-BUCKET`. However, if you want your output stored in
    # `S3://DOC-EXAMPLE-BUCKET/test-files/`, set `OutputBucketName` to
    # `DOC-EXAMPLE-BUCKET` and `OutputKey` to `test-files/`.
    #
    # Note that Amazon Transcribe must have permission to use the specified
    # location. You can change Amazon S3 permissions using the [Amazon Web
    # Services Management Console](https://console.aws.amazon.com/s3). See
    # also [Permissions Required for IAM User
    # Roles](https://docs.aws.amazon.com/transcribe/latest/dg/security_iam_id-based-policy-examples.html#auth-role-iam-user).
    #
    # If you do not specify `OutputBucketName`, your transcript is placed in
    # a service-managed Amazon S3 bucket and you are provided with a URI to
    # access your transcript.
    member output_bucket_name : ::String, "OutputBucketName"

    # Use in combination with `OutputBucketName` to specify the output
    # location of your transcript and, optionally, a unique name for your
    # output file. The default name for your transcription output is the
    # same as the name you specified for your transcription job
    # (`TranscriptionJobName`).
    #
    # Here are some examples of how you can use `OutputKey`:
    #
    # - If you specify 'DOC-EXAMPLE-BUCKET' as the `OutputBucketName` and
    #   'my-transcript.json' as the `OutputKey`, your transcription output
    #   path is `s3://DOC-EXAMPLE-BUCKET/my-transcript.json`.
    # - If you specify 'my-first-transcription' as the
    #   `TranscriptionJobName`, 'DOC-EXAMPLE-BUCKET' as the
    #   `OutputBucketName`, and 'my-transcript' as the `OutputKey`, your
    #   transcription output path is
    #   `s3://DOC-EXAMPLE-BUCKET/my-transcript/my-first-transcription.json`.
    # - If you specify 'DOC-EXAMPLE-BUCKET' as the `OutputBucketName` and
    #   'test-files/my-transcript.json' as the `OutputKey`, your
    #   transcription output path is
    #   `s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript.json`.
    # - If you specify 'my-first-transcription' as the
    #   `TranscriptionJobName`, 'DOC-EXAMPLE-BUCKET' as the
    #   `OutputBucketName`, and 'test-files/my-transcript' as the
    #   `OutputKey`, your transcription output path is
    #   `s3://DOC-EXAMPLE-BUCKET/test-files/my-transcript/my-first-transcription.json`.
    #
    # If you specify the name of an Amazon S3 bucket sub-folder that doesn't
    # exist, one is created for you.
    member output_key : ::String, "OutputKey"

    # The Amazon Resource Name (ARN) of a KMS key that you want to use to
    # encrypt your transcription output.
    #
    # KMS key ARNs have the format
    # `arn:partition:kms:region:account:key/key-id`. For example:
    # 	`arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    # For more information, see [KMS key
    # ARNs](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN).
    #
    # If you do not specify an encryption key, your output is encrypted with
    # the default Amazon S3 key (SSE-S3).
    #
    # Note that the role making the request and the role specified in the
    # 		`DataAccessRoleArn` request parameter (if present) must have
    # permission to use the specified 		KMS key.
    member output_encryption_kms_key_id : ::String, "OutputEncryptionKMSKeyId"

    # A map of plain text, non-secret key:value pairs, known as encryption
    # context pairs, that provide an added layer of security for your data.
    # For more information, see [KMS encryption
    # context](https://docs.aws.amazon.com/transcribe/latest/dg/key-management.html#kms-context)
    # and [Asymmetric keys in
    # KMS](https://docs.aws.amazon.com/transcribe/latest/dg/symmetric-asymmetric.html).
    member kms_encryption_context : ::Hash(::String, ::String), "KMSEncryptionContext"

    # Specify additional optional settings in your request, including
    # channel identification, alternative transcriptions, speaker
    # partitioning. You can use that to apply custom vocabularies and
    # vocabulary filters.
    #
    # If you want to include a custom vocabulary or a custom vocabulary
    # filter (or both) with your request but **do not** want to use
    # automatic language identification, use `Settings` with the
    # `VocabularyName` or `VocabularyFilterName` (or both) sub-parameter.
    #
    # If you're using automatic language identification with your request
    # and want to include a custom language model, a custom vocabulary, or a
    # custom vocabulary filter, use instead the parameter with the
    # `LanguageModelName`, `VocabularyName` or `VocabularyFilterName`
    # sub-parameters.
    member settings : AWS::Transcribe::Settings, "Settings"

    # Specify the custom language model you want to include with your
    # transcription job. If you include `ModelSettings` in your request, you
    # must include the `LanguageModelName` sub-parameter.
    #
    # For more information, see [Custom language
    # models](https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html).
    member model_settings : AWS::Transcribe::ModelSettings, "ModelSettings"

    # Makes it possible to control how your transcription job is processed.
    # Currently, the only `JobExecutionSettings` modification you can choose
    # is enabling job queueing using the `AllowDeferredExecution`
    # sub-parameter.
    #
    # If you include `JobExecutionSettings` in your request, you must also
    # include the sub-parameters: `AllowDeferredExecution` and
    # `DataAccessRoleArn`.
    member job_execution_settings : AWS::Transcribe::JobExecutionSettings, "JobExecutionSettings"

    # Makes it possible to redact specified personally identifiable
    # information (PII) in your transcript. If you use `ContentRedaction`,
    # you must also include the sub-parameters: `RedactionOutput` and
    # `RedactionType`. You can optionally include `PiiEntityTypes` to choose
    # which types of PII you want to redact. If you do not include
    # `PiiEntityTypes` in your request, all PII is redacted.
    member content_redaction : AWS::Transcribe::ContentRedaction, "ContentRedaction"

    # Enables automatic language identification in your transcription job
    # request. Use this parameter if your media file contains only one
    # language. If your media contains multiple languages, use
    # `IdentifyMultipleLanguages` instead.
    #
    # If you include `IdentifyLanguage`, you can optionally include a list
    # of language codes, using `LanguageOptions`, that you think may be
    # present in your media file. Including `LanguageOptions` restricts
    # `IdentifyLanguage` to only the language options that you specify,
    # which can improve transcription accuracy.
    #
    # If you want to apply a custom language model, a custom vocabulary, or
    # a custom vocabulary filter to your automatic language identification
    # request, include `LanguageIdSettings` with the relevant sub-parameters
    # (`VocabularyName`, `LanguageModelName`, and `VocabularyFilterName`).
    # If you include `LanguageIdSettings`, also include `LanguageOptions`.
    #
    # Note that you must include one of `LanguageCode`, `IdentifyLanguage`,
    # or `IdentifyMultipleLanguages` in your request. If you include more
    # than one of these parameters, your transcription job fails.
    member identify_language : ::Bool, "IdentifyLanguage"

    # Enables automatic multi-language identification in your transcription
    # job request. Use this parameter if your media file contains more than
    # one language. If your media contains only one language, use
    # `IdentifyLanguage` instead.
    #
    # If you include `IdentifyMultipleLanguages`, you can optionally include
    # a list of language codes, using `LanguageOptions`, that you think may
    # be present in your media file. Including `LanguageOptions` restricts
    # `IdentifyLanguage` to only the language options that you specify,
    # which can improve transcription accuracy.
    #
    # If you want to apply a custom vocabulary or a custom vocabulary filter
    # to your automatic language identification request, include
    # `LanguageIdSettings` with the relevant sub-parameters
    # (`VocabularyName` and `VocabularyFilterName`). If you include
    # `LanguageIdSettings`, also include `LanguageOptions`.
    #
    # Note that you must include one of `LanguageCode`, `IdentifyLanguage`,
    # or `IdentifyMultipleLanguages` in your request. If you include more
    # than one of these parameters, your transcription job fails.
    member identify_multiple_languages : ::Bool, "IdentifyMultipleLanguages"

    # You can specify two or more language codes that represent the
    # languages you think may be present in your media. Including more than
    # five is not recommended. If you're unsure what languages are present,
    # do not include this parameter.
    #
    # If you include `LanguageOptions` in your request, you must also
    # include `IdentifyLanguage`.
    #
    # For more information, refer to [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html).
    #
    # To transcribe speech in Modern Standard Arabic (`ar-SA`)in Amazon Web
    # Services GovCloud (US) (US-West, us-gov-west-1), Amazon Web Services
    # GovCloud (US) (US-East, us-gov-east-1), in Canada (Calgary) ca-west-1
    # and Africa (Cape Town) af-south-1, your media file must be encoded at
    # a sample rate of 16,000 Hz or higher.
    member language_options : ::Array((AWS::Transcribe::LanguageCode | ::String)), "LanguageOptions", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::LanguageCode)

    # Produces subtitle files for your input media. You can specify WebVTT
    # (*.vtt) and SubRip (*.srt) formats.
    member subtitles : AWS::Transcribe::Subtitles, "Subtitles"

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # a new transcription job at the time you start this new job.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # If using automatic language identification in your request and you
    # want to apply a custom language model, a custom vocabulary, or a
    # custom vocabulary filter, include `LanguageIdSettings` with the
    # relevant sub-parameters (`VocabularyName`, `LanguageModelName`, and
    # `VocabularyFilterName`). Note that multi-language identification
    # (`IdentifyMultipleLanguages`) doesn't support custom language models.
    #
    # `LanguageIdSettings` supports two to five language codes. Each
    # language code you include can have an associated custom language
    # model, custom vocabulary, and custom vocabulary filter. The language
    # codes that you specify must match the languages of the associated
    # custom language models, custom vocabularies, and custom vocabulary
    # filters.
    #
    # It's recommended that you include `LanguageOptions` when using
    # `LanguageIdSettings` to ensure that the correct language dialect is
    # identified. For example, if you specify a custom vocabulary that is in
    # `en-US` but Amazon Transcribe determines that the language spoken in
    # your media is `en-AU`, your custom vocabulary *is not* applied to your
    # transcription. If you include `LanguageOptions` and include `en-US` as
    # the only English language dialect, your custom vocabulary *is* applied
    # to your transcription.
    #
    # If you want to include a custom language model with your request but
    # **do not** want to use automatic language identification, use instead
    # the parameter with the `LanguageModelName` sub-parameter. If you want
    # to include a custom vocabulary or a custom vocabulary filter (or both)
    # with your request but **do not** want to use automatic language
    # identification, use instead the parameter with the `VocabularyName` or
    # `VocabularyFilterName` (or both) sub-parameter.
    member language_id_settings : ::Hash((AWS::Transcribe::LanguageCode | ::String), AWS::Transcribe::LanguageIdSettings), "LanguageIdSettings", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Transcribe::LanguageCode, AWS::JSON::IdentityConverter(AWS::Transcribe::LanguageIdSettings))

    # Enables toxic speech detection in your transcript. If you include
    # `ToxicityDetection` in your request, you must also include
    # `ToxicityCategories`.
    #
    # For information on the types of toxic speech Amazon Transcribe can
    # detect, see [Detecting toxic
    # speech](https://docs.aws.amazon.com/transcribe/latest/dg/toxic-language.html).
    member toxicity_detection : ::Array(AWS::Transcribe::ToxicityDetectionSettings), "ToxicityDetection"

    define_shape_methods
  end

  class StartTranscriptionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides detailed information about the current transcription job,
    # including job status and, if applicable, failure reason.
    member transcription_job : AWS::Transcribe::TranscriptionJob, "TranscriptionJob"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::SubtitleFormat, SubtitleFormat,
    {Vtt, "vtt", ""},
    {Srt, "srt", ""},
  )

  # Generate subtitles for your media file with your transcription request.
  #
  # You can choose a start index of 0 or 1, and you can specify either
  # WebVTT or SubRip (or both) as your output format.
  #
  # Note that your subtitle files are placed in the same location as your
  # transcription output.
  class Subtitles
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specify the output format for your subtitle file; if you select both
    # WebVTT (`vtt`) and SubRip (`srt`) formats, two output files are
    # generated.
    member formats : ::Array((AWS::Transcribe::SubtitleFormat | ::String)), "Formats", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::SubtitleFormat)

    # Specify the starting value that is assigned to the first subtitle
    # segment.
    #
    # The default start index for Amazon Transcribe is `0`, which differs
    # from the more widely used standard of `1`. If you're uncertain which
    # value to use, we recommend choosing `1`, as this may improve
    # compatibility with other services.
    member output_start_index : ::Int32, "OutputStartIndex"

    define_shape_methods
  end

  # Provides information about your subtitle file, including format, start
  # index, and Amazon S3 location.
  class SubtitlesOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides the format of your subtitle files. If your request included
    # both WebVTT (`vtt`) and SubRip (`srt`) formats, both formats are
    # shown.
    member formats : ::Array((AWS::Transcribe::SubtitleFormat | ::String)), "Formats", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::SubtitleFormat)

    # The Amazon S3 location of your transcript. You can use this URI to
    # access or download your subtitle file. Your subtitle file is stored in
    # the same location as your transcript. If you specified both WebVTT and
    # SubRip subtitle formats, two URIs are provided.
    #
    # If you included `OutputBucketName` in your transcription job request,
    # this is the URI of that bucket. If you also included `OutputKey` in
    # your request, your output is located in the path you specified in your
    # request.
    #
    # If you didn't include `OutputBucketName` in your transcription job
    # request, your subtitle file is stored in a service-managed bucket, and
    # `TranscriptFileUri` provides you with a temporary URI you can use for
    # secure access to your subtitle file.
    #
    # **Note:**
    #
    # Temporary URIs for service-managed Amazon S3 buckets are only valid
    # for 15 minutes. If you get an `AccesDenied` error, you can get a new
    # temporary URI by running a `GetTranscriptionJob` or
    # `ListTranscriptionJob` request.
    member subtitle_file_uris : ::Array(::String), "SubtitleFileUris"

    # Provides the start index value for your subtitle files. If you did not
    # specify a value in your request, the default value of `0` is used.
    member output_start_index : ::Int32, "OutputStartIndex"

    define_shape_methods
  end

  # Contains `GenerateAbstractiveSummary`, which is a required parameter if
  # you 	 want to enable Generative call summarization in your Call
  # Analytics request.
  class Summarization
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Enables Generative call summarization in your Call Analytics request
    #
    # Generative call summarization provides a summary of the transcript
    # including important 	 components discussed in the conversation.
    #
    # For more information, see [Enabling generative call
    # summarization](https://docs.aws.amazon.com/transcribe/latest/dg/tca-enable-summarization.html).
    member generate_abstractive_summary : ::Bool, "GenerateAbstractiveSummary", required: true

    define_shape_methods
  end

  # A word or punctuation mark in your transcript. Labels such as
  # `SpeakerLabel` and `ChannelLabel` are present only if you enabled the
  # related feature.
  class SyncItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The position of this item in the transcript, starting at 0.
    member id : ::Int32, "Id"

    # The word or punctuation mark. In `RedactedResults`, Amazon Transcribe
    # replaces redacted words with `[PII]`.
    member content : ::String, "Content"

    # The time, in seconds from the start of your audio, when this item
    # starts.
    member start_time : ::Float64, "StartTime", converter: AWS::JSON::Float64Converter

    # The time, in seconds from the start of your audio, when this item
    # ends.
    member end_time : ::Float64, "EndTime", converter: AWS::JSON::Float64Converter

    # The language of this item, as a locale (for example, `en-US`).
    member language_code : (AWS::Transcribe::SyncLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::SyncLanguageCode

    # The audio channel this item came from (`ch_0` or `ch_1`). Present if
    # you enabled `ChannelIdentification`.
    #
    # Item start and end times are measured from the start of the audio,
    # separately for each channel.
    member channel_label : ::String, "ChannelLabel"

    # The speaker of this item (for example, `spk_0`). Present if you
    # enabled `ShowSpeakerLabels`.
    member speaker_label : ::String, "SpeakerLabel"

    # Indicates whether this item matched a word in your custom vocabulary
    # filter. Present if you included `VocabularyFilterSettings`.
    member vocabulary_filter_match : ::Bool, "VocabularyFilterMatch"

    # The types of personally identifiable information (PII) that Amazon
    # Transcribe redacted from this item. Present only on redacted items in
    # `RedactedResults`.
    member redactions : ::Array(AWS::Transcribe::SyncRedaction), "Redactions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::SyncLanguage, SyncLanguage,
    {En, "en", ""},
    {Es, "es", ""},
    {Fr, "fr", ""},
    {It, "it", ""},
    {De, "de", ""},
    {Ja, "ja", ""},
    {Pt, "pt", ""},
    {Ko, "ko", ""},
    {ZhCn, "zh-CN", ""},
    {ZhTw, "zh-TW", ""},
    {ZhHk, "zh-HK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::SyncLanguageCode, SyncLanguageCode,
    {EnUs, "en-US", ""},
    {EnAb, "en-AB", ""},
    {EnAu, "en-AU", ""},
    {EnGb, "en-GB", ""},
    {EnIe, "en-IE", ""},
    {EnIn, "en-IN", ""},
    {EnWl, "en-WL", ""},
    {EnZa, "en-ZA", ""},
    {EnNz, "en-NZ", ""},
    {EsUs, "es-US", ""},
    {EsEs, "es-ES", ""},
    {EsMx, "es-MX", ""},
    {FrFr, "fr-FR", ""},
    {FrCa, "fr-CA", ""},
    {ItIt, "it-IT", ""},
    {DeDe, "de-DE", ""},
    {DeCh, "de-CH", ""},
    {JaJp, "ja-JP", ""},
    {PtBr, "pt-BR", ""},
    {PtPt, "pt-PT", ""},
    {ZhCn, "zh-CN", ""},
    {ZhTw, "zh-TW", ""},
    {ZhHk, "zh-HK", ""},
    {KoKr, "ko-KR", ""},
  )

  # A language identified in your audio, and how long it's spoken.
  class SyncLanguageCodeItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identified language, as a locale (for example, `en-US`).
    member language_code : (AWS::Transcribe::SyncLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::SyncLanguageCode

    # The total time, in seconds, the identified language is spoken in your
    # audio.
    member duration_in_seconds : ::Float32, "DurationInSeconds", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The audio to transcribe. Specify exactly one of `MediaBytes` or
  # `MediaFileUri`.
  #
  # Audio sent in the request (`MediaBytes`) can be up to 25 MB. Audio in
  # Amazon S3 (`MediaFileUri`) can be up to 500 MB.
  module SyncMedia
    module Readers
      define_variant_readers(
        {as_media_bytes, Variants::MediaBytes, ::Bytes},
        {as_media_file_uri, Variants::MediaFileUri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Your audio file, provided inline in the request. The maximum size is
      # 25 MB (26,214,400 bytes) of audio, measured before base64 encoding.
      #
      # If you use an Amazon Web Services SDK, the SDK base64-encodes the
      # bytes for you. If you call the API directly, base64-encode the bytes
      # yourself.
      class MediaBytes
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_media_bytes, ::Bytes)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("MediaBytes")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The Amazon S3 location of the media file you want to transcribe. For
      # example:
      #
      # - `s3://amzn-s3-demo-bucket/my-media-file.flac`
      # - `s3://amzn-s3-demo-bucket/media-files/my-media-file.flac`
      #
      # The maximum file size is 500 MB. You must have read permission for the
      # file.
      #
      # The Amazon S3 bucket that contains your input media must be located in
      # the same Amazon Web Services Region where you're making your
      # transcription request.
      class MediaFileUri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_media_file_uri, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("MediaFileUri")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::MediaBytes | Variants::MediaFileUri | Unknown

    define_variant_factories(
      {media_bytes, MediaBytes, ::Bytes},
      {media_file_uri, MediaFileUri, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "MediaBytes"   then Variants::MediaBytes.new(::AWS::Core::CBOR.read_value(decoder, ::Bytes))
                 when "MediaFileUri" then Variants::MediaFileUri.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                     (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SyncMedia", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SyncMedia", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The Amazon S3 location where your transcript is written.
  class SyncOutputConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 location where you want your transcript written. For
    # example:
    #
    # - `s3://amzn-s3-demo-bucket/my-transcript.json`
    # - `s3://amzn-s3-demo-bucket/transcripts/`
    #
    # If the location ends with an object key, Amazon Transcribe writes the
    # transcript to that key. If it is a bucket or ends with a forward slash
    # (`/`), it's treated as a prefix, and Amazon Transcribe writes the
    # transcript under it to a file named with the request ID of your call
    # and a `.json` extension.
    #
    # If you use `ContentRedaction`, Amazon Transcribe writes the redacted
    # transcript to the same location and adds `redacted-` before the file
    # name (for example, `redacted-my-transcript.json`). With
    # `redacted_and_unredacted`, Amazon Transcribe writes both files.
    #
    # If an object already exists at that key, Amazon Transcribe overwrites
    # it.
    #
    # In a response, this is the location where Amazon Transcribe wrote your
    # transcript. If you requested `redacted_and_unredacted` output, this is
    # the location of the unredacted transcript.
    member output_media_file_uri : ::String, "OutputMediaFileUri", required: true

    define_shape_methods
  end

  # A type of personally identifiable information (PII) redacted from an
  # item.
  class SyncRedaction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of PII that was redacted, for example `NAME` or `SSN`.
    member type_ : (AWS::Transcribe::PiiEntityType | ::String), "Type", converter: AWS::Transcribe::Converters::PiiEntityType

    define_shape_methods
  end

  # Adds metadata, in the form of a key:value pair, to the specified
  # resource.
  #
  # For example, you could add the tag `Department:Sales` to a resource to
  # indicate that it pertains to your organization's sales department. You
  # can also use tags for tag-based access control.
  #
  # To learn more about tagging, see [Tagging
  # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The first part of a key:value pair that forms a tag associated with a
    # given resource. For example, in the tag `Department:Sales`, the key is
    # 'Department'.
    member key : ::String, "Key", required: true

    # **Required.**
    # The second part of a key:value pair that forms a tag associated with a
    # given resource. For example, in the tag `Department:Sales`, the value
    # is 'Sales'.
    #
    # Note that you can set the value of a tag to an empty string, but you
    # can't set the value of a tag to null. Omitting the tag value is the
    # same as using an empty string.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource you want to tag. ARNs
    # have the format
    # `arn:partition:service:region:account-id:resource-type/resource-id`.
    #
    # For example,
    # `arn:aws:transcribe:us-west-2:111122223333:transcription-job/transcription-job-name`.
    #
    # Valid values for `resource-type` are: `transcription-job`,
    # `medical-transcription-job`, `vocabulary`, `medical-vocabulary`,
    # `vocabulary-filter`, and `language-model`.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Adds one or more custom tags, each in the form of a key:value pair, to
    # the specified resource.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    member tags : ::Array(AWS::Transcribe::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::ToxicityCategory, ToxicityCategory,
    {All, "ALL", ""},
  )

  # Contains `ToxicityCategories`, which is a required parameter if you want
  # to enable toxicity detection (`ToxicityDetection`) in your transcription
  # request.
  class ToxicityDetectionSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # If you include `ToxicityDetection` in your transcription request, you
    # must also include `ToxicityCategories`. The only accepted value for
    # this parameter is `ALL`.
    member toxicity_categories : ::Array((AWS::Transcribe::ToxicityCategory | ::String)), "ToxicityCategories", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::ToxicityCategory), required: true

    define_shape_methods
  end

  # Information about your audio.
  class TranscribeAudioMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language of your transcript, as a locale (for example, `en-US`).
    # Present if you used `LanguageDetectionMode`.
    member language_code : (AWS::Transcribe::SyncLanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::SyncLanguageCode

    # The language identified in your audio, and how long it's spoken.
    # Present if you used `LanguageDetectionMode`.
    member language_codes : ::Array(AWS::Transcribe::SyncLanguageCodeItem), "LanguageCodes"

    # The format of your audio, as detected by Amazon Transcribe.
    member media_format : (AWS::Transcribe::MediaFormat | ::String), "MediaFormat", converter: AWS::Transcribe::Converters::MediaFormat

    # The sample rate of your audio, in hertz, as detected by Amazon
    # Transcribe.
    member media_sample_rate_hertz : ::Int32, "MediaSampleRateHertz"

    # The number of speakers identified in your audio. Present if you
    # enabled `ShowSpeakerLabels`.
    member speakers_count : ::Int32, "SpeakersCount"

    # The number of audio channels in your media. Present if you enabled
    # `ChannelIdentification`.
    member number_of_channels : ::Int32, "NumberOfChannels"

    define_shape_methods
  end

  class TranscribeAudioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The audio to transcribe. Specify exactly one of `MediaBytes` or
    # `MediaFileUri`.
    #
    # Audio sent in the request (`MediaBytes`) can be up to 25 MB. Audio in
    # Amazon S3 (`MediaFileUri`) can be up to 500 MB.
    member media : AWS::Transcribe::SyncMedia::Type, "Media", converter: AWS::Transcribe::SyncMedia, required: true

    # The language spoken in your audio, as a base language code (for
    # example, `en` or `es`).
    #
    # Include either `Language` or `LanguageDetectionMode` in your request,
    # but not both.
    member language : (AWS::Transcribe::SyncLanguage | ::String), "Language", converter: AWS::Transcribe::Converters::SyncLanguage

    # Enables automatic language identification. Use `IDENTIFY_LANGUAGE` if
    # your audio contains a single language that you don't know in advance.
    #
    # You can optionally include `LanguageOptions` to limit identification
    # to languages you think may be present, which can improve accuracy.
    #
    # Amazon Transcribe returns the identified language, as a locale (for
    # example, `en-US`), in the response metadata.
    #
    # Include either `Language` or `LanguageDetectionMode` in your request,
    # but not both.
    member language_detection_mode : (AWS::Transcribe::LanguageDetectionMode | ::String), "LanguageDetectionMode", converter: AWS::Transcribe::Converters::LanguageDetectionMode

    # A list of two or more languages that you think may be present in your
    # audio, as base language codes (for example, `en` and `es`). Each
    # language can appear only once. A list with only one language returns a
    # `BadRequestException`.
    #
    # You can use `LanguageOptions` only with `LanguageDetectionMode`.
    member language_options : ::Array((AWS::Transcribe::SyncLanguage | ::String)), "LanguageOptions", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::SyncLanguage)

    # Enables channel identification in multi-channel audio. Each channel is
    # transcribed independently, and each item in the transcript is labeled
    # with its channel.
    #
    # Channel identification supports up to two channels.
    member channel_identification : ::Bool, "ChannelIdentification"

    # Enables speaker partitioning (diarization) in your transcript. Speaker
    # partitioning labels the speech from individual speakers in your media
    # file.
    #
    # If you set `ShowSpeakerLabels` to `true`, you must also include
    # `MaxSpeakerLabels`.
    #
    # For more information, see [Partitioning speakers
    # (diarization)](https://docs.aws.amazon.com/transcribe/latest/dg/diarization.html).
    member show_speaker_labels : ::Bool, "ShowSpeakerLabels"

    # Specify the maximum number of speakers you want to partition in your
    # media.
    #
    # Note that if your media contains more speakers than the specified
    # number, Amazon Transcribe treats multiple speakers as a single
    # speaker.
    #
    # You can set `MaxSpeakerLabels` only if `ShowSpeakerLabels` is `true`.
    member max_speaker_labels : ::Int32, "MaxSpeakerLabels"

    # Custom vocabularies to apply to your transcript, with one entry per
    # language. In each entry, you can reference a custom vocabulary you
    # created or provide phrases inline. All entries must use the same type,
    # either all by name or all inline.
    #
    # If you specify `Language`, include exactly one entry, and its
    # `Language` must match. If you use `LanguageDetectionMode`, you can
    # include one entry for each language in `LanguageOptions`.
    member vocabulary_settings : ::Array(AWS::Transcribe::VocabularySettingsEntry), "VocabularySettings"

    # Custom vocabulary filters to apply to your transcript, and how to
    # apply them.
    member vocabulary_filter_settings : AWS::Transcribe::VocabularyFilterSettings, "VocabularyFilterSettings"

    # Redacts personally identifiable information (PII) from your
    # transcript. Amazon Transcribe returns the redacted transcript in
    # `RedactedResults`.
    #
    # If you set `RedactionOutput` to `redacted_and_unredacted`, Amazon
    # Transcribe also returns the unredacted transcript in `Results`.
    #
    # In Sync, content redaction has these limits:
    #
    # - **Languages:** English (`en`), Spanish (`es`), French (`fr`),
    #   Italian (`it`), German (`de`), and Portuguese (`pt`).
    # - **Language identification:** If you use `LanguageDetectionMode`, you
    #   must also include `LanguageOptions`, and every language in it must
    #   be one of the languages above. A request that has no
    #   `LanguageOptions`, or that lists a language that isn't supported,
    #   returns a `BadRequestException`.
    # - **Regions:** Content redaction isn't available in the South America
    #   (São Paulo) Region (`sa-east-1`). It's available in the other
    #   Amazon Web Services Regions where Sync is available.
    member content_redaction : AWS::Transcribe::ContentRedaction, "ContentRedaction"

    # Writes the transcript to an Amazon S3 location instead of returning it
    # in the response. If you include `OutputConfiguration`, the response
    # contains only the output location.
    #
    # You must have write permission for the location you specify.
    member output_configuration : AWS::Transcribe::SyncOutputConfiguration, "OutputConfiguration"

    define_shape_methods
  end

  class TranscribeAudioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 location where your transcript was written. Present only
    # if you included `OutputConfiguration` in your request. In that case,
    # `TranscriptResponse` isn't returned.
    member output_configuration : AWS::Transcribe::SyncOutputConfiguration, "OutputConfiguration"

    # Your transcript and information about your audio. Present only if you
    # didn't include `OutputConfiguration` in your request.
    member transcript_response : AWS::Transcribe::TranscriptResponse, "TranscriptResponse"

    define_shape_methods
  end

  # A transcript of your audio.
  class TranscribeAudioResults
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The full text of your transcript.
    #
    # If you enabled `ChannelIdentification`, the text of channel `ch_0` is
    # followed by the text of channel `ch_1`.
    member transcript : ::String, "Transcript"

    # The words and punctuation in your transcript, with timing and any
    # labels you requested.
    member items : ::Array(AWS::Transcribe::SyncItem), "Items"

    define_shape_methods
  end

  # Provides you with the Amazon S3 URI you can use to access your
  # transcript.
  class Transcript
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 location of your transcript. You can use this URI to
    # access or download your transcript.
    #
    # If you included `OutputBucketName` in your transcription job request,
    # this is the URI of that bucket. If you also included `OutputKey` in
    # your request, your output is located in the path you specified in your
    # request.
    #
    # If you didn't include `OutputBucketName` in your transcription job
    # request, your transcript is stored in a service-managed bucket, and
    # `TranscriptFileUri` provides you with a temporary URI you can use for
    # secure access to your transcript.
    #
    # **Note:**
    #
    # Temporary URIs for service-managed Amazon S3 buckets are only valid
    # for 15 minutes. If you get an `AccesDenied` error, you can get a new
    # temporary URI by running a `GetTranscriptionJob` or
    # `ListTranscriptionJob` request.
    member transcript_file_uri : ::String, "TranscriptFileUri"

    # The Amazon S3 location of your redacted transcript. You can use this
    # URI to access or download your transcript.
    #
    # If you included `OutputBucketName` in your transcription job request,
    # this is the URI of that bucket. If you also included `OutputKey` in
    # your request, your output is located in the path you specified in your
    # request.
    #
    # If you didn't include `OutputBucketName` in your transcription job
    # request, your transcript is stored in a service-managed bucket, and
    # `RedactedTranscriptFileUri` provides you with a temporary URI you can
    # use for secure access to your transcript.
    #
    # **Note:**
    #
    # Temporary URIs for service-managed Amazon S3 buckets are only valid
    # for 15 minutes. If you get an `AccesDenied` error, you can get a new
    # temporary URI by running a `GetTranscriptionJob` or
    # `ListTranscriptionJob` request.
    member redacted_transcript_file_uri : ::String, "RedactedTranscriptFileUri"

    define_shape_methods
  end

  # Flag the presence or absence of specific words or phrases detected in
  # your Call Analytics transcription output.
  #
  # Rules using `TranscriptFilter` are designed to match:
  #
  # - Custom words or phrases spoken by the agent, the customer, or both
  # - Custom words or phrases **not** spoken by the agent, the customer, or
  #   either
  # - Custom words or phrases that occur at a specific time frame
  #
  # See [Rule criteria for post-call
  # categories](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html#tca-rules-batch)
  # and [Rule criteria for streaming
  # categories](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html#tca-rules-stream)
  # for usage examples.
  class TranscriptFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Flag the presence or absence of an exact match to the phrases that you
    # specify. For example, if you specify the phrase "speak to a manager"
    # as your `Targets` value, only that exact phrase is flagged.
    #
    # Note that semantic matching is not supported. For example, if your
    # customer says "speak to *the* manager", instead of "speak to *a*
    # manager", your content is not flagged.
    member transcript_filter_type : (AWS::Transcribe::TranscriptFilterType | ::String), "TranscriptFilterType", converter: AWS::Transcribe::Converters::TranscriptFilterType, required: true

    # **Required.**
    # Specify the phrases that you want to flag.
    member targets : ::Array(::String), "Targets", required: true

    # Makes it possible to specify a time range (in milliseconds) in your
    # audio, during which you want to search for the specified key words or
    # phrases. See for more detail.
    member absolute_time_range : AWS::Transcribe::AbsoluteTimeRange, "AbsoluteTimeRange"

    # Makes it possible to specify a time range (in percentage) in your
    # media file, during which you want to search for the specified key
    # words or phrases. See for more detail.
    member relative_time_range : AWS::Transcribe::RelativeTimeRange, "RelativeTimeRange"

    # Specify the participant that you want to flag. Omitting this parameter
    # is equivalent to specifying both participants.
    member participant_role : (AWS::Transcribe::ParticipantRole | ::String), "ParticipantRole", converter: AWS::Transcribe::Converters::ParticipantRole

    # Set to `TRUE` to flag the absence of the phrase that you specified in
    # your request. Set to `FALSE` to flag the presence of the phrase that
    # you specified in your request.
    member negate : ::Bool, "Negate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::TranscriptFilterType, TranscriptFilterType,
    {Exact, "EXACT", ""},
  )

  # Your transcript and information about your audio.
  class TranscriptResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about your audio, such as the detected language, format,
    # and sample rate.
    member metadata : AWS::Transcribe::TranscribeAudioMetadata, "Metadata"

    # Your unredacted transcript.
    #
    # If you set `RedactionOutput` to `redacted`, Amazon Transcribe doesn't
    # return this field. Use `RedactedResults` instead.
    member results : AWS::Transcribe::TranscribeAudioResults, "Results"

    # Your transcript with personally identifiable information (PII)
    # redacted. Present only if you included `ContentRedaction` in your
    # request.
    member redacted_results : AWS::Transcribe::TranscribeAudioResults, "RedactedResults"

    define_shape_methods
  end

  # Provides detailed information about a transcription job.
  #
  # To view the status of the specified transcription job, check the
  # `TranscriptionJobStatus` field. If the status is `COMPLETED`, the job is
  # finished and you can find the results at the location specified in
  # `TranscriptFileUri`. If the status is `FAILED`, `FailureReason` provides
  # details on why your transcription job failed.
  #
  # If you enabled content redaction, the redacted transcript can be found
  # at the location specified in `RedactedTranscriptFileUri`.
  class TranscriptionJob
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the transcription job. Job names are case sensitive and
    # must be unique within an Amazon Web Services account.
    member transcription_job_name : ::String, "TranscriptionJobName"

    # Provides the status of the specified transcription job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `TranscriptFileUri` (or
    # `RedactedTranscriptFileUri`, if you requested transcript redaction).
    # If the status is `FAILED`, `FailureReason` provides details on why
    # your transcription job failed.
    member transcription_job_status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "TranscriptionJobStatus", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # The language code used to create your transcription job. This
    # parameter is used with single-language identification. For
    # multi-language identification requests, refer to the plural version of
    # this parameter, `LanguageCodes`.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The sample rate, in hertz, of the audio track in your input media
    # file.
    member media_sample_rate_hertz : ::Int32, "MediaSampleRateHertz"

    # The format of the input media file.
    member media_format : (AWS::Transcribe::MediaFormat | ::String), "MediaFormat", converter: AWS::Transcribe::Converters::MediaFormat

    # Provides the Amazon S3 location of the media file you used in your
    # request.
    member media : AWS::Transcribe::Media, "Media"

    # Provides you with the Amazon S3 URI you can use to access your
    # transcript.
    member transcript : AWS::Transcribe::Transcript, "Transcript"

    # The date and time the specified transcription job began processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified transcription job request was made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified transcription job finished processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:33:13.922000-07:00` represents a transcription
    # job that started processing at 12:33 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # If `TranscriptionJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the transcription job request failed.
    #
    # The `FailureReason` field contains one of the following values:
    #
    # - `Unsupported media format`. The media format specified in
    #   `MediaFormat` isn't valid. Refer to refer to the `MediaFormat`
    #   parameter for a list of supported formats.
    # - `The media format provided does not match the detected media
    #   format`. The media format specified in `MediaFormat` doesn't match
    #   the format of the input file. Check the media format of your media
    #   file and correct the specified value.
    # - `Invalid sample rate for audio file`. The sample rate specified in
    #   `MediaSampleRateHertz` isn't valid. The sample rate must be between
    #   8,000 and 48,000 hertz.
    # - `The sample rate provided does not match the detected sample rate`.
    #   The sample rate specified in `MediaSampleRateHertz` doesn't match
    #   the sample rate detected in your input media file. Check the sample
    #   rate of your media file and correct the specified value.
    # - `Invalid file size: file size too large`. The size of your media
    #   file is larger than what Amazon Transcribe can process. For more
    #   information, refer to [Service
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe).
    # - `Invalid number of channels: number of channels too large`. Your
    #   audio contains more channels than Amazon Transcribe is able to
    #   process. For more information, refer to [Service
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html#limits-amazon-transcribe).
    member failure_reason : ::String, "FailureReason"

    # Provides information on any additional settings that were included in
    # your request. Additional settings include channel identification,
    # alternative transcriptions, speaker partitioning, custom vocabularies,
    # and custom vocabulary filters.
    member settings : AWS::Transcribe::Settings, "Settings"

    # Provides information on the custom language model you included in your
    # request.
    member model_settings : AWS::Transcribe::ModelSettings, "ModelSettings"

    # Provides information about how your transcription job was processed.
    # This parameter shows if your request was queued and what data access
    # role was used.
    member job_execution_settings : AWS::Transcribe::JobExecutionSettings, "JobExecutionSettings"

    # Indicates whether redaction was enabled in your transcript.
    member content_redaction : AWS::Transcribe::ContentRedaction, "ContentRedaction"

    # Indicates whether automatic language identification was enabled
    # (`TRUE`) for the specified transcription job.
    member identify_language : ::Bool, "IdentifyLanguage"

    # Indicates whether automatic multi-language identification was enabled
    # (`TRUE`) for the specified transcription job.
    member identify_multiple_languages : ::Bool, "IdentifyMultipleLanguages"

    # Provides the language codes you specified in your request.
    member language_options : ::Array((AWS::Transcribe::LanguageCode | ::String)), "LanguageOptions", converter: ::JSON::ArrayConverter(AWS::Transcribe::Converters::LanguageCode)

    # The confidence score associated with the language identified in your
    # media file.
    #
    # Confidence scores are values between 0 and 1; a larger value indicates
    # a higher probability that the identified language correctly matches
    # the language spoken in your media.
    member identified_language_score : ::Float32, "IdentifiedLanguageScore", converter: AWS::JSON::Float32Converter

    # The language codes used to create your transcription job. This
    # parameter is used with multi-language identification. For
    # single-language identification requests, refer to the singular version
    # of this parameter, `LanguageCode`.
    member language_codes : ::Array(AWS::Transcribe::LanguageCodeItem), "LanguageCodes"

    # The tags, each in the form of a key:value pair, assigned to the
    # specified transcription job.
    member tags : ::Array(AWS::Transcribe::Tag), "Tags"

    # Indicates whether subtitles were generated with your transcription.
    member subtitles : AWS::Transcribe::SubtitlesOutput, "Subtitles"

    # Provides the name and language of all custom language models, custom
    # vocabularies, and custom vocabulary filters that you included in your
    # request.
    member language_id_settings : ::Hash((AWS::Transcribe::LanguageCode | ::String), AWS::Transcribe::LanguageIdSettings), "LanguageIdSettings", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Transcribe::LanguageCode, AWS::JSON::IdentityConverter(AWS::Transcribe::LanguageIdSettings))

    # Provides information about the toxicity detection settings applied to
    # your transcription.
    member toxicity_detection : ::Array(AWS::Transcribe::ToxicityDetectionSettings), "ToxicityDetection"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::TranscriptionJobStatus, TranscriptionJobStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Provides detailed information about a specific transcription job.
  class TranscriptionJobSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the transcription job. Job names are case sensitive and
    # must be unique within an Amazon Web Services account.
    member transcription_job_name : ::String, "TranscriptionJobName"

    # The date and time the specified transcription job request was made.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time your transcription job began processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.789000-07:00` represents a transcription
    # job that started processing at 12:32 PM UTC-7 on May 4, 2022.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the specified transcription job finished processing.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:33:13.922000-07:00` represents a transcription
    # job that started processing at 12:33 PM UTC-7 on May 4, 2022.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # The language code used to create your transcription.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # Provides the status of your transcription job.
    #
    # If the status is `COMPLETED`, the job is finished and you can find the
    # results at the location specified in `TranscriptFileUri` (or
    # `RedactedTranscriptFileUri`, if you requested transcript redaction).
    # If the status is `FAILED`, `FailureReason` provides details on why
    # your transcription job failed.
    member transcription_job_status : (AWS::Transcribe::TranscriptionJobStatus | ::String), "TranscriptionJobStatus", converter: AWS::Transcribe::Converters::TranscriptionJobStatus

    # If `TranscriptionJobStatus` is `FAILED`, `FailureReason` contains
    # information about why the transcription job failed. See also: [Common
    # Errors](https://docs.aws.amazon.com/transcribe/latest/APIReference/CommonErrors.html).
    member failure_reason : ::String, "FailureReason"

    # Indicates where the specified transcription output is stored.
    #
    # If the value is `CUSTOMER_BUCKET`, the location is the Amazon S3
    # bucket you specified using the `OutputBucketName` parameter in your
    # request. If you also included `OutputKey` in your request, your output
    # is located in the path you specified in your request.
    #
    # If the value is `SERVICE_BUCKET`, the location is a service-managed
    # Amazon S3 bucket. To access a transcript stored in a service-managed
    # bucket, use the URI shown in the `TranscriptFileUri` or
    # `RedactedTranscriptFileUri` field.
    member output_location_type : (AWS::Transcribe::OutputLocationType | ::String), "OutputLocationType", converter: AWS::Transcribe::Converters::OutputLocationType

    # The content redaction settings of the transcription job.
    member content_redaction : AWS::Transcribe::ContentRedaction, "ContentRedaction"

    member model_settings : AWS::Transcribe::ModelSettings, "ModelSettings"

    # Indicates whether automatic language identification was enabled
    # (`TRUE`) for the specified transcription job.
    member identify_language : ::Bool, "IdentifyLanguage"

    # Indicates whether automatic multi-language identification was enabled
    # (`TRUE`) for the specified transcription job.
    member identify_multiple_languages : ::Bool, "IdentifyMultipleLanguages"

    # The confidence score associated with the language identified in your
    # media file.
    #
    # Confidence scores are values between 0 and 1; a larger value indicates
    # a higher probability that the identified language correctly matches
    # the language spoken in your media.
    member identified_language_score : ::Float32, "IdentifiedLanguageScore", converter: AWS::JSON::Float32Converter

    # The language codes used to create your transcription job. This
    # parameter is used with multi-language identification. For
    # single-language identification, the singular version of this
    # parameter, `LanguageCode`, is present.
    member language_codes : ::Array(AWS::Transcribe::LanguageCodeItem), "LanguageCodes"

    # Indicates whether toxicity detection was enabled for the specified
    # transcription job.
    member toxicity_detection : ::Array(AWS::Transcribe::ToxicityDetectionSettings), "ToxicityDetection"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::Type, Type,
    {Conversation, "CONVERSATION", ""},
    {Dictation, "DICTATION", ""},
  )

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Transcribe resource you
    # want to remove tags from. ARNs have the format
    # `arn:partition:service:region:account-id:resource-type/resource-id`.
    #
    # For example,
    # `arn:aws:transcribe:us-west-2:111122223333:transcription-job/transcription-job-name`.
    #
    # Valid values for `resource-type` are: `transcription-job`,
    # `medical-transcription-job`, `vocabulary`, `medical-vocabulary`,
    # `vocabulary-filter`, and `language-model`.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Removes the specified tag keys from the specified Amazon Transcribe
    # resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateCallAnalyticsCategoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the Call Analytics category you want to update. Category
    # names are case sensitive.
    member category_name : ::String, "CategoryName", required: true

    # **Required.**
    # The rules used for the updated Call Analytics category. The rules you
    # provide in this field replace the ones that are currently being used
    # in the specified category.
    member rules : ::Array(AWS::Transcribe::Rule::Type), "Rules", converter: AWS::Transcribe::Rule::JSONArrayConverter, required: true

    # Choose whether you want to update a real-time or a post-call category.
    # The input type you specify must match the input type specified when
    # the category was created. For example, if you created a category with
    # the `POST_CALL` input type, you must use `POST_CALL` as the input type
    # when updating this category.
    member input_type : (AWS::Transcribe::InputType | ::String), "InputType", converter: AWS::Transcribe::Converters::InputType

    define_shape_methods
  end

  class UpdateCallAnalyticsCategoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides you with the properties of the Call Analytics category you
    # specified in your `UpdateCallAnalyticsCategory` request.
    member category_properties : AWS::Transcribe::CategoryProperties, "CategoryProperties"

    define_shape_methods
  end

  class UpdateLanguageModelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom language model you want to update. Model names
    # are case sensitive.
    member model_name : ::String, "ModelName", required: true

    # The Amazon Resource Name (ARN) of an IAM role. If you include
    # `EncryptionConfiguration` in your request, this role must have
    # permissions to access the specified KMS key. If the role that you
    # specify doesn't have the appropriate permissions, your request fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Specifies the new encryption configuration for your custom language
    # model. The model artifacts are re-encrypted in place using the
    # specified KMS key or with an Amazon Web Services owned key if a key is
    # not supplied.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateLanguageModelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom language model that was updated.
    member model_name : ::String, "ModelName"

    # The status of the specified custom language model.
    member model_status : (AWS::Transcribe::ModelStatus | ::String), "ModelStatus", converter: AWS::Transcribe::Converters::ModelStatus

    # The date and time the specified custom language model was last
    # modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateMedicalVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom medical vocabulary you want to update. Custom
    # medical vocabulary names are case sensitive.
    member vocabulary_name : ::String, "VocabularyName", required: true

    # **Required.**
    # The language code that represents the language of the entries in the
    # custom vocabulary you want to update. US English (`en-US`) is the only
    # language supported with Amazon Transcribe Medical.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode, required: true

    # **Required.**
    # The Amazon S3 location of the text file that contains your custom
    # medical vocabulary. The URI must be located in the same Amazon Web
    # Services Region as the resource you're calling.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt`
    member vocabulary_file_uri : ::String, "VocabularyFileUri", required: true

    define_shape_methods
  end

  class UpdateMedicalVocabularyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the updated custom medical vocabulary.
    member vocabulary_name : ::String, "VocabularyName"

    # The language code you selected for your custom medical vocabulary. US
    # English (`en-US`) is the only language supported with Amazon
    # Transcribe Medical.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The date and time the specified custom medical vocabulary was last
    # updated.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The processing state of your custom medical vocabulary. If the state
    # is `READY`, you can use the custom vocabulary in a
    # `StartMedicalTranscriptionJob` request.
    member vocabulary_state : (AWS::Transcribe::VocabularyState | ::String), "VocabularyState", converter: AWS::Transcribe::Converters::VocabularyState

    define_shape_methods
  end

  class UpdateVocabularyFilterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom vocabulary filter you want to update. Custom
    # vocabulary filter names are case sensitive.
    member vocabulary_filter_name : ::String, "VocabularyFilterName", required: true

    # Use this parameter if you want to update your custom vocabulary filter
    # by including all desired terms, as comma-separated values, within your
    # request. The other option for updating your vocabulary filter is to
    # save your entries in a text file and upload them to an Amazon S3
    # bucket, then specify the location of your file using the
    # `VocabularyFilterFileUri` parameter.
    #
    # Note that if you include `Words` in your request, you cannot use
    # `VocabularyFilterFileUri`; you must choose one or the other.
    #
    # Each language has a character set that contains all allowed characters
    # for that specific language. If you use unsupported characters, your
    # custom vocabulary filter request fails. Refer to [Character Sets for
    # Custom
    # Vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html)
    # to get the character set for your language.
    member words : ::Array(::String), "Words"

    # The Amazon S3 location of the text file that contains your custom
    # vocabulary filter terms. The URI must be located in the same Amazon
    # Web Services Region as the resource you're calling.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-vocab-filter-file.txt`
    #
    # Note that if you include `VocabularyFilterFileUri` in your request,
    # you cannot use `Words`; you must choose one or the other.
    member vocabulary_filter_file_uri : ::String, "VocabularyFilterFileUri"

    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files (in this
    # case, your custom vocabulary filter). If you include
    # `EncryptionConfiguration` in your request, this role must also have
    # permissions to access the specified KMS key. If the role that you
    # specify doesn’t have the appropriate permissions, your request
    # fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Specifies the encryption configuration for your custom vocabulary
    # filter. Your vocabulary filter artifacts are encrypted with the
    # specified KMS key or with an Amazon Web Services owned key if a key is
    # not supplied.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateVocabularyFilterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the updated custom vocabulary filter.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The language code you selected for your custom vocabulary filter.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The date and time the specified custom vocabulary filter was last
    # updated.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateVocabularyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom vocabulary you want to update. Custom
    # vocabulary names are case sensitive.
    member vocabulary_name : ::String, "VocabularyName", required: true

    # **Required.**
    # The language code that represents the language of the entries in the
    # custom vocabulary you want to update. Each custom vocabulary must
    # contain terms in only one language.
    #
    # A custom vocabulary can only be used to transcribe files in the same
    # language as the custom vocabulary. For example, if you create a custom
    # vocabulary using US English (`en-US`), you can only apply this custom
    # vocabulary to files that contain English audio.
    #
    # For a list of supported languages and their associated language codes,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode, required: true

    # Use this parameter if you want to update your custom vocabulary by
    # including all desired terms, as comma-separated values, within your
    # request. The other option for updating your custom vocabulary is to
    # save your entries in a text file and upload them to an Amazon S3
    # bucket, then specify the location of your file using the
    # `VocabularyFileUri` parameter.
    #
    # Note that if you include `Phrases` in your request, you cannot use
    # `VocabularyFileUri`; you must choose one or the other.
    #
    # Each language has a character set that contains all allowed characters
    # for that specific language. If you use unsupported characters, your
    # custom vocabulary filter request fails. Refer to [Character Sets for
    # Custom
    # Vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html)
    # to get the character set for your language.
    member phrases : ::Array(::String), "Phrases"

    # The Amazon S3 location of the text file that contains your custom
    # vocabulary. The URI must be located in the same Amazon Web Services
    # Region as the resource you're calling.
    #
    # Here's an example URI path:
    # `s3://DOC-EXAMPLE-BUCKET/my-vocab-file.txt`
    #
    # Note that if you include `VocabularyFileUri` in your request, you
    # cannot use the `Phrases` flag; you must choose one or the other.
    member vocabulary_file_uri : ::String, "VocabularyFileUri"

    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the Amazon S3 bucket that contains your input files (in this
    # case, your custom vocabulary). If you include
    # `EncryptionConfiguration` in your request, this role must also have
    # permissions to access the specified KMS key. If the role that you
    # specify doesn’t have the appropriate permissions, your request
    # fails.
    #
    # IAM role ARNs have the format
    # `arn:partition:iam::account:role/role-name-with-path`. For example:
    # `arn:aws:iam::111122223333:role/Admin`.
    #
    # For more information, see [IAM
    # ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Specifies the encryption configuration for your custom vocabulary.
    # Your vocabulary artifacts are encrypted with the specified KMS key or
    # with an Amazon Web Services owned key if a key is not supplied.
    member encryption_configuration : AWS::Transcribe::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateVocabularyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the updated custom vocabulary.
    member vocabulary_name : ::String, "VocabularyName"

    # The language code you selected for your custom vocabulary.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The date and time the specified custom vocabulary was last updated.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The processing state of your custom vocabulary. If the state is
    # `READY`, you can use the custom vocabulary in a
    # `StartTranscriptionJob` request.
    member vocabulary_state : (AWS::Transcribe::VocabularyState | ::String), "VocabularyState", converter: AWS::Transcribe::Converters::VocabularyState

    define_shape_methods
  end

  # A custom vocabulary filter for one language. Specify exactly one of
  # `VocabularyFilterName` or `Words`.
  class VocabularyFilterEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The language this custom vocabulary filter applies to, as a base
    # language code (for example, `en`). Each language can appear in only
    # one entry.
    member language : (AWS::Transcribe::SyncLanguage | ::String), "Language", converter: AWS::Transcribe::Converters::SyncLanguage, required: true

    # The name of a custom vocabulary filter you created. The filter's
    # language must match this entry's `Language`.
    #
    # Vocabulary filter names are case sensitive.
    #
    # Include either `VocabularyFilterName` or `Words` in each entry, but
    # not both.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The words to filter, provided inline. You don't need to create the
    # vocabulary filter first.
    #
    # Include either `Words` or `VocabularyFilterName` in each entry, but
    # not both.
    member words : ::Array(::String), "Words"

    define_shape_methods
  end

  # Provides information about a custom vocabulary filter, including the
  # language of the filter, when it was last modified, and its name.
  class VocabularyFilterInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique name, chosen by you, for your custom vocabulary filter. This
    # name is case sensitive, cannot contain spaces, and must be unique
    # within an Amazon Web Services account.
    member vocabulary_filter_name : ::String, "VocabularyFilterName"

    # The language code that represents the language of the entries in your
    # vocabulary filter. Each custom vocabulary filter must contain terms in
    # only one language.
    #
    # A custom vocabulary filter can only be used to transcribe files in the
    # same language as the filter. For example, if you create a custom
    # vocabulary filter using US English (`en-US`), you can only apply this
    # filter to files that contain English audio.
    #
    # For a list of supported languages and their associated language codes,
    # refer to the [Supported
    # languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    # table.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The date and time the specified custom vocabulary filter was last
    # modified.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::VocabularyFilterMethod, VocabularyFilterMethod,
    {Remove, "remove", ""},
    {Mask, "mask", ""},
    {Tag, "tag", ""},
  )

  # Custom vocabulary filters to apply to your transcript, and how to apply
  # them.
  class VocabularyFilterSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specify how you want your custom vocabulary filter applied to your
    # transcript.
    #
    # To replace words with `***`, choose `mask`.
    #
    # To delete words, choose `remove`.
    #
    # To flag words without changing them, choose `tag`.
    member vocabulary_filter_method : (AWS::Transcribe::VocabularyFilterMethod | ::String), "VocabularyFilterMethod", converter: AWS::Transcribe::Converters::VocabularyFilterMethod, required: true

    # **Required.**
    # Custom vocabulary filters, with one entry per language. In each entry,
    # you can reference a custom vocabulary filter you created or provide
    # words inline. All entries must use the same type, either all by name
    # or all inline.
    #
    # If you specify `Language`, include exactly one entry, and its
    # `Language` must match. If you use `LanguageDetectionMode`, you can
    # include one entry for each language in `LanguageOptions`.
    member filters : ::Array(AWS::Transcribe::VocabularyFilterEntry), "Filters", required: true

    define_shape_methods
  end

  # Provides information about a custom vocabulary, including the language
  # of the custom vocabulary, when it was last modified, its name, and the
  # processing state.
  class VocabularyInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique name, chosen by you, for your custom vocabulary. This name is
    # case sensitive, cannot contain spaces, and must be unique within an
    # Amazon Web Services account.
    member vocabulary_name : ::String, "VocabularyName"

    # The language code used to create your custom vocabulary. Each custom
    # vocabulary must contain terms in only one language.
    #
    # A custom vocabulary can only be used to transcribe files in the same
    # language as the custom vocabulary. For example, if you create a custom
    # vocabulary using US English (`en-US`), you can only apply this custom
    # vocabulary to files that contain English audio.
    member language_code : (AWS::Transcribe::LanguageCode | ::String), "LanguageCode", converter: AWS::Transcribe::Converters::LanguageCode

    # The date and time the specified custom vocabulary was last modified.
    #
    # Timestamps are in the format `YYYY-MM-DD'T'HH:MM:SS.SSSSSS-UTC`. For
    # example, `2022-05-04T12:32:58.761000-07:00` represents 12:32 PM UTC-7
    # on May 4, 2022.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The processing state of your custom vocabulary. If the state is
    # `READY`, you can use the custom vocabulary in a
    # `StartTranscriptionJob` request.
    member vocabulary_state : (AWS::Transcribe::VocabularyState | ::String), "VocabularyState", converter: AWS::Transcribe::Converters::VocabularyState

    define_shape_methods
  end

  # A phrase in an inline custom vocabulary.
  class VocabularyPhrase
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The phrase to recognize in your audio.
    member text : ::String, "Text", required: true

    # How the phrase is written in your transcript. If you don't include
    # `DisplayAs`, the phrase is written as it appears in `Text`.
    member display_as : ::String, "DisplayAs"

    define_shape_methods
  end

  # A custom vocabulary for one language. Specify exactly one of
  # `VocabularyName` or `Phrases`.
  class VocabularySettingsEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The language this custom vocabulary applies to, as a base language
    # code (for example, `en`). Each language can appear in only one entry.
    member language : (AWS::Transcribe::SyncLanguage | ::String), "Language", converter: AWS::Transcribe::Converters::SyncLanguage, required: true

    # The name of a custom vocabulary you created. The vocabulary must be in
    # the `READY` state, and its language must match this entry's
    # `Language`.
    #
    # Vocabulary names are case sensitive.
    #
    # Include either `VocabularyName` or `Phrases` in each entry, but not
    # both.
    member vocabulary_name : ::String, "VocabularyName"

    # Up to 100 phrases to use as a custom vocabulary, provided inline. You
    # don't need to create the vocabulary first.
    #
    # Include either `Phrases` or `VocabularyName` in each entry, but not
    # both.
    member phrases : ::Array(AWS::Transcribe::VocabularyPhrase), "Phrases"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Transcribe::VocabularyState, VocabularyState,
    {Pending, "PENDING", ""},
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
  )
end
