require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BedrockDataAutomation
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a request is denied per access permissions
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Category of Audio Extraction
  class AudioExtractionCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    member types : ::Array((AWS::BedrockDataAutomation::AudioExtractionCategoryType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::AudioExtractionCategoryType)

    member type_configuration : AWS::BedrockDataAutomation::AudioExtractionCategoryTypeConfiguration, "typeConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::AudioExtractionCategoryType, AudioExtractionCategoryType,
    {AudioContentModeration, "AUDIO_CONTENT_MODERATION", ""},
    {Transcript, "TRANSCRIPT", ""},
    {TopicContentModeration, "TOPIC_CONTENT_MODERATION", ""},
  )

  # Configuration for different audio extraction category types
  class AudioExtractionCategoryTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member transcript : AWS::BedrockDataAutomation::TranscriptConfiguration, "transcript"

    define_shape_methods
  end

  # Configuration for Audio output language
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::AudioGenerativeOutputLanguage, AudioGenerativeOutputLanguage,
    {Default, "DEFAULT", ""},
    {En, "EN", ""},
  )

  # Optional configuration for audio language settings
  class AudioLanguageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member input_languages : ::Array((AWS::BedrockDataAutomation::Language | ::String)), "inputLanguages", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::Language)

    member generative_output_language : (AWS::BedrockDataAutomation::AudioGenerativeOutputLanguage | ::String), "generativeOutputLanguage", converter: AWS::BedrockDataAutomation::Converters::AudioGenerativeOutputLanguage

    # Enable multiple language identification in audio
    member identify_multiple_languages : ::Bool, "identifyMultipleLanguages"

    define_shape_methods
  end

  # Override Configuration of Audio
  class AudioOverrideConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member modality_processing : AWS::BedrockDataAutomation::ModalityProcessingConfiguration, "modalityProcessing"

    member language_configuration : AWS::BedrockDataAutomation::AudioLanguageConfiguration, "languageConfiguration"

    member sensitive_data_configuration : AWS::BedrockDataAutomation::SensitiveDataConfiguration, "sensitiveDataConfiguration"

    define_shape_methods
  end

  # Standard Extraction Configuration of Audio
  class AudioStandardExtraction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member category : AWS::BedrockDataAutomation::AudioExtractionCategory, "category", required: true

    define_shape_methods
  end

  # Standard Generative Field Configuration of Audio
  class AudioStandardGenerativeField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    member types : ::Array((AWS::BedrockDataAutomation::AudioStandardGenerativeFieldType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::AudioStandardGenerativeFieldType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::AudioStandardGenerativeFieldType, AudioStandardGenerativeFieldType,
    {AudioSummary, "AUDIO_SUMMARY", ""},
    {Iab, "IAB", ""},
    {TopicSummary, "TOPIC_SUMMARY", ""},
  )

  # Standard Output Configuration of Audio
  class AudioStandardOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member extraction : AWS::BedrockDataAutomation::AudioStandardExtraction, "extraction"

    member generative_field : AWS::BedrockDataAutomation::AudioStandardGenerativeField, "generativeField"

    define_shape_methods
  end

  # Contains the information of a Blueprint.
  class Blueprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member blueprint_arn : ::String, "blueprintArn", required: true

    # **Required.**
    member schema : ::String, "schema", required: true

    # **Required.**
    member type_ : (AWS::BedrockDataAutomation::Type | ::String), "type", converter: AWS::BedrockDataAutomation::Converters::Type, required: true

    # **Required.**
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member blueprint_name : ::String, "blueprintName", required: true

    member blueprint_version : ::String, "blueprintVersion"

    member blueprint_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "blueprintStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    member kms_key_id : ::String, "kmsKeyId"

    member kms_encryption_context : ::Hash(::String, ::String), "kmsEncryptionContext"

    member optimization_samples : ::Array(AWS::BedrockDataAutomation::BlueprintOptimizationSample), "optimizationSamples"

    member optimization_time : ::Time, "optimizationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint_arn="
      @blueprint_arn.inspect(io)
      io << ", schema="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", blueprint_name="
      io << "[REDACTED]"
      io << ", blueprint_version="
      @blueprint_version.inspect(io)
      io << ", blueprint_stage="
      @blueprint_stage.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", kms_encryption_context="
      @kms_encryption_context.inspect(io)
      io << ", optimization_samples="
      @optimization_samples.inspect(io)
      io << ", optimization_time="
      @optimization_time.inspect(io)
      io << ">"
    end
  end

  # Blueprint Filter
  class BlueprintFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member blueprint_arn : ::String, "blueprintArn", required: true

    member blueprint_version : ::String, "blueprintVersion"

    member blueprint_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "blueprintStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    define_shape_methods
  end

  # Blueprint Item
  class BlueprintItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member blueprint_arn : ::String, "blueprintArn", required: true

    member blueprint_version : ::String, "blueprintVersion"

    member blueprint_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "blueprintStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    define_shape_methods
  end

  # List of status supported by optimization jobs
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::BlueprintOptimizationJobStatus, BlueprintOptimizationJobStatus,
    {Created, "Created", ""},
    {InProgress, "InProgress", ""},
    {Success, "Success", ""},
    {ServiceError, "ServiceError", ""},
    {ClientError, "ClientError", ""},
  )

  # Structure for single blueprint entity.
  class BlueprintOptimizationObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Arn of blueprint.
    member blueprint_arn : ::String, "blueprintArn", required: true

    # Stage of blueprint.
    member stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "stage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    define_shape_methods
  end

  # Blueprint Optimization Output configuration.
  class BlueprintOptimizationOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 object.
    member s3_object : AWS::BedrockDataAutomation::S3Object, "s3Object", required: true

    define_shape_methods
  end

  # Blueprint Recommendation Sample
  class BlueprintOptimizationSample
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 Object of the asset
    member asset_s3_object : AWS::BedrockDataAutomation::S3Object, "assetS3Object", required: true

    # **Required.**
    # Ground truth for the Blueprint and Asset combination
    member ground_truth_s3_object : AWS::BedrockDataAutomation::S3Object, "groundTruthS3Object", required: true

    define_shape_methods
  end

  # Stage of the Blueprint
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::BlueprintStage, BlueprintStage,
    {Development, "DEVELOPMENT", ""},
    {Live, "LIVE", ""},
  )

  # Blueprint Stage filter
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::BlueprintStageFilter, BlueprintStageFilter,
    {Development, "DEVELOPMENT", ""},
    {Live, "LIVE", ""},
    {All, "ALL", ""},
  )

  # Summary of a Blueprint
  class BlueprintSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member blueprint_arn : ::String, "blueprintArn", required: true

    # **Required.**
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    member blueprint_version : ::String, "blueprintVersion"

    member blueprint_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "blueprintStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    member blueprint_name : ::String, "blueprintName"

    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint_arn="
      @blueprint_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", blueprint_version="
      @blueprint_version.inspect(io)
      io << ", blueprint_stage="
      @blueprint_stage.inspect(io)
      io << ", blueprint_name="
      io << "[REDACTED]"
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end

  # Channel labeling configuration
  class ChannelLabelingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when there is a conflict performing an
  # operation
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # CopyBlueprintStage Request
  class CopyBlueprintStageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Blueprint to be copied
    member blueprint_arn : ::String, "blueprintArn", ignore_serialize: true, required: true, http: {location: :label, wire: "blueprintArn"}

    # **Required.**
    # Source stage to copy from
    member source_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "sourceStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage, required: true

    # **Required.**
    # Target stage to copy to
    member target_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "targetStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage, required: true

    # Client token for idempotency
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # CopyBlueprintStage Response
  class CopyBlueprintStageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Create Blueprint Request
  class CreateBlueprintRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member blueprint_name : ::String, "blueprintName", required: true

    # **Required.**
    member type_ : (AWS::BedrockDataAutomation::Type | ::String), "type", converter: AWS::BedrockDataAutomation::Converters::Type, required: true

    member blueprint_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "blueprintStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    # **Required.**
    member schema : ::String, "schema", required: true

    member client_token : ::String, "clientToken"

    member encryption_configuration : AWS::BedrockDataAutomation::EncryptionConfiguration, "encryptionConfiguration"

    member tags : ::Array(AWS::BedrockDataAutomation::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint_name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", blueprint_stage="
      @blueprint_stage.inspect(io)
      io << ", schema="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Create Blueprint Response
  class CreateBlueprintResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member blueprint : AWS::BedrockDataAutomation::Blueprint, "blueprint", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Create Blueprint Version Request
  class CreateBlueprintVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a Blueprint is created
    member blueprint_arn : ::String, "blueprintArn", ignore_serialize: true, required: true, http: {location: :label, wire: "blueprintArn"}

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Create Blueprint Version Response
  class CreateBlueprintVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member blueprint : AWS::BedrockDataAutomation::Blueprint, "blueprint", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Create DataAutomationLibrary Request
  class CreateDataAutomationLibraryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member library_name : ::String, "libraryName", required: true

    member library_description : ::String, "libraryDescription"

    member client_token : ::String, "clientToken"

    member encryption_configuration : AWS::BedrockDataAutomation::EncryptionConfiguration, "encryptionConfiguration"

    member tags : ::Array(AWS::BedrockDataAutomation::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " library_name="
      io << "[REDACTED]"
      io << ", library_description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Create DataAutomationLibrary Response
  class CreateDataAutomationLibraryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member library_arn : ::String, "libraryArn"

    member status : (AWS::BedrockDataAutomation::DataAutomationLibraryStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationLibraryStatus

    define_shape_methods
  end

  # Create DataAutomationProject Request
  class CreateDataAutomationProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member project_name : ::String, "projectName", required: true

    member project_description : ::String, "projectDescription"

    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    member project_type : (AWS::BedrockDataAutomation::DataAutomationProjectType | ::String), "projectType", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectType

    # **Required.**
    member standard_output_configuration : AWS::BedrockDataAutomation::StandardOutputConfiguration, "standardOutputConfiguration", required: true

    member custom_output_configuration : AWS::BedrockDataAutomation::CustomOutputConfiguration, "customOutputConfiguration"

    member override_configuration : AWS::BedrockDataAutomation::OverrideConfiguration, "overrideConfiguration"

    member data_automation_library_configuration : AWS::BedrockDataAutomation::DataAutomationLibraryConfiguration, "dataAutomationLibraryConfiguration"

    member client_token : ::String, "clientToken"

    member encryption_configuration : AWS::BedrockDataAutomation::EncryptionConfiguration, "encryptionConfiguration"

    member tags : ::Array(AWS::BedrockDataAutomation::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_name="
      io << "[REDACTED]"
      io << ", project_description="
      io << "[REDACTED]"
      io << ", project_stage="
      @project_stage.inspect(io)
      io << ", project_type="
      @project_type.inspect(io)
      io << ", standard_output_configuration="
      @standard_output_configuration.inspect(io)
      io << ", custom_output_configuration="
      @custom_output_configuration.inspect(io)
      io << ", override_configuration="
      @override_configuration.inspect(io)
      io << ", data_automation_library_configuration="
      @data_automation_library_configuration.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Create DataAutomationProject Response
  class CreateDataAutomationProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member project_arn : ::String, "projectArn", required: true

    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    member status : (AWS::BedrockDataAutomation::DataAutomationProjectStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStatus

    define_shape_methods
  end

  # Custom output configuration
  class CustomOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member blueprints : ::Array(AWS::BedrockDataAutomation::BlueprintItem), "blueprints"

    member document : AWS::BedrockDataAutomation::DocumentCustomOutputConfiguration, "document"

    define_shape_methods
  end

  # Contains the information of a DataAutomationLibrary.
  class DataAutomationLibrary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member library_arn : ::String, "libraryArn", required: true

    # **Required.**
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member library_name : ::String, "libraryName", required: true

    # **Required.**
    member status : (AWS::BedrockDataAutomation::DataAutomationLibraryStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationLibraryStatus, required: true

    member library_description : ::String, "libraryDescription"

    member entity_types : ::Array(AWS::BedrockDataAutomation::EntityTypeInfo), "entityTypes"

    member kms_key_id : ::String, "kmsKeyId"

    member kms_encryption_context : ::Hash(::String, ::String), "kmsEncryptionContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " library_arn="
      @library_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", library_name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", library_description="
      io << "[REDACTED]"
      io << ", entity_types="
      @entity_types.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", kms_encryption_context="
      @kms_encryption_context.inspect(io)
      io << ">"
    end
  end

  # DataAutomation Library configuration
  class DataAutomationLibraryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member libraries : ::Array(AWS::BedrockDataAutomation::DataAutomationLibraryItem), "libraries"

    define_shape_methods
  end

  # Summarized information about an entity
  module DataAutomationLibraryEntitySummary
    module Readers
      define_variant_readers(
        {as_vocabulary, Variants::Vocabulary, AWS::BedrockDataAutomation::VocabularyEntitySummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Vocabulary
        getter value : AWS::BedrockDataAutomation::VocabularyEntitySummary

        def initialize(@value : AWS::BedrockDataAutomation::VocabularyEntitySummary)
        end

        include Readers
        override_variant_reader(as_vocabulary, AWS::BedrockDataAutomation::VocabularyEntitySummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockDataAutomation::VocabularyEntitySummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vocabulary | Unknown

    define_variant_factories(
      {vocabulary, Vocabulary, AWS::BedrockDataAutomation::VocabularyEntitySummary},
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
                 when "vocabulary" then Variants::Vocabulary.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataAutomationLibraryEntitySummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataAutomationLibraryEntitySummary",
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
              in Variants::Vocabulary then "vocabulary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockDataAutomation::DataAutomationLibraryEntitySummary::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockDataAutomation::DataAutomationLibraryEntitySummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockDataAutomation::DataAutomationLibraryEntitySummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockDataAutomation::DataAutomationLibraryEntitySummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockDataAutomation::DataAutomationLibraryEntitySummary.to_json(__v, json) } }
        end
      end
    end
  end

  # Data Automation Library Filter
  class DataAutomationLibraryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member library_arn : ::String, "libraryArn", required: true

    define_shape_methods
  end

  # Contains the information of a DataAutomationLibraryIngestionJob
  class DataAutomationLibraryIngestionJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the DataAutomationLibraryIngestionJob
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # Timestamp when the DataAutomationLibraryIngestionJob was created
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The entity type associated with DataAutomationLibraryIngestionJob
    member entity_type : (AWS::BedrockDataAutomation::EntityType | ::String), "entityType", converter: AWS::BedrockDataAutomation::Converters::EntityType, required: true

    # **Required.**
    # The operation associated with DataAutomationLibraryIngestionJob
    member operation_type : (AWS::BedrockDataAutomation::LibraryIngestionJobOperationType | ::String), "operationType", converter: AWS::BedrockDataAutomation::Converters::LibraryIngestionJobOperationType, required: true

    # **Required.**
    # The status of the DataAutomationLibraryIngestionJob
    member job_status : (AWS::BedrockDataAutomation::LibraryIngestionJobStatus | ::String), "jobStatus", converter: AWS::BedrockDataAutomation::Converters::LibraryIngestionJobStatus, required: true

    # **Required.**
    # Output configuration of DataAutomationLibraryIngestionJob
    member output_configuration : AWS::BedrockDataAutomation::OutputConfiguration, "outputConfiguration", required: true

    # Timestamp when the DataAutomationLibraryIngestionJob was completed
    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    # Error message
    member error_message : ::String, "errorMessage"

    # Error type
    member error_type : ::String, "errorType"

    define_shape_methods
  end

  # Summary of a DataAutomationLibraryIngestionJob
  class DataAutomationLibraryIngestionJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    member job_status : (AWS::BedrockDataAutomation::LibraryIngestionJobStatus | ::String), "jobStatus", converter: AWS::BedrockDataAutomation::Converters::LibraryIngestionJobStatus, required: true

    # **Required.**
    member entity_type : (AWS::BedrockDataAutomation::EntityType | ::String), "entityType", converter: AWS::BedrockDataAutomation::Converters::EntityType, required: true

    # **Required.**
    member operation_type : (AWS::BedrockDataAutomation::LibraryIngestionJobOperationType | ::String), "operationType", converter: AWS::BedrockDataAutomation::Converters::LibraryIngestionJobOperationType, required: true

    # **Required.**
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    member completion_time : ::Time, "completionTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # DataAutomationLibrary Item
  class DataAutomationLibraryItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member library_arn : ::String, "libraryArn", required: true

    define_shape_methods
  end

  # Status of DataAutomationLibrary
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DataAutomationLibraryStatus, DataAutomationLibraryStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary of a DataAutomationLibrary
  class DataAutomationLibrarySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member library_arn : ::String, "libraryArn", required: true

    # **Required.**
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    member library_name : ::String, "libraryName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " library_arn="
      @library_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", library_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the information of a DataAutomationProject.
  class DataAutomationProject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member project_arn : ::String, "projectArn", required: true

    # **Required.**
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member project_name : ::String, "projectName", required: true

    # **Required.**
    member status : (AWS::BedrockDataAutomation::DataAutomationProjectStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStatus, required: true

    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    member project_type : (AWS::BedrockDataAutomation::DataAutomationProjectType | ::String), "projectType", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectType

    member project_description : ::String, "projectDescription"

    member standard_output_configuration : AWS::BedrockDataAutomation::StandardOutputConfiguration, "standardOutputConfiguration"

    member custom_output_configuration : AWS::BedrockDataAutomation::CustomOutputConfiguration, "customOutputConfiguration"

    member override_configuration : AWS::BedrockDataAutomation::OverrideConfiguration, "overrideConfiguration"

    member data_automation_library_configuration : AWS::BedrockDataAutomation::DataAutomationLibraryConfiguration, "dataAutomationLibraryConfiguration"

    member kms_key_id : ::String, "kmsKeyId"

    member kms_encryption_context : ::Hash(::String, ::String), "kmsEncryptionContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_arn="
      @project_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", project_name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", project_stage="
      @project_stage.inspect(io)
      io << ", project_type="
      @project_type.inspect(io)
      io << ", project_description="
      io << "[REDACTED]"
      io << ", standard_output_configuration="
      @standard_output_configuration.inspect(io)
      io << ", custom_output_configuration="
      @custom_output_configuration.inspect(io)
      io << ", override_configuration="
      @override_configuration.inspect(io)
      io << ", data_automation_library_configuration="
      @data_automation_library_configuration.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", kms_encryption_context="
      @kms_encryption_context.inspect(io)
      io << ">"
    end
  end

  # Data Automation Project Filter
  class DataAutomationProjectFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member project_arn : ::String, "projectArn", required: true

    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    define_shape_methods
  end

  # Stage of the Project
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DataAutomationProjectStage, DataAutomationProjectStage,
    {Development, "DEVELOPMENT", ""},
    {Live, "LIVE", ""},
  )

  # Project Stage filter
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DataAutomationProjectStageFilter, DataAutomationProjectStageFilter,
    {Development, "DEVELOPMENT", ""},
    {Live, "LIVE", ""},
    {All, "ALL", ""},
  )

  # Status of Data Automation Project
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DataAutomationProjectStatus, DataAutomationProjectStatus,
    {Completed, "COMPLETED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # Summary of a DataAutomationProject
  class DataAutomationProjectSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member project_arn : ::String, "projectArn", required: true

    # **Required.**
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    member project_type : (AWS::BedrockDataAutomation::DataAutomationProjectType | ::String), "projectType", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectType

    member project_name : ::String, "projectName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_arn="
      @project_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", project_stage="
      @project_stage.inspect(io)
      io << ", project_type="
      @project_type.inspect(io)
      io << ", project_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Type of the DataAutomationProject
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DataAutomationProjectType, DataAutomationProjectType,
    {Async, "ASYNC", ""},
    {Sync, "SYNC", ""},
  )

  # Delete Blueprint Request
  class DeleteBlueprintRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a Blueprint is created
    member blueprint_arn : ::String, "blueprintArn", ignore_serialize: true, required: true, http: {location: :label, wire: "blueprintArn"}

    # Optional field to delete a specific Blueprint version
    member blueprint_version : ::String, "blueprintVersion", ignore_serialize: true, http: {location: :query, wire: "blueprintVersion"}

    define_shape_methods
  end

  # Delete Blueprint Response
  class DeleteBlueprintResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Delete DataAutomationLibrary Request
  class DeleteDataAutomationLibraryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    define_shape_methods
  end

  # Delete DataAutomationLibrary Response
  class DeleteDataAutomationLibraryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member library_arn : ::String, "libraryArn"

    member status : (AWS::BedrockDataAutomation::DataAutomationLibraryStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationLibraryStatus

    define_shape_methods
  end

  # Delete DataAutomationProject Request
  class DeleteDataAutomationProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationProject is
    # created
    member project_arn : ::String, "projectArn", ignore_serialize: true, required: true, http: {location: :label, wire: "projectArn"}

    define_shape_methods
  end

  # Delete DataAutomationProject Response
  class DeleteDataAutomationProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member project_arn : ::String, "projectArn", required: true

    member status : (AWS::BedrockDataAutomation::DataAutomationProjectStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStatus

    define_shape_methods
  end

  # Input for entities needed to be deleted
  class DeleteEntitiesInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member entity_ids : ::Array(::String), "entityIds", required: true

    define_shape_methods
  end

  # Desired Modality types
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DesiredModality, DesiredModality,
    {Image, "IMAGE", ""},
    {Document, "DOCUMENT", ""},
    {Audio, "AUDIO", ""},
    {Video, "VIDEO", ""},
  )

  # Bounding Box Configuration of Document Extraction
  class DocumentBoundingBox
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    define_shape_methods
  end

  # Custom Configuration of Document
  class DocumentCustomOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member fallback_blueprints : ::Array(AWS::BedrockDataAutomation::BlueprintItem), "fallbackBlueprints"

    define_shape_methods
  end

  # Granularity of Document Extraction
  class DocumentExtractionGranularity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member types : ::Array((AWS::BedrockDataAutomation::DocumentExtractionGranularityType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::DocumentExtractionGranularityType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DocumentExtractionGranularityType, DocumentExtractionGranularityType,
    {Document, "DOCUMENT", ""},
    {Page, "PAGE", ""},
    {Element, "ELEMENT", ""},
    {Word, "WORD", ""},
    {Line, "LINE", ""},
  )

  # Additional File Format of Document Output
  class DocumentOutputAdditionalFileFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    define_shape_methods
  end

  # Output Format of Document
  class DocumentOutputFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member text_format : AWS::BedrockDataAutomation::DocumentOutputTextFormat, "textFormat", required: true

    # **Required.**
    member additional_file_format : AWS::BedrockDataAutomation::DocumentOutputAdditionalFileFormat, "additionalFileFormat", required: true

    define_shape_methods
  end

  # Text Format of Document Output
  class DocumentOutputTextFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member types : ::Array((AWS::BedrockDataAutomation::DocumentOutputTextFormatType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::DocumentOutputTextFormatType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::DocumentOutputTextFormatType, DocumentOutputTextFormatType,
    {PlainText, "PLAIN_TEXT", ""},
    {Markdown, "MARKDOWN", ""},
    {Html, "HTML", ""},
    {Csv, "CSV", ""},
  )

  # Override Configuration of Document
  class DocumentOverrideConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member splitter : AWS::BedrockDataAutomation::SplitterConfiguration, "splitter"

    member modality_processing : AWS::BedrockDataAutomation::ModalityProcessingConfiguration, "modalityProcessing"

    member sensitive_data_configuration : AWS::BedrockDataAutomation::SensitiveDataConfiguration, "sensitiveDataConfiguration"

    define_shape_methods
  end

  # Standard Extraction Configuration of Document
  class DocumentStandardExtraction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member granularity : AWS::BedrockDataAutomation::DocumentExtractionGranularity, "granularity", required: true

    # **Required.**
    member bounding_box : AWS::BedrockDataAutomation::DocumentBoundingBox, "boundingBox", required: true

    define_shape_methods
  end

  # Standard Generative Field Configuration of Document
  class DocumentStandardGenerativeField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    define_shape_methods
  end

  # Standard Output Configuration of Document
  class DocumentStandardOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member extraction : AWS::BedrockDataAutomation::DocumentStandardExtraction, "extraction"

    member generative_field : AWS::BedrockDataAutomation::DocumentStandardGenerativeField, "generativeField"

    member output_format : AWS::BedrockDataAutomation::DocumentOutputFormat, "outputFormat"

    define_shape_methods
  end

  # KMS Encryption Configuration
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member kms_key_id : ::String, "kmsKeyId", required: true

    member kms_encryption_context : ::Hash(::String, ::String), "kmsEncryptionContext"

    define_shape_methods
  end

  # Detailed information about an entity
  module EntityDetails
    module Readers
      define_variant_readers(
        {as_vocabulary, Variants::Vocabulary, AWS::BedrockDataAutomation::VocabularyEntity},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Vocabulary
        getter value : AWS::BedrockDataAutomation::VocabularyEntity

        def initialize(@value : AWS::BedrockDataAutomation::VocabularyEntity)
        end

        include Readers
        override_variant_reader(as_vocabulary, AWS::BedrockDataAutomation::VocabularyEntity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockDataAutomation::VocabularyEntity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vocabulary | Unknown

    define_variant_factories(
      {vocabulary, Vocabulary, AWS::BedrockDataAutomation::VocabularyEntity},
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
                 when "vocabulary" then Variants::Vocabulary.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EntityDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EntityDetails",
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
              in Variants::Vocabulary then "vocabulary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockDataAutomation::EntityDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockDataAutomation::EntityDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockDataAutomation::EntityDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockDataAutomation::EntityDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockDataAutomation::EntityDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Entity types supported in DataAutomationLibraries
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::EntityType, EntityType,
    {Vocabulary, "VOCABULARY", ""},
  )

  # Information about an entity type in the DataAutomationLibrary
  class EntityTypeInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member entity_type : (AWS::BedrockDataAutomation::EntityType | ::String), "entityType", converter: AWS::BedrockDataAutomation::Converters::EntityType, required: true

    member entity_metadata : ::String, "entityMetadata"

    define_shape_methods
  end

  # Event bridge configuration.
  class EventBridgeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Event bridge flag.
    member event_bridge_enabled : ::Bool, "eventBridgeEnabled", required: true

    define_shape_methods
  end

  # Structure for request of GetBlueprintOptimizationStatus API.
  class GetBlueprintOptimizationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Invocation arn.
    member invocation_arn : ::String, "invocationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "invocationArn"}

    define_shape_methods
  end

  # Response of GetBlueprintOptimizationStatus API.
  class GetBlueprintOptimizationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Job Status.
    member status : (AWS::BedrockDataAutomation::BlueprintOptimizationJobStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::BlueprintOptimizationJobStatus

    # Error Type.
    member error_type : ::String, "errorType"

    # Error Message.
    member error_message : ::String, "errorMessage"

    # Output configuration.
    member output_configuration : AWS::BedrockDataAutomation::BlueprintOptimizationOutputConfiguration, "outputConfiguration"

    define_shape_methods
  end

  # Get Blueprint Request
  class GetBlueprintRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a Blueprint is created
    member blueprint_arn : ::String, "blueprintArn", ignore_serialize: true, required: true, http: {location: :label, wire: "blueprintArn"}

    # Optional field to get a specific Blueprint version
    member blueprint_version : ::String, "blueprintVersion"

    # Optional field to get a specific Blueprint stage
    member blueprint_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "blueprintStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    define_shape_methods
  end

  # Get Blueprint Response
  class GetBlueprintResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member blueprint : AWS::BedrockDataAutomation::Blueprint, "blueprint", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Get DataAutomationLibraryEntity Request
  class GetDataAutomationLibraryEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    # **Required.**
    # The entity type for which the entity is requested
    member entity_type : (AWS::BedrockDataAutomation::EntityType | ::String), "entityType", converter: AWS::BedrockDataAutomation::Converters::EntityType, ignore_serialize: true, required: true, http: {location: :label, wire: "entityType"}

    # **Required.**
    # Unique identifier for the entity
    member entity_id : ::String, "entityId", ignore_serialize: true, required: true, http: {location: :label, wire: "entityId"}

    define_shape_methods
  end

  # Get DataAutomationLibraryEntity Response
  class GetDataAutomationLibraryEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed information about the entity
    member entity : AWS::BedrockDataAutomation::EntityDetails::Type, "entity", converter: AWS::BedrockDataAutomation::EntityDetails

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Get DataAutomationLibraryIngestionJob Request
  class GetDataAutomationLibraryIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    # **Required.**
    # ARN of the DataAutomationLibraryIngestionJob
    member job_arn : ::String, "jobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "jobArn"}

    define_shape_methods
  end

  # Get DataAutomationLibraryIngestionJob Response
  class GetDataAutomationLibraryIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the information of a library ingestion job
    member job : AWS::BedrockDataAutomation::DataAutomationLibraryIngestionJob, "job"

    define_shape_methods
  end

  # Get DataAutomationLibrary Request
  class GetDataAutomationLibraryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    define_shape_methods
  end

  # Get DataAutomationLibrary Response
  class GetDataAutomationLibraryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member library : AWS::BedrockDataAutomation::DataAutomationLibrary, "library"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " library="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Get DataAutomationProject Request
  class GetDataAutomationProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationProject is
    # created
    member project_arn : ::String, "projectArn", ignore_serialize: true, required: true, http: {location: :label, wire: "projectArn"}

    # Optional field to delete a specific DataAutomationProject stage
    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    define_shape_methods
  end

  # Get DataAutomationProject Response
  class GetDataAutomationProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member project : AWS::BedrockDataAutomation::DataAutomationProject, "project", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Bounding Box Configuration of Image Extraction
  class ImageBoundingBox
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    define_shape_methods
  end

  # Category of Image Extraction
  class ImageExtractionCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    member types : ::Array((AWS::BedrockDataAutomation::ImageExtractionCategoryType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::ImageExtractionCategoryType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::ImageExtractionCategoryType, ImageExtractionCategoryType,
    {ContentModeration, "CONTENT_MODERATION", ""},
    {TextDetection, "TEXT_DETECTION", ""},
    {Logos, "LOGOS", ""},
  )

  # Override Configuration of Image
  class ImageOverrideConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member modality_processing : AWS::BedrockDataAutomation::ModalityProcessingConfiguration, "modalityProcessing"

    member sensitive_data_configuration : AWS::BedrockDataAutomation::SensitiveDataConfiguration, "sensitiveDataConfiguration"

    define_shape_methods
  end

  # Standard Extraction Configuration of Image
  class ImageStandardExtraction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member category : AWS::BedrockDataAutomation::ImageExtractionCategory, "category", required: true

    # **Required.**
    member bounding_box : AWS::BedrockDataAutomation::ImageBoundingBox, "boundingBox", required: true

    define_shape_methods
  end

  # Standard Generative Field Configuration of Image
  class ImageStandardGenerativeField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    member types : ::Array((AWS::BedrockDataAutomation::ImageStandardGenerativeFieldType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::ImageStandardGenerativeFieldType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::ImageStandardGenerativeFieldType, ImageStandardGenerativeFieldType,
    {ImageSummary, "IMAGE_SUMMARY", ""},
    {Iab, "IAB", ""},
  )

  # Standard Output Configuration of Image
  class ImageStandardOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member extraction : AWS::BedrockDataAutomation::ImageStandardExtraction, "extraction"

    member generative_field : AWS::BedrockDataAutomation::ImageStandardGenerativeField, "generativeField"

    define_shape_methods
  end

  # Input payload structure definition
  module InlinePayload
    module Readers
      define_variant_readers(
        {as_upsert_entities_info, Variants::UpsertEntitiesInfo, ::Array(AWS::BedrockDataAutomation::UpsertEntityInfo::Type)},
        {as_delete_entities_info, Variants::DeleteEntitiesInfo, AWS::BedrockDataAutomation::DeleteEntitiesInfo},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class UpsertEntitiesInfo
        getter value : ::Array(AWS::BedrockDataAutomation::UpsertEntityInfo::Type)

        def initialize(@value : ::Array(AWS::BedrockDataAutomation::UpsertEntityInfo::Type))
        end

        include Readers
        override_variant_reader(as_upsert_entities_info, ::Array(AWS::BedrockDataAutomation::UpsertEntityInfo::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockDataAutomation::UpsertEntityInfo::Type
          pull.read_array { arr << AWS::BedrockDataAutomation::UpsertEntityInfo.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockDataAutomation::UpsertEntityInfo::JSONArrayConverter.to_json(value, json)
        end
      end

      class DeleteEntitiesInfo
        getter value : AWS::BedrockDataAutomation::DeleteEntitiesInfo

        def initialize(@value : AWS::BedrockDataAutomation::DeleteEntitiesInfo)
        end

        include Readers
        override_variant_reader(as_delete_entities_info, AWS::BedrockDataAutomation::DeleteEntitiesInfo)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockDataAutomation::DeleteEntitiesInfo.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UpsertEntitiesInfo | Variants::DeleteEntitiesInfo | Unknown

    define_variant_factories(
      {upsert_entities_info, UpsertEntitiesInfo, ::Array(AWS::BedrockDataAutomation::UpsertEntityInfo::Type)},
      {delete_entities_info, DeleteEntitiesInfo, AWS::BedrockDataAutomation::DeleteEntitiesInfo},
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
                 when "upsertEntitiesInfo" then Variants::UpsertEntitiesInfo.new(pull)
                 when "deleteEntitiesInfo" then Variants::DeleteEntitiesInfo.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InlinePayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InlinePayload",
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
              in Variants::UpsertEntitiesInfo then "upsertEntitiesInfo"
              in Variants::DeleteEntitiesInfo then "deleteEntitiesInfo"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockDataAutomation::InlinePayload::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockDataAutomation::InlinePayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockDataAutomation::InlinePayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockDataAutomation::InlinePayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockDataAutomation::InlinePayload.to_json(__v, json) } }
        end
      end
    end
  end

  # Input configuration for DataAutomationLibraryIngestionJob
  class InputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # S3 object
    member s3_object : AWS::BedrockDataAutomation::S3Object, "s3Object"

    # Input Payload
    member inline_payload : AWS::BedrockDataAutomation::InlinePayload::Type, "inlinePayload", converter: AWS::BedrockDataAutomation::InlinePayload

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_object="
      @s3_object.inspect(io)
      io << ", inline_payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown if there was an unexpected error during
  # processing of request
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Invoke Blueprint Optimization Async Request
  class InvokeBlueprintOptimizationAsyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Blueprint to be optimized
    member blueprint : AWS::BedrockDataAutomation::BlueprintOptimizationObject, "blueprint", required: true

    # **Required.**
    # List of Blueprint Optimization Samples
    member samples : ::Array(AWS::BedrockDataAutomation::BlueprintOptimizationSample), "samples", required: true

    # **Required.**
    # Output configuration where the results should be placed
    member output_configuration : AWS::BedrockDataAutomation::BlueprintOptimizationOutputConfiguration, "outputConfiguration", required: true

    # **Required.**
    # Data automation profile ARN
    member data_automation_profile_arn : ::String, "dataAutomationProfileArn", required: true

    # Encryption configuration.
    member encryption_configuration : AWS::BedrockDataAutomation::EncryptionConfiguration, "encryptionConfiguration"

    # List of tags.
    member tags : ::Array(AWS::BedrockDataAutomation::Tag), "tags"

    define_shape_methods
  end

  # Invoke Blueprint Optimization Async Response
  class InvokeBlueprintOptimizationAsyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the blueprint optimization job
    member invocation_arn : ::String, "invocationArn", required: true

    define_shape_methods
  end

  # Invoke DataAutomationLibraryIngestionJob Request
  class InvokeDataAutomationLibraryIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    # Idempotency token
    member client_token : ::String, "clientToken"

    # **Required.**
    # Input configuration of DataAutomationLibraryIngestionJob request
    member input_configuration : AWS::BedrockDataAutomation::InputConfiguration, "inputConfiguration", required: true

    # **Required.**
    # The entity type for which DataAutomationLibraryIngestionJob is being
    # run
    member entity_type : (AWS::BedrockDataAutomation::EntityType | ::String), "entityType", converter: AWS::BedrockDataAutomation::Converters::EntityType, required: true

    # **Required.**
    # The operation to be performed by DataAutomationLibraryIngestionJob
    member operation_type : (AWS::BedrockDataAutomation::LibraryIngestionJobOperationType | ::String), "operationType", converter: AWS::BedrockDataAutomation::Converters::LibraryIngestionJobOperationType, required: true

    # **Required.**
    # Output configuration of DataAutomationLibraryIngestionJob
    member output_configuration : AWS::BedrockDataAutomation::OutputConfiguration, "outputConfiguration", required: true

    # Notification configuration.
    member notification_configuration : AWS::BedrockDataAutomation::NotificationConfiguration, "notificationConfiguration"

    # List of tags
    member tags : ::Array(AWS::BedrockDataAutomation::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " library_arn="
      @library_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", input_configuration="
      io << "[REDACTED]"
      io << ", entity_type="
      @entity_type.inspect(io)
      io << ", operation_type="
      @operation_type.inspect(io)
      io << ", output_configuration="
      @output_configuration.inspect(io)
      io << ", notification_configuration="
      @notification_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Invoke DataAutomationLibraryIngestionJob Response
  class InvokeDataAutomationLibraryIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the DataAutomationLibraryIngestionJob
    member job_arn : ::String, "jobArn"

    define_shape_methods
  end

  # Supported input languages
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::Language, Language,
    {En, "EN", ""},
    {De, "DE", ""},
    {Es, "ES", ""},
    {Fr, "FR", ""},
    {It, "IT", ""},
    {Pt, "PT", ""},
    {Ja, "JA", ""},
    {Ko, "KO", ""},
    {Cn, "CN", ""},
    {Tw, "TW", ""},
    {Hk, "HK", ""},
  )

  # DataAutomationLibraryIngestionJob operation type
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::LibraryIngestionJobOperationType, LibraryIngestionJobOperationType,
    {Upsert, "UPSERT", ""},
    {Delete, "DELETE", ""},
  )

  # Status of DataAutomationLibraryIngestionJob
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::LibraryIngestionJobStatus, LibraryIngestionJobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Failed, "FAILED", ""},
  )

  # List Blueprint Request
  class ListBlueprintsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member blueprint_arn : ::String, "blueprintArn"

    member resource_owner : (AWS::BedrockDataAutomation::ResourceOwner | ::String), "resourceOwner", converter: AWS::BedrockDataAutomation::Converters::ResourceOwner

    member blueprint_stage_filter : (AWS::BedrockDataAutomation::BlueprintStageFilter | ::String), "blueprintStageFilter", converter: AWS::BedrockDataAutomation::Converters::BlueprintStageFilter

    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    member project_filter : AWS::BedrockDataAutomation::DataAutomationProjectFilter, "projectFilter"

    define_shape_methods
  end

  # List Blueprint Response
  class ListBlueprintsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member blueprints : ::Array(AWS::BedrockDataAutomation::BlueprintSummary), "blueprints", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprints="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # List DataAutomationLibraries Request
  class ListDataAutomationLibrariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    member project_filter : AWS::BedrockDataAutomation::DataAutomationProjectFilter, "projectFilter"

    define_shape_methods
  end

  # List DataAutomationLibraries Response
  class ListDataAutomationLibrariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member libraries : ::Array(AWS::BedrockDataAutomation::DataAutomationLibrarySummary), "libraries"

    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " libraries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # List DataAutomationLibraryEntities Request
  class ListDataAutomationLibraryEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    # **Required.**
    # The entity type for which the entity list is requested
    member entity_type : (AWS::BedrockDataAutomation::EntityType | ::String), "entityType", converter: AWS::BedrockDataAutomation::Converters::EntityType, ignore_serialize: true, required: true, http: {location: :label, wire: "entityType"}

    member max_results : ::Int32, "maxResults"

    # Pagination token for retrieving the next set of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List DataAutomationLibraryEntities Response
  class ListDataAutomationLibraryEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of entities
    member entities : ::Array(AWS::BedrockDataAutomation::DataAutomationLibraryEntitySummary::Type), "entities", converter: AWS::BedrockDataAutomation::DataAutomationLibraryEntitySummary::JSONArrayConverter

    # Pagination token for retrieving the next set of results
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entities="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # List DataAutomationLibraryIngestionJobs Request
  class ListDataAutomationLibraryIngestionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    member max_results : ::Int32, "maxResults"

    # Pagination token for retrieving the next set of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List DataAutomationLibraryIngestionJobs Response
  class ListDataAutomationLibraryIngestionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of data automation library ingestion jobs
    member jobs : ::Array(AWS::BedrockDataAutomation::DataAutomationLibraryIngestionJobSummary), "jobs"

    # Pagination token for retrieving the next set of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # List DataAutomationProject Request
  class ListDataAutomationProjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "maxResults"

    member next_token : ::String, "nextToken"

    member project_stage_filter : (AWS::BedrockDataAutomation::DataAutomationProjectStageFilter | ::String), "projectStageFilter", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStageFilter

    member blueprint_filter : AWS::BedrockDataAutomation::BlueprintFilter, "blueprintFilter"

    member resource_owner : (AWS::BedrockDataAutomation::ResourceOwner | ::String), "resourceOwner", converter: AWS::BedrockDataAutomation::Converters::ResourceOwner

    member library_filter : AWS::BedrockDataAutomation::DataAutomationLibraryFilter, "libraryFilter"

    define_shape_methods
  end

  # List DataAutomationProject Response
  class ListDataAutomationProjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member projects : ::Array(AWS::BedrockDataAutomation::DataAutomationProjectSummary), "projects", required: true

    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " projects="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "resourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Array(AWS::BedrockDataAutomation::Tag), "tags"

    define_shape_methods
  end

  # Configuration to enable/disable processing of modality
  class ModalityProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State

    define_shape_methods
  end

  # Configuration for routing file type to desired modality
  class ModalityRoutingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member jpeg : (AWS::BedrockDataAutomation::DesiredModality | ::String), "jpeg", converter: AWS::BedrockDataAutomation::Converters::DesiredModality

    member png : (AWS::BedrockDataAutomation::DesiredModality | ::String), "png", converter: AWS::BedrockDataAutomation::Converters::DesiredModality

    member mp4 : (AWS::BedrockDataAutomation::DesiredModality | ::String), "mp4", converter: AWS::BedrockDataAutomation::Converters::DesiredModality

    member mov : (AWS::BedrockDataAutomation::DesiredModality | ::String), "mov", converter: AWS::BedrockDataAutomation::Converters::DesiredModality

    define_shape_methods
  end

  # Notification configuration.
  class NotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Event bridge configuration.
    member event_bridge_configuration : AWS::BedrockDataAutomation::EventBridgeConfiguration, "eventBridgeConfiguration", required: true

    define_shape_methods
  end

  # Output configuration for DataAutomationLibraryIngestionJob
  class OutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 Uri
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # Override configuration
  class OverrideConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member document : AWS::BedrockDataAutomation::DocumentOverrideConfiguration, "document"

    member image : AWS::BedrockDataAutomation::ImageOverrideConfiguration, "image"

    member video : AWS::BedrockDataAutomation::VideoOverrideConfiguration, "video"

    member audio : AWS::BedrockDataAutomation::AudioOverrideConfiguration, "audio"

    member modality_routing : AWS::BedrockDataAutomation::ModalityRoutingConfiguration, "modalityRouting"

    define_shape_methods
  end

  # Configuration for PII entities detection and redaction
  class PIIEntitiesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Types of PII entities to detect
    member pii_entity_types : ::Array((AWS::BedrockDataAutomation::PIIEntityType | ::String)), "piiEntityTypes", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::PIIEntityType)

    # Mode for redacting detected PII
    member redaction_mask_mode : (AWS::BedrockDataAutomation::PIIRedactionMaskMode | ::String), "redactionMaskMode", converter: AWS::BedrockDataAutomation::Converters::PIIRedactionMaskMode

    define_shape_methods
  end

  # Types of PII entities that can be detected, we will support every types
  # that Guardrails can support
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::PIIEntityType, PIIEntityType,
    {All, "ALL", "All supported PII entity types"},
    {Address, "ADDRESS", "A physical address, such as '100 Main Street, Anytown, USA' or 'Suite #12,\nBuilding 123'"},
    {Age, "AGE", "An individual's age, including the quantity and unit of time"},
    {Name, "NAME", "An individual's name. Does not include titles such as Dr., Mr., Mrs., or\nMiss"},
    {Email, "EMAIL", "An email address, such as marymajor@email.com"},
    {Phone, "PHONE", "A phone number. Also includes fax and pager numbers"},
    {Username, "USERNAME", "A user name that identifies an account, such as a login name, screen name,\nnick name, or handle"},
    {Password, "PASSWORD", "An alphanumeric string that is used as a password"},
    {DriverId, "DRIVER_ID", "The number assigned to a driver's license"},
    {LicensePlate, "LICENSE_PLATE", "A license plate for a vehicle issued by the state or country where the\nvehicle is registered"},
    {VehicleIdentificationNumber, "VEHICLE_IDENTIFICATION_NUMBER", "A Vehicle Identification Number (VIN) that uniquely identifies a vehicle"},
    {CreditDebitCardCvv, "CREDIT_DEBIT_CARD_CVV", "A three-digit card verification code (CVV) for VISA, MasterCard, and\nDiscover cards, or four-digit for American Express"},
    {CreditDebitCardExpiry, "CREDIT_DEBIT_CARD_EXPIRY", "The expiration date for a credit or debit card"},
    {CreditDebitCardNumber, "CREDIT_DEBIT_CARD_NUMBER", "The number for a credit or debit card"},
    {Pin, "PIN", "A four-digit personal identification number (PIN)"},
    {InternationalBankAccountNumber, "INTERNATIONAL_BANK_ACCOUNT_NUMBER", "An International Bank Account Number with specific formats for each\ncountry"},
    {SwiftCode, "SWIFT_CODE", "A SWIFT code - standard format of Bank Identifier Code (BIC)"},
    {IpAddress, "IP_ADDRESS", "An IPv4 address, such as 198.51.100.0"},
    {MacAddress, "MAC_ADDRESS", "A media access control (MAC) address - unique identifier for network\ninterface controller"},
    {Url, "URL", "A web address, such as www.example.com"},
    {AwsAccessKey, "AWS_ACCESS_KEY", "A unique identifier associated with AWS secret access key"},
    {AwsSecretKey, "AWS_SECRET_KEY", "A unique identifier associated with AWS access key for signing\nprogrammatic requests"},
    {UsBankAccountNumber, "US_BANK_ACCOUNT_NUMBER", "A US bank account number, typically 10 to 12 digits long"},
    {UsBankRoutingNumber, "US_BANK_ROUTING_NUMBER", "A US bank account routing number, typically nine digits long"},
    {UsIndividualTaxIdentificationNumber, "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER", "A US Individual Taxpayer Identification Number (ITIN)"},
    {UsPassportNumber, "US_PASSPORT_NUMBER", "A US passport number, ranging from six to nine alphanumeric characters"},
    {UsSocialSecurityNumber, "US_SOCIAL_SECURITY_NUMBER", "A US Social Security Number (SSN) - nine-digit number for US citizens and\nresidents"},
    {CaHealthNumber, "CA_HEALTH_NUMBER", "A Canadian Health Service Number - 10-digit unique identifier for\nhealthcare benefits"},
    {CaSocialInsuranceNumber, "CA_SOCIAL_INSURANCE_NUMBER", "A Canadian Social Insurance Number (SIN) - nine-digit unique identifier"},
    {UkNationalHealthServiceNumber, "UK_NATIONAL_HEALTH_SERVICE_NUMBER", "A UK National Health Service Number - 10-17 digit number"},
    {UkNationalInsuranceNumber, "UK_NATIONAL_INSURANCE_NUMBER", "A UK National Insurance Number (NINO) for accessing National Insurance\nbenefits"},
    {UkUniqueTaxpayerReferenceNumber, "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER", "A UK Unique Taxpayer Reference (UTR) - 10-digit number identifying\ntaxpayer or business"},
  )

  # Mode for redacting detected PII
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::PIIRedactionMaskMode, PIIRedactionMaskMode,
    {Pii, "PII", "Replace with generic PII marker [PII]"},
    {EntityType, "ENTITY_TYPE", "Replace with specific entity type marker, e.g. [NAME]/[SSN] etc."},
  )

  # Phrase structure for vocabulary
  class Phrase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member text : ::String, "text", required: true

    member display_as_text : ::String, "displayAsText"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", display_as_text="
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

  # This exception is thrown when a resource referenced by the operation
  # does not exist
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Resource Owner
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::ResourceOwner, ResourceOwner,
    {Service, "SERVICE", ""},
    {Account, "ACCOUNT", ""},
  )

  # S3 object
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 uri.
    member s3_uri : ::String, "s3Uri", required: true

    # S3 object version.
    member version : ::String, "version"

    define_shape_methods
  end

  # Configuration for sensitive data detection and redaction
  class SensitiveDataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Mode for sensitive data detection
    member detection_mode : (AWS::BedrockDataAutomation::SensitiveDataDetectionMode | ::String), "detectionMode", converter: AWS::BedrockDataAutomation::Converters::SensitiveDataDetectionMode, required: true

    # Scope of detection - what types of sensitive data to detect
    member detection_scope : ::Array((AWS::BedrockDataAutomation::SensitiveDataDetectionScopeType | ::String)), "detectionScope", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::SensitiveDataDetectionScopeType)

    # Configuration for PII entities detection and redaction
    member pii_entities_configuration : AWS::BedrockDataAutomation::PIIEntitiesConfiguration, "piiEntitiesConfiguration"

    define_shape_methods
  end

  # Mode for sensitive data detection
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::SensitiveDataDetectionMode, SensitiveDataDetectionMode,
    {Detection, "DETECTION", "Only detect sensitive data without redaction"},
    {DetectionAndRedaction, "DETECTION_AND_REDACTION", "Detect and redact sensitive data"},
  )

  # Types of sensitive data detection scope
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::SensitiveDataDetectionScopeType, SensitiveDataDetectionScopeType,
    {Standard, "STANDARD", "Standard PII detection"},
    {Custom, "CUSTOM", "Custom PII detection"},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a request is made beyond the service quota
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Speaker labeling configuration
  class SpeakerLabelingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    define_shape_methods
  end

  # Configuration of Splitter
  class SplitterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State

    define_shape_methods
  end

  # Standard output configuration
  class StandardOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member document : AWS::BedrockDataAutomation::DocumentStandardOutputConfiguration, "document"

    member image : AWS::BedrockDataAutomation::ImageStandardOutputConfiguration, "image"

    member video : AWS::BedrockDataAutomation::VideoStandardOutputConfiguration, "video"

    member audio : AWS::BedrockDataAutomation::AudioStandardOutputConfiguration, "audio"

    define_shape_methods
  end

  # State
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::State, State,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Key value pair of a tag
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member key : ::String, "key", required: true

    # **Required.**
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    member tags : ::Array(AWS::BedrockDataAutomation::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the number of requests exceeds the limit
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for transcript related features
  class TranscriptConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member speaker_labeling : AWS::BedrockDataAutomation::SpeakerLabelingConfiguration, "speakerLabeling"

    member channel_labeling : AWS::BedrockDataAutomation::ChannelLabelingConfiguration, "channelLabeling"

    define_shape_methods
  end

  # Type
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::Type, Type,
    {Document, "DOCUMENT", ""},
    {Image, "IMAGE", ""},
    {Audio, "AUDIO", ""},
    {Video, "VIDEO", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Update Blueprint Request
  class UpdateBlueprintRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a Blueprint is created
    member blueprint_arn : ::String, "blueprintArn", ignore_serialize: true, required: true, http: {location: :label, wire: "blueprintArn"}

    # **Required.**
    member schema : ::String, "schema", required: true

    member blueprint_stage : (AWS::BedrockDataAutomation::BlueprintStage | ::String), "blueprintStage", converter: AWS::BedrockDataAutomation::Converters::BlueprintStage

    member encryption_configuration : AWS::BedrockDataAutomation::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint_arn="
      @blueprint_arn.inspect(io)
      io << ", schema="
      io << "[REDACTED]"
      io << ", blueprint_stage="
      @blueprint_stage.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ">"
    end
  end

  # Update Blueprint Response
  class UpdateBlueprintResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member blueprint : AWS::BedrockDataAutomation::Blueprint, "blueprint", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blueprint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Update DataAutomationLibrary Request
  class UpdateDataAutomationLibraryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationLibrary is
    # created
    member library_arn : ::String, "libraryArn", ignore_serialize: true, required: true, http: {location: :label, wire: "libraryArn"}

    member library_description : ::String, "libraryDescription"

    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " library_arn="
      @library_arn.inspect(io)
      io << ", library_description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Update DataAutomationLibrary Response
  class UpdateDataAutomationLibraryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member library_arn : ::String, "libraryArn"

    member status : (AWS::BedrockDataAutomation::DataAutomationLibraryStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationLibraryStatus

    define_shape_methods
  end

  # Update DataAutomationProject Request
  class UpdateDataAutomationProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN generated at the server side when a DataAutomationProject is
    # created
    member project_arn : ::String, "projectArn", ignore_serialize: true, required: true, http: {location: :label, wire: "projectArn"}

    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    member project_description : ::String, "projectDescription"

    # **Required.**
    member standard_output_configuration : AWS::BedrockDataAutomation::StandardOutputConfiguration, "standardOutputConfiguration", required: true

    member custom_output_configuration : AWS::BedrockDataAutomation::CustomOutputConfiguration, "customOutputConfiguration"

    member override_configuration : AWS::BedrockDataAutomation::OverrideConfiguration, "overrideConfiguration"

    member data_automation_library_configuration : AWS::BedrockDataAutomation::DataAutomationLibraryConfiguration, "dataAutomationLibraryConfiguration"

    member encryption_configuration : AWS::BedrockDataAutomation::EncryptionConfiguration, "encryptionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_arn="
      @project_arn.inspect(io)
      io << ", project_stage="
      @project_stage.inspect(io)
      io << ", project_description="
      io << "[REDACTED]"
      io << ", standard_output_configuration="
      @standard_output_configuration.inspect(io)
      io << ", custom_output_configuration="
      @custom_output_configuration.inspect(io)
      io << ", override_configuration="
      @override_configuration.inspect(io)
      io << ", data_automation_library_configuration="
      @data_automation_library_configuration.inspect(io)
      io << ", encryption_configuration="
      @encryption_configuration.inspect(io)
      io << ">"
    end
  end

  # Update DataAutomationProject Response
  class UpdateDataAutomationProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member project_arn : ::String, "projectArn", required: true

    member project_stage : (AWS::BedrockDataAutomation::DataAutomationProjectStage | ::String), "projectStage", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStage

    member status : (AWS::BedrockDataAutomation::DataAutomationProjectStatus | ::String), "status", converter: AWS::BedrockDataAutomation::Converters::DataAutomationProjectStatus

    define_shape_methods
  end

  # Input configuration for upserting data in a
  # DataAutomationLibraryIngestionJob
  module UpsertEntityInfo
    module Readers
      define_variant_readers(
        {as_vocabulary, Variants::Vocabulary, AWS::BedrockDataAutomation::VocabularyEntityInfo},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Vocabulary
        getter value : AWS::BedrockDataAutomation::VocabularyEntityInfo

        def initialize(@value : AWS::BedrockDataAutomation::VocabularyEntityInfo)
        end

        include Readers
        override_variant_reader(as_vocabulary, AWS::BedrockDataAutomation::VocabularyEntityInfo)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockDataAutomation::VocabularyEntityInfo.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Vocabulary | Unknown

    define_variant_factories(
      {vocabulary, Vocabulary, AWS::BedrockDataAutomation::VocabularyEntityInfo},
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
                 when "vocabulary" then Variants::Vocabulary.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpsertEntityInfo",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpsertEntityInfo",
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
              in Variants::Vocabulary then "vocabulary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockDataAutomation::UpsertEntityInfo::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockDataAutomation::UpsertEntityInfo.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockDataAutomation::UpsertEntityInfo.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockDataAutomation::UpsertEntityInfo.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockDataAutomation::UpsertEntityInfo.to_json(__v, json) } }
        end
      end
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member field_list : ::Array(AWS::BedrockDataAutomation::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # This exception is thrown when the request's input validation fails
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field passed inside a request that resulted
  # in an exception
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Bounding Box Configuration of Video Extraction
  class VideoBoundingBox
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    define_shape_methods
  end

  # Category of Video Extraction
  class VideoExtractionCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    member types : ::Array((AWS::BedrockDataAutomation::VideoExtractionCategoryType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::VideoExtractionCategoryType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::VideoExtractionCategoryType, VideoExtractionCategoryType,
    {ContentModeration, "CONTENT_MODERATION", ""},
    {TextDetection, "TEXT_DETECTION", ""},
    {Transcript, "TRANSCRIPT", ""},
    {Logos, "LOGOS", ""},
  )

  # Override Configuration of Video
  class VideoOverrideConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member modality_processing : AWS::BedrockDataAutomation::ModalityProcessingConfiguration, "modalityProcessing"

    member sensitive_data_configuration : AWS::BedrockDataAutomation::SensitiveDataConfiguration, "sensitiveDataConfiguration"

    define_shape_methods
  end

  # Standard Extraction Configuration of Video
  class VideoStandardExtraction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member category : AWS::BedrockDataAutomation::VideoExtractionCategory, "category", required: true

    # **Required.**
    member bounding_box : AWS::BedrockDataAutomation::VideoBoundingBox, "boundingBox", required: true

    define_shape_methods
  end

  # Standard Generative Field Configuration of Video
  class VideoStandardGenerativeField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member state : (AWS::BedrockDataAutomation::State | ::String), "state", converter: AWS::BedrockDataAutomation::Converters::State, required: true

    member types : ::Array((AWS::BedrockDataAutomation::VideoStandardGenerativeFieldType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::BedrockDataAutomation::Converters::VideoStandardGenerativeFieldType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomation::VideoStandardGenerativeFieldType, VideoStandardGenerativeFieldType,
    {VideoSummary, "VIDEO_SUMMARY", ""},
    {Iab, "IAB", ""},
    {ChapterSummary, "CHAPTER_SUMMARY", ""},
  )

  # Standard Output Configuration of Video
  class VideoStandardOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member extraction : AWS::BedrockDataAutomation::VideoStandardExtraction, "extraction"

    member generative_field : AWS::BedrockDataAutomation::VideoStandardGenerativeField, "generativeField"

    define_shape_methods
  end

  # Vocabulary entity with detailed information
  class VocabularyEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member entity_id : ::String, "entityId"

    member description : ::String, "description"

    member language : (AWS::BedrockDataAutomation::Language | ::String), "language", converter: AWS::BedrockDataAutomation::Converters::Language

    member phrases : ::Array(AWS::BedrockDataAutomation::Phrase), "phrases"

    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_id="
      @entity_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", phrases="
      io << "[REDACTED]"
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end

  # Vocabulary entity info with detailed information
  class VocabularyEntityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member language : (AWS::BedrockDataAutomation::Language | ::String), "language", converter: AWS::BedrockDataAutomation::Converters::Language, required: true

    # **Required.**
    member phrases : ::Array(AWS::BedrockDataAutomation::Phrase), "phrases", required: true

    member entity_id : ::String, "entityId"

    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " language="
      @language.inspect(io)
      io << ", phrases="
      io << "[REDACTED]"
      io << ", entity_id="
      @entity_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary of a Vocabulary entity
  class VocabularyEntitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member entity_id : ::String, "entityId"

    member description : ::String, "description"

    member language : (AWS::BedrockDataAutomation::Language | ::String), "language", converter: AWS::BedrockDataAutomation::Converters::Language

    # num of phrases in the entity
    member num_of_phrases : ::Int32, "numOfPhrases"

    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_id="
      @entity_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", num_of_phrases="
      @num_of_phrases.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end
end
