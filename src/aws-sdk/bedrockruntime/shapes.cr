require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BedrockRuntime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is denied because you do not have sufficient permissions to
  # perform the requested action. For troubleshooting this error, see
  # [AccessDeniedException](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-access-denied)
  # in the Amazon Bedrock User Guide
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The model must request at least one tool (no text is generated). For
  # example, `{"any" : {}}`. For more information, see [Call a tool with the
  # Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  class AnyToolChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Details about the specific guardrail that was applied during this
  # assessment, including its identifier, version, ARN, origin, and
  # ownership information.
  class AppliedGuardrailDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the guardrail that was applied.
    member guardrail_id : ::String, "guardrailId"

    # The version of the guardrail that was applied.
    member guardrail_version : ::String, "guardrailVersion"

    # The ARN of the guardrail that was applied.
    member guardrail_arn : ::String, "guardrailArn"

    # The origin of how the guardrail was applied. This can be either
    # requested at the API level or enforced at the account or organization
    # level as a default guardrail.
    member guardrail_origin : ::Array((AWS::BedrockRuntime::GuardrailOrigin | ::String)), "guardrailOrigin", converter: ::JSON::ArrayConverter(AWS::BedrockRuntime::Converters::GuardrailOrigin)

    # The ownership type of the guardrail, indicating whether it is owned by
    # the requesting account or is a cross-account guardrail shared from
    # another AWS account.
    member guardrail_ownership : (AWS::BedrockRuntime::GuardrailOwnership | ::String), "guardrailOwnership", converter: AWS::BedrockRuntime::Converters::GuardrailOwnership

    define_shape_methods
  end

  class ApplyGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The guardrail identifier used in the request to apply the guardrail.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "guardrailIdentifier"}

    # **Required.**
    # The guardrail version used in the request to apply the guardrail.
    member guardrail_version : ::String, "guardrailVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "guardrailVersion"}

    # **Required.**
    # The source of data used in the request to apply the guardrail.
    member source : (AWS::BedrockRuntime::GuardrailContentSource | ::String), "source", converter: AWS::BedrockRuntime::Converters::GuardrailContentSource, required: true

    # **Required.**
    # The content details used in the request to apply the guardrail.
    member content : ::Array(AWS::BedrockRuntime::GuardrailContentBlock::Type), "content", converter: AWS::BedrockRuntime::GuardrailContentBlock::JSONArrayConverter, required: true

    # Specifies the scope of the output that you get in the response. Set to
    # `FULL` to return the entire output, including any detected and
    # non-detected entries in the response for enhanced debugging.
    #
    # Note that the full output scope doesn't apply to word filters or regex
    # in sensitive information filters. It does apply to all other filtering
    # policies, including sensitive information with filters that can detect
    # personally identifiable information (PII).
    member output_scope : (AWS::BedrockRuntime::GuardrailOutputScope | ::String), "outputScope", converter: AWS::BedrockRuntime::Converters::GuardrailOutputScope

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " guardrail_identifier="
      @guardrail_identifier.inspect(io)
      io << ", guardrail_version="
      @guardrail_version.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", output_scope="
      @output_scope.inspect(io)
      io << ">"
    end
  end

  class ApplyGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The usage details in the response from the guardrail.
    member usage : AWS::BedrockRuntime::GuardrailUsage, "usage", required: true

    # **Required.**
    # The action taken in the response from the guardrail.
    member action : (AWS::BedrockRuntime::GuardrailAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailAction, required: true

    # **Required.**
    # The output details in the response from the guardrail.
    member outputs : ::Array(AWS::BedrockRuntime::GuardrailOutputContent), "outputs", required: true

    # **Required.**
    # The assessment details in the response from the guardrail.
    member assessments : ::Array(AWS::BedrockRuntime::GuardrailAssessment), "assessments", required: true

    # The reason for the action taken when harmful content is detected.
    member action_reason : ::String, "actionReason"

    # The guardrail coverage details in the apply guardrail response.
    member guardrail_coverage : AWS::BedrockRuntime::GuardrailCoverage, "guardrailCoverage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " usage="
      @usage.inspect(io)
      io << ", action="
      @action.inspect(io)
      io << ", outputs="
      @outputs.inspect(io)
      io << ", assessments="
      io << "[REDACTED]"
      io << ", action_reason="
      @action_reason.inspect(io)
      io << ", guardrail_coverage="
      @guardrail_coverage.inspect(io)
      io << ">"
    end
  end

  # Asynchronous invocation output data settings.
  module AsyncInvokeOutputDataConfig
    module Readers
      define_variant_readers(
        {as_s3_output_data_config, Variants::S3OutputDataConfig, AWS::BedrockRuntime::AsyncInvokeS3OutputDataConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A storage location for the output data in an S3 bucket
      class S3OutputDataConfig
        getter value : AWS::BedrockRuntime::AsyncInvokeS3OutputDataConfig

        def initialize(@value : AWS::BedrockRuntime::AsyncInvokeS3OutputDataConfig)
        end

        include Readers
        override_variant_reader(as_s3_output_data_config, AWS::BedrockRuntime::AsyncInvokeS3OutputDataConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::AsyncInvokeS3OutputDataConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3OutputDataConfig | Unknown

    define_variant_factories(
      {s3_output_data_config, S3OutputDataConfig, AWS::BedrockRuntime::AsyncInvokeS3OutputDataConfig},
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
                 when "s3OutputDataConfig" then Variants::S3OutputDataConfig.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AsyncInvokeOutputDataConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AsyncInvokeOutputDataConfig",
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
              in Variants::S3OutputDataConfig then "s3OutputDataConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::AsyncInvokeOutputDataConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::AsyncInvokeOutputDataConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::AsyncInvokeOutputDataConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::AsyncInvokeOutputDataConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::AsyncInvokeOutputDataConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Asynchronous invocation output data settings.
  class AsyncInvokeS3OutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object URI starting with `s3://`.
    member s3_uri : ::String, "s3Uri", required: true

    # A KMS encryption key ID.
    member kms_key_id : ::String, "kmsKeyId"

    # If the bucket belongs to another AWS account, specify that account's
    # ID.
    member bucket_owner : ::String, "bucketOwner"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::AsyncInvokeStatus, AsyncInvokeStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # A summary of an asynchronous invocation.
  class AsyncInvokeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The invocation's ARN.
    member invocation_arn : ::String, "invocationArn", required: true

    # **Required.**
    # The invoked model's ARN.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # When the invocation was submitted.
    member submit_time : ::Time, "submitTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The invocation's output data settings.
    member output_data_config : AWS::BedrockRuntime::AsyncInvokeOutputDataConfig::Type, "outputDataConfig", converter: AWS::BedrockRuntime::AsyncInvokeOutputDataConfig, required: true

    # The invocation's idempotency token.
    member client_request_token : ::String, "clientRequestToken"

    # The invocation's status.
    member status : (AWS::BedrockRuntime::AsyncInvokeStatus | ::String), "status", converter: AWS::BedrockRuntime::Converters::AsyncInvokeStatus

    # An error message.
    member failure_message : ::String, "failureMessage"

    # When the invocation was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # When the invocation ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_arn="
      @invocation_arn.inspect(io)
      io << ", model_arn="
      @model_arn.inspect(io)
      io << ", submit_time="
      @submit_time.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", failure_message="
      io << "[REDACTED]"
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ">"
    end
  end

  # An audio content block that contains audio data in various supported
  # formats.
  class AudioBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the audio data, such as MP3, WAV, FLAC, or other
    # supported audio formats.
    member format : (AWS::BedrockRuntime::AudioFormat | ::String), "format", converter: AWS::BedrockRuntime::Converters::AudioFormat, required: true

    # **Required.**
    # The source of the audio data, which can be provided as raw bytes or an
    # S3 location.
    member source : AWS::BedrockRuntime::AudioSource::Type, "source", converter: AWS::BedrockRuntime::AudioSource, required: true

    # Error information if the audio block could not be processed or
    # contains invalid data.
    member error : AWS::BedrockRuntime::ErrorBlock, "error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " format="
      @format.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::AudioFormat, AudioFormat,
    {Mp3, "mp3", ""},
    {Opus, "opus", ""},
    {Wav, "wav", ""},
    {Aac, "aac", ""},
    {Flac, "flac", ""},
    {Mp4, "mp4", ""},
    {Ogg, "ogg", ""},
    {Mkv, "mkv", ""},
    {Mka, "mka", ""},
    {XAac, "x-aac", ""},
    {M4A, "m4a", ""},
    {Mpeg, "mpeg", ""},
    {Mpga, "mpga", ""},
    {Pcm, "pcm", ""},
    {Webm, "webm", ""},
  )

  # The source of audio data, which can be provided either as raw bytes or a
  # reference to an S3 location.
  module AudioSource
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
        {as_s3_location, Variants::S3Location, AWS::BedrockRuntime::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Audio data encoded in base64.
      class Bytes_
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # A reference to audio data stored in an Amazon S3 bucket. To see which
      # models support S3 uploads, see [Supported models and features for
      # Converse](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference-supported-models-features.html).
      class S3Location
        getter value : AWS::BedrockRuntime::S3Location

        def initialize(@value : AWS::BedrockRuntime::S3Location)
        end

        include Readers
        override_variant_reader(as_s3_location, AWS::BedrockRuntime::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Variants::S3Location | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
      {s3_location, S3Location, AWS::BedrockRuntime::S3Location},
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
                 when "bytes"      then Variants::Bytes_.new(pull)
                 when "s3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AudioSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AudioSource",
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
              in Variants::Bytes_     then "bytes"
              in Variants::S3Location then "s3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::AudioSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::AudioSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::AudioSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::AudioSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::AudioSource.to_json(__v, json) } }
        end
      end
    end
  end

  # The Model automatically decides if a tool should be called or whether to
  # generate text instead. For example, `{"auto" : {}}`. For more
  # information, see [Call a tool with the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide
  class AutoToolChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Payload content for the bidirectional input. The input is an audio
  # stream.
  class BidirectionalInputPayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The audio content for the bidirectional input.
    member bytes : ::Bytes, "bytes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output from the bidirectional stream. The output is speech and a text
  # transcription.
  class BidirectionalOutputPayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The speech output of the bidirectional stream.
    member bytes : ::Bytes, "bytes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Cache creation metrics for a specific TTL duration
  class CacheDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # TTL duration for these cached tokens
    member ttl : (AWS::BedrockRuntime::CacheTTL | ::String), "ttl", converter: AWS::BedrockRuntime::Converters::CacheTTL, required: true

    # **Required.**
    # Number of tokens written to cache with this TTL (cache creation
    # tokens)
    member input_tokens : ::Int32, "inputTokens", required: true

    define_shape_methods
  end

  # Defines a section of content to be cached for reuse in subsequent API
  # calls.
  class CachePointBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the type of cache point within the CachePointBlock.
    member type_ : (AWS::BedrockRuntime::CachePointType | ::String), "type", converter: AWS::BedrockRuntime::Converters::CachePointType, required: true

    # Optional TTL duration for cache entries. When specified, enables
    # extended TTL caching with the specified duration. When omitted, uses
    # `type` value for caching behavior.
    member ttl : (AWS::BedrockRuntime::CacheTTL | ::String), "ttl", converter: AWS::BedrockRuntime::Converters::CacheTTL

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::CachePointType, CachePointType,
    {Default, "default", ""},
  )

  # Time-to-live duration for ephemeral cache entries
  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::CacheTTL, CacheTTL,
    {FiveMinutes, "5m", ""},
    {OneHour, "1h", ""},
  )

  # Contains information about a citation that references a specific source
  # document. Citations provide traceability between the model's generated
  # response and the source documents that informed that response.
  class Citation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title or identifier of the source document being cited.
    member title : ::String, "title"

    # The source from the original search result that provided the cited
    # content.
    member source : ::String, "source"

    # The specific content from the source document that was referenced or
    # cited in the generated response.
    member source_content : ::Array(AWS::BedrockRuntime::CitationSourceContent::Type), "sourceContent", converter: AWS::BedrockRuntime::CitationSourceContent::JSONArrayConverter

    # The precise location within the source document where the cited
    # content can be found, including character positions, page numbers, or
    # chunk identifiers.
    member location : AWS::BedrockRuntime::CitationLocation::Type, "location", converter: AWS::BedrockRuntime::CitationLocation

    define_shape_methods
  end

  # Contains the generated text content that corresponds to or is supported by
  # a citation from a source document.
  module CitationGeneratedContent
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text content that was generated by the model and is supported by
      # the associated citation.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Unknown

    define_variant_factories(
      {text, Text, ::String},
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
                 when "text" then Variants::Text.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CitationGeneratedContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CitationGeneratedContent",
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
              in Variants::Text then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::CitationGeneratedContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::CitationGeneratedContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::CitationGeneratedContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::CitationGeneratedContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::CitationGeneratedContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the precise location within a source document where cited
  # content can be found. This can include character-level positions, page
  # numbers, or document chunks depending on the document type and indexing
  # method.
  module CitationLocation
    module Readers
      define_variant_readers(
        {as_web, Variants::Web, AWS::BedrockRuntime::WebLocation},
        {as_document_char, Variants::DocumentChar, AWS::BedrockRuntime::DocumentCharLocation},
        {as_document_page, Variants::DocumentPage, AWS::BedrockRuntime::DocumentPageLocation},
        {as_document_chunk, Variants::DocumentChunk, AWS::BedrockRuntime::DocumentChunkLocation},
        {as_search_result_location, Variants::SearchResultLocation, AWS::BedrockRuntime::SearchResultLocation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The web URL that was cited for this reference.
      class Web
        getter value : AWS::BedrockRuntime::WebLocation

        def initialize(@value : AWS::BedrockRuntime::WebLocation)
        end

        include Readers
        override_variant_reader(as_web, AWS::BedrockRuntime::WebLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::WebLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The character-level location within the document where the cited
      # content is found.
      class DocumentChar
        getter value : AWS::BedrockRuntime::DocumentCharLocation

        def initialize(@value : AWS::BedrockRuntime::DocumentCharLocation)
        end

        include Readers
        override_variant_reader(as_document_char, AWS::BedrockRuntime::DocumentCharLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::DocumentCharLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The page-level location within the document where the cited content is
      # found.
      class DocumentPage
        getter value : AWS::BedrockRuntime::DocumentPageLocation

        def initialize(@value : AWS::BedrockRuntime::DocumentPageLocation)
        end

        include Readers
        override_variant_reader(as_document_page, AWS::BedrockRuntime::DocumentPageLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::DocumentPageLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The chunk-level location within the document where the cited content
      # is found, typically used for documents that have been segmented into
      # logical chunks.
      class DocumentChunk
        getter value : AWS::BedrockRuntime::DocumentChunkLocation

        def initialize(@value : AWS::BedrockRuntime::DocumentChunkLocation)
        end

        include Readers
        override_variant_reader(as_document_chunk, AWS::BedrockRuntime::DocumentChunkLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::DocumentChunkLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The search result location where the cited content is found, including
      # the search result index and block positions within the content array.
      class SearchResultLocation
        getter value : AWS::BedrockRuntime::SearchResultLocation

        def initialize(@value : AWS::BedrockRuntime::SearchResultLocation)
        end

        include Readers
        override_variant_reader(as_search_result_location, AWS::BedrockRuntime::SearchResultLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::SearchResultLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Web | Variants::DocumentChar | Variants::DocumentPage | Variants::DocumentChunk | Variants::SearchResultLocation | Unknown

    define_variant_factories(
      {web, Web, AWS::BedrockRuntime::WebLocation},
      {document_char, DocumentChar, AWS::BedrockRuntime::DocumentCharLocation},
      {document_page, DocumentPage, AWS::BedrockRuntime::DocumentPageLocation},
      {document_chunk, DocumentChunk, AWS::BedrockRuntime::DocumentChunkLocation},
      {search_result_location, SearchResultLocation, AWS::BedrockRuntime::SearchResultLocation},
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
                 when "web"                  then Variants::Web.new(pull)
                 when "documentChar"         then Variants::DocumentChar.new(pull)
                 when "documentPage"         then Variants::DocumentPage.new(pull)
                 when "documentChunk"        then Variants::DocumentChunk.new(pull)
                 when "searchResultLocation" then Variants::SearchResultLocation.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CitationLocation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CitationLocation",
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
              in Variants::Web                  then "web"
              in Variants::DocumentChar         then "documentChar"
              in Variants::DocumentPage         then "documentPage"
              in Variants::DocumentChunk        then "documentChunk"
              in Variants::SearchResultLocation then "searchResultLocation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::CitationLocation::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::CitationLocation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::CitationLocation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::CitationLocation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::CitationLocation.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the actual text content from a source document that is being
  # cited or referenced in the model's response.
  module CitationSourceContent
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text content from the source document that is being cited.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Unknown

    define_variant_factories(
      {text, Text, ::String},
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
                 when "text" then Variants::Text.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CitationSourceContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CitationSourceContent",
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
              in Variants::Text then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::CitationSourceContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::CitationSourceContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::CitationSourceContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::CitationSourceContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::CitationSourceContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains incremental updates to the source content text during streaming
  # responses, allowing clients to build up the cited content progressively.
  class CitationSourceContentDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An incremental update to the text content from the source document
    # that is being cited.
    member text : ::String, "text"

    define_shape_methods
  end

  # Configuration settings for enabling and controlling document citations
  # in Converse API responses. When enabled, the model can include citation
  # information that links generated content back to specific source
  # documents.
  class CitationsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether citations from the selected document should be used
    # in the model's response. When set to true, the model can generate
    # citations that reference the source documents used to inform the
    # response.
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  # A content block that contains both generated text and associated
  # citation information. This block type is returned when document
  # citations are enabled, providing traceability between the generated
  # content and the source documents that informed the response.
  class CitationsContentBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The generated content that is supported by the associated citations.
    member content : ::Array(AWS::BedrockRuntime::CitationGeneratedContent::Type), "content", converter: AWS::BedrockRuntime::CitationGeneratedContent::JSONArrayConverter

    # An array of citations that reference the source documents used to
    # generate the associated content.
    member citations : ::Array(AWS::BedrockRuntime::Citation), "citations"

    define_shape_methods
  end

  # Contains incremental updates to citation information during streaming
  # responses. This allows clients to build up citation data progressively
  # as the response is generated.
  class CitationsDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title or identifier of the source document being cited.
    member title : ::String, "title"

    # The source from the original search result that provided the cited
    # content.
    member source : ::String, "source"

    # The specific content from the source document that was referenced or
    # cited in the generated response.
    member source_content : ::Array(AWS::BedrockRuntime::CitationSourceContentDelta), "sourceContent"

    # Specifies the precise location within a source document where cited
    # content can be found. This can include character-level positions, page
    # numbers, or document chunks depending on the document type and
    # indexing method.
    member location : AWS::BedrockRuntime::CitationLocation::Type, "location", converter: AWS::BedrockRuntime::CitationLocation

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Error occurred because of a conflict while performing an operation.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # A block of content for a message that you pass to, or receive from, a
  # model with the
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
  # or
  # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)
  # API operations.
  module ContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_image, Variants::Image, AWS::BedrockRuntime::ImageBlock},
        {as_document, Variants::Document, AWS::BedrockRuntime::DocumentBlock},
        {as_video, Variants::Video, AWS::BedrockRuntime::VideoBlock},
        {as_audio, Variants::Audio, AWS::BedrockRuntime::AudioBlock},
        {as_tool_use, Variants::ToolUse, AWS::BedrockRuntime::ToolUseBlock},
        {as_tool_result, Variants::ToolResult, AWS::BedrockRuntime::ToolResultBlock},
        {as_guard_content, Variants::GuardContent, AWS::BedrockRuntime::GuardrailConverseContentBlock::Type},
        {as_cache_point, Variants::CachePoint, AWS::BedrockRuntime::CachePointBlock},
        {as_reasoning_content, Variants::ReasoningContent, AWS::BedrockRuntime::ReasoningContentBlock::Type},
        {as_citations_content, Variants::CitationsContent, AWS::BedrockRuntime::CitationsContentBlock},
        {as_search_result, Variants::SearchResult, AWS::BedrockRuntime::SearchResultBlock},
        {as_tool_addition, Variants::ToolAddition, AWS::BedrockRuntime::ToolAdditionBlock},
        {as_tool_removal, Variants::ToolRemoval, AWS::BedrockRuntime::ToolRemovalBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Text to include in the message.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Image to include in the message.
      #
      # **Note:**
      #
      # This field is only supported by Anthropic Claude 3 models.
      class Image
        getter value : AWS::BedrockRuntime::ImageBlock

        def initialize(@value : AWS::BedrockRuntime::ImageBlock)
        end

        include Readers
        override_variant_reader(as_image, AWS::BedrockRuntime::ImageBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ImageBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A document to include in the message.
      class Document
        getter value : AWS::BedrockRuntime::DocumentBlock

        def initialize(@value : AWS::BedrockRuntime::DocumentBlock)
        end

        include Readers
        override_variant_reader(as_document, AWS::BedrockRuntime::DocumentBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::DocumentBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Video to include in the message.
      class Video
        getter value : AWS::BedrockRuntime::VideoBlock

        def initialize(@value : AWS::BedrockRuntime::VideoBlock)
        end

        include Readers
        override_variant_reader(as_video, AWS::BedrockRuntime::VideoBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::VideoBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An audio content block containing audio data in the conversation.
      class Audio
        getter value : AWS::BedrockRuntime::AudioBlock

        def initialize(@value : AWS::BedrockRuntime::AudioBlock)
        end

        include Readers
        override_variant_reader(as_audio, AWS::BedrockRuntime::AudioBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::AudioBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a tool use request from a model.
      class ToolUse
        getter value : AWS::BedrockRuntime::ToolUseBlock

        def initialize(@value : AWS::BedrockRuntime::ToolUseBlock)
        end

        include Readers
        override_variant_reader(as_tool_use, AWS::BedrockRuntime::ToolUseBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolUseBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result for a tool request that a model makes.
      class ToolResult
        getter value : AWS::BedrockRuntime::ToolResultBlock

        def initialize(@value : AWS::BedrockRuntime::ToolResultBlock)
        end

        include Readers
        override_variant_reader(as_tool_result, AWS::BedrockRuntime::ToolResultBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolResultBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the content to assess with the guardrail. If you don't
      # specify `guardContent` in a call to the Converse API, the guardrail
      # (if passed in the Converse API) assesses the entire message.
      #
      # For more information, see *Use a guardrail with the Converse API* in
      # the *Amazon Bedrock User Guide*.
      class GuardContent
        getter value : AWS::BedrockRuntime::GuardrailConverseContentBlock::Type

        def initialize(@value : AWS::BedrockRuntime::GuardrailConverseContentBlock::Type)
        end

        include Readers
        override_variant_reader(as_guard_content, AWS::BedrockRuntime::GuardrailConverseContentBlock::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailConverseContentBlock.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockRuntime::GuardrailConverseContentBlock.to_json(value, json)
        end
      end

      # CachePoint to include in the message.
      class CachePoint
        getter value : AWS::BedrockRuntime::CachePointBlock

        def initialize(@value : AWS::BedrockRuntime::CachePointBlock)
        end

        include Readers
        override_variant_reader(as_cache_point, AWS::BedrockRuntime::CachePointBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::CachePointBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains content regarding the reasoning that is carried out by the
      # model. Reasoning refers to a Chain of Thought (CoT) that the model
      # generates to enhance the accuracy of its final response.
      class ReasoningContent
        getter value : AWS::BedrockRuntime::ReasoningContentBlock::Type

        def initialize(@value : AWS::BedrockRuntime::ReasoningContentBlock::Type)
        end

        include Readers
        override_variant_reader(as_reasoning_content, AWS::BedrockRuntime::ReasoningContentBlock::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ReasoningContentBlock.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockRuntime::ReasoningContentBlock.to_json(value, json)
        end
      end

      # A content block that contains both generated text and associated
      # citation information, providing traceability between the response and
      # source documents.
      class CitationsContent
        getter value : AWS::BedrockRuntime::CitationsContentBlock

        def initialize(@value : AWS::BedrockRuntime::CitationsContentBlock)
        end

        include Readers
        override_variant_reader(as_citations_content, AWS::BedrockRuntime::CitationsContentBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::CitationsContentBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Search result to include in the message.
      class SearchResult
        getter value : AWS::BedrockRuntime::SearchResultBlock

        def initialize(@value : AWS::BedrockRuntime::SearchResultBlock)
        end

        include Readers
        override_variant_reader(as_search_result, AWS::BedrockRuntime::SearchResultBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::SearchResultBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ToolAddition
        getter value : AWS::BedrockRuntime::ToolAdditionBlock

        def initialize(@value : AWS::BedrockRuntime::ToolAdditionBlock)
        end

        include Readers
        override_variant_reader(as_tool_addition, AWS::BedrockRuntime::ToolAdditionBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolAdditionBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ToolRemoval
        getter value : AWS::BedrockRuntime::ToolRemovalBlock

        def initialize(@value : AWS::BedrockRuntime::ToolRemovalBlock)
        end

        include Readers
        override_variant_reader(as_tool_removal, AWS::BedrockRuntime::ToolRemovalBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolRemovalBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Image | Variants::Document | Variants::Video | Variants::Audio | Variants::ToolUse | Variants::ToolResult | Variants::GuardContent | Variants::CachePoint | Variants::ReasoningContent | Variants::CitationsContent | Variants::SearchResult | Variants::ToolAddition | Variants::ToolRemoval | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {image, Image, AWS::BedrockRuntime::ImageBlock},
      {document, Document, AWS::BedrockRuntime::DocumentBlock},
      {video, Video, AWS::BedrockRuntime::VideoBlock},
      {audio, Audio, AWS::BedrockRuntime::AudioBlock},
      {tool_use, ToolUse, AWS::BedrockRuntime::ToolUseBlock},
      {tool_result, ToolResult, AWS::BedrockRuntime::ToolResultBlock},
      {guard_content, GuardContent, AWS::BedrockRuntime::GuardrailConverseContentBlock::Type},
      {cache_point, CachePoint, AWS::BedrockRuntime::CachePointBlock},
      {reasoning_content, ReasoningContent, AWS::BedrockRuntime::ReasoningContentBlock::Type},
      {citations_content, CitationsContent, AWS::BedrockRuntime::CitationsContentBlock},
      {search_result, SearchResult, AWS::BedrockRuntime::SearchResultBlock},
      {tool_addition, ToolAddition, AWS::BedrockRuntime::ToolAdditionBlock},
      {tool_removal, ToolRemoval, AWS::BedrockRuntime::ToolRemovalBlock},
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
                 when "text"             then Variants::Text.new(pull)
                 when "image"            then Variants::Image.new(pull)
                 when "document"         then Variants::Document.new(pull)
                 when "video"            then Variants::Video.new(pull)
                 when "audio"            then Variants::Audio.new(pull)
                 when "toolUse"          then Variants::ToolUse.new(pull)
                 when "toolResult"       then Variants::ToolResult.new(pull)
                 when "guardContent"     then Variants::GuardContent.new(pull)
                 when "cachePoint"       then Variants::CachePoint.new(pull)
                 when "reasoningContent" then Variants::ReasoningContent.new(pull)
                 when "citationsContent" then Variants::CitationsContent.new(pull)
                 when "searchResult"     then Variants::SearchResult.new(pull)
                 when "toolAddition"     then Variants::ToolAddition.new(pull)
                 when "toolRemoval"      then Variants::ToolRemoval.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentBlock",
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
              in Variants::Text             then "text"
              in Variants::Image            then "image"
              in Variants::Document         then "document"
              in Variants::Video            then "video"
              in Variants::Audio            then "audio"
              in Variants::ToolUse          then "toolUse"
              in Variants::ToolResult       then "toolResult"
              in Variants::GuardContent     then "guardContent"
              in Variants::CachePoint       then "cachePoint"
              in Variants::ReasoningContent then "reasoningContent"
              in Variants::CitationsContent then "citationsContent"
              in Variants::SearchResult     then "searchResult"
              in Variants::ToolAddition     then "toolAddition"
              in Variants::ToolRemoval      then "toolRemoval"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # A block of content in a streaming response.
  module ContentBlockDelta
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_tool_use, Variants::ToolUse, AWS::BedrockRuntime::ToolUseBlockDelta},
        {as_tool_result, Variants::ToolResult, ::Array(AWS::BedrockRuntime::ToolResultBlockDelta::Type)},
        {as_reasoning_content, Variants::ReasoningContent, AWS::BedrockRuntime::ReasoningContentBlockDelta::Type},
        {as_citation, Variants::Citation, AWS::BedrockRuntime::CitationsDelta},
        {as_image, Variants::Image, AWS::BedrockRuntime::ImageBlockDelta},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content text.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a tool that the model is requesting to use.
      class ToolUse
        getter value : AWS::BedrockRuntime::ToolUseBlockDelta

        def initialize(@value : AWS::BedrockRuntime::ToolUseBlockDelta)
        end

        include Readers
        override_variant_reader(as_tool_use, AWS::BedrockRuntime::ToolUseBlockDelta)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolUseBlockDelta.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An incremental update that contains the results from a tool call.
      class ToolResult
        getter value : ::Array(AWS::BedrockRuntime::ToolResultBlockDelta::Type)

        def initialize(@value : ::Array(AWS::BedrockRuntime::ToolResultBlockDelta::Type))
        end

        include Readers
        override_variant_reader(as_tool_result, ::Array(AWS::BedrockRuntime::ToolResultBlockDelta::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockRuntime::ToolResultBlockDelta::Type
          pull.read_array { arr << AWS::BedrockRuntime::ToolResultBlockDelta.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockRuntime::ToolResultBlockDelta::JSONArrayConverter.to_json(value, json)
        end
      end

      # Contains content regarding the reasoning that is carried out by the
      # model. Reasoning refers to a Chain of Thought (CoT) that the model
      # generates to enhance the accuracy of its final response.
      class ReasoningContent
        getter value : AWS::BedrockRuntime::ReasoningContentBlockDelta::Type

        def initialize(@value : AWS::BedrockRuntime::ReasoningContentBlockDelta::Type)
        end

        include Readers
        override_variant_reader(as_reasoning_content, AWS::BedrockRuntime::ReasoningContentBlockDelta::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ReasoningContentBlockDelta.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockRuntime::ReasoningContentBlockDelta.to_json(value, json)
        end
      end

      # Incremental citation information that is streamed as part of the
      # response generation process.
      class Citation
        getter value : AWS::BedrockRuntime::CitationsDelta

        def initialize(@value : AWS::BedrockRuntime::CitationsDelta)
        end

        include Readers
        override_variant_reader(as_citation, AWS::BedrockRuntime::CitationsDelta)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::CitationsDelta.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A streaming delta event containing incremental image data.
      class Image
        getter value : AWS::BedrockRuntime::ImageBlockDelta

        def initialize(@value : AWS::BedrockRuntime::ImageBlockDelta)
        end

        include Readers
        override_variant_reader(as_image, AWS::BedrockRuntime::ImageBlockDelta)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ImageBlockDelta.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ToolUse | Variants::ToolResult | Variants::ReasoningContent | Variants::Citation | Variants::Image | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {tool_use, ToolUse, AWS::BedrockRuntime::ToolUseBlockDelta},
      {tool_result, ToolResult, ::Array(AWS::BedrockRuntime::ToolResultBlockDelta::Type)},
      {reasoning_content, ReasoningContent, AWS::BedrockRuntime::ReasoningContentBlockDelta::Type},
      {citation, Citation, AWS::BedrockRuntime::CitationsDelta},
      {image, Image, AWS::BedrockRuntime::ImageBlockDelta},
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
                 when "text"             then Variants::Text.new(pull)
                 when "toolUse"          then Variants::ToolUse.new(pull)
                 when "toolResult"       then Variants::ToolResult.new(pull)
                 when "reasoningContent" then Variants::ReasoningContent.new(pull)
                 when "citation"         then Variants::Citation.new(pull)
                 when "image"            then Variants::Image.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentBlockDelta",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentBlockDelta",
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
              in Variants::Text             then "text"
              in Variants::ToolUse          then "toolUse"
              in Variants::ToolResult       then "toolResult"
              in Variants::ReasoningContent then "reasoningContent"
              in Variants::Citation         then "citation"
              in Variants::Image            then "image"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ContentBlockDelta::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ContentBlockDelta.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ContentBlockDelta.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ContentBlockDelta.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ContentBlockDelta.to_json(__v, json) } }
        end
      end
    end
  end

  # The content block delta event.
  class ContentBlockDeltaEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The delta for a content block delta event.
    member delta : AWS::BedrockRuntime::ContentBlockDelta::Type, "delta", converter: AWS::BedrockRuntime::ContentBlockDelta, required: true

    # **Required.**
    # The block index for a content block delta event.
    member content_block_index : ::Int32, "contentBlockIndex", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delta="
      io << "[REDACTED]"
      io << ", content_block_index="
      @content_block_index.inspect(io)
      io << ">"
    end
  end

  # Content block start information.
  module ContentBlockStart
    module Readers
      define_variant_readers(
        {as_tool_use, Variants::ToolUse, AWS::BedrockRuntime::ToolUseBlockStart},
        {as_tool_result, Variants::ToolResult, AWS::BedrockRuntime::ToolResultBlockStart},
        {as_image, Variants::Image, AWS::BedrockRuntime::ImageBlockStart},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a tool that the model is requesting to use.
      class ToolUse
        getter value : AWS::BedrockRuntime::ToolUseBlockStart

        def initialize(@value : AWS::BedrockRuntime::ToolUseBlockStart)
        end

        include Readers
        override_variant_reader(as_tool_use, AWS::BedrockRuntime::ToolUseBlockStart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolUseBlockStart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The
      class ToolResult
        getter value : AWS::BedrockRuntime::ToolResultBlockStart

        def initialize(@value : AWS::BedrockRuntime::ToolResultBlockStart)
        end

        include Readers
        override_variant_reader(as_tool_result, AWS::BedrockRuntime::ToolResultBlockStart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolResultBlockStart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The initial event indicating the start of a streaming image block.
      class Image
        getter value : AWS::BedrockRuntime::ImageBlockStart

        def initialize(@value : AWS::BedrockRuntime::ImageBlockStart)
        end

        include Readers
        override_variant_reader(as_image, AWS::BedrockRuntime::ImageBlockStart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ImageBlockStart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ToolUse | Variants::ToolResult | Variants::Image | Unknown

    define_variant_factories(
      {tool_use, ToolUse, AWS::BedrockRuntime::ToolUseBlockStart},
      {tool_result, ToolResult, AWS::BedrockRuntime::ToolResultBlockStart},
      {image, Image, AWS::BedrockRuntime::ImageBlockStart},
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
                 when "toolUse"    then Variants::ToolUse.new(pull)
                 when "toolResult" then Variants::ToolResult.new(pull)
                 when "image"      then Variants::Image.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentBlockStart",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentBlockStart",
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
              in Variants::ToolUse    then "toolUse"
              in Variants::ToolResult then "toolResult"
              in Variants::Image      then "image"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ContentBlockStart::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ContentBlockStart.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ContentBlockStart.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ContentBlockStart.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ContentBlockStart.to_json(__v, json) } }
        end
      end
    end
  end

  # Content block start event.
  class ContentBlockStartEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Start information about a content block start event.
    member start : AWS::BedrockRuntime::ContentBlockStart::Type, "start", converter: AWS::BedrockRuntime::ContentBlockStart, required: true

    # **Required.**
    # The index for a content block start event.
    member content_block_index : ::Int32, "contentBlockIndex", required: true

    define_shape_methods
  end

  # A content block stop event.
  class ContentBlockStopEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index for a content block.
    member content_block_index : ::Int32, "contentBlockIndex", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::ConversationRole, ConversationRole,
    {User, "user", ""},
    {Assistant, "assistant", ""},
    {System, "system", ""},
  )

  # Metrics for a call to
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html).
  class ConverseMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The latency of the call to `Converse`, in milliseconds.
    member latency_ms : ::Int64, "latencyMs", required: true

    define_shape_methods
  end

  # The output from a call to
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html).
  module ConverseOutput
    module Readers
      define_variant_readers(
        {as_message, Variants::Message, AWS::BedrockRuntime::Message},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The message that the model generates.
      class Message
        getter value : AWS::BedrockRuntime::Message

        def initialize(@value : AWS::BedrockRuntime::Message)
        end

        include Readers
        override_variant_reader(as_message, AWS::BedrockRuntime::Message)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::Message.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Message | Unknown

    define_variant_factories(
      {message, Message, AWS::BedrockRuntime::Message},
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
                 when "message" then Variants::Message.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConverseOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConverseOutput",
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
              in Variants::Message then "message"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ConverseOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ConverseOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ConverseOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ConverseOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ConverseOutput.to_json(__v, json) } }
        end
      end
    end
  end

  class ConverseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the model or throughput with which to run inference, or the
    # prompt resource to use in inference. The value depends on the resource
    # that you use:
    #
    # - If you use a base model, specify the model ID or its ARN. For a list
    #   of model IDs for base models, see [Amazon Bedrock base model IDs
    #   (on-demand
    #   throughput)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-ids.html#model-ids-arns)
    #   in the Amazon Bedrock User Guide.
    # - If you use an inference profile, specify the inference profile ID or
    #   its ARN. For a list of inference profile IDs, see [Supported Regions
    #   and models for cross-region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference-support.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a provisioned model, specify the ARN of the Provisioned
    #   Throughput. For more information, see [Run inference using a
    #   Provisioned
    #   Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-thru-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a custom model, first purchase Provisioned Throughput for
    #   it. Then specify the ARN of the resulting provisioned model. For
    #   more information, see [Use a custom model in Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-use.html)
    #   in the Amazon Bedrock User Guide.
    # - To include a prompt that was defined in [Prompt
    #   management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management.html),
    #   specify the ARN of the prompt version to use.
    #
    # The Converse API doesn't support [imported
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html).
    member model_id : ::String, "modelId", ignore_serialize: true, required: true, http: {location: :label, wire: "modelId"}

    # The messages that you want to send to the model.
    member messages : ::Array(AWS::BedrockRuntime::Message), "messages"

    # A prompt that provides instructions or context to the model about the
    # task it should perform, or the persona it should adopt during the
    # conversation.
    member system : ::Array(AWS::BedrockRuntime::SystemContentBlock::Type), "system", converter: AWS::BedrockRuntime::SystemContentBlock::JSONArrayConverter

    # Inference parameters to pass to the model. `Converse` and
    # `ConverseStream` support a base set of inference parameters. If you
    # need to pass additional parameters that the model supports, use the
    # `additionalModelRequestFields` request field.
    member inference_config : AWS::BedrockRuntime::InferenceConfiguration, "inferenceConfig"

    # Configuration information for the tools that the model can use when
    # generating a response.
    #
    # For information about models that support tool use, see [Supported
    # models and model
    # features](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference.html#conversation-inference-supported-models-features).
    member tool_config : AWS::BedrockRuntime::ToolConfiguration, "toolConfig"

    # Configuration information for a guardrail that you want to use in the
    # request. If you include `guardContent` blocks in the `content` field
    # in the `messages` field, the guardrail operates only on those
    # messages. If you include no `guardContent` blocks, the guardrail
    # operates on all messages in the request body and in any included
    # prompt resource.
    member guardrail_config : AWS::BedrockRuntime::GuardrailConfiguration, "guardrailConfig"

    # The ID or Amazon Resource Name (ARN) of the project to use for this
    # invocation. The project must be active and belong to your AWS account
    # and the AWS Region to which you send the request. Specify `default` or
    # omit this field to use the default project for your account.
    #
    # For a non-default project, the inference target must resolve to a
    # foundation model or system-defined inference profile. Application
    # inference profiles don't support non-default projects.
    member project_identifier : ::String, "projectIdentifier"

    # Additional inference parameters that the model supports, beyond the
    # base set of inference parameters that `Converse` and `ConverseStream`
    # support in the `inferenceConfig` field. For more information, see
    # [Model
    # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member additional_model_request_fields : ::AWS::Document, "additionalModelRequestFields"

    # Contains a map of variables in a prompt from Prompt management to
    # objects containing the values to fill in for them when running model
    # invocation. This field is ignored if you don't specify a prompt
    # resource in the `modelId` field.
    member prompt_variables : ::Hash(::String, AWS::BedrockRuntime::PromptVariableValues::Type), "promptVariables", converter: AWS::BedrockRuntime::PromptVariableValues::JSONHashValueConverter

    # Additional model parameters field paths to return in the response.
    # `Converse` and `ConverseStream` return the requested fields as a JSON
    # Pointer object in the `additionalModelResponseFields` field. The
    # following is example JSON for `additionalModelResponseFieldPaths`.
    #
    # `[ "/stop_sequence" ]`
    #
    # For information about the JSON Pointer syntax, see the [Internet
    # Engineering Task Force
    # (IETF)](https://datatracker.ietf.org/doc/html/rfc6901) documentation.
    #
    # `Converse` and `ConverseStream` reject an empty JSON Pointer or
    # incorrectly structured JSON Pointer with a `400` error code. if the
    # JSON Pointer is valid, but the requested field is not in the model
    # response, it is ignored by `Converse`.
    member additional_model_response_field_paths : ::Array(::String), "additionalModelResponseFieldPaths"

    # Key-value pairs that you can use to filter invocation logs.
    member request_metadata : ::Hash(::String, ::String), "requestMetadata"

    # Model performance settings for the request.
    member performance_config : AWS::BedrockRuntime::PerformanceConfiguration, "performanceConfig"

    # Specifies the processing tier configuration used for serving the
    # request.
    member service_tier : AWS::BedrockRuntime::ServiceTier, "serviceTier"

    # Output configuration for a model response.
    member output_config : AWS::BedrockRuntime::OutputConfig, "outputConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_id="
      @model_id.inspect(io)
      io << ", messages="
      io << "[REDACTED]"
      io << ", system="
      io << "[REDACTED]"
      io << ", inference_config="
      @inference_config.inspect(io)
      io << ", tool_config="
      @tool_config.inspect(io)
      io << ", guardrail_config="
      @guardrail_config.inspect(io)
      io << ", project_identifier="
      @project_identifier.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ", prompt_variables="
      io << "[REDACTED]"
      io << ", additional_model_response_field_paths="
      @additional_model_response_field_paths.inspect(io)
      io << ", request_metadata="
      io << "[REDACTED]"
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ", output_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ConverseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result from the call to `Converse`.
    member output : AWS::BedrockRuntime::ConverseOutput::Type, "output", converter: AWS::BedrockRuntime::ConverseOutput, required: true

    # **Required.**
    # The reason why the model stopped generating output.
    member stop_reason : (AWS::BedrockRuntime::StopReason | ::String), "stopReason", converter: AWS::BedrockRuntime::Converters::StopReason, required: true

    # **Required.**
    # The total number of tokens used in the call to `Converse`. The total
    # includes the tokens input to the model and the tokens generated by the
    # model.
    member usage : AWS::BedrockRuntime::TokenUsage, "usage", required: true

    # **Required.**
    # Metrics for the call to `Converse`.
    member metrics : AWS::BedrockRuntime::ConverseMetrics, "metrics", required: true

    # Additional fields in the response that are unique to the model.
    member additional_model_response_fields : ::AWS::Document, "additionalModelResponseFields"

    # A trace object that contains information about the Guardrail behavior.
    member trace : AWS::BedrockRuntime::ConverseTrace, "trace"

    # Model performance settings for the request.
    member performance_config : AWS::BedrockRuntime::PerformanceConfiguration, "performanceConfig"

    # Specifies the processing tier configuration used for serving the
    # request.
    member service_tier : AWS::BedrockRuntime::ServiceTier, "serviceTier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " output="
      io << "[REDACTED]"
      io << ", stop_reason="
      @stop_reason.inspect(io)
      io << ", usage="
      @usage.inspect(io)
      io << ", metrics="
      @metrics.inspect(io)
      io << ", additional_model_response_fields="
      @additional_model_response_fields.inspect(io)
      io << ", trace="
      io << "[REDACTED]"
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ">"
    end
  end

  # A conversation stream metadata event.
  class ConverseStreamMetadataEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Usage information for the conversation stream event.
    member usage : AWS::BedrockRuntime::TokenUsage, "usage", required: true

    # **Required.**
    # The metrics for the conversation stream metadata event.
    member metrics : AWS::BedrockRuntime::ConverseStreamMetrics, "metrics", required: true

    # The trace object in the response from
    # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)
    # that contains information about the guardrail behavior.
    member trace : AWS::BedrockRuntime::ConverseStreamTrace, "trace"

    # Model performance configuration metadata for the conversation stream
    # event.
    member performance_config : AWS::BedrockRuntime::PerformanceConfiguration, "performanceConfig"

    # Specifies the processing tier configuration used for serving the
    # request.
    member service_tier : AWS::BedrockRuntime::ServiceTier, "serviceTier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " usage="
      @usage.inspect(io)
      io << ", metrics="
      @metrics.inspect(io)
      io << ", trace="
      io << "[REDACTED]"
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ">"
    end
  end

  # Metrics for the stream.
  class ConverseStreamMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The latency for the streaming request, in milliseconds.
    member latency_ms : ::Int64, "latencyMs", required: true

    define_shape_methods
  end

  # The messages output stream
  module ConverseStreamOutput
    module Readers
      define_variant_readers(
        {as_message_start, Variants::MessageStart, AWS::BedrockRuntime::MessageStartEvent},
        {as_content_block_start, Variants::ContentBlockStart, AWS::BedrockRuntime::ContentBlockStartEvent},
        {as_content_block_delta, Variants::ContentBlockDelta, AWS::BedrockRuntime::ContentBlockDeltaEvent},
        {as_content_block_stop, Variants::ContentBlockStop, AWS::BedrockRuntime::ContentBlockStopEvent},
        {as_message_stop, Variants::MessageStop, AWS::BedrockRuntime::MessageStopEvent},
        {as_metadata, Variants::Metadata, AWS::BedrockRuntime::ConverseStreamMetadataEvent},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockRuntime::InternalServerException},
        {as_model_stream_error_exception, Variants::ModelStreamErrorException, AWS::BedrockRuntime::ModelStreamErrorException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockRuntime::ValidationException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockRuntime::ThrottlingException},
        {as_service_unavailable_exception, Variants::ServiceUnavailableException, AWS::BedrockRuntime::ServiceUnavailableException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Message start information.
      class MessageStart
        getter value : AWS::BedrockRuntime::MessageStartEvent

        def initialize(@value : AWS::BedrockRuntime::MessageStartEvent)
        end

        include Readers
        override_variant_reader(as_message_start, AWS::BedrockRuntime::MessageStartEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::MessageStartEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Start information for a content block.
      class ContentBlockStart
        getter value : AWS::BedrockRuntime::ContentBlockStartEvent

        def initialize(@value : AWS::BedrockRuntime::ContentBlockStartEvent)
        end

        include Readers
        override_variant_reader(as_content_block_start, AWS::BedrockRuntime::ContentBlockStartEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ContentBlockStartEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The messages output content block delta.
      class ContentBlockDelta
        getter value : AWS::BedrockRuntime::ContentBlockDeltaEvent

        def initialize(@value : AWS::BedrockRuntime::ContentBlockDeltaEvent)
        end

        include Readers
        override_variant_reader(as_content_block_delta, AWS::BedrockRuntime::ContentBlockDeltaEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ContentBlockDeltaEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Stop information for a content block.
      class ContentBlockStop
        getter value : AWS::BedrockRuntime::ContentBlockStopEvent

        def initialize(@value : AWS::BedrockRuntime::ContentBlockStopEvent)
        end

        include Readers
        override_variant_reader(as_content_block_stop, AWS::BedrockRuntime::ContentBlockStopEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ContentBlockStopEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Message stop information.
      class MessageStop
        getter value : AWS::BedrockRuntime::MessageStopEvent

        def initialize(@value : AWS::BedrockRuntime::MessageStopEvent)
        end

        include Readers
        override_variant_reader(as_message_stop, AWS::BedrockRuntime::MessageStopEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::MessageStopEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Metadata for the converse output stream.
      class Metadata
        getter value : AWS::BedrockRuntime::ConverseStreamMetadataEvent

        def initialize(@value : AWS::BedrockRuntime::ConverseStreamMetadataEvent)
        end

        include Readers
        override_variant_reader(as_metadata, AWS::BedrockRuntime::ConverseStreamMetadataEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ConverseStreamMetadataEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred. Retry your request.
      class InternalServerException
        getter value : AWS::BedrockRuntime::InternalServerException

        def initialize(@value : AWS::BedrockRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A streaming error occurred. Retry your request.
      class ModelStreamErrorException
        getter value : AWS::BedrockRuntime::ModelStreamErrorException

        def initialize(@value : AWS::BedrockRuntime::ModelStreamErrorException)
        end

        include Readers
        override_variant_reader(as_model_stream_error_exception, AWS::BedrockRuntime::ModelStreamErrorException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ModelStreamErrorException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The input fails to satisfy the constraints specified by *Amazon
      # Bedrock*. For troubleshooting this error, see
      # [ValidationError](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-validation-error)
      # in the Amazon Bedrock User Guide.
      class ValidationException
        getter value : AWS::BedrockRuntime::ValidationException

        def initialize(@value : AWS::BedrockRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Your request was denied due to exceeding the account quotas for
      # *Amazon Bedrock*. For troubleshooting this error, see
      # [ThrottlingException](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-throttling-exception)
      # in the Amazon Bedrock User Guide.
      class ThrottlingException
        getter value : AWS::BedrockRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The service isn't currently available. For troubleshooting this error,
      # see
      # [ServiceUnavailable](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-service-unavailable)
      # in the Amazon Bedrock User Guide
      class ServiceUnavailableException
        getter value : AWS::BedrockRuntime::ServiceUnavailableException

        def initialize(@value : AWS::BedrockRuntime::ServiceUnavailableException)
        end

        include Readers
        override_variant_reader(as_service_unavailable_exception, AWS::BedrockRuntime::ServiceUnavailableException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ServiceUnavailableException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MessageStart | Variants::ContentBlockStart | Variants::ContentBlockDelta | Variants::ContentBlockStop | Variants::MessageStop | Variants::Metadata | Variants::InternalServerException | Variants::ModelStreamErrorException | Variants::ValidationException | Variants::ThrottlingException | Variants::ServiceUnavailableException | Unknown

    define_variant_factories(
      {message_start, MessageStart, AWS::BedrockRuntime::MessageStartEvent},
      {content_block_start, ContentBlockStart, AWS::BedrockRuntime::ContentBlockStartEvent},
      {content_block_delta, ContentBlockDelta, AWS::BedrockRuntime::ContentBlockDeltaEvent},
      {content_block_stop, ContentBlockStop, AWS::BedrockRuntime::ContentBlockStopEvent},
      {message_stop, MessageStop, AWS::BedrockRuntime::MessageStopEvent},
      {metadata, Metadata, AWS::BedrockRuntime::ConverseStreamMetadataEvent},
      {internal_server_exception, InternalServerException, AWS::BedrockRuntime::InternalServerException},
      {model_stream_error_exception, ModelStreamErrorException, AWS::BedrockRuntime::ModelStreamErrorException},
      {validation_exception, ValidationException, AWS::BedrockRuntime::ValidationException},
      {throttling_exception, ThrottlingException, AWS::BedrockRuntime::ThrottlingException},
      {service_unavailable_exception, ServiceUnavailableException, AWS::BedrockRuntime::ServiceUnavailableException},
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
                 when "messageStart"                then Variants::MessageStart.new(pull)
                 when "contentBlockStart"           then Variants::ContentBlockStart.new(pull)
                 when "contentBlockDelta"           then Variants::ContentBlockDelta.new(pull)
                 when "contentBlockStop"            then Variants::ContentBlockStop.new(pull)
                 when "messageStop"                 then Variants::MessageStop.new(pull)
                 when "metadata"                    then Variants::Metadata.new(pull)
                 when "internalServerException"     then Variants::InternalServerException.new(pull)
                 when "modelStreamErrorException"   then Variants::ModelStreamErrorException.new(pull)
                 when "validationException"         then Variants::ValidationException.new(pull)
                 when "throttlingException"         then Variants::ThrottlingException.new(pull)
                 when "serviceUnavailableException" then Variants::ServiceUnavailableException.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConverseStreamOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConverseStreamOutput",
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
              in Variants::MessageStart                then "messageStart"
              in Variants::ContentBlockStart           then "contentBlockStart"
              in Variants::ContentBlockDelta           then "contentBlockDelta"
              in Variants::ContentBlockStop            then "contentBlockStop"
              in Variants::MessageStop                 then "messageStop"
              in Variants::Metadata                    then "metadata"
              in Variants::InternalServerException     then "internalServerException"
              in Variants::ModelStreamErrorException   then "modelStreamErrorException"
              in Variants::ValidationException         then "validationException"
              in Variants::ThrottlingException         then "throttlingException"
              in Variants::ServiceUnavailableException then "serviceUnavailableException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ConverseStreamOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ConverseStreamOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ConverseStreamOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ConverseStreamOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ConverseStreamOutput.to_json(__v, json) } }
        end
      end
    end
  end

  class ConverseStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the model or throughput with which to run inference, or the
    # prompt resource to use in inference. The value depends on the resource
    # that you use:
    #
    # - If you use a base model, specify the model ID or its ARN. For a list
    #   of model IDs for base models, see [Amazon Bedrock base model IDs
    #   (on-demand
    #   throughput)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-ids.html#model-ids-arns)
    #   in the Amazon Bedrock User Guide.
    # - If you use an inference profile, specify the inference profile ID or
    #   its ARN. For a list of inference profile IDs, see [Supported Regions
    #   and models for cross-region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference-support.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a provisioned model, specify the ARN of the Provisioned
    #   Throughput. For more information, see [Run inference using a
    #   Provisioned
    #   Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-thru-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a custom model, first purchase Provisioned Throughput for
    #   it. Then specify the ARN of the resulting provisioned model. For
    #   more information, see [Use a custom model in Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-use.html)
    #   in the Amazon Bedrock User Guide.
    # - To include a prompt that was defined in [Prompt
    #   management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management.html),
    #   specify the ARN of the prompt version to use.
    #
    # The Converse API doesn't support [imported
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html).
    member model_id : ::String, "modelId", ignore_serialize: true, required: true, http: {location: :label, wire: "modelId"}

    # The messages that you want to send to the model.
    member messages : ::Array(AWS::BedrockRuntime::Message), "messages"

    # A prompt that provides instructions or context to the model about the
    # task it should perform, or the persona it should adopt during the
    # conversation.
    member system : ::Array(AWS::BedrockRuntime::SystemContentBlock::Type), "system", converter: AWS::BedrockRuntime::SystemContentBlock::JSONArrayConverter

    # Inference parameters to pass to the model. `Converse` and
    # `ConverseStream` support a base set of inference parameters. If you
    # need to pass additional parameters that the model supports, use the
    # `additionalModelRequestFields` request field.
    member inference_config : AWS::BedrockRuntime::InferenceConfiguration, "inferenceConfig"

    # Configuration information for the tools that the model can use when
    # generating a response.
    #
    # For information about models that support streaming tool use, see
    # [Supported models and model
    # features](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference.html#conversation-inference-supported-models-features).
    member tool_config : AWS::BedrockRuntime::ToolConfiguration, "toolConfig"

    # Configuration information for a guardrail that you want to use in the
    # request. If you include `guardContent` blocks in the `content` field
    # in the `messages` field, the guardrail operates only on those
    # messages. If you include no `guardContent` blocks, the guardrail
    # operates on all messages in the request body and in any included
    # prompt resource.
    member guardrail_config : AWS::BedrockRuntime::GuardrailStreamConfiguration, "guardrailConfig"

    # The ID or Amazon Resource Name (ARN) of the project to use for this
    # invocation. The project must be active and belong to your AWS account
    # and the AWS Region to which you send the request. Specify `default` or
    # omit this field to use the default project for your account.
    #
    # For a non-default project, the inference target must resolve to a
    # foundation model or system-defined inference profile. Application
    # inference profiles don't support non-default projects.
    member project_identifier : ::String, "projectIdentifier"

    # Additional inference parameters that the model supports, beyond the
    # base set of inference parameters that `Converse` and `ConverseStream`
    # support in the `inferenceConfig` field. For more information, see
    # [Model
    # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member additional_model_request_fields : ::AWS::Document, "additionalModelRequestFields"

    # Contains a map of variables in a prompt from Prompt management to
    # objects containing the values to fill in for them when running model
    # invocation. This field is ignored if you don't specify a prompt
    # resource in the `modelId` field.
    member prompt_variables : ::Hash(::String, AWS::BedrockRuntime::PromptVariableValues::Type), "promptVariables", converter: AWS::BedrockRuntime::PromptVariableValues::JSONHashValueConverter

    # Additional model parameters field paths to return in the response.
    # `Converse` and `ConverseStream` return the requested fields as a JSON
    # Pointer object in the `additionalModelResponseFields` field. The
    # following is example JSON for `additionalModelResponseFieldPaths`.
    #
    # `[ "/stop_sequence" ]`
    #
    # For information about the JSON Pointer syntax, see the [Internet
    # Engineering Task Force
    # (IETF)](https://datatracker.ietf.org/doc/html/rfc6901) documentation.
    #
    # `Converse` and `ConverseStream` reject an empty JSON Pointer or
    # incorrectly structured JSON Pointer with a `400` error code. if the
    # JSON Pointer is valid, but the requested field is not in the model
    # response, it is ignored by `Converse`.
    member additional_model_response_field_paths : ::Array(::String), "additionalModelResponseFieldPaths"

    # Key-value pairs that you can use to filter invocation logs.
    member request_metadata : ::Hash(::String, ::String), "requestMetadata"

    # Model performance settings for the request.
    member performance_config : AWS::BedrockRuntime::PerformanceConfiguration, "performanceConfig"

    # Specifies the processing tier configuration used for serving the
    # request.
    member service_tier : AWS::BedrockRuntime::ServiceTier, "serviceTier"

    # Output configuration for a model response.
    member output_config : AWS::BedrockRuntime::OutputConfig, "outputConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_id="
      @model_id.inspect(io)
      io << ", messages="
      io << "[REDACTED]"
      io << ", system="
      io << "[REDACTED]"
      io << ", inference_config="
      @inference_config.inspect(io)
      io << ", tool_config="
      @tool_config.inspect(io)
      io << ", guardrail_config="
      @guardrail_config.inspect(io)
      io << ", project_identifier="
      @project_identifier.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ", prompt_variables="
      io << "[REDACTED]"
      io << ", additional_model_response_field_paths="
      @additional_model_response_field_paths.inspect(io)
      io << ", request_metadata="
      io << "[REDACTED]"
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ", output_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ConverseStreamResponse
    include ::JSON::Serializable

    # The output stream that the model generated.
    @[::JSON::Field(key: "stream", ignore: true)]
    @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ConverseStreamOutput::Type)? = nil
    define_field_accessors(stream, ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ConverseStreamOutput::Type))

    def initialize(
      @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ConverseStreamOutput::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ConverseStreamOutput::Type)) : self
      result = new
      result.stream = event_stream
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The trace object in a response from
  # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html).
  class ConverseStreamTrace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The guardrail trace object.
    member guardrail : AWS::BedrockRuntime::GuardrailTraceAssessment, "guardrail"

    # The request's prompt router.
    member prompt_router : AWS::BedrockRuntime::PromptRouterTrace, "promptRouter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " guardrail="
      io << "[REDACTED]"
      io << ", prompt_router="
      @prompt_router.inspect(io)
      io << ">"
    end
  end

  # The inputs from a `Converse` API request for token counting.
  #
  # This structure mirrors the input format for the `Converse` operation,
  # allowing you to count tokens for conversation-based inference requests.
  class ConverseTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of messages to count tokens for.
    member messages : ::Array(AWS::BedrockRuntime::Message), "messages"

    # The system content blocks to count tokens for. System content provides
    # instructions or context to the model about how it should behave or
    # respond. The token count will include any system content provided.
    member system : ::Array(AWS::BedrockRuntime::SystemContentBlock::Type), "system", converter: AWS::BedrockRuntime::SystemContentBlock::JSONArrayConverter

    # The toolConfig of Converse input request to count tokens for.
    # Configuration information for the tools that the model can use when
    # generating a response.
    member tool_config : AWS::BedrockRuntime::ToolConfiguration, "toolConfig"

    # The additionalModelRequestFields of Converse input request to count
    # tokens for. Use this field when you want to pass additional parameters
    # that the model supports.
    member additional_model_request_fields : ::AWS::Document, "additionalModelRequestFields"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", system="
      io << "[REDACTED]"
      io << ", tool_config="
      @tool_config.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ">"
    end
  end

  # The trace object in a response from
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html).
  class ConverseTrace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The guardrail trace object.
    member guardrail : AWS::BedrockRuntime::GuardrailTraceAssessment, "guardrail"

    # The request's prompt router.
    member prompt_router : AWS::BedrockRuntime::PromptRouterTrace, "promptRouter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " guardrail="
      io << "[REDACTED]"
      io << ", prompt_router="
      @prompt_router.inspect(io)
      io << ">"
    end
  end

  # The input value for token counting. The value should be either an
  # `InvokeModel` or `Converse` request body.
  module CountTokensInput
    module Readers
      define_variant_readers(
        {as_invoke_model, Variants::InvokeModel, AWS::BedrockRuntime::InvokeModelTokensRequest},
        {as_converse, Variants::Converse, AWS::BedrockRuntime::ConverseTokensRequest},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An `InvokeModel` request for which to count tokens. Use this field
      # when you want to count tokens for a raw text input that would be sent
      # to the `InvokeModel` operation.
      class InvokeModel
        getter value : AWS::BedrockRuntime::InvokeModelTokensRequest

        def initialize(@value : AWS::BedrockRuntime::InvokeModelTokensRequest)
        end

        include Readers
        override_variant_reader(as_invoke_model, AWS::BedrockRuntime::InvokeModelTokensRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::InvokeModelTokensRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A `Converse` request for which to count tokens. Use this field when
      # you want to count tokens for a conversation-based input that would be
      # sent to the `Converse` operation.
      class Converse
        getter value : AWS::BedrockRuntime::ConverseTokensRequest

        def initialize(@value : AWS::BedrockRuntime::ConverseTokensRequest)
        end

        include Readers
        override_variant_reader(as_converse, AWS::BedrockRuntime::ConverseTokensRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ConverseTokensRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InvokeModel | Variants::Converse | Unknown

    define_variant_factories(
      {invoke_model, InvokeModel, AWS::BedrockRuntime::InvokeModelTokensRequest},
      {converse, Converse, AWS::BedrockRuntime::ConverseTokensRequest},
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
                 when "invokeModel" then Variants::InvokeModel.new(pull)
                 when "converse"    then Variants::Converse.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CountTokensInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CountTokensInput",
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
              in Variants::InvokeModel then "invokeModel"
              in Variants::Converse    then "converse"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::CountTokensInput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::CountTokensInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::CountTokensInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::CountTokensInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::CountTokensInput.to_json(__v, json) } }
        end
      end
    end
  end

  class CountTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier or ARN of the foundation model to use for token
    # counting. Each model processes tokens differently, so the token count
    # is specific to the model you specify.
    member model_id : ::String, "modelId", ignore_serialize: true, required: true, http: {location: :label, wire: "modelId"}

    # **Required.**
    # The input for which to count tokens. The structure of this parameter
    # depends on whether you're counting tokens for an `InvokeModel` or
    # `Converse` request:
    #
    # - For `InvokeModel` requests, provide the request body in the
    #   `invokeModel` field
    # - For `Converse` requests, provide the messages and system content in
    #   the `converse` field
    #
    # The input format must be compatible with the model specified in the
    # `modelId` parameter.
    member input : AWS::BedrockRuntime::CountTokensInput::Type, "input", converter: AWS::BedrockRuntime::CountTokensInput, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_id="
      @model_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CountTokensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of tokens in the provided input according to the specified
    # model's tokenization rules. This count represents the number of input
    # tokens that would be processed if the same input were sent to the
    # model in an inference request. Use this value to estimate costs and
    # ensure your inputs stay within model token limits.
    member input_tokens : ::Int32, "inputTokens", required: true

    define_shape_methods
  end

  # A document to include in a message.
  class DocumentBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the document. The name can only contain the following
    # characters:
    #
    # - Alphanumeric characters
    # - Whitespace characters (no more than one in a row)
    # - Hyphens
    # - Parentheses
    # - Square brackets
    #
    # **Note:**
    #
    # This field is vulnerable to prompt injections, because the model might
    # inadvertently interpret it as instructions. Therefore, we recommend
    # that you specify a neutral name.
    member name : ::String, "name", required: true

    # **Required.**
    # Contains the content of the document.
    member source : AWS::BedrockRuntime::DocumentSource::Type, "source", converter: AWS::BedrockRuntime::DocumentSource, required: true

    # The format of a document, or its extension.
    member format : (AWS::BedrockRuntime::DocumentFormat | ::String), "format", default: AWS::BedrockRuntime::DocumentFormat::Txt, converter: AWS::BedrockRuntime::Converters::DocumentFormat

    # Contextual information about how the document should be processed or
    # interpreted by the model when generating citations.
    member context : ::String, "context"

    # Configuration settings that control how citations should be generated
    # for this specific document.
    member citations : AWS::BedrockRuntime::CitationsConfig, "citations"

    define_shape_methods
  end

  # Specifies a character-level location within a document, providing
  # precise positioning information for cited content using start and end
  # character indices.
  class DocumentCharLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The index of the document within the array of documents provided in
    # the request.
    member document_index : ::Int32, "documentIndex"

    # The starting character position of the cited content within the
    # document.
    member start : ::Int32, "start"

    # The ending character position of the cited content within the
    # document.
    member end_ : ::Int32, "end"

    define_shape_methods
  end

  # Specifies a chunk-level location within a document, providing
  # positioning information for cited content using logical document
  # segments or chunks.
  class DocumentChunkLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The index of the document within the array of documents provided in
    # the request.
    member document_index : ::Int32, "documentIndex"

    # The starting chunk identifier or index of the cited content within the
    # document.
    member start : ::Int32, "start"

    # The ending chunk identifier or index of the cited content within the
    # document.
    member end_ : ::Int32, "end"

    define_shape_methods
  end

  # Contains the actual content of a document that can be processed by the
  # model and potentially cited in the response.
  module DocumentContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text content of the document.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Unknown

    define_variant_factories(
      {text, Text, ::String},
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
                 when "text" then Variants::Text.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DocumentContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DocumentContentBlock",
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
              in Variants::Text then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::DocumentContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::DocumentContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::DocumentContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::DocumentContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::DocumentContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::DocumentFormat, DocumentFormat,
    {Pdf, "pdf", ""},
    {Csv, "csv", ""},
    {Doc, "doc", ""},
    {Docx, "docx", ""},
    {Xls, "xls", ""},
    {Xlsx, "xlsx", ""},
    {Html, "html", ""},
    {Txt, "txt", ""},
    {Md, "md", ""},
  )

  # Specifies a page-level location within a document, providing positioning
  # information for cited content using page numbers.
  class DocumentPageLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The index of the document within the array of documents provided in
    # the request.
    member document_index : ::Int32, "documentIndex"

    # The starting page number of the cited content within the document.
    member start : ::Int32, "start"

    # The ending page number of the cited content within the document.
    member end_ : ::Int32, "end"

    define_shape_methods
  end

  # Contains the content of a document.
  module DocumentSource
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
        {as_s3_location, Variants::S3Location, AWS::BedrockRuntime::S3Location},
        {as_text, Variants::Text, ::String},
        {as_content, Variants::Content, ::Array(AWS::BedrockRuntime::DocumentContentBlock::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The raw bytes for the document. If you use an Amazon Web Services SDK,
      # you don't need to encode the bytes in base64.
      class Bytes_
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # The location of a document object in an Amazon S3 bucket. To see which
      # models support S3 uploads, see [Supported models and features for
      # Converse](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference-supported-models-features.html).
      class S3Location
        getter value : AWS::BedrockRuntime::S3Location

        def initialize(@value : AWS::BedrockRuntime::S3Location)
        end

        include Readers
        override_variant_reader(as_s3_location, AWS::BedrockRuntime::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The text content of the document source.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The structured content of the document source, which may include
      # various content blocks such as text, images, or other document
      # elements.
      class Content
        getter value : ::Array(AWS::BedrockRuntime::DocumentContentBlock::Type)

        def initialize(@value : ::Array(AWS::BedrockRuntime::DocumentContentBlock::Type))
        end

        include Readers
        override_variant_reader(as_content, ::Array(AWS::BedrockRuntime::DocumentContentBlock::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockRuntime::DocumentContentBlock::Type
          pull.read_array { arr << AWS::BedrockRuntime::DocumentContentBlock.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockRuntime::DocumentContentBlock::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Variants::S3Location | Variants::Text | Variants::Content | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
      {s3_location, S3Location, AWS::BedrockRuntime::S3Location},
      {text, Text, ::String},
      {content, Content, ::Array(AWS::BedrockRuntime::DocumentContentBlock::Type)},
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
                 when "bytes"      then Variants::Bytes_.new(pull)
                 when "s3Location" then Variants::S3Location.new(pull)
                 when "text"       then Variants::Text.new(pull)
                 when "content"    then Variants::Content.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DocumentSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DocumentSource",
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
              in Variants::Bytes_     then "bytes"
              in Variants::S3Location then "s3Location"
              in Variants::Text       then "text"
              in Variants::Content    then "content"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::DocumentSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::DocumentSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::DocumentSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::DocumentSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::DocumentSource.to_json(__v, json) } }
        end
      end
    end
  end

  # A block containing error information when content processing fails.
  class ErrorBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A human-readable error message describing what went wrong during
    # content processing.
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAsyncInvokeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The invocation's ARN.
    member invocation_arn : ::String, "invocationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "invocationArn"}

    define_shape_methods
  end

  class GetAsyncInvokeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The invocation's ARN.
    member invocation_arn : ::String, "invocationArn", required: true

    # **Required.**
    # The invocation's model ARN.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The invocation's status.
    member status : (AWS::BedrockRuntime::AsyncInvokeStatus | ::String), "status", converter: AWS::BedrockRuntime::Converters::AsyncInvokeStatus, required: true

    # **Required.**
    # When the invocation request was submitted.
    member submit_time : ::Time, "submitTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Output data settings.
    member output_data_config : AWS::BedrockRuntime::AsyncInvokeOutputDataConfig::Type, "outputDataConfig", converter: AWS::BedrockRuntime::AsyncInvokeOutputDataConfig, required: true

    # The invocation's idempotency token.
    member client_request_token : ::String, "clientRequestToken"

    # An error message.
    member failure_message : ::String, "failureMessage"

    # The invocation's last modified time.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # When the invocation ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_arn="
      @invocation_arn.inspect(io)
      io << ", model_arn="
      @model_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", submit_time="
      @submit_time.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", failure_message="
      io << "[REDACTED]"
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailAction, GuardrailAction,
    {None, "NONE", ""},
    {GuardrailIntervened, "GUARDRAIL_INTERVENED", ""},
  )

  # A behavior assessment of the guardrail policies used in a call to the
  # Converse API.
  class GuardrailAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic policy.
    member topic_policy : AWS::BedrockRuntime::GuardrailTopicPolicyAssessment, "topicPolicy"

    # The content policy.
    member content_policy : AWS::BedrockRuntime::GuardrailContentPolicyAssessment, "contentPolicy"

    # The word policy.
    member word_policy : AWS::BedrockRuntime::GuardrailWordPolicyAssessment, "wordPolicy"

    # The sensitive information policy.
    member sensitive_information_policy : AWS::BedrockRuntime::GuardrailSensitiveInformationPolicyAssessment, "sensitiveInformationPolicy"

    # The contextual grounding policy used for the guardrail assessment.
    member contextual_grounding_policy : AWS::BedrockRuntime::GuardrailContextualGroundingPolicyAssessment, "contextualGroundingPolicy"

    # The automated reasoning policy assessment results, including logical
    # validation findings for the input content.
    member automated_reasoning_policy : AWS::BedrockRuntime::GuardrailAutomatedReasoningPolicyAssessment, "automatedReasoningPolicy"

    # The invocation metrics for the guardrail assessment.
    member invocation_metrics : AWS::BedrockRuntime::GuardrailInvocationMetrics, "invocationMetrics"

    member applied_guardrail_details : AWS::BedrockRuntime::AppliedGuardrailDetails, "appliedGuardrailDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topic_policy="
      @topic_policy.inspect(io)
      io << ", content_policy="
      @content_policy.inspect(io)
      io << ", word_policy="
      @word_policy.inspect(io)
      io << ", sensitive_information_policy="
      @sensitive_information_policy.inspect(io)
      io << ", contextual_grounding_policy="
      @contextual_grounding_policy.inspect(io)
      io << ", automated_reasoning_policy="
      io << "[REDACTED]"
      io << ", invocation_metrics="
      @invocation_metrics.inspect(io)
      io << ", applied_guardrail_details="
      @applied_guardrail_details.inspect(io)
      io << ">"
    end
  end

  # Represents a logical validation result from automated reasoning policy
  # evaluation. The finding indicates whether claims in the input are
  # logically valid, invalid, satisfiable, impossible, or have other logical
  # issues.
  module GuardrailAutomatedReasoningFinding
    module Readers
      define_variant_readers(
        {as_valid, Variants::Valid, AWS::BedrockRuntime::GuardrailAutomatedReasoningValidFinding},
        {as_invalid, Variants::Invalid, AWS::BedrockRuntime::GuardrailAutomatedReasoningInvalidFinding},
        {as_satisfiable, Variants::Satisfiable, AWS::BedrockRuntime::GuardrailAutomatedReasoningSatisfiableFinding},
        {as_impossible, Variants::Impossible, AWS::BedrockRuntime::GuardrailAutomatedReasoningImpossibleFinding},
        {as_translation_ambiguous, Variants::TranslationAmbiguous, AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslationAmbiguousFinding},
        {as_too_complex, Variants::TooComplex, AWS::BedrockRuntime::GuardrailAutomatedReasoningTooComplexFinding},
        {as_no_translations, Variants::NoTranslations, AWS::BedrockRuntime::GuardrailAutomatedReasoningNoTranslationsFinding},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains the result when the automated reasoning evaluation determines
      # that the claims in the input are logically valid and definitively true
      # based on the provided premises and policy rules.
      class Valid
        getter value : AWS::BedrockRuntime::GuardrailAutomatedReasoningValidFinding

        def initialize(@value : AWS::BedrockRuntime::GuardrailAutomatedReasoningValidFinding)
        end

        include Readers
        override_variant_reader(as_valid, AWS::BedrockRuntime::GuardrailAutomatedReasoningValidFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailAutomatedReasoningValidFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the result when the automated reasoning evaluation determines
      # that the claims in the input are logically invalid and contradict the
      # established premises or policy rules.
      class Invalid
        getter value : AWS::BedrockRuntime::GuardrailAutomatedReasoningInvalidFinding

        def initialize(@value : AWS::BedrockRuntime::GuardrailAutomatedReasoningInvalidFinding)
        end

        include Readers
        override_variant_reader(as_invalid, AWS::BedrockRuntime::GuardrailAutomatedReasoningInvalidFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailAutomatedReasoningInvalidFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the result when the automated reasoning evaluation determines
      # that the claims in the input could be either true or false depending
      # on additional assumptions not provided in the input context.
      class Satisfiable
        getter value : AWS::BedrockRuntime::GuardrailAutomatedReasoningSatisfiableFinding

        def initialize(@value : AWS::BedrockRuntime::GuardrailAutomatedReasoningSatisfiableFinding)
        end

        include Readers
        override_variant_reader(as_satisfiable, AWS::BedrockRuntime::GuardrailAutomatedReasoningSatisfiableFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailAutomatedReasoningSatisfiableFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the result when the automated reasoning evaluation determines
      # that no valid logical conclusions can be drawn due to contradictions
      # in the premises or policy rules themselves.
      class Impossible
        getter value : AWS::BedrockRuntime::GuardrailAutomatedReasoningImpossibleFinding

        def initialize(@value : AWS::BedrockRuntime::GuardrailAutomatedReasoningImpossibleFinding)
        end

        include Readers
        override_variant_reader(as_impossible, AWS::BedrockRuntime::GuardrailAutomatedReasoningImpossibleFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailAutomatedReasoningImpossibleFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the result when the automated reasoning evaluation detects
      # that the input has multiple valid logical interpretations, requiring
      # additional context or clarification to proceed with validation.
      class TranslationAmbiguous
        getter value : AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslationAmbiguousFinding

        def initialize(@value : AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslationAmbiguousFinding)
        end

        include Readers
        override_variant_reader(as_translation_ambiguous, AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslationAmbiguousFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslationAmbiguousFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the result when the automated reasoning evaluation cannot
      # process the input due to its complexity or volume exceeding the
      # system's processing capacity for logical analysis.
      class TooComplex
        getter value : AWS::BedrockRuntime::GuardrailAutomatedReasoningTooComplexFinding

        def initialize(@value : AWS::BedrockRuntime::GuardrailAutomatedReasoningTooComplexFinding)
        end

        include Readers
        override_variant_reader(as_too_complex, AWS::BedrockRuntime::GuardrailAutomatedReasoningTooComplexFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailAutomatedReasoningTooComplexFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the result when the automated reasoning evaluation cannot
      # extract any relevant logical information from the input that can be
      # validated against the policy rules.
      class NoTranslations
        getter value : AWS::BedrockRuntime::GuardrailAutomatedReasoningNoTranslationsFinding

        def initialize(@value : AWS::BedrockRuntime::GuardrailAutomatedReasoningNoTranslationsFinding)
        end

        include Readers
        override_variant_reader(as_no_translations, AWS::BedrockRuntime::GuardrailAutomatedReasoningNoTranslationsFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailAutomatedReasoningNoTranslationsFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Valid | Variants::Invalid | Variants::Satisfiable | Variants::Impossible | Variants::TranslationAmbiguous | Variants::TooComplex | Variants::NoTranslations | Unknown

    define_variant_factories(
      {valid, Valid, AWS::BedrockRuntime::GuardrailAutomatedReasoningValidFinding},
      {invalid, Invalid, AWS::BedrockRuntime::GuardrailAutomatedReasoningInvalidFinding},
      {satisfiable, Satisfiable, AWS::BedrockRuntime::GuardrailAutomatedReasoningSatisfiableFinding},
      {impossible, Impossible, AWS::BedrockRuntime::GuardrailAutomatedReasoningImpossibleFinding},
      {translation_ambiguous, TranslationAmbiguous, AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslationAmbiguousFinding},
      {too_complex, TooComplex, AWS::BedrockRuntime::GuardrailAutomatedReasoningTooComplexFinding},
      {no_translations, NoTranslations, AWS::BedrockRuntime::GuardrailAutomatedReasoningNoTranslationsFinding},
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
                 when "valid"                then Variants::Valid.new(pull)
                 when "invalid"              then Variants::Invalid.new(pull)
                 when "satisfiable"          then Variants::Satisfiable.new(pull)
                 when "impossible"           then Variants::Impossible.new(pull)
                 when "translationAmbiguous" then Variants::TranslationAmbiguous.new(pull)
                 when "tooComplex"           then Variants::TooComplex.new(pull)
                 when "noTranslations"       then Variants::NoTranslations.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GuardrailAutomatedReasoningFinding",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GuardrailAutomatedReasoningFinding",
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
              in Variants::Valid                then "valid"
              in Variants::Invalid              then "invalid"
              in Variants::Satisfiable          then "satisfiable"
              in Variants::Impossible           then "impossible"
              in Variants::TranslationAmbiguous then "translationAmbiguous"
              in Variants::TooComplex           then "tooComplex"
              in Variants::NoTranslations       then "noTranslations"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::GuardrailAutomatedReasoningFinding::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::GuardrailAutomatedReasoningFinding.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::GuardrailAutomatedReasoningFinding.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::GuardrailAutomatedReasoningFinding.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::GuardrailAutomatedReasoningFinding.to_json(__v, json) } }
        end
      end
    end
  end

  # Indicates that no valid claims can be made due to logical contradictions
  # in the premises or rules.
  class GuardrailAutomatedReasoningImpossibleFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding evaluates.
    member translation : AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslation, "translation"

    # The automated reasoning policy rules that contradict the claims and/or
    # premises in the input.
    member contradicting_rules : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningRule), "contradictingRules"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::BedrockRuntime::GuardrailAutomatedReasoningLogicWarning, "logicWarning"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " translation="
      io << "[REDACTED]"
      io << ", contradicting_rules="
      @contradicting_rules.inspect(io)
      io << ", logic_warning="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # References a portion of the original input text that corresponds to
  # logical elements.
  class GuardrailAutomatedReasoningInputTextReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specific text from the original input that this reference points
    # to.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates that the claims are logically false and contradictory to the
  # established rules or premises.
  class GuardrailAutomatedReasoningInvalidFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding invalidates.
    member translation : AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslation, "translation"

    # The automated reasoning policy rules that contradict the claims in the
    # input.
    member contradicting_rules : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningRule), "contradictingRules"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::BedrockRuntime::GuardrailAutomatedReasoningLogicWarning, "logicWarning"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " translation="
      io << "[REDACTED]"
      io << ", contradicting_rules="
      @contradicting_rules.inspect(io)
      io << ", logic_warning="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies logical issues in the translated statements that exist
  # independent of any policy rules, such as statements that are always true
  # or always false.
  class GuardrailAutomatedReasoningLogicWarning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category of the detected logical issue, such as statements that
    # are always true or always false.
    member type_ : (AWS::BedrockRuntime::GuardrailAutomatedReasoningLogicWarningType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailAutomatedReasoningLogicWarningType

    # The logical statements that serve as premises under which the claims
    # are validated.
    member premises : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningStatement), "premises"

    # The logical statements that are validated while assuming the policy
    # and premises.
    member claims : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningStatement), "claims"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", premises="
      io << "[REDACTED]"
      io << ", claims="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailAutomatedReasoningLogicWarningType, GuardrailAutomatedReasoningLogicWarningType,
    {AlwaysFalse, "ALWAYS_FALSE", ""},
    {AlwaysTrue, "ALWAYS_TRUE", ""},
  )

  # Indicates that no relevant logical information could be extracted from
  # the input for validation.
  class GuardrailAutomatedReasoningNoTranslationsFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the results of automated reasoning policy evaluation, including
  # logical findings about the validity of claims made in the input content.
  class GuardrailAutomatedReasoningPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of logical validation results produced by evaluating the input
    # content against automated reasoning policies.
    member findings : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningFinding::Type), "findings", converter: AWS::BedrockRuntime::GuardrailAutomatedReasoningFinding::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " findings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # References a specific automated reasoning policy rule that was applied
  # during evaluation.
  class GuardrailAutomatedReasoningRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the automated reasoning rule.
    member identifier : ::String, "identifier"

    # The ARN of the automated reasoning policy version that contains this
    # rule.
    member policy_version_arn : ::String, "policyVersionArn"

    define_shape_methods
  end

  # Indicates that the claims could be either true or false depending on
  # additional assumptions not provided in the input.
  class GuardrailAutomatedReasoningSatisfiableFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding evaluates.
    member translation : AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslation, "translation"

    # An example scenario demonstrating how the claims could be logically
    # true.
    member claims_true_scenario : AWS::BedrockRuntime::GuardrailAutomatedReasoningScenario, "claimsTrueScenario"

    # An example scenario demonstrating how the claims could be logically
    # false.
    member claims_false_scenario : AWS::BedrockRuntime::GuardrailAutomatedReasoningScenario, "claimsFalseScenario"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::BedrockRuntime::GuardrailAutomatedReasoningLogicWarning, "logicWarning"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " translation="
      io << "[REDACTED]"
      io << ", claims_true_scenario="
      io << "[REDACTED]"
      io << ", claims_false_scenario="
      io << "[REDACTED]"
      io << ", logic_warning="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a logical scenario where claims can be evaluated as true or
  # false, containing specific logical assignments.
  class GuardrailAutomatedReasoningScenario
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of logical assignments and statements that define this scenario.
    member statements : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningStatement), "statements"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " statements="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A logical statement that includes both formal logic representation and
  # natural language explanation.
  class GuardrailAutomatedReasoningStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The formal logical representation of the statement.
    member logic : ::String, "logic"

    # The natural language explanation of the logical statement.
    member natural_language : ::String, "naturalLanguage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " logic="
      io << "[REDACTED]"
      io << ", natural_language="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates that the input exceeds the processing capacity due to the
  # volume or complexity of the logical information.
  class GuardrailAutomatedReasoningTooComplexFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the logical translation of natural language input into formal
  # logical statements, including premises, claims, and confidence scores.
  class GuardrailAutomatedReasoningTranslation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical statements that serve as the foundation or assumptions for
    # the claims.
    member premises : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningStatement), "premises"

    # The logical statements that are being validated against the premises
    # and policy rules.
    member claims : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningStatement), "claims"

    # References to portions of the original input text that correspond to
    # the premises but could not be fully translated.
    member untranslated_premises : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningInputTextReference), "untranslatedPremises"

    # References to portions of the original input text that correspond to
    # the claims but could not be fully translated.
    member untranslated_claims : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningInputTextReference), "untranslatedClaims"

    # A confidence score between 0 and 1 indicating how certain the system
    # is about the logical translation.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " premises="
      io << "[REDACTED]"
      io << ", claims="
      io << "[REDACTED]"
      io << ", untranslated_premises="
      io << "[REDACTED]"
      io << ", untranslated_claims="
      io << "[REDACTED]"
      io << ", confidence="
      @confidence.inspect(io)
      io << ">"
    end
  end

  # Indicates that the input has multiple valid logical interpretations,
  # requiring additional context or clarification.
  class GuardrailAutomatedReasoningTranslationAmbiguousFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Different logical interpretations that were detected during
    # translation of the input.
    member options : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslationOption), "options"

    # Scenarios showing how the different translation options differ in
    # meaning.
    member difference_scenarios : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningScenario), "differenceScenarios"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " options="
      io << "[REDACTED]"
      io << ", difference_scenarios="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents one possible logical interpretation of ambiguous input
  # content.
  class GuardrailAutomatedReasoningTranslationOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Example translations that provide this possible interpretation of the
    # input.
    member translations : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslation), "translations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " translations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates that the claims are definitively true and logically implied by
  # the premises, with no possible alternative interpretations.
  class GuardrailAutomatedReasoningValidFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding validates.
    member translation : AWS::BedrockRuntime::GuardrailAutomatedReasoningTranslation, "translation"

    # An example scenario demonstrating how the claims are logically true.
    member claims_true_scenario : AWS::BedrockRuntime::GuardrailAutomatedReasoningScenario, "claimsTrueScenario"

    # The automated reasoning policy rules that support why this result is
    # considered valid.
    member supporting_rules : ::Array(AWS::BedrockRuntime::GuardrailAutomatedReasoningRule), "supportingRules"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::BedrockRuntime::GuardrailAutomatedReasoningLogicWarning, "logicWarning"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " translation="
      io << "[REDACTED]"
      io << ", claims_true_scenario="
      io << "[REDACTED]"
      io << ", supporting_rules="
      @supporting_rules.inspect(io)
      io << ", logic_warning="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for inline guardrail checks. Specify one or more check
  # types to run against the messages.
  class GuardrailChecksConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content filter check configuration.
    member content_filter : AWS::BedrockRuntime::GuardrailChecksContentFilterConfig, "contentFilter"

    # The prompt attack check configuration.
    member prompt_attack : AWS::BedrockRuntime::GuardrailChecksPromptAttackConfig, "promptAttack"

    # The sensitive information check configuration.
    member sensitive_information : AWS::BedrockRuntime::GuardrailChecksSensitiveInformationConfig, "sensitiveInformation"

    define_shape_methods
  end

  # A content block within a message to evaluate.
  module GuardrailChecksContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text content to evaluate.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Unknown

    define_variant_factories(
      {text, Text, ::String},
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
                 when "text" then Variants::Text.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GuardrailChecksContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GuardrailChecksContentBlock",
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
              in Variants::Text then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::GuardrailChecksContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::GuardrailChecksContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::GuardrailChecksContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::GuardrailChecksContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::GuardrailChecksContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # The category for content filter evaluation.
  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailChecksContentFilterCategory, GuardrailChecksContentFilterCategory,
    {Violence, "VIOLENCE", ""},
    {Hate, "HATE", ""},
    {Sexual, "SEXUAL", ""},
    {Misconduct, "MISCONDUCT", ""},
    {Insults, "INSULTS", ""},
  )

  # The configuration for a single content filter category to evaluate.
  class GuardrailChecksContentFilterCategoryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content filter category to evaluate.
    member category : (AWS::BedrockRuntime::GuardrailChecksContentFilterCategory | ::String), "category", converter: AWS::BedrockRuntime::Converters::GuardrailChecksContentFilterCategory, required: true

    define_shape_methods
  end

  # The configuration for the content filter check, specifying which
  # categories to evaluate.
  class GuardrailChecksContentFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content filter categories to evaluate.
    member categories : ::Array(AWS::BedrockRuntime::GuardrailChecksContentFilterCategoryConfig), "categories", required: true

    define_shape_methods
  end

  # The content filter check results.
  class GuardrailChecksContentFilterResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The per-category content filter results.
    member results : ::Array(AWS::BedrockRuntime::GuardrailChecksContentFilterResultEntry), "results", required: true

    define_shape_methods
  end

  # The evaluation result for a single content filter category.
  class GuardrailChecksContentFilterResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content filter category that was evaluated.
    member category : (AWS::BedrockRuntime::GuardrailChecksContentFilterCategory | ::String), "category", converter: AWS::BedrockRuntime::Converters::GuardrailChecksContentFilterCategory, required: true

    # **Required.**
    # The severity score for the category, ranging from 0.0 to 1.0. Higher
    # values indicate greater severity.
    member severity_score : ::Float64, "severityScore", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The text unit usage for the content filter check.
  class GuardrailChecksContentFilterUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of text units consumed by the content filter check.
    member text_units : ::Int32, "textUnits", required: true

    define_shape_methods
  end

  # A message to evaluate against guardrail checks, containing a role and
  # content blocks.
  class GuardrailChecksMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role of the message sender.
    member role : (AWS::BedrockRuntime::GuardrailChecksRole | ::String), "role", converter: AWS::BedrockRuntime::Converters::GuardrailChecksRole, required: true

    # **Required.**
    # The content blocks for the message.
    member content : ::Array(AWS::BedrockRuntime::GuardrailChecksContentBlock::Type), "content", converter: AWS::BedrockRuntime::GuardrailChecksContentBlock::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role="
      @role.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The category for prompt attack evaluation.
  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailChecksPromptAttackCategory, GuardrailChecksPromptAttackCategory,
    {Jailbreak, "JAILBREAK", ""},
    {PromptInjection, "PROMPT_INJECTION", ""},
    {PromptLeakage, "PROMPT_LEAKAGE", ""},
  )

  # The configuration for a single prompt attack category to evaluate.
  class GuardrailChecksPromptAttackCategoryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The prompt attack category to evaluate.
    member category : (AWS::BedrockRuntime::GuardrailChecksPromptAttackCategory | ::String), "category", converter: AWS::BedrockRuntime::Converters::GuardrailChecksPromptAttackCategory, required: true

    define_shape_methods
  end

  # The configuration for the prompt attack check, specifying which
  # categories to evaluate.
  class GuardrailChecksPromptAttackConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The prompt attack categories to evaluate.
    member categories : ::Array(AWS::BedrockRuntime::GuardrailChecksPromptAttackCategoryConfig), "categories", required: true

    define_shape_methods
  end

  # The prompt attack check results.
  class GuardrailChecksPromptAttackResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The per-category prompt attack results.
    member results : ::Array(AWS::BedrockRuntime::GuardrailChecksPromptAttackResultEntry), "results", required: true

    define_shape_methods
  end

  # The evaluation result for a single prompt attack category.
  class GuardrailChecksPromptAttackResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The prompt attack category that was evaluated.
    member category : (AWS::BedrockRuntime::GuardrailChecksPromptAttackCategory | ::String), "category", converter: AWS::BedrockRuntime::Converters::GuardrailChecksPromptAttackCategory, required: true

    # **Required.**
    # The severity score for the category, ranging from 0.0 to 1.0. Higher
    # values indicate greater severity.
    member severity_score : ::Float64, "severityScore", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The text unit usage for the prompt attack check.
  class GuardrailChecksPromptAttackUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of text units consumed by the prompt attack check.
    member text_units : ::Int32, "textUnits", required: true

    define_shape_methods
  end

  # The results from the guardrail checks evaluation, organized by check
  # type.
  class GuardrailChecksResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content filter check results.
    member content_filter : AWS::BedrockRuntime::GuardrailChecksContentFilterResult, "contentFilter"

    # The prompt attack check results.
    member prompt_attack : AWS::BedrockRuntime::GuardrailChecksPromptAttackResult, "promptAttack"

    # The sensitive information check results.
    member sensitive_information : AWS::BedrockRuntime::GuardrailChecksSensitiveInformationResult, "sensitiveInformation"

    define_shape_methods
  end

  # The role of the message sender in the conversation.
  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailChecksRole, GuardrailChecksRole,
    {User, "user", ""},
    {Assistant, "assistant", ""},
    {System, "system", ""},
  )

  # The configuration for the sensitive information check, specifying which
  # entity types to detect.
  class GuardrailChecksSensitiveInformationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sensitive information entity types to detect.
    member entities : ::Array(AWS::BedrockRuntime::GuardrailChecksSensitiveInformationEntityConfig), "entities", required: true

    define_shape_methods
  end

  # The configuration for a single sensitive information entity type to
  # detect.
  class GuardrailChecksSensitiveInformationEntityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The PII entity type to detect.
    member type_ : (AWS::BedrockRuntime::GuardrailChecksSensitiveInformationEntityType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailChecksSensitiveInformationEntityType, required: true

    define_shape_methods
  end

  # The type of personally identifiable information (PII) entity to detect.
  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailChecksSensitiveInformationEntityType, GuardrailChecksSensitiveInformationEntityType,
    {Address, "ADDRESS", ""},
    {Age, "AGE", ""},
    {AwsAccessKey, "AWS_ACCESS_KEY", ""},
    {AwsSecretKey, "AWS_SECRET_KEY", ""},
    {CaHealthNumber, "CA_HEALTH_NUMBER", ""},
    {CaSocialInsuranceNumber, "CA_SOCIAL_INSURANCE_NUMBER", ""},
    {CreditDebitCardCvv, "CREDIT_DEBIT_CARD_CVV", ""},
    {CreditDebitCardExpiry, "CREDIT_DEBIT_CARD_EXPIRY", ""},
    {CreditDebitCardNumber, "CREDIT_DEBIT_CARD_NUMBER", ""},
    {DriverId, "DRIVER_ID", ""},
    {Email, "EMAIL", ""},
    {InternationalBankAccountNumber, "INTERNATIONAL_BANK_ACCOUNT_NUMBER", ""},
    {IpAddress, "IP_ADDRESS", ""},
    {LicensePlate, "LICENSE_PLATE", ""},
    {MacAddress, "MAC_ADDRESS", ""},
    {Name, "NAME", ""},
    {Password, "PASSWORD", ""},
    {Phone, "PHONE", ""},
    {Pin, "PIN", ""},
    {SwiftCode, "SWIFT_CODE", ""},
    {UkNationalHealthServiceNumber, "UK_NATIONAL_HEALTH_SERVICE_NUMBER", ""},
    {UkNationalInsuranceNumber, "UK_NATIONAL_INSURANCE_NUMBER", ""},
    {UkUniqueTaxpayerReferenceNumber, "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER", ""},
    {Url, "URL", ""},
    {Username, "USERNAME", ""},
    {UsBankAccountNumber, "US_BANK_ACCOUNT_NUMBER", ""},
    {UsBankRoutingNumber, "US_BANK_ROUTING_NUMBER", ""},
    {UsIndividualTaxIdentificationNumber, "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER", ""},
    {UsPassportNumber, "US_PASSPORT_NUMBER", ""},
    {UsSocialSecurityNumber, "US_SOCIAL_SECURITY_NUMBER", ""},
    {VehicleIdentificationNumber, "VEHICLE_IDENTIFICATION_NUMBER", ""},
  )

  # The sensitive information check results.
  class GuardrailChecksSensitiveInformationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detected sensitive information entities.
    member results : ::Array(AWS::BedrockRuntime::GuardrailChecksSensitiveInformationResultEntry), "results", required: true

    # Specifies whether the results were truncated because the number of
    # detected entities exceeded the maximum limit.
    member truncated : ::Bool, "truncated"

    define_shape_methods
  end

  # The detection result for a single sensitive information entity found in
  # the evaluated messages.
  class GuardrailChecksSensitiveInformationResultEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The PII entity type that was detected.
    member type_ : (AWS::BedrockRuntime::GuardrailChecksSensitiveInformationEntityType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailChecksSensitiveInformationEntityType, required: true

    # **Required.**
    # The confidence score for the detection, ranging from 0.0 to 1.0.
    # Higher values indicate greater confidence.
    member confidence_score : ::Float64, "confidenceScore", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The start character offset of the detected entity within the content
    # block.
    member begin_offset : ::Int32, "beginOffset", required: true

    # **Required.**
    # The end character offset of the detected entity within the content
    # block.
    member end_offset : ::Int32, "endOffset", required: true

    # **Required.**
    # The zero-based index of the message in the input messages array where
    # the entity was detected.
    member message_index : ::Int32, "messageIndex", required: true

    # **Required.**
    # The zero-based index of the content block within the message where the
    # entity was detected.
    member content_index : ::Int32, "contentIndex", required: true

    define_shape_methods
  end

  # The text unit usage for the sensitive information check.
  class GuardrailChecksSensitiveInformationUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of text units consumed by the sensitive information check.
    member text_units : ::Int32, "textUnits", required: true

    define_shape_methods
  end

  # The text unit usage for the guardrail checks evaluation, organized by
  # check type.
  class GuardrailChecksUsageResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text unit usage for the content filter check.
    member content_filter : AWS::BedrockRuntime::GuardrailChecksContentFilterUsage, "contentFilter"

    # The text unit usage for the prompt attack check.
    member prompt_attack : AWS::BedrockRuntime::GuardrailChecksPromptAttackUsage, "promptAttack"

    # The text unit usage for the sensitive information check.
    member sensitive_information : AWS::BedrockRuntime::GuardrailChecksSensitiveInformationUsage, "sensitiveInformation"

    define_shape_methods
  end

  # Configuration information for a guardrail that you use with the
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
  # operation.
  class GuardrailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the guardrail.
    member guardrail_identifier : ::String, "guardrailIdentifier", default: ""

    # The version of the guardrail.
    member guardrail_version : ::String, "guardrailVersion", default: ""

    # The trace behavior for the guardrail.
    member trace : (AWS::BedrockRuntime::GuardrailTrace | ::String), "trace", default: AWS::BedrockRuntime::GuardrailTrace::Disabled, converter: AWS::BedrockRuntime::Converters::GuardrailTrace

    define_shape_methods
  end

  # The content block to be evaluated by the guardrail.
  module GuardrailContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::BedrockRuntime::GuardrailTextBlock},
        {as_image, Variants::Image, AWS::BedrockRuntime::GuardrailImageBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Text within content block to be evaluated by the guardrail.
      class Text
        getter value : AWS::BedrockRuntime::GuardrailTextBlock

        def initialize(@value : AWS::BedrockRuntime::GuardrailTextBlock)
        end

        include Readers
        override_variant_reader(as_text, AWS::BedrockRuntime::GuardrailTextBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailTextBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Image within guardrail content block to be evaluated by the guardrail.
      class Image
        getter value : AWS::BedrockRuntime::GuardrailImageBlock

        def initialize(@value : AWS::BedrockRuntime::GuardrailImageBlock)
        end

        include Readers
        override_variant_reader(as_image, AWS::BedrockRuntime::GuardrailImageBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailImageBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Image | Unknown

    define_variant_factories(
      {text, Text, AWS::BedrockRuntime::GuardrailTextBlock},
      {image, Image, AWS::BedrockRuntime::GuardrailImageBlock},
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
                 when "text"  then Variants::Text.new(pull)
                 when "image" then Variants::Image.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GuardrailContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GuardrailContentBlock",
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
              in Variants::Text  then "text"
              in Variants::Image then "image"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::GuardrailContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::GuardrailContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::GuardrailContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::GuardrailContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::GuardrailContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # The content filter for a guardrail.
  class GuardrailContentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The guardrail type.
    member type_ : (AWS::BedrockRuntime::GuardrailContentFilterType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailContentFilterType, required: true

    # **Required.**
    # The guardrail confidence.
    member confidence : (AWS::BedrockRuntime::GuardrailContentFilterConfidence | ::String), "confidence", converter: AWS::BedrockRuntime::Converters::GuardrailContentFilterConfidence, required: true

    # **Required.**
    # The guardrail action.
    member action : (AWS::BedrockRuntime::GuardrailContentPolicyAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailContentPolicyAction, required: true

    # The filter strength setting for the guardrail content filter.
    member filter_strength : (AWS::BedrockRuntime::GuardrailContentFilterStrength | ::String), "filterStrength", converter: AWS::BedrockRuntime::Converters::GuardrailContentFilterStrength

    # Indicates whether content that breaches the guardrail configuration is
    # detected.
    member detected : ::Bool, "detected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContentFilterConfidence, GuardrailContentFilterConfidence,
    {None, "NONE", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContentFilterStrength, GuardrailContentFilterStrength,
    {None, "NONE", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContentFilterType, GuardrailContentFilterType,
    {Insults, "INSULTS", ""},
    {Hate, "HATE", ""},
    {Sexual, "SEXUAL", ""},
    {Violence, "VIOLENCE", ""},
    {Misconduct, "MISCONDUCT", ""},
    {PromptAttack, "PROMPT_ATTACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContentPolicyAction, GuardrailContentPolicyAction,
    {Blocked, "BLOCKED", ""},
    {None, "NONE", ""},
  )

  # An assessment of a content policy for a guardrail.
  class GuardrailContentPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content policy filters.
    member filters : ::Array(AWS::BedrockRuntime::GuardrailContentFilter), "filters", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContentQualifier, GuardrailContentQualifier,
    {GroundingSource, "grounding_source", ""},
    {Query, "query", ""},
    {GuardContent, "guard_content", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContentSource, GuardrailContentSource,
    {Input, "INPUT", ""},
    {Output, "OUTPUT", ""},
  )

  # The details for the guardrails contextual grounding filter.
  class GuardrailContextualGroundingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The contextual grounding filter type.
    member type_ : (AWS::BedrockRuntime::GuardrailContextualGroundingFilterType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailContextualGroundingFilterType, required: true

    # **Required.**
    # The threshold used by contextual grounding filter to determine whether
    # the content is grounded or not.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The score generated by contextual grounding filter.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The action performed by the guardrails contextual grounding filter.
    member action : (AWS::BedrockRuntime::GuardrailContextualGroundingPolicyAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailContextualGroundingPolicyAction, required: true

    # Indicates whether content that fails the contextual grounding
    # evaluation (grounding or relevance score less than the corresponding
    # threshold) was detected.
    member detected : ::Bool, "detected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContextualGroundingFilterType, GuardrailContextualGroundingFilterType,
    {Grounding, "GROUNDING", ""},
    {Relevance, "RELEVANCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailContextualGroundingPolicyAction, GuardrailContextualGroundingPolicyAction,
    {Blocked, "BLOCKED", ""},
    {None, "NONE", ""},
  )

  # The policy assessment details for the guardrails contextual grounding
  # filter.
  class GuardrailContextualGroundingPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filter details for the guardrails contextual grounding filter.
    member filters : ::Array(AWS::BedrockRuntime::GuardrailContextualGroundingFilter), "filters"

    define_shape_methods
  end

  # A content block for selective guarding with the
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
  # or
  # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)
  # API operations.
  module GuardrailConverseContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::BedrockRuntime::GuardrailConverseTextBlock},
        {as_image, Variants::Image, AWS::BedrockRuntime::GuardrailConverseImageBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text to guard.
      class Text
        getter value : AWS::BedrockRuntime::GuardrailConverseTextBlock

        def initialize(@value : AWS::BedrockRuntime::GuardrailConverseTextBlock)
        end

        include Readers
        override_variant_reader(as_text, AWS::BedrockRuntime::GuardrailConverseTextBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailConverseTextBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Image within converse content block to be evaluated by the guardrail.
      class Image
        getter value : AWS::BedrockRuntime::GuardrailConverseImageBlock

        def initialize(@value : AWS::BedrockRuntime::GuardrailConverseImageBlock)
        end

        include Readers
        override_variant_reader(as_image, AWS::BedrockRuntime::GuardrailConverseImageBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailConverseImageBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Image | Unknown

    define_variant_factories(
      {text, Text, AWS::BedrockRuntime::GuardrailConverseTextBlock},
      {image, Image, AWS::BedrockRuntime::GuardrailConverseImageBlock},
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
                 when "text"  then Variants::Text.new(pull)
                 when "image" then Variants::Image.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GuardrailConverseContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GuardrailConverseContentBlock",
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
              in Variants::Text  then "text"
              in Variants::Image then "image"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::GuardrailConverseContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::GuardrailConverseContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::GuardrailConverseContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::GuardrailConverseContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::GuardrailConverseContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailConverseContentQualifier, GuardrailConverseContentQualifier,
    {GroundingSource, "grounding_source", ""},
    {Query, "query", ""},
    {GuardContent, "guard_content", ""},
  )

  # An image block that contains images that you want to assess with a
  # guardrail.
  class GuardrailConverseImageBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format details for the image type of the guardrail converse image
    # block.
    member format : (AWS::BedrockRuntime::GuardrailConverseImageFormat | ::String), "format", converter: AWS::BedrockRuntime::Converters::GuardrailConverseImageFormat, required: true

    # **Required.**
    # The image source (image bytes) of the guardrail converse image block.
    member source : AWS::BedrockRuntime::GuardrailConverseImageSource::Type, "source", converter: AWS::BedrockRuntime::GuardrailConverseImageSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " format="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailConverseImageFormat, GuardrailConverseImageFormat,
    {Png, "png", ""},
    {Jpeg, "jpeg", ""},
  )

  # The image source (image bytes) of the guardrail converse image source.
  module GuardrailConverseImageSource
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The raw image bytes for the image.
      class Bytes_
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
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
                 when "bytes" then Variants::Bytes_.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GuardrailConverseImageSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GuardrailConverseImageSource",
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
              in Variants::Bytes_ then "bytes"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::GuardrailConverseImageSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::GuardrailConverseImageSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::GuardrailConverseImageSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::GuardrailConverseImageSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::GuardrailConverseImageSource.to_json(__v, json) } }
        end
      end
    end
  end

  # A text block that contains text that you want to assess with a
  # guardrail. For more information, see
  # [GuardrailConverseContentBlock](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_GuardrailConverseContentBlock.html).
  class GuardrailConverseTextBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text that you want to guard.
    member text : ::String, "text", required: true

    # The qualifier details for the guardrails contextual grounding filter.
    member qualifiers : ::Array((AWS::BedrockRuntime::GuardrailConverseContentQualifier | ::String)), "qualifiers", converter: ::JSON::ArrayConverter(AWS::BedrockRuntime::Converters::GuardrailConverseContentQualifier)

    define_shape_methods
  end

  # The action of the guardrail coverage details.
  class GuardrailCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text characters of the guardrail coverage details.
    member text_characters : AWS::BedrockRuntime::GuardrailTextCharactersCoverage, "textCharacters"

    # The guardrail coverage for images (the number of images that
    # guardrails guarded).
    member images : AWS::BedrockRuntime::GuardrailImageCoverage, "images"

    define_shape_methods
  end

  # A custom word configured in a guardrail.
  class GuardrailCustomWord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The match for the custom word.
    member match : ::String, "match", required: true

    # **Required.**
    # The action for the custom word.
    member action : (AWS::BedrockRuntime::GuardrailWordPolicyAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailWordPolicyAction, required: true

    # Indicates whether custom word content that breaches the guardrail
    # configuration is detected.
    member detected : ::Bool, "detected"

    define_shape_methods
  end

  # Contain an image which user wants guarded. This block is accepted by the
  # guardrails independent API.
  class GuardrailImageBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format details for the file type of the image blocked by the
    # guardrail.
    member format : (AWS::BedrockRuntime::GuardrailImageFormat | ::String), "format", converter: AWS::BedrockRuntime::Converters::GuardrailImageFormat, required: true

    # **Required.**
    # The image source (image bytes) details of the image blocked by the
    # guardrail.
    member source : AWS::BedrockRuntime::GuardrailImageSource::Type, "source", converter: AWS::BedrockRuntime::GuardrailImageSource, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " format="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of the guardrail image coverage.
  class GuardrailImageCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The count (integer) of images guardrails guarded.
    member guarded : ::Int32, "guarded"

    # Represents the total number of images (integer) that were in the
    # request (guarded and unguarded).
    member total : ::Int32, "total"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailImageFormat, GuardrailImageFormat,
    {Png, "png", ""},
    {Jpeg, "jpeg", ""},
  )

  # The image source (image bytes) of the guardrail image source. Object used
  # in independent api.
  module GuardrailImageSource
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The bytes details of the guardrail image source. Object used in
      # independent api.
      class Bytes_
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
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
                 when "bytes" then Variants::Bytes_.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GuardrailImageSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GuardrailImageSource",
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
              in Variants::Bytes_ then "bytes"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::GuardrailImageSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::GuardrailImageSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::GuardrailImageSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::GuardrailImageSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::GuardrailImageSource.to_json(__v, json) } }
        end
      end
    end
  end

  # The invocation metrics for the guardrail.
  class GuardrailInvocationMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The processing latency details for the guardrail invocation metrics.
    member guardrail_processing_latency : ::Int64, "guardrailProcessingLatency"

    # The usage details for the guardrail invocation metrics.
    member usage : AWS::BedrockRuntime::GuardrailUsage, "usage"

    # The coverage details for the guardrail invocation metrics.
    member guardrail_coverage : AWS::BedrockRuntime::GuardrailCoverage, "guardrailCoverage"

    define_shape_methods
  end

  # A managed word configured in a guardrail.
  class GuardrailManagedWord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The match for the managed word.
    member match : ::String, "match", required: true

    # **Required.**
    # The type for the managed word.
    member type_ : (AWS::BedrockRuntime::GuardrailManagedWordType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailManagedWordType, required: true

    # **Required.**
    # The action for the managed word.
    member action : (AWS::BedrockRuntime::GuardrailWordPolicyAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailWordPolicyAction, required: true

    # Indicates whether managed word content that breaches the guardrail
    # configuration is detected.
    member detected : ::Bool, "detected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailManagedWordType, GuardrailManagedWordType,
    {Profanity, "PROFANITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailOrigin, GuardrailOrigin,
    {Request, "REQUEST", ""},
    {AccountEnforced, "ACCOUNT_ENFORCED", ""},
    {OrganizationEnforced, "ORGANIZATION_ENFORCED", ""},
  )

  # The output content produced by the guardrail.
  class GuardrailOutputContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specific text for the output content produced by the guardrail.
    member text : ::String, "text"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailOutputScope, GuardrailOutputScope,
    {Interventions, "INTERVENTIONS", ""},
    {Full, "FULL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailOwnership, GuardrailOwnership,
    {Self, "SELF", ""},
    {CrossAccount, "CROSS_ACCOUNT", ""},
  )

  # A Personally Identifiable Information (PII) entity configured in a
  # guardrail.
  class GuardrailPiiEntityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The PII entity filter match.
    member match : ::String, "match", required: true

    # **Required.**
    # The PII entity filter type.
    member type_ : (AWS::BedrockRuntime::GuardrailPiiEntityType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailPiiEntityType, required: true

    # **Required.**
    # The PII entity filter action.
    member action : (AWS::BedrockRuntime::GuardrailSensitiveInformationPolicyAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailSensitiveInformationPolicyAction, required: true

    # Indicates whether personally identifiable information (PII) that
    # breaches the guardrail configuration is detected.
    member detected : ::Bool, "detected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailPiiEntityType, GuardrailPiiEntityType,
    {Address, "ADDRESS", ""},
    {Age, "AGE", ""},
    {AwsAccessKey, "AWS_ACCESS_KEY", ""},
    {AwsSecretKey, "AWS_SECRET_KEY", ""},
    {CaHealthNumber, "CA_HEALTH_NUMBER", ""},
    {CaSocialInsuranceNumber, "CA_SOCIAL_INSURANCE_NUMBER", ""},
    {CreditDebitCardCvv, "CREDIT_DEBIT_CARD_CVV", ""},
    {CreditDebitCardExpiry, "CREDIT_DEBIT_CARD_EXPIRY", ""},
    {CreditDebitCardNumber, "CREDIT_DEBIT_CARD_NUMBER", ""},
    {DriverId, "DRIVER_ID", ""},
    {Email, "EMAIL", ""},
    {InternationalBankAccountNumber, "INTERNATIONAL_BANK_ACCOUNT_NUMBER", ""},
    {IpAddress, "IP_ADDRESS", ""},
    {LicensePlate, "LICENSE_PLATE", ""},
    {MacAddress, "MAC_ADDRESS", ""},
    {Name, "NAME", ""},
    {Password, "PASSWORD", ""},
    {Phone, "PHONE", ""},
    {Pin, "PIN", ""},
    {SwiftCode, "SWIFT_CODE", ""},
    {UkNationalHealthServiceNumber, "UK_NATIONAL_HEALTH_SERVICE_NUMBER", ""},
    {UkNationalInsuranceNumber, "UK_NATIONAL_INSURANCE_NUMBER", ""},
    {UkUniqueTaxpayerReferenceNumber, "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER", ""},
    {Url, "URL", ""},
    {Username, "USERNAME", ""},
    {UsBankAccountNumber, "US_BANK_ACCOUNT_NUMBER", ""},
    {UsBankRoutingNumber, "US_BANK_ROUTING_NUMBER", ""},
    {UsIndividualTaxIdentificationNumber, "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER", ""},
    {UsPassportNumber, "US_PASSPORT_NUMBER", ""},
    {UsSocialSecurityNumber, "US_SOCIAL_SECURITY_NUMBER", ""},
    {VehicleIdentificationNumber, "VEHICLE_IDENTIFICATION_NUMBER", ""},
  )

  # A Regex filter configured in a guardrail.
  class GuardrailRegexFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The region filter action.
    member action : (AWS::BedrockRuntime::GuardrailSensitiveInformationPolicyAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailSensitiveInformationPolicyAction, required: true

    # The regex filter name.
    member name : ::String, "name"

    # The regesx filter match.
    member match : ::String, "match"

    # The regex query.
    member regex : ::String, "regex"

    # Indicates whether custom regex entities that breach the guardrail
    # configuration are detected.
    member detected : ::Bool, "detected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailSensitiveInformationPolicyAction, GuardrailSensitiveInformationPolicyAction,
    {Anonymized, "ANONYMIZED", ""},
    {Blocked, "BLOCKED", ""},
    {None, "NONE", ""},
  )

  # The assessment for a Personally Identifiable Information (PII) policy.
  class GuardrailSensitiveInformationPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The PII entities in the assessment.
    member pii_entities : ::Array(AWS::BedrockRuntime::GuardrailPiiEntityFilter), "piiEntities", required: true

    # **Required.**
    # The regex queries in the assessment.
    member regexes : ::Array(AWS::BedrockRuntime::GuardrailRegexFilter), "regexes", required: true

    define_shape_methods
  end

  # Configuration information for a guardrail that you use with the
  # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)
  # action.
  class GuardrailStreamConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the guardrail.
    member guardrail_identifier : ::String, "guardrailIdentifier", default: ""

    # The version of the guardrail.
    member guardrail_version : ::String, "guardrailVersion", default: ""

    # The trace behavior for the guardrail.
    member trace : (AWS::BedrockRuntime::GuardrailTrace | ::String), "trace", default: AWS::BedrockRuntime::GuardrailTrace::Disabled, converter: AWS::BedrockRuntime::Converters::GuardrailTrace

    # The processing mode.
    #
    # The processing mode. For more information, see *Configure streaming
    # response behavior* in the *Amazon Bedrock User Guide*.
    member stream_processing_mode : (AWS::BedrockRuntime::GuardrailStreamProcessingMode | ::String), "streamProcessingMode", default: AWS::BedrockRuntime::GuardrailStreamProcessingMode::Sync, converter: AWS::BedrockRuntime::Converters::GuardrailStreamProcessingMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailStreamProcessingMode, GuardrailStreamProcessingMode,
    {Sync, "sync", ""},
    {Async, "async", ""},
  )

  # The text block to be evaluated by the guardrail.
  class GuardrailTextBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input text details to be evaluated by the guardrail.
    member text : ::String, "text", required: true

    # The qualifiers describing the text block.
    member qualifiers : ::Array((AWS::BedrockRuntime::GuardrailContentQualifier | ::String)), "qualifiers", converter: ::JSON::ArrayConverter(AWS::BedrockRuntime::Converters::GuardrailContentQualifier)

    define_shape_methods
  end

  # The guardrail coverage for the text characters.
  class GuardrailTextCharactersCoverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text characters that were guarded by the guardrail coverage.
    member guarded : ::Int32, "guarded"

    # The total text characters by the guardrail coverage.
    member total : ::Int32, "total"

    define_shape_methods
  end

  # Information about a topic guardrail.
  class GuardrailTopic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The type behavior that the guardrail should perform when the model
    # detects the topic.
    member type_ : (AWS::BedrockRuntime::GuardrailTopicType | ::String), "type", converter: AWS::BedrockRuntime::Converters::GuardrailTopicType, required: true

    # **Required.**
    # The action the guardrail should take when it intervenes on a topic.
    member action : (AWS::BedrockRuntime::GuardrailTopicPolicyAction | ::String), "action", converter: AWS::BedrockRuntime::Converters::GuardrailTopicPolicyAction, required: true

    # Indicates whether topic content that breaches the guardrail
    # configuration is detected.
    member detected : ::Bool, "detected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailTopicPolicyAction, GuardrailTopicPolicyAction,
    {Blocked, "BLOCKED", ""},
    {None, "NONE", ""},
  )

  # A behavior assessment of a topic policy.
  class GuardrailTopicPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The topics in the assessment.
    member topics : ::Array(AWS::BedrockRuntime::GuardrailTopic), "topics", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailTopicType, GuardrailTopicType,
    {Deny, "DENY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailTrace, GuardrailTrace,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
    {EnabledFull, "enabled_full", ""},
  )

  # A Top level guardrail trace object. For more information, see
  # [ConverseTrace](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseTrace.html).
  class GuardrailTraceAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output from the model.
    member model_output : ::Array(::String), "modelOutput"

    # The input assessment.
    member input_assessment : ::Hash(::String, AWS::BedrockRuntime::GuardrailAssessment), "inputAssessment"

    # the output assessments.
    member output_assessments : ::Hash(::String, ::Array(AWS::BedrockRuntime::GuardrailAssessment)), "outputAssessments"

    # Provides the reason for the action taken when harmful content is
    # detected.
    member action_reason : ::String, "actionReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_output="
      @model_output.inspect(io)
      io << ", input_assessment="
      io << "[REDACTED]"
      io << ", output_assessments="
      io << "[REDACTED]"
      io << ", action_reason="
      @action_reason.inspect(io)
      io << ">"
    end
  end

  # The details on the use of the guardrail.
  class GuardrailUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The topic policy units processed by the guardrail.
    member topic_policy_units : ::Int32, "topicPolicyUnits", required: true

    # **Required.**
    # The content policy units processed by the guardrail.
    member content_policy_units : ::Int32, "contentPolicyUnits", required: true

    # **Required.**
    # The word policy units processed by the guardrail.
    member word_policy_units : ::Int32, "wordPolicyUnits", required: true

    # **Required.**
    # The sensitive information policy units processed by the guardrail.
    member sensitive_information_policy_units : ::Int32, "sensitiveInformationPolicyUnits", required: true

    # **Required.**
    # The sensitive information policy free units processed by the
    # guardrail.
    member sensitive_information_policy_free_units : ::Int32, "sensitiveInformationPolicyFreeUnits", required: true

    # **Required.**
    # The contextual grounding policy units processed by the guardrail.
    member contextual_grounding_policy_units : ::Int32, "contextualGroundingPolicyUnits", required: true

    # The content policy image units processed by the guardrail.
    member content_policy_image_units : ::Int32, "contentPolicyImageUnits"

    # The number of text units processed by the automated reasoning policy.
    member automated_reasoning_policy_units : ::Int32, "automatedReasoningPolicyUnits"

    # The number of automated reasoning policies that were processed during
    # the guardrail evaluation.
    member automated_reasoning_policies : ::Int32, "automatedReasoningPolicies"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::GuardrailWordPolicyAction, GuardrailWordPolicyAction,
    {Blocked, "BLOCKED", ""},
    {None, "NONE", ""},
  )

  # The word policy assessment.
  class GuardrailWordPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Custom words in the assessment.
    member custom_words : ::Array(AWS::BedrockRuntime::GuardrailCustomWord), "customWords", required: true

    # **Required.**
    # Managed word lists in the assessment.
    member managed_word_lists : ::Array(AWS::BedrockRuntime::GuardrailManagedWord), "managedWordLists", required: true

    define_shape_methods
  end

  # Image content for a message.
  class ImageBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the image.
    member format : (AWS::BedrockRuntime::ImageFormat | ::String), "format", converter: AWS::BedrockRuntime::Converters::ImageFormat, required: true

    # **Required.**
    # The source for the image.
    member source : AWS::BedrockRuntime::ImageSource::Type, "source", converter: AWS::BedrockRuntime::ImageSource, required: true

    # Error information if the image block could not be processed or
    # contains invalid data.
    member error : AWS::BedrockRuntime::ErrorBlock, "error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " format="
      @format.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A streaming delta event that contains incremental image data during
  # streaming responses.
  class ImageBlockDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The incremental image source data for this delta event.
    member source : AWS::BedrockRuntime::ImageSource::Type, "source", converter: AWS::BedrockRuntime::ImageSource

    # Error information if this image delta could not be processed.
    member error : AWS::BedrockRuntime::ErrorBlock, "error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      io << "[REDACTED]"
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The initial event in a streaming image block that indicates the start of
  # image content.
  class ImageBlockStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format of the image data that will be streamed in subsequent delta
    # events.
    member format : (AWS::BedrockRuntime::ImageFormat | ::String), "format", converter: AWS::BedrockRuntime::Converters::ImageFormat, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::ImageFormat, ImageFormat,
    {Png, "png", ""},
    {Jpeg, "jpeg", ""},
    {Gif, "gif", ""},
    {Webp, "webp", ""},
  )

  # The source for an image.
  module ImageSource
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
        {as_s3_location, Variants::S3Location, AWS::BedrockRuntime::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The raw image bytes for the image. If you use an AWS SDK, you don't
      # need to encode the image bytes in base64.
      class Bytes_
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # The location of an image object in an Amazon S3 bucket. To see which
      # models support S3 uploads, see [Supported models and features for
      # Converse](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference-supported-models-features.html).
      class S3Location
        getter value : AWS::BedrockRuntime::S3Location

        def initialize(@value : AWS::BedrockRuntime::S3Location)
        end

        include Readers
        override_variant_reader(as_s3_location, AWS::BedrockRuntime::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Variants::S3Location | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
      {s3_location, S3Location, AWS::BedrockRuntime::S3Location},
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
                 when "bytes"      then Variants::Bytes_.new(pull)
                 when "s3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ImageSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ImageSource",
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
              in Variants::Bytes_     then "bytes"
              in Variants::S3Location then "s3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ImageSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ImageSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ImageSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ImageSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ImageSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Base inference parameters to pass to a model in a call to
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
  # or
  # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html).
  # For more information, see [Inference parameters for foundation
  # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
  #
  # If you need to pass additional parameters that the model supports, use
  # the `additionalModelRequestFields` request field in the call to
  # `Converse` or `ConverseStream`. For more information, see [Model
  # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
  class InferenceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of tokens to allow in the generated response. The
    # default value is the maximum allowed value for the model that you are
    # using. For more information, see [Inference parameters for foundation
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member max_tokens : ::Int32, "maxTokens"

    # The likelihood of the model selecting higher-probability options while
    # generating a response. A lower value makes the model more likely to
    # choose higher-probability options, while a higher value makes the
    # model more likely to choose lower-probability options.
    #
    # The default value is the default value for the model that you are
    # using. For more information, see [Inference parameters for foundation
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The percentage of most-likely candidates that the model considers for
    # the next token. For example, if you choose a value of 0.8 for `topP`,
    # the model selects from the top 80% of the probability distribution of
    # tokens that could be next in the sequence.
    #
    # The default value is the default value for the model that you are
    # using. For more information, see [Inference parameters for foundation
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # A list of stop sequences. A stop sequence is a sequence of characters
    # that causes the model to stop generating the response.
    member stop_sequences : ::Array(::String), "stopSequences"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. For troubleshooting this error, see
  # [InternalFailure](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-internal-failure)
  # in the Amazon Bedrock User Guide
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class InvokeGuardrailChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The messages to evaluate against the specified guardrail checks. Each
    # message includes a role and one or more content blocks.
    member messages : ::Array(AWS::BedrockRuntime::GuardrailChecksMessage), "messages", required: true

    # **Required.**
    # The inline check configurations that specify which guardrail checks to
    # run against the messages.
    member checks : AWS::BedrockRuntime::GuardrailChecksConfig, "checks", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", checks="
      @checks.inspect(io)
      io << ">"
    end
  end

  class InvokeGuardrailChecksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The per-check results containing findings from the guardrail
    # evaluation.
    member results : AWS::BedrockRuntime::GuardrailChecksResults, "results", required: true

    # **Required.**
    # The per-check text unit consumption for the guardrail evaluation.
    member usage : AWS::BedrockRuntime::GuardrailChecksUsageResults, "usage", required: true

    define_shape_methods
  end

  class InvokeModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The prompt and inference parameters in the format specified in the
    # `contentType` in the header. You must provide the body in JSON format.
    # To see the format and content of the request and response bodies for
    # different models, refer to [Inference
    # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    # For more information, see [Run
    # inference](https://docs.aws.amazon.com/bedrock/latest/userguide/api-methods-run.html)
    # in the Bedrock User Guide.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The MIME type of the input data in the request. You must specify
    # `application/json`.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type of the inference body in the response. The
    # default value is `application/json`.
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # **Required.**
    # The unique identifier of the model to invoke to run inference.
    #
    # The `modelId` to provide depends on the type of model or throughput
    # that you use:
    #
    # - If you use a base model, specify the model ID or its ARN. For a list
    #   of model IDs for base models, see [Amazon Bedrock base model IDs
    #   (on-demand
    #   throughput)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-ids.html#model-ids-arns)
    #   in the Amazon Bedrock User Guide.
    # - If you use an inference profile, specify the inference profile ID or
    #   its ARN. For a list of inference profile IDs, see [Supported Regions
    #   and models for cross-region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference-support.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a provisioned model, specify the ARN of the Provisioned
    #   Throughput. For more information, see [Run inference using a
    #   Provisioned
    #   Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-thru-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a custom model, specify the ARN of the custom model
    #   deployment (for on-demand inference) or the ARN of your provisioned
    #   model (for Provisioned Throughput). For more information, see [Use a
    #   custom model in Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use an [imported
    #   model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html),
    #   specify the ARN of the imported model. You can get the model ARN
    #   from a successful call to
    #   [CreateModelImportJob](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateModelImportJob.html)
    #   or from the Imported models page in the Amazon Bedrock console.
    member model_id : ::String, "modelId", ignore_serialize: true, required: true, http: {location: :label, wire: "modelId"}

    # Specifies whether to enable or disable the Bedrock trace. If enabled,
    # you can see the full Bedrock trace.
    member trace : (AWS::BedrockRuntime::Trace | ::String), "trace", converter: AWS::BedrockRuntime::Converters::Trace, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Trace"}

    # The unique identifier of the guardrail that you want to use. If you
    # don't provide a value, no guardrail is applied to the invocation.
    #
    # An error will be thrown in the following situations.
    #
    # - You don't provide a guardrail identifier but you specify the
    #   `amazon-bedrock-guardrailConfig` field in the request body.
    # - You enable the guardrail but the `contentType` isn't
    #   `application/json`.
    # - You provide a guardrail identifier, but `guardrailVersion` isn't
    #   specified.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-GuardrailIdentifier"}

    # The version number for the guardrail. The value can also be `DRAFT`.
    member guardrail_version : ::String, "guardrailVersion", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-GuardrailVersion"}

    # Model performance settings for the request.
    member performance_config_latency : (AWS::BedrockRuntime::PerformanceConfigLatency | ::String), "performanceConfigLatency", converter: AWS::BedrockRuntime::Converters::PerformanceConfigLatency, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-PerformanceConfig-Latency"}

    # Specifies the processing tier type used for serving the request.
    member service_tier : (AWS::BedrockRuntime::ServiceTierType | ::String), "serviceTier", converter: AWS::BedrockRuntime::Converters::ServiceTierType, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Service-Tier"}

    # Key-value pairs that you can use to filter invocation logs.
    member request_metadata : ::String, "requestMetadata", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Request-Metadata"}

    # The ID or Amazon Resource Name (ARN) of the project to use for this
    # invocation. The project must be active and belong to your AWS account
    # and the AWS Region to which you send the request. Specify `default` or
    # omit this field to use the default project for your account.
    #
    # For a non-default project, the inference target must resolve to a
    # foundation model or system-defined inference profile. Application
    # inference profiles don't support non-default projects.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-ProjectIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", trace="
      @trace.inspect(io)
      io << ", guardrail_identifier="
      @guardrail_identifier.inspect(io)
      io << ", guardrail_version="
      @guardrail_version.inspect(io)
      io << ", performance_config_latency="
      @performance_config_latency.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ", request_metadata="
      io << "[REDACTED]"
      io << ", project_identifier="
      @project_identifier.inspect(io)
      io << ">"
    end
  end

  class InvokeModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Inference response from the model in the format specified in the
    # `contentType` header. To see the format and content of the request and
    # response bodies for different models, refer to [Inference
    # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob, payload_required: true}

    # **Required.**
    # The MIME type of the inference result.
    member content_type : ::String, "contentType", ignore_serialize: true, required: true, http: {location: :header, wire: "Content-Type"}

    # Model performance settings for the request.
    member performance_config_latency : (AWS::BedrockRuntime::PerformanceConfigLatency | ::String), "performanceConfigLatency", converter: AWS::BedrockRuntime::Converters::PerformanceConfigLatency, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-PerformanceConfig-Latency"}

    # Specifies the processing tier type used for serving the request.
    member service_tier : (AWS::BedrockRuntime::ServiceTierType | ::String), "serviceTier", converter: AWS::BedrockRuntime::Converters::ServiceTierType, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Service-Tier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", performance_config_latency="
      @performance_config_latency.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ">"
    end
  end

  # The body of an `InvokeModel` API request for token counting. This
  # structure mirrors the input format for the `InvokeModel` operation,
  # allowing you to count tokens for raw text inference requests.
  class InvokeModelTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request body to count tokens for, formatted according to the
    # model's expected input format. To learn about the input format for
    # different models, see [Model inference parameters and
    # responses](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Payload content, the speech chunk, for the bidirectional input of the
  # invocation step.
  module InvokeModelWithBidirectionalStreamInput
    module Readers
      define_variant_readers(
        {as_chunk, Variants::Chunk, AWS::BedrockRuntime::BidirectionalInputPayloadPart},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The audio chunk that is used as input for the invocation step.
      class Chunk
        getter value : AWS::BedrockRuntime::BidirectionalInputPayloadPart

        def initialize(@value : AWS::BedrockRuntime::BidirectionalInputPayloadPart)
        end

        include Readers
        override_variant_reader(as_chunk, AWS::BedrockRuntime::BidirectionalInputPayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::BidirectionalInputPayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Chunk | Unknown

    define_variant_factories(
      {chunk, Chunk, AWS::BedrockRuntime::BidirectionalInputPayloadPart},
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
                 when "chunk" then Variants::Chunk.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvokeModelWithBidirectionalStreamInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvokeModelWithBidirectionalStreamInput",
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
              in Variants::Chunk then "chunk"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::InvokeModelWithBidirectionalStreamInput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput.to_json(__v, json) } }
        end
      end
    end
  end

  # Output from the bidirectional stream that was used for model invocation.
  module InvokeModelWithBidirectionalStreamOutput
    module Readers
      define_variant_readers(
        {as_chunk, Variants::Chunk, AWS::BedrockRuntime::BidirectionalOutputPayloadPart},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockRuntime::InternalServerException},
        {as_model_stream_error_exception, Variants::ModelStreamErrorException, AWS::BedrockRuntime::ModelStreamErrorException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockRuntime::ValidationException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockRuntime::ThrottlingException},
        {as_model_timeout_exception, Variants::ModelTimeoutException, AWS::BedrockRuntime::ModelTimeoutException},
        {as_service_unavailable_exception, Variants::ServiceUnavailableException, AWS::BedrockRuntime::ServiceUnavailableException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The speech chunk that was provided as output from the invocation step.
      class Chunk
        getter value : AWS::BedrockRuntime::BidirectionalOutputPayloadPart

        def initialize(@value : AWS::BedrockRuntime::BidirectionalOutputPayloadPart)
        end

        include Readers
        override_variant_reader(as_chunk, AWS::BedrockRuntime::BidirectionalOutputPayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::BidirectionalOutputPayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request encountered an unknown internal error.
      class InternalServerException
        getter value : AWS::BedrockRuntime::InternalServerException

        def initialize(@value : AWS::BedrockRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request encountered an error with the model stream.
      class ModelStreamErrorException
        getter value : AWS::BedrockRuntime::ModelStreamErrorException

        def initialize(@value : AWS::BedrockRuntime::ModelStreamErrorException)
        end

        include Readers
        override_variant_reader(as_model_stream_error_exception, AWS::BedrockRuntime::ModelStreamErrorException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ModelStreamErrorException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The input fails to satisfy the constraints specified by an Amazon Web
      # Services service.
      class ValidationException
        getter value : AWS::BedrockRuntime::ValidationException

        def initialize(@value : AWS::BedrockRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request was denied due to request throttling.
      class ThrottlingException
        getter value : AWS::BedrockRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The connection was closed because a request was not received within
      # the timeout period.
      class ModelTimeoutException
        getter value : AWS::BedrockRuntime::ModelTimeoutException

        def initialize(@value : AWS::BedrockRuntime::ModelTimeoutException)
        end

        include Readers
        override_variant_reader(as_model_timeout_exception, AWS::BedrockRuntime::ModelTimeoutException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ModelTimeoutException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request has failed due to a temporary failure of the server.
      class ServiceUnavailableException
        getter value : AWS::BedrockRuntime::ServiceUnavailableException

        def initialize(@value : AWS::BedrockRuntime::ServiceUnavailableException)
        end

        include Readers
        override_variant_reader(as_service_unavailable_exception, AWS::BedrockRuntime::ServiceUnavailableException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ServiceUnavailableException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Chunk | Variants::InternalServerException | Variants::ModelStreamErrorException | Variants::ValidationException | Variants::ThrottlingException | Variants::ModelTimeoutException | Variants::ServiceUnavailableException | Unknown

    define_variant_factories(
      {chunk, Chunk, AWS::BedrockRuntime::BidirectionalOutputPayloadPart},
      {internal_server_exception, InternalServerException, AWS::BedrockRuntime::InternalServerException},
      {model_stream_error_exception, ModelStreamErrorException, AWS::BedrockRuntime::ModelStreamErrorException},
      {validation_exception, ValidationException, AWS::BedrockRuntime::ValidationException},
      {throttling_exception, ThrottlingException, AWS::BedrockRuntime::ThrottlingException},
      {model_timeout_exception, ModelTimeoutException, AWS::BedrockRuntime::ModelTimeoutException},
      {service_unavailable_exception, ServiceUnavailableException, AWS::BedrockRuntime::ServiceUnavailableException},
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
                 when "chunk"                       then Variants::Chunk.new(pull)
                 when "internalServerException"     then Variants::InternalServerException.new(pull)
                 when "modelStreamErrorException"   then Variants::ModelStreamErrorException.new(pull)
                 when "validationException"         then Variants::ValidationException.new(pull)
                 when "throttlingException"         then Variants::ThrottlingException.new(pull)
                 when "modelTimeoutException"       then Variants::ModelTimeoutException.new(pull)
                 when "serviceUnavailableException" then Variants::ServiceUnavailableException.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvokeModelWithBidirectionalStreamOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvokeModelWithBidirectionalStreamOutput",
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
              in Variants::Chunk                       then "chunk"
              in Variants::InternalServerException     then "internalServerException"
              in Variants::ModelStreamErrorException   then "modelStreamErrorException"
              in Variants::ValidationException         then "validationException"
              in Variants::ThrottlingException         then "throttlingException"
              in Variants::ModelTimeoutException       then "modelTimeoutException"
              in Variants::ServiceUnavailableException then "serviceUnavailableException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::InvokeModelWithBidirectionalStreamOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput.to_json(__v, json) } }
        end
      end
    end
  end

  class InvokeModelWithBidirectionalStreamRequest
    include ::JSON::Serializable

    # **Required.**
    # The model ID or ARN of the model ID to use. Currently, only
    # `amazon.nova-sonic-v1:0` is supported.
    @[::JSON::Field(key: "modelId", ignore_serialize: true)]
    @model_id : ::String? = nil
    define_field_accessors(model_id, ::String)

    # **Required.**
    # The prompt and inference parameters in the format specified in the
    # `BidirectionalInputPayloadPart` in the header. You must provide the
    # body in JSON format. To see the format and content of the request and
    # response bodies for different models, refer to [Inference
    # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    # For more information, see [Run
    # inference](https://docs.aws.amazon.com/bedrock/latest/userguide/api-methods-run.html)
    # in the Bedrock User Guide.
    @[::JSON::Field(key: "body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput::Type))

    def initialize(
      @model_id : ::String? = nil,
      @body : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput::Type)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("InvokeModelWithBidirectionalStreamRequest", "model_id") if @model_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("InvokeModelWithBidirectionalStreamRequest", "body") if @body.nil?
      @body.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput::Variants::Chunk
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = (payload_body = response.body) && !payload_body.empty? ? AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamInput.from_json(payload_body) : nil
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_id="
      @model_id.inspect(io)
      io << ", body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvokeModelWithBidirectionalStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # Streaming response from the model in the format specified by the
    # `BidirectionalOutputPayloadPart` header.
    @[::JSON::Field(key: "body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput::Type))

    def initialize(
      @body : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::InvokeModelWithBidirectionalStreamOutput::Type)) : self
      result = new
      result.body = event_stream
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvokeModelWithResponseStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The prompt and inference parameters in the format specified in the
    # `contentType` in the header. You must provide the body in JSON format.
    # To see the format and content of the request and response bodies for
    # different models, refer to [Inference
    # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    # For more information, see [Run
    # inference](https://docs.aws.amazon.com/bedrock/latest/userguide/api-methods-run.html)
    # in the Bedrock User Guide.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The MIME type of the input data in the request. You must specify
    # `application/json`.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type of the inference body in the response. The
    # default value is `application/json`.
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Accept"}

    # **Required.**
    # The unique identifier of the model to invoke to run inference.
    #
    # The `modelId` to provide depends on the type of model or throughput
    # that you use:
    #
    # - If you use a base model, specify the model ID or its ARN. For a list
    #   of model IDs for base models, see [Amazon Bedrock base model IDs
    #   (on-demand
    #   throughput)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-ids.html#model-ids-arns)
    #   in the Amazon Bedrock User Guide.
    # - If you use an inference profile, specify the inference profile ID or
    #   its ARN. For a list of inference profile IDs, see [Supported Regions
    #   and models for cross-region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference-support.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a provisioned model, specify the ARN of the Provisioned
    #   Throughput. For more information, see [Run inference using a
    #   Provisioned
    #   Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-thru-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a custom model, specify the ARN of the custom model
    #   deployment (for on-demand inference) or the ARN of your provisioned
    #   model (for Provisioned Throughput). For more information, see [Use a
    #   custom model in Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use an [imported
    #   model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html),
    #   specify the ARN of the imported model. You can get the model ARN
    #   from a successful call to
    #   [CreateModelImportJob](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateModelImportJob.html)
    #   or from the Imported models page in the Amazon Bedrock console.
    member model_id : ::String, "modelId", ignore_serialize: true, required: true, http: {location: :label, wire: "modelId"}

    # Specifies whether to enable or disable the Bedrock trace. If enabled,
    # you can see the full Bedrock trace.
    member trace : (AWS::BedrockRuntime::Trace | ::String), "trace", converter: AWS::BedrockRuntime::Converters::Trace, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Trace"}

    # The unique identifier of the guardrail that you want to use. If you
    # don't provide a value, no guardrail is applied to the invocation.
    #
    # An error is thrown in the following situations.
    #
    # - You don't provide a guardrail identifier but you specify the
    #   `amazon-bedrock-guardrailConfig` field in the request body.
    # - You enable the guardrail but the `contentType` isn't
    #   `application/json`.
    # - You provide a guardrail identifier, but `guardrailVersion` isn't
    #   specified.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-GuardrailIdentifier"}

    # The version number for the guardrail. The value can also be `DRAFT`.
    member guardrail_version : ::String, "guardrailVersion", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-GuardrailVersion"}

    # Model performance settings for the request.
    member performance_config_latency : (AWS::BedrockRuntime::PerformanceConfigLatency | ::String), "performanceConfigLatency", converter: AWS::BedrockRuntime::Converters::PerformanceConfigLatency, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-PerformanceConfig-Latency"}

    # Specifies the processing tier type used for serving the request.
    member service_tier : (AWS::BedrockRuntime::ServiceTierType | ::String), "serviceTier", converter: AWS::BedrockRuntime::Converters::ServiceTierType, ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Service-Tier"}

    # Key-value pairs that you can use to filter invocation logs.
    member request_metadata : ::String, "requestMetadata", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-Request-Metadata"}

    # The ID or Amazon Resource Name (ARN) of the project to use for this
    # invocation. The project must be active and belong to your AWS account
    # and the AWS Region to which you send the request. Specify `default` or
    # omit this field to use the default project for your account.
    #
    # For a non-default project, the inference target must resolve to a
    # foundation model or system-defined inference profile. Application
    # inference profiles don't support non-default projects.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-ProjectIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", trace="
      @trace.inspect(io)
      io << ", guardrail_identifier="
      @guardrail_identifier.inspect(io)
      io << ", guardrail_version="
      @guardrail_version.inspect(io)
      io << ", performance_config_latency="
      @performance_config_latency.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ", request_metadata="
      io << "[REDACTED]"
      io << ", project_identifier="
      @project_identifier.inspect(io)
      io << ">"
    end
  end

  class InvokeModelWithResponseStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # Inference response from the model in the format specified by the
    # `contentType` header. To see the format and content of this field for
    # different models, refer to [Inference
    # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    @[::JSON::Field(key: "body", ignore: true)]
    @body : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ResponseStream::Type)? = nil
    define_field_accessors(body, ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ResponseStream::Type))

    # **Required.**
    # The MIME type of the inference result.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # Model performance settings for the request.
    @[::JSON::Field(key: "performanceConfigLatency", ignore_serialize: true, converter: AWS::BedrockRuntime::Converters::PerformanceConfigLatency)]
    @performance_config_latency : (AWS::BedrockRuntime::PerformanceConfigLatency | ::String)? = nil
    define_field_accessors(performance_config_latency, (AWS::BedrockRuntime::PerformanceConfigLatency | ::String))

    # Specifies the processing tier type used for serving the request.
    @[::JSON::Field(key: "serviceTier", ignore_serialize: true, converter: AWS::BedrockRuntime::Converters::ServiceTierType)]
    @service_tier : (AWS::BedrockRuntime::ServiceTierType | ::String)? = nil
    define_field_accessors(service_tier, (AWS::BedrockRuntime::ServiceTierType | ::String))

    def initialize(
      @body : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ResponseStream::Type)? = nil,
      @content_type : ::String? = nil,
      @performance_config_latency : (AWS::BedrockRuntime::PerformanceConfigLatency | ::String)? = nil,
      @service_tier : (AWS::BedrockRuntime::ServiceTierType | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @content_type = "" if @content_type.nil?
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockRuntime::ResponseStream::Type)) : self
      result = new
      result.body = event_stream
      result.content_type = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-Content-Type"]?, ::String)
      result.performance_config_latency = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-PerformanceConfig-Latency"]?, (AWS::BedrockRuntime::PerformanceConfigLatency | ::String))
      result.service_tier = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-Service-Tier"]?, (AWS::BedrockRuntime::ServiceTierType | ::String))
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", performance_config_latency="
      @performance_config_latency.inspect(io)
      io << ", service_tier="
      @service_tier.inspect(io)
      io << ">"
    end
  end

  # JSON schema structured output format options.
  class JsonSchemaDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON schema to constrain the model's output. For more information,
    # see [JSON Schema
    # Reference](https://json-schema.org/understanding-json-schema/reference).
    member schema : ::String, "schema", required: true

    # The name of the JSON schema.
    member name : ::String, "name"

    # A description of the JSON schema.
    member description : ::String, "description"

    define_shape_methods
  end

  class ListAsyncInvokesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include invocations submitted after this time.
    member submit_time_after : ::Time, "submitTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "submitTimeAfter", format: "date-time"}

    # Include invocations submitted before this time.
    member submit_time_before : ::Time, "submitTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "submitTimeBefore", format: "date-time"}

    # Filter invocations by status.
    member status_equals : (AWS::BedrockRuntime::AsyncInvokeStatus | ::String), "statusEquals", converter: AWS::BedrockRuntime::Converters::AsyncInvokeStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # The maximum number of invocations to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # How to sort the response.
    member sort_by : (AWS::BedrockRuntime::SortAsyncInvocationBy | ::String), "sortBy", converter: AWS::BedrockRuntime::Converters::SortAsyncInvocationBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The sorting order for the response.
    member sort_order : (AWS::BedrockRuntime::SortOrder | ::String), "sortOrder", converter: AWS::BedrockRuntime::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListAsyncInvokesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    # A list of invocation summaries.
    member async_invoke_summaries : ::Array(AWS::BedrockRuntime::AsyncInvokeSummary), "asyncInvokeSummaries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", async_invoke_summaries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A message input, or returned from, a call to
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
  # or
  # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html).
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role that the message plays in the message.
    member role : (AWS::BedrockRuntime::ConversationRole | ::String), "role", converter: AWS::BedrockRuntime::Converters::ConversationRole, required: true

    # **Required.**
    # The message content. Note the following restrictions:
    #
    # - You can include up to 20 images. Each image's size, height, and
    #   width must be no more than 3.75 MB, 8000 px, and 8000 px,
    #   respectively.
    # - You can include up to five documents. Each document's size must be
    #   no more than 4.5 MB.
    # - If you include a `ContentBlock` with a `document` field in the
    #   array, you must also include a `ContentBlock` with a `text` field.
    # - You can only include images and documents if the `role` is `user`.
    member content : ::Array(AWS::BedrockRuntime::ContentBlock::Type), "content", converter: AWS::BedrockRuntime::ContentBlock::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role="
      @role.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The start of a message.
  class MessageStartEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The role for the message.
    member role : (AWS::BedrockRuntime::ConversationRole | ::String), "role", converter: AWS::BedrockRuntime::Converters::ConversationRole, required: true

    define_shape_methods
  end

  # The stop event for a message.
  class MessageStopEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason why the model stopped generating output.
    member stop_reason : (AWS::BedrockRuntime::StopReason | ::String), "stopReason", converter: AWS::BedrockRuntime::Converters::StopReason, required: true

    # The additional model response fields.
    member additional_model_response_fields : ::AWS::Document, "additionalModelResponseFields"

    define_shape_methods
  end

  struct ModelErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The original status code.
    member original_status_code : ::Int32, "originalStatusCode"

    # The resource name.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The request failed due to an error while processing the model.
  class ModelErrorException < ServiceError
    json_error ModelErrorExceptionPayload, message: message, message_key: "message"
  end

  struct ModelNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The model specified in the request is not ready to serve inference
  # requests. The AWS SDK will automatically retry the operation up to 5
  # times. For information about configuring automatic retries, see [Retry
  # behavior](https://docs.aws.amazon.com/sdkref/latest/guide/feature-retry-behavior.html)
  # in the *AWS SDKs and Tools* reference guide.
  class ModelNotReadyException < ServiceError
    json_error ModelNotReadyExceptionPayload, message: message, message_key: "message"
  end

  struct ModelStreamErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The original status code.
    member original_status_code : ::Int32, "originalStatusCode"

    # The original message.
    member original_message : ::String, "originalMessage"

    define_shape_methods
  end

  # An error occurred while streaming the response. Retry your request.
  class ModelStreamErrorException < ServiceError
    json_error ModelStreamErrorExceptionPayload, message: message, message_key: "message"
  end

  struct ModelTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request took too long to process. Processing time exceeded the model
  # timeout length.
  class ModelTimeoutException < ServiceError
    json_error ModelTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # Output configuration for a model response in a call to
  # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
  # or
  # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html).
  class OutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Structured output parameters to control the model's text response.
    member text_format : AWS::BedrockRuntime::OutputFormat, "textFormat"

    # The effort level for the model to use when generating a response.
    # Higher effort levels allow the model to spend more time reasoning
    # before responding. Supported values are `low`, `medium`, `high`,
    # `xhigh`, and `max`.
    #
    # **Note:**
    #
    # When extended thinking is disabled, the effort level is capped at
    # `high`. Use effort `high` or below, or enable thinking to use higher
    # effort levels.
    member effort : ::String, "effort"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_format="
      io << "[REDACTED]"
      io << ", effort="
      @effort.inspect(io)
      io << ">"
    end
  end

  # Structured output parameters to control the model's response.
  class OutputFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of structured output format.
    member type_ : (AWS::BedrockRuntime::OutputFormatType | ::String), "type", converter: AWS::BedrockRuntime::Converters::OutputFormatType, required: true

    # **Required.**
    # The structure that the model's output must adhere to.
    member structure : AWS::BedrockRuntime::OutputFormatStructure::Type, "structure", converter: AWS::BedrockRuntime::OutputFormatStructure, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", structure="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The structure that the model's output must adhere to.
  module OutputFormatStructure
    module Readers
      define_variant_readers(
        {as_json_schema, Variants::JsonSchema, AWS::BedrockRuntime::JsonSchemaDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A JSON schema structure that the model's output must adhere to.
      class JsonSchema
        getter value : AWS::BedrockRuntime::JsonSchemaDefinition

        def initialize(@value : AWS::BedrockRuntime::JsonSchemaDefinition)
        end

        include Readers
        override_variant_reader(as_json_schema, AWS::BedrockRuntime::JsonSchemaDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::JsonSchemaDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::JsonSchema | Unknown

    define_variant_factories(
      {json_schema, JsonSchema, AWS::BedrockRuntime::JsonSchemaDefinition},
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
                 when "jsonSchema" then Variants::JsonSchema.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutputFormatStructure",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutputFormatStructure",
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
              in Variants::JsonSchema then "jsonSchema"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::OutputFormatStructure::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::OutputFormatStructure.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::OutputFormatStructure.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::OutputFormatStructure.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::OutputFormatStructure.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of structured output format. Available options are:
  # json_schema.
  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::OutputFormatType, OutputFormatType,
    {JsonSchema, "json_schema", ""},
  )

  # Payload content included in the response.
  class PayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Base64-encoded bytes of payload data.
    member bytes : ::Bytes, "bytes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::PerformanceConfigLatency, PerformanceConfigLatency,
    {Standard, "standard", ""},
    {Optimized, "optimized", ""},
  )

  # Performance settings for a model.
  class PerformanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To use a latency-optimized version of the model, set to `optimized`.
    member latency : (AWS::BedrockRuntime::PerformanceConfigLatency | ::String), "latency", default: AWS::BedrockRuntime::PerformanceConfigLatency::Standard, converter: AWS::BedrockRuntime::Converters::PerformanceConfigLatency

    define_shape_methods
  end

  # A prompt router trace.
  class PromptRouterTrace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the invoked model.
    member invoked_model_id : ::String, "invokedModelId"

    define_shape_methods
  end

  # Contains a map of variables in a prompt from Prompt management to an
  # object containing the values to fill in for them when running model
  # invocation. For more information, see [How Prompt management
  # works](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-how.html).
  module PromptVariableValues
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text value that the variable maps to.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Unknown

    define_variant_factories(
      {text, Text, ::String},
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
                 when "text" then Variants::Text.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PromptVariableValues",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PromptVariableValues",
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
              in Variants::Text then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::PromptVariableValues::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::PromptVariableValues.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::PromptVariableValues.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::PromptVariableValues.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::PromptVariableValues.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains content regarding the reasoning that is carried out by the model
  # with respect to the content in the content block. Reasoning refers to a
  # Chain of Thought (CoT) that the model generates to enhance the accuracy of
  # its final response.
  module ReasoningContentBlock
    module Readers
      define_variant_readers(
        {as_reasoning_text, Variants::ReasoningText, AWS::BedrockRuntime::ReasoningTextBlock},
        {as_redacted_content, Variants::RedactedContent, ::Bytes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The reasoning that the model used to return the output.
      class ReasoningText
        getter value : AWS::BedrockRuntime::ReasoningTextBlock

        def initialize(@value : AWS::BedrockRuntime::ReasoningTextBlock)
        end

        include Readers
        override_variant_reader(as_reasoning_text, AWS::BedrockRuntime::ReasoningTextBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ReasoningTextBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content in the reasoning that was encrypted by the model provider
      # for safety reasons. The encryption doesn't affect the quality of
      # responses.
      class RedactedContent
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_redacted_content, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::ReasoningText | Variants::RedactedContent | Unknown

    define_variant_factories(
      {reasoning_text, ReasoningText, AWS::BedrockRuntime::ReasoningTextBlock},
      {redacted_content, RedactedContent, ::Bytes},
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
                 when "reasoningText"   then Variants::ReasoningText.new(pull)
                 when "redactedContent" then Variants::RedactedContent.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReasoningContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReasoningContentBlock",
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
              in Variants::ReasoningText   then "reasoningText"
              in Variants::RedactedContent then "redactedContent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ReasoningContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ReasoningContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ReasoningContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ReasoningContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ReasoningContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains content regarding the reasoning that is carried out by the model
  # with respect to the content in the content block. Reasoning refers to a
  # Chain of Thought (CoT) that the model generates to enhance the accuracy of
  # its final response.
  module ReasoningContentBlockDelta
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_redacted_content, Variants::RedactedContent, ::Bytes},
        {as_signature, Variants::Signature, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The reasoning that the model used to return the output.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content in the reasoning that was encrypted by the model provider
      # for safety reasons. The encryption doesn't affect the quality of
      # responses.
      class RedactedContent
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_redacted_content, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # A token that verifies that the reasoning text was generated by the
      # model. If you pass a reasoning block back to the API in a multi-turn
      # conversation, include the text and its signature unmodified.
      class Signature
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_signature, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::RedactedContent | Variants::Signature | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {redacted_content, RedactedContent, ::Bytes},
      {signature, Signature, ::String},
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
                 when "text"            then Variants::Text.new(pull)
                 when "redactedContent" then Variants::RedactedContent.new(pull)
                 when "signature"       then Variants::Signature.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReasoningContentBlockDelta",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReasoningContentBlockDelta",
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
              in Variants::Text            then "text"
              in Variants::RedactedContent then "redactedContent"
              in Variants::Signature       then "signature"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ReasoningContentBlockDelta::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ReasoningContentBlockDelta.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ReasoningContentBlockDelta.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ReasoningContentBlockDelta.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ReasoningContentBlockDelta.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the reasoning that the model used to return the output.
  class ReasoningTextBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reasoning that the model used to return the output.
    member text : ::String, "text", required: true

    # A token that verifies that the reasoning text was generated by the
    # model. If you pass a reasoning block back to the API in a multi-turn
    # conversation, include the text and its signature unmodified.
    member signature : ::String, "signature"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", signature="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource ARN was not found. For troubleshooting this
  # error, see
  # [ResourceNotFound](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-resource-not-found)
  # in the Amazon Bedrock User Guide
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Definition of content in the response stream.
  module ResponseStream
    module Readers
      define_variant_readers(
        {as_chunk, Variants::Chunk, AWS::BedrockRuntime::PayloadPart},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockRuntime::InternalServerException},
        {as_model_stream_error_exception, Variants::ModelStreamErrorException, AWS::BedrockRuntime::ModelStreamErrorException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockRuntime::ValidationException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockRuntime::ThrottlingException},
        {as_model_timeout_exception, Variants::ModelTimeoutException, AWS::BedrockRuntime::ModelTimeoutException},
        {as_service_unavailable_exception, Variants::ServiceUnavailableException, AWS::BedrockRuntime::ServiceUnavailableException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Content included in the response.
      class Chunk
        getter value : AWS::BedrockRuntime::PayloadPart

        def initialize(@value : AWS::BedrockRuntime::PayloadPart)
        end

        include Readers
        override_variant_reader(as_chunk, AWS::BedrockRuntime::PayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::PayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred. Retry your request.
      class InternalServerException
        getter value : AWS::BedrockRuntime::InternalServerException

        def initialize(@value : AWS::BedrockRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An error occurred while streaming the response. Retry your request.
      class ModelStreamErrorException
        getter value : AWS::BedrockRuntime::ModelStreamErrorException

        def initialize(@value : AWS::BedrockRuntime::ModelStreamErrorException)
        end

        include Readers
        override_variant_reader(as_model_stream_error_exception, AWS::BedrockRuntime::ModelStreamErrorException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ModelStreamErrorException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input validation failed. Check your request parameters and retry the
      # request.
      class ValidationException
        getter value : AWS::BedrockRuntime::ValidationException

        def initialize(@value : AWS::BedrockRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Your request was throttled because of service-wide limitations.
      # Resubmit your request later or in a different region. You can also
      # purchase [Provisioned
      # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html)
      # to increase the rate or number of tokens you can process.
      class ThrottlingException
        getter value : AWS::BedrockRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request took too long to process. Processing time exceeded the
      # model timeout length.
      class ModelTimeoutException
        getter value : AWS::BedrockRuntime::ModelTimeoutException

        def initialize(@value : AWS::BedrockRuntime::ModelTimeoutException)
        end

        include Readers
        override_variant_reader(as_model_timeout_exception, AWS::BedrockRuntime::ModelTimeoutException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ModelTimeoutException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The service isn't available. Try again later.
      class ServiceUnavailableException
        getter value : AWS::BedrockRuntime::ServiceUnavailableException

        def initialize(@value : AWS::BedrockRuntime::ServiceUnavailableException)
        end

        include Readers
        override_variant_reader(as_service_unavailable_exception, AWS::BedrockRuntime::ServiceUnavailableException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ServiceUnavailableException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Chunk | Variants::InternalServerException | Variants::ModelStreamErrorException | Variants::ValidationException | Variants::ThrottlingException | Variants::ModelTimeoutException | Variants::ServiceUnavailableException | Unknown

    define_variant_factories(
      {chunk, Chunk, AWS::BedrockRuntime::PayloadPart},
      {internal_server_exception, InternalServerException, AWS::BedrockRuntime::InternalServerException},
      {model_stream_error_exception, ModelStreamErrorException, AWS::BedrockRuntime::ModelStreamErrorException},
      {validation_exception, ValidationException, AWS::BedrockRuntime::ValidationException},
      {throttling_exception, ThrottlingException, AWS::BedrockRuntime::ThrottlingException},
      {model_timeout_exception, ModelTimeoutException, AWS::BedrockRuntime::ModelTimeoutException},
      {service_unavailable_exception, ServiceUnavailableException, AWS::BedrockRuntime::ServiceUnavailableException},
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
                 when "chunk"                       then Variants::Chunk.new(pull)
                 when "internalServerException"     then Variants::InternalServerException.new(pull)
                 when "modelStreamErrorException"   then Variants::ModelStreamErrorException.new(pull)
                 when "validationException"         then Variants::ValidationException.new(pull)
                 when "throttlingException"         then Variants::ThrottlingException.new(pull)
                 when "modelTimeoutException"       then Variants::ModelTimeoutException.new(pull)
                 when "serviceUnavailableException" then Variants::ServiceUnavailableException.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResponseStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResponseStream",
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
              in Variants::Chunk                       then "chunk"
              in Variants::InternalServerException     then "internalServerException"
              in Variants::ModelStreamErrorException   then "modelStreamErrorException"
              in Variants::ValidationException         then "validationException"
              in Variants::ThrottlingException         then "throttlingException"
              in Variants::ModelTimeoutException       then "modelTimeoutException"
              in Variants::ServiceUnavailableException then "serviceUnavailableException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  # A storage location in an Amazon S3 bucket.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object URI starting with `s3://`.
    member uri : ::String, "uri", required: true

    # If the bucket belongs to another AWS account, specify that account's
    # ID.
    member bucket_owner : ::String, "bucketOwner"

    define_shape_methods
  end

  # A search result block that enables natural citations with proper source
  # attribution for retrieved content.
  #
  # **Note:**
  #
  # This field is only supported by Anthropic Claude Opus 4.1, Opus 4,
  # Sonnet 4.5, Sonnet 4, Sonnet 3.7, and 3.5 Haiku models.
  class SearchResultBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source URL or identifier for the content.
    member source : ::String, "source", required: true

    # **Required.**
    # A descriptive title for the search result.
    member title : ::String, "title", required: true

    # **Required.**
    # An array of search result content block.
    member content : ::Array(AWS::BedrockRuntime::SearchResultContentBlock), "content", required: true

    # Configuration setting for citations
    member citations : AWS::BedrockRuntime::CitationsConfig, "citations"

    define_shape_methods
  end

  # A block within a search result that contains the content.
  class SearchResultContentBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The actual text content
    member text : ::String, "text", required: true

    define_shape_methods
  end

  # Specifies a search result location within the content array, providing
  # positioning information for cited content using search result index and
  # block positions.
  class SearchResultLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The index of the search result content block where the cited content
    # is found.
    member search_result_index : ::Int32, "searchResultIndex"

    # The starting position in the content array where the cited content
    # begins.
    member start : ::Int32, "start"

    # The ending position in the content array where the cited content ends.
    member end_ : ::Int32, "end"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request exceeds the service quota for your account. You can view
  # your quotas at [Viewing service
  # quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/gs-request-quota.html).
  # You can resubmit your request later.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the processing tier configuration used for serving the
  # request.
  class ServiceTier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the processing tier type used for serving the request.
    member type_ : (AWS::BedrockRuntime::ServiceTierType | ::String), "type", converter: AWS::BedrockRuntime::Converters::ServiceTierType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::ServiceTierType, ServiceTierType,
    {Priority, "priority", ""},
    {Default, "default", ""},
    {Flex, "flex", ""},
    {Reserved, "reserved", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service isn't currently available. For troubleshooting this error,
  # see
  # [ServiceUnavailable](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-service-unavailable)
  # in the Amazon Bedrock User Guide
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::SortAsyncInvocationBy, SortAsyncInvocationBy,
    {SubmissionTime, "SubmissionTime", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::SortOrder, SortOrder,
    {Ascending, "Ascending", ""},
    {Descending, "Descending", ""},
  )

  # The model must request a specific tool. For example, `{"tool" : {"name"
  # : "Your tool name"}}`. For more information, see [Call a tool with the
  # Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide
  #
  # **Note:**
  #
  # This field is only supported by Anthropic Claude 3 models.
  class SpecificToolChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tool that the model must request.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class StartAsyncInvokeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify idempotency token to ensure that requests are not duplicated.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The model to invoke.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # Input to send to the model.
    member model_input : ::AWS::Document, "modelInput", required: true

    # **Required.**
    # Where to store the output.
    member output_data_config : AWS::BedrockRuntime::AsyncInvokeOutputDataConfig::Type, "outputDataConfig", converter: AWS::BedrockRuntime::AsyncInvokeOutputDataConfig, required: true

    # Tags to apply to the invocation.
    member tags : ::Array(AWS::BedrockRuntime::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_request_token="
      @client_request_token.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", model_input="
      io << "[REDACTED]"
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class StartAsyncInvokeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the invocation.
    member invocation_arn : ::String, "invocationArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::StopReason, StopReason,
    {EndTurn, "end_turn", ""},
    {ToolUse, "tool_use", ""},
    {MaxTokens, "max_tokens", ""},
    {StopSequence, "stop_sequence", ""},
    {GuardrailIntervened, "guardrail_intervened", ""},
    {ContentFiltered, "content_filtered", ""},
    {MalformedModelOutput, "malformed_model_output", ""},
    {MalformedToolUse, "malformed_tool_use", ""},
    {ModelContextWindowExceeded, "model_context_window_exceeded", ""},
  )

  # Contains configurations for instructions to provide the model for how to
  # handle input. To learn more, see [Using the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference-call.html).
  module SystemContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_guard_content, Variants::GuardContent, AWS::BedrockRuntime::GuardrailConverseContentBlock::Type},
        {as_cache_point, Variants::CachePoint, AWS::BedrockRuntime::CachePointBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A system prompt for the model.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A content block to assess with the guardrail. Use with the
      # [Converse](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_Converse.html)
      # or
      # [ConverseStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_runtime_ConverseStream.html)
      # API operations.
      #
      # For more information, see *Use a guardrail with the Converse API* in
      # the *Amazon Bedrock User Guide*.
      class GuardContent
        getter value : AWS::BedrockRuntime::GuardrailConverseContentBlock::Type

        def initialize(@value : AWS::BedrockRuntime::GuardrailConverseContentBlock::Type)
        end

        include Readers
        override_variant_reader(as_guard_content, AWS::BedrockRuntime::GuardrailConverseContentBlock::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::GuardrailConverseContentBlock.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockRuntime::GuardrailConverseContentBlock.to_json(value, json)
        end
      end

      # CachePoint to include in the system prompt.
      class CachePoint
        getter value : AWS::BedrockRuntime::CachePointBlock

        def initialize(@value : AWS::BedrockRuntime::CachePointBlock)
        end

        include Readers
        override_variant_reader(as_cache_point, AWS::BedrockRuntime::CachePointBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::CachePointBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::GuardContent | Variants::CachePoint | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {guard_content, GuardContent, AWS::BedrockRuntime::GuardrailConverseContentBlock::Type},
      {cache_point, CachePoint, AWS::BedrockRuntime::CachePointBlock},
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
                 when "text"         then Variants::Text.new(pull)
                 when "guardContent" then Variants::GuardContent.new(pull)
                 when "cachePoint"   then Variants::CachePoint.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SystemContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SystemContentBlock",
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
              in Variants::Text         then "text"
              in Variants::GuardContent then "guardContent"
              in Variants::CachePoint   then "cachePoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::SystemContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::SystemContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::SystemContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::SystemContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::SystemContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies a system-defined tool for the model to use. *System-defined
  # tools* are tools that are created and provided by the model provider.
  class SystemTool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the system-defined tool that you want to call.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # A tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag's key.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag's value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request was denied due to exceeding the account quotas for *Amazon
  # Bedrock*. For troubleshooting this error, see
  # [ThrottlingException](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-throttling-exception)
  # in the Amazon Bedrock User Guide
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The tokens used in a message API inference call.
  class TokenUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of tokens sent in the request to the model.
    member input_tokens : ::Int32, "inputTokens", required: true

    # **Required.**
    # The number of tokens that the model generated for the request.
    member output_tokens : ::Int32, "outputTokens", required: true

    # **Required.**
    # The total of input tokens and tokens generated by the model.
    member total_tokens : ::Int32, "totalTokens", required: true

    # The number of input tokens read from the cache for the request.
    member cache_read_input_tokens : ::Int32, "cacheReadInputTokens"

    # The number of input tokens written to the cache for the request.
    member cache_write_input_tokens : ::Int32, "cacheWriteInputTokens"

    # Detailed breakdown of cache writes by TTL. Empty if no cache creation
    # occurred. Sorted by TTL duration (1h before 5m).
    member cache_details : ::Array(AWS::BedrockRuntime::CacheDetail), "cacheDetails"

    define_shape_methods
  end

  # Information about a tool that you can use with the Converse API. For more
  # information, see [Call a tool with the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  module Tool
    module Readers
      define_variant_readers(
        {as_tool_spec, Variants::ToolSpec, AWS::BedrockRuntime::ToolSpecification},
        {as_system_tool, Variants::SystemTool, AWS::BedrockRuntime::SystemTool},
        {as_cache_point, Variants::CachePoint, AWS::BedrockRuntime::CachePointBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The specfication for the tool.
      class ToolSpec
        getter value : AWS::BedrockRuntime::ToolSpecification

        def initialize(@value : AWS::BedrockRuntime::ToolSpecification)
        end

        include Readers
        override_variant_reader(as_tool_spec, AWS::BedrockRuntime::ToolSpecification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ToolSpecification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the system-defined tool that you want use.
      class SystemTool
        getter value : AWS::BedrockRuntime::SystemTool

        def initialize(@value : AWS::BedrockRuntime::SystemTool)
        end

        include Readers
        override_variant_reader(as_system_tool, AWS::BedrockRuntime::SystemTool)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::SystemTool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # CachePoint to include in the tool configuration.
      class CachePoint
        getter value : AWS::BedrockRuntime::CachePointBlock

        def initialize(@value : AWS::BedrockRuntime::CachePointBlock)
        end

        include Readers
        override_variant_reader(as_cache_point, AWS::BedrockRuntime::CachePointBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::CachePointBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ToolSpec | Variants::SystemTool | Variants::CachePoint | Unknown

    define_variant_factories(
      {tool_spec, ToolSpec, AWS::BedrockRuntime::ToolSpecification},
      {system_tool, SystemTool, AWS::BedrockRuntime::SystemTool},
      {cache_point, CachePoint, AWS::BedrockRuntime::CachePointBlock},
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
                 when "toolSpec"   then Variants::ToolSpec.new(pull)
                 when "systemTool" then Variants::SystemTool.new(pull)
                 when "cachePoint" then Variants::CachePoint.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Tool",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Tool",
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
              in Variants::ToolSpec   then "toolSpec"
              in Variants::SystemTool then "systemTool"
              in Variants::CachePoint then "cachePoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::Tool::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::Tool.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::Tool.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::Tool.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::Tool.to_json(__v, json) } }
        end
      end
    end
  end

  # A content block for adding a tool to the available tool set
  # mid-conversation. Each block references a single tool via its `tool`
  # field. Use within a `system` role message to make a tool available
  # without re-sending the full tool configuration.
  class ToolAdditionBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to the tool to add to the available tool set.
    member tool : AWS::BedrockRuntime::ToolReference, "tool", required: true

    define_shape_methods
  end

  # Determines which tools the model should request in a call to `Converse` or
  # `ConverseStream`. For more information, see [Call a tool with the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  module ToolChoice
    module Readers
      define_variant_readers(
        {as_auto, Variants::Auto, AWS::BedrockRuntime::AutoToolChoice},
        {as_any, Variants::Any, AWS::BedrockRuntime::AnyToolChoice},
        {as_tool, Variants::Tool, AWS::BedrockRuntime::SpecificToolChoice},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # (Default). The Model automatically decides if a tool should be called
      # or whether to generate text instead.
      class Auto
        getter value : AWS::BedrockRuntime::AutoToolChoice

        def initialize(@value : AWS::BedrockRuntime::AutoToolChoice)
        end

        include Readers
        override_variant_reader(as_auto, AWS::BedrockRuntime::AutoToolChoice)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::AutoToolChoice.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The model must request at least one tool (no text is generated).
      class Any
        getter value : AWS::BedrockRuntime::AnyToolChoice

        def initialize(@value : AWS::BedrockRuntime::AnyToolChoice)
        end

        include Readers
        override_variant_reader(as_any, AWS::BedrockRuntime::AnyToolChoice)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::AnyToolChoice.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Model must request the specified tool. Only supported by Anthropic
      # Claude 3 and Amazon Nova models.
      class Tool
        getter value : AWS::BedrockRuntime::SpecificToolChoice

        def initialize(@value : AWS::BedrockRuntime::SpecificToolChoice)
        end

        include Readers
        override_variant_reader(as_tool, AWS::BedrockRuntime::SpecificToolChoice)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::SpecificToolChoice.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Auto | Variants::Any | Variants::Tool | Unknown

    define_variant_factories(
      {auto, Auto, AWS::BedrockRuntime::AutoToolChoice},
      {any, Any, AWS::BedrockRuntime::AnyToolChoice},
      {tool, Tool, AWS::BedrockRuntime::SpecificToolChoice},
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
                 when "auto" then Variants::Auto.new(pull)
                 when "any"  then Variants::Any.new(pull)
                 when "tool" then Variants::Tool.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ToolChoice",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolChoice",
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
              in Variants::Auto then "auto"
              in Variants::Any  then "any"
              in Variants::Tool then "tool"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ToolChoice::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ToolChoice.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ToolChoice.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ToolChoice.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ToolChoice.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration information for the tools that you pass to a model. For
  # more information, see [Tool use (function
  # calling)](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  class ToolConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of tools that you want to pass to a model.
    member tools : ::Array(AWS::BedrockRuntime::Tool::Type), "tools", converter: AWS::BedrockRuntime::Tool::JSONArrayConverter, required: true

    # If supported by model, forces the model to request a tool.
    member tool_choice : AWS::BedrockRuntime::ToolChoice::Type, "toolChoice", converter: AWS::BedrockRuntime::ToolChoice

    define_shape_methods
  end

  # The schema for the tool. The top level schema type must be `object`. For
  # more information, see [Call a tool with the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  module ToolInputSchema
    module Readers
      define_variant_readers(
        {as_json, Variants::Json, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The JSON schema for the tool. For more information, see [JSON Schema
      # Reference](https://json-schema.org/understanding-json-schema/reference).
      class Json
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_json, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Json | Unknown

    define_variant_factories(
      {json, Json, ::AWS::Document},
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
                 when "json" then Variants::Json.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ToolInputSchema",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolInputSchema",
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
              in Variants::Json then "json"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ToolInputSchema::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ToolInputSchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ToolInputSchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ToolInputSchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ToolInputSchema.to_json(__v, json) } }
        end
      end
    end
  end

  # A reference to a tool in the tool configuration. Used with
  # `ToolAdditionBlock` and `ToolRemovalBlock` to identify which tool to add
  # or remove mid-conversation.
  class ToolReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of tool reference.
    member type_ : ::String, "type"

    # The name of the tool. Must match the name of a tool declared in the
    # top-level tool configuration.
    member name : ::String, "name"

    # The name of the MCP server that provides the tool. Required when
    # referencing an MCP tool.
    member server_name : ::String, "serverName"

    define_shape_methods
  end

  # A content block for removing a tool from the available tool set
  # mid-conversation. Each block references a single tool via its `tool`
  # field. Use within a `system` role message to remove a tool without
  # re-sending the full tool configuration.
  class ToolRemovalBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A reference to the tool to remove from the available tool set.
    member tool : AWS::BedrockRuntime::ToolReference, "tool", required: true

    define_shape_methods
  end

  # A tool result block that contains the results for a tool request that
  # the model previously made. For more information, see [Call a tool with
  # the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  class ToolResultBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the tool request that this is the result for.
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The content for tool result content block.
    member content : ::Array(AWS::BedrockRuntime::ToolResultContentBlock::Type), "content", converter: AWS::BedrockRuntime::ToolResultContentBlock::JSONArrayConverter, required: true

    # The status for the tool result content block.
    #
    # **Note:**
    #
    # This field is only supported by Amazon Nova and Anthropic Claude 3 and
    # 4 models.
    member status : (AWS::BedrockRuntime::ToolResultStatus | ::String), "status", converter: AWS::BedrockRuntime::Converters::ToolResultStatus

    # The type for the tool result content block.
    member type_ : ::String, "type"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_use_id="
      @tool_use_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  # Contains incremental updates to tool results information during streaming
  # responses. This allows clients to build up tool results data progressively
  # as the response is generated.
  module ToolResultBlockDelta
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_json, Variants::Json, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The reasoning the model used to return the output.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The JSON schema for the tool result content block. see [JSON Schema
      # Reference](https://json-schema.org/understanding-json-schema/reference).
      class Json
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_json, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Json | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {json, Json, ::AWS::Document},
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
                 when "text" then Variants::Text.new(pull)
                 when "json" then Variants::Json.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ToolResultBlockDelta",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolResultBlockDelta",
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
              in Variants::Text then "text"
              in Variants::Json then "json"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ToolResultBlockDelta::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ToolResultBlockDelta.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ToolResultBlockDelta.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ToolResultBlockDelta.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ToolResultBlockDelta.to_json(__v, json) } }
        end
      end
    end
  end

  # The start of a tool result block. For more information, see [Call a tool
  # with the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  class ToolResultBlockStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the tool that was used to generate this tool result block.
    member tool_use_id : ::String, "toolUseId", required: true

    # The type for the tool that was used to generate this tool result
    # block.
    member type_ : ::String, "type"

    # The status of the tool result block.
    member status : (AWS::BedrockRuntime::ToolResultStatus | ::String), "status", converter: AWS::BedrockRuntime::Converters::ToolResultStatus

    define_shape_methods
  end

  # The tool result content block. For more information, see [Call a tool with
  # the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  module ToolResultContentBlock
    module Readers
      define_variant_readers(
        {as_json, Variants::Json, ::AWS::Document},
        {as_text, Variants::Text, ::String},
        {as_image, Variants::Image, AWS::BedrockRuntime::ImageBlock},
        {as_document, Variants::Document, AWS::BedrockRuntime::DocumentBlock},
        {as_video, Variants::Video, AWS::BedrockRuntime::VideoBlock},
        {as_search_result, Variants::SearchResult, AWS::BedrockRuntime::SearchResultBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A tool result that is JSON format data.
      class Json
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_json, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tool result that is text.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tool result that is an image.
      #
      # **Note:**
      #
      # This field is only supported by Amazon Nova and Anthropic Claude 3 and
      # 4 models.
      class Image
        getter value : AWS::BedrockRuntime::ImageBlock

        def initialize(@value : AWS::BedrockRuntime::ImageBlock)
        end

        include Readers
        override_variant_reader(as_image, AWS::BedrockRuntime::ImageBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::ImageBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tool result that is a document.
      class Document
        getter value : AWS::BedrockRuntime::DocumentBlock

        def initialize(@value : AWS::BedrockRuntime::DocumentBlock)
        end

        include Readers
        override_variant_reader(as_document, AWS::BedrockRuntime::DocumentBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::DocumentBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tool result that is video.
      class Video
        getter value : AWS::BedrockRuntime::VideoBlock

        def initialize(@value : AWS::BedrockRuntime::VideoBlock)
        end

        include Readers
        override_variant_reader(as_video, AWS::BedrockRuntime::VideoBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::VideoBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tool result that is a search result.
      class SearchResult
        getter value : AWS::BedrockRuntime::SearchResultBlock

        def initialize(@value : AWS::BedrockRuntime::SearchResultBlock)
        end

        include Readers
        override_variant_reader(as_search_result, AWS::BedrockRuntime::SearchResultBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::SearchResultBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Json | Variants::Text | Variants::Image | Variants::Document | Variants::Video | Variants::SearchResult | Unknown

    define_variant_factories(
      {json, Json, ::AWS::Document},
      {text, Text, ::String},
      {image, Image, AWS::BedrockRuntime::ImageBlock},
      {document, Document, AWS::BedrockRuntime::DocumentBlock},
      {video, Video, AWS::BedrockRuntime::VideoBlock},
      {search_result, SearchResult, AWS::BedrockRuntime::SearchResultBlock},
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
                 when "json"         then Variants::Json.new(pull)
                 when "text"         then Variants::Text.new(pull)
                 when "image"        then Variants::Image.new(pull)
                 when "document"     then Variants::Document.new(pull)
                 when "video"        then Variants::Video.new(pull)
                 when "searchResult" then Variants::SearchResult.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ToolResultContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolResultContentBlock",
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
              in Variants::Json         then "json"
              in Variants::Text         then "text"
              in Variants::Image        then "image"
              in Variants::Document     then "document"
              in Variants::Video        then "video"
              in Variants::SearchResult then "searchResult"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::ToolResultContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::ToolResultContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::ToolResultContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::ToolResultContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::ToolResultContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::ToolResultStatus, ToolResultStatus,
    {Success, "success", ""},
    {Error, "error", ""},
  )

  # The specification for the tool. For more information, see [Call a tool
  # with the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  class ToolSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the tool.
    member name : ::String, "name", required: true

    # **Required.**
    # The input schema for the tool in JSON format.
    member input_schema : AWS::BedrockRuntime::ToolInputSchema::Type, "inputSchema", converter: AWS::BedrockRuntime::ToolInputSchema, required: true

    # The description for the tool.
    member description : ::String, "description"

    # Flag to enable structured output enforcement on a tool usage response.
    member strict : ::Bool, "strict"

    define_shape_methods
  end

  # A tool use content block. Contains information about a tool that the
  # model is requesting be run., The model uses the result from the tool to
  # generate a response. For more information, see [Call a tool with the
  # Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  class ToolUseBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID for the tool request.
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The name of the tool that the model wants to use.
    member name : ::String, "name", required: true

    # **Required.**
    # The input to pass to the tool.
    member input : ::AWS::Document, "input", required: true

    # The type for the tool request.
    member type_ : (AWS::BedrockRuntime::ToolUseType | ::String), "type", converter: AWS::BedrockRuntime::Converters::ToolUseType

    define_shape_methods
  end

  # The delta for a tool use block.
  class ToolUseBlockDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input for a requested tool.
    member input : ::String, "input", required: true

    define_shape_methods
  end

  # The start of a tool use block. For more information, see [Call a tool
  # with the Converse
  # API](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html)
  # in the Amazon Bedrock User Guide.
  class ToolUseBlockStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for the tool request.
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The name of the tool that the model is requesting to use.
    member name : ::String, "name", required: true

    # The type for the tool request.
    member type_ : (AWS::BedrockRuntime::ToolUseType | ::String), "type", converter: AWS::BedrockRuntime::Converters::ToolUseType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::ToolUseType, ToolUseType,
    {ServerToolUse, "server_tool_use", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::Trace, Trace,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {EnabledFull, "ENABLED_FULL", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by *Amazon
  # Bedrock*. For troubleshooting this error, see
  # [ValidationError](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-validation-error)
  # in the Amazon Bedrock User Guide
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A video block.
  class VideoBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The block's format.
    member format : (AWS::BedrockRuntime::VideoFormat | ::String), "format", converter: AWS::BedrockRuntime::Converters::VideoFormat, required: true

    # **Required.**
    # The block's source.
    member source : AWS::BedrockRuntime::VideoSource::Type, "source", converter: AWS::BedrockRuntime::VideoSource, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockRuntime::VideoFormat, VideoFormat,
    {Mkv, "mkv", ""},
    {Mov, "mov", ""},
    {Mp4, "mp4", ""},
    {Webm, "webm", ""},
    {Flv, "flv", ""},
    {Mpeg, "mpeg", ""},
    {Mpg, "mpg", ""},
    {Wmv, "wmv", ""},
    {ThreeGp, "three_gp", ""},
  )

  # A video source. You can upload a smaller video as a base64-encoded string
  # as long as the encoded file is less than 25MB. You can also transfer
  # videos up to 1GB in size from an S3 bucket.
  module VideoSource
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
        {as_s3_location, Variants::S3Location, AWS::BedrockRuntime::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Video content encoded in base64.
      class Bytes_
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # The location of a video object in an Amazon S3 bucket. To see which
      # models support S3 uploads, see [Supported models and features for
      # Converse](https://docs.aws.amazon.com/bedrock/latest/userguide/conversation-inference-supported-models-features.html).
      class S3Location
        getter value : AWS::BedrockRuntime::S3Location

        def initialize(@value : AWS::BedrockRuntime::S3Location)
        end

        include Readers
        override_variant_reader(as_s3_location, AWS::BedrockRuntime::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockRuntime::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Variants::S3Location | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
      {s3_location, S3Location, AWS::BedrockRuntime::S3Location},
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
                 when "bytes"      then Variants::Bytes_.new(pull)
                 when "s3Location" then Variants::S3Location.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VideoSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VideoSource",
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
              in Variants::Bytes_     then "bytes"
              in Variants::S3Location then "s3Location"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockRuntime::VideoSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockRuntime::VideoSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockRuntime::VideoSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockRuntime::VideoSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockRuntime::VideoSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Provides the URL and domain information for the website that was cited
  # when performing a web search.
  class WebLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The URL that was cited when performing a web search.
    member url : ::String, "url"

    # The domain that was cited when performing a web search.
    member domain : ::String, "domain"

    define_shape_methods
  end
end
