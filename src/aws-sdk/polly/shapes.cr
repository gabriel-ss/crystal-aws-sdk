require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Polly
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this action. For a
  # custom voice that uses a customer managed key, Amazon Polly also returns
  # this exception if you don't have the required Amazon Web Services KMS
  # permissions on the key.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Contains a chunk of synthesized audio data.
  class AudioEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A chunk of synthesized audio data encoded in the format specified by
    # the `OutputFormat` parameter.
    member audio_chunk : ::Bytes, "AudioChunk", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::AudioFormat, AudioFormat,
    {Wav, "wav", ""},
    {Flac, "flac", ""},
    {OggVorbis, "ogg_vorbis", ""},
    {Mp3, "mp3", ""},
  )

  # Indicates the end of the input stream. After sending this event, the
  # input stream will be closed and all audio will be returned.
  class CloseStreamEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that the request conflicts with.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that the request conflicts with.
    member resource_type : (AWS::Polly::ResourceType | ::String), "resourceType", converter: AWS::Polly::Converters::ResourceType

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. For a
  # custom voice, the voice isn't in the status that the operation requires.
  # Check the status with `GetVoice`, and then try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateVoiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the voice. Use the name to identify the voice in your
    # application. The name can contain letters, digits, hyphens, and
    # underscores, and can be up to 64 characters long. The name doesn't
    # have to be unique. The name isn't the voice ID, which Amazon Polly
    # assigns.
    member name : ::String, "Name", required: true

    # **Required.**
    # The language of the recordings, for example, `en-US`. Amazon Polly
    # doesn't detect the language from the recordings.
    member language_code : (AWS::Polly::CustomVoiceLanguageCode | ::String), "LanguageCode", converter: AWS::Polly::Converters::CustomVoiceLanguageCode, required: true

    # **Required.**
    # Confirms the following two statements:
    #
    # - "I confirm that I have obtained all necessary consents required
    #   under any applicable laws and regulations, including biometric
    #   privacy laws, from the owner of this voice to clone these voice
    #   samples."
    # - "I confirm that I will not use the generated content for any
    #   illegal, fraudulent, or harmful purpose and reaffirm my obligation
    #   to abide by the AWS Service Terms, Biometric Notice and Consent
    #   Terms, AWS Responsible AI Policy, and AWS Acceptable Use Policy."
    #
    # You can read the [AWS Service
    # Terms](https://aws.amazon.com/service-terms/), the [Biometric Notice
    # and Consent
    # Terms](https://aws.amazon.com/legal/biometric-notice-and-consent-terms/),
    # the [AWS Responsible AI
    # Policy](https://aws.amazon.com/ai/responsible-ai/policy/), and the
    # [AWS Acceptable Use Policy](https://aws.amazon.com/aup/) on the Amazon
    # Web Services website.
    #
    # You must set this parameter to `true` to create a voice. Otherwise,
    # the request fails with `ValidationException`.
    member terms_accepted : ::Bool, "TermsAccepted", required: true

    # **Required.**
    # The recordings that Amazon Polly uses to create the voice.
    member voice_creation_data : AWS::Polly::VoiceCreationData, "VoiceCreationData", required: true

    # The customer managed key that you want Amazon Polly to encrypt the
    # voice with. If you omit this parameter, Amazon Polly encrypts the
    # voice with an Amazon Web Services owned key.
    member customer_managed_encryption : AWS::Polly::CustomerManagedEncryption, "CustomerManagedEncryption"

    # The tags that you apply to the voice to help you categorize and
    # organize it. Each tag consists of a key and an optional value, both of
    # which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, the
    # Amazon Web Services SDKs generate one for you. If you retry a request
    # that succeeded with the same client token and the same parameters,
    # Amazon Polly returns the voice that the first request created and
    # doesn't create a second voice.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", terms_accepted="
      @terms_accepted.inspect(io)
      io << ", voice_creation_data="
      io << "[REDACTED]"
      io << ", customer_managed_encryption="
      @customer_managed_encryption.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateVoiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new voice, in `pending` status.
    member voice : AWS::Polly::Voice, "Voice"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::CustomVoiceLanguageCode, CustomVoiceLanguageCode,
    {DeDe, "de-DE", ""},
    {EnUs, "en-US", ""},
    {EsUs, "es-US", ""},
    {FrFr, "fr-FR", ""},
    {HiIn, "hi-IN", ""},
    {ItIt, "it-IT", ""},
    {PtBr, "pt-BR", ""},
  )

  # The customer managed key that encrypts your custom voice. If you don't
  # specify a key, Amazon Polly encrypts the voice with an Amazon Web
  # Services owned key.
  class CustomerManagedEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the key. The key must be a symmetric
    # encryption key in the same Amazon Web Services Region as the voice. To
    # create the voice, you need `kms:DescribeKey`, `kms:GenerateDataKey`,
    # and `kms:Decrypt` permissions on the key. To synthesize speech with
    # the voice, you need `kms:Decrypt` permission on the key.
    member kms_key_arn : ::String, "KmsKeyArn", required: true

    # The key-value pairs that Amazon Polly includes as the encryption
    # context when it encrypts or decrypts the voice with the key. You can
    # use these pairs in key policy conditions. Don't use keys that start
    # with `aws:`, which are reserved.
    member encryption_context : ::Hash(::String, ::String), "EncryptionContext"

    define_shape_methods
  end

  class DeleteLexiconRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the lexicon to delete. Must be an existing lexicon in the
    # region.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteLexiconResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVoiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the custom voice to delete, for example, `vc-9a8fa85dd3`.
    # You can't specify the ARN of the voice.
    member voice_id : ::String, "VoiceId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceId"}

    define_shape_methods
  end

  class DeleteVoiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeVoicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the engine (`standard`, `neural`, `long-form` or
    # `generative`) used by Amazon Polly when processing input text for
    # speech synthesis.
    member engine : (AWS::Polly::Engine | ::String), "Engine", converter: AWS::Polly::Converters::Engine, ignore_serialize: true, http: {location: :query, wire: "Engine"}

    # The language identification tag (ISO 639 code for the language
    # name-ISO 3166 country code) for filtering the list of voices returned.
    # If you don't specify this optional parameter, all available voices are
    # returned.
    member language_code : (AWS::Polly::LanguageCode | ::String), "LanguageCode", converter: AWS::Polly::Converters::LanguageCode, ignore_serialize: true, http: {location: :query, wire: "LanguageCode"}

    # Boolean value indicating whether to return any bilingual voices that
    # use the specified language as an additional language. For instance, if
    # you request all languages that use US English (es-US), and there is an
    # Italian voice that speaks both Italian (it-IT) and US English, that
    # voice will be included if you specify `yes` but not if you specify
    # `no`.
    member include_additional_language_codes : ::Bool, "IncludeAdditionalLanguageCodes", ignore_serialize: true, http: {location: :query, wire: "IncludeAdditionalLanguageCodes"}

    # An opaque pagination token returned from the previous `DescribeVoices`
    # operation. If present, this indicates where to continue the listing.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class DescribeVoicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of voices with their properties.
    member voices : ::Array(AWS::Polly::Voice), "Voices"

    # The pagination token to use in the next request to continue the
    # listing of voices. `NextToken` is returned only if the response is
    # truncated.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voices="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::Engine, Engine,
    {Standard, "standard", ""},
    {Neural, "neural", ""},
    {LongForm, "long-form", ""},
    {Generative, "generative", ""},
  )

  struct EngineNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This engine is not compatible with the voice that you have designated.
  # Choose a new voice that is compatible with the engine or change the
  # engine and restart the operation.
  class EngineNotSupportedException < ServiceError
    json_error EngineNotSupportedExceptionPayload, message: message, message_key: "message"
  end

  # Configuration that controls when synthesized audio data is sent on the
  # output stream.
  class FlushStreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to force the synthesis engine to immediately write
    # buffered audio data to the output stream.
    member force : ::Bool, "Force", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::Gender, Gender,
    {Female, "Female", ""},
    {Male, "Male", ""},
  )

  class GetLexiconRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the lexicon.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetLexiconResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lexicon object that provides name and the string content of the
    # lexicon.
    member lexicon : AWS::Polly::Lexicon, "Lexicon"

    # Metadata of the lexicon, including phonetic alphabetic used, language
    # code, lexicon ARN, number of lexemes defined in the lexicon, and size
    # of lexicon in bytes.
    member lexicon_attributes : AWS::Polly::LexiconAttributes, "LexiconAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " lexicon="
      io << "[REDACTED]"
      io << ", lexicon_attributes="
      @lexicon_attributes.inspect(io)
      io << ">"
    end
  end

  class GetSpeechSynthesisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Polly generated identifier for a speech synthesis task.
    member task_id : ::String, "TaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "TaskId"}

    define_shape_methods
  end

  class GetSpeechSynthesisTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # SynthesisTask object that provides information from the requested
    # task, including output format, creation time, task status, and so on.
    member synthesis_task : AWS::Polly::SynthesisTask, "SynthesisTask"

    define_shape_methods
  end

  class GetVoiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the custom voice that `CreateVoice` returned, for example,
    # `vc-9a8fa85dd3`. You can't specify the ARN of the voice.
    member voice_id : ::String, "VoiceId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceId"}

    define_shape_methods
  end

  class GetVoiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom voice.
    member voice : AWS::Polly::Voice, "Voice"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InvalidLexiconExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon Polly can't find the specified lexicon. Verify that the lexicon's
  # name is spelled correctly, and then try again.
  class InvalidLexiconException < ServiceError
    json_error InvalidLexiconExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The NextToken is invalid. Verify that it's spelled correctly, and then
  # try again.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidS3BucketExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided Amazon S3 bucket name is invalid. Please check your input
  # with S3 bucket naming requirements and try again.
  class InvalidS3BucketException < ServiceError
    json_error InvalidS3BucketExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidS3KeyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided Amazon S3 key prefix is invalid. Please provide a valid S3
  # object key name.
  class InvalidS3KeyException < ServiceError
    json_error InvalidS3KeyExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSampleRateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified sample rate is not valid.
  class InvalidSampleRateException < ServiceError
    json_error InvalidSampleRateExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSnsTopicArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided SNS topic ARN is invalid. Please provide a valid SNS topic
  # ARN and try again.
  class InvalidSnsTopicArnException < ServiceError
    json_error InvalidSnsTopicArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSsmlExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The SSML you provided is invalid. Verify the SSML syntax, spelling of
  # tags and values, and then try again.
  class InvalidSsmlException < ServiceError
    json_error InvalidSsmlExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTagParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource ARN or a tag in the request isn't valid. Specify the ARN of
  # a supported resource in the Amazon Web Services account and Region of
  # the request. Tag keys can have a maximum length of 128 characters, and
  # tag values can have a maximum length of 256 characters. Correct the ARN
  # or the tags, and then try again.
  class InvalidTagParameterException < ServiceError
    json_error InvalidTagParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTaskIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided Task ID is not valid. Please provide a valid Task ID and
  # try again.
  class InvalidTaskIdException < ServiceError
    json_error InvalidTaskIdExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::LanguageCode, LanguageCode,
    {Arb, "arb", ""},
    {CmnCn, "cmn-CN", ""},
    {CyGb, "cy-GB", ""},
    {DaDk, "da-DK", ""},
    {DeDe, "de-DE", ""},
    {EnAu, "en-AU", ""},
    {EnGb, "en-GB", ""},
    {EnGbWls, "en-GB-WLS", ""},
    {EnIn, "en-IN", ""},
    {EnUs, "en-US", ""},
    {EsEs, "es-ES", ""},
    {EsMx, "es-MX", ""},
    {EsUs, "es-US", ""},
    {FrCa, "fr-CA", ""},
    {FrFr, "fr-FR", ""},
    {IsIs, "is-IS", ""},
    {ItIt, "it-IT", ""},
    {JaJp, "ja-JP", ""},
    {HiIn, "hi-IN", ""},
    {KoKr, "ko-KR", ""},
    {NbNo, "nb-NO", ""},
    {NlNl, "nl-NL", ""},
    {PlPl, "pl-PL", ""},
    {PtBr, "pt-BR", ""},
    {PtPt, "pt-PT", ""},
    {RoRo, "ro-RO", ""},
    {RuRu, "ru-RU", ""},
    {SvSe, "sv-SE", ""},
    {TrTr, "tr-TR", ""},
    {EnNz, "en-NZ", ""},
    {EnZa, "en-ZA", ""},
    {CaEs, "ca-ES", ""},
    {DeAt, "de-AT", ""},
    {YueCn, "yue-CN", ""},
    {ArAe, "ar-AE", ""},
    {FiFi, "fi-FI", ""},
    {EnIe, "en-IE", ""},
    {NlBe, "nl-BE", ""},
    {FrBe, "fr-BE", ""},
    {CsCz, "cs-CZ", ""},
    {DeCh, "de-CH", ""},
    {EnSg, "en-SG", ""},
  )

  struct LanguageNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The language specified is not currently supported by Amazon Polly in
  # this capacity.
  class LanguageNotSupportedException < ServiceError
    json_error LanguageNotSupportedExceptionPayload, message: message, message_key: "message"
  end

  # Provides lexicon name and lexicon content in string format. For more
  # information, see [Pronunciation Lexicon Specification (PLS) Version
  # 1.0](https://www.w3.org/TR/pronunciation-lexicon/).
  class Lexicon
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lexicon content in string format. The content of a lexicon must be in
    # PLS format.
    member content : ::String, "Content"

    # Name of the lexicon.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # Contains metadata describing the lexicon such as the number of lexemes,
  # language code, and so on. For more information, see [Managing
  # Lexicons](https://docs.aws.amazon.com/polly/latest/dg/managing-lexicons.html).
  class LexiconAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Phonetic alphabet used in the lexicon. Valid values are `ipa`,
    # `x-sampa`, `x-amazon-pinyin`, `x-amazon-jyutping`,
    # `x-amazon-pron-kana`, and `x-amazon-yomigana`.
    member alphabet : ::String, "Alphabet"

    # Language code that the lexicon applies to. A lexicon with a language
    # code such as "en" would be applied to all English languages (en-GB,
    # en-US, en-AUS, en-WLS, and so on.
    member language_code : (AWS::Polly::LanguageCode | ::String), "LanguageCode", converter: AWS::Polly::Converters::LanguageCode

    # Date lexicon was last modified (a timestamp value).
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # Amazon Resource Name (ARN) of the lexicon.
    member lexicon_arn : ::String, "LexiconArn"

    # Number of lexemes in the lexicon.
    member lexemes_count : ::Int32, "LexemesCount", default: 0

    # Total size of the lexicon, in characters.
    member size : ::Int32, "Size", default: 0

    define_shape_methods
  end

  # Describes the content of the lexicon.
  class LexiconDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the lexicon.
    member name : ::String, "Name"

    # Provides lexicon metadata.
    member attributes : AWS::Polly::LexiconAttributes, "Attributes"

    define_shape_methods
  end

  struct LexiconNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Amazon Polly can't find the specified lexicon. This could be caused by a
  # lexicon that is missing, its name is misspelled or specifying a lexicon
  # that is in a different region.
  #
  # Verify that the lexicon exists, is in the region (see ListLexicons) and
  # that you spelled its name is spelled correctly. Then try again.
  class LexiconNotFoundException < ServiceError
    json_error LexiconNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct LexiconSizeExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum size of the specified lexicon would be exceeded by this
  # operation.
  class LexiconSizeExceededException < ServiceError
    json_error LexiconSizeExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListLexiconsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An opaque pagination token returned from previous `ListLexicons`
    # operation. If present, indicates where to continue the list of
    # lexicons.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListLexiconsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of lexicon names and attributes.
    member lexicons : ::Array(AWS::Polly::LexiconDescription), "Lexicons"

    # The pagination token to use in the next request to continue the
    # listing of lexicons. `NextToken` is returned only if the response is
    # truncated.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSpeechSynthesisTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of speech synthesis tasks returned in a List operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The pagination token to use in the next request to continue the
    # listing of speech synthesis tasks.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Status of the speech synthesis tasks returned in a List operation
    member status : (AWS::Polly::TaskStatus | ::String), "Status", converter: AWS::Polly::Converters::TaskStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    define_shape_methods
  end

  class ListSpeechSynthesisTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An opaque pagination token returned from the previous List operation
    # in this request. If present, this indicates where to continue the
    # listing.
    member next_token : ::String, "NextToken"

    # List of SynthesisTask objects that provides information from the
    # specified task in the list request, including output format, creation
    # time, task status, and so on.
    member synthesis_tasks : ::Array(AWS::Polly::SynthesisTask), "SynthesisTasks"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list the tags for.
    # You can tag Amazon Polly lexicons and custom voices.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  struct MarksNotSupportedForFormatExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Speech marks are not supported for the `OutputFormat` selected. Speech
  # marks are only available for content in `json` format.
  class MarksNotSupportedForFormatException < ServiceError
    json_error MarksNotSupportedForFormatExceptionPayload, message: message, message_key: "message"
  end

  struct MaxLexemeLengthExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum size of the lexeme would be exceeded by this operation.
  class MaxLexemeLengthExceededException < ServiceError
    json_error MaxLexemeLengthExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxLexiconsNumberExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The maximum number of lexicons would be exceeded by this operation.
  class MaxLexiconsNumberExceededException < ServiceError
    json_error MaxLexiconsNumberExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::OutputFormat, OutputFormat,
    {Json, "json", ""},
    {Mp3, "mp3", ""},
    {OggOpus, "ogg_opus", ""},
    {OggVorbis, "ogg_vorbis", ""},
    {Pcm, "pcm", ""},
    {Mulaw, "mulaw", ""},
    {Alaw, "alaw", ""},
  )

  class PutLexiconRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the lexicon. The name must follow the regular expression
    # format [0-9A-Za-z]{1,20}. That is, the name is a case-sensitive
    # alphanumeric string up to 20 characters long.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # Content of the PLS lexicon as string data.
    member content : ::String, "Content", required: true

    # The metadata that you apply to the lexicon to help you categorize and
    # organize it. Each tag consists of a key and an optional value, both of
    # which you define. Tag keys can have a maximum character length of 128
    # characters, and tag values can have a maximum length of 256
    # characters. You can't replace the tags of an existing lexicon by
    # overwriting it with PutLexicon.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class PutLexiconResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::QuotaCode, QuotaCode,
    {InputStreamInboundEventTimeout, "input-stream-inbound-event-timeout", ""},
    {InputStreamTimeout, "input-stream-timeout", ""},
    {CustomVoiceMaxCount, "custom-voice-max-count", ""},
  )

  # A recording of the speaker whose voice you want to create. The recording
  # specifies its audio format and its audio source.
  class Recording
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The audio format of the recording: `wav`, `flac`, `ogg_vorbis`, or
    # `mp3`. The format must match the audio data.
    member format : (AWS::Polly::AudioFormat | ::String), "Format", converter: AWS::Polly::Converters::AudioFormat, required: true

    # **Required.**
    # The audio source of the recording. Specify either an Amazon S3 object
    # or the audio data.
    member data : AWS::Polly::RecordingData, "Data", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " format="
      @format.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The audio source of a recording. In a `CreateVoice` request, specify
  # exactly one of `S3Url` and `Bytes`. In a response, a recording that
  # Amazon Polly read from Amazon S3 includes its `S3Url`. A recording that
  # you passed as `Bytes` includes neither field, because Amazon Polly
  # doesn't return the audio.
  class RecordingData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 URL of the audio object, in the form `s3://bucket/key`.
    # You need `s3:GetObject` permission on the object.
    member s3_url : ::String, "S3Url"

    # The audio data, passed directly in the request. The data must be in
    # the format that `Format` specifies and can be up to 5 MB. Amazon Polly
    # doesn't store the audio after it creates the voice, and doesn't return
    # this field in responses.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_url="
      @s3_url.inspect(io)
      io << ", bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that wasn't found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that wasn't found.
    member resource_type : (AWS::Polly::ResourceType | ::String), "resourceType", converter: AWS::Polly::Converters::ResourceType

    define_shape_methods
  end

  # Amazon Polly can't find the specified resource. Verify that the resource
  # exists in the Amazon Web Services account and Region of the request and
  # that its ARN or ID is spelled correctly, and then try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::ResourceType, ResourceType,
    {Lexicon, "lexicon", ""},
    {Voice, "voice", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Polly::ServiceCode, ServiceCode,
    {Polly, "polly", ""},
  )

  struct ServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An unknown condition has caused a service failure.
  class ServiceFailureException < ServiceError
    json_error ServiceFailureExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The quota code identifying the specific quota.
    member quota_code : (AWS::Polly::QuotaCode | ::String), "quotaCode", converter: AWS::Polly::Converters::QuotaCode

    # **Required.**
    # The service code identifying the originating service.
    member service_code : (AWS::Polly::ServiceCode | ::String), "serviceCode", converter: AWS::Polly::Converters::ServiceCode

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::SpeechMarkType, SpeechMarkType,
    {Sentence, "sentence", ""},
    {Ssml, "ssml", ""},
    {Viseme, "viseme", ""},
    {Word, "word", ""},
  )

  struct SsmlMarksNotSupportedForTextTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # SSML speech marks are not supported for plain text-type input.
  class SsmlMarksNotSupportedForTextTypeException < ServiceError
    json_error SsmlMarksNotSupportedForTextTypeExceptionPayload, message: message, message_key: "message"
  end

  # Inbound event stream for sending input and control events to manage
  # bidirectional speech synthesis.
  module StartSpeechSynthesisStreamActionStream
    module Readers
      define_variant_readers(
        {as_text_event, Variants::TextEvent, AWS::Polly::TextEvent},
        {as_close_stream_event, Variants::CloseStreamEvent, AWS::Polly::CloseStreamEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A text event containing content to be synthesized.
      class TextEvent
        getter value : AWS::Polly::TextEvent

        def initialize(@value : AWS::Polly::TextEvent)
        end

        include Readers
        override_variant_reader(as_text_event, AWS::Polly::TextEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::TextEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An event indicating the end of the input stream.
      class CloseStreamEvent
        getter value : AWS::Polly::CloseStreamEvent

        def initialize(@value : AWS::Polly::CloseStreamEvent)
        end

        include Readers
        override_variant_reader(as_close_stream_event, AWS::Polly::CloseStreamEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::CloseStreamEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextEvent | Variants::CloseStreamEvent | Unknown

    define_variant_factories(
      {text_event, TextEvent, AWS::Polly::TextEvent},
      {close_stream_event, CloseStreamEvent, AWS::Polly::CloseStreamEvent},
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
                 when "TextEvent"        then Variants::TextEvent.new(pull)
                 when "CloseStreamEvent" then Variants::CloseStreamEvent.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StartSpeechSynthesisStreamActionStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StartSpeechSynthesisStreamActionStream",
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
              in Variants::TextEvent        then "TextEvent"
              in Variants::CloseStreamEvent then "CloseStreamEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Polly::StartSpeechSynthesisStreamActionStream::Unknown"))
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
        pull.read_array { arr << ::AWS::Polly::StartSpeechSynthesisStreamActionStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Polly::StartSpeechSynthesisStreamActionStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Polly::StartSpeechSynthesisStreamActionStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Polly::StartSpeechSynthesisStreamActionStream.to_json(__v, json) } }
        end
      end
    end
  end

  # Outbound event stream that contains synthesized audio data and stream
  # status events.
  module StartSpeechSynthesisStreamEventStream
    module Readers
      define_variant_readers(
        {as_audio_event, Variants::AudioEvent, AWS::Polly::AudioEvent},
        {as_stream_closed_event, Variants::StreamClosedEvent, AWS::Polly::StreamClosedEvent},
        {as_validation_exception, Variants::ValidationException, AWS::Polly::ValidationException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::Polly::ServiceQuotaExceededException},
        {as_service_failure_exception, Variants::ServiceFailureException, AWS::Polly::ServiceFailureException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::Polly::ThrottlingException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An audio event containing synthesized speech.
      class AudioEvent
        getter value : AWS::Polly::AudioEvent

        def initialize(@value : AWS::Polly::AudioEvent)
        end

        include Readers
        override_variant_reader(as_audio_event, AWS::Polly::AudioEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::AudioEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An event, with summary information, indicating the stream has closed.
      class StreamClosedEvent
        getter value : AWS::Polly::StreamClosedEvent

        def initialize(@value : AWS::Polly::StreamClosedEvent)
        end

        include Readers
        override_variant_reader(as_stream_closed_event, AWS::Polly::StreamClosedEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::StreamClosedEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An exception indicating the input failed validation.
      class ValidationException
        getter value : AWS::Polly::ValidationException

        def initialize(@value : AWS::Polly::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::Polly::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An exception indicating a service quota would be exceeded.
      class ServiceQuotaExceededException
        getter value : AWS::Polly::ServiceQuotaExceededException

        def initialize(@value : AWS::Polly::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::Polly::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::ServiceQuotaExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ServiceFailureException
        getter value : AWS::Polly::ServiceFailureException

        def initialize(@value : AWS::Polly::ServiceFailureException)
        end

        include Readers
        override_variant_reader(as_service_failure_exception, AWS::Polly::ServiceFailureException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::ServiceFailureException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An exception indicating the request was throttled.
      class ThrottlingException
        getter value : AWS::Polly::ThrottlingException

        def initialize(@value : AWS::Polly::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::Polly::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Polly::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AudioEvent | Variants::StreamClosedEvent | Variants::ValidationException | Variants::ServiceQuotaExceededException | Variants::ServiceFailureException | Variants::ThrottlingException | Unknown

    define_variant_factories(
      {audio_event, AudioEvent, AWS::Polly::AudioEvent},
      {stream_closed_event, StreamClosedEvent, AWS::Polly::StreamClosedEvent},
      {validation_exception, ValidationException, AWS::Polly::ValidationException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::Polly::ServiceQuotaExceededException},
      {service_failure_exception, ServiceFailureException, AWS::Polly::ServiceFailureException},
      {throttling_exception, ThrottlingException, AWS::Polly::ThrottlingException},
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
                 when "AudioEvent"                    then Variants::AudioEvent.new(pull)
                 when "StreamClosedEvent"             then Variants::StreamClosedEvent.new(pull)
                 when "ValidationException"           then Variants::ValidationException.new(pull)
                 when "ServiceQuotaExceededException" then Variants::ServiceQuotaExceededException.new(pull)
                 when "ServiceFailureException"       then Variants::ServiceFailureException.new(pull)
                 when "ThrottlingException"           then Variants::ThrottlingException.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StartSpeechSynthesisStreamEventStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StartSpeechSynthesisStreamEventStream",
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
              in Variants::AudioEvent                    then "AudioEvent"
              in Variants::StreamClosedEvent             then "StreamClosedEvent"
              in Variants::ValidationException           then "ValidationException"
              in Variants::ServiceQuotaExceededException then "ServiceQuotaExceededException"
              in Variants::ServiceFailureException       then "ServiceFailureException"
              in Variants::ThrottlingException           then "ThrottlingException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Polly::StartSpeechSynthesisStreamEventStream::Unknown"))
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
        pull.read_array { arr << ::AWS::Polly::StartSpeechSynthesisStreamEventStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Polly::StartSpeechSynthesisStreamEventStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Polly::StartSpeechSynthesisStreamEventStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Polly::StartSpeechSynthesisStreamEventStream.to_json(__v, json) } }
        end
      end
    end
  end

  class StartSpeechSynthesisStreamRequest
    include ::JSON::Serializable

    # **Required.**
    # Specifies the engine for Amazon Polly to use when processing input
    # text for speech synthesis. Currently, only the `generative` engine is
    # supported. If you specify a voice that the selected engine doesn't
    # support, Amazon Polly returns an error.
    @[::JSON::Field(key: "Engine", ignore_serialize: true, converter: AWS::Polly::Converters::Engine)]
    @engine : (AWS::Polly::Engine | ::String)? = nil
    define_field_accessors(engine, (AWS::Polly::Engine | ::String))

    # An optional parameter that sets the language code for the speech
    # synthesis request. Specify this parameter only when using a bilingual
    # voice. If a bilingual voice is used and no language code is specified,
    # Amazon Polly uses the default language of the bilingual voice.
    @[::JSON::Field(key: "LanguageCode", ignore_serialize: true, converter: AWS::Polly::Converters::LanguageCode)]
    @language_code : (AWS::Polly::LanguageCode | ::String)? = nil
    define_field_accessors(language_code, (AWS::Polly::LanguageCode | ::String))

    # The names of one or more pronunciation lexicons for the service to
    # apply during synthesis. Amazon Polly applies lexicons only when the
    # lexicon language matches the voice language.
    @[::JSON::Field(key: "LexiconNames", ignore_serialize: true)]
    @lexicon_names : ::Array(::String)? = nil
    define_field_accessors(lexicon_names, ::Array(::String))

    # **Required.**
    # The audio format for the synthesized speech. Currently, Amazon Polly
    # does not support JSON speech marks.
    @[::JSON::Field(key: "OutputFormat", ignore_serialize: true, converter: AWS::Polly::Converters::OutputFormat)]
    @output_format : (AWS::Polly::OutputFormat | ::String)? = nil
    define_field_accessors(output_format, (AWS::Polly::OutputFormat | ::String))

    # The audio frequency, specified in Hz.
    @[::JSON::Field(key: "SampleRate", ignore_serialize: true)]
    @sample_rate : ::String? = nil
    define_field_accessors(sample_rate, ::String)

    # **Required.**
    # The voice ID to use for the synthesis. To get a list of available
    # voice IDs, use the
    # [DescribeVoices](https://docs.aws.amazon.com/polly/latest/dg/API_DescribeVoices.html)
    # operation. To use a custom voice, specify the voice ID that
    # `CreateVoice` returned, for example, `vc-9a8fa85dd3`. You can't
    # specify the ARN of a voice.
    @[::JSON::Field(key: "VoiceId", ignore_serialize: true, converter: AWS::Polly::Converters::VoiceId)]
    @voice_id : (AWS::Polly::VoiceId | ::String)? = nil
    define_field_accessors(voice_id, (AWS::Polly::VoiceId | ::String))

    # The input event stream that contains text events and stream control
    # events.
    @[::JSON::Field(key: "ActionStream", ignore: true)]
    @action_stream : ::AWS::Core::EventStream::EventStream(AWS::Polly::StartSpeechSynthesisStreamActionStream::Type)? = nil
    define_field_accessors(action_stream, ::AWS::Core::EventStream::EventStream(AWS::Polly::StartSpeechSynthesisStreamActionStream::Type))

    def initialize(
      @engine : (AWS::Polly::Engine | ::String)? = nil,
      @language_code : (AWS::Polly::LanguageCode | ::String)? = nil,
      @lexicon_names : ::Array(::String)? = nil,
      @output_format : (AWS::Polly::OutputFormat | ::String)? = nil,
      @sample_rate : ::String? = nil,
      @voice_id : (AWS::Polly::VoiceId | ::String)? = nil,
      @action_stream : ::AWS::Core::EventStream::EventStream(AWS::Polly::StartSpeechSynthesisStreamActionStream::Type)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __engine = @engine
      headers.add("x-amzn-Engine", AWS::Core::HttpField.to_header(__engine)) unless __engine.nil?
      __language_code = @language_code
      headers.add("x-amzn-LanguageCode", AWS::Core::HttpField.to_header(__language_code)) unless __language_code.nil?
      __lexicon_names = @lexicon_names
      unless (__l = __lexicon_names).nil?
        headers.add("x-amzn-LexiconNames", AWS::Core::HttpField.join_header_list(__l))
      end
      __output_format = @output_format
      headers.add("x-amzn-OutputFormat", AWS::Core::HttpField.to_header(__output_format)) unless __output_format.nil?
      __sample_rate = @sample_rate
      headers.add("x-amzn-SampleRate", AWS::Core::HttpField.to_header(__sample_rate)) unless __sample_rate.nil?
      __voice_id = @voice_id
      headers.add("x-amzn-VoiceId", AWS::Core::HttpField.to_header(__voice_id)) unless __voice_id.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("StartSpeechSynthesisStreamRequest", "engine") if @engine.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartSpeechSynthesisStreamRequest", "output_format") if @output_format.nil?
      raise ::AWS::MissingRequiredFieldError.new("StartSpeechSynthesisStreamRequest", "voice_id") if @voice_id.nil?
      @action_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::Polly::StartSpeechSynthesisStreamActionStream::Variants::TextEvent
            __u1.value.validate!
          when AWS::Polly::StartSpeechSynthesisStreamActionStream::Variants::CloseStreamEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.engine = AWS::Core::HttpField.from_header(response.headers["x-amzn-Engine"]?, (AWS::Polly::Engine | ::String))
      result.language_code = AWS::Core::HttpField.from_header(response.headers["x-amzn-LanguageCode"]?, (AWS::Polly::LanguageCode | ::String))
      result.lexicon_names = AWS::Core::HttpField.from_header_list(response.headers["x-amzn-LexiconNames"]?, ::Array(::String))
      result.output_format = AWS::Core::HttpField.from_header(response.headers["x-amzn-OutputFormat"]?, (AWS::Polly::OutputFormat | ::String))
      result.sample_rate = AWS::Core::HttpField.from_header(response.headers["x-amzn-SampleRate"]?, ::String)
      result.voice_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-VoiceId"]?, (AWS::Polly::VoiceId | ::String))
      result.action_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::Polly::StartSpeechSynthesisStreamActionStream.from_json(payload_body) : nil
      result
    end
  end

  class StartSpeechSynthesisStreamResponse
    include ::JSON::Serializable

    # The output event stream that contains synthesized audio events and
    # stream status events.
    @[::JSON::Field(key: "EventStream", ignore: true)]
    @event_stream : ::AWS::Core::EventStream::EventStream(AWS::Polly::StartSpeechSynthesisStreamEventStream::Type)? = nil
    define_field_accessors(event_stream, ::AWS::Core::EventStream::EventStream(AWS::Polly::StartSpeechSynthesisStreamEventStream::Type))

    def initialize(
      @event_stream : ::AWS::Core::EventStream::EventStream(AWS::Polly::StartSpeechSynthesisStreamEventStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::Polly::StartSpeechSynthesisStreamEventStream::Type)) : self
      result = new
      result.event_stream = event_stream
      result
    end
  end

  class StartSpeechSynthesisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the engine (`standard`, `neural`, `long-form` or
    # `generative`) for Amazon Polly to use when processing input text for
    # speech synthesis. Using a voice that is not supported for the engine
    # selected will result in an error.
    member engine : (AWS::Polly::Engine | ::String), "Engine", converter: AWS::Polly::Converters::Engine

    # Optional language code for the Speech Synthesis request. This is only
    # necessary if using a bilingual voice, such as Aditi, which can be used
    # for either Indian English (en-IN) or Hindi (hi-IN).
    #
    # If a bilingual voice is used and no language code is specified, Amazon
    # Polly uses the default language of the bilingual voice. The default
    # language for any voice is the one returned by the
    # [DescribeVoices](https://docs.aws.amazon.com/polly/latest/dg/API_DescribeVoices.html)
    # operation for the `LanguageCode` parameter. For example, if no
    # language code is specified, Aditi will use Indian English rather than
    # Hindi.
    member language_code : (AWS::Polly::LanguageCode | ::String), "LanguageCode", converter: AWS::Polly::Converters::LanguageCode

    # List of one or more pronunciation lexicon names you want the service
    # to apply during synthesis. Lexicons are applied only if the language
    # of the lexicon is the same as the language of the voice.
    member lexicon_names : ::Array(::String), "LexiconNames"

    # **Required.**
    # The format in which the returned output will be encoded. For audio
    # stream, this will be mp3, ogg_vorbis, ogg_opus, mu-law, a-law, or pcm.
    # For speech marks, this will be json.
    member output_format : (AWS::Polly::OutputFormat | ::String), "OutputFormat", converter: AWS::Polly::Converters::OutputFormat, required: true

    # **Required.**
    # Amazon S3 bucket name to which the output file will be saved.
    member output_s3_bucket_name : ::String, "OutputS3BucketName", required: true

    # The Amazon S3 key prefix for the output speech file.
    member output_s3_key_prefix : ::String, "OutputS3KeyPrefix"

    # The audio frequency specified in Hz.
    #
    # The valid values for mp3 and ogg_vorbis are "8000", "16000", "22050",
    # and "24000". The default value for standard voices is "22050". The
    # default value for neural voices is "24000". The default value for
    # long-form voices is "24000". The default value for generative voices
    # is "24000".
    #
    # Valid values for pcm are "8000" and "16000" The default value is
    # "16000".
    #
    # Valid value for ogg_opus is "48000".
    #
    # Valid value for mu-law and a-law is "8000".
    member sample_rate : ::String, "SampleRate"

    # ARN for the SNS topic optionally used for providing status
    # notification for a speech synthesis task.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # The type of speech marks returned for the input text.
    member speech_mark_types : ::Array((AWS::Polly::SpeechMarkType | ::String)), "SpeechMarkTypes", converter: ::JSON::ArrayConverter(AWS::Polly::Converters::SpeechMarkType)

    # **Required.**
    # The input text to synthesize. If you specify ssml as the TextType,
    # follow the SSML format for the input text.
    member text : ::String, "Text", required: true

    # Specifies whether the input text is plain text or SSML. The default
    # value is plain text.
    member text_type : (AWS::Polly::TextType | ::String), "TextType", converter: AWS::Polly::Converters::TextType

    # **Required.**
    # The voice ID to use for the synthesis. To use a custom voice, specify
    # the voice ID that `CreateVoice` returned, for example,
    # `vc-9a8fa85dd3`. You can't specify the ARN of a voice.
    member voice_id : (AWS::Polly::VoiceId | ::String), "VoiceId", converter: AWS::Polly::Converters::VoiceId, required: true

    define_shape_methods
  end

  class StartSpeechSynthesisTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # SynthesisTask object that provides information and attributes about a
    # newly submitted speech synthesis task.
    member synthesis_task : AWS::Polly::SynthesisTask, "SynthesisTask"

    define_shape_methods
  end

  # Indicates that the synthesis stream is closed and provides summary
  # information.
  class StreamClosedEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of characters synthesized during the streaming
    # session.
    member request_characters : ::Int32, "RequestCharacters", default: 0

    define_shape_methods
  end

  # SynthesisTask object that provides information about a speech synthesis
  # task.
  class SynthesisTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the engine (`standard`, `neural`, `long-form` or
    # `generative`) for Amazon Polly to use when processing input text for
    # speech synthesis. Using a voice that is not supported for the engine
    # selected will result in an error.
    member engine : (AWS::Polly::Engine | ::String), "Engine", converter: AWS::Polly::Converters::Engine

    # The Amazon Polly generated identifier for a speech synthesis task.
    member task_id : ::String, "TaskId"

    # Current status of the individual speech synthesis task.
    member task_status : (AWS::Polly::TaskStatus | ::String), "TaskStatus", converter: AWS::Polly::Converters::TaskStatus

    # Reason for the current status of a specific speech synthesis task,
    # including errors if the task has failed.
    member task_status_reason : ::String, "TaskStatusReason"

    # Pathway for the output speech file.
    member output_uri : ::String, "OutputUri"

    # Timestamp for the time the synthesis task was started.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Number of billable characters synthesized.
    member request_characters : ::Int32, "RequestCharacters", default: 0

    # ARN for the SNS topic optionally used for providing status
    # notification for a speech synthesis task.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # List of one or more pronunciation lexicon names you want the service
    # to apply during synthesis. Lexicons are applied only if the language
    # of the lexicon is the same as the language of the voice.
    member lexicon_names : ::Array(::String), "LexiconNames"

    # The format in which the returned output will be encoded. For audio
    # stream, this will be mp3, ogg_vorbis, ogg_opus, mu-law, a-law, or pcm.
    # For speech marks, this will be json.
    member output_format : (AWS::Polly::OutputFormat | ::String), "OutputFormat", converter: AWS::Polly::Converters::OutputFormat

    # The audio frequency specified in Hz.
    #
    # The valid values for mp3 and ogg_vorbis are "8000", "16000", "22050",
    # and "24000". The default value for standard voices is "22050". The
    # default value for neural voices is "24000". The default value for
    # long-form voices is "24000". The default value for generative voices
    # is "24000".
    #
    # Valid values for pcm are "8000" and "16000" The default value is
    # "16000".
    #
    # Valid value for ogg_opus is "48000".
    #
    # Valid value for mu-law and a-law is "8000".
    member sample_rate : ::String, "SampleRate"

    # The type of speech marks returned for the input text.
    member speech_mark_types : ::Array((AWS::Polly::SpeechMarkType | ::String)), "SpeechMarkTypes", converter: ::JSON::ArrayConverter(AWS::Polly::Converters::SpeechMarkType)

    # Specifies whether the input text is plain text or SSML. The default
    # value is plain text.
    member text_type : (AWS::Polly::TextType | ::String), "TextType", converter: AWS::Polly::Converters::TextType

    # Voice ID to use for the synthesis.
    member voice_id : (AWS::Polly::VoiceId | ::String), "VoiceId", converter: AWS::Polly::Converters::VoiceId

    # Optional language code for a synthesis task. This is only necessary if
    # using a bilingual voice, such as Aditi, which can be used for either
    # Indian English (en-IN) or Hindi (hi-IN).
    #
    # If a bilingual voice is used and no language code is specified, Amazon
    # Polly uses the default language of the bilingual voice. The default
    # language for any voice is the one returned by the
    # [DescribeVoices](https://docs.aws.amazon.com/polly/latest/dg/API_DescribeVoices.html)
    # operation for the `LanguageCode` parameter. For example, if no
    # language code is specified, Aditi will use Indian English rather than
    # Hindi.
    member language_code : (AWS::Polly::LanguageCode | ::String), "LanguageCode", converter: AWS::Polly::Converters::LanguageCode

    define_shape_methods
  end

  struct SynthesisTaskNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The Speech Synthesis task with requested Task ID cannot be found.
  class SynthesisTaskNotFoundException < ServiceError
    json_error SynthesisTaskNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class SynthesizeSpeechRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the engine (`standard`, `neural`, `long-form`, or
    # `generative`) for Amazon Polly to use when processing input text for
    # speech synthesis. Provide an engine that is supported by the voice you
    # select. If you don't provide an engine, the standard engine is
    # selected by default. If a chosen voice isn't supported by the standard
    # engine, this will result in an error. For information on Amazon Polly
    # voices and which voices are available for each engine, see [Available
    # Voices](https://docs.aws.amazon.com/polly/latest/dg/voicelist.html).
    member engine : (AWS::Polly::Engine | ::String), "Engine", converter: AWS::Polly::Converters::Engine

    # Optional language code for the Synthesize Speech request. This is only
    # necessary if using a bilingual voice, such as Aditi, which can be used
    # for either Indian English (en-IN) or Hindi (hi-IN).
    #
    # If a bilingual voice is used and no language code is specified, Amazon
    # Polly uses the default language of the bilingual voice. The default
    # language for any voice is the one returned by the
    # [DescribeVoices](https://docs.aws.amazon.com/polly/latest/dg/API_DescribeVoices.html)
    # operation for the `LanguageCode` parameter. For example, if no
    # language code is specified, Aditi will use Indian English rather than
    # Hindi.
    member language_code : (AWS::Polly::LanguageCode | ::String), "LanguageCode", converter: AWS::Polly::Converters::LanguageCode

    # List of one or more pronunciation lexicon names you want the service
    # to apply during synthesis. Lexicons are applied only if the language
    # of the lexicon is the same as the language of the voice. For
    # information about storing lexicons, see
    # [PutLexicon](https://docs.aws.amazon.com/polly/latest/dg/API_PutLexicon.html).
    member lexicon_names : ::Array(::String), "LexiconNames"

    # **Required.**
    # The format in which the returned output will be encoded. For audio
    # stream, this will be mp3, ogg_vorbis, ogg_opus, mu-law, a-law or pcm.
    # For speech marks, this will be json.
    #
    # When pcm is used, the content returned is audio/pcm in a signed
    # 16-bit, 1 channel (mono), little-endian format.
    member output_format : (AWS::Polly::OutputFormat | ::String), "OutputFormat", converter: AWS::Polly::Converters::OutputFormat, required: true

    # The audio frequency specified in Hz.
    #
    # The valid values for mp3 and ogg_vorbis are "8000", "16000", "22050",
    # "24000", "44100" and "48000". The default value for standard voices is
    # "22050". The default value for neural voices is "24000". The default
    # value for long-form voices is "24000". The default value for
    # generative voices is "24000".
    #
    # Valid values for pcm are "8000" and "16000" The default value is
    # "16000".
    #
    # Valid value for ogg_opus is "48000".
    #
    # Valid value for mu-law and a-law is "8000".
    member sample_rate : ::String, "SampleRate"

    # The type of speech marks returned for the input text.
    member speech_mark_types : ::Array((AWS::Polly::SpeechMarkType | ::String)), "SpeechMarkTypes", converter: ::JSON::ArrayConverter(AWS::Polly::Converters::SpeechMarkType)

    # **Required.**
    # Input text to synthesize. If you specify `ssml` as the `TextType`,
    # follow the SSML format for the input text.
    member text : ::String, "Text", required: true

    # Specifies whether the input text is plain text or SSML. The default
    # value is plain text. For more information, see [Using
    # SSML](https://docs.aws.amazon.com/polly/latest/dg/ssml.html).
    member text_type : (AWS::Polly::TextType | ::String), "TextType", converter: AWS::Polly::Converters::TextType

    # **Required.**
    # The voice ID to use for the synthesis. You can get a list of available
    # voice IDs by calling the
    # [DescribeVoices](https://docs.aws.amazon.com/polly/latest/dg/API_DescribeVoices.html)
    # operation. To use a custom voice, specify the voice ID that
    # `CreateVoice` returned, for example, `vc-9a8fa85dd3`. You can't
    # specify the ARN of a voice.
    member voice_id : (AWS::Polly::VoiceId | ::String), "VoiceId", converter: AWS::Polly::Converters::VoiceId, required: true

    define_shape_methods
  end

  class SynthesizeSpeechResponse
    include ::JSON::Serializable

    # Stream containing the synthesized speech.
    @[::JSON::Field(key: "AudioStream", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @audio_stream : ::IO? = nil
    define_field_accessors(audio_stream, ::IO)

    # Specifies the type audio stream. This should reflect the
    # `OutputFormat` parameter in your request.
    #
    # - If you request `mp3` as the `OutputFormat`, the `ContentType`
    #   returned is audio/mpeg.
    # - If you request `ogg_vorbis` as the `OutputFormat`, the `ContentType`
    #   returned is audio/ogg.
    # - If you request `ogg_opus` as the `OutputFormat`, the `ContentType`
    #   returned is audio/ogg.
    # - If you request `pcm` as the `OutputFormat`, the `ContentType`
    #   returned is audio/pcm in a signed 16-bit, 1 channel (mono),
    #   little-endian format.
    # - If you request `mu-law` as the `OutputFormat`, the `ContentType`
    #   returned is audio/mulaw.
    # - If you request `a-law` as the `OutputFormat`, the `ContentType`
    #   returned is audio/alaw.
    # - If you request `json` as the `OutputFormat`, the `ContentType`
    #   returned is application/x-json-stream.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # Number of characters synthesized.
    @[::JSON::Field(key: "RequestCharacters", ignore_serialize: true)]
    @request_characters : ::Int32? = 0
    define_field_accessors(request_characters, ::Int32)

    def initialize(
      @audio_stream : ::IO? = nil,
      @content_type : ::String? = nil,
      @request_characters : ::Int32? = 0,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.audio_stream = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.request_characters = AWS::Core::HttpField.from_header(response.headers["x-amzn-RequestCharacters"]?, ::Int32)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.audio_stream = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.request_characters = AWS::Core::HttpField.from_header(response.headers["x-amzn-RequestCharacters"]?, ::Int32)
      result
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to add tags to. You can
    # tag Amazon Polly lexicons and custom voices.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to add to the resource, as key-value pairs. Tag keys can have
    # a maximum character length of 128 characters, and tag values can have
    # a maximum length of 256 characters.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::TaskStatus, TaskStatus,
    {Scheduled, "scheduled", ""},
    {InProgress, "inProgress", ""},
    {Completed, "completed", ""},
    {Failed, "failed", ""},
  )

  # Contains text content to be synthesized into speech.
  class TextEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text content to synthesize. If you specify `ssml` as the
    # `TextType`, follow the SSML format for the input text.
    member text : ::String, "Text", required: true

    # Specifies whether the input text is plain text or SSML. Default: plain
    # text.
    member text_type : (AWS::Polly::TextType | ::String), "TextType", converter: AWS::Polly::Converters::TextType

    # Configuration for controlling when synthesized audio flushes to the
    # output stream.
    member flush_stream_configuration : AWS::Polly::FlushStreamConfiguration, "FlushStreamConfiguration"

    define_shape_methods
  end

  struct TextLengthExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The value of the "Text" parameter is longer than the accepted limits.
  # For the `SynthesizeSpeech` API, the limit for input text is a maximum of
  # 6000 characters total, of which no more than 3000 can be billed
  # characters. For the `StartSpeechSynthesisTask` API, the maximum is
  # 200,000 characters, of which no more than 100,000 can be billed
  # characters. SSML tags are not counted as billed characters.
  class TextLengthExceededException < ServiceError
    json_error TextLengthExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::TextType, TextType,
    {Ssml, "ssml", ""},
    {Text, "text", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A list of reasons explaining why the request was throttled.
    member throttling_reasons : ::Array(AWS::Polly::ThrottlingReason), "throttlingReasons"

    define_shape_methods
  end

  # The request was denied because of request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about a specific throttling reason.
  class ThrottlingReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason code explaining why the request was throttled.
    member reason : ::String, "reason"

    # The resource that caused the throttling.
    member resource : ::String, "resource"

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The list of tags on the resource is over the limit. The maximum number
  # of tags that can be applied to a resource is 50. Remove unused tags or
  # reduce the number of tags in the request, and then try again.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedPlsAlphabetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The alphabet specified by the lexicon is not a supported alphabet. Valid
  # values are `ipa`, `x-sampa`, `x-amazon-pinyin`, `x-amazon-jyutping`,
  # `x-amazon-pron-kana`, and `x-amazon-yomigana`. Replace the unsupported
  # alphabet with one of the valid values and resubmit your request.
  class UnsupportedPlsAlphabetException < ServiceError
    json_error UnsupportedPlsAlphabetExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedPlsLanguageExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The language specified in the lexicon is unsupported. For a list of
  # supported languages, see [Lexicon
  # Attributes](https://docs.aws.amazon.com/polly/latest/dg/API_LexiconAttributes.html).
  class UnsupportedPlsLanguageException < ServiceError
    json_error UnsupportedPlsLanguageExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    # You can tag Amazon Polly lexicons and custom voices.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason the request failed validation. If Amazon Polly can't use
    # the Amazon Web Services KMS key that you specified in `CreateVoice`,
    # `fields` names `CustomerManagedEncryption.KmsKeyArn` and the reason is
    # one of the following:
    #
    # kmsKeyNotFound
    #
    # No key with the specified ARN exists.
    #
    # kmsKeyUnusable
    #
    # The key is disabled, scheduled for deletion, or missing its key
    # material, or it isn't a symmetric encryption key.
    member reason : (AWS::Polly::ValidationExceptionReason | ::String), "reason", converter: AWS::Polly::Converters::ValidationExceptionReason

    # The fields that caused the validation error.
    member fields : ::Array(AWS::Polly::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # A message describing why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::ValidationExceptionReason, ValidationExceptionReason,
    {UnsupportedOperation, "unsupportedOperation", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
    {InvalidInboundEvent, "invalidInboundEvent", ""},
    {KmsKeyNotFound, "kmsKeyNotFound", ""},
    {KmsKeyUnusable, "kmsKeyUnusable", ""},
  )

  # Describes a voice. Amazon Polly provides voices, and you can create
  # custom voices with `CreateVoice`. `Origin` indicates whether Amazon
  # Polly provides the voice or you created it. `DescribeVoices` returns a
  # subset of the fields for each voice. `GetVoice` returns all fields of a
  # custom voice.
  class Voice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a custom voice, in the form
    # `arn:partition:polly:region:account-id:voice/voice-id`. `CreateVoice`
    # and `GetVoice` return this field. Voices that Amazon Polly provides
    # don't have an ARN.
    member arn : ::String, "Arn"

    # The gender of the voice. Custom voices don't include this field.
    member gender : (AWS::Polly::Gender | ::String), "Gender", converter: AWS::Polly::Converters::Gender

    # The voice ID that Amazon Polly assigns. You specify this ID when you
    # call the `SynthesizeSpeech` operation. For a custom voice, Amazon
    # Polly assigns an ID that consists of `vc-` followed by hexadecimal
    # characters, for example, `vc-9a8fa85dd3`.
    member id : (AWS::Polly::VoiceId | ::String), "Id", converter: AWS::Polly::Converters::VoiceId

    # Language code of the voice.
    member language_code : (AWS::Polly::LanguageCode | ::String), "LanguageCode", converter: AWS::Polly::Converters::LanguageCode

    # Human readable name of the language in English.
    member language_name : ::String, "LanguageName"

    # The name of the voice, for example, Salli or Kendra. The name is
    # human-readable, and you might display it in your application. For a
    # custom voice, this is the `Name` that you specified in `CreateVoice`.
    member name : ::String, "Name"

    # Indicates who provides the voice. The origin is one of the following:
    #
    # aws
    #
    # A voice that Amazon Polly provides.
    #
    # customer
    #
    # A custom voice that you created with `CreateVoice`.
    member origin : (AWS::Polly::VoiceOrigin | ::String), "Origin", converter: AWS::Polly::Converters::VoiceOrigin

    # The status of a custom voice. Voices that Amazon Polly provides don't
    # include this field. The status is one of the following:
    #
    # pending
    #
    # Amazon Polly is creating the voice.
    #
    # active
    #
    # The voice is ready for speech synthesis.
    #
    # failed
    #
    # Amazon Polly couldn't create the voice. `StatusReason` describes why.
    member status : (AWS::Polly::VoiceStatus | ::String), "Status", converter: AWS::Polly::Converters::VoiceStatus

    # Additional information about the status of a custom voice. When the
    # status is `failed`, this field describes why Amazon Polly couldn't
    # create the voice.
    member status_reason : ::String, "StatusReason"

    # Additional codes for languages available for the specified voice in
    # addition to its default language.
    #
    # For example, the default language for Aditi is Indian English (en-IN)
    # because it was first used for that language. Since Aditi is bilingual
    # and fluent in both Indian English and Hindi, this parameter would show
    # the code `hi-IN`.
    member additional_language_codes : ::Array((AWS::Polly::LanguageCode | ::String)), "AdditionalLanguageCodes", converter: ::JSON::ArrayConverter(AWS::Polly::Converters::LanguageCode)

    # Specifies which engines (`standard`, `neural`, `long-form` or
    # `generative`) are supported by a given voice.
    member supported_engines : ::Array((AWS::Polly::Engine | ::String)), "SupportedEngines", converter: ::JSON::ArrayConverter(AWS::Polly::Converters::Engine)

    # The data from which you created the custom voice. `CreateVoice` and
    # `GetVoice` return this field. The response doesn't include the audio:
    # a recording that Amazon Polly read from Amazon S3 includes its
    # `S3Url`, and a recording that you passed as `Bytes` has no fields in
    # `Data`.
    member voice_creation_data : AWS::Polly::VoiceCreationData, "VoiceCreationData"

    # The customer managed key that encrypts your custom voice.
    # `CreateVoice` and `GetVoice` return this field if you specified a key
    # in `CreateVoice`.
    member customer_managed_encryption : AWS::Polly::CustomerManagedEncryption, "CustomerManagedEncryption"

    # The date and time when you created the custom voice. Voices that
    # Amazon Polly provides don't include this field.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", gender="
      @gender.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", language_name="
      @language_name.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", origin="
      @origin.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", additional_language_codes="
      @additional_language_codes.inspect(io)
      io << ", supported_engines="
      @supported_engines.inspect(io)
      io << ", voice_creation_data="
      io << "[REDACTED]"
      io << ", customer_managed_encryption="
      @customer_managed_encryption.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ">"
    end
  end

  # The audio that you provide to create a custom voice.
  class VoiceCreationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The recordings of the speaker. Each recording specifies its audio
    # format and its audio source.
    member recordings : ::Array(AWS::Polly::Recording), "Recordings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recordings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Polly::VoiceId, VoiceId,
    {Aditi, "Aditi", ""},
    {Amy, "Amy", ""},
    {Astrid, "Astrid", ""},
    {Bianca, "Bianca", ""},
    {Brian, "Brian", ""},
    {Camila, "Camila", ""},
    {Carla, "Carla", ""},
    {Carmen, "Carmen", ""},
    {Celine, "Celine", ""},
    {Chantal, "Chantal", ""},
    {Conchita, "Conchita", ""},
    {Cristiano, "Cristiano", ""},
    {Dora, "Dora", ""},
    {Emma, "Emma", ""},
    {Enrique, "Enrique", ""},
    {Ewa, "Ewa", ""},
    {Filiz, "Filiz", ""},
    {Gabrielle, "Gabrielle", ""},
    {Geraint, "Geraint", ""},
    {Giorgio, "Giorgio", ""},
    {Gwyneth, "Gwyneth", ""},
    {Hans, "Hans", ""},
    {Ines, "Ines", ""},
    {Ivy, "Ivy", ""},
    {Jacek, "Jacek", ""},
    {Jan, "Jan", ""},
    {Joanna, "Joanna", ""},
    {Joey, "Joey", ""},
    {Justin, "Justin", ""},
    {Karl, "Karl", ""},
    {Kendra, "Kendra", ""},
    {Kevin, "Kevin", ""},
    {Kimberly, "Kimberly", ""},
    {Lea, "Lea", ""},
    {Liv, "Liv", ""},
    {Lotte, "Lotte", ""},
    {Lucia, "Lucia", ""},
    {Lupe, "Lupe", ""},
    {Mads, "Mads", ""},
    {Maja, "Maja", ""},
    {Marlene, "Marlene", ""},
    {Mathieu, "Mathieu", ""},
    {Matthew, "Matthew", ""},
    {Maxim, "Maxim", ""},
    {Mia, "Mia", ""},
    {Miguel, "Miguel", ""},
    {Mizuki, "Mizuki", ""},
    {Naja, "Naja", ""},
    {Nicole, "Nicole", ""},
    {Olivia, "Olivia", ""},
    {Penelope, "Penelope", ""},
    {Raveena, "Raveena", ""},
    {Ricardo, "Ricardo", ""},
    {Ruben, "Ruben", ""},
    {Russell, "Russell", ""},
    {Salli, "Salli", ""},
    {Seoyeon, "Seoyeon", ""},
    {Takumi, "Takumi", ""},
    {Tatyana, "Tatyana", ""},
    {Vicki, "Vicki", ""},
    {Vitoria, "Vitoria", ""},
    {Zeina, "Zeina", ""},
    {Zhiyu, "Zhiyu", ""},
    {Aria, "Aria", ""},
    {Ayanda, "Ayanda", ""},
    {Arlet, "Arlet", ""},
    {Hannah, "Hannah", ""},
    {Arthur, "Arthur", ""},
    {Daniel, "Daniel", ""},
    {Liam, "Liam", ""},
    {Pedro, "Pedro", ""},
    {Kajal, "Kajal", ""},
    {Hiujin, "Hiujin", ""},
    {Laura, "Laura", ""},
    {Elin, "Elin", ""},
    {Ida, "Ida", ""},
    {Suvi, "Suvi", ""},
    {Ola, "Ola", ""},
    {Hala, "Hala", ""},
    {Andres, "Andres", ""},
    {Sergio, "Sergio", ""},
    {Remi, "Remi", ""},
    {Adriano, "Adriano", ""},
    {Thiago, "Thiago", ""},
    {Ruth, "Ruth", ""},
    {Stephen, "Stephen", ""},
    {Kazuha, "Kazuha", ""},
    {Tomoko, "Tomoko", ""},
    {Niamh, "Niamh", ""},
    {Sofie, "Sofie", ""},
    {Lisa, "Lisa", ""},
    {Isabelle, "Isabelle", ""},
    {Zayd, "Zayd", ""},
    {Danielle, "Danielle", ""},
    {Gregory, "Gregory", ""},
    {Burcu, "Burcu", ""},
    {Jitka, "Jitka", ""},
    {Sabrina, "Sabrina", ""},
    {Jasmine, "Jasmine", ""},
    {Jihye, "Jihye", ""},
    {Ambre, "Ambre", ""},
    {Beatrice, "Beatrice", ""},
    {Florian, "Florian", ""},
    {Lennart, "Lennart", ""},
    {Lorenzo, "Lorenzo", ""},
    {Tiffany, "Tiffany", ""},
    {Arjun, "Arjun", ""},
    {Carlos, "Carlos", ""},
    {Carolina, "Carolina", ""},
    {Curtis, "Curtis", ""},
    {Hyunduk, "Hyunduk", ""},
    {Kenneth, "Kenneth", ""},
    {Kiara, "Kiara", ""},
    {Leo, "Leo", ""},
    {Nate, "Nate", ""},
    {Tina, "Tina", ""},
    {Gergely, "Gergely", ""},
    {Kieran, "Kieran", ""},
    {Lubomir, "Lubomir", ""},
    {Maitane, "Maitane", ""},
    {Nick, "Nick", ""},
    {Sadie, "Sadie", ""},
    {Spencer, "Spencer", ""},
    {Tereixa, "Tereixa", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Polly::VoiceOrigin, VoiceOrigin,
    {Aws, "aws", ""},
    {Customer, "customer", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Polly::VoiceStatus, VoiceStatus,
    {Pending, "pending", ""},
    {Active, "active", ""},
    {Failed, "failed", ""},
  )
end
