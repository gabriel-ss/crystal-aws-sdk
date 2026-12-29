require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BedrockDataAutomationRuntime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception will be thrown when customer does not have access to API.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Config containing asset processing related knobs for all modalities
  class AssetProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Video asset processing configuration
    member video : AWS::BedrockDataAutomationRuntime::VideoAssetProcessingConfiguration, "video"

    define_shape_methods
  end

  # List of status supported by automation jobs
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomationRuntime::AutomationJobStatus, AutomationJobStatus,
    {Created, "Created", ""},
    {InProgress, "InProgress", ""},
    {Success, "Success", ""},
    {ServiceError, "ServiceError", ""},
    {ClientError, "ClientError", ""},
  )

  # Structure for single blueprint entity.
  class Blueprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Arn of blueprint.
    member blueprint_arn : ::String, "blueprintArn", required: true

    # Version of blueprint.
    member version : ::String, "version"

    # Stage of blueprint.
    member stage : (AWS::BedrockDataAutomationRuntime::BlueprintStage | ::String), "stage", converter: AWS::BedrockDataAutomationRuntime::Converters::BlueprintStage

    define_shape_methods
  end

  # Blueprint stage enum.
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomationRuntime::BlueprintStage, BlueprintStage,
    {Development, "DEVELOPMENT", ""},
    {Live, "LIVE", ""},
  )

  # Custom output status enum
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomationRuntime::CustomOutputStatus, CustomOutputStatus,
    {Match, "MATCH", ""},
    {NoMatch, "NO_MATCH", ""},
  )

  # Data automation configuration.
  class DataAutomationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Data automation project arn.
    member data_automation_project_arn : ::String, "dataAutomationProjectArn", required: true

    # Data automation stage.
    member stage : (AWS::BedrockDataAutomationRuntime::DataAutomationStage | ::String), "stage", converter: AWS::BedrockDataAutomationRuntime::Converters::DataAutomationStage

    define_shape_methods
  end

  # Data automation stage.
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomationRuntime::DataAutomationStage, DataAutomationStage,
    {Live, "LIVE", ""},
    {Development, "DEVELOPMENT", ""},
  )

  # Encryption configuration.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Customer KMS key used for encryption
    member kms_key_id : ::String, "kmsKeyId", required: true

    # KMS encryption context.
    member kms_encryption_context : ::Hash(::String, ::String), "kmsEncryptionContext"

    define_shape_methods
  end

  # Event bridge configuration.
  class EventBridgeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Event bridge flag.
    member event_bridge_enabled : ::Bool, "eventBridgeEnabled", required: true

    define_shape_methods
  end

  # Structure for request of GetDataAutomationStatus API.
  class GetDataAutomationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Invocation arn.
    member invocation_arn : ::String, "invocationArn", required: true

    define_shape_methods
  end

  # Response of GetDataAutomationStatus API.
  class GetDataAutomationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Job Status.
    member status : (AWS::BedrockDataAutomationRuntime::AutomationJobStatus | ::String), "status", converter: AWS::BedrockDataAutomationRuntime::Converters::AutomationJobStatus

    # Error Type.
    member error_type : ::String, "errorType"

    # Error Message.
    member error_message : ::String, "errorMessage"

    # Output configuration.
    member output_configuration : AWS::BedrockDataAutomationRuntime::OutputConfiguration, "outputConfiguration"

    # Job Submission time.
    member job_submission_time : ::Time, "jobSubmissionTime", converter: AWS::JSON::DateTimeStringConverter

    # Job completion time.
    member job_completion_time : ::Time, "jobCompletionTime", converter: AWS::JSON::DateTimeStringConverter

    # Job duration in seconds.
    member job_duration_in_seconds : ::Int32, "jobDurationInSeconds"

    define_shape_methods
  end

  # Input configuration.
  class InputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # S3 uri.
    member s3_uri : ::String, "s3Uri", required: true

    # Asset processing configuration
    member asset_processing_configuration : AWS::BedrockDataAutomationRuntime::AssetProcessingConfiguration, "assetProcessingConfiguration"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is for any internal un-expected service errors.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Invoke Data Automation Async Request
  class InvokeDataAutomationAsyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Idempotency token.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Input configuration.
    member input_configuration : AWS::BedrockDataAutomationRuntime::InputConfiguration, "inputConfiguration", required: true

    # **Required.**
    # Output configuration.
    member output_configuration : AWS::BedrockDataAutomationRuntime::OutputConfiguration, "outputConfiguration", required: true

    # Data automation configuration.
    member data_automation_configuration : AWS::BedrockDataAutomationRuntime::DataAutomationConfiguration, "dataAutomationConfiguration"

    # Encryption configuration.
    member encryption_configuration : AWS::BedrockDataAutomationRuntime::EncryptionConfiguration, "encryptionConfiguration"

    # Notification configuration.
    member notification_configuration : AWS::BedrockDataAutomationRuntime::NotificationConfiguration, "notificationConfiguration"

    # Blueprint list.
    member blueprints : ::Array(AWS::BedrockDataAutomationRuntime::Blueprint), "blueprints"

    # **Required.**
    # Data automation profile ARN
    member data_automation_profile_arn : ::String, "dataAutomationProfileArn", required: true

    # List of tags.
    member tags : ::Array(AWS::BedrockDataAutomationRuntime::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Invoke Data Automation Async Response
  class InvokeDataAutomationAsyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the automation job
    member invocation_arn : ::String, "invocationArn", required: true

    define_shape_methods
  end

  # Invoke Data Automation Request
  class InvokeDataAutomationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Input configuration.
    member input_configuration : AWS::BedrockDataAutomationRuntime::SyncInputConfiguration, "inputConfiguration", required: true

    # Data automation configuration.
    member data_automation_configuration : AWS::BedrockDataAutomationRuntime::DataAutomationConfiguration, "dataAutomationConfiguration"

    # Blueprint list.
    member blueprints : ::Array(AWS::BedrockDataAutomationRuntime::Blueprint), "blueprints"

    # **Required.**
    # Data automation profile ARN
    member data_automation_profile_arn : ::String, "dataAutomationProfileArn", required: true

    # Encryption configuration.
    member encryption_configuration : AWS::BedrockDataAutomationRuntime::EncryptionConfiguration, "encryptionConfiguration"

    # Output configuration.
    member output_configuration : AWS::BedrockDataAutomationRuntime::OutputConfiguration, "outputConfiguration"

    define_shape_methods
  end

  # Invoke Data Automation Response
  class InvokeDataAutomationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detected semantic modality
    member semantic_modality : (AWS::BedrockDataAutomationRuntime::SemanticModality | ::String), "semanticModality", converter: AWS::BedrockDataAutomationRuntime::Converters::SemanticModality, required: true

    # Output configuration
    member output_configuration : AWS::BedrockDataAutomationRuntime::OutputConfiguration, "outputConfiguration"

    # List of outputs for each logical sub-doc
    member output_segments : ::Array(AWS::BedrockDataAutomationRuntime::OutputSegment), "outputSegments", default: ::Array(AWS::BedrockDataAutomationRuntime::OutputSegment).new

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member resource_arn : ::String, "resourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Array(AWS::BedrockDataAutomationRuntime::Tag), "tags"

    define_shape_methods
  end

  # Notification configuration.
  class NotificationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Event bridge configuration.
    member event_bridge_configuration : AWS::BedrockDataAutomationRuntime::EventBridgeConfiguration, "eventBridgeConfiguration", required: true

    define_shape_methods
  end

  # Output configuration.
  class OutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # S3 uri.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # Results for an output segment
  class OutputSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of blueprint match
    member custom_output_status : (AWS::BedrockDataAutomationRuntime::CustomOutputStatus | ::String), "customOutputStatus", converter: AWS::BedrockDataAutomationRuntime::Converters::CustomOutputStatus

    # Custom output response
    member custom_output : ::String, "customOutput"

    # Standard output response
    member standard_output : ::String, "standardOutput"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception will be thrown when resource provided from customer not
  # found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Semantic modality enum
  ::AWS::Core.define_aws_enum(::AWS::BedrockDataAutomationRuntime::SemanticModality, SemanticModality,
    {Document, "DOCUMENT", ""},
    {Image, "IMAGE", ""},
    {Audio, "AUDIO", ""},
    {Video, "VIDEO", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception will be thrown when service quota is exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception will be thrown when service is temporarily unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Input configuration for synchronous API
  class SyncInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Input data as bytes
    member bytes : ::Bytes, "bytes", converter: AWS::JSON::Base64Converter

    # S3 URI of the input data
    member s3_uri : ::String, "s3Uri"

    define_shape_methods
  end

  # Key value pair of a tag
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member key : ::String, "key", required: true

    # **Required.**
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    member tags : ::Array(AWS::BedrockDataAutomationRuntime::Tag), "tags", required: true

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

  # This exception will be thrown when customer reached API TPS limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Timestamp segment
  class TimestampSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Start timestamp in milliseconds
    member start_time_millis : ::Int64, "startTimeMillis", required: true

    # **Required.**
    # End timestamp in milliseconds
    member end_time_millis : ::Int64, "endTimeMillis", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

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

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception will be thrown when customer provided invalid parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Video asset processing configuration
  class VideoAssetProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Delimits the segment of the input that will be processed
    member segment_configuration : AWS::BedrockDataAutomationRuntime::VideoSegmentConfiguration::Type, "segmentConfiguration", converter: AWS::BedrockDataAutomationRuntime::VideoSegmentConfiguration

    define_shape_methods
  end

  # Delimits the segment of the input that will be processed
  module VideoSegmentConfiguration
    module Readers
      define_variant_readers(
        {as_timestamp_segment, Variants::TimestampSegment, AWS::BedrockDataAutomationRuntime::TimestampSegment},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Timestamp segment
      class TimestampSegment
        getter value : AWS::BedrockDataAutomationRuntime::TimestampSegment

        def initialize(@value : AWS::BedrockDataAutomationRuntime::TimestampSegment)
        end

        include Readers
        override_variant_reader(as_timestamp_segment, AWS::BedrockDataAutomationRuntime::TimestampSegment)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockDataAutomationRuntime::TimestampSegment.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TimestampSegment | Unknown

    define_variant_factories(
      {timestamp_segment, TimestampSegment, AWS::BedrockDataAutomationRuntime::TimestampSegment},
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
                 when "timestampSegment" then Variants::TimestampSegment.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "VideoSegmentConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "VideoSegmentConfiguration",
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
              in Variants::TimestampSegment then "timestampSegment"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockDataAutomationRuntime::VideoSegmentConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockDataAutomationRuntime::VideoSegmentConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockDataAutomationRuntime::VideoSegmentConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockDataAutomationRuntime::VideoSegmentConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockDataAutomationRuntime::VideoSegmentConfiguration.to_json(__v, json) } }
        end
      end
    end
  end
end
