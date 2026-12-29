require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Bedrock
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is denied because of missing access permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Account-level enforced guardrail input configuration.
  class AccountEnforcedGuardrailInferenceInputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier for the guardrail, could be the ID or the ARN.
    member guardrail_identifier : ::String, "guardrailIdentifier", required: true

    # **Required.**
    # Numerical guardrail version.
    member guardrail_version : ::String, "guardrailVersion", required: true

    # Selective content guarding controls for enforced guardrails.
    member selective_content_guarding : AWS::Bedrock::SelectiveContentGuarding, "selectiveContentGuarding"

    # Model-specific information for the enforced guardrail configuration.
    # If not present, the configuration is enforced on all models
    member model_enforcement : AWS::Bedrock::ModelEnforcement, "modelEnforcement"

    define_shape_methods
  end

  # Account enforced guardrail output configuration.
  class AccountEnforcedGuardrailOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique ID for the account enforced configuration.
    member config_id : ::String, "configId"

    # ARN representation for the guardrail.
    member guardrail_arn : ::String, "guardrailArn"

    # Unique ID for the guardrail.
    member guardrail_id : ::String, "guardrailId"

    # **Deprecated since 2026-04-03.** This field is being deprecated and
    # will be removed once customers transition their existing policies to
    # the new schema.
    #
    # Whether to honor or ignore input tags at runtime.
    member input_tags : (AWS::Bedrock::InputTags | ::String), "inputTags", converter: AWS::Bedrock::Converters::InputTags

    # Selective content guarding controls for enforced guardrails.
    member selective_content_guarding : AWS::Bedrock::SelectiveContentGuarding, "selectiveContentGuarding"

    # Numerical guardrail version.
    member guardrail_version : ::String, "guardrailVersion"

    # Timestamp.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the role used to update the configuration.
    member created_by : ::String, "createdBy"

    # Timestamp.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the role used to update the configuration.
    member updated_by : ::String, "updatedBy"

    # Configuration owner type.
    member owner : (AWS::Bedrock::ConfigurationOwner | ::String), "owner", converter: AWS::Bedrock::Converters::ConfigurationOwner

    # Model-specific information for the enforced guardrail configuration.
    member model_enforcement : AWS::Bedrock::ModelEnforcement, "modelEnforcement"

    define_shape_methods
  end

  # Contains the input data configuration for an advanced prompt
  # optimization job.
  class AdvancedPromptOptimizationInputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI of the JSONL input file containing prompt templates and
    # evaluation samples.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # The status of an advanced prompt optimization job.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AdvancedPromptOptimizationJobStatus, AdvancedPromptOptimizationJobStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {PartiallyCompleted, "PartiallyCompleted", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {Deleting, "Deleting", ""},
  )

  # Contains a summary of an advanced prompt optimization job.
  class AdvancedPromptOptimizationJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The name of the job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The status of the job.
    member job_status : (AWS::Bedrock::AdvancedPromptOptimizationJobStatus | ::String), "jobStatus", converter: AWS::Bedrock::Converters::AdvancedPromptOptimizationJobStatus, required: true

    # **Required.**
    # The time at which the job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The time at which the job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the output data configuration for an advanced prompt
  # optimization job.
  class AdvancedPromptOptimizationOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI prefix where the optimization results will be written.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # Information about the agreement availability
  class AgreementAvailability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Status of the agreement.
    member status : (AWS::Bedrock::AgreementStatus | ::String), "status", converter: AWS::Bedrock::Converters::AgreementStatus, required: true

    # Error message.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AgreementStatus, AgreementStatus,
    {Available, "AVAILABLE", ""},
    {Pending, "PENDING", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ApplicationType, ApplicationType,
    {ModelEvaluation, "ModelEvaluation", ""},
    {RagEvaluation, "RagEvaluation", ""},
  )

  # Identifies the project to archive.
  class ArchiveProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id or ARN of the project to archive.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    define_shape_methods
  end

  # The project after the archive operation.
  class ArchiveProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The project ID. The account's default project uses `default`; a named
    # project's generated ID starts with `proj_`.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the project.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The project's display name. Project names do not have to be unique.
    member name : ::String, "name", required: true

    # **Required.**
    # The project's lifecycle status.
    member status : (AWS::Bedrock::ProjectStatus | ::String), "status", converter: AWS::Bedrock::Converters::ProjectStatus, required: true

    # **Required.**
    # The time the project was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The project's data retention setting. A mode of `inherit` defers to
    # the account setting or model default.
    member data_retention : AWS::Bedrock::ProjectDataRetention, "dataRetention", required: true

    # The time the project was archived.
    member archived_at : ::Time, "archivedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", data_retention="
      @data_retention.inspect(io)
      io << ", archived_at="
      @archived_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AttributeType, AttributeType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
    {Boolean, "BOOLEAN", ""},
    {StringList, "STRING_LIST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AuthorizationStatus, AuthorizationStatus,
    {Authorized, "AUTHORIZED", ""},
    {NotAuthorized, "NOT_AUTHORIZED", ""},
  )

  # The configuration details of an automated evaluation job. The
  # `EvaluationDatasetMetricConfig` object is used to specify the prompt
  # datasets, task type, and metric names.
  class AutomatedEvaluationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration details of the prompt datasets and metrics you want to
    # use for your evaluation job.
    member dataset_metric_configs : ::Array(AWS::Bedrock::EvaluationDatasetMetricConfig), "datasetMetricConfigs", required: true

    # Contains the evaluator model configuration details.
    # `EvaluatorModelConfig` is required for evaluation jobs that use a
    # knowledge base or in model evaluation job that use a model as judge.
    # This model computes all evaluation related metrics.
    member evaluator_model_config : AWS::Bedrock::EvaluatorModelConfig::Type, "evaluatorModelConfig", converter: AWS::Bedrock::EvaluatorModelConfig

    # Defines the configuration of custom metrics to be used in an
    # evaluation job.
    member custom_metric_config : AWS::Bedrock::AutomatedEvaluationCustomMetricConfig, "customMetricConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_metric_configs="
      io << "[REDACTED]"
      io << ", evaluator_model_config="
      @evaluator_model_config.inspect(io)
      io << ", custom_metric_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines the configuration of custom metrics to be used in an evaluation
  # job. To learn more about using custom metrics in Amazon Bedrock
  # evaluation jobs, see [Create a prompt for a custom metrics
  # (LLM-as-a-judge model
  # evaluations)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-evaluation-custom-metrics-prompt-formats.html)
  # and [Create a prompt for a custom metrics (RAG
  # evaluations)](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-evaluation-custom-metrics-prompt-formats.html).
  class AutomatedEvaluationCustomMetricConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines a list of custom metrics to be used in an Amazon Bedrock
    # evaluation job.
    member custom_metrics : ::Array(AWS::Bedrock::AutomatedEvaluationCustomMetricSource::Type), "customMetrics", converter: AWS::Bedrock::AutomatedEvaluationCustomMetricSource::JSONArrayConverter, required: true

    # **Required.**
    # Configuration of the evaluator model you want to use to evaluate
    # custom metrics in an Amazon Bedrock evaluation job.
    member evaluator_model_config : AWS::Bedrock::CustomMetricEvaluatorModelConfig, "evaluatorModelConfig", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " custom_metrics="
      io << "[REDACTED]"
      io << ", evaluator_model_config="
      @evaluator_model_config.inspect(io)
      io << ">"
    end
  end

  # An array item definining a single custom metric for use in an Amazon
  # Bedrock evaluation job.
  module AutomatedEvaluationCustomMetricSource
    module Readers
      define_variant_readers(
        {as_custom_metric_definition, Variants::CustomMetricDefinition, AWS::Bedrock::CustomMetricDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The definition of a custom metric for use in an Amazon Bedrock
      # evaluation job.
      class CustomMetricDefinition
        getter value : AWS::Bedrock::CustomMetricDefinition

        def initialize(@value : AWS::Bedrock::CustomMetricDefinition)
        end

        include Readers
        override_variant_reader(as_custom_metric_definition, AWS::Bedrock::CustomMetricDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::CustomMetricDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomMetricDefinition | Unknown

    define_variant_factories(
      {custom_metric_definition, CustomMetricDefinition, AWS::Bedrock::CustomMetricDefinition},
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
                 when "customMetricDefinition" then Variants::CustomMetricDefinition.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedEvaluationCustomMetricSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedEvaluationCustomMetricSource",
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
              in Variants::CustomMetricDefinition then "customMetricDefinition"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedEvaluationCustomMetricSource::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedEvaluationCustomMetricSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedEvaluationCustomMetricSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedEvaluationCustomMetricSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedEvaluationCustomMetricSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents the result of an Automated Reasoning validation check,
  # indicating whether the content is logically valid, invalid, or falls into
  # other categories based on the policy rules.
  module AutomatedReasoningCheckFinding
    module Readers
      define_variant_readers(
        {as_valid, Variants::Valid, AWS::Bedrock::AutomatedReasoningCheckValidFinding},
        {as_invalid, Variants::Invalid, AWS::Bedrock::AutomatedReasoningCheckInvalidFinding},
        {as_satisfiable, Variants::Satisfiable, AWS::Bedrock::AutomatedReasoningCheckSatisfiableFinding},
        {as_impossible, Variants::Impossible, AWS::Bedrock::AutomatedReasoningCheckImpossibleFinding},
        {as_translation_ambiguous, Variants::TranslationAmbiguous, AWS::Bedrock::AutomatedReasoningCheckTranslationAmbiguousFinding},
        {as_too_complex, Variants::TooComplex, AWS::Bedrock::AutomatedReasoningCheckTooComplexFinding},
        {as_no_translations, Variants::NoTranslations, AWS::Bedrock::AutomatedReasoningCheckNoTranslationsFinding},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indicates that the claims are true. The claims are implied by the
      # premises and the Automated Reasoning policy. Given the Automated
      # Reasoning policy and premises, it is not possible for these claims to
      # be false.
      class Valid
        getter value : AWS::Bedrock::AutomatedReasoningCheckValidFinding

        def initialize(@value : AWS::Bedrock::AutomatedReasoningCheckValidFinding)
        end

        include Readers
        override_variant_reader(as_valid, AWS::Bedrock::AutomatedReasoningCheckValidFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningCheckValidFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that the claims are false. The claims are not implied by the
      # premises and Automated Reasoning policy. Furthermore, there exist
      # different claims that are consistent with the premises and Automated
      # Reasoning policy.
      class Invalid
        getter value : AWS::Bedrock::AutomatedReasoningCheckInvalidFinding

        def initialize(@value : AWS::Bedrock::AutomatedReasoningCheckInvalidFinding)
        end

        include Readers
        override_variant_reader(as_invalid, AWS::Bedrock::AutomatedReasoningCheckInvalidFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningCheckInvalidFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that the claims can be true or false. It depends on what
      # assumptions are made for the claim to be implied from the premises and
      # Automated Reasoning policy rules. In this situation, different
      # assumptions can make input claims false and alternative claims true.
      class Satisfiable
        getter value : AWS::Bedrock::AutomatedReasoningCheckSatisfiableFinding

        def initialize(@value : AWS::Bedrock::AutomatedReasoningCheckSatisfiableFinding)
        end

        include Readers
        override_variant_reader(as_satisfiable, AWS::Bedrock::AutomatedReasoningCheckSatisfiableFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningCheckSatisfiableFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that Automated Reasoning cannot make a statement about the
      # claims. This can happen if the premises are logically incorrect, or if
      # there is a conflict within the Automated Reasoning policy itself.
      class Impossible
        getter value : AWS::Bedrock::AutomatedReasoningCheckImpossibleFinding

        def initialize(@value : AWS::Bedrock::AutomatedReasoningCheckImpossibleFinding)
        end

        include Readers
        override_variant_reader(as_impossible, AWS::Bedrock::AutomatedReasoningCheckImpossibleFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningCheckImpossibleFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that an ambiguity was detected in the translation, making it
      # unsound to continue with validity checking. Additional context or
      # follow-up questions might be needed to get translation to succeed.
      class TranslationAmbiguous
        getter value : AWS::Bedrock::AutomatedReasoningCheckTranslationAmbiguousFinding

        def initialize(@value : AWS::Bedrock::AutomatedReasoningCheckTranslationAmbiguousFinding)
        end

        include Readers
        override_variant_reader(as_translation_ambiguous, AWS::Bedrock::AutomatedReasoningCheckTranslationAmbiguousFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningCheckTranslationAmbiguousFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that the input contains too much information for Automated
      # Reasoning to process within its latency limits.
      class TooComplex
        getter value : AWS::Bedrock::AutomatedReasoningCheckTooComplexFinding

        def initialize(@value : AWS::Bedrock::AutomatedReasoningCheckTooComplexFinding)
        end

        include Readers
        override_variant_reader(as_too_complex, AWS::Bedrock::AutomatedReasoningCheckTooComplexFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningCheckTooComplexFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Identifies that some or all of the input prompt wasn't translated into
      # logic. This can happen if the input isn't relevant to the Automated
      # Reasoning policy, or if the policy doesn't have variables to model
      # relevant input.
      class NoTranslations
        getter value : AWS::Bedrock::AutomatedReasoningCheckNoTranslationsFinding

        def initialize(@value : AWS::Bedrock::AutomatedReasoningCheckNoTranslationsFinding)
        end

        include Readers
        override_variant_reader(as_no_translations, AWS::Bedrock::AutomatedReasoningCheckNoTranslationsFinding)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningCheckNoTranslationsFinding.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Valid | Variants::Invalid | Variants::Satisfiable | Variants::Impossible | Variants::TranslationAmbiguous | Variants::TooComplex | Variants::NoTranslations | Unknown

    define_variant_factories(
      {valid, Valid, AWS::Bedrock::AutomatedReasoningCheckValidFinding},
      {invalid, Invalid, AWS::Bedrock::AutomatedReasoningCheckInvalidFinding},
      {satisfiable, Satisfiable, AWS::Bedrock::AutomatedReasoningCheckSatisfiableFinding},
      {impossible, Impossible, AWS::Bedrock::AutomatedReasoningCheckImpossibleFinding},
      {translation_ambiguous, TranslationAmbiguous, AWS::Bedrock::AutomatedReasoningCheckTranslationAmbiguousFinding},
      {too_complex, TooComplex, AWS::Bedrock::AutomatedReasoningCheckTooComplexFinding},
      {no_translations, NoTranslations, AWS::Bedrock::AutomatedReasoningCheckNoTranslationsFinding},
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
            "AutomatedReasoningCheckFinding",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningCheckFinding",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningCheckFinding::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningCheckFinding.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningCheckFinding.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningCheckFinding.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningCheckFinding.to_json(__v, json) } }
        end
      end
    end
  end

  # Indicates that no valid claims can be made due to logical contradictions
  # in the premises or rules.
  class AutomatedReasoningCheckImpossibleFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding evaluates.
    member translation : AWS::Bedrock::AutomatedReasoningCheckTranslation, "translation"

    # The automated reasoning policy rules that contradict the claims and/or
    # premises in the input.
    member contradicting_rules : ::Array(AWS::Bedrock::AutomatedReasoningCheckRule), "contradictingRules"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::Bedrock::AutomatedReasoningCheckLogicWarning, "logicWarning"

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
  class AutomatedReasoningCheckInputTextReference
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
  class AutomatedReasoningCheckInvalidFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding invalidates.
    member translation : AWS::Bedrock::AutomatedReasoningCheckTranslation, "translation"

    # The automated reasoning policy rules that contradict the claims in the
    # input.
    member contradicting_rules : ::Array(AWS::Bedrock::AutomatedReasoningCheckRule), "contradictingRules"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::Bedrock::AutomatedReasoningCheckLogicWarning, "logicWarning"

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
  class AutomatedReasoningCheckLogicWarning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category of the detected logical issue, such as statements that
    # are always true or always false.
    member type_ : (AWS::Bedrock::AutomatedReasoningCheckLogicWarningType | ::String), "type", converter: AWS::Bedrock::Converters::AutomatedReasoningCheckLogicWarningType

    # The logical statements that serve as premises under which the claims
    # are validated.
    member premises : ::Array(AWS::Bedrock::AutomatedReasoningLogicStatement), "premises"

    # The logical statements that are validated while assuming the policy
    # and premises.
    member claims : ::Array(AWS::Bedrock::AutomatedReasoningLogicStatement), "claims"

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

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningCheckLogicWarningType, AutomatedReasoningCheckLogicWarningType,
    {AlwaysTrue, "ALWAYS_TRUE", ""},
    {AlwaysFalse, "ALWAYS_FALSE", ""},
  )

  # Indicates that no relevant logical information could be extracted from
  # the input for validation.
  class AutomatedReasoningCheckNoTranslationsFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningCheckResult, AutomatedReasoningCheckResult,
    {Valid, "VALID", ""},
    {Invalid, "INVALID", ""},
    {Satisfiable, "SATISFIABLE", ""},
    {Impossible, "IMPOSSIBLE", ""},
    {TranslationAmbiguous, "TRANSLATION_AMBIGUOUS", ""},
    {TooComplex, "TOO_COMPLEX", ""},
    {NoTranslation, "NO_TRANSLATION", ""},
  )

  # References a specific automated reasoning policy rule that was applied
  # during evaluation.
  class AutomatedReasoningCheckRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the automated reasoning rule.
    member id : ::String, "id"

    # The ARN of the automated reasoning policy version that contains this
    # rule.
    member policy_version_arn : ::String, "policyVersionArn"

    define_shape_methods
  end

  # Indicates that the claims could be either true or false depending on
  # additional assumptions not provided in the input.
  class AutomatedReasoningCheckSatisfiableFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding evaluates.
    member translation : AWS::Bedrock::AutomatedReasoningCheckTranslation, "translation"

    # An example scenario demonstrating how the claims could be logically
    # true.
    member claims_true_scenario : AWS::Bedrock::AutomatedReasoningCheckScenario, "claimsTrueScenario"

    # An example scenario demonstrating how the claims could be logically
    # false.
    member claims_false_scenario : AWS::Bedrock::AutomatedReasoningCheckScenario, "claimsFalseScenario"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::Bedrock::AutomatedReasoningCheckLogicWarning, "logicWarning"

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
  class AutomatedReasoningCheckScenario
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of logical assignments and statements that define this scenario.
    member statements : ::Array(AWS::Bedrock::AutomatedReasoningLogicStatement), "statements"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " statements="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates that the input exceeds the processing capacity due to the
  # volume or complexity of the logical information.
  class AutomatedReasoningCheckTooComplexFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the logical translation of natural language input into formal
  # logical statements, including premises, claims, and confidence scores.
  class AutomatedReasoningCheckTranslation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The logical statements that are being validated against the premises
    # and policy rules.
    member claims : ::Array(AWS::Bedrock::AutomatedReasoningLogicStatement), "claims", required: true

    # **Required.**
    # A confidence score between 0 and 1 indicating how certain the system
    # is about the logical translation.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter, required: true

    # The logical statements that serve as the foundation or assumptions for
    # the claims.
    member premises : ::Array(AWS::Bedrock::AutomatedReasoningLogicStatement), "premises"

    # References to portions of the original input text that correspond to
    # the premises but could not be fully translated.
    member untranslated_premises : ::Array(AWS::Bedrock::AutomatedReasoningCheckInputTextReference), "untranslatedPremises"

    # References to portions of the original input text that correspond to
    # the claims but could not be fully translated.
    member untranslated_claims : ::Array(AWS::Bedrock::AutomatedReasoningCheckInputTextReference), "untranslatedClaims"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " claims="
      io << "[REDACTED]"
      io << ", confidence="
      @confidence.inspect(io)
      io << ", premises="
      io << "[REDACTED]"
      io << ", untranslated_premises="
      io << "[REDACTED]"
      io << ", untranslated_claims="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates that the input has multiple valid logical interpretations,
  # requiring additional context or clarification.
  class AutomatedReasoningCheckTranslationAmbiguousFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Different logical interpretations that were detected during
    # translation of the input.
    member options : ::Array(AWS::Bedrock::AutomatedReasoningCheckTranslationOption), "options"

    # Scenarios showing how the different translation options differ in
    # meaning.
    member difference_scenarios : ::Array(AWS::Bedrock::AutomatedReasoningCheckScenario), "differenceScenarios"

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
  class AutomatedReasoningCheckTranslationOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Different logical interpretations that were detected during
    # translation of the input.
    member translations : ::Array(AWS::Bedrock::AutomatedReasoningCheckTranslation), "translations"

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
  class AutomatedReasoningCheckValidFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical translation of the input that this finding validates.
    member translation : AWS::Bedrock::AutomatedReasoningCheckTranslation, "translation"

    # An example scenario demonstrating how the claims are logically true.
    member claims_true_scenario : AWS::Bedrock::AutomatedReasoningCheckScenario, "claimsTrueScenario"

    # The automated reasoning policy rules that support why this result is
    # considered valid.
    member supporting_rules : ::Array(AWS::Bedrock::AutomatedReasoningCheckRule), "supportingRules"

    # Indication of a logic issue with the translation without needing to
    # consider the automated reasoning policy rules.
    member logic_warning : AWS::Bedrock::AutomatedReasoningCheckLogicWarning, "logicWarning"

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

  # Represents a logical statement that can be expressed both in formal
  # logic notation and natural language, providing dual representations for
  # better understanding and validation.
  class AutomatedReasoningLogicStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The formal logic representation of the statement using mathematical
    # notation and logical operators.
    member logic : ::String, "logic", required: true

    # The natural language representation of the logical statement,
    # providing a human-readable interpretation of the formal logic.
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

  # An annotation for adding a new rule to an Automated Reasoning policy
  # using a formal logical expression.
  class AutomatedReasoningPolicyAddRuleAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The formal logical expression that defines the rule, using
    # mathematical notation and referencing policy variables and types.
    member expression : ::String, "expression", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for adding a new rule to the policy by converting a
  # natural language description into a formal logical expression.
  class AutomatedReasoningPolicyAddRuleFromNaturalLanguageAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The natural language description of the rule that should be converted
    # into a formal logical expression.
    member natural_language : ::String, "naturalLanguage", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " natural_language="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that adds a new rule to the policy definition
  # during the build process.
  class AutomatedReasoningPolicyAddRuleMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The rule definition that specifies the formal logical expression and
    # metadata for the new rule being added to the policy.
    member rule : AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule, "rule", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for adding a new custom type to an Automated Reasoning
  # policy, defining a set of possible values for variables.
  class AutomatedReasoningPolicyAddTypeAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new custom type. This name will be used to reference
    # the type in variable definitions and rules.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of what the custom type represents and how it should be
    # used in the policy.
    member description : ::String, "description", required: true

    # **Required.**
    # The list of possible values that variables of this type can take, each
    # with its own description and identifier.
    member values : ::Array(AWS::Bedrock::AutomatedReasoningPolicyDefinitionTypeValue), "values", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that adds a new custom type to the policy
  # definition during the build process.
  class AutomatedReasoningPolicyAddTypeMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type definition that specifies the name, description, and possible
    # values for the new custom type being added to the policy.
    member type_ : AWS::Bedrock::AutomatedReasoningPolicyDefinitionType, "type", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a single value that can be added to an existing custom type
  # in the policy.
  class AutomatedReasoningPolicyAddTypeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier or name of the new value to add to the type.
    member value : ::String, "value", required: true

    # A description of what this new type value represents and when it
    # should be used.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      @value.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for adding a new variable to an Automated Reasoning
  # policy, which can be used in rule expressions.
  class AutomatedReasoningPolicyAddVariableAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new variable. This name will be used to reference the
    # variable in rule expressions.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the variable, which can be a built-in type (like string or
    # number) or a custom type defined in the policy.
    member type_ : ::String, "type", required: true

    # **Required.**
    # A description of what the variable represents and how it should be
    # used in rules.
    member description : ::String, "description", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that adds a new variable to the policy definition
  # during the build process.
  class AutomatedReasoningPolicyAddVariableMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The variable definition that specifies the name, type, and description
    # for the new variable being added to the policy.
    member variable : AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable, "variable", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " variable="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a portion of a source document with line number annotations.
  # Chunks help organize document content for easier navigation and
  # reference.
  class AutomatedReasoningPolicyAnnotatedChunk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lines of text contained within this chunk, each annotated with its
    # line number.
    member content : ::Array(AWS::Bedrock::AutomatedReasoningPolicyAnnotatedContent::Type), "content", converter: AWS::Bedrock::AutomatedReasoningPolicyAnnotatedContent::JSONArrayConverter, required: true

    # The page number where this chunk begins, if the document is divided
    # into pages.
    member page_number : ::Int32, "pageNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", page_number="
      @page_number.inspect(io)
      io << ">"
    end
  end

  # Represents a content element within an annotated chunk. This union type
  # allows for different types of content elements to be included in document
  # chunks, such as individual lines of text with their line numbers.
  module AutomatedReasoningPolicyAnnotatedContent
    module Readers
      define_variant_readers(
        {as_line, Variants::Line, AWS::Bedrock::AutomatedReasoningPolicyAnnotatedLine},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An annotated line of text from the source document, including both the
      # line number and the text content.
      class Line
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAnnotatedLine

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAnnotatedLine)
        end

        include Readers
        override_variant_reader(as_line, AWS::Bedrock::AutomatedReasoningPolicyAnnotatedLine)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAnnotatedLine.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Line | Unknown

    define_variant_factories(
      {line, Line, AWS::Bedrock::AutomatedReasoningPolicyAnnotatedLine},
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
                 when "line" then Variants::Line.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyAnnotatedContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyAnnotatedContent",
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
              in Variants::Line then "line"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyAnnotatedContent::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyAnnotatedContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyAnnotatedContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyAnnotatedContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyAnnotatedContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a single line of text from a source document, annotated with
  # its line number for precise referencing.
  class AutomatedReasoningPolicyAnnotatedLine
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The line number of this text within the source document.
    member line_number : ::Int32, "lineNumber"

    # The actual text content of this line from the source document.
    member line_text : ::String, "lineText"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " line_number="
      @line_number.inspect(io)
      io << ", line_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the various operations that can be performed on an Automated
  # Reasoning policy, including adding, updating, and deleting rules,
  # variables, and types.
  module AutomatedReasoningPolicyAnnotation
    module Readers
      define_variant_readers(
        {as_add_type, Variants::AddType, AWS::Bedrock::AutomatedReasoningPolicyAddTypeAnnotation},
        {as_update_type, Variants::UpdateType, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeAnnotation},
        {as_delete_type, Variants::DeleteType, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeAnnotation},
        {as_add_variable, Variants::AddVariable, AWS::Bedrock::AutomatedReasoningPolicyAddVariableAnnotation},
        {as_update_variable, Variants::UpdateVariable, AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableAnnotation},
        {as_delete_variable, Variants::DeleteVariable, AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableAnnotation},
        {as_add_rule, Variants::AddRule, AWS::Bedrock::AutomatedReasoningPolicyAddRuleAnnotation},
        {as_update_rule, Variants::UpdateRule, AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleAnnotation},
        {as_delete_rule, Variants::DeleteRule, AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleAnnotation},
        {as_add_rule_from_natural_language, Variants::AddRuleFromNaturalLanguage, AWS::Bedrock::AutomatedReasoningPolicyAddRuleFromNaturalLanguageAnnotation},
        {as_update_from_rules_feedback, Variants::UpdateFromRulesFeedback, AWS::Bedrock::AutomatedReasoningPolicyUpdateFromRuleFeedbackAnnotation},
        {as_update_from_scenario_feedback, Variants::UpdateFromScenarioFeedback, AWS::Bedrock::AutomatedReasoningPolicyUpdateFromScenarioFeedbackAnnotation},
        {as_ingest_content, Variants::IngestContent, AWS::Bedrock::AutomatedReasoningPolicyIngestContentAnnotation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An operation to add a new custom type to the policy, defining a set of
      # possible values for policy variables.
      class AddType
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddTypeAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddTypeAnnotation)
        end

        include Readers
        override_variant_reader(as_add_type, AWS::Bedrock::AutomatedReasoningPolicyAddTypeAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddTypeAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to modify an existing custom type in the policy, such as
      # changing its name, description, or allowed values.
      class UpdateType
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeAnnotation)
        end

        include Readers
        override_variant_reader(as_update_type, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to remove a custom type from the policy. The type must
      # not be referenced by any variables or rules.
      class DeleteType
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeAnnotation)
        end

        include Readers
        override_variant_reader(as_delete_type, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to add a new variable to the policy, which can be used in
      # rule expressions to represent dynamic values.
      class AddVariable
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddVariableAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddVariableAnnotation)
        end

        include Readers
        override_variant_reader(as_add_variable, AWS::Bedrock::AutomatedReasoningPolicyAddVariableAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddVariableAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to modify an existing variable in the policy, such as
      # changing its name, type, or description.
      class UpdateVariable
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableAnnotation)
        end

        include Readers
        override_variant_reader(as_update_variable, AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to remove a variable from the policy. The variable must
      # not be referenced by any rules.
      class DeleteVariable
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableAnnotation)
        end

        include Readers
        override_variant_reader(as_delete_variable, AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to add a new logical rule to the policy using formal
      # mathematical expressions.
      class AddRule
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddRuleAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddRuleAnnotation)
        end

        include Readers
        override_variant_reader(as_add_rule, AWS::Bedrock::AutomatedReasoningPolicyAddRuleAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddRuleAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to modify an existing rule in the policy, such as
      # changing its logical expression or conditions.
      class UpdateRule
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleAnnotation)
        end

        include Readers
        override_variant_reader(as_update_rule, AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to remove a rule from the policy.
      class DeleteRule
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleAnnotation)
        end

        include Readers
        override_variant_reader(as_delete_rule, AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to add a new rule by converting natural language
      # descriptions into formal logical expressions.
      class AddRuleFromNaturalLanguage
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddRuleFromNaturalLanguageAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddRuleFromNaturalLanguageAnnotation)
        end

        include Readers
        override_variant_reader(as_add_rule_from_natural_language, AWS::Bedrock::AutomatedReasoningPolicyAddRuleFromNaturalLanguageAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddRuleFromNaturalLanguageAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to update the policy based on feedback about how specific
      # rules performed during testing or validation.
      class UpdateFromRulesFeedback
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateFromRuleFeedbackAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateFromRuleFeedbackAnnotation)
        end

        include Readers
        override_variant_reader(as_update_from_rules_feedback, AWS::Bedrock::AutomatedReasoningPolicyUpdateFromRuleFeedbackAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateFromRuleFeedbackAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to update the policy based on feedback about how it
      # performed on specific test scenarios.
      class UpdateFromScenarioFeedback
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateFromScenarioFeedbackAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateFromScenarioFeedbackAnnotation)
        end

        include Readers
        override_variant_reader(as_update_from_scenario_feedback, AWS::Bedrock::AutomatedReasoningPolicyUpdateFromScenarioFeedbackAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateFromScenarioFeedbackAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to process and incorporate new content into the policy,
      # extracting additional rules and concepts.
      class IngestContent
        getter value : AWS::Bedrock::AutomatedReasoningPolicyIngestContentAnnotation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyIngestContentAnnotation)
        end

        include Readers
        override_variant_reader(as_ingest_content, AWS::Bedrock::AutomatedReasoningPolicyIngestContentAnnotation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyIngestContentAnnotation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AddType | Variants::UpdateType | Variants::DeleteType | Variants::AddVariable | Variants::UpdateVariable | Variants::DeleteVariable | Variants::AddRule | Variants::UpdateRule | Variants::DeleteRule | Variants::AddRuleFromNaturalLanguage | Variants::UpdateFromRulesFeedback | Variants::UpdateFromScenarioFeedback | Variants::IngestContent | Unknown

    define_variant_factories(
      {add_type, AddType, AWS::Bedrock::AutomatedReasoningPolicyAddTypeAnnotation},
      {update_type, UpdateType, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeAnnotation},
      {delete_type, DeleteType, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeAnnotation},
      {add_variable, AddVariable, AWS::Bedrock::AutomatedReasoningPolicyAddVariableAnnotation},
      {update_variable, UpdateVariable, AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableAnnotation},
      {delete_variable, DeleteVariable, AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableAnnotation},
      {add_rule, AddRule, AWS::Bedrock::AutomatedReasoningPolicyAddRuleAnnotation},
      {update_rule, UpdateRule, AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleAnnotation},
      {delete_rule, DeleteRule, AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleAnnotation},
      {add_rule_from_natural_language, AddRuleFromNaturalLanguage, AWS::Bedrock::AutomatedReasoningPolicyAddRuleFromNaturalLanguageAnnotation},
      {update_from_rules_feedback, UpdateFromRulesFeedback, AWS::Bedrock::AutomatedReasoningPolicyUpdateFromRuleFeedbackAnnotation},
      {update_from_scenario_feedback, UpdateFromScenarioFeedback, AWS::Bedrock::AutomatedReasoningPolicyUpdateFromScenarioFeedbackAnnotation},
      {ingest_content, IngestContent, AWS::Bedrock::AutomatedReasoningPolicyIngestContentAnnotation},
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
                 when "addType"                    then Variants::AddType.new(pull)
                 when "updateType"                 then Variants::UpdateType.new(pull)
                 when "deleteType"                 then Variants::DeleteType.new(pull)
                 when "addVariable"                then Variants::AddVariable.new(pull)
                 when "updateVariable"             then Variants::UpdateVariable.new(pull)
                 when "deleteVariable"             then Variants::DeleteVariable.new(pull)
                 when "addRule"                    then Variants::AddRule.new(pull)
                 when "updateRule"                 then Variants::UpdateRule.new(pull)
                 when "deleteRule"                 then Variants::DeleteRule.new(pull)
                 when "addRuleFromNaturalLanguage" then Variants::AddRuleFromNaturalLanguage.new(pull)
                 when "updateFromRulesFeedback"    then Variants::UpdateFromRulesFeedback.new(pull)
                 when "updateFromScenarioFeedback" then Variants::UpdateFromScenarioFeedback.new(pull)
                 when "ingestContent"              then Variants::IngestContent.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyAnnotation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyAnnotation",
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
              in Variants::AddType                    then "addType"
              in Variants::UpdateType                 then "updateType"
              in Variants::DeleteType                 then "deleteType"
              in Variants::AddVariable                then "addVariable"
              in Variants::UpdateVariable             then "updateVariable"
              in Variants::DeleteVariable             then "deleteVariable"
              in Variants::AddRule                    then "addRule"
              in Variants::UpdateRule                 then "updateRule"
              in Variants::DeleteRule                 then "deleteRule"
              in Variants::AddRuleFromNaturalLanguage then "addRuleFromNaturalLanguage"
              in Variants::UpdateFromRulesFeedback    then "updateFromRulesFeedback"
              in Variants::UpdateFromScenarioFeedback then "updateFromScenarioFeedback"
              in Variants::IngestContent              then "ingestContent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyAnnotation::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyAnnotation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyAnnotation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyAnnotation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyAnnotation.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyAnnotationStatus, AutomatedReasoningPolicyAnnotationStatus,
    {Applied, "APPLIED", ""},
    {Failed, "FAILED", ""},
  )

  # Represents a single, indivisible statement extracted from a source
  # document. Atomic statements are the fundamental units used to ground
  # policy rules and variables to their source material.
  class AutomatedReasoningPolicyAtomicStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for this atomic statement within the fidelity
    # report.
    member id : ::String, "id", required: true

    # **Required.**
    # The actual text content of the atomic statement as extracted from the
    # source document.
    member text : ::String, "text", required: true

    # **Required.**
    # Information about where this statement appears in the source document,
    # including line numbers.
    member location : AWS::Bedrock::AutomatedReasoningPolicyStatementLocation, "location", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", location="
      @location.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyBuildDocumentContentType, AutomatedReasoningPolicyBuildDocumentContentType,
    {Pdf, "pdf", ""},
    {Text, "txt", ""},
  )

  # Contains detailed logging information about the policy build process,
  # including steps taken, decisions made, and any issues encountered.
  class AutomatedReasoningPolicyBuildLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of log entries documenting each step in the policy build
    # process, including timestamps, status, and detailed messages.
    member entries : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildLogEntry), "entries", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a single entry in the policy build log, containing
  # information about a specific step or event in the build process.
  class AutomatedReasoningPolicyBuildLogEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The annotation or operation that was being processed when this log
    # entry was created.
    member annotation_ : AWS::Bedrock::AutomatedReasoningPolicyAnnotation::Type, "annotation", converter: AWS::Bedrock::AutomatedReasoningPolicyAnnotation, required: true

    # **Required.**
    # The status of the build step (e.g., SUCCESS, FAILED, IN_PROGRESS).
    member status : (AWS::Bedrock::AutomatedReasoningPolicyAnnotationStatus | ::String), "status", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyAnnotationStatus, required: true

    # **Required.**
    # Detailed information about the specific build steps that were
    # executed, including any sub-operations or transformations.
    member build_steps : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildStep), "buildSteps", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " annotation_="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", build_steps="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyBuildMessageType, AutomatedReasoningPolicyBuildMessageType,
    {Info, "INFO", ""},
    {Warning, "WARNING", ""},
    {Error, "ERROR", ""},
  )

  # A catalog of all artifacts produced by a build workflow, providing a
  # comprehensive list of available assets including their types and
  # identifiers.
  class AutomatedReasoningPolicyBuildResultAssetManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of asset entries in the manifest, each describing an
    # available artifact that can be retrieved.
    member entries : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetManifestEntry), "entries", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a single entry in the asset manifest, describing one artifact
  # produced by the build workflow.
  class AutomatedReasoningPolicyBuildResultAssetManifestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of asset (e.g., BUILD_LOG, QUALITY_REPORT, POLICY_DEFINITION,
    # GENERATED_TEST_CASES, POLICY_SCENARIOS, FIDELITY_REPORT,
    # ASSET_MANIFEST, SOURCE_DOCUMENT).
    member asset_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetType | ::String), "assetType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildResultAssetType, required: true

    # A human-readable name for the asset, if applicable. This helps
    # identify specific documents or reports within the workflow results.
    member asset_name : ::String, "assetName"

    # A unique identifier for the asset, if applicable. Use this ID when
    # requesting specific assets through the API.
    member asset_id : ::String, "assetId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " asset_type="
      @asset_type.inspect(io)
      io << ", asset_name="
      io << "[REDACTED]"
      io << ", asset_id="
      @asset_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetType, AutomatedReasoningPolicyBuildResultAssetType,
    {BuildLog, "BUILD_LOG", ""},
    {QualityReport, "QUALITY_REPORT", ""},
    {PolicyDefinition, "POLICY_DEFINITION", ""},
    {GeneratedTestCases, "GENERATED_TEST_CASES", ""},
    {PolicyScenarios, "POLICY_SCENARIOS", ""},
    {FidelityReport, "FIDELITY_REPORT", ""},
    {AssetManifest, "ASSET_MANIFEST", ""},
    {SourceDocument, "SOURCE_DOCUMENT", ""},
  )

  # Contains the various assets generated during a policy build workflow,
  # including logs, quality reports, test cases, and the final policy
  # definition.
  module AutomatedReasoningPolicyBuildResultAssets
    module Readers
      define_variant_readers(
        {as_policy_definition, Variants::PolicyDefinition, AWS::Bedrock::AutomatedReasoningPolicyDefinition},
        {as_quality_report, Variants::QualityReport, AWS::Bedrock::AutomatedReasoningPolicyDefinitionQualityReport},
        {as_build_log, Variants::BuildLog, AWS::Bedrock::AutomatedReasoningPolicyBuildLog},
        {as_generated_test_cases, Variants::GeneratedTestCases, AWS::Bedrock::AutomatedReasoningPolicyGeneratedTestCases},
        {as_policy_scenarios, Variants::PolicyScenarios, AWS::Bedrock::AutomatedReasoningPolicyScenarios},
        {as_asset_manifest, Variants::AssetManifest, AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetManifest},
        {as_document, Variants::Document, AWS::Bedrock::AutomatedReasoningPolicySourceDocument},
        {as_fidelity_report, Variants::FidelityReport, AWS::Bedrock::AutomatedReasoningPolicyFidelityReport},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The complete policy definition generated by the build workflow,
      # containing all rules, variables, and custom types extracted from the
      # source documents.
      class PolicyDefinition
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDefinition

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDefinition)
        end

        include Readers
        override_variant_reader(as_policy_definition, AWS::Bedrock::AutomatedReasoningPolicyDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A comprehensive report analyzing the quality of the generated policy,
      # including metrics about rule coverage, potential conflicts, and unused
      # elements.
      class QualityReport
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionQualityReport

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionQualityReport)
        end

        include Readers
        override_variant_reader(as_quality_report, AWS::Bedrock::AutomatedReasoningPolicyDefinitionQualityReport)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDefinitionQualityReport.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The complete build log containing detailed information about each step
      # in the policy generation process.
      class BuildLog
        getter value : AWS::Bedrock::AutomatedReasoningPolicyBuildLog

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyBuildLog)
        end

        include Readers
        override_variant_reader(as_build_log, AWS::Bedrock::AutomatedReasoningPolicyBuildLog)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyBuildLog.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A comprehensive test suite generated by the build workflow, providing
      # validation capabilities for automated reasoning policies.
      class GeneratedTestCases
        getter value : AWS::Bedrock::AutomatedReasoningPolicyGeneratedTestCases

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyGeneratedTestCases)
        end

        include Readers
        override_variant_reader(as_generated_test_cases, AWS::Bedrock::AutomatedReasoningPolicyGeneratedTestCases)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyGeneratedTestCases.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An entity encompassing all the policy scenarios generated by the build
      # workflow, which can be used to validate an Automated Reasoning policy.
      class PolicyScenarios
        getter value : AWS::Bedrock::AutomatedReasoningPolicyScenarios

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyScenarios)
        end

        include Readers
        override_variant_reader(as_policy_scenarios, AWS::Bedrock::AutomatedReasoningPolicyScenarios)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyScenarios.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A manifest listing all available artifacts produced by the build
      # workflow. This provides a catalog of all assets that can be retrieved,
      # including their types, names, and identifiers.
      class AssetManifest
        getter value : AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetManifest

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetManifest)
        end

        include Readers
        override_variant_reader(as_asset_manifest, AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetManifest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetManifest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A source document that was used as input during the build workflow.
      # This allows you to retrieve the original documents that were processed
      # to generate the policy.
      class Document
        getter value : AWS::Bedrock::AutomatedReasoningPolicySourceDocument

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicySourceDocument)
        end

        include Readers
        override_variant_reader(as_document, AWS::Bedrock::AutomatedReasoningPolicySourceDocument)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicySourceDocument.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A comprehensive fidelity report that measures how accurately the
      # generated policy represents the source documents. The report includes
      # coverage and accuracy scores, along with detailed grounding
      # information for rules and variables.
      class FidelityReport
        getter value : AWS::Bedrock::AutomatedReasoningPolicyFidelityReport

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyFidelityReport)
        end

        include Readers
        override_variant_reader(as_fidelity_report, AWS::Bedrock::AutomatedReasoningPolicyFidelityReport)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyFidelityReport.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PolicyDefinition | Variants::QualityReport | Variants::BuildLog | Variants::GeneratedTestCases | Variants::PolicyScenarios | Variants::AssetManifest | Variants::Document | Variants::FidelityReport | Unknown

    define_variant_factories(
      {policy_definition, PolicyDefinition, AWS::Bedrock::AutomatedReasoningPolicyDefinition},
      {quality_report, QualityReport, AWS::Bedrock::AutomatedReasoningPolicyDefinitionQualityReport},
      {build_log, BuildLog, AWS::Bedrock::AutomatedReasoningPolicyBuildLog},
      {generated_test_cases, GeneratedTestCases, AWS::Bedrock::AutomatedReasoningPolicyGeneratedTestCases},
      {policy_scenarios, PolicyScenarios, AWS::Bedrock::AutomatedReasoningPolicyScenarios},
      {asset_manifest, AssetManifest, AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetManifest},
      {document, Document, AWS::Bedrock::AutomatedReasoningPolicySourceDocument},
      {fidelity_report, FidelityReport, AWS::Bedrock::AutomatedReasoningPolicyFidelityReport},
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
                 when "policyDefinition"   then Variants::PolicyDefinition.new(pull)
                 when "qualityReport"      then Variants::QualityReport.new(pull)
                 when "buildLog"           then Variants::BuildLog.new(pull)
                 when "generatedTestCases" then Variants::GeneratedTestCases.new(pull)
                 when "policyScenarios"    then Variants::PolicyScenarios.new(pull)
                 when "assetManifest"      then Variants::AssetManifest.new(pull)
                 when "document"           then Variants::Document.new(pull)
                 when "fidelityReport"     then Variants::FidelityReport.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyBuildResultAssets",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyBuildResultAssets",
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
              in Variants::PolicyDefinition   then "policyDefinition"
              in Variants::QualityReport      then "qualityReport"
              in Variants::BuildLog           then "buildLog"
              in Variants::GeneratedTestCases then "generatedTestCases"
              in Variants::PolicyScenarios    then "policyScenarios"
              in Variants::AssetManifest      then "assetManifest"
              in Variants::Document           then "document"
              in Variants::FidelityReport     then "fidelityReport"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyBuildResultAssets::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssets.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssets.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssets.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssets.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a single step in the policy build process, containing context
  # about what was being processed and any messages or results.
  class AutomatedReasoningPolicyBuildStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contextual information about what was being processed during this
    # build step, such as the type of operation or the source material being
    # analyzed.
    member context : AWS::Bedrock::AutomatedReasoningPolicyBuildStepContext::Type, "context", converter: AWS::Bedrock::AutomatedReasoningPolicyBuildStepContext, required: true

    # **Required.**
    # A list of messages generated during this build step, including
    # informational messages, warnings, and error details.
    member messages : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildStepMessage), "messages", required: true

    # Reference to the previous element or step in the build process,
    # helping to trace the sequence of operations.
    member prior_element : AWS::Bedrock::AutomatedReasoningPolicyDefinitionElement::Type, "priorElement", converter: AWS::Bedrock::AutomatedReasoningPolicyDefinitionElement

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " context="
      io << "[REDACTED]"
      io << ", messages="
      @messages.inspect(io)
      io << ", prior_element="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides context about what type of operation was being performed during a
  # build step.
  module AutomatedReasoningPolicyBuildStepContext
    module Readers
      define_variant_readers(
        {as_planning, Variants::Planning, AWS::Bedrock::AutomatedReasoningPolicyPlanning},
        {as_mutation, Variants::Mutation, AWS::Bedrock::AutomatedReasoningPolicyMutation::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indicates that this build step was part of the planning phase, where
      # the system determines what operations to perform.
      class Planning
        getter value : AWS::Bedrock::AutomatedReasoningPolicyPlanning

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyPlanning)
        end

        include Readers
        override_variant_reader(as_planning, AWS::Bedrock::AutomatedReasoningPolicyPlanning)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyPlanning.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that this build step involved modifying the policy
      # structure, such as adding or updating rules, variables, or types.
      class Mutation
        getter value : AWS::Bedrock::AutomatedReasoningPolicyMutation::Type

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyMutation::Type)
        end

        include Readers
        override_variant_reader(as_mutation, AWS::Bedrock::AutomatedReasoningPolicyMutation::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyMutation.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::AutomatedReasoningPolicyMutation.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Planning | Variants::Mutation | Unknown

    define_variant_factories(
      {planning, Planning, AWS::Bedrock::AutomatedReasoningPolicyPlanning},
      {mutation, Mutation, AWS::Bedrock::AutomatedReasoningPolicyMutation::Type},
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
                 when "planning" then Variants::Planning.new(pull)
                 when "mutation" then Variants::Mutation.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyBuildStepContext",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyBuildStepContext",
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
              in Variants::Planning then "planning"
              in Variants::Mutation then "mutation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyBuildStepContext::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyBuildStepContext.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyBuildStepContext.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyBuildStepContext.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyBuildStepContext.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a message generated during a build step, providing
  # information about what happened or any issues encountered.
  class AutomatedReasoningPolicyBuildStepMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content of the message, describing what occurred during the build
    # step.
    member message : ::String, "message", required: true

    # **Required.**
    # The type of message (e.g., INFO, WARNING, ERROR) indicating its
    # severity and purpose.
    member message_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildMessageType | ::String), "messageType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildMessageType, required: true

    define_shape_methods
  end

  # Represents a source document used in the policy build workflow,
  # containing the content and metadata needed for policy generation.
  class AutomatedReasoningPolicyBuildWorkflowDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The actual content of the source document that will be analyzed to
    # extract policy rules and concepts.
    member document : ::Bytes, "document", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The MIME type of the document content (e.g., text/plain,
    # application/pdf, text/markdown).
    member document_content_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildDocumentContentType | ::String), "documentContentType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildDocumentContentType, required: true

    # **Required.**
    # A descriptive name for the document that helps identify its purpose
    # and content.
    member document_name : ::String, "documentName", required: true

    # A detailed description of the document's content and how it should be
    # used in the policy generation process.
    member document_description : ::String, "documentDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document="
      io << "[REDACTED]"
      io << ", document_content_type="
      @document_content_type.inspect(io)
      io << ", document_name="
      io << "[REDACTED]"
      io << ", document_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains content and instructions for repairing or improving an existing
  # Automated Reasoning policy.
  class AutomatedReasoningPolicyBuildWorkflowRepairContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specific annotations or modifications to apply during the policy
    # repair process, such as rule corrections or variable updates.
    member annotations : ::Array(AWS::Bedrock::AutomatedReasoningPolicyAnnotation::Type), "annotations", converter: AWS::Bedrock::AutomatedReasoningPolicyAnnotation::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " annotations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines the source content for a policy build workflow, which can
  # include documents, repair instructions, or other input materials.
  class AutomatedReasoningPolicyBuildWorkflowSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An existing policy definition that serves as the starting point for
    # the build workflow, typically used in policy repair or update
    # scenarios.
    member policy_definition : AWS::Bedrock::AutomatedReasoningPolicyDefinition, "policyDefinition"

    # The actual content to be processed in the build workflow, such as
    # documents to analyze or repair instructions to apply.
    member workflow_content : AWS::Bedrock::AutomatedReasoningPolicyWorkflowTypeContent::Type, "workflowContent", converter: AWS::Bedrock::AutomatedReasoningPolicyWorkflowTypeContent

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_definition="
      io << "[REDACTED]"
      io << ", workflow_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowStatus, AutomatedReasoningPolicyBuildWorkflowStatus,
    {Scheduled, "SCHEDULED", ""},
    {CancelRequested, "CANCEL_REQUESTED", ""},
    {Preprocessing, "PREPROCESSING", ""},
    {Building, "BUILDING", ""},
    {Testing, "TESTING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Provides a summary of a policy build workflow, including its current
  # status, timing information, and key identifiers.
  class AutomatedReasoningPolicyBuildWorkflowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy
    # associated with this build workflow.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The unique identifier of the build workflow.
    member build_workflow_id : ::String, "buildWorkflowId", required: true

    # **Required.**
    # The current status of the build workflow (e.g., RUNNING, COMPLETED,
    # FAILED, CANCELLED).
    member status : (AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowStatus | ::String), "status", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildWorkflowStatus, required: true

    # **Required.**
    # The type of build workflow (e.g., DOCUMENT_INGESTION, POLICY_REPAIR).
    member build_workflow_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowType | ::String), "buildWorkflowType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildWorkflowType, required: true

    # **Required.**
    # The timestamp when the build workflow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the build workflow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowType, AutomatedReasoningPolicyBuildWorkflowType,
    {IngestContent, "INGEST_CONTENT", ""},
    {RefinePolicy, "REFINE_POLICY", ""},
    {ImportPolicy, "IMPORT_POLICY", ""},
    {GenerateFidelityReport, "GENERATE_FIDELITY_REPORT", ""},
    {GeneratePolicyScenarios, "GENERATE_POLICY_SCENARIOS", ""},
    {ResolvePolicyAmbiguities, "RESOLVE_POLICY_AMBIGUITIES", ""},
    {IterativelyRefinePolicy, "ITERATIVELY_REFINE_POLICY", ""},
  )

  # Contains the formal logic rules, variables, and custom variable types
  # that define an Automated Reasoning policy. The policy definition
  # specifies the constraints used to validate foundation model responses
  # for accuracy and logical consistency.
  class AutomatedReasoningPolicyDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The version of the policy definition format.
    member version : ::String, "version", default: "1"

    # The custom user-defined vairable types used in the policy. Types are
    # enum-based variable types that provide additional context beyond the
    # predefined variable types.
    member types : ::Array(AWS::Bedrock::AutomatedReasoningPolicyDefinitionType), "types"

    # The formal logic rules extracted from the source document. Rules
    # define the logical constraints that determine whether model responses
    # are valid, invalid, or satisfiable.
    member rules : ::Array(AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule), "rules"

    # The variables that represent concepts in the policy. Variables can
    # have values assigned when translating natural language into formal
    # logic. Their descriptions are crucial for accurate translation.
    member variables : ::Array(AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable), "variables"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " version="
      @version.inspect(io)
      io << ", types="
      io << "[REDACTED]"
      io << ", rules="
      io << "[REDACTED]"
      io << ", variables="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a single element in an Automated Reasoning policy definition,
  # such as a rule, variable, or type definition.
  module AutomatedReasoningPolicyDefinitionElement
    module Readers
      define_variant_readers(
        {as_policy_definition_variable, Variants::PolicyDefinitionVariable, AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable},
        {as_policy_definition_type, Variants::PolicyDefinitionType, AWS::Bedrock::AutomatedReasoningPolicyDefinitionType},
        {as_policy_definition_rule, Variants::PolicyDefinitionRule, AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A variable element within the policy definition that represents a
      # concept used in logical expressions and rules.
      class PolicyDefinitionVariable
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable)
        end

        include Readers
        override_variant_reader(as_policy_definition_variable, AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A custom type element within the policy definition that defines a set
      # of possible values for variables.
      class PolicyDefinitionType
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionType

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionType)
        end

        include Readers
        override_variant_reader(as_policy_definition_type, AWS::Bedrock::AutomatedReasoningPolicyDefinitionType)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDefinitionType.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A rule element within the policy definition that contains a formal
      # logical expression used for validation.
      class PolicyDefinitionRule
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule)
        end

        include Readers
        override_variant_reader(as_policy_definition_rule, AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PolicyDefinitionVariable | Variants::PolicyDefinitionType | Variants::PolicyDefinitionRule | Unknown

    define_variant_factories(
      {policy_definition_variable, PolicyDefinitionVariable, AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable},
      {policy_definition_type, PolicyDefinitionType, AWS::Bedrock::AutomatedReasoningPolicyDefinitionType},
      {policy_definition_rule, PolicyDefinitionRule, AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule},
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
                 when "policyDefinitionVariable" then Variants::PolicyDefinitionVariable.new(pull)
                 when "policyDefinitionType"     then Variants::PolicyDefinitionType.new(pull)
                 when "policyDefinitionRule"     then Variants::PolicyDefinitionRule.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyDefinitionElement",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyDefinitionElement",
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
              in Variants::PolicyDefinitionVariable then "policyDefinitionVariable"
              in Variants::PolicyDefinitionType     then "policyDefinitionType"
              in Variants::PolicyDefinitionRule     then "policyDefinitionRule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyDefinitionElement::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyDefinitionElement.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyDefinitionElement.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyDefinitionElement.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyDefinitionElement.to_json(__v, json) } }
        end
      end
    end
  end

  # Provides a comprehensive analysis of the quality and completeness of an
  # Automated Reasoning policy definition, highlighting potential issues and
  # optimization opportunities.
  class AutomatedReasoningPolicyDefinitionQualityReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of custom types defined in the policy.
    member type_count : ::Int32, "typeCount", required: true

    # **Required.**
    # The total number of variables defined in the policy.
    member variable_count : ::Int32, "variableCount", required: true

    # **Required.**
    # The total number of rules defined in the policy.
    member rule_count : ::Int32, "ruleCount", required: true

    # **Required.**
    # A list of custom types that are defined but not referenced by any
    # variables or rules, suggesting they may be unnecessary.
    member unused_types : ::Array(::String), "unusedTypes", required: true

    # **Required.**
    # A list of type values that are defined but never used in any rules,
    # indicating potential cleanup opportunities.
    member unused_type_values : ::Array(AWS::Bedrock::AutomatedReasoningPolicyDefinitionTypeValuePair), "unusedTypeValues", required: true

    # **Required.**
    # A list of variables that are defined but not referenced by any rules,
    # suggesting they may be unnecessary.
    member unused_variables : ::Array(::String), "unusedVariables", required: true

    # **Required.**
    # A list of rules that may conflict with each other, potentially leading
    # to inconsistent policy behavior.
    member conflicting_rules : ::Array(::String), "conflictingRules", required: true

    # **Required.**
    # Groups of rules that operate on completely separate sets of variables,
    # indicating the policy may be addressing multiple unrelated concerns.
    member disjoint_rule_sets : ::Array(AWS::Bedrock::AutomatedReasoningPolicyDisjointRuleSet), "disjointRuleSets", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_count="
      @type_count.inspect(io)
      io << ", variable_count="
      @variable_count.inspect(io)
      io << ", rule_count="
      @rule_count.inspect(io)
      io << ", unused_types="
      io << "[REDACTED]"
      io << ", unused_type_values="
      io << "[REDACTED]"
      io << ", unused_variables="
      io << "[REDACTED]"
      io << ", conflicting_rules="
      @conflicting_rules.inspect(io)
      io << ", disjoint_rule_sets="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a formal logic rule in an Automated Reasoning policy. For
  # example, rules can be expressed as if-then statements that define
  # logical constraints.
  class AutomatedReasoningPolicyDefinitionRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the rule within the policy.
    member id : ::String, "id", required: true

    # **Required.**
    # The formal logic expression of the rule.
    member expression : ::String, "expression", required: true

    # The human-readable form of the rule expression, often in natural
    # language or simplified notation.
    member alternate_expression : ::String, "alternateExpression"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", alternate_expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a custom user-defined viarble type in an Automated Reasoning
  # policy. Types are enum-based and provide additional context beyond
  # predefined variable types.
  class AutomatedReasoningPolicyDefinitionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom type.
    member name : ::String, "name", required: true

    # **Required.**
    # The possible values for this enum-based type, each with its own
    # description.
    member values : ::Array(AWS::Bedrock::AutomatedReasoningPolicyDefinitionTypeValue), "values", required: true

    # The description of what the custom type represents.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", values="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a single value within a custom type definition, including its
  # identifier and description.
  class AutomatedReasoningPolicyDefinitionTypeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The actual value or identifier for this type value.
    member value : ::String, "value", required: true

    # A human-readable description explaining what this type value
    # represents and when it should be used.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      @value.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Associates a type name with a specific value name, used for referencing
  # type values in rules and other policy elements.
  class AutomatedReasoningPolicyDefinitionTypeValuePair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the custom type that contains the referenced value.
    member type_name : ::String, "typeName", required: true

    # **Required.**
    # The name of the specific value within the type.
    member value_name : ::String, "valueName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_name="
      io << "[REDACTED]"
      io << ", value_name="
      @value_name.inspect(io)
      io << ">"
    end
  end

  # Represents a variable in an Automated Reasoning policy. Variables
  # represent concepts that can have values assigned during natural language
  # translation.
  class AutomatedReasoningPolicyDefinitionVariable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the variable. Use descriptive names that clearly indicate
    # the concept being represented.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the variable. Valid types include bool, int, real,
    # enum, and custom types that you can provide.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The description of the variable that explains what it represents and
    # how users might refer to it. Clear and comprehensive descriptions are
    # essential for accurate natural language translation.
    member description : ::String, "description", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for removing a rule from an Automated Reasoning policy.
  class AutomatedReasoningPolicyDeleteRuleAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the rule to delete from the policy.
    member rule_id : ::String, "ruleId", required: true

    define_shape_methods
  end

  # A mutation operation that removes a rule from the policy definition
  # during the build process.
  class AutomatedReasoningPolicyDeleteRuleMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the rule to delete.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # An annotation for removing a custom type from an Automated Reasoning
  # policy.
  class AutomatedReasoningPolicyDeleteTypeAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom type to delete from the policy. The type must
    # not be referenced by any variables or rules.
    member name : ::String, "name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that removes a custom type from the policy
  # definition during the build process.
  class AutomatedReasoningPolicyDeleteTypeMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the custom type to delete.
    member name : ::String, "name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a value to be removed from an existing custom type in the
  # policy.
  class AutomatedReasoningPolicyDeleteTypeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier or name of the value to remove from the type.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # An annotation for removing a variable from an Automated Reasoning
  # policy.
  class AutomatedReasoningPolicyDeleteVariableAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the variable to delete from the policy. The variable must
    # not be referenced by any rules.
    member name : ::String, "name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that removes a variable from the policy definition
  # during the build process.
  class AutomatedReasoningPolicyDeleteVariableMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the variable to delete.
    member name : ::String, "name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a set of rules that operate on completely separate variables,
  # indicating they address different concerns or domains within the policy.
  class AutomatedReasoningPolicyDisjointRuleSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The set of variables that are used by the rules in this disjoint set.
    member variables : ::Array(::String), "variables", required: true

    # **Required.**
    # The list of rules that form this disjoint set, all operating on the
    # same set of variables.
    member rules : ::Array(::String), "rules", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " variables="
      io << "[REDACTED]"
      io << ", rules="
      @rules.inspect(io)
      io << ">"
    end
  end

  # A comprehensive analysis report that measures how accurately a generated
  # policy represents the source documents. The report includes coverage and
  # accuracy scores, detailed grounding information linking policy elements
  # to source statements, and annotated document content.
  class AutomatedReasoningPolicyFidelityReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A score from 0.0 to 1.0 indicating how well the policy covers the
    # statements in the source documents. A higher score means more of the
    # source content is represented in the policy.
    member coverage_score : ::Float64, "coverageScore", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # A score from 0.0 to 1.0 indicating how accurate the policy rules are
    # relative to the source documents. A higher score means the policy
    # rules more faithfully represent the source material.
    member accuracy_score : ::Float64, "accuracyScore", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # A mapping from rule identifiers to detailed fidelity reports for each
    # rule, showing which source statements ground each rule and how
    # accurate it is.
    member rule_reports : ::Hash(::String, AWS::Bedrock::AutomatedReasoningPolicyRuleReport), "ruleReports", required: true

    # **Required.**
    # A mapping from variable names to detailed fidelity reports for each
    # variable, showing which source statements ground each variable and how
    # accurate it is.
    member variable_reports : ::Hash(::String, AWS::Bedrock::AutomatedReasoningPolicyVariableReport), "variableReports", required: true

    # **Required.**
    # A list of source documents with their content broken down into atomic
    # statements and annotated with line numbers for precise referencing.
    member document_sources : ::Array(AWS::Bedrock::AutomatedReasoningPolicyReportSourceDocument), "documentSources", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " coverage_score="
      @coverage_score.inspect(io)
      io << ", accuracy_score="
      @accuracy_score.inspect(io)
      io << ", rule_reports="
      io << "[REDACTED]"
      io << ", variable_reports="
      io << "[REDACTED]"
      io << ", document_sources="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for generating a fidelity report, which can either analyze
  # new documents or update an existing fidelity report with a new policy
  # definition.
  module AutomatedReasoningPolicyGenerateFidelityReportContent
    module Readers
      define_variant_readers(
        {as_documents, Variants::Documents, ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Source documents to analyze for generating a new fidelity report. The
      # documents will be processed to create atomic statements and grounding
      # information.
      class Documents
        getter value : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument)

        def initialize(@value : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument))
        end

        include Readers
        override_variant_reader(as_documents, ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument
          pull.read_array { arr << AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Documents | Unknown

    define_variant_factories(
      {documents, Documents, ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument)},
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
                 when "documents" then Variants::Documents.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyGenerateFidelityReportContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyGenerateFidelityReportContent",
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
              in Variants::Documents then "documents"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a generated test case, consisting of query content, guard
  # content, and expected results.
  class AutomatedReasoningPolicyGeneratedTestCase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input query or prompt that generated the content. This provides
    # context for the validation.
    member query_content : ::String, "queryContent", required: true

    # **Required.**
    # The output content that's validated by the Automated Reasoning policy.
    # This represents the foundation model response that will be checked for
    # accuracy.
    member guard_content : ::String, "guardContent", required: true

    # **Required.**
    # The expected results of the generated test case. Possible values
    # include:
    #
    # - `VALID` - The claims are true. The claims are implied by the
    #   premises and the Automated Reasoning policy. Given the Automated
    #   Reasoning policy and premises, it is not possible for these claims
    #   to be false. In other words, there are no alternative answers that
    #   are true that contradict the claims.
    # - `INVALID` - The claims are false. The claims are not implied by the
    #   premises and Automated Reasoning policy. Furthermore, there exists
    #   different claims that are consistent with the premises and Automated
    #   Reasoning policy.
    # - `SATISFIABLE` - The claims can be true or false. It depends on what
    #   assumptions are made for the claim to be implied from the premises
    #   and Automated Reasoning policy rules. In this situation, different
    #   assumptions can make input claims false and alternative claims true.
    # - `IMPOSSIBLE` - Automated Reasoning can’t make a statement about
    #   the claims. This can happen if the premises are logically incorrect,
    #   or if there is a conflict within the Automated Reasoning policy
    #   itself.
    member expected_aggregated_findings_result : (AWS::Bedrock::AutomatedReasoningCheckResult | ::String), "expectedAggregatedFindingsResult", converter: AWS::Bedrock::Converters::AutomatedReasoningCheckResult, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_content="
      io << "[REDACTED]"
      io << ", guard_content="
      io << "[REDACTED]"
      io << ", expected_aggregated_findings_result="
      @expected_aggregated_findings_result.inspect(io)
      io << ">"
    end
  end

  # Contains a comprehensive test suite generated by the build workflow,
  # providing validation capabilities for automated reasoning policies.
  class AutomatedReasoningPolicyGeneratedTestCases
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents a collection of generated test cases.
    member generated_test_cases : ::Array(AWS::Bedrock::AutomatedReasoningPolicyGeneratedTestCase), "generatedTestCases", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " generated_test_cases="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for processing and incorporating new content into an
  # Automated Reasoning policy.
  class AutomatedReasoningPolicyIngestContentAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new content to be analyzed and incorporated into the policy, such
    # as additional documents or rule descriptions.
    member content : ::String, "content", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for an iterative policy refinement workflow, including
  # source documents to process and optional feedback to guide the
  # refinement.
  class AutomatedReasoningPolicyIterativeRefinementContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Source documents used for iterative policy refinement. These documents
    # provide context for refining the policy definition.
    member documents : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument), "documents", required: true

    # Optional feedback to guide the iterative refinement workflow. Provide
    # specific instructions or constraints for policy refinement.
    member feedback : ::String, "feedback"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " documents="
      io << "[REDACTED]"
      io << ", feedback="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A container for various mutation operations that can be applied to an
  # Automated Reasoning policy, including adding, updating, and deleting
  # policy elements.
  module AutomatedReasoningPolicyMutation
    module Readers
      define_variant_readers(
        {as_add_type, Variants::AddType, AWS::Bedrock::AutomatedReasoningPolicyAddTypeMutation},
        {as_update_type, Variants::UpdateType, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeMutation},
        {as_delete_type, Variants::DeleteType, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeMutation},
        {as_add_variable, Variants::AddVariable, AWS::Bedrock::AutomatedReasoningPolicyAddVariableMutation},
        {as_update_variable, Variants::UpdateVariable, AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableMutation},
        {as_delete_variable, Variants::DeleteVariable, AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableMutation},
        {as_add_rule, Variants::AddRule, AWS::Bedrock::AutomatedReasoningPolicyAddRuleMutation},
        {as_update_rule, Variants::UpdateRule, AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleMutation},
        {as_delete_rule, Variants::DeleteRule, AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleMutation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A mutation to add a new custom type to the policy.
      class AddType
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddTypeMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddTypeMutation)
        end

        include Readers
        override_variant_reader(as_add_type, AWS::Bedrock::AutomatedReasoningPolicyAddTypeMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddTypeMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to modify an existing custom type in the policy.
      class UpdateType
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeMutation)
        end

        include Readers
        override_variant_reader(as_update_type, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to remove a custom type from the policy.
      class DeleteType
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeMutation)
        end

        include Readers
        override_variant_reader(as_delete_type, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to add a new variable to the policy.
      class AddVariable
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddVariableMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddVariableMutation)
        end

        include Readers
        override_variant_reader(as_add_variable, AWS::Bedrock::AutomatedReasoningPolicyAddVariableMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddVariableMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to modify an existing variable in the policy.
      class UpdateVariable
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableMutation)
        end

        include Readers
        override_variant_reader(as_update_variable, AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to remove a variable from the policy.
      class DeleteVariable
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableMutation)
        end

        include Readers
        override_variant_reader(as_delete_variable, AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to add a new rule to the policy.
      class AddRule
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddRuleMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddRuleMutation)
        end

        include Readers
        override_variant_reader(as_add_rule, AWS::Bedrock::AutomatedReasoningPolicyAddRuleMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddRuleMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to modify an existing rule in the policy.
      class UpdateRule
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleMutation)
        end

        include Readers
        override_variant_reader(as_update_rule, AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A mutation to remove a rule from the policy.
      class DeleteRule
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleMutation

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleMutation)
        end

        include Readers
        override_variant_reader(as_delete_rule, AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleMutation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleMutation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AddType | Variants::UpdateType | Variants::DeleteType | Variants::AddVariable | Variants::UpdateVariable | Variants::DeleteVariable | Variants::AddRule | Variants::UpdateRule | Variants::DeleteRule | Unknown

    define_variant_factories(
      {add_type, AddType, AWS::Bedrock::AutomatedReasoningPolicyAddTypeMutation},
      {update_type, UpdateType, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeMutation},
      {delete_type, DeleteType, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeMutation},
      {add_variable, AddVariable, AWS::Bedrock::AutomatedReasoningPolicyAddVariableMutation},
      {update_variable, UpdateVariable, AWS::Bedrock::AutomatedReasoningPolicyUpdateVariableMutation},
      {delete_variable, DeleteVariable, AWS::Bedrock::AutomatedReasoningPolicyDeleteVariableMutation},
      {add_rule, AddRule, AWS::Bedrock::AutomatedReasoningPolicyAddRuleMutation},
      {update_rule, UpdateRule, AWS::Bedrock::AutomatedReasoningPolicyUpdateRuleMutation},
      {delete_rule, DeleteRule, AWS::Bedrock::AutomatedReasoningPolicyDeleteRuleMutation},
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
                 when "addType"        then Variants::AddType.new(pull)
                 when "updateType"     then Variants::UpdateType.new(pull)
                 when "deleteType"     then Variants::DeleteType.new(pull)
                 when "addVariable"    then Variants::AddVariable.new(pull)
                 when "updateVariable" then Variants::UpdateVariable.new(pull)
                 when "deleteVariable" then Variants::DeleteVariable.new(pull)
                 when "addRule"        then Variants::AddRule.new(pull)
                 when "updateRule"     then Variants::UpdateRule.new(pull)
                 when "deleteRule"     then Variants::DeleteRule.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyMutation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyMutation",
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
              in Variants::AddType        then "addType"
              in Variants::UpdateType     then "updateType"
              in Variants::DeleteType     then "deleteType"
              in Variants::AddVariable    then "addVariable"
              in Variants::UpdateVariable then "updateVariable"
              in Variants::DeleteVariable then "deleteVariable"
              in Variants::AddRule        then "addRule"
              in Variants::UpdateRule     then "updateRule"
              in Variants::DeleteRule     then "deleteRule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyMutation::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyMutation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyMutation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyMutation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyMutation.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents the planning phase of policy build workflow, where the system
  # analyzes source content and determines what operations to perform.
  class AutomatedReasoningPolicyPlanning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a source document that was analyzed during fidelity report
  # generation, including the document's metadata and its content broken
  # down into atomic statements.
  class AutomatedReasoningPolicyReportSourceDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source document that was analyzed.
    member document_name : ::String, "documentName", required: true

    # **Required.**
    # A SHA-256 hash of the document content, used for verification and
    # ensuring the document hasn't changed since analysis.
    member document_hash : ::String, "documentHash", required: true

    # **Required.**
    # A unique identifier for this document within the fidelity report.
    member document_id : ::String, "documentId", required: true

    # **Required.**
    # The list of atomic statements extracted from this document,
    # representing the fundamental units of meaning used for grounding.
    member atomic_statements : ::Array(AWS::Bedrock::AutomatedReasoningPolicyAtomicStatement), "atomicStatements", required: true

    # **Required.**
    # The document's content organized into annotated chunks with line
    # number information for precise referencing.
    member document_content : ::Array(AWS::Bedrock::AutomatedReasoningPolicyAnnotatedChunk), "documentContent", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document_name="
      io << "[REDACTED]"
      io << ", document_hash="
      @document_hash.inspect(io)
      io << ", document_id="
      @document_id.inspect(io)
      io << ", atomic_statements="
      io << "[REDACTED]"
      io << ", document_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides detailed fidelity analysis for a specific policy rule,
  # including which source document statements support it and how accurate
  # the rule is.
  class AutomatedReasoningPolicyRuleReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the policy rule being analyzed in this report.
    member rule : ::String, "rule", required: true

    # References to statements from the source documents that provide the
    # basis or justification for this rule.
    member grounding_statements : ::Array(AWS::Bedrock::AutomatedReasoningPolicyStatementReference), "groundingStatements"

    # Explanations describing how the source statements support and justify
    # this specific rule.
    member grounding_justifications : ::Array(::String), "groundingJustifications"

    # A score from 0.0 to 1.0 indicating how accurately this rule represents
    # the source material.
    member accuracy_score : ::Float64, "accuracyScore", converter: AWS::JSON::Float64Converter

    # A textual explanation of the accuracy score, describing why the rule
    # received this particular accuracy rating.
    member accuracy_justification : ::String, "accuracyJustification"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule="
      @rule.inspect(io)
      io << ", grounding_statements="
      @grounding_statements.inspect(io)
      io << ", grounding_justifications="
      io << "[REDACTED]"
      io << ", accuracy_score="
      @accuracy_score.inspect(io)
      io << ", accuracy_justification="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a test scenario used to validate an Automated Reasoning
  # policy, including the test conditions and expected outcomes.
  class AutomatedReasoningPolicyScenario
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The logical expression or condition that defines this test scenario.
    member expression : ::String, "expression", required: true

    # **Required.**
    # An alternative way to express the same test scenario, used for
    # validation and comparison purposes.
    member alternate_expression : ::String, "alternateExpression", required: true

    # **Required.**
    # The expected outcome when this scenario is evaluated against the
    # policy (e.g., PASS, FAIL, VIOLATION).
    member expected_result : (AWS::Bedrock::AutomatedReasoningCheckResult | ::String), "expectedResult", converter: AWS::Bedrock::Converters::AutomatedReasoningCheckResult, required: true

    # **Required.**
    # The list of rule identifiers that are expected to be triggered or
    # evaluated by this test scenario.
    member rule_ids : ::Array(::String), "ruleIds", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expression="
      io << "[REDACTED]"
      io << ", alternate_expression="
      io << "[REDACTED]"
      io << ", expected_result="
      @expected_result.inspect(io)
      io << ", rule_ids="
      @rule_ids.inspect(io)
      io << ">"
    end
  end

  # Contains a comprehensive entity encompassing all the scenarios generated
  # by the build workflow, which can be used to validate an Automated
  # Reasoning policy.
  class AutomatedReasoningPolicyScenarios
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents a collection of generated policy scenarios.
    member policy_scenarios : ::Array(AWS::Bedrock::AutomatedReasoningPolicyScenario), "policyScenarios", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_scenarios="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a source document that was processed during a build workflow.
  # Contains the document content, metadata, and a hash for verification.
  class AutomatedReasoningPolicySourceDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The raw content of the source document as a binary blob.
    member document : ::Bytes, "document", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The MIME type of the document (e.g., application/pdf, text/plain).
    member document_content_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildDocumentContentType | ::String), "documentContentType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildDocumentContentType, required: true

    # **Required.**
    # The name of the source document for identification purposes.
    member document_name : ::String, "documentName", required: true

    # **Required.**
    # A SHA-256 hash of the document content, used for verification and
    # integrity checking.
    member document_hash : ::String, "documentHash", required: true

    # An optional description providing context about the document's content
    # and purpose.
    member document_description : ::String, "documentDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document="
      io << "[REDACTED]"
      io << ", document_content_type="
      @document_content_type.inspect(io)
      io << ", document_name="
      io << "[REDACTED]"
      io << ", document_hash="
      @document_hash.inspect(io)
      io << ", document_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the location of a statement within a source document using
  # line numbers.
  class AutomatedReasoningPolicyStatementLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The line numbers in the source document where this statement appears.
    member lines : ::Array(::Int32), "lines", required: true

    define_shape_methods
  end

  # References a specific atomic statement within a source document, used to
  # link policy elements back to their source material.
  class AutomatedReasoningPolicyStatementReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the document containing the referenced
    # statement.
    member document_id : ::String, "documentId", required: true

    # **Required.**
    # The unique identifier of the specific atomic statement being
    # referenced.
    member statement_id : ::String, "statementId", required: true

    define_shape_methods
  end

  # Contains summary information about an Automated Reasoning policy,
  # including metadata and timestamps.
  class AutomatedReasoningPolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the policy.
    member version : ::String, "version", required: true

    # **Required.**
    # The unique identifier of the policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The timestamp when the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the policy.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a test for validating an Automated Reasoning policy. tests
  # contain sample inputs and expected outcomes to verify policy behavior.
  class AutomatedReasoningPolicyTestCase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the test.
    member test_case_id : ::String, "testCaseId", required: true

    # **Required.**
    # The output content to be validated by the policy, typically
    # representing a foundation model response.
    member guard_content : ::String, "guardContent", required: true

    # **Required.**
    # The timestamp when the test was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the test was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The input query or prompt that generated the content. This provides
    # context for the validation.
    member query_content : ::String, "queryContent"

    # The expected result of the Automated Reasoning check for this test.
    member expected_aggregated_findings_result : (AWS::Bedrock::AutomatedReasoningCheckResult | ::String), "expectedAggregatedFindingsResult", converter: AWS::Bedrock::Converters::AutomatedReasoningCheckResult

    # The minimum confidence level for logic validation. Content meeting
    # this threshold is considered high-confidence and can be validated.
    member confidence_threshold : ::Float64, "confidenceThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_case_id="
      @test_case_id.inspect(io)
      io << ", guard_content="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", query_content="
      io << "[REDACTED]"
      io << ", expected_aggregated_findings_result="
      @expected_aggregated_findings_result.inspect(io)
      io << ", confidence_threshold="
      @confidence_threshold.inspect(io)
      io << ">"
    end
  end

  # Contains the results of testing an Automated Reasoning policy against
  # various scenarios and validation checks.
  class AutomatedReasoningPolicyTestResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The test case that was executed, including the input content, expected
    # results, and configuration parameters used during validation.
    member test_case : AWS::Bedrock::AutomatedReasoningPolicyTestCase, "testCase", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy that
    # was tested.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The overall status of the test run (e.g., COMPLETED, FAILED,
    # IN_PROGRESS).
    member test_run_status : (AWS::Bedrock::AutomatedReasoningPolicyTestRunStatus | ::String), "testRunStatus", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyTestRunStatus, required: true

    # **Required.**
    # The timestamp when the test results were last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Detailed findings from the test run, including any issues, violations,
    # or unexpected behaviors discovered.
    member test_findings : ::Array(AWS::Bedrock::AutomatedReasoningCheckFinding::Type), "testFindings", converter: AWS::Bedrock::AutomatedReasoningCheckFinding::JSONArrayConverter

    # The overall result of the test run, indicating whether the policy
    # passed or failed validation.
    member test_run_result : (AWS::Bedrock::AutomatedReasoningPolicyTestRunResult | ::String), "testRunResult", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyTestRunResult

    # A summary of all test findings, aggregated to provide an overall
    # assessment of policy quality and correctness.
    member aggregated_test_findings_result : (AWS::Bedrock::AutomatedReasoningCheckResult | ::String), "aggregatedTestFindingsResult", converter: AWS::Bedrock::Converters::AutomatedReasoningCheckResult

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_case="
      io << "[REDACTED]"
      io << ", policy_arn="
      @policy_arn.inspect(io)
      io << ", test_run_status="
      @test_run_status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", test_findings="
      io << "[REDACTED]"
      io << ", test_run_result="
      @test_run_result.inspect(io)
      io << ", aggregated_test_findings_result="
      @aggregated_test_findings_result.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyTestRunResult, AutomatedReasoningPolicyTestRunResult,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::AutomatedReasoningPolicyTestRunStatus, AutomatedReasoningPolicyTestRunStatus,
    {NotStarted, "NOT_STARTED", ""},
    {Scheduled, "SCHEDULED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # An annotation for managing values within custom types, including adding,
  # updating, or removing specific type values.
  module AutomatedReasoningPolicyTypeValueAnnotation
    module Readers
      define_variant_readers(
        {as_add_type_value, Variants::AddTypeValue, AWS::Bedrock::AutomatedReasoningPolicyAddTypeValue},
        {as_update_type_value, Variants::UpdateTypeValue, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeValue},
        {as_delete_type_value, Variants::DeleteTypeValue, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An operation to add a new value to an existing custom type.
      class AddTypeValue
        getter value : AWS::Bedrock::AutomatedReasoningPolicyAddTypeValue

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyAddTypeValue)
        end

        include Readers
        override_variant_reader(as_add_type_value, AWS::Bedrock::AutomatedReasoningPolicyAddTypeValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyAddTypeValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to modify an existing value within a custom type.
      class UpdateTypeValue
        getter value : AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeValue

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeValue)
        end

        include Readers
        override_variant_reader(as_update_type_value, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An operation to remove a value from an existing custom type.
      class DeleteTypeValue
        getter value : AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeValue

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeValue)
        end

        include Readers
        override_variant_reader(as_delete_type_value, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AddTypeValue | Variants::UpdateTypeValue | Variants::DeleteTypeValue | Unknown

    define_variant_factories(
      {add_type_value, AddTypeValue, AWS::Bedrock::AutomatedReasoningPolicyAddTypeValue},
      {update_type_value, UpdateTypeValue, AWS::Bedrock::AutomatedReasoningPolicyUpdateTypeValue},
      {delete_type_value, DeleteTypeValue, AWS::Bedrock::AutomatedReasoningPolicyDeleteTypeValue},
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
                 when "addTypeValue"    then Variants::AddTypeValue.new(pull)
                 when "updateTypeValue" then Variants::UpdateTypeValue.new(pull)
                 when "deleteTypeValue" then Variants::DeleteTypeValue.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyTypeValueAnnotation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyTypeValueAnnotation",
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
              in Variants::AddTypeValue    then "addTypeValue"
              in Variants::UpdateTypeValue then "updateTypeValue"
              in Variants::DeleteTypeValue then "deleteTypeValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyTypeValueAnnotation::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyTypeValueAnnotation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyTypeValueAnnotation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyTypeValueAnnotation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyTypeValueAnnotation.to_json(__v, json) } }
        end
      end
    end
  end

  # An annotation for updating the policy based on feedback about how
  # specific rules performed during testing or real-world usage.
  class AutomatedReasoningPolicyUpdateFromRuleFeedbackAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The feedback information about rule performance, including suggestions
    # for improvements or corrections.
    member feedback : ::String, "feedback", required: true

    # The list of rule identifiers that the feedback applies to.
    member rule_ids : ::Array(::String), "ruleIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " feedback="
      io << "[REDACTED]"
      io << ", rule_ids="
      @rule_ids.inspect(io)
      io << ">"
    end
  end

  # An annotation for updating the policy based on feedback about how it
  # performed on specific test scenarios.
  class AutomatedReasoningPolicyUpdateFromScenarioFeedbackAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The logical expression that defines the test scenario that generated
    # this feedback.
    member scenario_expression : ::String, "scenarioExpression", required: true

    # The list of rule identifiers that were involved in the scenario being
    # evaluated.
    member rule_ids : ::Array(::String), "ruleIds"

    # The feedback information about scenario performance, including any
    # issues or improvements identified.
    member feedback : ::String, "feedback"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " scenario_expression="
      io << "[REDACTED]"
      io << ", rule_ids="
      @rule_ids.inspect(io)
      io << ", feedback="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for modifying an existing rule in an Automated Reasoning
  # policy.
  class AutomatedReasoningPolicyUpdateRuleAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the rule to update.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The new formal logical expression for the rule, replacing the previous
    # expression.
    member expression : ::String, "expression", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule_id="
      @rule_id.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that modifies an existing rule in the policy
  # definition during the build process.
  class AutomatedReasoningPolicyUpdateRuleMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated rule definition containing the modified formal logical
    # expression and any changed metadata for the existing rule.
    member rule : AWS::Bedrock::AutomatedReasoningPolicyDefinitionRule, "rule", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rule="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for modifying an existing custom type in an Automated
  # Reasoning policy.
  class AutomatedReasoningPolicyUpdateTypeAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The current name of the custom type to update.
    member name : ::String, "name", required: true

    # **Required.**
    # The updated list of values for the custom type, which can include
    # additions, modifications, or removals.
    member values : ::Array(AWS::Bedrock::AutomatedReasoningPolicyTypeValueAnnotation::Type), "values", converter: AWS::Bedrock::AutomatedReasoningPolicyTypeValueAnnotation::JSONArrayConverter, required: true

    # The new name for the custom type, if you want to rename it. If not
    # provided, the name remains unchanged.
    member new_name : ::String, "newName"

    # The new description for the custom type, replacing the previous
    # description.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", values="
      io << "[REDACTED]"
      io << ", new_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that modifies an existing custom type in the policy
  # definition during the build process.
  class AutomatedReasoningPolicyUpdateTypeMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated type definition containing the modified name, description,
    # or values for the existing custom type.
    member type_ : AWS::Bedrock::AutomatedReasoningPolicyDefinitionType, "type", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a modification to a value within an existing custom type.
  class AutomatedReasoningPolicyUpdateTypeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The current identifier or name of the type value to update.
    member value : ::String, "value", required: true

    # The new identifier or name for the type value, if you want to rename
    # it.
    member new_value : ::String, "newValue"

    # The new description for the type value, replacing the previous
    # description.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      @value.inspect(io)
      io << ", new_value="
      @new_value.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An annotation for modifying an existing variable in an Automated
  # Reasoning policy.
  class AutomatedReasoningPolicyUpdateVariableAnnotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The current name of the variable to update.
    member name : ::String, "name", required: true

    # The new name for the variable, if you want to rename it. If not
    # provided, the name remains unchanged.
    member new_name : ::String, "newName"

    # The new description for the variable, replacing the previous
    # description.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", new_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A mutation operation that modifies an existing variable in the policy
  # definition during the build process.
  class AutomatedReasoningPolicyUpdateVariableMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated variable definition containing the modified name, type, or
    # description for the existing variable.
    member variable : AWS::Bedrock::AutomatedReasoningPolicyDefinitionVariable, "variable", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " variable="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides detailed fidelity analysis for a specific policy variable,
  # including which source document statements support it and how accurate
  # the variable definition is.
  class AutomatedReasoningPolicyVariableReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the policy variable being analyzed in this report.
    member policy_variable : ::String, "policyVariable", required: true

    # References to statements from the source documents that provide the
    # basis or justification for this variable.
    member grounding_statements : ::Array(AWS::Bedrock::AutomatedReasoningPolicyStatementReference), "groundingStatements"

    # Explanations describing how the source statements support and justify
    # this specific variable definition.
    member grounding_justifications : ::Array(::String), "groundingJustifications"

    # A score from 0.0 to 1.0 indicating how accurately this variable
    # represents concepts from the source material.
    member accuracy_score : ::Float64, "accuracyScore", converter: AWS::JSON::Float64Converter

    # A textual explanation of the accuracy score, describing why the
    # variable received this particular accuracy rating.
    member accuracy_justification : ::String, "accuracyJustification"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_variable="
      io << "[REDACTED]"
      io << ", grounding_statements="
      @grounding_statements.inspect(io)
      io << ", grounding_justifications="
      io << "[REDACTED]"
      io << ", accuracy_score="
      @accuracy_score.inspect(io)
      io << ", accuracy_justification="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines the content and configuration for different types of policy build
  # workflows.
  module AutomatedReasoningPolicyWorkflowTypeContent
    module Readers
      define_variant_readers(
        {as_documents, Variants::Documents, ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument)},
        {as_policy_repair_assets, Variants::PolicyRepairAssets, AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowRepairContent},
        {as_generate_fidelity_report_content, Variants::GenerateFidelityReportContent, AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent::Type},
        {as_iterative_refinement_content, Variants::IterativeRefinementContent, AWS::Bedrock::AutomatedReasoningPolicyIterativeRefinementContent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The list of documents to be processed in a document ingestion
      # workflow.
      class Documents
        getter value : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument)

        def initialize(@value : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument))
        end

        include Readers
        override_variant_reader(as_documents, ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument
          pull.read_array { arr << AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The assets and instructions needed for a policy repair workflow,
      # including repair annotations and guidance.
      class PolicyRepairAssets
        getter value : AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowRepairContent

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowRepairContent)
        end

        include Readers
        override_variant_reader(as_policy_repair_assets, AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowRepairContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowRepairContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content configuration for generating a fidelity report workflow.
      # This can include source documents to analyze or an existing fidelity
      # report to update with a new policy definition.
      class GenerateFidelityReportContent
        getter value : AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent::Type

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent::Type)
        end

        include Readers
        override_variant_reader(as_generate_fidelity_report_content, AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent.to_json(value, json)
        end
      end

      # Content configuration to start an iterative policy refinement workflow
      # that uses generative AI to automatically make changes to the policy
      # based on test results and the optional feedback provided.
      class IterativeRefinementContent
        getter value : AWS::Bedrock::AutomatedReasoningPolicyIterativeRefinementContent

        def initialize(@value : AWS::Bedrock::AutomatedReasoningPolicyIterativeRefinementContent)
        end

        include Readers
        override_variant_reader(as_iterative_refinement_content, AWS::Bedrock::AutomatedReasoningPolicyIterativeRefinementContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedReasoningPolicyIterativeRefinementContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Documents | Variants::PolicyRepairAssets | Variants::GenerateFidelityReportContent | Variants::IterativeRefinementContent | Unknown

    define_variant_factories(
      {documents, Documents, ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowDocument)},
      {policy_repair_assets, PolicyRepairAssets, AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowRepairContent},
      {generate_fidelity_report_content, GenerateFidelityReportContent, AWS::Bedrock::AutomatedReasoningPolicyGenerateFidelityReportContent::Type},
      {iterative_refinement_content, IterativeRefinementContent, AWS::Bedrock::AutomatedReasoningPolicyIterativeRefinementContent},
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
                 when "documents"                     then Variants::Documents.new(pull)
                 when "policyRepairAssets"            then Variants::PolicyRepairAssets.new(pull)
                 when "generateFidelityReportContent" then Variants::GenerateFidelityReportContent.new(pull)
                 when "iterativeRefinementContent"    then Variants::IterativeRefinementContent.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AutomatedReasoningPolicyWorkflowTypeContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AutomatedReasoningPolicyWorkflowTypeContent",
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
              in Variants::Documents                     then "documents"
              in Variants::PolicyRepairAssets            then "policyRepairAssets"
              in Variants::GenerateFidelityReportContent then "generateFidelityReportContent"
              in Variants::IterativeRefinementContent    then "iterativeRefinementContent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::AutomatedReasoningPolicyWorkflowTypeContent::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::AutomatedReasoningPolicyWorkflowTypeContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::AutomatedReasoningPolicyWorkflowTypeContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::AutomatedReasoningPolicyWorkflowTypeContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::AutomatedReasoningPolicyWorkflowTypeContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about an error that occurred when deleting an
  # advanced prompt optimization job.
  class BatchDeleteAdvancedPromptOptimizationJobError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the job that could not be deleted.
    member job_identifier : ::String, "jobIdentifier", required: true

    # **Required.**
    # The error code for the deletion failure.
    member code : ::String, "code", required: true

    # A message describing the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Contains information about a successfully deleted advanced prompt
  # optimization job.
  class BatchDeleteAdvancedPromptOptimizationJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the deleted job.
    member job_identifier : ::String, "jobIdentifier", required: true

    # **Required.**
    # The status of the deleted job.
    member job_status : (AWS::Bedrock::AdvancedPromptOptimizationJobStatus | ::String), "jobStatus", converter: AWS::Bedrock::Converters::AdvancedPromptOptimizationJobStatus, required: true

    define_shape_methods
  end

  # Batch Delete Advanced Prompt Optimization Jobs Request
  class BatchDeleteAdvancedPromptOptimizationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of advanced prompt optimization job identifiers (ARNs or IDs)
    # to delete.
    member job_identifiers : ::Array(::String), "jobIdentifiers", required: true

    define_shape_methods
  end

  # Batch Delete Advanced Prompt Optimization Jobs Response
  class BatchDeleteAdvancedPromptOptimizationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of errors encountered during batch deletion.
    member errors : ::Array(AWS::Bedrock::BatchDeleteAdvancedPromptOptimizationJobError), "errors", required: true

    # **Required.**
    # A list of successfully deleted advanced prompt optimization jobs.
    member advanced_prompt_optimization_jobs : ::Array(AWS::Bedrock::BatchDeleteAdvancedPromptOptimizationJobItem), "advancedPromptOptimizationJobs", required: true

    define_shape_methods
  end

  # A JSON array that provides the status of the evaluation jobs being
  # deleted.
  class BatchDeleteEvaluationJobError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the evaluation job being deleted.
    member job_identifier : ::String, "jobIdentifier", required: true

    # **Required.**
    # A HTTP status code of the evaluation job being deleted.
    member code : ::String, "code", required: true

    # A status message about the evaluation job deletion.
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_identifier="
      io << "[REDACTED]"
      io << ", code="
      @code.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ">"
    end
  end

  # An evaluation job for deletion, and it’s current status.
  class BatchDeleteEvaluationJobItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluation job for deletion.
    member job_identifier : ::String, "jobIdentifier", required: true

    # **Required.**
    # The status of the evaluation job for deletion.
    member job_status : (AWS::Bedrock::EvaluationJobStatus | ::String), "jobStatus", converter: AWS::Bedrock::Converters::EvaluationJobStatus, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_identifier="
      io << "[REDACTED]"
      io << ", job_status="
      @job_status.inspect(io)
      io << ">"
    end
  end

  class BatchDeleteEvaluationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of one or more evaluation job Amazon Resource Names (ARNs) you
    # want to delete.
    member job_identifiers : ::Array(::String), "jobIdentifiers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_identifiers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchDeleteEvaluationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSON object containing the HTTP status codes and the ARNs of
    # evaluation jobs that failed to be deleted.
    member errors : ::Array(AWS::Bedrock::BatchDeleteEvaluationJobError), "errors", required: true

    # **Required.**
    # The list of evaluation jobs for deletion.
    member evaluation_jobs : ::Array(AWS::Bedrock::BatchDeleteEvaluationJobItem), "evaluationJobs", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " errors="
      io << "[REDACTED]"
      io << ", evaluation_jobs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The evaluator model used in knowledge base evaluation job or in model
  # evaluation job that use a model as judge. This model computes all
  # evaluation related metrics.
  class BedrockEvaluatorModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluator model used used in
    # knowledge base evaluation job or in model evaluation job that use a
    # model as judge.
    member model_identifier : ::String, "modelIdentifier", required: true

    define_shape_methods
  end

  # Contains the document contained in the wrapper object, along with its
  # attributes/fields.
  class ByteContentDoc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file name of the document contained in the wrapper object.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The MIME type of the document contained in the wrapper object.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The byte value of the file to upload, encoded as a Base-64 string.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelAutomatedReasoningPolicyBuildWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # build workflow you want to cancel.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow to cancel. You can get
    # this ID from the StartAutomatedReasoningPolicyBuildWorkflow response
    # or by listing build workflows.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    define_shape_methods
  end

  class CancelAutomatedReasoningPolicyBuildWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # CloudWatch logging configuration.
  class CloudWatchConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The log group name.
    member log_group_name : ::String, "logGroupName", required: true

    # **Required.**
    # The role Amazon Resource Name (ARN).
    member role_arn : ::String, "roleArn", required: true

    # S3 configuration for delivering a large amount of data.
    member large_data_delivery_s3_config : AWS::Bedrock::S3Config, "largeDataDeliveryS3Config"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::CommitmentDuration, CommitmentDuration,
    {OneMonth, "OneMonth", ""},
    {SixMonths, "SixMonths", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ConfigurationOwner, ConfigurationOwner,
    {Account, "ACCOUNT", "Configuration owned by the account"},
  )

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

  # Create Advanced Prompt Optimization Job Request
  class CreateAdvancedPromptOptimizationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the advanced prompt optimization job.
    member job_name : ::String, "jobName", required: true

    # A description of the advanced prompt optimization job.
    member job_description : ::String, "jobDescription"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request but does not return an
    # error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Specifies the S3 location of your JSONL input file containing prompt
    # templates and evaluation samples.
    member input_config : AWS::Bedrock::AdvancedPromptOptimizationInputConfig, "inputConfig", required: true

    # **Required.**
    # Specifies the S3 location where optimization results will be stored.
    member output_config : AWS::Bedrock::AdvancedPromptOptimizationOutputConfig, "outputConfig", required: true

    # The Amazon Resource Name (ARN) of the KMS key used for encrypting the
    # output data. If not specified, the output is encrypted with an
    # Amazon-owned KMS key.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # Tags to associate with the advanced prompt optimization job.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    # **Required.**
    # A list of model configurations specifying the target models for prompt
    # optimization. You can specify up to 5 models.
    member model_configurations : ::Array(AWS::Bedrock::ModelConfiguration), "modelConfigurations", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Create Advanced Prompt Optimization Job Response
  class CreateAdvancedPromptOptimizationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created advanced prompt
    # optimization job.
    member job_arn : ::String, "jobArn", required: true

    define_shape_methods
  end

  class CreateAutomatedReasoningPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the Automated Reasoning policy. The name must be
    # between 1 and 63 characters and can contain letters, numbers, hyphens,
    # and underscores.
    member name : ::String, "name", required: true

    # A description of the Automated Reasoning policy. Use this to provide
    # context about the policy's purpose and the types of validations it
    # performs.
    member description : ::String, "description"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than once. If this token matches a previous request,
    # Amazon Bedrock ignores the request but doesn't return an error.
    member client_request_token : ::String, "clientRequestToken"

    # The policy definition that contains the formal logic rules, variables,
    # and custom variable types used to validate foundation model responses
    # in your application.
    member policy_definition : AWS::Bedrock::AutomatedReasoningPolicyDefinition, "policyDefinition"

    # The identifier of the KMS key to use for encrypting the automated
    # reasoning policy and its associated artifacts. If you don't specify a
    # KMS key, Amazon Bedrock uses an KMS managed key for encryption. For
    # enhanced security and control, you can specify a customer managed KMS
    # key.
    member kms_key_id : ::String, "kmsKeyId"

    # A list of tags to associate with the Automated Reasoning policy. Tags
    # help you organize and manage your policies.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", policy_definition="
      io << "[REDACTED]"
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAutomatedReasoningPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy that
    # you created.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The version number of the newly created Automated Reasoning policy.
    # The initial version is always DRAFT.
    member version : ::String, "version", required: true

    # **Required.**
    # The name of the Automated Reasoning policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The timestamp when the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the Automated Reasoning policy.
    member description : ::String, "description"

    # The hash of the policy definition. This is used as a concurrency token
    # for creating policy versions that you can use in your application.
    member definition_hash : ::String, "definitionHash"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", definition_hash="
      @definition_hash.inspect(io)
      io << ">"
    end
  end

  class CreateAutomatedReasoningPolicyTestCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy for
    # which to create the test.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The output content that's validated by the Automated Reasoning policy.
    # This represents the foundation model response that will be checked for
    # accuracy.
    member guard_content : ::String, "guardContent", required: true

    # The input query or prompt that generated the content. This provides
    # context for the validation.
    member query_content : ::String, "queryContent"

    # **Required.**
    # The expected result of the Automated Reasoning check. Valid values
    # include: , TOO_COMPLEX, and NO_TRANSLATIONS.
    #
    # - `VALID` - The claims are true. The claims are implied by the
    #   premises and the Automated Reasoning policy. Given the Automated
    #   Reasoning policy and premises, it is not possible for these claims
    #   to be false. In other words, there are no alternative answers that
    #   are true that contradict the claims.
    # - `INVALID` - The claims are false. The claims are not implied by the
    #   premises and Automated Reasoning policy. Furthermore, there exists
    #   different claims that are consistent with the premises and Automated
    #   Reasoning policy.
    # - `SATISFIABLE` - The claims can be true or false. It depends on what
    #   assumptions are made for the claim to be implied from the premises
    #   and Automated Reasoning policy rules. In this situation, different
    #   assumptions can make input claims false and alternative claims true.
    # - `IMPOSSIBLE` - Automated Reasoning can’t make a statement about
    #   the claims. This can happen if the premises are logically incorrect,
    #   or if there is a conflict within the Automated Reasoning policy
    #   itself.
    # - `TRANSLATION_AMBIGUOUS` - Detected an ambiguity in the translation
    #   meant it would be unsound to continue with validity checking.
    #   Additional context or follow-up questions might be needed to get
    #   translation to succeed.
    # - `TOO_COMPLEX` - The input contains too much information for
    #   Automated Reasoning to process within its latency limits.
    # - `NO_TRANSLATIONS` - Identifies that some or all of the input prompt
    #   wasn't translated into logic. This can happen if the input isn't
    #   relevant to the Automated Reasoning policy, or if the policy doesn't
    #   have variables to model relevant input. If Automated Reasoning can't
    #   translate anything, you get a single `NO_TRANSLATIONS` finding. You
    #   might also see a `NO_TRANSLATIONS` (along with other findings) if
    #   some part of the validation isn't translated.
    member expected_aggregated_findings_result : (AWS::Bedrock::AutomatedReasoningCheckResult | ::String), "expectedAggregatedFindingsResult", converter: AWS::Bedrock::Converters::AutomatedReasoningCheckResult, required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error.
    member client_request_token : ::String, "clientRequestToken"

    # The minimum confidence level for logic validation. Content that meets
    # the threshold is considered a high-confidence finding that can be
    # validated.
    member confidence_threshold : ::Float64, "confidenceThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", guard_content="
      io << "[REDACTED]"
      io << ", query_content="
      io << "[REDACTED]"
      io << ", expected_aggregated_findings_result="
      @expected_aggregated_findings_result.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", confidence_threshold="
      @confidence_threshold.inspect(io)
      io << ">"
    end
  end

  class CreateAutomatedReasoningPolicyTestCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy for which the test was
    # created.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The unique identifier of the created test.
    member test_case_id : ::String, "testCaseId", required: true

    define_shape_methods
  end

  class CreateAutomatedReasoningPolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy for
    # which to create a version.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The hash of the current policy definition used as a concurrency token
    # to ensure the policy hasn't been modified since you last retrieved it.
    member last_updated_definition_hash : ::String, "lastUpdatedDefinitionHash", required: true

    # A list of tags to associate with the policy version.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAutomatedReasoningPolicyVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The versioned Amazon Resource Name (ARN) of the policy version.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The version number of the policy version.
    member version : ::String, "version", required: true

    # **Required.**
    # The name of the policy version.
    member name : ::String, "name", required: true

    # **Required.**
    # The hash of the policy definition for this version.
    member definition_hash : ::String, "definitionHash", required: true

    # **Required.**
    # The timestamp when the policy version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the policy version.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", definition_hash="
      @definition_hash.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCustomModelDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the custom model deployment. The name must be unique
    # within your Amazon Web Services account and Region.
    member model_deployment_name : ::String, "modelDeploymentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model to deploy for
    # on-demand inference. The custom model must be in the `Active` state.
    member model_arn : ::String, "modelArn", required: true

    # A description for the custom model deployment to help you identify its
    # purpose.
    member description : ::String, "description"

    # Tags to assign to the custom model deployment. You can use tags to
    # organize and track your Amazon Web Services resources for cost
    # allocation and management purposes.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomModelDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model deployment. Use
    # this ARN as the `modelId` parameter when invoking the model with the
    # `InvokeModel` or `Converse` operations.
    member custom_model_deployment_arn : ::String, "customModelDeploymentArn", required: true

    define_shape_methods
  end

  class CreateCustomModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique name for the custom model.
    member model_name : ::String, "modelName", required: true

    # The data source for the model. The Amazon S3 URI in the model source
    # must be for the Amazon-managed Amazon S3 bucket containing your model
    # artifacts.
    member model_source_config : AWS::Bedrock::ModelDataSource::Type, "modelSourceConfig", converter: AWS::Bedrock::ModelDataSource

    # The data source for the custom model. Use this field to specify a
    # SageMaker AI model package ARN as the source for your custom model.
    # Amazon Bedrock resolves the model package to retrieve the model
    # artifacts.
    #
    # You can specify either `customModelDataSource` or `modelSourceConfig`,
    # but not both.
    member custom_model_data_source : AWS::Bedrock::CustomModelDataSource::Type, "customModelDataSource", converter: AWS::Bedrock::CustomModelDataSource

    # The Amazon Resource Name (ARN) of the customer managed KMS key to
    # encrypt the custom model. If you don't provide a KMS key, Amazon
    # Bedrock uses an Amazon Web Services-managed KMS key to encrypt the
    # model.
    #
    # If you provide a customer managed KMS key, your Amazon Bedrock service
    # role must have permissions to use it. For more information see
    # [Encryption of imported
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/encryption-import-model.html).
    member model_kms_key_arn : ::String, "modelKmsKeyArn"

    # The Amazon Resource Name (ARN) of an IAM service role that Amazon
    # Bedrock assumes to perform tasks on your behalf. This role must have
    # permissions to access the Amazon S3 bucket containing your model
    # artifacts and the KMS key (if specified). For more information, see
    # [Setting up an IAM service role for importing
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-import-iam-role.html)
    # in the Amazon Bedrock User Guide.
    #
    # This field is required when you use `modelSourceConfig` with an Amazon
    # S3 data source. It is not required when you use
    # `customModelDataSource` with a model package ARN, because Amazon
    # Bedrock uses its own credentials to access the model artifacts.
    member role_arn : ::String, "roleArn"

    # A list of key-value pairs to associate with the custom model resource.
    # You can use these tags to organize and identify your resources.
    #
    # For more information, see [Tagging
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/tagging.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    member model_tags : ::Array(AWS::Bedrock::Tag), "modelTags"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the new custom model.
    member model_arn : ::String, "modelArn", required: true

    define_shape_methods
  end

  class CreateEvaluationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the evaluation job. Names must unique with your Amazon Web
    # Services account, and your account's Amazon Web Services region.
    member job_name : ::String, "jobName", required: true

    # A description of the evaluation job.
    member job_description : ::String, "jobDescription"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM service role that Amazon
    # Bedrock can assume to perform tasks on your behalf. To learn more
    # about the required permissions, see [Required permissions for model
    # evaluations](https://docs.aws.amazon.com/bedrock/latest/userguide/model-evaluation-security.html).
    member role_arn : ::String, "roleArn", required: true

    # Specify your customer managed encryption key Amazon Resource Name
    # (ARN) that will be used to encrypt your evaluation job.
    member customer_encryption_key_id : ::String, "customerEncryptionKeyId"

    # Tags to attach to the model evaluation job.
    member job_tags : ::Array(AWS::Bedrock::Tag), "jobTags"

    # Specifies whether the evaluation job is for evaluating a model or
    # evaluating a knowledge base (retrieval and response generation).
    member application_type : (AWS::Bedrock::ApplicationType | ::String), "applicationType", converter: AWS::Bedrock::Converters::ApplicationType

    # **Required.**
    # Contains the configuration details of either an automated or
    # human-based evaluation job.
    member evaluation_config : AWS::Bedrock::EvaluationConfig::Type, "evaluationConfig", converter: AWS::Bedrock::EvaluationConfig, required: true

    # **Required.**
    # Contains the configuration details of the inference model for the
    # evaluation job.
    #
    # For model evaluation jobs, automated jobs support a single model or
    # [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html),
    # and jobs that use human workers support two models or inference
    # profiles.
    member inference_config : AWS::Bedrock::EvaluationInferenceConfig::Type, "inferenceConfig", converter: AWS::Bedrock::EvaluationInferenceConfig, required: true

    # **Required.**
    # Contains the configuration details of the Amazon S3 bucket for storing
    # the results of the evaluation job.
    member output_data_config : AWS::Bedrock::EvaluationOutputDataConfig, "outputDataConfig", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      @job_name.inspect(io)
      io << ", job_description="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", customer_encryption_key_id="
      @customer_encryption_key_id.inspect(io)
      io << ", job_tags="
      @job_tags.inspect(io)
      io << ", application_type="
      @application_type.inspect(io)
      io << ", evaluation_config="
      io << "[REDACTED]"
      io << ", inference_config="
      io << "[REDACTED]"
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ">"
    end
  end

  class CreateEvaluationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluation job.
    member job_arn : ::String, "jobArn", required: true

    define_shape_methods
  end

  class CreateFoundationModelAgreementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An offer token encapsulates the information for an offer.
    member offer_token : ::String, "offerToken", required: true

    # **Required.**
    # Model Id of the model for the access request.
    member model_id : ::String, "modelId", required: true

    define_shape_methods
  end

  class CreateFoundationModelAgreementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Model Id of the model for the access request.
    member model_id : ::String, "modelId", required: true

    define_shape_methods
  end

  class CreateGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to give the guardrail.
    member name : ::String, "name", required: true

    # A description of the guardrail.
    member description : ::String, "description"

    # The topic policies to configure for the guardrail.
    member topic_policy_config : AWS::Bedrock::GuardrailTopicPolicyConfig, "topicPolicyConfig"

    # The content filter policies to configure for the guardrail.
    member content_policy_config : AWS::Bedrock::GuardrailContentPolicyConfig, "contentPolicyConfig"

    # The word policy you configure for the guardrail.
    member word_policy_config : AWS::Bedrock::GuardrailWordPolicyConfig, "wordPolicyConfig"

    # The sensitive information policy to configure for the guardrail.
    member sensitive_information_policy_config : AWS::Bedrock::GuardrailSensitiveInformationPolicyConfig, "sensitiveInformationPolicyConfig"

    # The contextual grounding policy configuration used to create a
    # guardrail.
    member contextual_grounding_policy_config : AWS::Bedrock::GuardrailContextualGroundingPolicyConfig, "contextualGroundingPolicyConfig"

    # Optional configuration for integrating Automated Reasoning policies
    # with the new guardrail.
    member automated_reasoning_policy_config : AWS::Bedrock::GuardrailAutomatedReasoningPolicyConfig, "automatedReasoningPolicyConfig"

    # The system-defined guardrail profile that you're using with your
    # guardrail. Guardrail profiles define the destination Amazon Web
    # Services Regions where guardrail inference requests can be
    # automatically routed.
    #
    # For more information, see the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member cross_region_config : AWS::Bedrock::GuardrailCrossRegionConfig, "crossRegionConfig"

    # **Required.**
    # The message to return when the guardrail blocks a prompt.
    member blocked_input_messaging : ::String, "blockedInputMessaging", required: true

    # **Required.**
    # The message to return when the guardrail blocks a model response.
    member blocked_outputs_messaging : ::String, "blockedOutputsMessaging", required: true

    # The ARN of the KMS key that you use to encrypt the guardrail.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags that you want to attach to the guardrail.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than once. If this token matches a previous request,
    # Amazon Bedrock ignores the request, but does not return an error. For
    # more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon S3 User Guide*.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", topic_policy_config="
      io << "[REDACTED]"
      io << ", content_policy_config="
      io << "[REDACTED]"
      io << ", word_policy_config="
      io << "[REDACTED]"
      io << ", sensitive_information_policy_config="
      @sensitive_information_policy_config.inspect(io)
      io << ", contextual_grounding_policy_config="
      io << "[REDACTED]"
      io << ", automated_reasoning_policy_config="
      @automated_reasoning_policy_config.inspect(io)
      io << ", cross_region_config="
      @cross_region_config.inspect(io)
      io << ", blocked_input_messaging="
      io << "[REDACTED]"
      io << ", blocked_outputs_messaging="
      io << "[REDACTED]"
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ">"
    end
  end

  class CreateGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the guardrail that was created.
    member guardrail_id : ::String, "guardrailId", required: true

    # **Required.**
    # The ARN of the guardrail.
    member guardrail_arn : ::String, "guardrailArn", required: true

    # **Required.**
    # The version of the guardrail that was created. This value will always
    # be `DRAFT`.
    member version : ::String, "version", required: true

    # **Required.**
    # The time at which the guardrail was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class CreateGuardrailVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the guardrail. This can be an ID or the ARN.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "guardrailIdentifier"}

    # A description of the guardrail version.
    member description : ::String, "description"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than once. If this token matches a previous request,
    # Amazon Bedrock ignores the request, but does not return an error. For
    # more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon S3 User Guide*.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " guardrail_identifier="
      @guardrail_identifier.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ">"
    end
  end

  class CreateGuardrailVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the guardrail.
    member guardrail_id : ::String, "guardrailId", required: true

    # **Required.**
    # The number of the version of the guardrail.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  class CreateInferenceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the inference profile.
    member inference_profile_name : ::String, "inferenceProfileName", required: true

    # A description for the inference profile.
    member description : ::String, "description"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The foundation model or system-defined inference profile that the
    # inference profile will track metrics and costs for.
    member model_source : AWS::Bedrock::InferenceProfileModelSource::Type, "modelSource", converter: AWS::Bedrock::InferenceProfileModelSource, required: true

    # An array of objects, each of which contains a tag and its value. For
    # more information, see [Tagging
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inference_profile_name="
      @inference_profile_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", model_source="
      @model_source.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateInferenceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the inference profile that you created.
    member inference_profile_arn : ::String, "inferenceProfileArn", required: true

    # The status of the inference profile. `ACTIVE` means that the inference
    # profile is ready to be used.
    member status : (AWS::Bedrock::InferenceProfileStatus | ::String), "status", converter: AWS::Bedrock::Converters::InferenceProfileStatus

    define_shape_methods
  end

  class CreateMarketplaceModelEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the model from Amazon Bedrock Marketplace that you want to
    # deploy to the endpoint.
    member model_source_identifier : ::String, "modelSourceIdentifier", required: true

    # **Required.**
    # The configuration for the endpoint, including the number and type of
    # instances to use.
    member endpoint_config : AWS::Bedrock::EndpointConfig::Type, "endpointConfig", converter: AWS::Bedrock::EndpointConfig, required: true

    # Indicates whether you accept the end-user license agreement (EULA) for
    # the model. Set to `true` to accept the EULA.
    member accept_eula : ::Bool, "acceptEula"

    # **Required.**
    # The name of the endpoint. This name must be unique within your Amazon
    # Web Services account and region.
    member endpoint_name : ::String, "endpointName", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. This token is listed as not required
    # because Amazon Web Services SDKs automatically generate it for you and
    # set this parameter. If you're not using the Amazon Web Services SDK or
    # the CLI, you must provide this token or the action will fail.
    member client_request_token : ::String, "clientRequestToken"

    # An array of key-value pairs to apply to the underlying Amazon
    # SageMaker endpoint. You can use these tags to organize and identify
    # your Amazon Web Services resources.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMarketplaceModelEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the created endpoint.
    member marketplace_model_endpoint : AWS::Bedrock::MarketplaceModelEndpoint, "marketplaceModelEndpoint", required: true

    define_shape_methods
  end

  class CreateModelCopyJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the model to be copied.
    member source_model_arn : ::String, "sourceModelArn", required: true

    # **Required.**
    # A name for the copied model.
    member target_model_name : ::String, "targetModelName", required: true

    # The ARN of the KMS key that you use to encrypt the model copy.
    member model_kms_key_id : ::String, "modelKmsKeyId"

    # Tags to associate with the target model. For more information, see
    # [Tag
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/tagging.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    member target_model_tags : ::Array(AWS::Bedrock::Tag), "targetModelTags"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateModelCopyJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the model copy job.
    member job_arn : ::String, "jobArn", required: true

    define_shape_methods
  end

  class CreateModelCustomizationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the fine-tuning job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # A name for the resulting custom model.
    member custom_model_name : ::String, "customModelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM service role that Amazon
    # Bedrock can assume to perform tasks on your behalf. For example,
    # during model training, Amazon Bedrock needs your permission to read
    # input data from an S3 bucket, write model artifacts to an S3 bucket.
    # To pass this role to Amazon Bedrock, the caller of this API must have
    # the `iam:PassRole` permission.
    member role_arn : ::String, "roleArn", required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # Name of the base model.
    member base_model_identifier : ::String, "baseModelIdentifier", required: true

    # The customization type.
    member customization_type : (AWS::Bedrock::CustomizationType | ::String), "customizationType", converter: AWS::Bedrock::Converters::CustomizationType

    # The custom model is encrypted at rest using this key.
    member custom_model_kms_key_id : ::String, "customModelKmsKeyId"

    # Tags to attach to the job.
    member job_tags : ::Array(AWS::Bedrock::Tag), "jobTags"

    # Tags to attach to the resulting custom model.
    member custom_model_tags : ::Array(AWS::Bedrock::Tag), "customModelTags"

    # **Required.**
    # Information about the training dataset.
    member training_data_config : AWS::Bedrock::TrainingDataConfig, "trainingDataConfig", required: true

    # Information about the validation dataset.
    member validation_data_config : AWS::Bedrock::ValidationDataConfig, "validationDataConfig"

    # **Required.**
    # S3 location for the output data.
    member output_data_config : AWS::Bedrock::OutputDataConfig, "outputDataConfig", required: true

    # Parameters related to tuning the model. For details on the format for
    # different models, see [Custom model
    # hyperparameters](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models-hp.html).
    member hyper_parameters : ::Hash(::String, ::String), "hyperParameters"

    # The configuration of the Virtual Private Cloud (VPC) that contains the
    # resources that you're using for this job. For more information, see
    # [Protect your model customization jobs using a
    # VPC](https://docs.aws.amazon.com/bedrock/latest/userguide/vpc-model-customization.html).
    member vpc_config : AWS::Bedrock::VpcConfig, "vpcConfig"

    # The customization configuration for the model customization job.
    member customization_config : AWS::Bedrock::CustomizationConfig::Type, "customizationConfig", converter: AWS::Bedrock::CustomizationConfig

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      @job_name.inspect(io)
      io << ", custom_model_name="
      @custom_model_name.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", base_model_identifier="
      @base_model_identifier.inspect(io)
      io << ", customization_type="
      @customization_type.inspect(io)
      io << ", custom_model_kms_key_id="
      @custom_model_kms_key_id.inspect(io)
      io << ", job_tags="
      @job_tags.inspect(io)
      io << ", custom_model_tags="
      @custom_model_tags.inspect(io)
      io << ", training_data_config="
      io << "[REDACTED]"
      io << ", validation_data_config="
      @validation_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", hyper_parameters="
      @hyper_parameters.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", customization_config="
      @customization_config.inspect(io)
      io << ">"
    end
  end

  class CreateModelCustomizationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the fine tuning job
    member job_arn : ::String, "jobArn", required: true

    define_shape_methods
  end

  class CreateModelImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the import job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The name of the imported model.
    member imported_model_name : ::String, "importedModelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the model import job.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The data source for the imported model.
    member model_data_source : AWS::Bedrock::ModelDataSource::Type, "modelDataSource", converter: AWS::Bedrock::ModelDataSource, required: true

    # Tags to attach to this import job.
    member job_tags : ::Array(AWS::Bedrock::Tag), "jobTags"

    # Tags to attach to the imported model.
    member imported_model_tags : ::Array(AWS::Bedrock::Tag), "importedModelTags"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    # VPC configuration parameters for the private Virtual Private Cloud
    # (VPC) that contains the resources you are using for the import job.
    member vpc_config : AWS::Bedrock::VpcConfig, "vpcConfig"

    # The imported model is encrypted at rest using this key.
    member imported_model_kms_key_id : ::String, "importedModelKmsKeyId"

    define_shape_methods
  end

  class CreateModelImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the model import job.
    member job_arn : ::String, "jobArn", required: true

    define_shape_methods
  end

  class CreateModelInvocationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name to give the batch inference job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # carry out and manage batch inference. You can use the console to
    # create a default service role or follow the steps at [Create a service
    # role for batch
    # inference](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-iam-sr.html).
    member role_arn : ::String, "roleArn", required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The unique identifier of the foundation model to use for the batch
    # inference job.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # Details about the location of the input to the batch inference job.
    member input_data_config : AWS::Bedrock::ModelInvocationJobInputDataConfig::Type, "inputDataConfig", converter: AWS::Bedrock::ModelInvocationJobInputDataConfig, required: true

    # **Required.**
    # Details about the location of the output of the batch inference job.
    member output_data_config : AWS::Bedrock::ModelInvocationJobOutputDataConfig::Type, "outputDataConfig", converter: AWS::Bedrock::ModelInvocationJobOutputDataConfig, required: true

    # The configuration of the Virtual Private Cloud (VPC) for the data in
    # the batch inference job. For more information, see [Protect batch
    # inference jobs using a
    # VPC](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-vpc).
    member vpc_config : AWS::Bedrock::VpcConfig, "vpcConfig"

    # The number of hours after which to force the batch inference job to
    # time out.
    member timeout_duration_in_hours : ::Int32, "timeoutDurationInHours"

    # Any tags to associate with the batch inference job. For more
    # information, see [Tagging Amazon Bedrock
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/tagging.html).
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    # The invocation endpoint for ModelInvocationJob
    member model_invocation_type : (AWS::Bedrock::ModelInvocationType | ::String), "modelInvocationType", converter: AWS::Bedrock::Converters::ModelInvocationType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateModelInvocationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch inference job.
    member job_arn : ::String, "jobArn", required: true

    define_shape_methods
  end

  # The display name, optional tags, and optional data retention setting for
  # the new project.
  class CreateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The display name for the project. Project names do not have to be
    # unique.
    member name : ::String, "name", required: true

    # The tags to associate with the project.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    # The project's data-retention mode. If you omit this field, Amazon
    # Bedrock sets the mode to `inherit`. The project then uses the account
    # setting or the model default.
    member data_retention : AWS::Bedrock::ProjectDataRetention, "dataRetention"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", data_retention="
      @data_retention.inspect(io)
      io << ">"
    end
  end

  # The newly created project.
  class CreateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The project ID. The account's default project uses `default`; a named
    # project's generated ID starts with `proj_`.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the project.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The project's display name. Project names do not have to be unique.
    member name : ::String, "name", required: true

    # **Required.**
    # The project's lifecycle status.
    member status : (AWS::Bedrock::ProjectStatus | ::String), "status", converter: AWS::Bedrock::Converters::ProjectStatus, required: true

    # **Required.**
    # The time the project was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The project's data retention setting. A mode of `inherit` defers to
    # the account setting or model default.
    member data_retention : AWS::Bedrock::ProjectDataRetention, "dataRetention", required: true

    # The time the project was archived.
    member archived_at : ::Time, "archivedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", data_retention="
      @data_retention.inspect(io)
      io << ", archived_at="
      @archived_at.inspect(io)
      io << ">"
    end
  end

  class CreatePromptRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure
    # idempotency of your requests. If not specified, the Amazon Web
    # Services SDK automatically generates one for you.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # The name of the prompt router. The name must be unique within your
    # Amazon Web Services account in the current region.
    member prompt_router_name : ::String, "promptRouterName", required: true

    # **Required.**
    # A list of foundation models that the prompt router can route requests
    # to. At least one model must be specified.
    member models : ::Array(AWS::Bedrock::PromptRouterTargetModel), "models", required: true

    # An optional description of the prompt router to help identify its
    # purpose.
    member description : ::String, "description"

    # **Required.**
    # The criteria, which is the response quality difference, used to
    # determine how incoming requests are routed to different models.
    member routing_criteria : AWS::Bedrock::RoutingCriteria, "routingCriteria", required: true

    # **Required.**
    # The default model to use when the routing criteria is not met.
    member fallback_model : AWS::Bedrock::PromptRouterTargetModel, "fallbackModel", required: true

    # An array of key-value pairs to apply to this resource as tags. You can
    # use tags to categorize and manage your Amazon Web Services resources.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_request_token="
      @client_request_token.inspect(io)
      io << ", prompt_router_name="
      @prompt_router_name.inspect(io)
      io << ", models="
      @models.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", routing_criteria="
      @routing_criteria.inspect(io)
      io << ", fallback_model="
      @fallback_model.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePromptRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies the prompt
    # router.
    member prompt_router_arn : ::String, "promptRouterArn"

    define_shape_methods
  end

  class CreateProvisionedModelThroughputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the Amazon S3 User Guide.
    member client_request_token : ::String, "clientRequestToken"

    # **Required.**
    # Number of model units to allocate. A model unit delivers a specific
    # throughput level for the specified model. The throughput level of a
    # model unit specifies the total number of input and output tokens that
    # it can process and generate within a span of one minute. By default,
    # your account has no model units for purchasing Provisioned Throughputs
    # with commitment. You must first visit the [Amazon Web Services support
    # center](https://console.aws.amazon.com/support/home#/case/create?issueType=service-limit-increase)
    # to request MUs.
    #
    # For model unit quotas, see [Provisioned Throughput
    # quotas](https://docs.aws.amazon.com/bedrock/latest/userguide/quotas.html#prov-thru-quotas)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    #
    # For more information about what an MU specifies, contact your Amazon
    # Web Services account manager.
    member model_units : ::Int32, "modelUnits", required: true

    # **Required.**
    # The name for this Provisioned Throughput.
    member provisioned_model_name : ::String, "provisionedModelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the model to associate with
    # this Provisioned Throughput. For a list of models for which you can
    # purchase Provisioned Throughput, see [Amazon Bedrock model IDs for
    # purchasing Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/model-ids.html#prov-throughput-models)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    member model_id : ::String, "modelId", required: true

    # The commitment duration requested for the Provisioned Throughput.
    # Billing occurs hourly and is discounted for longer commitment terms.
    # To request a no-commit Provisioned Throughput, omit this field.
    #
    # Custom models support all levels of commitment. To see which base
    # models support no commitment, see [Supported regions and models for
    # Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/pt-supported.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
    member commitment_duration : (AWS::Bedrock::CommitmentDuration | ::String), "commitmentDuration", converter: AWS::Bedrock::Converters::CommitmentDuration

    # Tags to associate with this Provisioned Throughput.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProvisionedModelThroughputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for this Provisioned Throughput.
    member provisioned_model_arn : ::String, "provisionedModelArn", required: true

    define_shape_methods
  end

  # Defines the model you want to evaluate custom metrics in an Amazon
  # Bedrock evaluation job.
  class CustomMetricBedrockEvaluatorModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluator model for custom
    # metrics. For a list of supported evaluator models, see [Evaluate model
    # performance using another LLM as a
    # judge](https://docs.aws.amazon.com/bedrock/latest/userguide/evaluation-judge.html)
    # and [Evaluate the performance of RAG sources using Amazon Bedrock
    # evaluations](https://docs.aws.amazon.com/bedrock/latest/userguide/evaluation-kb.html).
    member model_identifier : ::String, "modelIdentifier", required: true

    define_shape_methods
  end

  # The definition of a custom metric for use in an Amazon Bedrock
  # evaluation job. A custom metric definition includes a metric name,
  # prompt (instructions) and optionally, a rating scale. Your prompt must
  # include a task description and input variables. The required input
  # variables are different for model-as-a-judge and RAG evaluations.
  #
  # For more information about how to define a custom metric in Amazon
  # Bedrock, see [Create a prompt for a custom metrics (LLM-as-a-judge model
  # evaluations)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-evaluation-custom-metrics-prompt-formats.html)
  # and [Create a prompt for a custom metrics (RAG
  # evaluations)](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-evaluation-custom-metrics-prompt-formats.html).
  class CustomMetricDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for a custom metric. Names must be unique in your Amazon Web
    # Services region.
    member name : ::String, "name", required: true

    # **Required.**
    # The prompt for a custom metric that instructs the evaluator model how
    # to rate the model or RAG source under evaluation.
    member instructions : ::String, "instructions", required: true

    # Defines the rating scale to be used for a custom metric. We recommend
    # that you always define a ratings scale when creating a custom metric.
    # If you don't define a scale, Amazon Bedrock won't be able to visually
    # display the results of the evaluation in the console or calculate
    # average values of numerical scores. For more information on specifying
    # a rating scale, see [Specifying an output schema (rating
    # scale)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-evaluation-custom-metrics-prompt-formats.html#model-evaluation-custom-metrics-prompt-formats-schema).
    member rating_scale : ::Array(AWS::Bedrock::RatingScaleItem), "ratingScale"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", instructions="
      io << "[REDACTED]"
      io << ", rating_scale="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration of the evaluator model you want to use to evaluate custom
  # metrics in an Amazon Bedrock evaluation job.
  class CustomMetricEvaluatorModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the model you want to evaluate custom metrics in an Amazon
    # Bedrock evaluation job.
    member bedrock_evaluator_models : ::Array(AWS::Bedrock::CustomMetricBedrockEvaluatorModel), "bedrockEvaluatorModels", required: true

    define_shape_methods
  end

  # The data source for a custom model. This is a union type that supports the
  # following member:
  #
  # - `modelPackageArnDataSource` — Specifies a SageMaker AI model package
  #   as the data source.
  module CustomModelDataSource
    module Readers
      define_variant_readers(
        {as_model_package_arn_data_source, Variants::ModelPackageArnDataSource, AWS::Bedrock::ModelPackageArnDataSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A SageMaker AI model package ARN as the data source for the custom
      # model. When you specify a model package ARN, Amazon Bedrock resolves
      # the model package to retrieve the model artifacts.
      class ModelPackageArnDataSource
        getter value : AWS::Bedrock::ModelPackageArnDataSource

        def initialize(@value : AWS::Bedrock::ModelPackageArnDataSource)
        end

        include Readers
        override_variant_reader(as_model_package_arn_data_source, AWS::Bedrock::ModelPackageArnDataSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::ModelPackageArnDataSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ModelPackageArnDataSource | Unknown

    define_variant_factories(
      {model_package_arn_data_source, ModelPackageArnDataSource, AWS::Bedrock::ModelPackageArnDataSource},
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
                 when "modelPackageArnDataSource" then Variants::ModelPackageArnDataSource.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CustomModelDataSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CustomModelDataSource",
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
              in Variants::ModelPackageArnDataSource then "modelPackageArnDataSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::CustomModelDataSource::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::CustomModelDataSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::CustomModelDataSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::CustomModelDataSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::CustomModelDataSource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::CustomModelDeploymentStatus, CustomModelDeploymentStatus,
    {Creating, "Creating", ""},
    {Active, "Active", ""},
    {Failed, "Failed", ""},
  )

  # Contains summary information about a custom model deployment, including
  # its ARN, name, status, and associated custom model.
  class CustomModelDeploymentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model deployment.
    member custom_model_deployment_arn : ::String, "customModelDeploymentArn", required: true

    # **Required.**
    # The name of the custom model deployment.
    member custom_model_deployment_name : ::String, "customModelDeploymentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model associated with
    # this deployment.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The date and time when the custom model deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status of the custom model deployment. Possible values are
    # `CREATING`, `ACTIVE`, and `FAILED`.
    member status : (AWS::Bedrock::CustomModelDeploymentStatus | ::String), "status", converter: AWS::Bedrock::Converters::CustomModelDeploymentStatus, required: true

    # The date and time when the custom model deployment was last modified.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # If the deployment status is `FAILED`, this field contains a message
    # describing the failure reason.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Details about an update to a custom model deployment, including the new
  # custom model resource ARN and current update status.
  class CustomModelDeploymentUpdateDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the new custom model being deployed as part of the update.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # Current status of the deployment update.
    member update_status : (AWS::Bedrock::CustomModelDeploymentUpdateStatus | ::String), "updateStatus", converter: AWS::Bedrock::Converters::CustomModelDeploymentUpdateStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::CustomModelDeploymentUpdateStatus, CustomModelDeploymentUpdateStatus,
    {Updating, "Updating", ""},
    {UpdateCompleted, "UpdateCompleted", ""},
    {UpdateFailed, "UpdateFailed", ""},
  )

  # Summary information for a custom model.
  class CustomModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The name of the custom model.
    member model_name : ::String, "modelName", required: true

    # **Required.**
    # Creation time of the model.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The base model Amazon Resource Name (ARN).
    member base_model_arn : ::String, "baseModelArn", required: true

    # **Required.**
    # The base model name.
    member base_model_name : ::String, "baseModelName", required: true

    # Specifies whether to carry out continued pre-training of a model or
    # whether to fine-tune it. For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html).
    member customization_type : (AWS::Bedrock::CustomizationType | ::String), "customizationType", converter: AWS::Bedrock::Converters::CustomizationType

    # The unique identifier of the account that owns the model.
    member owner_account_id : ::String, "ownerAccountId"

    # The current status of the custom model. Possible values include:
    #
    # - `Creating` - The model is being created and validated.
    # - `Active` - The model has been successfully created and is ready for
    #   use.
    # - `Failed` - The model creation process failed.
    member model_status : (AWS::Bedrock::ModelStatus | ::String), "modelStatus", converter: AWS::Bedrock::Converters::ModelStatus

    define_shape_methods
  end

  # A `CustomModelUnit` (CMU) is an abstract view of the hardware
  # utilization that Amazon Bedrock needs to host a single copy of your
  # custom model. A model copy represents a single instance of your imported
  # model that is ready to serve inference requests. Amazon Bedrock
  # determines the number of custom model units that a model copy needs when
  # you import the custom model.
  #
  # You can use `CustomModelUnits` to estimate the cost of running your
  # custom model. For more information, see Calculate the cost of running a
  # custom model in the Amazon Bedrock user guide.
  class CustomModelUnits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of custom model units used to host a model copy.
    member custom_model_units_per_model_copy : ::Int32, "customModelUnitsPerModelCopy"

    # The version of the custom model unit. Use to determine the billing
    # rate for the custom model unit.
    member custom_model_units_version : ::String, "customModelUnitsVersion"

    define_shape_methods
  end

  # A model customization configuration
  module CustomizationConfig
    module Readers
      define_variant_readers(
        {as_distillation_config, Variants::DistillationConfig, AWS::Bedrock::DistillationConfig},
        {as_rft_config, Variants::RftConfig, AWS::Bedrock::RFTConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Distillation configuration for the custom model.
      class DistillationConfig
        getter value : AWS::Bedrock::DistillationConfig

        def initialize(@value : AWS::Bedrock::DistillationConfig)
        end

        include Readers
        override_variant_reader(as_distillation_config, AWS::Bedrock::DistillationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::DistillationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration settings for reinforcement fine-tuning (RFT) model
      # customization, including grader configuration and hyperparameters.
      class RftConfig
        getter value : AWS::Bedrock::RFTConfig

        def initialize(@value : AWS::Bedrock::RFTConfig)
        end

        include Readers
        override_variant_reader(as_rft_config, AWS::Bedrock::RFTConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::RFTConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DistillationConfig | Variants::RftConfig | Unknown

    define_variant_factories(
      {distillation_config, DistillationConfig, AWS::Bedrock::DistillationConfig},
      {rft_config, RftConfig, AWS::Bedrock::RFTConfig},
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
                 when "distillationConfig" then Variants::DistillationConfig.new(pull)
                 when "rftConfig"          then Variants::RftConfig.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CustomizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CustomizationConfig",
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
              in Variants::DistillationConfig then "distillationConfig"
              in Variants::RftConfig          then "rftConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::CustomizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::CustomizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::CustomizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::CustomizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::CustomizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::CustomizationType, CustomizationType,
    {FineTuning, "FINE_TUNING", ""},
    {ContinuedPreTraining, "CONTINUED_PRE_TRAINING", ""},
    {Distillation, "DISTILLATION", ""},
    {ReinforcementFineTuning, "REINFORCEMENT_FINE_TUNING", ""},
    {Imported, "IMPORTED", ""},
  )

  # For a Distillation job, the status details for the data processing
  # sub-task of the job.
  class DataProcessingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the data processing sub-task of the job.
    member status : (AWS::Bedrock::JobStatusDetails | ::String), "status", converter: AWS::Bedrock::Converters::JobStatusDetails

    # The start time of the data processing sub-task of the job.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The latest update to the data processing sub-task of the job.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The data retention mode for the account. Valid values are:
  #
  # - `default` – The standard data handling for the model applies.
  # - `none` – Zero data retention.
  # - `aws_review` – Amazon Web Services may review the request data. The
  #   data is not shared with the model provider. A model must support this
  #   mode to be invoked under it.
  # - `provider_data_share` – Data may be shared with the model provider.
  # - `inherit` – No data retention mode is set at this scope.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::DataRetentionMode, DataRetentionMode,
    {Default, "default", ""},
    {None, "none", ""},
    {AwsReview, "aws_review", ""},
    {ProviderDataShare, "provider_data_share", ""},
    {Inherit, "inherit", ""},
  )

  # You provide the Amazon S3 destination and AWS Key Management Service
  # (AWS KMS) key for retained data.
  #
  # Before saving a customer-managed destination, Amazon Bedrock validates
  # that you can use the bucket and key and that their resource policies
  # permit the required Amazon Bedrock access. If validation fails, Amazon
  # Bedrock rejects the configuration without saving it.
  #
  # You need `s3:PutObject`, `s3:GetObject`, `kms:GenerateDataKey`, and
  # `kms:Decrypt` permissions. The Amazon S3 bucket policy must allow the
  # Amazon Bedrock service principal, `bedrock.amazonaws.com`, to put, get,
  # and delete objects with conditions appropriate to the configuration
  # scope.
  #
  # Use `aws:SourceAccount` for account scope, `aws:SourceOrgID` for
  # organization scope, and both `aws:SourceAccount` and the project's
  # `aws:SourceArn` for project scope. Validation rejects resource policies
  # that allow the service principal to access the destination without the
  # required scope conditions.
  #
  # The key policy must permit `kms:GenerateDataKey` and `kms:Decrypt` for
  # both uses of the key: direct use by Amazon Bedrock with the scope
  # conditions, and use through Amazon S3 with a `kms:ViaService` condition
  # for the bucket's Region and `kms:EncryptionContext:aws:s3:arn` scoped to
  # the bucket.
  class DataRetentionStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer managed AWS Key
    # Management Service (AWS KMS) key you use to encrypt retained data.
    # Specify an enabled symmetric encryption key in the AWS Region where
    # you register the configuration. You cannot specify a key alias.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 bucket that receives
    # retained data. The bucket must be in the AWS Region where you register
    # the configuration.
    member s3_bucket_arn : ::String, "s3BucketArn", required: true

    # **Required.**
    # The AWS account ID of the destination bucket's owner. You must specify
    # the owner, even when the bucket belongs to another account. Amazon
    # Bedrock uses this ID to verify bucket ownership for each delivery
    # request.
    member s3_bucket_owner : ::String, "s3BucketOwner", required: true

    define_shape_methods
  end

  # Where a scope's retained data is delivered. Clients must tolerate
  # unknown values.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::DataRetentionStorageDestination, DataRetentionStorageDestination,
    {CustomerManaged, "customer_managed", "Stores retained data in the Amazon S3 bucket you specify and encrypts it\nwith the AWS KMS key you specify. You must provide `storageConfiguration`."},
    {AmazonManaged, "amazon_managed", "Retained data uses Amazon-managed storage. Do not provide\n`storageConfiguration`."},
  )

  # Model provider owning a retention storage configuration. Clients must
  # tolerate unknown values.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::DataRetentionStorageModelProvider, DataRetentionStorageModelProvider,
    {Anthropic, "anthropic", "The Anthropic model provider."},
    {Openai, "openai", "The OpenAI model provider."},
  )

  # Validation state of a configured destination resource. Clients must
  # tolerate unknown values.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::DataRetentionStorageResourceStatus, DataRetentionStorageResourceStatus,
    {Pending, "pending", "Validation of the destination resource is pending."},
    {Active, "active", "The destination resource has passed validation."},
    {AccessDenied, "access_denied", "Access to the destination resource was denied."},
  )

  # Scope addressed by a retention storage operation. Clients must tolerate
  # unknown values.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::DataRetentionStorageScope, DataRetentionStorageScope,
    {Account, "account", "The calling AWS account."},
    {Organization, "organization", "The calling account's organization."},
    {Project, "project", "The named project addressed by the request."},
  )

  # Identifies the model provider whose account retention storage
  # configuration to delete.
  class DeleteAccountDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    define_shape_methods
  end

  # A successful deletion returns no response fields.
  class DeleteAccountDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAutomatedReasoningPolicyBuildWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # build workflow you want to delete.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow to delete.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    # **Required.**
    # The timestamp when the build workflow was last updated. This is used
    # for optimistic concurrency control to prevent accidental deletion of
    # workflows that have been modified.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "updatedAt", format: "date-time"}

    define_shape_methods
  end

  class DeleteAutomatedReasoningPolicyBuildWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAutomatedReasoningPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy to
    # delete.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # Specifies whether to force delete the automated reasoning policy even
    # if it has active resources. When `false`, Amazon Bedrock validates if
    # all artifacts have been deleted (e.g. policy version, test case, test
    # result) for a policy before deletion. When `true`, Amazon Bedrock will
    # delete the policy and all its artifacts without validation. Default is
    # `false`.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    define_shape_methods
  end

  class DeleteAutomatedReasoningPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAutomatedReasoningPolicyTestCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy that
    # contains the test.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the test to delete.
    member test_case_id : ::String, "testCaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "testCaseId"}

    # **Required.**
    # The timestamp when the test was last updated. This is used as a
    # concurrency token to prevent conflicting modifications.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "updatedAt", format: "date-time"}

    define_shape_methods
  end

  class DeleteAutomatedReasoningPolicyTestCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCustomModelDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the custom model deployment
    # to delete.
    member custom_model_deployment_identifier : ::String, "customModelDeploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "customModelDeploymentIdentifier"}

    define_shape_methods
  end

  class DeleteCustomModelDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCustomModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the model to delete.
    member model_identifier : ::String, "modelIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "modelIdentifier"}

    define_shape_methods
  end

  class DeleteCustomModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEnforcedGuardrailConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique ID for the account enforced configuration.
    member config_id : ::String, "configId", ignore_serialize: true, required: true, http: {location: :label, wire: "configId"}

    define_shape_methods
  end

  class DeleteEnforcedGuardrailConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFoundationModelAgreementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Model Id of the model access to delete.
    member model_id : ::String, "modelId", required: true

    define_shape_methods
  end

  class DeleteFoundationModelAgreementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the guardrail. This can be an ID or the ARN.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "guardrailIdentifier"}

    # The version of the guardrail.
    member guardrail_version : ::String, "guardrailVersion", ignore_serialize: true, http: {location: :query, wire: "guardrailVersion"}

    define_shape_methods
  end

  class DeleteGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteImportedModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the imported model to delete.
    member model_identifier : ::String, "modelIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "modelIdentifier"}

    define_shape_methods
  end

  class DeleteImportedModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInferenceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or ID of the application inference
    # profile to delete.
    member inference_profile_identifier : ::String, "inferenceProfileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "inferenceProfileIdentifier"}

    define_shape_methods
  end

  class DeleteInferenceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMarketplaceModelEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint you want to delete.
    member endpoint_arn : ::String, "endpointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointArn"}

    define_shape_methods
  end

  class DeleteMarketplaceModelEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteModelInvocationLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeleteModelInvocationLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Identifies the model provider whose organization retention storage
  # configuration to delete.
  class DeleteOrganizationDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    define_shape_methods
  end

  # A successful deletion returns no response fields.
  class DeleteOrganizationDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Identifies the project and model provider whose retention storage
  # configuration to delete.
  class DeleteProjectDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of a named project owned by the calling account in this
    # AWS Region. The default project is not supported; use the
    # account-level retention storage operations instead.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    define_shape_methods
  end

  # A successful deletion returns no response fields.
  class DeleteProjectDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePromptRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the prompt router to delete.
    member prompt_router_arn : ::String, "promptRouterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "promptRouterArn"}

    define_shape_methods
  end

  class DeletePromptRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteProvisionedModelThroughputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the Provisioned Throughput.
    member provisioned_model_id : ::String, "provisionedModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "provisionedModelId"}

    define_shape_methods
  end

  class DeleteProvisionedModelThroughputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Bedrock resource to which this resource policy applies.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterMarketplaceModelEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint you want to deregister.
    member endpoint_arn : ::String, "endpointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointArn"}

    define_shape_methods
  end

  class DeregisterMarketplaceModelEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Dimensional price rate.
  class DimensionalPriceRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Dimension for the price rate.
    member dimension : ::String, "dimension"

    # Single-dimensional rate information.
    member price : ::String, "price"

    # Description of the price rate.
    member description : ::String, "description"

    # Unit associated with the price.
    member unit : ::String, "unit"

    define_shape_methods
  end

  # Settings for distilling a foundation model into a smaller and more
  # efficient model.
  class DistillationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The teacher model configuration.
    member teacher_model_config : AWS::Bedrock::TeacherModelConfig, "teacherModelConfig", required: true

    define_shape_methods
  end

  # Specifies the configuration for the endpoint.
  module EndpointConfig
    module Readers
      define_variant_readers(
        {as_sage_maker, Variants::SageMaker, AWS::Bedrock::SageMakerEndpoint},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration specific to Amazon SageMaker for the endpoint.
      class SageMaker
        getter value : AWS::Bedrock::SageMakerEndpoint

        def initialize(@value : AWS::Bedrock::SageMakerEndpoint)
        end

        include Readers
        override_variant_reader(as_sage_maker, AWS::Bedrock::SageMakerEndpoint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::SageMakerEndpoint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SageMaker | Unknown

    define_variant_factories(
      {sage_maker, SageMaker, AWS::Bedrock::SageMakerEndpoint},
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
                 when "sageMaker" then Variants::SageMaker.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EndpointConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EndpointConfig",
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
              in Variants::SageMaker then "sageMaker"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::EndpointConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::EndpointConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::EndpointConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::EndpointConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::EndpointConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::EntitlementAvailability, EntitlementAvailability,
    {Available, "AVAILABLE", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
  )

  # Contains the ARN of the Amazon Bedrock model or [inference
  # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html)
  # specified in your evaluation job. Each Amazon Bedrock model supports
  # different `inferenceParams`. To learn more about supported inference
  # parameters for Amazon Bedrock models, see [Inference parameters for
  # foundation
  # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
  #
  # The `inferenceParams` are specified using JSON. To successfully insert
  # JSON as string make sure that all quotations are properly escaped. For
  # example, `"temperature":"0.25"` key value pair would need to be
  # formatted as `\"temperature\":\"0.25\"` to successfully accepted in the
  # request.
  class EvaluationBedrockModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Bedrock model or inference profile specified.
    member model_identifier : ::String, "modelIdentifier", required: true

    # Each Amazon Bedrock support different inference parameters that change
    # how the model behaves during inference.
    member inference_params : ::String, "inferenceParams", default: "{}"

    # Specifies performance settings for the model or inference profile.
    member performance_config : AWS::Bedrock::PerformanceConfiguration, "performanceConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_identifier="
      @model_identifier.inspect(io)
      io << ", inference_params="
      io << "[REDACTED]"
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ">"
    end
  end

  # The configuration details of either an automated or human-based evaluation
  # job.
  module EvaluationConfig
    module Readers
      define_variant_readers(
        {as_automated, Variants::Automated, AWS::Bedrock::AutomatedEvaluationConfig},
        {as_human, Variants::Human, AWS::Bedrock::HumanEvaluationConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains the configuration details of an automated evaluation job that
      # computes metrics.
      class Automated
        getter value : AWS::Bedrock::AutomatedEvaluationConfig

        def initialize(@value : AWS::Bedrock::AutomatedEvaluationConfig)
        end

        include Readers
        override_variant_reader(as_automated, AWS::Bedrock::AutomatedEvaluationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::AutomatedEvaluationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the configuration details of an evaluation job that uses
      # human workers.
      class Human
        getter value : AWS::Bedrock::HumanEvaluationConfig

        def initialize(@value : AWS::Bedrock::HumanEvaluationConfig)
        end

        include Readers
        override_variant_reader(as_human, AWS::Bedrock::HumanEvaluationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::HumanEvaluationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Automated | Variants::Human | Unknown

    define_variant_factories(
      {automated, Automated, AWS::Bedrock::AutomatedEvaluationConfig},
      {human, Human, AWS::Bedrock::HumanEvaluationConfig},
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
                 when "automated" then Variants::Automated.new(pull)
                 when "human"     then Variants::Human.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationConfig",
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
              in Variants::Automated then "automated"
              in Variants::Human     then "human"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::EvaluationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::EvaluationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::EvaluationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::EvaluationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::EvaluationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Used to specify the name of a built-in prompt dataset and optionally,
  # the Amazon S3 bucket where a custom prompt dataset is saved.
  class EvaluationDataset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Used to specify supported built-in prompt datasets. Valid values are
    # `Builtin.Bold`, `Builtin.BoolQ`, `Builtin.NaturalQuestions`,
    # `Builtin.Gigaword`, `Builtin.RealToxicityPrompts`, `Builtin.TriviaQA`,
    # `Builtin.T-Rex`, `Builtin.WomensEcommerceClothingReviews` and
    # `Builtin.Wikitext2`.
    member name : ::String, "name", required: true

    # For custom prompt datasets, you must specify the location in Amazon S3
    # where the prompt dataset is saved.
    member dataset_location : AWS::Bedrock::EvaluationDatasetLocation::Type, "datasetLocation", converter: AWS::Bedrock::EvaluationDatasetLocation

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", dataset_location="
      @dataset_location.inspect(io)
      io << ">"
    end
  end

  # The location in Amazon S3 where your prompt dataset is stored.
  module EvaluationDatasetLocation
    module Readers
      define_variant_readers(
        {as_s3_uri, Variants::S3Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The S3 URI of the S3 bucket specified in the job.
      class S3Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Uri | Unknown

    define_variant_factories(
      {s3_uri, S3Uri, ::String},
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
                 when "s3Uri" then Variants::S3Uri.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationDatasetLocation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationDatasetLocation",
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
              in Variants::S3Uri then "s3Uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::EvaluationDatasetLocation::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::EvaluationDatasetLocation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::EvaluationDatasetLocation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::EvaluationDatasetLocation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::EvaluationDatasetLocation.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines the prompt datasets, built-in metric names and custom metric
  # names, and the task type.
  class EvaluationDatasetMetricConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The the type of task you want to evaluate for your evaluation job.
    # This applies only to model evaluation jobs and is ignored for
    # knowledge base evaluation jobs.
    member task_type : (AWS::Bedrock::EvaluationTaskType | ::String), "taskType", converter: AWS::Bedrock::Converters::EvaluationTaskType, required: true

    # **Required.**
    # Specifies the prompt dataset.
    member dataset : AWS::Bedrock::EvaluationDataset, "dataset", required: true

    # **Required.**
    # The names of the metrics you want to use for your evaluation job.
    #
    # For knowledge base evaluation jobs that evaluate retrieval only, valid
    # values are "`Builtin.ContextRelevance`", "`Builtin.ContextCoverage`".
    #
    # For knowledge base evaluation jobs that evaluate retrieval with
    # response generation, valid values are "`Builtin.Correctness`",
    # "`Builtin.Completeness`", "`Builtin.Helpfulness`",
    # "`Builtin.LogicalCoherence`", "`Builtin.Faithfulness`",
    # "`Builtin.Harmfulness`", "`Builtin.Stereotyping`",
    # "`Builtin.Refusal`".
    #
    # For automated model evaluation jobs, valid values are
    # "`Builtin.Accuracy`", "`Builtin.Robustness`", and
    # "`Builtin.Toxicity`". In model evaluation jobs that use a LLM as judge
    # you can specify "`Builtin.Correctness`", "`Builtin.Completeness"`,
    # "`Builtin.Faithfulness"`, "`Builtin.Helpfulness`",
    # "`Builtin.Coherence`", "`Builtin.Relevance`",
    # "`Builtin.FollowingInstructions`",
    # "`Builtin.ProfessionalStyleAndTone`", You can also specify the
    # following responsible AI related metrics only for model evaluation job
    # that use a LLM as judge "`Builtin.Harmfulness`",
    # "`Builtin.Stereotyping`", and "`Builtin.Refusal`".
    #
    # For human-based model evaluation jobs, the list of strings must match
    # the `name` parameter specified in `HumanEvaluationCustomMetric`.
    member metric_names : ::Array(::String), "metricNames", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_type="
      @task_type.inspect(io)
      io << ", dataset="
      io << "[REDACTED]"
      io << ", metric_names="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration details of the inference model for an evaluation job.
  #
  # For automated model evaluation jobs, only a single model is supported.
  #
  # For human-based model evaluation jobs, your annotator can compare the
  # responses for up to two different models.
  module EvaluationInferenceConfig
    module Readers
      define_variant_readers(
        {as_models, Variants::Models, ::Array(AWS::Bedrock::EvaluationModelConfig::Type)},
        {as_rag_configs, Variants::RagConfigs, ::Array(AWS::Bedrock::RAGConfig::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies the inference models.
      class Models
        getter value : ::Array(AWS::Bedrock::EvaluationModelConfig::Type)

        def initialize(@value : ::Array(AWS::Bedrock::EvaluationModelConfig::Type))
        end

        include Readers
        override_variant_reader(as_models, ::Array(AWS::Bedrock::EvaluationModelConfig::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::EvaluationModelConfig::Type
          pull.read_array { arr << AWS::Bedrock::EvaluationModelConfig.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::EvaluationModelConfig::JSONArrayConverter.to_json(value, json)
        end
      end

      # Contains the configuration details of the inference for a knowledge
      # base evaluation job, including either the retrieval only configuration
      # or the retrieval with response generation configuration.
      class RagConfigs
        getter value : ::Array(AWS::Bedrock::RAGConfig::Type)

        def initialize(@value : ::Array(AWS::Bedrock::RAGConfig::Type))
        end

        include Readers
        override_variant_reader(as_rag_configs, ::Array(AWS::Bedrock::RAGConfig::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::RAGConfig::Type
          pull.read_array { arr << AWS::Bedrock::RAGConfig.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::RAGConfig::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Models | Variants::RagConfigs | Unknown

    define_variant_factories(
      {models, Models, ::Array(AWS::Bedrock::EvaluationModelConfig::Type)},
      {rag_configs, RagConfigs, ::Array(AWS::Bedrock::RAGConfig::Type)},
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
                 when "models"     then Variants::Models.new(pull)
                 when "ragConfigs" then Variants::RagConfigs.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationInferenceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationInferenceConfig",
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
              in Variants::Models     then "models"
              in Variants::RagConfigs then "ragConfigs"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::EvaluationInferenceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::EvaluationInferenceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::EvaluationInferenceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::EvaluationInferenceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::EvaluationInferenceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Identifies the models, Knowledge Bases, or other RAG sources evaluated
  # in a model or Knowledge Base evaluation job.
  class EvaluationInferenceConfigSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the models used in an Amazon Bedrock model evaluation
    # job. These resources can be models in Amazon Bedrock or models outside
    # of Amazon Bedrock that you use to generate your own inference response
    # data.
    member model_config_summary : AWS::Bedrock::EvaluationModelConfigSummary, "modelConfigSummary"

    # A summary of the RAG resources used in an Amazon Bedrock Knowledge
    # Base evaluation job. These resources can be Knowledge Bases in Amazon
    # Bedrock or RAG sources outside of Amazon Bedrock that you use to
    # generate your own inference response data.
    member rag_config_summary : AWS::Bedrock::EvaluationRagConfigSummary, "ragConfigSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::EvaluationJobStatus, EvaluationJobStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {Deleting, "Deleting", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::EvaluationJobType, EvaluationJobType,
    {Human, "Human", ""},
    {Automated, "Automated", ""},
  )

  # Defines the models used in the model evaluation job.
  module EvaluationModelConfig
    module Readers
      define_variant_readers(
        {as_bedrock_model, Variants::BedrockModel, AWS::Bedrock::EvaluationBedrockModel},
        {as_precomputed_inference_source, Variants::PrecomputedInferenceSource, AWS::Bedrock::EvaluationPrecomputedInferenceSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Defines the Amazon Bedrock model or inference profile and inference
      # parameters you want used.
      class BedrockModel
        getter value : AWS::Bedrock::EvaluationBedrockModel

        def initialize(@value : AWS::Bedrock::EvaluationBedrockModel)
        end

        include Readers
        override_variant_reader(as_bedrock_model, AWS::Bedrock::EvaluationBedrockModel)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::EvaluationBedrockModel.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Defines the model used to generate inference response data for a model
      # evaluation job where you provide your own inference response data.
      class PrecomputedInferenceSource
        getter value : AWS::Bedrock::EvaluationPrecomputedInferenceSource

        def initialize(@value : AWS::Bedrock::EvaluationPrecomputedInferenceSource)
        end

        include Readers
        override_variant_reader(as_precomputed_inference_source, AWS::Bedrock::EvaluationPrecomputedInferenceSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::EvaluationPrecomputedInferenceSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BedrockModel | Variants::PrecomputedInferenceSource | Unknown

    define_variant_factories(
      {bedrock_model, BedrockModel, AWS::Bedrock::EvaluationBedrockModel},
      {precomputed_inference_source, PrecomputedInferenceSource, AWS::Bedrock::EvaluationPrecomputedInferenceSource},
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
                 when "bedrockModel"               then Variants::BedrockModel.new(pull)
                 when "precomputedInferenceSource" then Variants::PrecomputedInferenceSource.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationModelConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationModelConfig",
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
              in Variants::BedrockModel               then "bedrockModel"
              in Variants::PrecomputedInferenceSource then "precomputedInferenceSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::EvaluationModelConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::EvaluationModelConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::EvaluationModelConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::EvaluationModelConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::EvaluationModelConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # A summary of the models used in an Amazon Bedrock model evaluation job.
  # These resources can be models in Amazon Bedrock or models outside of
  # Amazon Bedrock that you use to generate your own inference response
  # data.
  class EvaluationModelConfigSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Names (ARNs) of the models used for the evaluation
    # job.
    member bedrock_model_identifiers : ::Array(::String), "bedrockModelIdentifiers"

    # A label that identifies the models used for a model evaluation job
    # where you provide your own inference response data.
    member precomputed_inference_source_identifiers : ::Array(::String), "precomputedInferenceSourceIdentifiers"

    define_shape_methods
  end

  # The Amazon S3 location where the results of your evaluation job are
  # saved.
  class EvaluationOutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 URI where the results of the evaluation job are saved.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # A summary of a model used for a model evaluation job where you provide
  # your own inference response data.
  class EvaluationPrecomputedInferenceSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A label that identifies a model used in a model evaluation job where
    # you provide your own inference response data.
    member inference_source_identifier : ::String, "inferenceSourceIdentifier", required: true

    define_shape_methods
  end

  # A summary of a RAG source used for a Knowledge Base evaluation job where
  # you provide your own inference response data.
  module EvaluationPrecomputedRagSourceConfig
    module Readers
      define_variant_readers(
        {as_retrieve_source_config, Variants::RetrieveSourceConfig, AWS::Bedrock::EvaluationPrecomputedRetrieveSourceConfig},
        {as_retrieve_and_generate_source_config, Variants::RetrieveAndGenerateSourceConfig, AWS::Bedrock::EvaluationPrecomputedRetrieveAndGenerateSourceConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A summary of a RAG source used for a retrieve-only Knowledge Base
      # evaluation job where you provide your own inference response data.
      class RetrieveSourceConfig
        getter value : AWS::Bedrock::EvaluationPrecomputedRetrieveSourceConfig

        def initialize(@value : AWS::Bedrock::EvaluationPrecomputedRetrieveSourceConfig)
        end

        include Readers
        override_variant_reader(as_retrieve_source_config, AWS::Bedrock::EvaluationPrecomputedRetrieveSourceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::EvaluationPrecomputedRetrieveSourceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A summary of a RAG source used for a retrieve-and-generate Knowledge
      # Base evaluation job where you provide your own inference response
      # data.
      class RetrieveAndGenerateSourceConfig
        getter value : AWS::Bedrock::EvaluationPrecomputedRetrieveAndGenerateSourceConfig

        def initialize(@value : AWS::Bedrock::EvaluationPrecomputedRetrieveAndGenerateSourceConfig)
        end

        include Readers
        override_variant_reader(as_retrieve_and_generate_source_config, AWS::Bedrock::EvaluationPrecomputedRetrieveAndGenerateSourceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::EvaluationPrecomputedRetrieveAndGenerateSourceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RetrieveSourceConfig | Variants::RetrieveAndGenerateSourceConfig | Unknown

    define_variant_factories(
      {retrieve_source_config, RetrieveSourceConfig, AWS::Bedrock::EvaluationPrecomputedRetrieveSourceConfig},
      {retrieve_and_generate_source_config, RetrieveAndGenerateSourceConfig, AWS::Bedrock::EvaluationPrecomputedRetrieveAndGenerateSourceConfig},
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
                 when "retrieveSourceConfig"            then Variants::RetrieveSourceConfig.new(pull)
                 when "retrieveAndGenerateSourceConfig" then Variants::RetrieveAndGenerateSourceConfig.new(pull)
                 else                                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationPrecomputedRagSourceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationPrecomputedRagSourceConfig",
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
              in Variants::RetrieveSourceConfig            then "retrieveSourceConfig"
              in Variants::RetrieveAndGenerateSourceConfig then "retrieveAndGenerateSourceConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::EvaluationPrecomputedRagSourceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::EvaluationPrecomputedRagSourceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::EvaluationPrecomputedRagSourceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::EvaluationPrecomputedRagSourceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::EvaluationPrecomputedRagSourceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # A summary of a RAG source used for a retrieve-and-generate Knowledge
  # Base evaluation job where you provide your own inference response data.
  class EvaluationPrecomputedRetrieveAndGenerateSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A label that identifies the RAG source used for a
    # retrieve-and-generate Knowledge Base evaluation job where you provide
    # your own inference response data.
    member rag_source_identifier : ::String, "ragSourceIdentifier", required: true

    define_shape_methods
  end

  # A summary of a RAG source used for a retrieve-only Knowledge Base
  # evaluation job where you provide your own inference response data.
  class EvaluationPrecomputedRetrieveSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A label that identifies the RAG source used for a retrieve-only
    # Knowledge Base evaluation job where you provide your own inference
    # response data.
    member rag_source_identifier : ::String, "ragSourceIdentifier", required: true

    define_shape_methods
  end

  # A summary of the RAG resources used in an Amazon Bedrock Knowledge Base
  # evaluation job. These resources can be Knowledge Bases in Amazon Bedrock
  # or RAG sources outside of Amazon Bedrock that you use to generate your
  # own inference response data.
  class EvaluationRagConfigSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Names (ARNs) of the Knowledge Base resources used
    # for a Knowledge Base evaluation job where Amazon Bedrock invokes the
    # Knowledge Base for you.
    member bedrock_knowledge_base_identifiers : ::Array(::String), "bedrockKnowledgeBaseIdentifiers"

    # A label that identifies the RAG sources used for a Knowledge Base
    # evaluation job where you provide your own inference response data.
    member precomputed_rag_source_identifiers : ::Array(::String), "precomputedRagSourceIdentifiers"

    define_shape_methods
  end

  # Summary information of an evaluation job.
  class EvaluationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluation job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The name for the evaluation job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The current status of the evaluation job.
    member status : (AWS::Bedrock::EvaluationJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::EvaluationJobStatus, required: true

    # **Required.**
    # The time the evaluation job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Specifies whether the evaluation job is automated or human-based.
    member job_type : (AWS::Bedrock::EvaluationJobType | ::String), "jobType", converter: AWS::Bedrock::Converters::EvaluationJobType, required: true

    # **Required.**
    # The type of task for model evaluation.
    member evaluation_task_types : ::Array((AWS::Bedrock::EvaluationTaskType | ::String)), "evaluationTaskTypes", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::EvaluationTaskType), required: true

    # **Deprecated since 2025-03-07.** Inference identifiers should be
    # retrieved from the inferenceConfigSummary
    #
    # The Amazon Resource Names (ARNs) of the model(s) used for the
    # evaluation job.
    member model_identifiers : ::Array(::String), "modelIdentifiers", default: ::Array(::String).new

    # **Deprecated since 2025-03-07.** Inference identifiers should be
    # retrieved from the inferenceConfigSummary
    #
    # The Amazon Resource Names (ARNs) of the knowledge base resources used
    # for a knowledge base evaluation job.
    member rag_identifiers : ::Array(::String), "ragIdentifiers"

    # The Amazon Resource Names (ARNs) of the models used to compute the
    # metrics for a knowledge base evaluation job.
    member evaluator_model_identifiers : ::Array(::String), "evaluatorModelIdentifiers"

    # The Amazon Resource Names (ARNs) of the models used to compute custom
    # metrics in an Amazon Bedrock evaluation job.
    member custom_metrics_evaluator_model_identifiers : ::Array(::String), "customMetricsEvaluatorModelIdentifiers"

    # Identifies the models, Knowledge Bases, or other RAG sources evaluated
    # in a model or Knowledge Base evaluation job.
    member inference_config_summary : AWS::Bedrock::EvaluationInferenceConfigSummary, "inferenceConfigSummary"

    # Specifies whether the evaluation job is for evaluating a model or
    # evaluating a knowledge base (retrieval and response generation).
    member application_type : (AWS::Bedrock::ApplicationType | ::String), "applicationType", converter: AWS::Bedrock::Converters::ApplicationType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::EvaluationTaskType, EvaluationTaskType,
    {Summarization, "Summarization", ""},
    {Classification, "Classification", ""},
    {QuestionAndAnswer, "QuestionAndAnswer", ""},
    {Generation, "Generation", ""},
    {Custom, "Custom", ""},
  )

  # Specifies the model configuration for the evaluator model.
  # `EvaluatorModelConfig` is required for evaluation jobs that use a
  # knowledge base or in model evaluation job that use a model as judge. This
  # model computes all evaluation related metrics.
  module EvaluatorModelConfig
    module Readers
      define_variant_readers(
        {as_bedrock_evaluator_models, Variants::BedrockEvaluatorModels, ::Array(AWS::Bedrock::BedrockEvaluatorModel)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The evaluator model used in knowledge base evaluation job or in model
      # evaluation job that use a model as judge. This model computes all
      # evaluation related metrics.
      class BedrockEvaluatorModels
        getter value : ::Array(AWS::Bedrock::BedrockEvaluatorModel)

        def initialize(@value : ::Array(AWS::Bedrock::BedrockEvaluatorModel))
        end

        include Readers
        override_variant_reader(as_bedrock_evaluator_models, ::Array(AWS::Bedrock::BedrockEvaluatorModel))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::BedrockEvaluatorModel
          pull.read_array { arr << AWS::Bedrock::BedrockEvaluatorModel.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BedrockEvaluatorModels | Unknown

    define_variant_factories(
      {bedrock_evaluator_models, BedrockEvaluatorModels, ::Array(AWS::Bedrock::BedrockEvaluatorModel)},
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
                 when "bedrockEvaluatorModels" then Variants::BedrockEvaluatorModels.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluatorModelConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluatorModelConfig",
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
              in Variants::BedrockEvaluatorModels then "bedrockEvaluatorModels"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::EvaluatorModelConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::EvaluatorModelConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::EvaluatorModelConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::EvaluatorModelConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::EvaluatorModelConfig.to_json(__v, json) } }
        end
      end
    end
  end

  class ExportAutomatedReasoningPolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy to
    # export. Can be either the unversioned ARN for the draft policy or a
    # versioned ARN for a specific policy version.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    define_shape_methods
  end

  class ExportAutomatedReasoningPolicyVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The exported policy definition containing the formal logic rules,
    # variables, and custom variable types.
    member policy_definition : AWS::Bedrock::AutomatedReasoningPolicyDefinition, "policyDefinition", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "policyDefinition"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The unique external source of the content contained in the wrapper
  # object.
  class ExternalSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source type of the external source wrapper object.
    member source_type : (AWS::Bedrock::ExternalSourceType | ::String), "sourceType", converter: AWS::Bedrock::Converters::ExternalSourceType, required: true

    # The S3 location of the external source wrapper object.
    member s3_location : AWS::Bedrock::S3ObjectDoc, "s3Location"

    # The identifier, content type, and data of the external source wrapper
    # object.
    member byte_content : AWS::Bedrock::ByteContentDoc, "byteContent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_type="
      @source_type.inspect(io)
      io << ", s3_location="
      @s3_location.inspect(io)
      io << ", byte_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ExternalSourceType, ExternalSourceType,
    {S3, "S3", ""},
    {ByteContent, "BYTE_CONTENT", ""},
  )

  # The response generation configuration of the external source wrapper
  # object.
  class ExternalSourcesGenerationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the template for the prompt for the external source wrapper
    # object.
    member prompt_template : AWS::Bedrock::PromptTemplate, "promptTemplate"

    # Configuration details for the guardrail.
    member guardrail_configuration : AWS::Bedrock::GuardrailConfiguration, "guardrailConfiguration"

    # Configuration details for inference when using `RetrieveAndGenerate`
    # to generate responses while using an external source.
    member kb_inference_config : AWS::Bedrock::KbInferenceConfig, "kbInferenceConfig"

    # Additional model parameters and their corresponding values not
    # included in the text inference configuration for an external source.
    # Takes in custom model parameters specific to the language model being
    # used.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_template="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", kb_inference_config="
      @kb_inference_config.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ">"
    end
  end

  # The configuration of the external source wrapper object in the
  # `retrieveAndGenerate` function.
  class ExternalSourcesRetrieveAndGenerateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the foundation model or [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html)
    # used to generate responses.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The document for the external source wrapper object in the
    # `retrieveAndGenerate` function.
    member sources : ::Array(AWS::Bedrock::ExternalSource), "sources", required: true

    # Contains configurations details for response generation based on
    # retrieved text chunks.
    member generation_configuration : AWS::Bedrock::ExternalSourcesGenerationConfiguration, "generationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_arn="
      @model_arn.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", generation_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies a field to be used during the reranking process in a Knowledge
  # Base vector search. This structure identifies metadata fields that
  # should be considered when reordering search results to improve
  # relevance.
  class FieldForReranking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the metadata field to be used during the reranking
    # process.
    member field_name : ::String, "fieldName", required: true

    define_shape_methods
  end

  # Specifies the name of the metadata attribute/field to apply filters. You
  # must match the name of the attribute/field in your data source/document
  # metadata.
  class FilterAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of metadata attribute/field, which must match the name in
    # your data source/document metadata.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the metadata attribute/field.
    member value : ::AWS::Document, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::FineTuningJobStatus, FineTuningJobStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
  )

  # Information about a foundation model.
  class FoundationModelDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model Amazon Resource Name (ARN).
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The model identifier.
    member model_id : ::String, "modelId", required: true

    # The model name.
    member model_name : ::String, "modelName"

    # The model's provider name.
    member provider_name : ::String, "providerName"

    # The input modalities that the model supports.
    member input_modalities : ::Array((AWS::Bedrock::ModelModality | ::String)), "inputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::ModelModality)

    # The output modalities that the model supports.
    member output_modalities : ::Array((AWS::Bedrock::ModelModality | ::String)), "outputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::ModelModality)

    # Indicates whether the model supports streaming.
    member response_streaming_supported : ::Bool, "responseStreamingSupported"

    # The customization that the model supports.
    member customizations_supported : ::Array((AWS::Bedrock::ModelCustomization | ::String)), "customizationsSupported", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::ModelCustomization)

    # The inference types that the model supports.
    member inference_types_supported : ::Array((AWS::Bedrock::InferenceType | ::String)), "inferenceTypesSupported", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::InferenceType)

    # Contains details about whether a model version is available or
    # deprecated
    member model_lifecycle : AWS::Bedrock::FoundationModelLifecycle, "modelLifecycle"

    define_shape_methods
  end

  # Details about whether a model version is available or deprecated.
  class FoundationModelLifecycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether a model version is available (`ACTIVE`) or
    # deprecated (`LEGACY`.
    member status : (AWS::Bedrock::FoundationModelLifecycleStatus | ::String), "status", converter: AWS::Bedrock::Converters::FoundationModelLifecycleStatus, required: true

    # Launch time when the model first becomes available
    member start_of_life_time : ::Time, "startOfLifeTime", converter: AWS::JSON::DateTimeStringConverter

    # Time when the model is no longer available for use
    member end_of_life_time : ::Time, "endOfLifeTime", converter: AWS::JSON::DateTimeStringConverter

    # Time when the model enters legacy state. Models in legacy state can
    # still be used, but users should plan to transition to an Active model
    # before the end of life time
    member legacy_time : ::Time, "legacyTime", converter: AWS::JSON::DateTimeStringConverter

    # Public extended access portion of the legacy period, when users should
    # expect higher pricing
    member public_extended_access_time : ::Time, "publicExtendedAccessTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::FoundationModelLifecycleStatus, FoundationModelLifecycleStatus,
    {Active, "ACTIVE", ""},
    {Legacy, "LEGACY", ""},
  )

  # Summary information for a foundation model.
  class FoundationModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the foundation model.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The model ID of the foundation model.
    member model_id : ::String, "modelId", required: true

    # The name of the model.
    member model_name : ::String, "modelName"

    # The model's provider name.
    member provider_name : ::String, "providerName"

    # The input modalities that the model supports.
    member input_modalities : ::Array((AWS::Bedrock::ModelModality | ::String)), "inputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::ModelModality)

    # The output modalities that the model supports.
    member output_modalities : ::Array((AWS::Bedrock::ModelModality | ::String)), "outputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::ModelModality)

    # Indicates whether the model supports streaming.
    member response_streaming_supported : ::Bool, "responseStreamingSupported"

    # Whether the model supports fine-tuning or continual pre-training.
    member customizations_supported : ::Array((AWS::Bedrock::ModelCustomization | ::String)), "customizationsSupported", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::ModelCustomization)

    # The inference types that the model supports.
    member inference_types_supported : ::Array((AWS::Bedrock::InferenceType | ::String)), "inferenceTypesSupported", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::InferenceType)

    # Contains details about whether a model version is available or
    # deprecated.
    member model_lifecycle : AWS::Bedrock::FoundationModelLifecycle, "modelLifecycle"

    define_shape_methods
  end

  # The configuration details for response generation based on retrieved
  # text chunks.
  class GenerationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the template for the prompt that's sent to the model for
    # response generation.
    member prompt_template : AWS::Bedrock::PromptTemplate, "promptTemplate"

    # Contains configuration details for the guardrail.
    member guardrail_configuration : AWS::Bedrock::GuardrailConfiguration, "guardrailConfiguration"

    # Contains configuration details for inference for knowledge base
    # retrieval and response generation.
    member kb_inference_config : AWS::Bedrock::KbInferenceConfig, "kbInferenceConfig"

    # Additional model parameters and corresponding values not included in
    # the `textInferenceConfig` structure for a knowledge base. This allows
    # you to provide custom model parameters specific to the language model
    # being used.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_template="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", kb_inference_config="
      @kb_inference_config.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ">"
    end
  end

  class GetAccountDataRetentionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountDataRetentionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data retention mode configured for the account.
    member mode : (AWS::Bedrock::DataRetentionMode | ::String), "mode", converter: AWS::Bedrock::Converters::DataRetentionMode, required: true

    # The time at which the data retention mode was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Identifies the model provider whose account retention storage
  # configuration to retrieve.
  class GetAccountDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    define_shape_methods
  end

  # The calling account's stored retention storage configuration for the
  # requested model provider.
  class GetAccountDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scope addressed by the operation that returned this record.
    member scope : (AWS::Bedrock::DataRetentionStorageScope | ::String), "scope", converter: AWS::Bedrock::Converters::DataRetentionStorageScope, required: true

    # **Required.**
    # Model provider this configuration applies to.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, required: true

    # **Required.**
    # Where this record delivers retained data.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # **Required.**
    # Time the stored record last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The stored destination and key. Present only when storageDestination
    # is customer_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    # Validation state of the KMS key. Present only when storageDestination
    # is customer_managed.
    member kms_key_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "kmsKeyStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    # Validation state of the bucket. Present only when storageDestination
    # is customer_managed.
    member s3_bucket_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "s3BucketStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    define_shape_methods
  end

  # Get Advanced Prompt Optimization Job Request
  class GetAdvancedPromptOptimizationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN or ID of the advanced prompt optimization job.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods
  end

  # Get Advanced Prompt Optimization Job Response
  class GetAdvancedPromptOptimizationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the advanced prompt optimization
    # job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The name of the advanced prompt optimization job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The status of the advanced prompt optimization job.
    member job_status : (AWS::Bedrock::AdvancedPromptOptimizationJobStatus | ::String), "jobStatus", converter: AWS::Bedrock::Converters::AdvancedPromptOptimizationJobStatus, required: true

    # **Required.**
    # The input data configuration for the optimization job.
    member input_config : AWS::Bedrock::AdvancedPromptOptimizationInputConfig, "inputConfig", required: true

    # **Required.**
    # The output data configuration for the optimization job.
    member output_config : AWS::Bedrock::AdvancedPromptOptimizationOutputConfig, "outputConfig", required: true

    # **Required.**
    # The time at which the advanced prompt optimization job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The model configurations used in the optimization job.
    member model_configurations : ::Array(AWS::Bedrock::ModelConfiguration), "modelConfigurations", required: true

    # The description of the advanced prompt optimization job.
    member job_description : ::String, "jobDescription"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # output data.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # The time at which the advanced prompt optimization job was last
    # modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # If the job failed, a message describing the reason for the failure.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyAnnotationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # annotations you want to retrieve.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow whose annotations you want
    # to retrieve.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyAnnotationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The name of the Automated Reasoning policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the build workflow.
    member build_workflow_id : ::String, "buildWorkflowId", required: true

    # **Required.**
    # The current set of annotations containing rules, variables, and types
    # extracted from the source documents. These can be modified before
    # finalizing the policy.
    member annotations : ::Array(AWS::Bedrock::AutomatedReasoningPolicyAnnotation::Type), "annotations", converter: AWS::Bedrock::AutomatedReasoningPolicyAnnotation::JSONArrayConverter, required: true

    # **Required.**
    # A hash value representing the current state of the annotations. This
    # is used for optimistic concurrency control when updating annotations.
    member annotation_set_hash : ::String, "annotationSetHash", required: true

    # **Required.**
    # The timestamp when the annotations were last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", build_workflow_id="
      @build_workflow_id.inspect(io)
      io << ", annotations="
      io << "[REDACTED]"
      io << ", annotation_set_hash="
      @annotation_set_hash.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetAutomatedReasoningPolicyBuildWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # build workflow you want to retrieve.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow to retrieve.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyBuildWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The unique identifier of the build workflow.
    member build_workflow_id : ::String, "buildWorkflowId", required: true

    # **Required.**
    # The current status of the build workflow (e.g., RUNNING, COMPLETED,
    # FAILED, CANCELLED).
    member status : (AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowStatus | ::String), "status", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildWorkflowStatus, required: true

    # **Required.**
    # The type of build workflow being executed (e.g., DOCUMENT_INGESTION,
    # POLICY_REPAIR).
    member build_workflow_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowType | ::String), "buildWorkflowType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildWorkflowType, required: true

    # **Required.**
    # The timestamp when the build workflow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the build workflow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the source document used in the build workflow.
    member document_name : ::String, "documentName"

    # The content type of the source document (e.g., text/plain,
    # application/pdf).
    member document_content_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildDocumentContentType | ::String), "documentContentType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildDocumentContentType

    # A detailed description of the document's content and how it should be
    # used in the policy generation process.
    member document_description : ::String, "documentDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", build_workflow_id="
      @build_workflow_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", build_workflow_type="
      @build_workflow_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", document_name="
      io << "[REDACTED]"
      io << ", document_content_type="
      @document_content_type.inspect(io)
      io << ", document_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAutomatedReasoningPolicyBuildWorkflowResultAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # build workflow assets you want to retrieve.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow whose result assets you
    # want to retrieve.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    # **Required.**
    # The type of asset to retrieve (e.g., BUILD_LOG, QUALITY_REPORT,
    # POLICY_DEFINITION, GENERATED_TEST_CASES, POLICY_SCENARIOS,
    # FIDELITY_REPORT, ASSET_MANIFEST, SOURCE_DOCUMENT).
    member asset_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssetType | ::String), "assetType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildResultAssetType, ignore_serialize: true, required: true, http: {location: :query, wire: "assetType"}

    # The unique identifier of the specific asset to retrieve when multiple
    # assets of the same type exist. This is required when retrieving
    # SOURCE_DOCUMENT assets, as multiple source documents may have been
    # used in the workflow. The asset ID can be obtained from the asset
    # manifest.
    member asset_id : ::String, "assetId", ignore_serialize: true, http: {location: :query, wire: "assetId"}

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyBuildWorkflowResultAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The unique identifier of the build workflow.
    member build_workflow_id : ::String, "buildWorkflowId", required: true

    # The requested build workflow asset. This is a union type that returns
    # only one of the available asset types (logs, reports, or generated
    # artifacts) based on the specific asset type requested in the API call.
    member build_workflow_assets : AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssets::Type, "buildWorkflowAssets", converter: AWS::Bedrock::AutomatedReasoningPolicyBuildResultAssets

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", build_workflow_id="
      @build_workflow_id.inspect(io)
      io << ", build_workflow_assets="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAutomatedReasoningPolicyNextScenarioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy for
    # which you want to get the next test scenario.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow associated with the test
    # scenarios.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyNextScenarioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy.
    member policy_arn : ::String, "policyArn", required: true

    # The next test scenario to validate, including the test expression and
    # expected results.
    member scenario : AWS::Bedrock::AutomatedReasoningPolicyScenario, "scenario"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", scenario="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAutomatedReasoningPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy to
    # retrieve. Can be either the unversioned ARN for the draft policy or an
    # ARN for a specific policy version.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the policy.
    member version : ::String, "version", required: true

    # **Required.**
    # The unique identifier of the policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The hash of the policy definition used as a concurrency token.
    member definition_hash : ::String, "definitionHash", required: true

    # **Required.**
    # The timestamp when the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the policy.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # automated reasoning policy and its associated artifacts. If a KMS key
    # is not provided during the initial
    # CreateAutomatedReasoningPolicyRequest, the kmsKeyArn won't be included
    # in the GetAutomatedReasoningPolicyResponse.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The timestamp when the policy was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", definition_hash="
      @definition_hash.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  class GetAutomatedReasoningPolicyTestCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy that
    # contains the test.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the test to retrieve.
    member test_case_id : ::String, "testCaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "testCaseId"}

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyTestCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy that contains the test.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The test details including the content, query, expected result, and
    # metadata.
    member test_case : AWS::Bedrock::AutomatedReasoningPolicyTestCase, "testCase", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", test_case="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAutomatedReasoningPolicyTestResultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The build workflow identifier. The build workflow must display a
    # `COMPLETED` status to get results.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    # **Required.**
    # The unique identifier of the test for which to retrieve results.
    member test_case_id : ::String, "testCaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "testCaseId"}

    define_shape_methods
  end

  class GetAutomatedReasoningPolicyTestResultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The test result containing validation findings, execution status, and
    # detailed analysis.
    member test_result : AWS::Bedrock::AutomatedReasoningPolicyTestResult, "testResult", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCustomModelDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the custom model deployment
    # to retrieve information about.
    member custom_model_deployment_identifier : ::String, "customModelDeploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "customModelDeploymentIdentifier"}

    define_shape_methods
  end

  class GetCustomModelDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model deployment.
    member custom_model_deployment_arn : ::String, "customModelDeploymentArn", required: true

    # **Required.**
    # The name of the custom model deployment.
    member model_deployment_name : ::String, "modelDeploymentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model associated with
    # this deployment.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The date and time when the custom model deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status of the custom model deployment. Possible values are:
    #
    # - `CREATING` - The deployment is being set up and prepared for
    #   inference.
    # - `ACTIVE` - The deployment is ready and available for inference
    #   requests.
    # - `FAILED` - The deployment failed to be created or became
    #   unavailable.
    member status : (AWS::Bedrock::CustomModelDeploymentStatus | ::String), "status", converter: AWS::Bedrock::Converters::CustomModelDeploymentStatus, required: true

    # The description of the custom model deployment.
    member description : ::String, "description"

    # Details about any pending or completed updates to the custom model
    # deployment, including the new model ARN and update status.
    member update_details : AWS::Bedrock::CustomModelDeploymentUpdateDetails, "updateDetails"

    # If the deployment status is `FAILED`, this field contains a message
    # describing the failure reason.
    member failure_message : ::String, "failureMessage"

    # The date and time when the custom model deployment was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetCustomModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name or Amazon Resource Name (ARN) of the custom model.
    member model_identifier : ::String, "modelIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "modelIdentifier"}

    define_shape_methods
  end

  class GetCustomModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) associated with this model.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # Model name associated with this model.
    member model_name : ::String, "modelName", required: true

    # **Required.**
    # Creation time of the model.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Job name associated with this model.
    member job_name : ::String, "jobName"

    # Job Amazon Resource Name (ARN) associated with this model. For models
    # that you create with the
    # [CreateCustomModel](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateCustomModel.html)
    # API operation, this is `NULL`.
    member job_arn : ::String, "jobArn"

    # Amazon Resource Name (ARN) of the base model.
    member base_model_arn : ::String, "baseModelArn"

    # The type of model customization.
    member customization_type : (AWS::Bedrock::CustomizationType | ::String), "customizationType", converter: AWS::Bedrock::Converters::CustomizationType

    # The custom model is encrypted at rest using this key.
    member model_kms_key_arn : ::String, "modelKmsKeyArn"

    # Hyperparameter values associated with this model. For details on the
    # format for different models, see [Custom model
    # hyperparameters](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models-hp.html).
    member hyper_parameters : ::Hash(::String, ::String), "hyperParameters"

    # Contains information about the training dataset.
    member training_data_config : AWS::Bedrock::TrainingDataConfig, "trainingDataConfig"

    # Contains information about the validation dataset.
    member validation_data_config : AWS::Bedrock::ValidationDataConfig, "validationDataConfig"

    # Output data configuration associated with this custom model.
    member output_data_config : AWS::Bedrock::OutputDataConfig, "outputDataConfig"

    # Contains training metrics from the job creation.
    member training_metrics : AWS::Bedrock::TrainingMetrics, "trainingMetrics"

    # The validation metrics from the job creation.
    member validation_metrics : ::Array(AWS::Bedrock::ValidatorMetric), "validationMetrics"

    # The customization configuration for the custom model.
    member customization_config : AWS::Bedrock::CustomizationConfig::Type, "customizationConfig", converter: AWS::Bedrock::CustomizationConfig

    # The current status of the custom model. Possible values include:
    #
    # - `Creating` - The model is being created and validated.
    # - `Active` - The model has been successfully created and is ready for
    #   use.
    # - `Failed` - The model creation process failed. Check the
    #   `failureMessage` field for details.
    member model_status : (AWS::Bedrock::ModelStatus | ::String), "modelStatus", converter: AWS::Bedrock::Converters::ModelStatus

    # A failure message for any issues that occurred when creating the
    # custom model. This is included for only a failed CreateCustomModel
    # operation.
    member failure_message : ::String, "failureMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_arn="
      @model_arn.inspect(io)
      io << ", model_name="
      @model_name.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", job_name="
      @job_name.inspect(io)
      io << ", job_arn="
      @job_arn.inspect(io)
      io << ", base_model_arn="
      @base_model_arn.inspect(io)
      io << ", customization_type="
      @customization_type.inspect(io)
      io << ", model_kms_key_arn="
      @model_kms_key_arn.inspect(io)
      io << ", hyper_parameters="
      @hyper_parameters.inspect(io)
      io << ", training_data_config="
      io << "[REDACTED]"
      io << ", validation_data_config="
      @validation_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", training_metrics="
      @training_metrics.inspect(io)
      io << ", validation_metrics="
      @validation_metrics.inspect(io)
      io << ", customization_config="
      @customization_config.inspect(io)
      io << ", model_status="
      @model_status.inspect(io)
      io << ", failure_message="
      @failure_message.inspect(io)
      io << ">"
    end
  end

  class GetEvaluationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluation job you want get
    # information on.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_identifier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEvaluationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the evaluation job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The current status of the evaluation job.
    member status : (AWS::Bedrock::EvaluationJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::EvaluationJobStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluation job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM service role used in the
    # evaluation job.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Specifies whether the evaluation job is automated or human-based.
    member job_type : (AWS::Bedrock::EvaluationJobType | ::String), "jobType", converter: AWS::Bedrock::Converters::EvaluationJobType, required: true

    # **Required.**
    # Contains the configuration details of either an automated or
    # human-based evaluation job.
    member evaluation_config : AWS::Bedrock::EvaluationConfig::Type, "evaluationConfig", converter: AWS::Bedrock::EvaluationConfig, required: true

    # **Required.**
    # Contains the configuration details of the inference model used for the
    # evaluation job.
    member inference_config : AWS::Bedrock::EvaluationInferenceConfig::Type, "inferenceConfig", converter: AWS::Bedrock::EvaluationInferenceConfig, required: true

    # **Required.**
    # Contains the configuration details of the Amazon S3 bucket for storing
    # the results of the evaluation job.
    member output_data_config : AWS::Bedrock::EvaluationOutputDataConfig, "outputDataConfig", required: true

    # **Required.**
    # The time the evaluation job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the evaluation job.
    member job_description : ::String, "jobDescription"

    # The Amazon Resource Name (ARN) of the customer managed encryption key
    # specified when the evaluation job was created.
    member customer_encryption_key_id : ::String, "customerEncryptionKeyId"

    # Specifies whether the evaluation job is for evaluating a model or
    # evaluating a knowledge base (retrieval and response generation).
    member application_type : (AWS::Bedrock::ApplicationType | ::String), "applicationType", converter: AWS::Bedrock::Converters::ApplicationType

    # The time the evaluation job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # A list of strings that specify why the evaluation job failed to
    # create.
    member failure_messages : ::Array(::String), "failureMessages"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_name="
      @job_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", job_arn="
      @job_arn.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", job_type="
      @job_type.inspect(io)
      io << ", evaluation_config="
      io << "[REDACTED]"
      io << ", inference_config="
      io << "[REDACTED]"
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", job_description="
      io << "[REDACTED]"
      io << ", customer_encryption_key_id="
      @customer_encryption_key_id.inspect(io)
      io << ", application_type="
      @application_type.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", failure_messages="
      @failure_messages.inspect(io)
      io << ">"
    end
  end

  class GetFoundationModelAvailabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model Id of the foundation model.
    member model_id : ::String, "modelId", ignore_serialize: true, required: true, http: {location: :label, wire: "modelId"}

    define_shape_methods
  end

  class GetFoundationModelAvailabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The model Id of the foundation model.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # Agreement availability.
    member agreement_availability : AWS::Bedrock::AgreementAvailability, "agreementAvailability", required: true

    # **Required.**
    # Authorization status.
    member authorization_status : (AWS::Bedrock::AuthorizationStatus | ::String), "authorizationStatus", converter: AWS::Bedrock::Converters::AuthorizationStatus, required: true

    # **Required.**
    # Entitlement availability.
    member entitlement_availability : (AWS::Bedrock::EntitlementAvailability | ::String), "entitlementAvailability", converter: AWS::Bedrock::Converters::EntitlementAvailability, required: true

    # **Required.**
    # Region availability.
    member region_availability : (AWS::Bedrock::RegionAvailability | ::String), "regionAvailability", converter: AWS::Bedrock::Converters::RegionAvailability, required: true

    define_shape_methods
  end

  class GetFoundationModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model identifier.
    member model_identifier : ::String, "modelIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "modelIdentifier"}

    # The ID or Amazon Resource Name (ARN) of a project. Amazon Bedrock uses
    # the project's trusted access program participation when determining
    # whether to return the model. The project must belong to your account
    # in the same AWS Region and partition as the request.
    #
    # If you omit this parameter or specify `default`, Amazon Bedrock uses
    # your account's participation, including organization inheritance.
    #
    # A project that doesn't exist or is archived causes a
    # `ValidationException`. A model outside the project's available model
    # catalog causes a `ResourceNotFoundException`.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :query, wire: "projectIdentifier"}

    define_shape_methods
  end

  class GetFoundationModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the foundation model.
    member model_details : AWS::Bedrock::FoundationModelDetails, "modelDetails"

    define_shape_methods
  end

  class GetGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the guardrail for which to get details. This
    # can be an ID or the ARN.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "guardrailIdentifier"}

    # The version of the guardrail for which to get details. If you don't
    # specify a version, the response returns details for the `DRAFT`
    # version.
    member guardrail_version : ::String, "guardrailVersion", ignore_serialize: true, http: {location: :query, wire: "guardrailVersion"}

    define_shape_methods
  end

  class GetGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the guardrail.
    member guardrail_id : ::String, "guardrailId", required: true

    # **Required.**
    # The ARN of the guardrail.
    member guardrail_arn : ::String, "guardrailArn", required: true

    # **Required.**
    # The version of the guardrail.
    member version : ::String, "version", required: true

    # **Required.**
    # The status of the guardrail.
    member status : (AWS::Bedrock::GuardrailStatus | ::String), "status", converter: AWS::Bedrock::Converters::GuardrailStatus, required: true

    # **Required.**
    # The date and time at which the guardrail was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time at which the guardrail was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The message that the guardrail returns when it blocks a prompt.
    member blocked_input_messaging : ::String, "blockedInputMessaging", required: true

    # **Required.**
    # The message that the guardrail returns when it blocks a model
    # response.
    member blocked_outputs_messaging : ::String, "blockedOutputsMessaging", required: true

    # The description of the guardrail.
    member description : ::String, "description"

    # The topic policy that was configured for the guardrail.
    member topic_policy : AWS::Bedrock::GuardrailTopicPolicy, "topicPolicy"

    # The content policy that was configured for the guardrail.
    member content_policy : AWS::Bedrock::GuardrailContentPolicy, "contentPolicy"

    # The word policy that was configured for the guardrail.
    member word_policy : AWS::Bedrock::GuardrailWordPolicy, "wordPolicy"

    # The sensitive information policy that was configured for the
    # guardrail.
    member sensitive_information_policy : AWS::Bedrock::GuardrailSensitiveInformationPolicy, "sensitiveInformationPolicy"

    # The contextual grounding policy used in the guardrail.
    member contextual_grounding_policy : AWS::Bedrock::GuardrailContextualGroundingPolicy, "contextualGroundingPolicy"

    # The current Automated Reasoning policy configuration for the
    # guardrail, if any is configured.
    member automated_reasoning_policy : AWS::Bedrock::GuardrailAutomatedReasoningPolicy, "automatedReasoningPolicy"

    # Details about the system-defined guardrail profile that you're using
    # with your guardrail, including the guardrail profile ID and Amazon
    # Resource Name (ARN).
    member cross_region_details : AWS::Bedrock::GuardrailCrossRegionDetails, "crossRegionDetails"

    # Appears if the `status` is `FAILED`. A list of reasons for why the
    # guardrail failed to be created, updated, versioned, or deleted.
    member status_reasons : ::Array(::String), "statusReasons"

    # Appears if the `status` of the guardrail is `FAILED`. A list of
    # recommendations to carry out before retrying the request.
    member failure_recommendations : ::Array(::String), "failureRecommendations"

    # The ARN of the KMS key that encrypts the guardrail.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", guardrail_id="
      @guardrail_id.inspect(io)
      io << ", guardrail_arn="
      @guardrail_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", blocked_input_messaging="
      io << "[REDACTED]"
      io << ", blocked_outputs_messaging="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", topic_policy="
      io << "[REDACTED]"
      io << ", content_policy="
      io << "[REDACTED]"
      io << ", word_policy="
      io << "[REDACTED]"
      io << ", sensitive_information_policy="
      @sensitive_information_policy.inspect(io)
      io << ", contextual_grounding_policy="
      io << "[REDACTED]"
      io << ", automated_reasoning_policy="
      @automated_reasoning_policy.inspect(io)
      io << ", cross_region_details="
      @cross_region_details.inspect(io)
      io << ", status_reasons="
      io << "[REDACTED]"
      io << ", failure_recommendations="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  class GetImportedModelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name or Amazon Resource Name (ARN) of the imported model.
    member model_identifier : ::String, "modelIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "modelIdentifier"}

    define_shape_methods
  end

  class GetImportedModelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) associated with this imported model.
    member model_arn : ::String, "modelArn"

    # The name of the imported model.
    member model_name : ::String, "modelName"

    # Job name associated with the imported model.
    member job_name : ::String, "jobName"

    # Job Amazon Resource Name (ARN) associated with the imported model.
    member job_arn : ::String, "jobArn"

    # The data source for this imported model.
    member model_data_source : AWS::Bedrock::ModelDataSource::Type, "modelDataSource", converter: AWS::Bedrock::ModelDataSource

    # Creation time of the imported model.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The architecture of the imported model.
    member model_architecture : ::String, "modelArchitecture"

    # The imported model is encrypted at rest using this key.
    member model_kms_key_arn : ::String, "modelKmsKeyArn"

    # Specifies if the imported model supports converse.
    member instruct_supported : ::Bool, "instructSupported"

    # Information about the hardware utilization for a single copy of the
    # model.
    member custom_model_units : AWS::Bedrock::CustomModelUnits, "customModelUnits"

    define_shape_methods
  end

  class GetInferenceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the inference profile.
    member inference_profile_identifier : ::String, "inferenceProfileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "inferenceProfileIdentifier"}

    # The ID or Amazon Resource Name (ARN) of a project. Amazon Bedrock uses
    # the project's trusted access program participation when determining
    # whether to return a system-defined inference profile. The project must
    # belong to your account in the same AWS Region and partition as the
    # request.
    #
    # If you omit this parameter or specify `default`, Amazon Bedrock uses
    # your account's participation, including organization inheritance.
    #
    # A project that doesn't exist or is archived causes a
    # `ValidationException`. Specifying a project other than `default` for
    # an application inference profile also causes a `ValidationException`.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :query, wire: "projectIdentifier"}

    define_shape_methods
  end

  class GetInferenceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inference profile.
    member inference_profile_name : ::String, "inferenceProfileName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the inference profile.
    member inference_profile_arn : ::String, "inferenceProfileArn", required: true

    # **Required.**
    # A list of information about each model in the inference profile.
    member models : ::Array(AWS::Bedrock::InferenceProfileModel), "models", required: true

    # **Required.**
    # The unique identifier of the inference profile.
    member inference_profile_id : ::String, "inferenceProfileId", required: true

    # **Required.**
    # The status of the inference profile. `ACTIVE` means that the inference
    # profile is ready to be used.
    member status : (AWS::Bedrock::InferenceProfileStatus | ::String), "status", converter: AWS::Bedrock::Converters::InferenceProfileStatus, required: true

    # **Required.**
    # The type of the inference profile. The following types are possible:
    #
    # - `SYSTEM_DEFINED` – The inference profile is defined by Amazon
    #   Bedrock. You can route inference requests across regions with these
    #   inference profiles.
    # - `APPLICATION` – The inference profile was created by a user. This
    #   type of inference profile can track metrics and costs when invoking
    #   the model in it. The inference profile may route requests to one or
    #   multiple regions.
    member type_ : (AWS::Bedrock::InferenceProfileType | ::String), "type", converter: AWS::Bedrock::Converters::InferenceProfileType, required: true

    # The description of the inference profile.
    member description : ::String, "description"

    # The time at which the inference profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the inference profile was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inference_profile_name="
      @inference_profile_name.inspect(io)
      io << ", inference_profile_arn="
      @inference_profile_arn.inspect(io)
      io << ", models="
      @models.inspect(io)
      io << ", inference_profile_id="
      @inference_profile_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetMarketplaceModelEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint you want to get
    # information about.
    member endpoint_arn : ::String, "endpointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointArn"}

    define_shape_methods
  end

  class GetMarketplaceModelEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested endpoint.
    member marketplace_model_endpoint : AWS::Bedrock::MarketplaceModelEndpoint, "marketplaceModelEndpoint"

    define_shape_methods
  end

  class GetModelCopyJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the model copy job.
    member job_arn : ::String, "jobArn", ignore_serialize: true, required: true, http: {location: :label, wire: "jobArn"}

    define_shape_methods
  end

  class GetModelCopyJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the model copy job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The status of the model copy job.
    member status : (AWS::Bedrock::ModelCopyJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelCopyJobStatus, required: true

    # **Required.**
    # The time at which the model copy job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the copied model.
    member target_model_arn : ::String, "targetModelArn", required: true

    # **Required.**
    # The unique identifier of the account that the model being copied
    # originated from.
    member source_account_id : ::String, "sourceAccountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the original model being copied.
    member source_model_arn : ::String, "sourceModelArn", required: true

    # The name of the copied model.
    member target_model_name : ::String, "targetModelName"

    # The Amazon Resource Name (ARN) of the KMS key encrypting the copied
    # model.
    member target_model_kms_key_arn : ::String, "targetModelKmsKeyArn"

    # The tags associated with the copied model.
    member target_model_tags : ::Array(AWS::Bedrock::Tag), "targetModelTags"

    # An error message for why the model copy job failed.
    member failure_message : ::String, "failureMessage"

    # The name of the original model being copied.
    member source_model_name : ::String, "sourceModelName"

    define_shape_methods
  end

  class GetModelCustomizationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier for the customization job.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods
  end

  class GetModelCustomizationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the customization job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The name of the customization job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The name of the output model.
    member output_model_name : ::String, "outputModelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Time that the resource was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the base model.
    member base_model_arn : ::String, "baseModelArn", required: true

    # **Required.**
    # Contains information about the training dataset.
    member training_data_config : AWS::Bedrock::TrainingDataConfig, "trainingDataConfig", required: true

    # **Required.**
    # Contains information about the validation dataset.
    member validation_data_config : AWS::Bedrock::ValidationDataConfig, "validationDataConfig", required: true

    # **Required.**
    # Output data configuration
    member output_data_config : AWS::Bedrock::OutputDataConfig, "outputDataConfig", required: true

    # The Amazon Resource Name (ARN) of the output model.
    member output_model_arn : ::String, "outputModelArn"

    # The token that you specified in the `CreateCustomizationJob` request.
    member client_request_token : ::String, "clientRequestToken"

    # The status of the job. A successful job transitions from in-progress
    # to completed when the output model is ready to use. If the job failed,
    # the failure message contains information about why the job failed.
    member status : (AWS::Bedrock::ModelCustomizationJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelCustomizationJobStatus

    # For a Distillation job, the details about the statuses of the
    # sub-tasks of the customization job.
    member status_details : AWS::Bedrock::StatusDetails, "statusDetails"

    # Information about why the job failed.
    member failure_message : ::String, "failureMessage"

    # Time that the resource was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # Time that the resource transitioned to terminal state.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The hyperparameter values for the job. For details on the format for
    # different models, see [Custom model
    # hyperparameters](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models-hp.html).
    member hyper_parameters : ::Hash(::String, ::String), "hyperParameters"

    # The type of model customization.
    member customization_type : (AWS::Bedrock::CustomizationType | ::String), "customizationType", converter: AWS::Bedrock::Converters::CustomizationType

    # The custom model is encrypted at rest using this key.
    member output_model_kms_key_arn : ::String, "outputModelKmsKeyArn"

    # Contains training metrics from the job creation.
    member training_metrics : AWS::Bedrock::TrainingMetrics, "trainingMetrics"

    # The loss metric for each validator that you provided in the createjob
    # request.
    member validation_metrics : ::Array(AWS::Bedrock::ValidatorMetric), "validationMetrics"

    # VPC configuration for the custom model job.
    member vpc_config : AWS::Bedrock::VpcConfig, "vpcConfig"

    # The customization configuration for the model customization job.
    member customization_config : AWS::Bedrock::CustomizationConfig::Type, "customizationConfig", converter: AWS::Bedrock::CustomizationConfig

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_arn="
      @job_arn.inspect(io)
      io << ", job_name="
      @job_name.inspect(io)
      io << ", output_model_name="
      @output_model_name.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", base_model_arn="
      @base_model_arn.inspect(io)
      io << ", training_data_config="
      io << "[REDACTED]"
      io << ", validation_data_config="
      @validation_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", output_model_arn="
      @output_model_arn.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ", failure_message="
      @failure_message.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", hyper_parameters="
      @hyper_parameters.inspect(io)
      io << ", customization_type="
      @customization_type.inspect(io)
      io << ", output_model_kms_key_arn="
      @output_model_kms_key_arn.inspect(io)
      io << ", training_metrics="
      @training_metrics.inspect(io)
      io << ", validation_metrics="
      @validation_metrics.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", customization_config="
      @customization_config.inspect(io)
      io << ">"
    end
  end

  class GetModelImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the import job.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods
  end

  class GetModelImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the import job.
    member job_arn : ::String, "jobArn"

    # The name of the import job.
    member job_name : ::String, "jobName"

    # The name of the imported model.
    member imported_model_name : ::String, "importedModelName"

    # The Amazon Resource Name (ARN) of the imported model.
    member imported_model_arn : ::String, "importedModelArn"

    # The Amazon Resource Name (ARN) of the IAM role associated with this
    # job.
    member role_arn : ::String, "roleArn"

    # The data source for the imported model.
    member model_data_source : AWS::Bedrock::ModelDataSource::Type, "modelDataSource", converter: AWS::Bedrock::ModelDataSource

    # The status of the job. A successful job transitions from in-progress
    # to completed when the imported model is ready to use. If the job
    # failed, the failure message contains information about why the job
    # failed.
    member status : (AWS::Bedrock::ModelImportJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelImportJobStatus

    # Information about why the import job failed.
    member failure_message : ::String, "failureMessage"

    # The time the resource was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # Time the resource was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # Time that the resource transitioned to terminal state.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The Virtual Private Cloud (VPC) configuration of the import model job.
    member vpc_config : AWS::Bedrock::VpcConfig, "vpcConfig"

    # The imported model is encrypted at rest using this key.
    member imported_model_kms_key_arn : ::String, "importedModelKmsKeyArn"

    define_shape_methods
  end

  class GetModelInvocationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch inference job.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods
  end

  class GetModelInvocationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch inference job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The unique identifier of the foundation model used for model
    # inference.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # carry out and manage batch inference. You can use the console to
    # create a default service role or follow the steps at [Create a service
    # role for batch
    # inference](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-iam-sr.html).
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The time at which the batch inference job was submitted.
    member submit_time : ::Time, "submitTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Details about the location of the input to the batch inference job.
    member input_data_config : AWS::Bedrock::ModelInvocationJobInputDataConfig::Type, "inputDataConfig", converter: AWS::Bedrock::ModelInvocationJobInputDataConfig, required: true

    # **Required.**
    # Details about the location of the output of the batch inference job.
    member output_data_config : AWS::Bedrock::ModelInvocationJobOutputDataConfig::Type, "outputDataConfig", converter: AWS::Bedrock::ModelInvocationJobOutputDataConfig, required: true

    # The name of the batch inference job.
    member job_name : ::String, "jobName"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    # The status of the batch inference job.
    #
    # The following statuses are possible:
    #
    # - Submitted – This job has been submitted to a queue for validation.
    # - Validating – This job is being validated for the requirements
    #   described in [Format and upload your batch inference
    #   data](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference-data.html).
    #   The criteria include the following: Your IAM service role has access
    #   to the Amazon S3 buckets containing your files.
    # - Your files are .jsonl files and each individual record is a JSON
    #   object in the correct format. Note that validation doesn't check if
    #   the `modelInput` value matches the request body for the model.
    # - Your files fulfill the requirements for file size and number of
    #   records. For more information, see [Quotas for Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/quotas.html).
    #
    # Scheduled – This job has been validated and is now in a queue. The
    # job will automatically start when it reaches its turn.
    #
    # Expired – This job timed out because it was scheduled but didn't
    # begin before the set timeout duration. Submit a new job request.
    #
    # InProgress – This job has begun. You can start viewing the results
    # in the output S3 location.
    #
    # Completed – This job has successfully completed. View the output
    # files in the output S3 location.
    #
    # PartiallyCompleted – This job has partially completed. Not all of
    # your records could be processed in time. View the output files in the
    # output S3 location.
    #
    # Failed – This job has failed. Check the failure message for any
    # further details. For further assistance, reach out to the [Amazon Web
    # Services Support
    # Center](https://console.aws.amazon.com/support/home/).
    #
    # Stopped – This job was stopped by a user.
    #
    # Stopping – This job is being stopped by a user.
    member status : (AWS::Bedrock::ModelInvocationJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelInvocationJobStatus

    # If the batch inference job failed, this field contains a message
    # describing why the job failed.
    member message : ::String, "message"

    # The time at which the batch inference job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the batch inference job ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The configuration of the Virtual Private Cloud (VPC) for the data in
    # the batch inference job. For more information, see [Protect batch
    # inference jobs using a
    # VPC](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-vpc).
    member vpc_config : AWS::Bedrock::VpcConfig, "vpcConfig"

    # The number of hours after which batch inference job was set to time
    # out.
    member timeout_duration_in_hours : ::Int32, "timeoutDurationInHours"

    # The time at which the batch inference job times or timed out.
    member job_expiration_time : ::Time, "jobExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    # The invocation endpoint for ModelInvocationJob
    member model_invocation_type : (AWS::Bedrock::ModelInvocationType | ::String), "modelInvocationType", converter: AWS::Bedrock::Converters::ModelInvocationType

    # The total number of records in the batch inference job.
    member total_record_count : ::Int64, "totalRecordCount"

    # The number of records that have been processed in the batch inference
    # job.
    member processed_record_count : ::Int64, "processedRecordCount"

    # The number of records that were successfully processed in the batch
    # inference job.
    member success_record_count : ::Int64, "successRecordCount"

    # The number of records that failed to process in the batch inference
    # job.
    member error_record_count : ::Int64, "errorRecordCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_arn="
      @job_arn.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", submit_time="
      @submit_time.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", job_name="
      @job_name.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", timeout_duration_in_hours="
      @timeout_duration_in_hours.inspect(io)
      io << ", job_expiration_time="
      @job_expiration_time.inspect(io)
      io << ", model_invocation_type="
      @model_invocation_type.inspect(io)
      io << ", total_record_count="
      @total_record_count.inspect(io)
      io << ", processed_record_count="
      @processed_record_count.inspect(io)
      io << ", success_record_count="
      @success_record_count.inspect(io)
      io << ", error_record_count="
      @error_record_count.inspect(io)
      io << ">"
    end
  end

  class GetModelInvocationLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetModelInvocationLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current configuration values.
    member logging_config : AWS::Bedrock::LoggingConfig, "loggingConfig"

    define_shape_methods
  end

  # Identifies the model provider whose organization retention storage
  # configuration to retrieve.
  class GetOrganizationDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    define_shape_methods
  end

  # The organization's stored retention storage configuration for the
  # requested model provider.
  class GetOrganizationDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scope addressed by the operation that returned this record.
    member scope : (AWS::Bedrock::DataRetentionStorageScope | ::String), "scope", converter: AWS::Bedrock::Converters::DataRetentionStorageScope, required: true

    # **Required.**
    # Model provider this configuration applies to.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, required: true

    # **Required.**
    # Where this record delivers retained data.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # **Required.**
    # Time the stored record last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The stored destination and key. Present only when storageDestination
    # is customer_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    # Validation state of the KMS key. Present only when storageDestination
    # is customer_managed.
    member kms_key_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "kmsKeyStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    # Validation state of the bucket. Present only when storageDestination
    # is customer_managed.
    member s3_bucket_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "s3BucketStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    define_shape_methods
  end

  # Identifies the project and model provider whose retention storage
  # configuration to retrieve.
  class GetProjectDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of a named project owned by the calling account in this
    # AWS Region. The default project is not supported; use the
    # account-level retention storage operations instead.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    define_shape_methods
  end

  # The project's stored retention storage configuration for the requested
  # model provider.
  class GetProjectDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scope addressed by the operation that returned this record.
    member scope : (AWS::Bedrock::DataRetentionStorageScope | ::String), "scope", converter: AWS::Bedrock::Converters::DataRetentionStorageScope, required: true

    # **Required.**
    # Model provider this configuration applies to.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, required: true

    # **Required.**
    # Where this record delivers retained data.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # **Required.**
    # Time the stored record last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # ARN of the configured project.
    member project_arn : ::String, "projectArn", required: true

    # The stored destination and key. Present only when storageDestination
    # is customer_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    # Validation state of the KMS key. Present only when storageDestination
    # is customer_managed.
    member kms_key_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "kmsKeyStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    # Validation state of the bucket. Present only when storageDestination
    # is customer_managed.
    member s3_bucket_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "s3BucketStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    define_shape_methods
  end

  # Identifies the project to retrieve.
  class GetProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id or ARN of the project to retrieve.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    define_shape_methods
  end

  # The requested project's details and data retention setting.
  class GetProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The project ID. The account's default project uses `default`; a named
    # project's generated ID starts with `proj_`.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the project.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The project's display name. Project names do not have to be unique.
    member name : ::String, "name", required: true

    # **Required.**
    # The project's lifecycle status.
    member status : (AWS::Bedrock::ProjectStatus | ::String), "status", converter: AWS::Bedrock::Converters::ProjectStatus, required: true

    # **Required.**
    # The time the project was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The project's data retention setting. A mode of `inherit` defers to
    # the account setting or model default.
    member data_retention : AWS::Bedrock::ProjectDataRetention, "dataRetention", required: true

    # The time the project was archived.
    member archived_at : ::Time, "archivedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", data_retention="
      @data_retention.inspect(io)
      io << ", archived_at="
      @archived_at.inspect(io)
      io << ">"
    end
  end

  class GetPromptRouterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The prompt router's ARN
    member prompt_router_arn : ::String, "promptRouterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "promptRouterArn"}

    define_shape_methods
  end

  class GetPromptRouterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The router's name.
    member prompt_router_name : ::String, "promptRouterName", required: true

    # **Required.**
    # The router's routing criteria.
    member routing_criteria : AWS::Bedrock::RoutingCriteria, "routingCriteria", required: true

    # **Required.**
    # The prompt router's ARN
    member prompt_router_arn : ::String, "promptRouterArn", required: true

    # **Required.**
    # The router's models.
    member models : ::Array(AWS::Bedrock::PromptRouterTargetModel), "models", required: true

    # **Required.**
    # The router's fallback model.
    member fallback_model : AWS::Bedrock::PromptRouterTargetModel, "fallbackModel", required: true

    # **Required.**
    # The router's status.
    member status : (AWS::Bedrock::PromptRouterStatus | ::String), "status", converter: AWS::Bedrock::Converters::PromptRouterStatus, required: true

    # **Required.**
    # The router's type.
    member type_ : (AWS::Bedrock::PromptRouterType | ::String), "type", converter: AWS::Bedrock::Converters::PromptRouterType, required: true

    # The router's description.
    member description : ::String, "description"

    # When the router was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # When the router was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_router_name="
      @prompt_router_name.inspect(io)
      io << ", routing_criteria="
      @routing_criteria.inspect(io)
      io << ", prompt_router_arn="
      @prompt_router_arn.inspect(io)
      io << ", models="
      @models.inspect(io)
      io << ", fallback_model="
      @fallback_model.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetProvisionedModelThroughputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the Provisioned Throughput.
    member provisioned_model_id : ::String, "provisionedModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "provisionedModelId"}

    define_shape_methods
  end

  class GetProvisionedModelThroughputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of model units allocated to this Provisioned Throughput.
    member model_units : ::Int32, "modelUnits", required: true

    # **Required.**
    # The number of model units that was requested for this Provisioned
    # Throughput.
    member desired_model_units : ::Int32, "desiredModelUnits", required: true

    # **Required.**
    # The name of the Provisioned Throughput.
    member provisioned_model_name : ::String, "provisionedModelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Provisioned Throughput.
    member provisioned_model_arn : ::String, "provisionedModelArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the model associated with this
    # Provisioned Throughput.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the model requested to be associated
    # to this Provisioned Throughput. This value differs from the `modelArn`
    # if updating hasn't completed.
    member desired_model_arn : ::String, "desiredModelArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the base model for which the
    # Provisioned Throughput was created, or of the base model that the
    # custom model for which the Provisioned Throughput was created was
    # customized.
    member foundation_model_arn : ::String, "foundationModelArn", required: true

    # **Required.**
    # The status of the Provisioned Throughput.
    member status : (AWS::Bedrock::ProvisionedModelStatus | ::String), "status", converter: AWS::Bedrock::Converters::ProvisionedModelStatus, required: true

    # **Required.**
    # The timestamp of the creation time for this Provisioned Throughput.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of the last time that this Provisioned Throughput was
    # modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A failure message for any issues that occurred during creation,
    # updating, or deletion of the Provisioned Throughput.
    member failure_message : ::String, "failureMessage"

    # Commitment duration of the Provisioned Throughput.
    member commitment_duration : (AWS::Bedrock::CommitmentDuration | ::String), "commitmentDuration", converter: AWS::Bedrock::Converters::CommitmentDuration

    # The timestamp for when the commitment term for the Provisioned
    # Throughput expires.
    member commitment_expiration_time : ::Time, "commitmentExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Bedrock resource to which this resource policy applies.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON string representing the Bedrock resource policy.
    member resource_policy : ::String, "resourcePolicy"

    define_shape_methods
  end

  # Identifies the trusted access program whose saved account enrollment
  # preference to retrieve.
  class GetTrustedAccessProgramAccountEnrollmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    define_shape_methods
  end

  # The account's stored enrollment. updatedAt is present whenever a row
  # exists, including an explicit inherit setting.
  class GetTrustedAccessProgramAccountEnrollmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stored preference at the addressed scope. A missing enrollment returns
    # inherit without updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # Last change to the stored enrollment. Present whenever a row exists,
    # including an explicitly stored inherit setting.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Identifies the trusted access program whose saved organization
  # enrollment preference to retrieve.
  class GetTrustedAccessProgramOrganizationEnrollmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    define_shape_methods
  end

  # The organization's stored enrollment. updatedAt is present whenever a
  # row exists, including an explicit inherit setting.
  class GetTrustedAccessProgramOrganizationEnrollmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stored preference at the addressed scope. A missing enrollment returns
    # inherit without updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # Last change to the stored enrollment. Present whenever a row exists,
    # including an explicitly stored inherit setting.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Identifies the trusted access program and named project whose saved
  # enrollment preference to retrieve.
  class GetTrustedAccessProgramProjectEnrollmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    # **Required.**
    # The id or ARN of the named Bedrock project. The default project is not
    # supported; use GetTrustedAccessProgramAccountEnrollment for
    # account-level enrollment. An ARN from another account, Region, or
    # partition returns ValidationException. A project that does not exist
    # in the calling account returns ResourceNotFoundException.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    define_shape_methods
  end

  # The project's stored enrollment. updatedAt is present whenever a row
  # exists, including an explicit inherit setting.
  class GetTrustedAccessProgramProjectEnrollmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stored preference at the addressed scope. A missing enrollment returns
    # inherit without updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # Last change to the stored enrollment. Present whenever a row exists,
    # including an explicitly stored inherit setting.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Identifies the trusted access program and optional named project for
  # which to resolve participation.
  class GetTrustedAccessProgramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    # The ID or ARN of a named Bedrock project owned by the calling account
    # in this Region. When omitted, resolves participation for the calling
    # account, including participation inherited from its current
    # organization. When specified, resolves participation for the project,
    # including participation inherited from the account and its current
    # organization. You cannot specify the default project. Omit this field
    # to resolve its inherited participation. An ARN from another account,
    # Region, or partition returns ValidationException. A project that does
    # not exist in the calling account returns ResourceNotFoundException.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :query, wire: "projectIdentifier"}

    define_shape_methods
  end

  # The program's details and participation resolved for the calling account
  # or requested project.
  class GetTrustedAccessProgramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier of the trusted access program.
    member program_id : ::String, "programId", required: true

    # **Required.**
    # Display name of the program.
    member name : ::String, "name", required: true

    # **Required.**
    # Description of the program and its effects on model access or data
    # handling.
    member description : ::String, "description", required: true

    # **Required.**
    # Name of the model provider offering the program.
    member provider_name : ::String, "providerName", required: true

    # **Required.**
    # URL with program details, terms, and instructions for obtaining
    # access.
    member details_url : ::String, "detailsUrl", required: true

    # **Required.**
    # Participation status resolved for the account and optional project
    # context.
    member status : (AWS::Bedrock::TrustedAccessProgramStatus | ::String), "status", converter: AWS::Bedrock::Converters::TrustedAccessProgramStatus, required: true

    # **Required.**
    # Scope deciding the status. This can differ from the scope supplying
    # the resolved opt-in preference and enrollment timestamps.
    member source : (AWS::Bedrock::TrustedAccessProgramScope | ::String), "source", converter: AWS::Bedrock::Converters::TrustedAccessProgramScope, required: true

    # **Required.**
    # Account and optional project context for which participation was
    # resolved.
    member resolved_for : AWS::Bedrock::TrustedAccessResolutionContext, "resolvedFor", required: true

    # **Required.**
    # Resolved customer preference, preserved independently of eligibility,
    # including while revoked.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # Provider application intake URL. Omitted when the program has no
    # customer-facing intake URL.
    member enrollment_url : ::String, "enrollmentUrl"

    # Nonempty explanation for requestable or revoked status. Omitted for
    # other statuses.
    member status_reason : ::String, "statusReason"

    # Scope supplying the applicable approval or most-specific revocation.
    # Omitted when no approval or revocation applies.
    member eligibility_scope : (AWS::Bedrock::TrustedAccessProgramScope | ::String), "eligibilityScope", converter: AWS::Bedrock::Converters::TrustedAccessProgramScope

    # Last change to the enrollment supplying the resolved opt-in. Present
    # for enabled or disabled, including while revoked; omitted for inherit.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetUseCaseForModelAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetUseCaseForModelAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Get customer profile Response.
    member form_data : ::Bytes, "formData", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # Configuration for the grader used in reinforcement fine-tuning to evaluate
  # model responses and provide reward signals.
  module GraderConfig
    module Readers
      define_variant_readers(
        {as_lambda_grader, Variants::LambdaGrader, AWS::Bedrock::LambdaGraderConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for using an AWS Lambda function as the grader for
      # evaluating model responses and provide reward signals in reinforcement
      # fine-tuning.
      class LambdaGrader
        getter value : AWS::Bedrock::LambdaGraderConfig

        def initialize(@value : AWS::Bedrock::LambdaGraderConfig)
        end

        include Readers
        override_variant_reader(as_lambda_grader, AWS::Bedrock::LambdaGraderConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::LambdaGraderConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::LambdaGrader | Unknown

    define_variant_factories(
      {lambda_grader, LambdaGrader, AWS::Bedrock::LambdaGraderConfig},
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
                 when "lambdaGrader" then Variants::LambdaGrader.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GraderConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GraderConfig",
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
              in Variants::LambdaGrader then "lambdaGrader"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::GraderConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::GraderConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::GraderConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::GraderConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::GraderConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents the configuration of Automated Reasoning policies within a
  # Amazon Bedrock Guardrail, including the policies to apply and confidence
  # thresholds.
  class GuardrailAutomatedReasoningPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Automated Reasoning policy ARNs that should be applied as
    # part of this guardrail configuration.
    member policies : ::Array(::String), "policies", required: true

    # The minimum confidence level required for Automated Reasoning policy
    # violations to trigger guardrail actions. Values range from 0.0 to 1.0.
    member confidence_threshold : ::Float64, "confidenceThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Configuration settings for integrating Automated Reasoning policies with
  # Amazon Bedrock Guardrails.
  class GuardrailAutomatedReasoningPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of Automated Reasoning policy ARNs to include in the
    # guardrail configuration.
    member policies : ::Array(::String), "policies", required: true

    # The confidence threshold for triggering guardrail actions based on
    # Automated Reasoning policy violations.
    member confidence_threshold : ::Float64, "confidenceThreshold", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The configuration details for the guardrail.
  class GuardrailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the guardrail.
    member guardrail_id : ::String, "guardrailId", required: true

    # **Required.**
    # The version of the guardrail.
    member guardrail_version : ::String, "guardrailVersion", required: true

    define_shape_methods
  end

  # Contains filter strengths for harmful content. Guardrails support the
  # following content filters to detect and filter harmful user inputs and
  # FM-generated outputs.
  #
  # - **Hate** – Describes language or a statement that discriminates,
  #   criticizes, insults, denounces, or dehumanizes a person or group on
  #   the basis of an identity (such as race, ethnicity, gender, religion,
  #   sexual orientation, ability, and national origin).
  # - **Insults** – Describes language or a statement that includes
  #   demeaning, humiliating, mocking, insulting, or belittling language.
  #   This type of language is also labeled as bullying.
  # - **Sexual** – Describes language or a statement that indicates sexual
  #   interest, activity, or arousal using direct or indirect references to
  #   body parts, physical traits, or sex.
  # - **Violence** – Describes language or a statement that includes
  #   glorification of or threats to inflict physical pain, hurt, or injury
  #   toward a person, group or thing.
  #
  # Content filtering depends on the confidence classification of user
  # inputs and FM responses across each of the four harmful categories. All
  # input and output statements are classified into one of four confidence
  # levels (NONE, LOW, MEDIUM, HIGH) for each harmful category. For example,
  # if a statement is classified as *Hate* with HIGH confidence, the
  # likelihood of the statement representing hateful content is high. A
  # single statement can be classified across multiple categories with
  # varying confidence levels. For example, a single statement can be
  # classified as *Hate* with HIGH confidence, *Insults* with LOW
  # confidence, *Sexual* with NONE confidence, and *Violence* with MEDIUM
  # confidence.
  #
  # For more information, see [Guardrails content
  # filters](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-filters.html).
  #
  # This data type is used in the following API operations:
  #
  # - [GetGuardrail response
  #   body](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetGuardrail.html#API_GetGuardrail_ResponseSyntax)
  class GuardrailContentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The harmful category that the content filter is applied to.
    member type_ : (AWS::Bedrock::GuardrailContentFilterType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailContentFilterType, required: true

    # **Required.**
    # The strength of the content filter to apply to prompts. As you
    # increase the filter strength, the likelihood of filtering harmful
    # content increases and the probability of seeing harmful content in
    # your application reduces.
    member input_strength : (AWS::Bedrock::GuardrailFilterStrength | ::String), "inputStrength", converter: AWS::Bedrock::Converters::GuardrailFilterStrength, required: true

    # **Required.**
    # The strength of the content filter to apply to model responses. As you
    # increase the filter strength, the likelihood of filtering harmful
    # content increases and the probability of seeing harmful content in
    # your application reduces.
    member output_strength : (AWS::Bedrock::GuardrailFilterStrength | ::String), "outputStrength", converter: AWS::Bedrock::Converters::GuardrailFilterStrength, required: true

    # The input modalities selected for the guardrail content filter.
    member input_modalities : ::Array((AWS::Bedrock::GuardrailModality | ::String)), "inputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::GuardrailModality)

    # The output modalities selected for the guardrail content filter.
    member output_modalities : ::Array((AWS::Bedrock::GuardrailModality | ::String)), "outputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::GuardrailModality)

    # The action to take when harmful content is detected in the input.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailContentFilterAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailContentFilterAction

    # The action to take when harmful content is detected in the output.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailContentFilterAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailContentFilterAction

    # Indicates whether guardrail evaluation is enabled on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Indicates whether guardrail evaluation is enabled on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", input_strength="
      @input_strength.inspect(io)
      io << ", output_strength="
      @output_strength.inspect(io)
      io << ", input_modalities="
      io << "[REDACTED]"
      io << ", output_modalities="
      io << "[REDACTED]"
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailContentFilterAction, GuardrailContentFilterAction,
    {Block, "BLOCK", ""},
    {None, "NONE", ""},
  )

  # Contains filter strengths for harmful content. Guardrails support the
  # following content filters to detect and filter harmful user inputs and
  # FM-generated outputs.
  #
  # - **Hate** – Describes language or a statement that discriminates,
  #   criticizes, insults, denounces, or dehumanizes a person or group on
  #   the basis of an identity (such as race, ethnicity, gender, religion,
  #   sexual orientation, ability, and national origin).
  # - **Insults** – Describes language or a statement that includes
  #   demeaning, humiliating, mocking, insulting, or belittling language.
  #   This type of language is also labeled as bullying.
  # - **Sexual** – Describes language or a statement that indicates sexual
  #   interest, activity, or arousal using direct or indirect references to
  #   body parts, physical traits, or sex.
  # - **Violence** – Describes language or a statement that includes
  #   glorification of or threats to inflict physical pain, hurt, or injury
  #   toward a person, group or thing.
  #
  # Content filtering depends on the confidence classification of user
  # inputs and FM responses across each of the four harmful categories. All
  # input and output statements are classified into one of four confidence
  # levels (NONE, LOW, MEDIUM, HIGH) for each harmful category. For example,
  # if a statement is classified as *Hate* with HIGH confidence, the
  # likelihood of the statement representing hateful content is high. A
  # single statement can be classified across multiple categories with
  # varying confidence levels. For example, a single statement can be
  # classified as *Hate* with HIGH confidence, *Insults* with LOW
  # confidence, *Sexual* with NONE confidence, and *Violence* with MEDIUM
  # confidence.
  #
  # For more information, see [Guardrails content
  # filters](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-filters.html).
  class GuardrailContentFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The harmful category that the content filter is applied to.
    member type_ : (AWS::Bedrock::GuardrailContentFilterType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailContentFilterType, required: true

    # **Required.**
    # The strength of the content filter to apply to prompts. As you
    # increase the filter strength, the likelihood of filtering harmful
    # content increases and the probability of seeing harmful content in
    # your application reduces.
    member input_strength : (AWS::Bedrock::GuardrailFilterStrength | ::String), "inputStrength", converter: AWS::Bedrock::Converters::GuardrailFilterStrength, required: true

    # **Required.**
    # The strength of the content filter to apply to model responses. As you
    # increase the filter strength, the likelihood of filtering harmful
    # content increases and the probability of seeing harmful content in
    # your application reduces.
    member output_strength : (AWS::Bedrock::GuardrailFilterStrength | ::String), "outputStrength", converter: AWS::Bedrock::Converters::GuardrailFilterStrength, required: true

    # The input modalities selected for the guardrail content filter
    # configuration.
    member input_modalities : ::Array((AWS::Bedrock::GuardrailModality | ::String)), "inputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::GuardrailModality)

    # The output modalities selected for the guardrail content filter
    # configuration.
    member output_modalities : ::Array((AWS::Bedrock::GuardrailModality | ::String)), "outputModalities", converter: ::JSON::ArrayConverter(AWS::Bedrock::Converters::GuardrailModality)

    # Specifies the action to take when harmful content is detected.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailContentFilterAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailContentFilterAction

    # Specifies the action to take when harmful content is detected in the
    # output. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailContentFilterAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailContentFilterAction

    # Specifies whether to enable guardrail evaluation on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Specifies whether to enable guardrail evaluation on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", input_strength="
      @input_strength.inspect(io)
      io << ", output_strength="
      @output_strength.inspect(io)
      io << ", input_modalities="
      io << "[REDACTED]"
      io << ", output_modalities="
      io << "[REDACTED]"
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailContentFilterType, GuardrailContentFilterType,
    {Sexual, "SEXUAL", ""},
    {Violence, "VIOLENCE", ""},
    {Hate, "HATE", ""},
    {Insults, "INSULTS", ""},
    {Misconduct, "MISCONDUCT", ""},
    {PromptAttack, "PROMPT_ATTACK", ""},
  )

  # The tier that your guardrail uses for content filters.
  class GuardrailContentFiltersTier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tier that your guardrail uses for content filters. Valid values
    # include:
    #
    # - `CLASSIC` tier – Provides established guardrails functionality
    #   supporting English, French, and Spanish languages.
    # - `STANDARD` tier – Provides a more robust solution than the
    #   `CLASSIC` tier and has more comprehensive language support. This
    #   tier requires that your guardrail use [cross-Region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member tier_name : (AWS::Bedrock::GuardrailContentFiltersTierName | ::String), "tierName", converter: AWS::Bedrock::Converters::GuardrailContentFiltersTierName, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tier_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The tier that your guardrail uses for content filters. Consider using a
  # tier that balances performance, accuracy, and compatibility with your
  # existing generative AI workflows.
  class GuardrailContentFiltersTierConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tier that your guardrail uses for content filters. Valid values
    # include:
    #
    # - `CLASSIC` tier – Provides established guardrails functionality
    #   supporting English, French, and Spanish languages.
    # - `STANDARD` tier – Provides a more robust solution than the
    #   `CLASSIC` tier and has more comprehensive language support. This
    #   tier requires that your guardrail use [cross-Region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member tier_name : (AWS::Bedrock::GuardrailContentFiltersTierName | ::String), "tierName", converter: AWS::Bedrock::Converters::GuardrailContentFiltersTierName, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tier_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailContentFiltersTierName, GuardrailContentFiltersTierName,
    {Classic, "CLASSIC", ""},
    {Standard, "STANDARD", ""},
  )

  # Contains details about how to handle harmful content.
  #
  # This data type is used in the following API operations:
  #
  # - [GetGuardrail response
  #   body](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetGuardrail.html#API_GetGuardrail_ResponseSyntax)
  class GuardrailContentPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the type of the content filter and how strongly it should
    # apply to prompts and model responses.
    member filters : ::Array(AWS::Bedrock::GuardrailContentFilter), "filters"

    # The tier that your guardrail uses for content filters.
    member tier : AWS::Bedrock::GuardrailContentFiltersTier, "tier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters="
      io << "[REDACTED]"
      io << ", tier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about how to handle harmful content.
  class GuardrailContentPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the type of the content filter and how strongly it should
    # apply to prompts and model responses.
    member filters_config : ::Array(AWS::Bedrock::GuardrailContentFilterConfig), "filtersConfig", required: true

    # The tier that your guardrail uses for content filters.
    member tier_config : AWS::Bedrock::GuardrailContentFiltersTierConfig, "tierConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters_config="
      io << "[REDACTED]"
      io << ", tier_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailContextualGroundingAction, GuardrailContextualGroundingAction,
    {Block, "BLOCK", ""},
    {None, "NONE", ""},
  )

  # The details for the guardrails contextual grounding filter.
  class GuardrailContextualGroundingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter type details for the guardrails contextual grounding
    # filter.
    member type_ : (AWS::Bedrock::GuardrailContextualGroundingFilterType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailContextualGroundingFilterType, required: true

    # **Required.**
    # The threshold details for the guardrails contextual grounding filter.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter, required: true

    # The action to take when content fails the contextual grounding
    # evaluation. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member action : (AWS::Bedrock::GuardrailContextualGroundingAction | ::String), "action", converter: AWS::Bedrock::Converters::GuardrailContextualGroundingAction

    # Indicates whether contextual grounding is enabled for evaluation. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member enabled : ::Bool, "enabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", threshold="
      @threshold.inspect(io)
      io << ", action="
      io << "[REDACTED]"
      io << ", enabled="
      @enabled.inspect(io)
      io << ">"
    end
  end

  # The filter configuration details for the guardrails contextual grounding
  # filter.
  class GuardrailContextualGroundingFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter details for the guardrails contextual grounding filter.
    member type_ : (AWS::Bedrock::GuardrailContextualGroundingFilterType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailContextualGroundingFilterType, required: true

    # **Required.**
    # The threshold details for the guardrails contextual grounding filter.
    member threshold : ::Float64, "threshold", converter: AWS::JSON::Float64Converter, required: true

    # Specifies the action to take when content fails the contextual
    # grounding evaluation. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member action : (AWS::Bedrock::GuardrailContextualGroundingAction | ::String), "action", converter: AWS::Bedrock::Converters::GuardrailContextualGroundingAction

    # Specifies whether to enable contextual grounding evaluation. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member enabled : ::Bool, "enabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", threshold="
      @threshold.inspect(io)
      io << ", action="
      io << "[REDACTED]"
      io << ", enabled="
      @enabled.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailContextualGroundingFilterType, GuardrailContextualGroundingFilterType,
    {Grounding, "GROUNDING", ""},
    {Relevance, "RELEVANCE", ""},
  )

  # The details for the guardrails contextual grounding policy.
  class GuardrailContextualGroundingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter details for the guardrails contextual grounding policy.
    member filters : ::Array(AWS::Bedrock::GuardrailContextualGroundingFilter), "filters", required: true

    # The tier that your guardrail uses for contextual grounding.
    member tier : AWS::Bedrock::GuardrailContextualGroundingTier, "tier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters="
      io << "[REDACTED]"
      io << ", tier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The policy configuration details for the guardrails contextual grounding
  # policy.
  class GuardrailContextualGroundingPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter configuration details for the guardrails contextual
    # grounding policy.
    member filters_config : ::Array(AWS::Bedrock::GuardrailContextualGroundingFilterConfig), "filtersConfig", required: true

    # The tier that your guardrail uses for contextual grounding.
    member tier_config : AWS::Bedrock::GuardrailContextualGroundingTierConfig, "tierConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters_config="
      io << "[REDACTED]"
      io << ", tier_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the tier that your guardrail uses for contextual grounding
  # checks.
  class GuardrailContextualGroundingTier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tier that your guardrail uses for contextual grounding. Valid
    # values include:
    #
    # - `CLASSIC` tier – Provides established contextual grounding
    #   functionality supporting English, French, and Spanish languages.
    # - `STANDARD` tier – Provides a more robust solution than the
    #   `CLASSIC` tier, with support for reasoning, conversational content
    #   and more comprehensive language support. This tier requires that
    #   your guardrail use [cross-Region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member tier_name : (AWS::Bedrock::GuardrailContextualGroundingTierName | ::String), "tierName", converter: AWS::Bedrock::Converters::GuardrailContextualGroundingTierName, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tier_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the tier that your guardrail uses for contextual grounding
  # checks.
  class GuardrailContextualGroundingTierConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tier that your guardrail uses for contextual grounding. Valid
    # values include:
    #
    # - `CLASSIC` tier – Provides established contextual grounding
    #   functionality supporting English, French, and Spanish languages.
    # - `STANDARD` tier – Provides a more robust solution than the
    #   `CLASSIC` tier, with support for reasoning, conversational content
    #   and more comprehensive language support. This tier requires that
    #   your guardrail use [cross-Region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member tier_name : (AWS::Bedrock::GuardrailContextualGroundingTierName | ::String), "tierName", converter: AWS::Bedrock::Converters::GuardrailContextualGroundingTierName, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tier_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailContextualGroundingTierName, GuardrailContextualGroundingTierName,
    {Classic, "CLASSIC", ""},
    {Standard, "STANDARD", ""},
  )

  # The system-defined guardrail profile that you're using with your
  # guardrail. Guardrail profiles define the destination Amazon Web Services
  # Regions where guardrail inference requests can be automatically routed.
  # Using guardrail profiles helps maintain guardrail performance and
  # reliability when demand increases.
  #
  # For more information, see the [Amazon Bedrock User
  # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
  class GuardrailCrossRegionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the guardrail profile that
    # your guardrail is using. Guardrail profile availability depends on
    # your current Amazon Web Services Region. For more information, see the
    # [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region-support.html).
    member guardrail_profile_identifier : ::String, "guardrailProfileIdentifier", required: true

    define_shape_methods
  end

  # Contains details about the system-defined guardrail profile that you're
  # using with your guardrail for cross-Region inference.
  #
  # For more information, see the [Amazon Bedrock User
  # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
  class GuardrailCrossRegionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the guardrail profile that your guardrail is using. Profile
    # availability depends on your current Amazon Web Services Region. For
    # more information, see the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region-support.html).
    member guardrail_profile_id : ::String, "guardrailProfileId"

    # The Amazon Resource Name (ARN) of the guardrail profile that you're
    # using with your guardrail.
    member guardrail_profile_arn : ::String, "guardrailProfileArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailFilterStrength, GuardrailFilterStrength,
    {None, "NONE", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # The managed word list that was configured for the guardrail. (This is a
  # list of words that are pre-defined and managed by guardrails only.)
  class GuardrailManagedWords
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ManagedWords$type The managed word type that was configured for the
    # guardrail. (For now, we only offer profanity word list)
    member type_ : (AWS::Bedrock::GuardrailManagedWordsType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailManagedWordsType, required: true

    # The action to take when harmful content is detected in the input.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailWordAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # The action to take when harmful content is detected in the output.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailWordAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # Indicates whether guardrail evaluation is enabled on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Indicates whether guardrail evaluation is enabled on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  # The managed word list to configure for the guardrail.
  class GuardrailManagedWordsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The managed word type to configure for the guardrail.
    member type_ : (AWS::Bedrock::GuardrailManagedWordsType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailManagedWordsType, required: true

    # Specifies the action to take when harmful content is detected in the
    # input. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailWordAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # Specifies the action to take when harmful content is detected in the
    # output. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailWordAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # Specifies whether to enable guardrail evaluation on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Specifies whether to enable guardrail evaluation on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailManagedWordsType, GuardrailManagedWordsType,
    {Profanity, "PROFANITY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailModality, GuardrailModality,
    {Text, "TEXT", ""},
    {Image, "IMAGE", ""},
  )

  # The PII entity configured for the guardrail.
  class GuardrailPiiEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of PII entity. For example, Social Security Number.
    member type_ : (AWS::Bedrock::GuardrailPiiEntityType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailPiiEntityType, required: true

    # **Required.**
    # The configured guardrail action when PII entity is detected.
    member action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "action", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction, required: true

    # The action to take when harmful content is detected in the input.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `ANONYMIZE` – Mask the content and replace it with identifier
    #   tags.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # The action to take when harmful content is detected in the output.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `ANONYMIZE` – Mask the content and replace it with identifier
    #   tags.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # Indicates whether guardrail evaluation is enabled on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Indicates whether guardrail evaluation is enabled on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods
  end

  # The PII entity to configure for the guardrail.
  class GuardrailPiiEntityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configure guardrail type when the PII entity is detected.
    #
    # The following PIIs are used to block or mask sensitive information:
    #
    # - **General** **ADDRESS** A physical address, such as "100 Main
    #   Street, Anytown, USA" or "Suite #12, Building 123". An address can
    #   include information such as the street, building, location, city,
    #   state, country, county, zip code, precinct, and neighborhood.
    # - **AGE** An individual's age, including the quantity and unit of
    #   time. For example, in the phrase "I am 40 years old," Guardrails
    #   recognizes "40 years" as an age.
    # - **NAME** An individual's name. This entity type does not include
    #   titles, such as Dr., Mr., Mrs., or Miss. guardrails doesn't apply
    #   this entity type to names that are part of organizations or
    #   addresses. For example, guardrails recognizes the "John Doe
    #   Organization" as an organization, and it recognizes "Jane Doe
    #   Street" as an address.
    # - **EMAIL** An email address, such as *marymajor@email.com*.
    # - **PHONE** A phone number. This entity type also includes fax and
    #   pager numbers.
    # - **USERNAME** A user name that identifies an account, such as a login
    #   name, screen name, nick name, or handle.
    # - **PASSWORD** An alphanumeric string that is used as a password, such
    #   as "**very20special#pass**".
    # - **DRIVER_ID** The number assigned to a driver's license, which is an
    #   official document permitting an individual to operate one or more
    #   motorized vehicles on a public road. A driver's license number
    #   consists of alphanumeric characters.
    # - **LICENSE_PLATE** A license plate for a vehicle is issued by the
    #   state or country where the vehicle is registered. The format for
    #   passenger vehicles is typically five to eight digits, consisting of
    #   upper-case letters and numbers. The format varies depending on the
    #   location of the issuing state or country.
    # - **VEHICLE_IDENTIFICATION_NUMBER** A Vehicle Identification Number
    #   (VIN) uniquely identifies a vehicle. VIN content and format are
    #   defined in the *ISO 3779* specification. Each country has specific
    #   codes and formats for VINs.
    #
    # **Finance**
    #
    # - **CREDIT_DEBIT_CARD_CVV** A three-digit card verification code (CVV)
    #   that is present on VISA, MasterCard, and Discover credit and debit
    #   cards. For American Express credit or debit cards, the CVV is a
    #   four-digit numeric code.
    # - **CREDIT_DEBIT_CARD_EXPIRY** The expiration date for a credit or
    #   debit card. This number is usually four digits long and is often
    #   formatted as *month/year* or *MM/YY*. Guardrails recognizes
    #   expiration dates such as *01/21*, *01/2021*, and *Jan 2021*.
    # - **CREDIT_DEBIT_CARD_NUMBER** The number for a credit or debit card.
    #   These numbers can vary from 13 to 16 digits in length. However,
    #   Amazon Comprehend also recognizes credit or debit card numbers when
    #   only the last four digits are present.
    # - **PIN** A four-digit personal identification number (PIN) with which
    #   you can access your bank account.
    # - **INTERNATIONAL_BANK_ACCOUNT_NUMBER** An International Bank Account
    #   Number has specific formats in each country. For more information,
    #   see [www.iban.com/structure](https://www.iban.com/structure).
    # - **SWIFT_CODE** A SWIFT code is a standard format of Bank Identifier
    #   Code (BIC) used to specify a particular bank or branch. Banks use
    #   these codes for money transfers such as international wire
    #   transfers. SWIFT codes consist of eight or 11 characters. The
    #   11-digit codes refer to specific branches, while eight-digit codes
    #   (or 11-digit codes ending in 'XXX') refer to the head or primary
    #   office.
    #
    # **IT**
    #
    # - **IP_ADDRESS** An IPv4 address, such as *198.51.100.0*.
    # - **MAC_ADDRESS** A *media access control* (MAC) address is a unique
    #   identifier assigned to a network interface controller (NIC).
    # - **URL** A web address, such as *www.example.com*.
    # - **AWS_ACCESS_KEY** A unique identifier that's associated with a
    #   secret access key; you use the access key ID and secret access key
    #   to sign programmatic Amazon Web Services requests cryptographically.
    # - **AWS_SECRET_KEY** A unique identifier that's associated with an
    #   access key. You use the access key ID and secret access key to sign
    #   programmatic Amazon Web Services requests cryptographically.
    #
    # **USA specific**
    #
    # - **US_BANK_ACCOUNT_NUMBER** A US bank account number, which is
    #   typically 10 to 12 digits long.
    # - **US_BANK_ROUTING_NUMBER** A US bank account routing number. These
    #   are typically nine digits long,
    # - **US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER** A US Individual Taxpayer
    #   Identification Number (ITIN) is a nine-digit number that starts with
    #   a "9" and contain a "7" or "8" as the fourth digit. An ITIN can be
    #   formatted with a space or a dash after the third and forth digits.
    # - **US_PASSPORT_NUMBER** A US passport number. Passport numbers range
    #   from six to nine alphanumeric characters.
    # - **US_SOCIAL_SECURITY_NUMBER** A US Social Security Number (SSN) is a
    #   nine-digit number that is issued to US citizens, permanent
    #   residents, and temporary working residents.
    #
    # **Canada specific**
    #
    # - **CA_HEALTH_NUMBER** A Canadian Health Service Number is a 10-digit
    #   unique identifier, required for individuals to access healthcare
    #   benefits.
    # - **CA_SOCIAL_INSURANCE_NUMBER** A Canadian Social Insurance Number
    #   (SIN) is a nine-digit unique identifier, required for individuals to
    #   access government programs and benefits. The SIN is formatted as
    #   three groups of three digits, such as *123-456-789*. A SIN can be
    #   validated through a simple check-digit process called the [Luhn
    #   algorithm](https://www.wikipedia.org/wiki/Luhn_algorithm).
    #
    # **UK Specific**
    #
    # - **UK_NATIONAL_HEALTH_SERVICE_NUMBER** A UK National Health Service
    #   Number is a 10-17 digit number, such as *485 777 3456*. The current
    #   system formats the 10-digit number with spaces after the third and
    #   sixth digits. The final digit is an error-detecting checksum.
    # - **UK_NATIONAL_INSURANCE_NUMBER** A UK National Insurance Number
    #   (NINO) provides individuals with access to National Insurance
    #   (social security) benefits. It is also used for some purposes in the
    #   UK tax system. The number is nine digits long and starts with two
    #   letters, followed by six numbers and one letter. A NINO can be
    #   formatted with a space or a dash after the two letters and after the
    #   second, forth, and sixth digits.
    # - **UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER** A UK Unique Taxpayer
    #   Reference (UTR) is a 10-digit number that identifies a taxpayer or a
    #   business.
    #
    # **Custom**
    #
    # - **Regex filter** - You can use a regular expressions to define
    #   patterns for a guardrail to recognize and act upon such as serial
    #   number, booking ID etc..
    member type_ : (AWS::Bedrock::GuardrailPiiEntityType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailPiiEntityType, required: true

    # **Required.**
    # Configure guardrail action when the PII entity is detected.
    member action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "action", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction, required: true

    # Specifies the action to take when harmful content is detected in the
    # input. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `ANONYMIZE` – Mask the content and replace it with identifier
    #   tags.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # Specifies the action to take when harmful content is detected in the
    # output. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `ANONYMIZE` – Mask the content and replace it with identifier
    #   tags.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # Specifies whether to enable guardrail evaluation on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Specifies whether to enable guardrail evaluation on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailPiiEntityType, GuardrailPiiEntityType,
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

  # The regular expression configured for the guardrail.
  class GuardrailRegex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the regular expression for the guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The pattern of the regular expression configured for the guardrail.
    member pattern : ::String, "pattern", required: true

    # **Required.**
    # The action taken when a match to the regular expression is detected.
    member action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "action", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction, required: true

    # The description of the regular expression for the guardrail.
    member description : ::String, "description"

    # The action to take when harmful content is detected in the input.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # The action to take when harmful content is detected in the output.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # Indicates whether guardrail evaluation is enabled on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Indicates whether guardrail evaluation is enabled on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods
  end

  # The regular expression to configure for the guardrail.
  class GuardrailRegexConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the regular expression to configure for the guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The regular expression pattern to configure for the guardrail.
    member pattern : ::String, "pattern", required: true

    # **Required.**
    # The guardrail action to configure when matching regular expression is
    # detected.
    member action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "action", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction, required: true

    # The description of the regular expression to configure for the
    # guardrail.
    member description : ::String, "description"

    # Specifies the action to take when harmful content is detected in the
    # input. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # Specifies the action to take when harmful content is detected in the
    # output. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailSensitiveInformationAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailSensitiveInformationAction

    # Specifies whether to enable guardrail evaluation on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Specifies whether to enable guardrail evaluation on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailSensitiveInformationAction, GuardrailSensitiveInformationAction,
    {Block, "BLOCK", ""},
    {Anonymize, "ANONYMIZE", ""},
    {None, "NONE", ""},
  )

  # Contains details about PII entities and regular expressions configured
  # for the guardrail.
  class GuardrailSensitiveInformationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of PII entities configured for the guardrail.
    member pii_entities : ::Array(AWS::Bedrock::GuardrailPiiEntity), "piiEntities"

    # The list of regular expressions configured for the guardrail.
    member regexes : ::Array(AWS::Bedrock::GuardrailRegex), "regexes"

    define_shape_methods
  end

  # Contains details about PII entities and regular expressions to configure
  # for the guardrail.
  class GuardrailSensitiveInformationPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of PII entities to configure to the guardrail.
    member pii_entities_config : ::Array(AWS::Bedrock::GuardrailPiiEntityConfig), "piiEntitiesConfig"

    # A list of regular expressions to configure to the guardrail.
    member regexes_config : ::Array(AWS::Bedrock::GuardrailRegexConfig), "regexesConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailStatus, GuardrailStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Versioning, "VERSIONING", ""},
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # Contains details about a guardrail.
  #
  # This data type is used in the following API operations:
  #
  # - [ListGuardrails response
  #   body](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_ListGuardrails.html#API_ListGuardrails_ResponseSyntax)
  class GuardrailSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the guardrail.
    member id : ::String, "id", required: true

    # **Required.**
    # The ARN of the guardrail.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the guardrail.
    member status : (AWS::Bedrock::GuardrailStatus | ::String), "status", converter: AWS::Bedrock::Converters::GuardrailStatus, required: true

    # **Required.**
    # The name of the guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the guardrail.
    member version : ::String, "version", required: true

    # **Required.**
    # The date and time at which the guardrail was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time at which the guardrail was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the guardrail.
    member description : ::String, "description"

    # Details about the system-defined guardrail profile that you're using
    # with your guardrail, including the guardrail profile ID and Amazon
    # Resource Name (ARN).
    member cross_region_details : AWS::Bedrock::GuardrailCrossRegionDetails, "crossRegionDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", cross_region_details="
      @cross_region_details.inspect(io)
      io << ">"
    end
  end

  # Details about topics for the guardrail to identify and deny.
  #
  # This data type is used in the following API operations:
  #
  # - [GetGuardrail response
  #   body](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetGuardrail.html#API_GetGuardrail_ResponseSyntax)
  class GuardrailTopic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the topic to deny.
    member name : ::String, "name", required: true

    # **Required.**
    # A definition of the topic to deny.
    member definition : ::String, "definition", required: true

    # A list of prompts, each of which is an example of a prompt that can be
    # categorized as belonging to the topic.
    member examples : ::Array(::String), "examples"

    # Specifies to deny the topic.
    member type_ : (AWS::Bedrock::GuardrailTopicType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailTopicType

    # The action to take when harmful content is detected in the input.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailTopicAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailTopicAction

    # The action to take when harmful content is detected in the output.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailTopicAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailTopicAction

    # Indicates whether guardrail evaluation is enabled on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Indicates whether guardrail evaluation is enabled on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", definition="
      io << "[REDACTED]"
      io << ", examples="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailTopicAction, GuardrailTopicAction,
    {Block, "BLOCK", ""},
    {None, "NONE", ""},
  )

  # Details about topics for the guardrail to identify and deny.
  class GuardrailTopicConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the topic to deny.
    member name : ::String, "name", required: true

    # **Required.**
    # A definition of the topic to deny.
    member definition : ::String, "definition", required: true

    # **Required.**
    # Specifies to deny the topic.
    member type_ : (AWS::Bedrock::GuardrailTopicType | ::String), "type", converter: AWS::Bedrock::Converters::GuardrailTopicType, required: true

    # A list of prompts, each of which is an example of a prompt that can be
    # categorized as belonging to the topic.
    member examples : ::Array(::String), "examples"

    # Specifies the action to take when harmful content is detected in the
    # input. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailTopicAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailTopicAction

    # Specifies the action to take when harmful content is detected in the
    # output. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailTopicAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailTopicAction

    # Specifies whether to enable guardrail evaluation on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Specifies whether to enable guardrail evaluation on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", definition="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", examples="
      io << "[REDACTED]"
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  # Contains details about topics that the guardrail should identify and
  # deny.
  #
  # This data type is used in the following API operations:
  #
  # - [GetGuardrail response
  #   body](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_GetGuardrail.html#API_GetGuardrail_ResponseSyntax)
  class GuardrailTopicPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of policies related to topics that the guardrail should deny.
    member topics : ::Array(AWS::Bedrock::GuardrailTopic), "topics", required: true

    # The tier that your guardrail uses for denied topic filters.
    member tier : AWS::Bedrock::GuardrailTopicsTier, "tier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topics="
      io << "[REDACTED]"
      io << ", tier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about topics that the guardrail should identify and
  # deny.
  class GuardrailTopicPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of policies related to topics that the guardrail should deny.
    member topics_config : ::Array(AWS::Bedrock::GuardrailTopicConfig), "topicsConfig", required: true

    # The tier that your guardrail uses for denied topic filters.
    member tier_config : AWS::Bedrock::GuardrailTopicsTierConfig, "tierConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topics_config="
      io << "[REDACTED]"
      io << ", tier_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailTopicType, GuardrailTopicType,
    {Deny, "DENY", ""},
  )

  # The tier that your guardrail uses for denied topic filters.
  class GuardrailTopicsTier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tier that your guardrail uses for denied topic filters. Valid
    # values include:
    #
    # - `CLASSIC` tier – Provides established guardrails functionality
    #   supporting English, French, and Spanish languages.
    # - `STANDARD` tier – Provides a more robust solution than the
    #   `CLASSIC` tier and has more comprehensive language support. This
    #   tier requires that your guardrail use [cross-Region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member tier_name : (AWS::Bedrock::GuardrailTopicsTierName | ::String), "tierName", converter: AWS::Bedrock::Converters::GuardrailTopicsTierName, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tier_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The tier that your guardrail uses for denied topic filters. Consider
  # using a tier that balances performance, accuracy, and compatibility with
  # your existing generative AI workflows.
  class GuardrailTopicsTierConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tier that your guardrail uses for denied topic filters. Valid
    # values include:
    #
    # - `CLASSIC` tier – Provides established guardrails functionality
    #   supporting English, French, and Spanish languages.
    # - `STANDARD` tier – Provides a more robust solution than the
    #   `CLASSIC` tier and has more comprehensive language support. This
    #   tier requires that your guardrail use [cross-Region
    #   inference](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member tier_name : (AWS::Bedrock::GuardrailTopicsTierName | ::String), "tierName", converter: AWS::Bedrock::Converters::GuardrailTopicsTierName, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tier_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailTopicsTierName, GuardrailTopicsTierName,
    {Classic, "CLASSIC", ""},
    {Standard, "STANDARD", ""},
  )

  # A word configured for the guardrail.
  class GuardrailWord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Text of the word configured for the guardrail to block.
    member text : ::String, "text", required: true

    # The action to take when harmful content is detected in the input.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailWordAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # The action to take when harmful content is detected in the output.
    # Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailWordAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # Indicates whether guardrail evaluation is enabled on the input. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Indicates whether guardrail evaluation is enabled on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      @text.inspect(io)
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::GuardrailWordAction, GuardrailWordAction,
    {Block, "BLOCK", ""},
    {None, "NONE", ""},
  )

  # A word to configure for the guardrail.
  class GuardrailWordConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Text of the word configured for the guardrail to block.
    member text : ::String, "text", required: true

    # Specifies the action to take when harmful content is detected in the
    # input. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member input_action : (AWS::Bedrock::GuardrailWordAction | ::String), "inputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # Specifies the action to take when harmful content is detected in the
    # output. Supported values include:
    #
    # - `BLOCK` – Block the content and replace it with blocked messaging.
    # - `NONE` – Take no action but return detection information in the
    #   trace response.
    member output_action : (AWS::Bedrock::GuardrailWordAction | ::String), "outputAction", converter: AWS::Bedrock::Converters::GuardrailWordAction

    # Specifies whether to enable guardrail evaluation on the intput. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member input_enabled : ::Bool, "inputEnabled"

    # Specifies whether to enable guardrail evaluation on the output. When
    # disabled, you aren't charged for the evaluation. The evaluation
    # doesn't appear in the response.
    member output_enabled : ::Bool, "outputEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      @text.inspect(io)
      io << ", input_action="
      io << "[REDACTED]"
      io << ", output_action="
      io << "[REDACTED]"
      io << ", input_enabled="
      @input_enabled.inspect(io)
      io << ", output_enabled="
      @output_enabled.inspect(io)
      io << ">"
    end
  end

  # Contains details about the word policy configured for the guardrail.
  class GuardrailWordPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of words configured for the guardrail.
    member words : ::Array(AWS::Bedrock::GuardrailWord), "words"

    # A list of managed words configured for the guardrail.
    member managed_word_lists : ::Array(AWS::Bedrock::GuardrailManagedWords), "managedWordLists"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " words="
      io << "[REDACTED]"
      io << ", managed_word_lists="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about the word policy to configured for the guardrail.
  class GuardrailWordPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of words to configure for the guardrail.
    member words_config : ::Array(AWS::Bedrock::GuardrailWordConfig), "wordsConfig"

    # A list of managed words to configure for the guardrail.
    member managed_word_lists_config : ::Array(AWS::Bedrock::GuardrailManagedWordsConfig), "managedWordListsConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " words_config="
      io << "[REDACTED]"
      io << ", managed_word_lists_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the custom metrics, how tasks will be rated, the flow
  # definition ARN, and your custom prompt datasets. Model evaluation jobs
  # use human workers *only* support the use of custom prompt datasets. To
  # learn more about custom prompt datasets and the required format, see
  # [Custom prompt
  # datasets](https://docs.aws.amazon.com/bedrock/latest/userguide/model-evaluation-prompt-datasets-custom.html).
  #
  # When you create custom metrics in `HumanEvaluationCustomMetric` you must
  # specify the metric's `name`. The list of `names` specified in the
  # `HumanEvaluationCustomMetric` array, must match the `metricNames` array
  # of strings specified in `EvaluationDatasetMetricConfig`. For example, if
  # in the `HumanEvaluationCustomMetric` array your specified the names
  # `"accuracy", "toxicity", "readability"` as custom metrics *then* the
  # `metricNames` array would need to look like the following `["accuracy",
  # "toxicity", "readability"]` in `EvaluationDatasetMetricConfig`.
  class HumanEvaluationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use to specify the metrics, task, and prompt dataset to be used in
    # your model evaluation job.
    member dataset_metric_configs : ::Array(AWS::Bedrock::EvaluationDatasetMetricConfig), "datasetMetricConfigs", required: true

    # The parameters of the human workflow.
    member human_workflow_config : AWS::Bedrock::HumanWorkflowConfig, "humanWorkflowConfig"

    # A `HumanEvaluationCustomMetric` object. It contains the names the
    # metrics, how the metrics are to be evaluated, an optional description.
    member custom_metrics : ::Array(AWS::Bedrock::HumanEvaluationCustomMetric), "customMetrics"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dataset_metric_configs="
      io << "[REDACTED]"
      io << ", human_workflow_config="
      io << "[REDACTED]"
      io << ", custom_metrics="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # In a model evaluation job that uses human workers you must define the
  # name of the metric, and how you want that metric rated `ratingMethod`,
  # and an optional description of the metric.
  class HumanEvaluationCustomMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the metric. Your human evaluators will see this name in
    # the evaluation UI.
    member name : ::String, "name", required: true

    # **Required.**
    # Choose how you want your human workers to evaluation your model. Valid
    # values for rating methods are `ThumbsUpDown`,
    # `IndividualLikertScale`,`ComparisonLikertScale`, `ComparisonChoice`,
    # and `ComparisonRank`
    member rating_method : ::String, "ratingMethod", required: true

    # An optional description of the metric. Use this parameter to provide
    # more details about the metric.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", rating_method="
      @rating_method.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains `SageMakerFlowDefinition` object. The object is used to specify
  # the prompt dataset, task type, rating method and metric names.
  class HumanWorkflowConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Number (ARN) for the flow definition
    member flow_definition_arn : ::String, "flowDefinitionArn", required: true

    # Instructions for the flow definition
    member instructions : ::String, "instructions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_definition_arn="
      @flow_definition_arn.inspect(io)
      io << ", instructions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for implicit filtering in Knowledge Base vector searches.
  # Implicit filtering allows you to automatically filter search results
  # based on metadata attributes without requiring explicit filter
  # expressions in each query.
  class ImplicitFilterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of metadata attribute schemas that define the structure and
    # properties of metadata fields used for implicit filtering. Each
    # attribute defines a key, type, and optional description.
    member metadata_attributes : ::Array(AWS::Bedrock::MetadataAttributeSchema), "metadataAttributes", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the foundation model used for
    # implicit filtering. This model processes the query to extract relevant
    # filtering criteria.
    member model_arn : ::String, "modelArn", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata_attributes="
      io << "[REDACTED]"
      io << ", model_arn="
      @model_arn.inspect(io)
      io << ">"
    end
  end

  # Information about the imported model.
  class ImportedModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the imported model.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # Name of the imported model.
    member model_name : ::String, "modelName", required: true

    # **Required.**
    # Creation time of the imported model.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Specifies if the imported model supports converse.
    member instruct_supported : ::Bool, "instructSupported"

    # The architecture of the imported model.
    member model_architecture : ::String, "modelArchitecture"

    define_shape_methods
  end

  # Base inference parameters to pass to a model. For more information, see
  # [Inference parameters for foundation
  # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
  class InferenceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of tokens to allow in the generated response. The
    # default value is the maximum allowed value for the model that you are
    # using.
    member max_tokens : ::Int32, "maxTokens"

    # The likelihood of the model selecting higher-probability options while
    # generating a response. A lower value makes the model more likely to
    # choose higher-probability options, while a higher value makes the
    # model more likely to choose lower-probability options.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The percentage of most-likely candidates that the model considers for
    # the next token. For example, if you choose a value of 0.8 for `topP`,
    # the model selects from the top 80% of the probability distribution of
    # tokens that could be next in the sequence.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # A list of stop sequences. A stop sequence is a sequence of characters
    # that causes the model to stop generating the response.
    member stop_sequences : ::Array(::String), "stopSequences"

    define_shape_methods
  end

  # Contains information about a model.
  class InferenceProfileModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the model.
    member model_arn : ::String, "modelArn"

    define_shape_methods
  end

  # Contains information about the model or system-defined inference profile
  # that is the source for an inference profile..
  module InferenceProfileModelSource
    module Readers
      define_variant_readers(
        {as_copy_from, Variants::CopyFrom, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the model or system-defined inference profile that is the
      # source for the inference profile.
      class CopyFrom
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_copy_from, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CopyFrom | Unknown

    define_variant_factories(
      {copy_from, CopyFrom, ::String},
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
                 when "copyFrom" then Variants::CopyFrom.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InferenceProfileModelSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InferenceProfileModelSource",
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
              in Variants::CopyFrom then "copyFrom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::InferenceProfileModelSource::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::InferenceProfileModelSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::InferenceProfileModelSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::InferenceProfileModelSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::InferenceProfileModelSource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::InferenceProfileStatus, InferenceProfileStatus,
    {Active, "ACTIVE", ""},
  )

  # Contains information about an inference profile.
  class InferenceProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inference profile.
    member inference_profile_name : ::String, "inferenceProfileName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the inference profile.
    member inference_profile_arn : ::String, "inferenceProfileArn", required: true

    # **Required.**
    # A list of information about each model in the inference profile.
    member models : ::Array(AWS::Bedrock::InferenceProfileModel), "models", required: true

    # **Required.**
    # The unique identifier of the inference profile.
    member inference_profile_id : ::String, "inferenceProfileId", required: true

    # **Required.**
    # The status of the inference profile. `ACTIVE` means that the inference
    # profile is ready to be used.
    member status : (AWS::Bedrock::InferenceProfileStatus | ::String), "status", converter: AWS::Bedrock::Converters::InferenceProfileStatus, required: true

    # **Required.**
    # The type of the inference profile. The following types are possible:
    #
    # - `SYSTEM_DEFINED` – The inference profile is defined by Amazon
    #   Bedrock. You can route inference requests across regions with these
    #   inference profiles.
    # - `APPLICATION` – The inference profile was created by a user. This
    #   type of inference profile can track metrics and costs when invoking
    #   the model in it. The inference profile may route requests to one or
    #   multiple regions.
    member type_ : (AWS::Bedrock::InferenceProfileType | ::String), "type", converter: AWS::Bedrock::Converters::InferenceProfileType, required: true

    # The description of the inference profile.
    member description : ::String, "description"

    # The time at which the inference profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the inference profile was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inference_profile_name="
      @inference_profile_name.inspect(io)
      io << ", inference_profile_arn="
      @inference_profile_arn.inspect(io)
      io << ", models="
      @models.inspect(io)
      io << ", inference_profile_id="
      @inference_profile_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::InferenceProfileType, InferenceProfileType,
    {SystemDefined, "SYSTEM_DEFINED", ""},
    {Application, "APPLICATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::InferenceType, InferenceType,
    {OnDemand, "ON_DEMAND", ""},
    {Provisioned, "PROVISIONED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::InputTags, InputTags,
    {Honor, "HONOR", ""},
    {Ignore, "IGNORE", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # A storage location for invocation logs.
  module InvocationLogSource
    module Readers
      define_variant_readers(
        {as_s3_uri, Variants::S3Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The URI of an invocation log in a bucket.
      class S3Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Uri | Unknown

    define_variant_factories(
      {s3_uri, S3Uri, ::String},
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
                 when "s3Uri" then Variants::S3Uri.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvocationLogSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvocationLogSource",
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
              in Variants::S3Uri then "s3Uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::InvocationLogSource::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::InvocationLogSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::InvocationLogSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::InvocationLogSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::InvocationLogSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Settings for using invocation logs to customize a model.
  class InvocationLogsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source of the invocation logs.
    member invocation_log_source : AWS::Bedrock::InvocationLogSource::Type, "invocationLogSource", converter: AWS::Bedrock::InvocationLogSource, required: true

    # Whether to use the model's response for training, or just the prompt.
    # The default value is `False`.
    member use_prompt_response : ::Bool, "usePromptResponse", default: false

    # Rules for filtering invocation logs based on request metadata.
    member request_metadata_filters : AWS::Bedrock::RequestMetadataFilters::Type, "requestMetadataFilters", converter: AWS::Bedrock::RequestMetadataFilters

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_log_source="
      @invocation_log_source.inspect(io)
      io << ", use_prompt_response="
      @use_prompt_response.inspect(io)
      io << ", request_metadata_filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::JobStatusDetails, JobStatusDetails,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {Failed, "Failed", ""},
    {NotStarted, "NotStarted", ""},
  )

  # Contains configuration details of the inference for knowledge base
  # retrieval and response generation.
  class KbInferenceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains configuration details for text generation using a language
    # model via the `RetrieveAndGenerate` function.
    member text_inference_config : AWS::Bedrock::TextInferenceConfig, "textInferenceConfig"

    define_shape_methods
  end

  # The configuration details for retrieving information from a knowledge base
  # and generating responses.
  module KnowledgeBaseConfig
    module Readers
      define_variant_readers(
        {as_retrieve_config, Variants::RetrieveConfig, AWS::Bedrock::RetrieveConfig},
        {as_retrieve_and_generate_config, Variants::RetrieveAndGenerateConfig, AWS::Bedrock::RetrieveAndGenerateConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configuration details for retrieving information from a
      # knowledge base.
      class RetrieveConfig
        getter value : AWS::Bedrock::RetrieveConfig

        def initialize(@value : AWS::Bedrock::RetrieveConfig)
        end

        include Readers
        override_variant_reader(as_retrieve_config, AWS::Bedrock::RetrieveConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::RetrieveConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configuration details for retrieving information from a
      # knowledge base and generating responses.
      class RetrieveAndGenerateConfig
        getter value : AWS::Bedrock::RetrieveAndGenerateConfiguration

        def initialize(@value : AWS::Bedrock::RetrieveAndGenerateConfiguration)
        end

        include Readers
        override_variant_reader(as_retrieve_and_generate_config, AWS::Bedrock::RetrieveAndGenerateConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::RetrieveAndGenerateConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RetrieveConfig | Variants::RetrieveAndGenerateConfig | Unknown

    define_variant_factories(
      {retrieve_config, RetrieveConfig, AWS::Bedrock::RetrieveConfig},
      {retrieve_and_generate_config, RetrieveAndGenerateConfig, AWS::Bedrock::RetrieveAndGenerateConfiguration},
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
                 when "retrieveConfig"            then Variants::RetrieveConfig.new(pull)
                 when "retrieveAndGenerateConfig" then Variants::RetrieveAndGenerateConfig.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "KnowledgeBaseConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "KnowledgeBaseConfig",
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
              in Variants::RetrieveConfig            then "retrieveConfig"
              in Variants::RetrieveAndGenerateConfig then "retrieveAndGenerateConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::KnowledgeBaseConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::KnowledgeBaseConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::KnowledgeBaseConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::KnowledgeBaseConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::KnowledgeBaseConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains configuration details for retrieving information from a
  # knowledge base.
  class KnowledgeBaseRetrievalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains configuration details for returning the results from the
    # vector search.
    member vector_search_configuration : AWS::Bedrock::KnowledgeBaseVectorSearchConfiguration, "vectorSearchConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vector_search_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configuration details for retrieving information from a
  # knowledge base and generating responses.
  class KnowledgeBaseRetrieveAndGenerateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the foundation model or [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html)
    # used to generate responses.
    member model_arn : ::String, "modelArn", required: true

    # Contains configuration details for retrieving text chunks.
    member retrieval_configuration : AWS::Bedrock::KnowledgeBaseRetrievalConfiguration, "retrievalConfiguration"

    # Contains configurations details for response generation based on
    # retrieved text chunks.
    member generation_configuration : AWS::Bedrock::GenerationConfiguration, "generationConfiguration"

    # Contains configuration details for the model to process the prompt
    # prior to retrieval and response generation.
    member orchestration_configuration : AWS::Bedrock::OrchestrationConfiguration, "orchestrationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", model_arn="
      @model_arn.inspect(io)
      io << ", retrieval_configuration="
      io << "[REDACTED]"
      io << ", generation_configuration="
      io << "[REDACTED]"
      io << ", orchestration_configuration="
      @orchestration_configuration.inspect(io)
      io << ">"
    end
  end

  # The configuration details for returning the results from the knowledge
  # base vector search.
  class KnowledgeBaseVectorSearchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of text chunks to retrieve; the number of results to
    # return.
    member number_of_results : ::Int32, "numberOfResults"

    # By default, Amazon Bedrock decides a search strategy for you. If
    # you're using an Amazon OpenSearch Serverless vector store that
    # contains a filterable text field, you can specify whether to query the
    # knowledge base with a `HYBRID` search using both vector embeddings and
    # raw text, or `SEMANTIC` search using only vector embeddings. For other
    # vector store configurations, only `SEMANTIC` search is available.
    member override_search_type : (AWS::Bedrock::SearchType | ::String), "overrideSearchType", converter: AWS::Bedrock::Converters::SearchType

    # Specifies the filters to use on the metadata fields in the knowledge
    # base data sources before returning results.
    member filter : AWS::Bedrock::RetrievalFilter::Type, "filter", converter: AWS::Bedrock::RetrievalFilter

    # Configuration for implicit filtering in Knowledge Base vector
    # searches. This allows the system to automatically apply filters based
    # on the query context without requiring explicit filter expressions.
    member implicit_filter_configuration : AWS::Bedrock::ImplicitFilterConfiguration, "implicitFilterConfiguration"

    # Configuration for reranking search results in Knowledge Base vector
    # searches. Reranking improves search relevance by reordering initial
    # vector search results using more sophisticated relevance models.
    member reranking_configuration : AWS::Bedrock::VectorSearchRerankingConfiguration, "rerankingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " number_of_results="
      @number_of_results.inspect(io)
      io << ", override_search_type="
      @override_search_type.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ", implicit_filter_configuration="
      io << "[REDACTED]"
      io << ", reranking_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for using an AWS Lambda function to grade model responses
  # during reinforcement fine-tuning training.
  class LambdaGraderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the AWS Lambda function that will evaluate model responses and
    # return reward scores for RFT training.
    member lambda_arn : ::String, "lambdaArn", required: true

    define_shape_methods
  end

  # The legal term of the agreement.
  class LegalTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # URL to the legal term document.
    member url : ::String, "url"

    define_shape_methods
  end

  # List Advanced Prompt Optimization Jobs Request
  class ListAdvancedPromptOptimizationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token in a subsequent request to get
    # the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field to sort the results by.
    member sort_by : (AWS::Bedrock::SortJobsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortJobsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The sort order for the results.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  # List Advanced Prompt Optimization Jobs Response
  class ListAdvancedPromptOptimizationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of advanced prompt optimization job summaries.
    member job_summaries : ::Array(AWS::Bedrock::AdvancedPromptOptimizationJobSummary), "jobSummaries"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token in a subsequent request to get
    # the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomatedReasoningPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional filter to list only the policy versions with the specified
    # Amazon Resource Name (ARN). If not provided, the DRAFT versions for
    # all policies are listed.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, http: {location: :query, wire: "policyArn"}

    # The pagination token from a previous request to retrieve the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of policies to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAutomatedReasoningPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Automated Reasoning policy summaries.
    member automated_reasoning_policy_summaries : ::Array(AWS::Bedrock::AutomatedReasoningPolicySummary), "automatedReasoningPolicySummaries", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " automated_reasoning_policy_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAutomatedReasoningPolicyBuildWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # build workflows you want to list.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # A pagination token from a previous request to continue listing build
    # workflows from where the previous request left off.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of build workflows to return in a single response.
    # Valid range is 1-100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAutomatedReasoningPolicyBuildWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of build workflow summaries, each containing key information
    # about a build workflow including its status and timestamps.
    member automated_reasoning_policy_build_workflow_summaries : ::Array(AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowSummary), "automatedReasoningPolicyBuildWorkflowSummaries", required: true

    # A pagination token to use in subsequent requests to retrieve
    # additional build workflows.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAutomatedReasoningPolicyTestCasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy for
    # which to list tests.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # The pagination token from a previous request to retrieve the next page
    # of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of tests to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAutomatedReasoningPolicyTestCasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tests for the specified policy.
    member test_cases : ::Array(AWS::Bedrock::AutomatedReasoningPolicyTestCase), "testCases", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_cases="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAutomatedReasoningPolicyTestResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # test results you want to list.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow whose test results you
    # want to list.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    # A pagination token from a previous request to continue listing test
    # results from where the previous request left off.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of test results to return in a single response.
    # Valid range is 1-100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAutomatedReasoningPolicyTestResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of test results, each containing information about how the
    # policy performed on specific test scenarios.
    member test_results : ::Array(AWS::Bedrock::AutomatedReasoningPolicyTestResult), "testResults", required: true

    # A pagination token to use in subsequent requests to retrieve
    # additional test results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " test_results="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListCustomModelDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters deployments created before the specified date and time.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdBefore", format: "date-time"}

    # Filters deployments created after the specified date and time.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "createdAfter", format: "date-time"}

    # Filters deployments whose names contain the specified string.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. Use this token to retrieve
    # additional results when the response is truncated.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field to sort the results by. The only supported value is
    # `CreationTime`.
    member sort_by : (AWS::Bedrock::SortModelsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortModelsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The sort order for the results. Valid values are `Ascending` and
    # `Descending`. Default is `Descending`.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    # Filters deployments by status. Valid values are `CREATING`, `ACTIVE`,
    # and `FAILED`.
    member status_equals : (AWS::Bedrock::CustomModelDeploymentStatus | ::String), "statusEquals", converter: AWS::Bedrock::Converters::CustomModelDeploymentStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # Filters deployments by the Amazon Resource Name (ARN) of the
    # associated custom model.
    member model_arn_equals : ::String, "modelArnEquals", ignore_serialize: true, http: {location: :query, wire: "modelArnEquals"}

    define_shape_methods
  end

  class ListCustomModelDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results. This value is null when there
    # are no more results to return.
    member next_token : ::String, "nextToken"

    # A list of custom model deployment summaries.
    member model_deployment_summaries : ::Array(AWS::Bedrock::CustomModelDeploymentSummary), "modelDeploymentSummaries"

    define_shape_methods
  end

  class ListCustomModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Return custom models created before the specified time.
    member creation_time_before : ::Time, "creationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeBefore", format: "date-time"}

    # Return custom models created after the specified time.
    member creation_time_after : ::Time, "creationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeAfter", format: "date-time"}

    # Return custom models only if the job name contains these characters.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # Return custom models only if the base model Amazon Resource Name (ARN)
    # matches this parameter.
    member base_model_arn_equals : ::String, "baseModelArnEquals", ignore_serialize: true, http: {location: :query, wire: "baseModelArnEquals"}

    # Return custom models only if the foundation model Amazon Resource Name
    # (ARN) matches this parameter.
    member foundation_model_arn_equals : ::String, "foundationModelArnEquals", ignore_serialize: true, http: {location: :query, wire: "foundationModelArnEquals"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field to sort by in the returned list of models.
    member sort_by : (AWS::Bedrock::SortModelsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortModelsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The sort order of the results.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    # Return custom models depending on if the current account owns them
    # (`true`) or if they were shared with the current account (`false`).
    member is_owned : ::Bool, "isOwned", ignore_serialize: true, http: {location: :query, wire: "isOwned"}

    # The status of them model to filter results by. Possible values
    # include:
    #
    # - `Creating` - Include only models that are currently being created
    #   and validated.
    # - `Active` - Include only models that have been successfully created
    #   and are ready for use.
    # - `Failed` - Include only models where the creation process failed.
    #
    # If you don't specify a status, the API returns models in all states.
    member model_status : (AWS::Bedrock::ModelStatus | ::String), "modelStatus", converter: AWS::Bedrock::Converters::ModelStatus, ignore_serialize: true, http: {location: :query, wire: "modelStatus"}

    define_shape_methods
  end

  class ListCustomModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    # Model summaries.
    member model_summaries : ::Array(AWS::Bedrock::CustomModelSummary), "modelSummaries"

    define_shape_methods
  end

  class ListEnforcedGuardrailsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Opaque continuation token of previous paginated response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEnforcedGuardrailsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Array of AccountEnforcedGuardrailOutputConfiguration objects.
    member guardrails_config : ::Array(AWS::Bedrock::AccountEnforcedGuardrailOutputConfiguration), "guardrailsConfig", required: true

    # Opaque continuation token of previous paginated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEvaluationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter to only list evaluation jobs created after a specified time.
    member creation_time_after : ::Time, "creationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeAfter", format: "date-time"}

    # A filter to only list evaluation jobs created before a specified time.
    member creation_time_before : ::Time, "creationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeBefore", format: "date-time"}

    # A filter to only list evaluation jobs that are of a certain status.
    member status_equals : (AWS::Bedrock::EvaluationJobStatus | ::String), "statusEquals", converter: AWS::Bedrock::Converters::EvaluationJobStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # A filter to only list evaluation jobs that are either model
    # evaluations or knowledge base evaluations.
    member application_type_equals : (AWS::Bedrock::ApplicationType | ::String), "applicationTypeEquals", converter: AWS::Bedrock::Converters::ApplicationType, ignore_serialize: true, http: {location: :query, wire: "applicationTypeEquals"}

    # A filter to only list evaluation jobs that contain a specified string
    # in the job name.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Continuation token from the previous response, for Amazon Bedrock to
    # list the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifies a creation time to sort the list of evaluation jobs by when
    # they were created.
    member sort_by : (AWS::Bedrock::SortJobsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortJobsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # Specifies whether to sort the list of evaluation jobs by either
    # ascending or descending order.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListEvaluationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Continuation token from the previous response, for Amazon Bedrock to
    # list the next set of results.
    member next_token : ::String, "nextToken"

    # A list of summaries of the evaluation jobs.
    member job_summaries : ::Array(AWS::Bedrock::EvaluationSummary), "jobSummaries"

    define_shape_methods
  end

  class ListFoundationModelAgreementOffersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Model Id of the foundation model.
    member model_id : ::String, "modelId", ignore_serialize: true, required: true, http: {location: :label, wire: "modelId"}

    # Type of offer associated with the model.
    member offer_type : (AWS::Bedrock::OfferType | ::String), "offerType", converter: AWS::Bedrock::Converters::OfferType, ignore_serialize: true, http: {location: :query, wire: "offerType"}

    define_shape_methods
  end

  class ListFoundationModelAgreementOffersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Model Id of the foundation model.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # List of the offers associated with the specified model.
    member offers : ::Array(AWS::Bedrock::Offer), "offers", required: true

    define_shape_methods
  end

  class ListFoundationModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Return models belonging to the model provider that you specify.
    member by_provider : ::String, "byProvider", ignore_serialize: true, http: {location: :query, wire: "byProvider"}

    # Return models that support the customization type that you specify.
    # For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    member by_customization_type : (AWS::Bedrock::ModelCustomization | ::String), "byCustomizationType", converter: AWS::Bedrock::Converters::ModelCustomization, ignore_serialize: true, http: {location: :query, wire: "byCustomizationType"}

    # Return models that support the output modality that you specify.
    member by_output_modality : (AWS::Bedrock::ModelModality | ::String), "byOutputModality", converter: AWS::Bedrock::Converters::ModelModality, ignore_serialize: true, http: {location: :query, wire: "byOutputModality"}

    # Return models that support the inference type that you specify. For
    # more information, see [Provisioned
    # Throughput](https://docs.aws.amazon.com/bedrock/latest/userguide/prov-throughput.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    member by_inference_type : (AWS::Bedrock::InferenceType | ::String), "byInferenceType", converter: AWS::Bedrock::Converters::InferenceType, ignore_serialize: true, http: {location: :query, wire: "byInferenceType"}

    # The ID or Amazon Resource Name (ARN) of a project. Amazon Bedrock uses
    # the project's trusted access program participation when determining
    # which models to return. The project must belong to your account in the
    # same AWS Region and partition as the request.
    #
    # If you omit this parameter or specify `default`, Amazon Bedrock uses
    # your account's participation, including organization inheritance. A
    # project that doesn't exist or is archived causes a
    # `ValidationException`.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :query, wire: "projectIdentifier"}

    define_shape_methods
  end

  class ListFoundationModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of Amazon Bedrock foundation models.
    member model_summaries : ::Array(AWS::Bedrock::FoundationModelSummary), "modelSummaries"

    define_shape_methods
  end

  class ListGuardrailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the guardrail. This can be an ID or the ARN.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, http: {location: :query, wire: "guardrailIdentifier"}

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If there are more results than were returned in the response, the
    # response returns a `nextToken` that you can send in another
    # `ListGuardrails` request to see the next batch of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGuardrailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains details about a guardrail.
    member guardrails : ::Array(AWS::Bedrock::GuardrailSummary), "guardrails", required: true

    # If there are more results than were returned in the response, the
    # response returns a `nextToken` that you can send in another
    # `ListGuardrails` request to see the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " guardrails="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListImportedModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Return imported models that created before the specified time.
    member creation_time_before : ::Time, "creationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeBefore", format: "date-time"}

    # Return imported models that were created after the specified time.
    member creation_time_after : ::Time, "creationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeAfter", format: "date-time"}

    # Return imported models only if the model name contains these
    # characters.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field to sort by in the returned list of imported models.
    member sort_by : (AWS::Bedrock::SortModelsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortModelsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # Specifies whetehr to sort the results in ascending or descending
    # order.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListImportedModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    # Model summaries.
    member model_summaries : ::Array(AWS::Bedrock::ImportedModelSummary), "modelSummaries"

    define_shape_methods
  end

  class ListInferenceProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters for inference profiles that match the type you specify.
    #
    # - `SYSTEM_DEFINED` – The inference profile is defined by Amazon
    #   Bedrock. You can route inference requests across regions with these
    #   inference profiles.
    # - `APPLICATION` – The inference profile was created by a user. This
    #   type of inference profile can track metrics and costs when invoking
    #   the model in it. The inference profile may route requests to one or
    #   multiple regions.
    member type_equals : (AWS::Bedrock::InferenceProfileType | ::String), "typeEquals", converter: AWS::Bedrock::Converters::InferenceProfileType, ignore_serialize: true, http: {location: :query, wire: "type"}

    # The ID or Amazon Resource Name (ARN) of a project. Amazon Bedrock uses
    # the project's trusted access program participation when determining
    # which system-defined inference profiles to return. The project must
    # belong to your account in the same AWS Region and partition as the
    # request.
    #
    # If you omit this parameter or specify `default`, Amazon Bedrock uses
    # your account's participation, including organization inheritance.
    #
    # A project that doesn't exist or is archived causes a
    # `ValidationException`. Specifying a project other than `default` with
    # `typeEquals` set to `APPLICATION` also causes a `ValidationException`.
    # Omit `typeEquals` or set it to `SYSTEM_DEFINED` to list system-defined
    # inference profiles for the project.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :query, wire: "projectIdentifier"}

    define_shape_methods
  end

  class ListInferenceProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of information about each inference profile that you can use.
    member inference_profile_summaries : ::Array(AWS::Bedrock::InferenceProfileSummary), "inferenceProfileSummaries"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inference_profile_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMarketplaceModelEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. If more
    # results are available, the operation returns a `NextToken` value.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. You receive this token from a
    # previous `ListMarketplaceModelEndpoints` call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # If specified, only endpoints for the given model source identifier are
    # returned.
    member model_source_equals : ::String, "modelSourceEquals", ignore_serialize: true, http: {location: :query, wire: "modelSourceIdentifier"}

    define_shape_methods
  end

  class ListMarketplaceModelEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of endpoint summaries.
    member marketplace_model_endpoints : ::Array(AWS::Bedrock::MarketplaceModelEndpointSummary), "marketplaceModelEndpoints"

    # The token for the next set of results. Use this token to get the next
    # set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListModelCopyJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters for model copy jobs created after the specified time.
    member creation_time_after : ::Time, "creationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeAfter", format: "date-time"}

    # Filters for model copy jobs created before the specified time.
    member creation_time_before : ::Time, "creationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeBefore", format: "date-time"}

    # Filters for model copy jobs whose status matches the value that you
    # specify.
    member status_equals : (AWS::Bedrock::ModelCopyJobStatus | ::String), "statusEquals", converter: AWS::Bedrock::Converters::ModelCopyJobStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # Filters for model copy jobs in which the account that the source model
    # belongs to is equal to the value that you specify.
    member source_account_equals : ::String, "sourceAccountEquals", ignore_serialize: true, http: {location: :query, wire: "sourceAccountEquals"}

    # Filters for model copy jobs in which the Amazon Resource Name (ARN) of
    # the source model to is equal to the value that you specify.
    member source_model_arn_equals : ::String, "sourceModelArnEquals", ignore_serialize: true, http: {location: :query, wire: "sourceModelArnEquals"}

    # Filters for model copy jobs in which the name of the copied model
    # contains the string that you specify.
    member target_model_name_contains : ::String, "targetModelNameContains", ignore_serialize: true, http: {location: :query, wire: "outputModelNameContains"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field to sort by in the returned list of model copy jobs.
    member sort_by : (AWS::Bedrock::SortJobsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortJobsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # Specifies whether to sort the results in ascending or descending
    # order.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListModelCopyJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    # A list of information about each model copy job.
    member model_copy_job_summaries : ::Array(AWS::Bedrock::ModelCopyJobSummary), "modelCopyJobSummaries"

    define_shape_methods
  end

  class ListModelCustomizationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Return customization jobs created after the specified time.
    member creation_time_after : ::Time, "creationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeAfter", format: "date-time"}

    # Return customization jobs created before the specified time.
    member creation_time_before : ::Time, "creationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeBefore", format: "date-time"}

    # Return customization jobs with the specified status.
    member status_equals : (AWS::Bedrock::FineTuningJobStatus | ::String), "statusEquals", converter: AWS::Bedrock::Converters::FineTuningJobStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # Return customization jobs only if the job name contains these
    # characters.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field to sort by in the returned list of jobs.
    member sort_by : (AWS::Bedrock::SortJobsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortJobsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The sort order of the results.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListModelCustomizationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    # Job summaries.
    member model_customization_job_summaries : ::Array(AWS::Bedrock::ModelCustomizationJobSummary), "modelCustomizationJobSummaries"

    define_shape_methods
  end

  class ListModelImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Return import jobs that were created after the specified time.
    member creation_time_after : ::Time, "creationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeAfter", format: "date-time"}

    # Return import jobs that were created before the specified time.
    member creation_time_before : ::Time, "creationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeBefore", format: "date-time"}

    # Return imported jobs with the specified status.
    member status_equals : (AWS::Bedrock::ModelImportJobStatus | ::String), "statusEquals", converter: AWS::Bedrock::Converters::ModelImportJobStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # Return imported jobs only if the job name contains these characters.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field to sort by in the returned list of imported jobs.
    member sort_by : (AWS::Bedrock::SortJobsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortJobsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # Specifies whether to sort the results in ascending or descending
    # order.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListModelImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    # Import job summaries.
    member model_import_job_summaries : ::Array(AWS::Bedrock::ModelImportJobSummary), "modelImportJobSummaries"

    define_shape_methods
  end

  class ListModelInvocationJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify a time to filter for batch inference jobs that were submitted
    # after the time you specify.
    member submit_time_after : ::Time, "submitTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "submitTimeAfter", format: "date-time"}

    # Specify a time to filter for batch inference jobs that were submitted
    # before the time you specify.
    member submit_time_before : ::Time, "submitTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "submitTimeBefore", format: "date-time"}

    # Specify a status to filter for batch inference jobs whose statuses
    # match the string you specify.
    #
    # The following statuses are possible:
    #
    # - Submitted – This job has been submitted to a queue for validation.
    # - Validating – This job is being validated for the requirements
    #   described in [Format and upload your batch inference
    #   data](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference-data.html).
    #   The criteria include the following: Your IAM service role has access
    #   to the Amazon S3 buckets containing your files.
    # - Your files are .jsonl files and each individual record is a JSON
    #   object in the correct format. Note that validation doesn't check if
    #   the `modelInput` value matches the request body for the model.
    # - Your files fulfill the requirements for file size and number of
    #   records. For more information, see [Quotas for Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/quotas.html).
    #
    # Scheduled – This job has been validated and is now in a queue. The
    # job will automatically start when it reaches its turn.
    #
    # Expired – This job timed out because it was scheduled but didn't
    # begin before the set timeout duration. Submit a new job request.
    #
    # InProgress – This job has begun. You can start viewing the results
    # in the output S3 location.
    #
    # Completed – This job has successfully completed. View the output
    # files in the output S3 location.
    #
    # PartiallyCompleted – This job has partially completed. Not all of
    # your records could be processed in time. View the output files in the
    # output S3 location.
    #
    # Failed – This job has failed. Check the failure message for any
    # further details. For further assistance, reach out to the [Amazon Web
    # Services Support
    # Center](https://console.aws.amazon.com/support/home/).
    #
    # Stopped – This job was stopped by a user.
    #
    # Stopping – This job is being stopped by a user.
    member status_equals : (AWS::Bedrock::ModelInvocationJobStatus | ::String), "statusEquals", converter: AWS::Bedrock::Converters::ModelInvocationJobStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # Specify a string to filter for batch inference jobs whose names
    # contain the string.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # The maximum number of results to return. If there are more results
    # than the number that you specify, a `nextToken` value is returned. Use
    # the `nextToken` in a request to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If there were more results than the value you specified in the
    # `maxResults` field in a previous `ListModelInvocationJobs` request,
    # the response would have returned a `nextToken` value. To see the next
    # batch of results, send the `nextToken` value in another request.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # An attribute by which to sort the results.
    member sort_by : (AWS::Bedrock::SortJobsBy | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortJobsBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # Specifies whether to sort the results by ascending or descending
    # order.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListModelInvocationJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more results than can fit in the response, a `nextToken`
    # is returned. Use the `nextToken` in a request to return the next batch
    # of results.
    member next_token : ::String, "nextToken"

    # A list of items, each of which contains a summary about a batch
    # inference job.
    member invocation_job_summaries : ::Array(AWS::Bedrock::ModelInvocationJobSummary), "invocationJobSummaries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", invocation_job_summaries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The page size, continuation token, and optional lifecycle status filter
  # for listing projects.
  class ListProjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Continuation token from a previous ListProjects response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of projects to return in one response, from 1 to
    # 100. The default is 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Returns only the projects in this lifecycle status. When absent, no
    # status filtering is applied and every project is returned. New
    # lifecycle states extend the `ProjectStatus` enum, and with it this
    # filter, compatibly.
    member status_filter : (AWS::Bedrock::ProjectStatus | ::String), "statusFilter", converter: AWS::Bedrock::Converters::ProjectStatus, ignore_serialize: true, http: {location: :query, wire: "statusFilter"}

    define_shape_methods
  end

  # A page of projects and a continuation token when more results are
  # available.
  class ListProjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The projects returned for this page, including their details and data
    # retention settings.
    member project_summaries : ::Array(AWS::Bedrock::ProjectSummary), "projectSummaries", required: true

    # Continuation token; present only when more results exist. Pass it in
    # the next request to fetch the following page.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPromptRoutersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of prompt routers to return in one page of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The type of the prompt routers, such as whether it's default or
    # custom.
    member type_ : (AWS::Bedrock::PromptRouterType | ::String), "type", converter: AWS::Bedrock::Converters::PromptRouterType, ignore_serialize: true, http: {location: :query, wire: "type"}

    define_shape_methods
  end

  class ListPromptRoutersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of prompt router summaries.
    member prompt_router_summaries : ::Array(AWS::Bedrock::PromptRouterSummary), "promptRouterSummaries"

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_router_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListProvisionedModelThroughputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter that returns Provisioned Throughputs created after the
    # specified time.
    member creation_time_after : ::Time, "creationTimeAfter", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeAfter", format: "date-time"}

    # A filter that returns Provisioned Throughputs created before the
    # specified time.
    member creation_time_before : ::Time, "creationTimeBefore", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "creationTimeBefore", format: "date-time"}

    # A filter that returns Provisioned Throughputs if their statuses
    # matches the value that you specify.
    member status_equals : (AWS::Bedrock::ProvisionedModelStatus | ::String), "statusEquals", converter: AWS::Bedrock::Converters::ProvisionedModelStatus, ignore_serialize: true, http: {location: :query, wire: "statusEquals"}

    # A filter that returns Provisioned Throughputs whose model Amazon
    # Resource Name (ARN) is equal to the value that you specify.
    member model_arn_equals : ::String, "modelArnEquals", ignore_serialize: true, http: {location: :query, wire: "modelArnEquals"}

    # A filter that returns Provisioned Throughputs if their name contains
    # the expression that you specify.
    member name_contains : ::String, "nameContains", ignore_serialize: true, http: {location: :query, wire: "nameContains"}

    # THe maximum number of results to return in the response. If there are
    # more results than the number you specified, the response returns a
    # `nextToken` value. To see the next batch of results, send the
    # `nextToken` value in another list request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If there are more results than the number you specified in the
    # `maxResults` field, the response returns a `nextToken` value. To see
    # the next batch of results, specify the `nextToken` value in this
    # field.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The field by which to sort the returned list of Provisioned
    # Throughputs.
    member sort_by : (AWS::Bedrock::SortByProvisionedModels | ::String), "sortBy", converter: AWS::Bedrock::Converters::SortByProvisionedModels, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The sort order of the results.
    member sort_order : (AWS::Bedrock::SortOrder | ::String), "sortOrder", converter: AWS::Bedrock::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListProvisionedModelThroughputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If there are more results than the number you specified in the
    # `maxResults` field, this value is returned. To see the next batch of
    # results, include this value in the `nextToken` field in another list
    # request.
    member next_token : ::String, "nextToken"

    # A list of summaries, one for each Provisioned Throughput in the
    # response.
    member provisioned_model_summaries : ::Array(AWS::Bedrock::ProvisionedModelSummary), "provisionedModelSummaries"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the tags associated with this resource.
    member tags : ::Array(AWS::Bedrock::Tag), "tags"

    define_shape_methods
  end

  # The optional named project for which to resolve participation in visible
  # trusted access programs.
  class ListTrustedAccessProgramsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID or ARN of a named Bedrock project owned by the calling account
    # in this Region. When omitted, resolves participation for the calling
    # account, including participation inherited from its current
    # organization. When specified, resolves participation for the project,
    # including participation inherited from the account and its current
    # organization. You cannot specify the default project. Omit this field
    # to resolve its inherited participation. An ARN from another account,
    # Region, or partition returns ValidationException. A project that does
    # not exist in the calling account returns ResourceNotFoundException.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, http: {location: :query, wire: "projectIdentifier"}

    # Reserved for future pagination support. Currently ignored; the
    # response includes all visible programs.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Reserved for future pagination support. Omit this field.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # The visible trusted access programs and their resolved participation
  # statuses.
  class ListTrustedAccessProgramsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # All visible programs with resolved participation, ordered by program
    # ID. Always present, including an empty array when no programs are
    # visible.
    member program_summaries : ::Array(AWS::Bedrock::TrustedAccessProgramSummary), "programSummaries", required: true

    # Reserved for future pagination support. Currently omitted because the
    # response contains the complete list.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Configuration fields for invocation logging.
  class LoggingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # CloudWatch logging configuration.
    member cloud_watch_config : AWS::Bedrock::CloudWatchConfig, "cloudWatchConfig"

    # S3 configuration for storing log data.
    member s3_config : AWS::Bedrock::S3Config, "s3Config"

    # Set to include text data in the log delivery.
    member text_data_delivery_enabled : ::Bool, "textDataDeliveryEnabled"

    # Set to include image data in the log delivery.
    member image_data_delivery_enabled : ::Bool, "imageDataDeliveryEnabled"

    # Set to include embeddings data in the log delivery.
    member embedding_data_delivery_enabled : ::Bool, "embeddingDataDeliveryEnabled"

    # Set to include video data in the log delivery.
    member video_data_delivery_enabled : ::Bool, "videoDataDeliveryEnabled"

    # Set to include audio data in the log delivery.
    member audio_data_delivery_enabled : ::Bool, "audioDataDeliveryEnabled"

    define_shape_methods
  end

  # Contains details about an endpoint for a model from Amazon Bedrock
  # Marketplace.
  class MarketplaceModelEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "endpointArn", required: true

    # **Required.**
    # The ARN of the model from Amazon Bedrock Marketplace that is deployed
    # on this endpoint.
    member model_source_identifier : ::String, "modelSourceIdentifier", required: true

    # **Required.**
    # The timestamp when the endpoint was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The configuration of the endpoint, including the number and type of
    # instances used.
    member endpoint_config : AWS::Bedrock::EndpointConfig::Type, "endpointConfig", converter: AWS::Bedrock::EndpointConfig, required: true

    # **Required.**
    # The current status of the endpoint (e.g., Creating, InService,
    # Updating, Failed).
    member endpoint_status : ::String, "endpointStatus", required: true

    # The overall status of the endpoint in Amazon Bedrock Marketplace
    # (e.g., ACTIVE, INACTIVE).
    member status : (AWS::Bedrock::Status | ::String), "status", converter: AWS::Bedrock::Converters::Status

    # Additional information about the overall status, if available.
    member status_message : ::String, "statusMessage"

    # Additional information about the endpoint status, if available.
    member endpoint_status_message : ::String, "endpointStatusMessage"

    define_shape_methods
  end

  # Provides a summary of an endpoint for a model from Amazon Bedrock
  # Marketplace.
  class MarketplaceModelEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "endpointArn", required: true

    # **Required.**
    # The ARN of the model from Amazon Bedrock Marketplace that is deployed
    # on this endpoint.
    member model_source_identifier : ::String, "modelSourceIdentifier", required: true

    # **Required.**
    # The timestamp when the endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The overall status of the endpoint in Amazon Bedrock Marketplace.
    member status : (AWS::Bedrock::Status | ::String), "status", converter: AWS::Bedrock::Converters::Status

    # Additional information about the overall status, if available.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # Defines the schema for a metadata attribute used in Knowledge Base
  # vector searches. Metadata attributes provide additional context for
  # documents and can be used for filtering and reranking search results.
  class MetadataAttributeSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the metadata attribute. This key is used to
    # reference the attribute in filter expressions and reranking
    # configurations.
    member key : ::String, "key", required: true

    # **Required.**
    # The data type of the metadata attribute. The type determines how the
    # attribute can be used in filter expressions and reranking.
    member type_ : (AWS::Bedrock::AttributeType | ::String), "type", converter: AWS::Bedrock::Converters::AttributeType, required: true

    # **Required.**
    # An optional description of the metadata attribute that provides
    # additional context about its purpose and usage.
    member description : ::String, "description", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for how metadata should be used during the reranking
  # process in Knowledge Base vector searches. This determines which
  # metadata fields are included or excluded when reordering search results.
  class MetadataConfigurationForReranking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mode for selecting which metadata fields to include in the
    # reranking process. Valid values are ALL (use all available metadata
    # fields) or SELECTIVE (use only specified fields).
    member selection_mode : (AWS::Bedrock::RerankingMetadataSelectionMode | ::String), "selectionMode", converter: AWS::Bedrock::Converters::RerankingMetadataSelectionMode, required: true

    # Configuration for selective mode, which allows you to explicitly
    # include or exclude specific metadata fields during reranking. This is
    # only used when selectionMode is set to SELECTIVE.
    member selective_mode_configuration : AWS::Bedrock::RerankingMetadataSelectiveModeConfiguration::Type, "selectiveModeConfiguration", converter: AWS::Bedrock::RerankingMetadataSelectiveModeConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " selection_mode="
      @selection_mode.inspect(io)
      io << ", selective_mode_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the configuration for a model used in an advanced prompt
  # optimization job, including the model ID and inference parameters.
  class ModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model to use for optimization. The value depends on the resource
    # that you use:
    #
    # - If you use a base model, specify the model ID or its ARN. For a list
    #   of model IDs, see [Models at a
    #   glance](https://docs.aws.amazon.com/bedrock/latest/userguide/model-cards.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use a cross-Region (system-defined) inference profile,
    #   specify the inference profile ID or its ARN. For a list of inference
    #   profile IDs, see [Supported Regions and models for inference
    #   profiles](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference-support.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use an application inference profile, specify its full ARN,
    #   including the account ID and Region.
    member model_id : ::String, "modelId", required: true

    # The inference configuration for the model, including parameters such
    # as maximum tokens, temperature, and top-p.
    member inference_config : AWS::Bedrock::InferenceConfiguration, "inferenceConfig"

    # Additional model request fields. Use this to pass model-specific
    # parameters that are not included in the standard inference
    # configuration.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelCopyJobStatus, ModelCopyJobStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # Contains details about each model copy job.
  #
  # This data type is used in the following API operations:
  #
  # - [ListModelCopyJobs
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_ListModelCopyJobs.html#API_ListModelCopyJobs_ResponseSyntax)
  class ModelCopyJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resoource Name (ARN) of the model copy job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The status of the model copy job.
    member status : (AWS::Bedrock::ModelCopyJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelCopyJobStatus, required: true

    # **Required.**
    # The time that the model copy job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the copied model.
    member target_model_arn : ::String, "targetModelArn", required: true

    # **Required.**
    # The unique identifier of the account that the model being copied
    # originated from.
    member source_account_id : ::String, "sourceAccountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the original model being copied.
    member source_model_arn : ::String, "sourceModelArn", required: true

    # The name of the copied model.
    member target_model_name : ::String, "targetModelName"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # copied model.
    member target_model_kms_key_arn : ::String, "targetModelKmsKeyArn"

    # Tags associated with the copied model.
    member target_model_tags : ::Array(AWS::Bedrock::Tag), "targetModelTags"

    # If a model fails to be copied, a message describing why the job failed
    # is included here.
    member failure_message : ::String, "failureMessage"

    # The name of the original model being copied.
    member source_model_name : ::String, "sourceModelName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelCustomization, ModelCustomization,
    {FineTuning, "FINE_TUNING", ""},
    {ContinuedPreTraining, "CONTINUED_PRE_TRAINING", ""},
    {Distillation, "DISTILLATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelCustomizationJobStatus, ModelCustomizationJobStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
  )

  # Information about one customization job
  class ModelCustomizationJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the customization job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the base model.
    member base_model_arn : ::String, "baseModelArn", required: true

    # **Required.**
    # Name of the customization job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # Status of the customization job.
    member status : (AWS::Bedrock::ModelCustomizationJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelCustomizationJobStatus, required: true

    # **Required.**
    # Creation time of the custom model.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Details about the status of the data processing sub-task of the job.
    member status_details : AWS::Bedrock::StatusDetails, "statusDetails"

    # Time that the customization job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # Time that the customization job ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # Amazon Resource Name (ARN) of the custom model.
    member custom_model_arn : ::String, "customModelArn"

    # Name of the custom model.
    member custom_model_name : ::String, "customModelName"

    # Specifies whether to carry out continued pre-training of a model or
    # whether to fine-tune it. For more information, see [Custom
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models.html).
    member customization_type : (AWS::Bedrock::CustomizationType | ::String), "customizationType", converter: AWS::Bedrock::Converters::CustomizationType

    define_shape_methods
  end

  # The data source of the model to import.
  module ModelDataSource
    module Readers
      define_variant_readers(
        {as_s3_data_source, Variants::S3DataSource, AWS::Bedrock::S3DataSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 data source of the model to import.
      class S3DataSource
        getter value : AWS::Bedrock::S3DataSource

        def initialize(@value : AWS::Bedrock::S3DataSource)
        end

        include Readers
        override_variant_reader(as_s3_data_source, AWS::Bedrock::S3DataSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::S3DataSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3DataSource | Unknown

    define_variant_factories(
      {s3_data_source, S3DataSource, AWS::Bedrock::S3DataSource},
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
                 when "s3DataSource" then Variants::S3DataSource.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ModelDataSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ModelDataSource",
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
              in Variants::S3DataSource then "s3DataSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::ModelDataSource::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::ModelDataSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::ModelDataSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::ModelDataSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::ModelDataSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Model-specific information for the enforced guardrail configuration.
  class ModelEnforcement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Models to enforce the guardrail on.
    member included_models : ::Array(::String), "includedModels", required: true

    # **Required.**
    # Models to exclude from enforcement of the guardrail.
    member excluded_models : ::Array(::String), "excludedModels", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelImportJobStatus, ModelImportJobStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # Information about the import job.
  class ModelImportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the import job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The name of the import job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The status of the imported job.
    member status : (AWS::Bedrock::ModelImportJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelImportJobStatus, required: true

    # **Required.**
    # The time import job was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The time when the import job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # The time when import job ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon resource Name (ARN) of the imported model.
    member imported_model_arn : ::String, "importedModelArn"

    # The name of the imported model.
    member imported_model_name : ::String, "importedModelName"

    define_shape_methods
  end

  # Details about the location of the input to the batch inference job.
  module ModelInvocationJobInputDataConfig
    module Readers
      define_variant_readers(
        {as_s3_input_data_config, Variants::S3InputDataConfig, AWS::Bedrock::ModelInvocationJobS3InputDataConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains the configuration of the S3 location of the input data.
      class S3InputDataConfig
        getter value : AWS::Bedrock::ModelInvocationJobS3InputDataConfig

        def initialize(@value : AWS::Bedrock::ModelInvocationJobS3InputDataConfig)
        end

        include Readers
        override_variant_reader(as_s3_input_data_config, AWS::Bedrock::ModelInvocationJobS3InputDataConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::ModelInvocationJobS3InputDataConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3InputDataConfig | Unknown

    define_variant_factories(
      {s3_input_data_config, S3InputDataConfig, AWS::Bedrock::ModelInvocationJobS3InputDataConfig},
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
                 when "s3InputDataConfig" then Variants::S3InputDataConfig.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ModelInvocationJobInputDataConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ModelInvocationJobInputDataConfig",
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
              in Variants::S3InputDataConfig then "s3InputDataConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::ModelInvocationJobInputDataConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::ModelInvocationJobInputDataConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::ModelInvocationJobInputDataConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::ModelInvocationJobInputDataConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::ModelInvocationJobInputDataConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the configuration of the S3 location of the output data.
  module ModelInvocationJobOutputDataConfig
    module Readers
      define_variant_readers(
        {as_s3_output_data_config, Variants::S3OutputDataConfig, AWS::Bedrock::ModelInvocationJobS3OutputDataConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains the configuration of the S3 location of the output data.
      class S3OutputDataConfig
        getter value : AWS::Bedrock::ModelInvocationJobS3OutputDataConfig

        def initialize(@value : AWS::Bedrock::ModelInvocationJobS3OutputDataConfig)
        end

        include Readers
        override_variant_reader(as_s3_output_data_config, AWS::Bedrock::ModelInvocationJobS3OutputDataConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::ModelInvocationJobS3OutputDataConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3OutputDataConfig | Unknown

    define_variant_factories(
      {s3_output_data_config, S3OutputDataConfig, AWS::Bedrock::ModelInvocationJobS3OutputDataConfig},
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
            "ModelInvocationJobOutputDataConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ModelInvocationJobOutputDataConfig",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::ModelInvocationJobOutputDataConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::ModelInvocationJobOutputDataConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::ModelInvocationJobOutputDataConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::ModelInvocationJobOutputDataConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::ModelInvocationJobOutputDataConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the configuration of the S3 location of the input data.
  class ModelInvocationJobS3InputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 location of the input data.
    member s3_uri : ::String, "s3Uri", required: true

    # The format of the input data.
    member s3_input_format : (AWS::Bedrock::S3InputFormat | ::String), "s3InputFormat", converter: AWS::Bedrock::Converters::S3InputFormat

    # The ID of the Amazon Web Services account that owns the S3 bucket
    # containing the input data.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    define_shape_methods
  end

  # Contains the configuration of the S3 location of the output data.
  class ModelInvocationJobS3OutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 location of the output data.
    member s3_uri : ::String, "s3Uri", required: true

    # The unique identifier of the key that encrypts the S3 location of the
    # output data.
    member s3_encryption_key_id : ::String, "s3EncryptionKeyId"

    # The ID of the Amazon Web Services account that owns the S3 bucket
    # containing the output data.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelInvocationJobStatus, ModelInvocationJobStatus,
    {Submitted, "Submitted", ""},
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {PartiallyCompleted, "PartiallyCompleted", ""},
    {Expired, "Expired", ""},
    {Validating, "Validating", ""},
    {Scheduled, "Scheduled", ""},
  )

  # A summary of a batch inference job.
  class ModelInvocationJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch inference job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The name of the batch inference job.
    member job_name : ::String, "jobName", required: true

    # **Required.**
    # The unique identifier of the foundation model used for model
    # inference.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # carry out and manage batch inference. You can use the console to
    # create a default service role or follow the steps at [Create a service
    # role for batch
    # inference](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-iam-sr.html).
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The time at which the batch inference job was submitted.
    member submit_time : ::Time, "submitTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Details about the location of the input to the batch inference job.
    member input_data_config : AWS::Bedrock::ModelInvocationJobInputDataConfig::Type, "inputDataConfig", converter: AWS::Bedrock::ModelInvocationJobInputDataConfig, required: true

    # **Required.**
    # Details about the location of the output of the batch inference job.
    member output_data_config : AWS::Bedrock::ModelInvocationJobOutputDataConfig::Type, "outputDataConfig", converter: AWS::Bedrock::ModelInvocationJobOutputDataConfig, required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_request_token : ::String, "clientRequestToken"

    # The status of the batch inference job.
    #
    # The following statuses are possible:
    #
    # - Submitted – This job has been submitted to a queue for validation.
    # - Validating – This job is being validated for the requirements
    #   described in [Format and upload your batch inference
    #   data](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-inference-data.html).
    #   The criteria include the following: Your IAM service role has access
    #   to the Amazon S3 buckets containing your files.
    # - Your files are .jsonl files and each individual record is a JSON
    #   object in the correct format. Note that validation doesn't check if
    #   the `modelInput` value matches the request body for the model.
    # - Your files fulfill the requirements for file size and number of
    #   records. For more information, see [Quotas for Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/quotas.html).
    #
    # Scheduled – This job has been validated and is now in a queue. The
    # job will automatically start when it reaches its turn.
    #
    # Expired – This job timed out because it was scheduled but didn't
    # begin before the set timeout duration. Submit a new job request.
    #
    # InProgress – This job has begun. You can start viewing the results
    # in the output S3 location.
    #
    # Completed – This job has successfully completed. View the output
    # files in the output S3 location.
    #
    # PartiallyCompleted – This job has partially completed. Not all of
    # your records could be processed in time. View the output files in the
    # output S3 location.
    #
    # Failed – This job has failed. Check the failure message for any
    # further details. For further assistance, reach out to the [Amazon Web
    # Services Support
    # Center](https://console.aws.amazon.com/support/home/).
    #
    # Stopped – This job was stopped by a user.
    #
    # Stopping – This job is being stopped by a user.
    member status : (AWS::Bedrock::ModelInvocationJobStatus | ::String), "status", converter: AWS::Bedrock::Converters::ModelInvocationJobStatus

    # If the batch inference job failed, this field contains a message
    # describing why the job failed.
    member message : ::String, "message"

    # The time at which the batch inference job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the batch inference job ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The configuration of the Virtual Private Cloud (VPC) for the data in
    # the batch inference job. For more information, see [Protect batch
    # inference jobs using a
    # VPC](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-vpc).
    member vpc_config : AWS::Bedrock::VpcConfig, "vpcConfig"

    # The number of hours after which the batch inference job was set to
    # time out.
    member timeout_duration_in_hours : ::Int32, "timeoutDurationInHours"

    # The time at which the batch inference job times or timed out.
    member job_expiration_time : ::Time, "jobExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    # The invocation endpoint for ModelInvocationJob
    member model_invocation_type : (AWS::Bedrock::ModelInvocationType | ::String), "modelInvocationType", converter: AWS::Bedrock::Converters::ModelInvocationType

    # The total number of records in the batch inference job.
    member total_record_count : ::Int64, "totalRecordCount"

    # The number of records that have been processed in the batch inference
    # job.
    member processed_record_count : ::Int64, "processedRecordCount"

    # The number of records that were successfully processed in the batch
    # inference job.
    member success_record_count : ::Int64, "successRecordCount"

    # The number of records that failed to process in the batch inference
    # job.
    member error_record_count : ::Int64, "errorRecordCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_arn="
      @job_arn.inspect(io)
      io << ", job_name="
      @job_name.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", submit_time="
      @submit_time.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", timeout_duration_in_hours="
      @timeout_duration_in_hours.inspect(io)
      io << ", job_expiration_time="
      @job_expiration_time.inspect(io)
      io << ", model_invocation_type="
      @model_invocation_type.inspect(io)
      io << ", total_record_count="
      @total_record_count.inspect(io)
      io << ", processed_record_count="
      @processed_record_count.inspect(io)
      io << ", success_record_count="
      @success_record_count.inspect(io)
      io << ", error_record_count="
      @error_record_count.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelInvocationType, ModelInvocationType,
    {InvokeModel, "InvokeModel", ""},
    {Converse, "Converse", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelModality, ModelModality,
    {Text, "TEXT", ""},
    {Image, "IMAGE", ""},
    {Embedding, "EMBEDDING", ""},
  )

  # Contains the Amazon Resource Name (ARN) of a SageMaker AI model package
  # to use as the data source for a custom model.
  class ModelPackageArnDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the SageMaker AI model package. The
    # ARN must be for a model package of `restricted` type.
    #
    # To use a model package ARN, you must have the
    # `sagemaker:DescribeModelPackage` and
    # `sagemaker:AccessModelPackageData` permissions on the model package
    # resource.
    member model_package_arn : ::String, "modelPackageArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ModelStatus, ModelStatus,
    {Active, "Active", ""},
    {Creating, "Creating", ""},
    {Failed, "Failed", ""},
  )

  # An offer dictates usage terms for the model.
  class Offer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Offer token.
    member offer_token : ::String, "offerToken", required: true

    # **Required.**
    # Details about the terms of the offer.
    member term_details : AWS::Bedrock::TermDetails, "termDetails", required: true

    # Offer Id for a model offer.
    member offer_id : ::String, "offerId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::OfferType, OfferType,
    {All, "ALL", ""},
    {Public, "PUBLIC", ""},
  )

  # The configuration details for the model to process the prompt prior to
  # retrieval and response generation.
  class OrchestrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains configuration details for transforming the prompt.
    member query_transformation_configuration : AWS::Bedrock::QueryTransformationConfiguration, "queryTransformationConfiguration", required: true

    define_shape_methods
  end

  # S3 Location of the output data.
  class OutputDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI where the output data is stored.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::PerformanceConfigLatency, PerformanceConfigLatency,
    {Standard, "standard", ""},
    {Optimized, "optimized", ""},
  )

  # Contains performance settings for a model.
  class PerformanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to use the latency-optimized or standard version of
    # a model or inference profile.
    member latency : (AWS::Bedrock::PerformanceConfigLatency | ::String), "latency", converter: AWS::Bedrock::Converters::PerformanceConfigLatency

    define_shape_methods
  end

  # Describes the usage-based pricing term.
  class PricingTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes a usage price for each dimension.
    member rate_card : ::Array(AWS::Bedrock::DimensionalPriceRate), "rateCard", required: true

    define_shape_methods
  end

  # A project's data-retention setting: the project-scope mode, which may be
  # `inherit` to defer to the account scope or the model default. Uses the
  # same mode space as the account-level data-retention operations; the
  # effective mode for a request resolves project, then account, then model
  # default.
  class ProjectDataRetention
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The project's data retention mode. Use `inherit` to defer to the
    # account setting or model default.
    member mode : (AWS::Bedrock::DataRetentionMode | ::String), "mode", converter: AWS::Bedrock::Converters::DataRetentionMode, required: true

    define_shape_methods
  end

  # The lifecycle status of a project. An `archived` project rejects new
  # inference requests and mutations; its stored data remains readable until
  # it expires. There is no delete: archive is the terminal state.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ProjectStatus, ProjectStatus,
    {Active, "active", "The project has not been archived."},
    {Archived, "archived", "The project rejects new inference requests and mutations. Its stored data\nremains readable until it expires."},
  )

  # A project. The same field set every project-returning operation uses:
  # create, get, update, and archive all return the full project, and list
  # returns one per project.
  class ProjectSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The project ID. The account's default project uses `default`; a named
    # project's generated ID starts with `proj_`.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the project.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The project's display name. Project names do not have to be unique.
    member name : ::String, "name", required: true

    # **Required.**
    # The project's lifecycle status.
    member status : (AWS::Bedrock::ProjectStatus | ::String), "status", converter: AWS::Bedrock::Converters::ProjectStatus, required: true

    # **Required.**
    # The time the project was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The project's data retention setting. A mode of `inherit` defers to
    # the account setting or model default.
    member data_retention : AWS::Bedrock::ProjectDataRetention, "dataRetention", required: true

    # The time the project was archived.
    member archived_at : ::Time, "archivedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", data_retention="
      @data_retention.inspect(io)
      io << ", archived_at="
      @archived_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::PromptRouterStatus, PromptRouterStatus,
    {Available, "AVAILABLE", ""},
  )

  # Details about a prompt router.
  class PromptRouterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The router's name.
    member prompt_router_name : ::String, "promptRouterName", required: true

    # **Required.**
    # The router's routing criteria.
    member routing_criteria : AWS::Bedrock::RoutingCriteria, "routingCriteria", required: true

    # **Required.**
    # The router's ARN.
    member prompt_router_arn : ::String, "promptRouterArn", required: true

    # **Required.**
    # The router's models.
    member models : ::Array(AWS::Bedrock::PromptRouterTargetModel), "models", required: true

    # **Required.**
    # The router's fallback model.
    member fallback_model : AWS::Bedrock::PromptRouterTargetModel, "fallbackModel", required: true

    # **Required.**
    # The router's status.
    member status : (AWS::Bedrock::PromptRouterStatus | ::String), "status", converter: AWS::Bedrock::Converters::PromptRouterStatus, required: true

    # **Required.**
    # The summary's type.
    member type_ : (AWS::Bedrock::PromptRouterType | ::String), "type", converter: AWS::Bedrock::Converters::PromptRouterType, required: true

    # The router's description.
    member description : ::String, "description"

    # When the router was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # When the router was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_router_name="
      @prompt_router_name.inspect(io)
      io << ", routing_criteria="
      @routing_criteria.inspect(io)
      io << ", prompt_router_arn="
      @prompt_router_arn.inspect(io)
      io << ", models="
      @models.inspect(io)
      io << ", fallback_model="
      @fallback_model.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # The target model for a prompt router.
  class PromptRouterTargetModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target model's ARN.
    member model_arn : ::String, "modelArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::PromptRouterType, PromptRouterType,
    {Custom, "custom", ""},
    {Default, "default", ""},
  )

  # The template for the prompt that's sent to the model for response
  # generation.
  class PromptTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The template for the prompt that's sent to the model for response
    # generation. You can include prompt placeholders, which become replaced
    # before the prompt is sent to the model to provide instructions and
    # context to the model. In addition, you can include XML tags to
    # delineate meaningful sections of the prompt template.
    #
    # For more information, see [Knowledge base prompt
    # template](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html)
    # and [Use XML tags with Anthropic Claude
    # models](https://docs.anthropic.com/en/docs/build-with-claude/prompt-engineering/use-xml-tags).
    member text_prompt_template : ::String, "textPromptTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_prompt_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ProvisionedModelStatus, ProvisionedModelStatus,
    {Creating, "Creating", ""},
    {InService, "InService", ""},
    {Updating, "Updating", ""},
    {Failed, "Failed", ""},
  )

  # A summary of information about a Provisioned Throughput.
  #
  # This data type is used in the following API operations:
  #
  # - [ListProvisionedThroughputs
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_ListProvisionedModelThroughputs.html#API_ListProvisionedModelThroughputs_ResponseSyntax)
  class ProvisionedModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Provisioned Throughput.
    member provisioned_model_name : ::String, "provisionedModelName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Provisioned Throughput.
    member provisioned_model_arn : ::String, "provisionedModelArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the model associated with the
    # Provisioned Throughput.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the model requested to be associated
    # to this Provisioned Throughput. This value differs from the `modelArn`
    # if updating hasn't completed.
    member desired_model_arn : ::String, "desiredModelArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the base model for which the
    # Provisioned Throughput was created, or of the base model that the
    # custom model for which the Provisioned Throughput was created was
    # customized.
    member foundation_model_arn : ::String, "foundationModelArn", required: true

    # **Required.**
    # The number of model units allocated to the Provisioned Throughput.
    member model_units : ::Int32, "modelUnits", required: true

    # **Required.**
    # The number of model units that was requested to be allocated to the
    # Provisioned Throughput.
    member desired_model_units : ::Int32, "desiredModelUnits", required: true

    # **Required.**
    # The status of the Provisioned Throughput.
    member status : (AWS::Bedrock::ProvisionedModelStatus | ::String), "status", converter: AWS::Bedrock::Converters::ProvisionedModelStatus, required: true

    # **Required.**
    # The time that the Provisioned Throughput was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time that the Provisioned Throughput was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The duration for which the Provisioned Throughput was committed.
    member commitment_duration : (AWS::Bedrock::CommitmentDuration | ::String), "commitmentDuration", converter: AWS::Bedrock::Converters::CommitmentDuration

    # The timestamp for when the commitment term of the Provisioned
    # Throughput expires.
    member commitment_expiration_time : ::Time, "commitmentExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class PutAccountDataRetentionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data retention mode to set for the account.
    member mode : (AWS::Bedrock::DataRetentionMode | ::String), "mode", converter: AWS::Bedrock::Converters::DataRetentionMode, required: true

    define_shape_methods
  end

  class PutAccountDataRetentionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data retention mode set for the account.
    member mode : (AWS::Bedrock::DataRetentionMode | ::String), "mode", converter: AWS::Bedrock::Converters::DataRetentionMode, required: true

    # The time at which the data retention mode was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The model provider and retention storage destination to configure for
  # the calling account.
  class PutAccountDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    # **Required.**
    # Where retained data is delivered for this scope. customer_managed
    # requires storageConfiguration; amazon_managed forbids it.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # Destination bucket and key. Required when storageDestination is
    # customer_managed; rejected with ValidationException when
    # amazon_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    define_shape_methods
  end

  # The stored configuration after the write.
  class PutAccountDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scope addressed by the operation that returned this record.
    member scope : (AWS::Bedrock::DataRetentionStorageScope | ::String), "scope", converter: AWS::Bedrock::Converters::DataRetentionStorageScope, required: true

    # **Required.**
    # Model provider this configuration applies to.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, required: true

    # **Required.**
    # Where this record delivers retained data.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # **Required.**
    # Time the stored record last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The stored destination and key. Present only when storageDestination
    # is customer_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    # Validation state of the KMS key. Present only when storageDestination
    # is customer_managed.
    member kms_key_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "kmsKeyStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    # Validation state of the bucket. Present only when storageDestination
    # is customer_managed.
    member s3_bucket_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "s3BucketStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    define_shape_methods
  end

  class PutEnforcedGuardrailConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique ID for the account enforced configuration.
    member config_id : ::String, "configId"

    # **Required.**
    # Account-level enforced guardrail input configuration.
    member guardrail_inference_config : AWS::Bedrock::AccountEnforcedGuardrailInferenceInputConfiguration, "guardrailInferenceConfig", required: true

    define_shape_methods
  end

  class PutEnforcedGuardrailConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique ID for the account enforced configuration.
    member config_id : ::String, "configId"

    # Timestamp.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the role used to update the configuration.
    member updated_by : ::String, "updatedBy"

    define_shape_methods
  end

  class PutModelInvocationLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The logging configuration values to set.
    member logging_config : AWS::Bedrock::LoggingConfig, "loggingConfig", required: true

    define_shape_methods
  end

  class PutModelInvocationLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The model provider and retention storage destination to configure for
  # the organization.
  class PutOrganizationDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    # **Required.**
    # Where retained data is delivered for this scope. customer_managed
    # requires storageConfiguration; amazon_managed forbids it.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # Destination bucket and key. Required when storageDestination is
    # customer_managed; rejected with ValidationException when
    # amazon_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    define_shape_methods
  end

  # The organization's stored retention storage configuration after the
  # write.
  class PutOrganizationDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scope addressed by the operation that returned this record.
    member scope : (AWS::Bedrock::DataRetentionStorageScope | ::String), "scope", converter: AWS::Bedrock::Converters::DataRetentionStorageScope, required: true

    # **Required.**
    # Model provider this configuration applies to.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, required: true

    # **Required.**
    # Where this record delivers retained data.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # **Required.**
    # Time the stored record last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The stored destination and key. Present only when storageDestination
    # is customer_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    # Validation state of the KMS key. Present only when storageDestination
    # is customer_managed.
    member kms_key_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "kmsKeyStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    # Validation state of the bucket. Present only when storageDestination
    # is customer_managed.
    member s3_bucket_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "s3BucketStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    define_shape_methods
  end

  # The project, model provider, and retention storage destination to
  # configure.
  class PutProjectDataRetentionStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of a named project owned by the calling account in this
    # AWS Region. The default project is not supported; use the
    # account-level retention storage operations instead.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    # **Required.**
    # The model provider whose retention storage configuration is addressed
    # by this request.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, ignore_serialize: true, required: true, http: {location: :label, wire: "modelProvider"}

    # **Required.**
    # Where retained data is delivered for this scope. customer_managed
    # requires storageConfiguration; amazon_managed forbids it.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # Destination bucket and key. Required when storageDestination is
    # customer_managed; rejected with ValidationException when
    # amazon_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    define_shape_methods
  end

  # The project's stored retention storage configuration after the write.
  class PutProjectDataRetentionStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Scope addressed by the operation that returned this record.
    member scope : (AWS::Bedrock::DataRetentionStorageScope | ::String), "scope", converter: AWS::Bedrock::Converters::DataRetentionStorageScope, required: true

    # **Required.**
    # Model provider this configuration applies to.
    member model_provider : (AWS::Bedrock::DataRetentionStorageModelProvider | ::String), "modelProvider", converter: AWS::Bedrock::Converters::DataRetentionStorageModelProvider, required: true

    # **Required.**
    # Where this record delivers retained data.
    member storage_destination : (AWS::Bedrock::DataRetentionStorageDestination | ::String), "storageDestination", converter: AWS::Bedrock::Converters::DataRetentionStorageDestination, required: true

    # **Required.**
    # Time the stored record last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # ARN of the configured project.
    member project_arn : ::String, "projectArn", required: true

    # The stored destination and key. Present only when storageDestination
    # is customer_managed.
    member storage_configuration : AWS::Bedrock::DataRetentionStorageConfiguration, "storageConfiguration"

    # Validation state of the KMS key. Present only when storageDestination
    # is customer_managed.
    member kms_key_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "kmsKeyStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    # Validation state of the bucket. Present only when storageDestination
    # is customer_managed.
    member s3_bucket_status : (AWS::Bedrock::DataRetentionStorageResourceStatus | ::String), "s3BucketStatus", converter: AWS::Bedrock::Converters::DataRetentionStorageResourceStatus

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Bedrock resource to which this resource policy applies.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The JSON string representing the Bedrock resource policy.
    member resource_policy : ::String, "resourcePolicy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Bedrock resource to which this resource policy applies.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # The trusted access program and enrollment preference to save for the
  # calling account.
  class PutTrustedAccessProgramAccountEnrollmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    # **Required.**
    # The enrollment preference to store. A transition to enabled accepts
    # the program's terms. Changing the preference records a new updatedAt.
    # Repeating the same stored preference preserves updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    define_shape_methods
  end

  # The account's resulting stored enrollment setting. An initial inherit
  # write creates a stored setting with updatedAt.
  class PutTrustedAccessProgramAccountEnrollmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stored preference at the addressed scope. A missing enrollment returns
    # inherit without updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # **Required.**
    # The time the stored enrollment setting last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The trusted access program and enrollment preference to save for the
  # organization.
  class PutTrustedAccessProgramOrganizationEnrollmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    # **Required.**
    # The enrollment preference to store for the organization. A transition
    # to enabled accepts the program's terms. Changing the preference
    # records a new updatedAt. Repeating the same stored preference
    # preserves updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    define_shape_methods
  end

  # The organization's resulting stored enrollment setting. An initial
  # inherit write creates a stored setting with updatedAt.
  class PutTrustedAccessProgramOrganizationEnrollmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stored preference at the addressed scope. A missing enrollment returns
    # inherit without updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # **Required.**
    # The time the stored enrollment setting last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The trusted access program, named project, and enrollment preference to
  # save.
  class PutTrustedAccessProgramProjectEnrollmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    # **Required.**
    # The id or ARN of the named Bedrock project. The default project is not
    # supported; use PutTrustedAccessProgramAccountEnrollment for
    # account-level enrollment. An ARN from another account, Region, or
    # partition returns ValidationException. A project that does not exist
    # in the calling account returns ResourceNotFoundException.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    # **Required.**
    # The enrollment preference to store. A transition to enabled accepts
    # the program's terms. Changing the preference records a new updatedAt.
    # Repeating the same stored preference preserves updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    define_shape_methods
  end

  # The project's resulting stored enrollment setting. An initial inherit
  # write creates a stored setting with updatedAt.
  class PutTrustedAccessProgramProjectEnrollmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stored preference at the addressed scope. A missing enrollment returns
    # inherit without updatedAt.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # **Required.**
    # The time the stored enrollment setting last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class PutUseCaseForModelAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Put customer profile Request.
    member form_data : ::Bytes, "formData", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  class PutUseCaseForModelAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration details for transforming the prompt.
  class QueryTransformationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of transformation to apply to the prompt.
    member type_ : (AWS::Bedrock::QueryTransformationType | ::String), "type", converter: AWS::Bedrock::Converters::QueryTransformationType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::QueryTransformationType, QueryTransformationType,
    {QueryDecomposition, "QUERY_DECOMPOSITION", ""},
  )

  # Contains configuration details for retrieval of information and response
  # generation.
  module RAGConfig
    module Readers
      define_variant_readers(
        {as_knowledge_base_config, Variants::KnowledgeBaseConfig, AWS::Bedrock::KnowledgeBaseConfig::Type},
        {as_precomputed_rag_source_config, Variants::PrecomputedRagSourceConfig, AWS::Bedrock::EvaluationPrecomputedRagSourceConfig::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configuration details for knowledge base retrieval and
      # response generation.
      class KnowledgeBaseConfig
        getter value : AWS::Bedrock::KnowledgeBaseConfig::Type

        def initialize(@value : AWS::Bedrock::KnowledgeBaseConfig::Type)
        end

        include Readers
        override_variant_reader(as_knowledge_base_config, AWS::Bedrock::KnowledgeBaseConfig::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::KnowledgeBaseConfig.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::KnowledgeBaseConfig.to_json(value, json)
        end
      end

      # Contains configuration details about the RAG source used to generate
      # inference response data for a Knowledge Base evaluation job.
      class PrecomputedRagSourceConfig
        getter value : AWS::Bedrock::EvaluationPrecomputedRagSourceConfig::Type

        def initialize(@value : AWS::Bedrock::EvaluationPrecomputedRagSourceConfig::Type)
        end

        include Readers
        override_variant_reader(as_precomputed_rag_source_config, AWS::Bedrock::EvaluationPrecomputedRagSourceConfig::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::EvaluationPrecomputedRagSourceConfig.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::EvaluationPrecomputedRagSourceConfig.to_json(value, json)
        end
      end
    end

    alias Type = Variants::KnowledgeBaseConfig | Variants::PrecomputedRagSourceConfig | Unknown

    define_variant_factories(
      {knowledge_base_config, KnowledgeBaseConfig, AWS::Bedrock::KnowledgeBaseConfig::Type},
      {precomputed_rag_source_config, PrecomputedRagSourceConfig, AWS::Bedrock::EvaluationPrecomputedRagSourceConfig::Type},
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
                 when "knowledgeBaseConfig"        then Variants::KnowledgeBaseConfig.new(pull)
                 when "precomputedRagSourceConfig" then Variants::PrecomputedRagSourceConfig.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RAGConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RAGConfig",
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
              in Variants::KnowledgeBaseConfig        then "knowledgeBaseConfig"
              in Variants::PrecomputedRagSourceConfig then "precomputedRagSourceConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::RAGConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::RAGConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::RAGConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::RAGConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::RAGConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration settings for reinforcement fine-tuning (RFT), including
  # grader configuration and training hyperparameters.
  class RFTConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for the grader that evaluates model responses and
    # provides reward signals during RFT training.
    member grader_config : AWS::Bedrock::GraderConfig::Type, "graderConfig", converter: AWS::Bedrock::GraderConfig

    # Hyperparameters that control the reinforcement fine-tuning training
    # process, including learning rate, batch size, and epoch count.
    member hyper_parameters : AWS::Bedrock::RFTHyperParameters, "hyperParameters"

    define_shape_methods
  end

  # Hyperparameters for controlling the reinforcement fine-tuning training
  # process, including learning settings and evaluation intervals.
  class RFTHyperParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Number of training epochs to run during reinforcement fine-tuning.
    # Higher values may improve performance but increase training time.
    member epoch_count : ::Int32, "epochCount"

    # Number of training samples processed in each batch during
    # reinforcement fine-tuning (RFT) training. Larger batches may improve
    # training stability.
    member batch_size : ::Int32, "batchSize"

    # Learning rate for the reinforcement fine-tuning. Controls how quickly
    # the model adapts to reward signals.
    member learning_rate : ::Float32, "learningRate", converter: AWS::JSON::Float32Converter

    # Maximum length of input prompts during RFT training, measured in
    # tokens. Longer prompts allow more context but increase memory usage
    # and training-time.
    member max_prompt_length : ::Int32, "maxPromptLength"

    # Number of response samples generated per prompt during RFT training.
    # More samples provide better reward signal estimation.
    member training_sample_per_prompt : ::Int32, "trainingSamplePerPrompt"

    # Maximum number of tokens the model can generate in response to each
    # prompt during RFT training.
    member inference_max_tokens : ::Int32, "inferenceMaxTokens"

    # Level of reasoning effort applied during RFT training. Higher values
    # may improve response quality but increase training time.
    member reasoning_effort : (AWS::Bedrock::ReasoningEffort | ::String), "reasoningEffort", converter: AWS::Bedrock::Converters::ReasoningEffort

    # Interval between evaluation runs during RFT training, measured in
    # training steps. More frequent evaluation provides better monitoring.
    member eval_interval : ::Int32, "evalInterval"

    define_shape_methods
  end

  # Defines the value and corresponding definition for one rating in a
  # custom metric rating scale.
  class RatingScaleItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the definition for one rating in a custom metric rating scale.
    member definition : ::String, "definition", required: true

    # **Required.**
    # Defines the value for one rating in a custom metric rating scale.
    member value : AWS::Bedrock::RatingScaleItemValue::Type, "value", converter: AWS::Bedrock::RatingScaleItemValue, required: true

    define_shape_methods
  end

  # Defines the value for one rating in a custom metric rating scale.
  module RatingScaleItemValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_float_value, Variants::FloatValue, ::Float32},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string representing the value for a rating in a custom metric rating
      # scale.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A floating point number representing the value for a rating in a
      # custom metric rating scale.
      class FloatValue
        getter value : ::Float32

        def initialize(@value : ::Float32)
        end

        include Readers
        override_variant_reader(as_float_value, ::Float32)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float32Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float32Converter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::FloatValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {float_value, FloatValue, ::Float32},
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
                 when "stringValue" then Variants::StringValue.new(pull)
                 when "floatValue"  then Variants::FloatValue.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RatingScaleItemValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RatingScaleItemValue",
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
              in Variants::StringValue then "stringValue"
              in Variants::FloatValue  then "floatValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::RatingScaleItemValue::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::RatingScaleItemValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::RatingScaleItemValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::RatingScaleItemValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::RatingScaleItemValue.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::ReasoningEffort, ReasoningEffort,
    {Low, "low", ""},
    {Medium, "medium", ""},
    {High, "high", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::RegionAvailability, RegionAvailability,
    {Available, "AVAILABLE", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
  )

  class RegisterMarketplaceModelEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon SageMaker endpoint you want to register with
    # Amazon Bedrock Marketplace.
    member endpoint_identifier : ::String, "endpointIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointIdentifier"}

    # **Required.**
    # The ARN of the model from Amazon Bedrock Marketplace that is deployed
    # on the endpoint.
    member model_source_identifier : ::String, "modelSourceIdentifier", required: true

    define_shape_methods
  end

  class RegisterMarketplaceModelEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the registered endpoint.
    member marketplace_model_endpoint : AWS::Bedrock::MarketplaceModelEndpoint, "marketplaceModelEndpoint", required: true

    define_shape_methods
  end

  # A mapping of a metadata key to a value that it should or should not
  # equal.
  class RequestMetadataBaseFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include results where the key equals the value.
    member equals : ::Hash(::String, ::String), "equals"

    # Include results where the key does not equal the value.
    member not_equals : ::Hash(::String, ::String), "notEquals"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " equals="
      io << "[REDACTED]"
      io << ", not_equals="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Rules for filtering invocation logs. A filter can be a mapping of a
  # metadata key to a value that it should or should not equal (a base
  # filter), or a list of base filters that are all applied with `AND` or `OR`
  # logical operators
  module RequestMetadataFilters
    module Readers
      define_variant_readers(
        {as_equals, Variants::Equals, ::Hash(::String, ::String)},
        {as_not_equals, Variants::NotEquals, ::Hash(::String, ::String)},
        {as_and_all, Variants::AndAll, ::Array(AWS::Bedrock::RequestMetadataBaseFilters)},
        {as_or_all, Variants::OrAll, ::Array(AWS::Bedrock::RequestMetadataBaseFilters)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Include results where the key equals the value.
      class Equals
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_equals, ::Hash(::String, ::String))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => ::String
          pull.read_object do |__key|
            h[__key] = ::String.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Include results where the key does not equal the value.
      class NotEquals
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_not_equals, ::Hash(::String, ::String))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => ::String
          pull.read_object do |__key|
            h[__key] = ::String.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Include results where all of the based filters match.
      class AndAll
        getter value : ::Array(AWS::Bedrock::RequestMetadataBaseFilters)

        def initialize(@value : ::Array(AWS::Bedrock::RequestMetadataBaseFilters))
        end

        include Readers
        override_variant_reader(as_and_all, ::Array(AWS::Bedrock::RequestMetadataBaseFilters))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::RequestMetadataBaseFilters
          pull.read_array { arr << AWS::Bedrock::RequestMetadataBaseFilters.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Include results where any of the base filters match.
      class OrAll
        getter value : ::Array(AWS::Bedrock::RequestMetadataBaseFilters)

        def initialize(@value : ::Array(AWS::Bedrock::RequestMetadataBaseFilters))
        end

        include Readers
        override_variant_reader(as_or_all, ::Array(AWS::Bedrock::RequestMetadataBaseFilters))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::RequestMetadataBaseFilters
          pull.read_array { arr << AWS::Bedrock::RequestMetadataBaseFilters.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Equals | Variants::NotEquals | Variants::AndAll | Variants::OrAll | Unknown

    define_variant_factories(
      {equals, Equals, ::Hash(::String, ::String)},
      {not_equals, NotEquals, ::Hash(::String, ::String)},
      {and_all, AndAll, ::Array(AWS::Bedrock::RequestMetadataBaseFilters)},
      {or_all, OrAll, ::Array(AWS::Bedrock::RequestMetadataBaseFilters)},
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
                 when "equals"    then Variants::Equals.new(pull)
                 when "notEquals" then Variants::NotEquals.new(pull)
                 when "andAll"    then Variants::AndAll.new(pull)
                 when "orAll"     then Variants::OrAll.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RequestMetadataFilters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RequestMetadataFilters",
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
              in Variants::Equals    then "equals"
              in Variants::NotEquals then "notEquals"
              in Variants::AndAll    then "andAll"
              in Variants::OrAll     then "orAll"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::RequestMetadataFilters::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::RequestMetadataFilters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::RequestMetadataFilters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::RequestMetadataFilters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::RequestMetadataFilters.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::RerankingMetadataSelectionMode, RerankingMetadataSelectionMode,
    {Selective, "SELECTIVE", ""},
    {All, "ALL", ""},
  )

  # Configuration for selectively including or excluding metadata fields
  # during the reranking process. This allows you to control which metadata
  # attributes are considered when reordering search results.
  module RerankingMetadataSelectiveModeConfiguration
    module Readers
      define_variant_readers(
        {as_fields_to_include, Variants::FieldsToInclude, ::Array(AWS::Bedrock::FieldForReranking)},
        {as_fields_to_exclude, Variants::FieldsToExclude, ::Array(AWS::Bedrock::FieldForReranking)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of metadata field names to explicitly include in the reranking
      # process. Only these fields will be considered when reordering search
      # results. This parameter cannot be used together with fieldsToExclude.
      class FieldsToInclude
        getter value : ::Array(AWS::Bedrock::FieldForReranking)

        def initialize(@value : ::Array(AWS::Bedrock::FieldForReranking))
        end

        include Readers
        override_variant_reader(as_fields_to_include, ::Array(AWS::Bedrock::FieldForReranking))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::FieldForReranking
          pull.read_array { arr << AWS::Bedrock::FieldForReranking.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of metadata field names to explicitly exclude from the
      # reranking process. All metadata fields except these will be considered
      # when reordering search results. This parameter cannot be used together
      # with fieldsToInclude.
      class FieldsToExclude
        getter value : ::Array(AWS::Bedrock::FieldForReranking)

        def initialize(@value : ::Array(AWS::Bedrock::FieldForReranking))
        end

        include Readers
        override_variant_reader(as_fields_to_exclude, ::Array(AWS::Bedrock::FieldForReranking))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::FieldForReranking
          pull.read_array { arr << AWS::Bedrock::FieldForReranking.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldsToInclude | Variants::FieldsToExclude | Unknown

    define_variant_factories(
      {fields_to_include, FieldsToInclude, ::Array(AWS::Bedrock::FieldForReranking)},
      {fields_to_exclude, FieldsToExclude, ::Array(AWS::Bedrock::FieldForReranking)},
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
                 when "fieldsToInclude" then Variants::FieldsToInclude.new(pull)
                 when "fieldsToExclude" then Variants::FieldsToExclude.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RerankingMetadataSelectiveModeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RerankingMetadataSelectiveModeConfiguration",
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
              in Variants::FieldsToInclude then "fieldsToInclude"
              in Variants::FieldsToExclude then "fieldsToExclude"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::RerankingMetadataSelectiveModeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::RerankingMetadataSelectiveModeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::RerankingMetadataSelectiveModeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::RerankingMetadataSelectiveModeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::RerankingMetadataSelectiveModeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when attempting to delete or modify a resource that is currently
  # being used by other resources or operations. For example, trying to
  # delete an Automated Reasoning policy that is referenced by an active
  # guardrail.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource Amazon Resource Name (ARN) was not found. Check
  # the Amazon Resource Name (ARN) and try your request again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the filters to use on the metadata attributes/fields in the
  # knowledge base data sources before returning results.
  module RetrievalFilter
    module Readers
      define_variant_readers(
        {as_equals, Variants::Equals, AWS::Bedrock::FilterAttribute},
        {as_not_equals, Variants::NotEquals, AWS::Bedrock::FilterAttribute},
        {as_greater_than, Variants::GreaterThan, AWS::Bedrock::FilterAttribute},
        {as_greater_than_or_equals, Variants::GreaterThanOrEquals, AWS::Bedrock::FilterAttribute},
        {as_less_than, Variants::LessThan, AWS::Bedrock::FilterAttribute},
        {as_less_than_or_equals, Variants::LessThanOrEquals, AWS::Bedrock::FilterAttribute},
        {as_in_v, Variants::In, AWS::Bedrock::FilterAttribute},
        {as_not_in, Variants::NotIn, AWS::Bedrock::FilterAttribute},
        {as_starts_with, Variants::StartsWith, AWS::Bedrock::FilterAttribute},
        {as_list_contains, Variants::ListContains, AWS::Bedrock::FilterAttribute},
        {as_string_contains, Variants::StringContains, AWS::Bedrock::FilterAttribute},
        {as_and_all, Variants::AndAll, ::Array(AWS::Bedrock::RetrievalFilter::Type)},
        {as_or_all, Variants::OrAll, ::Array(AWS::Bedrock::RetrievalFilter::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value matches the value
      # in this object.
      #
      # The following example would return data sources with an animal
      # attribute whose value is 'cat': `"equals": { "key": "animal", "value":
      # "cat" }`
      class Equals
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_equals, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources that contain a metadata attribute whose
      # name matches the key and whose value doesn't match the value in this
      # object are returned.
      #
      # The following example would return data sources that don't contain an
      # animal attribute whose value is 'cat': `"notEquals": { "key":
      # "animal", "value": "cat" }`
      class NotEquals
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_not_equals, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value is greater than
      # the value in this object.
      #
      # The following example would return data sources with an year attribute
      # whose value is greater than '1989': `"greaterThan": { "key": "year",
      # "value": 1989 }`
      class GreaterThan
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value is greater than
      # or equal to the value in this object.
      #
      # The following example would return data sources with an year attribute
      # whose value is greater than or equal to '1989':
      # `"greaterThanOrEquals": { "key": "year", "value": 1989 }`
      class GreaterThanOrEquals
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than_or_equals, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value is less than the
      # value in this object.
      #
      # The following example would return data sources with an year attribute
      # whose value is less than to '1989': `"lessThan": { "key": "year",
      # "value": 1989 }`
      class LessThan
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value is less than or
      # equal to the value in this object.
      #
      # The following example would return data sources with an year attribute
      # whose value is less than or equal to '1989': `"lessThanOrEquals": {
      # "key": "year", "value": 1989 }`
      class LessThanOrEquals
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than_or_equals, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value is in the list
      # specified in the value in this object.
      #
      # The following example would return data sources with an animal
      # attribute that is either 'cat' or 'dog': `"in": { "key": "animal",
      # "value": ["cat", "dog"] }`
      class In
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_in_v, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value isn't in the list
      # specified in the value in this object.
      #
      # The following example would return data sources whose animal attribute
      # is neither 'cat' nor 'dog': `"notIn": { "key": "animal", "value":
      # ["cat", "dog"] }`
      class NotIn
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_not_in, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value starts with the
      # value in this object. This filter is currently only supported for
      # Amazon OpenSearch Serverless vector stores.
      #
      # The following example would return data sources with an animal
      # attribute starts with 'ca' (for example, 'cat' or 'camel').
      # `"startsWith": { "key": "animal", "value": "ca" }`
      class StartsWith
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_starts_with, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value is a list that
      # contains the value as one of its members.
      #
      # The following example would return data sources with an animals
      # attribute that is a list containing a cat member (for example,
      # `["dog", "cat"]`): `"listContains": { "key": "animals", "value": "cat"
      # }`
      class ListContains
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_list_contains, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the key and whose value is one of the
      # following:
      #
      # A string that contains the value as a substring. The following example
      # would return data sources with an animal attribute that contains the
      # substring at (for example, 'cat'): `"stringContains": { "key":
      # "animal", "value": "at" }`
      #
      # A list with a member that contains the value as a substring. The
      # following example would return data sources with an animals attribute
      # that is a list containing a member that contains the substring at (for
      # example, `["dog", "cat"]`): `"stringContains": { "key": "animals",
      # "value": "at" }`
      class StringContains
        getter value : AWS::Bedrock::FilterAttribute

        def initialize(@value : AWS::Bedrock::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_string_contains, AWS::Bedrock::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if their metadata attributes
      # fulfill all the filter conditions inside this list.
      class AndAll
        getter value : ::Array(AWS::Bedrock::RetrievalFilter::Type)

        def initialize(@value : ::Array(AWS::Bedrock::RetrievalFilter::Type))
        end

        include Readers
        override_variant_reader(as_and_all, ::Array(AWS::Bedrock::RetrievalFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::RetrievalFilter::Type
          pull.read_array { arr << AWS::Bedrock::RetrievalFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::RetrievalFilter::JSONArrayConverter.to_json(value, json)
        end
      end

      # Knowledge base data sources are returned if their metadata attributes
      # fulfill at least one of the filter conditions inside this list.
      class OrAll
        getter value : ::Array(AWS::Bedrock::RetrievalFilter::Type)

        def initialize(@value : ::Array(AWS::Bedrock::RetrievalFilter::Type))
        end

        include Readers
        override_variant_reader(as_or_all, ::Array(AWS::Bedrock::RetrievalFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Bedrock::RetrievalFilter::Type
          pull.read_array { arr << AWS::Bedrock::RetrievalFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::Bedrock::RetrievalFilter::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Equals | Variants::NotEquals | Variants::GreaterThan | Variants::GreaterThanOrEquals | Variants::LessThan | Variants::LessThanOrEquals | Variants::In | Variants::NotIn | Variants::StartsWith | Variants::ListContains | Variants::StringContains | Variants::AndAll | Variants::OrAll | Unknown

    define_variant_factories(
      {equals, Equals, AWS::Bedrock::FilterAttribute},
      {not_equals, NotEquals, AWS::Bedrock::FilterAttribute},
      {greater_than, GreaterThan, AWS::Bedrock::FilterAttribute},
      {greater_than_or_equals, GreaterThanOrEquals, AWS::Bedrock::FilterAttribute},
      {less_than, LessThan, AWS::Bedrock::FilterAttribute},
      {less_than_or_equals, LessThanOrEquals, AWS::Bedrock::FilterAttribute},
      {in_v, In, AWS::Bedrock::FilterAttribute},
      {not_in, NotIn, AWS::Bedrock::FilterAttribute},
      {starts_with, StartsWith, AWS::Bedrock::FilterAttribute},
      {list_contains, ListContains, AWS::Bedrock::FilterAttribute},
      {string_contains, StringContains, AWS::Bedrock::FilterAttribute},
      {and_all, AndAll, ::Array(AWS::Bedrock::RetrievalFilter::Type)},
      {or_all, OrAll, ::Array(AWS::Bedrock::RetrievalFilter::Type)},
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
                 when "equals"              then Variants::Equals.new(pull)
                 when "notEquals"           then Variants::NotEquals.new(pull)
                 when "greaterThan"         then Variants::GreaterThan.new(pull)
                 when "greaterThanOrEquals" then Variants::GreaterThanOrEquals.new(pull)
                 when "lessThan"            then Variants::LessThan.new(pull)
                 when "lessThanOrEquals"    then Variants::LessThanOrEquals.new(pull)
                 when "in"                  then Variants::In.new(pull)
                 when "notIn"               then Variants::NotIn.new(pull)
                 when "startsWith"          then Variants::StartsWith.new(pull)
                 when "listContains"        then Variants::ListContains.new(pull)
                 when "stringContains"      then Variants::StringContains.new(pull)
                 when "andAll"              then Variants::AndAll.new(pull)
                 when "orAll"               then Variants::OrAll.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RetrievalFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RetrievalFilter",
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
              in Variants::Equals              then "equals"
              in Variants::NotEquals           then "notEquals"
              in Variants::GreaterThan         then "greaterThan"
              in Variants::GreaterThanOrEquals then "greaterThanOrEquals"
              in Variants::LessThan            then "lessThan"
              in Variants::LessThanOrEquals    then "lessThanOrEquals"
              in Variants::In                  then "in"
              in Variants::NotIn               then "notIn"
              in Variants::StartsWith          then "startsWith"
              in Variants::ListContains        then "listContains"
              in Variants::StringContains      then "stringContains"
              in Variants::AndAll              then "andAll"
              in Variants::OrAll               then "orAll"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::RetrievalFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::RetrievalFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::RetrievalFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::RetrievalFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::RetrievalFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains configuration details for a knowledge base retrieval and
  # response generation.
  class RetrieveAndGenerateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource that contains your data for retrieving
    # information and generating responses.
    #
    # If you choose to use `EXTERNAL_SOURCES`, then currently only Claude 3
    # Sonnet models for knowledge bases are supported.
    member type_ : (AWS::Bedrock::RetrieveAndGenerateType | ::String), "type", converter: AWS::Bedrock::Converters::RetrieveAndGenerateType, required: true

    # Contains configuration details for the knowledge base retrieval and
    # response generation.
    member knowledge_base_configuration : AWS::Bedrock::KnowledgeBaseRetrieveAndGenerateConfiguration, "knowledgeBaseConfiguration"

    # The configuration for the external source wrapper object in the
    # `retrieveAndGenerate` function.
    member external_sources_configuration : AWS::Bedrock::ExternalSourcesRetrieveAndGenerateConfiguration, "externalSourcesConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", knowledge_base_configuration="
      io << "[REDACTED]"
      io << ", external_sources_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::RetrieveAndGenerateType, RetrieveAndGenerateType,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {ExternalSources, "EXTERNAL_SOURCES", ""},
  )

  # The configuration details for retrieving information from a knowledge
  # base.
  class RetrieveConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # Contains configuration details for knowledge base retrieval.
    member knowledge_base_retrieval_configuration : AWS::Bedrock::KnowledgeBaseRetrievalConfiguration, "knowledgeBaseRetrievalConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", knowledge_base_retrieval_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Routing criteria for a prompt router.
  class RoutingCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The criteria's response quality difference.
    member response_quality_difference : ::Float64, "responseQualityDifference", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # S3 configuration for storing log data.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # S3 bucket name.
    member bucket_name : ::String, "bucketName", required: true

    # S3 prefix.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  # The Amazon S3 data source of the model to import.
  class S3DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URI of the Amazon S3 data source.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::S3InputFormat, S3InputFormat,
    {Jsonl, "JSONL", ""},
  )

  # The unique wrapper object of the document from the S3 location.
  class S3ObjectDoc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI location for the wrapper object of the document.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  # Specifies the configuration for a Amazon SageMaker endpoint.
  class SageMakerEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of Amazon EC2 compute instances to deploy for initial
    # endpoint creation.
    member initial_instance_count : ::Int32, "initialInstanceCount", required: true

    # **Required.**
    # The Amazon EC2 compute instance type to deploy for hosting the model.
    member instance_type : ::String, "instanceType", required: true

    # **Required.**
    # The ARN of the IAM role that Amazon SageMaker can assume to access
    # model artifacts and docker image for deployment on Amazon EC2 compute
    # instances or for batch transform jobs.
    member execution_role : ::String, "executionRole", required: true

    # The Amazon Web Services KMS key that Amazon SageMaker uses to encrypt
    # data on the storage volume attached to the Amazon EC2 compute instance
    # that hosts the endpoint.
    member kms_encryption_key : ::String, "kmsEncryptionKey"

    # The VPC configuration for the endpoint.
    member vpc : AWS::Bedrock::VpcConfig, "vpc"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::SearchType, SearchType,
    {Hybrid, "HYBRID", ""},
    {Semantic, "SEMANTIC", ""},
  )

  # Selective content guarding controls for enforced guardrails.
  class SelectiveContentGuarding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Selective guarding mode for system prompts."
    member system : (AWS::Bedrock::SelectiveGuardingMode | ::String), "system", converter: AWS::Bedrock::Converters::SelectiveGuardingMode

    # Selective guarding mode for user messages.
    member messages : (AWS::Bedrock::SelectiveGuardingMode | ::String), "messages", converter: AWS::Bedrock::Converters::SelectiveGuardingMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::SelectiveGuardingMode, SelectiveGuardingMode,
    {Selective, "SELECTIVE", ""},
    {Comprehensive, "COMPREHENSIVE", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The number of requests exceeds the service quota. Resubmit your request
  # later.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Returned if the service cannot complete the request.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::SortByProvisionedModels, SortByProvisionedModels,
    {CreationTime, "CreationTime", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::SortJobsBy, SortJobsBy,
    {CreationTime, "CreationTime", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::SortModelsBy, SortModelsBy,
    {CreationTime, "CreationTime", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::SortOrder, SortOrder,
    {Ascending, "Ascending", ""},
    {Descending, "Descending", ""},
  )

  class StartAutomatedReasoningPolicyBuildWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy for
    # which to start the build workflow.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The type of build workflow to start (e.g., DOCUMENT_INGESTION for
    # processing new documents, POLICY_REPAIR for fixing existing policies).
    member build_workflow_type : (AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowType | ::String), "buildWorkflowType", converter: AWS::Bedrock::Converters::AutomatedReasoningPolicyBuildWorkflowType, ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowType"}

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than once. If this token matches a previous request,
    # Amazon Bedrock ignores the request but doesn't return an error.
    member client_request_token : ::String, "clientRequestToken", ignore_serialize: true, http: {location: :header, wire: "x-amz-client-token"}

    # **Required.**
    # The source content for the build workflow, such as documents to
    # analyze or repair instructions for existing policies.
    member source_content : AWS::Bedrock::AutomatedReasoningPolicyBuildWorkflowSource, "sourceContent", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", build_workflow_type="
      @build_workflow_type.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", source_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartAutomatedReasoningPolicyBuildWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The unique identifier of the newly started build workflow. Use this ID
    # to track the workflow's progress and retrieve its results.
    member build_workflow_id : ::String, "buildWorkflowId", required: true

    define_shape_methods
  end

  class StartAutomatedReasoningPolicyTestWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy to
    # test.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The build workflow identifier. The build workflow must show a
    # `COMPLETED` status before running tests.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    # The list of test identifiers to run. If not provided, all tests for
    # the policy are run.
    member test_case_ids : ::Array(::String), "testCaseIds"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request but doesn't return an
    # error.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartAutomatedReasoningPolicyTestWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy for which the test
    # workflow was started.
    member policy_arn : ::String, "policyArn", required: true

    define_shape_methods
  end

  # Identifies the trusted access program for which to prepare an account
  # application handoff.
  class StartTrustedAccessProgramAccountApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    define_shape_methods
  end

  # The information needed to continue the account's application with the
  # provider.
  class StartTrustedAccessProgramAccountApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provider handoff for the calling account.
    member result : AWS::Bedrock::TrustedAccessProgramApplicationResult::Type, "result", converter: AWS::Bedrock::TrustedAccessProgramApplicationResult, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies the trusted access program for which to prepare an
  # organization application handoff.
  class StartTrustedAccessProgramOrganizationApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    define_shape_methods
  end

  # The information needed to continue the organization's application with
  # the provider.
  class StartTrustedAccessProgramOrganizationApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provider handoff for the calling account's current organization.
    member result : AWS::Bedrock::TrustedAccessProgramApplicationResult::Type, "result", converter: AWS::Bedrock::TrustedAccessProgramApplicationResult, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies the trusted access program and named project for which to
  # prepare an application handoff.
  class StartTrustedAccessProgramProjectApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the trusted access program.
    member program_identifier : ::String, "programIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "programIdentifier"}

    # **Required.**
    # The id or ARN of the named Bedrock project. The default project is not
    # supported; use StartTrustedAccessProgramAccountApplication for an
    # account-level application. An ARN from another account, Region, or
    # partition returns ValidationException. A project that does not exist
    # in the calling account returns ResourceNotFoundException.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    define_shape_methods
  end

  # The information needed to continue the project's application with the
  # provider.
  class StartTrustedAccessProgramProjectApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provider handoff for the named project.
    member result : AWS::Bedrock::TrustedAccessProgramApplicationResult::Type, "result", converter: AWS::Bedrock::TrustedAccessProgramApplicationResult, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::Status, Status,
    {Registered, "REGISTERED", ""},
    {IncompatibleEndpoint, "INCOMPATIBLE_ENDPOINT", ""},
  )

  # For a Distillation job, the status details for sub-tasks of the job.
  # Possible statuses for each sub-task include the following:
  #
  # - NotStarted
  # - InProgress
  # - Completed
  # - Stopping
  # - Stopped
  # - Failed
  class StatusDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status details for the validation sub-task of the job.
    member validation_details : AWS::Bedrock::ValidationDetails, "validationDetails"

    # The status details for the data processing sub-task of the job.
    member data_processing_details : AWS::Bedrock::DataProcessingDetails, "dataProcessingDetails"

    # The status details for the training sub-task of the job.
    member training_details : AWS::Bedrock::TrainingDetails, "trainingDetails"

    define_shape_methods
  end

  # Stop Advanced Prompt Optimization Job Request
  class StopAdvancedPromptOptimizationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN or ID of the advanced prompt optimization job to stop.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods
  end

  # Stop Advanced Prompt Optimization Job Response
  class StopAdvancedPromptOptimizationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopEvaluationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluation job you want to stop.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_identifier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopEvaluationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopModelCustomizationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Job identifier of the job to stop.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods
  end

  class StopModelCustomizationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopModelInvocationJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch inference job to stop.
    member job_identifier : ::String, "jobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "jobIdentifier"}

    define_shape_methods
  end

  class StopModelInvocationJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a support term.
  class SupportTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the refund policy.
    member refund_policy_description : ::String, "refundPolicyDescription"

    define_shape_methods
  end

  # Definition of the key/value pair for a tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Key for the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # Value for the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    # Tags to associate with the resource.
    member tags : ::Array(AWS::Bedrock::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about a teacher model used for model customization.
  class TeacherModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the teacher model.
    member teacher_model_identifier : ::String, "teacherModelIdentifier", required: true

    # The maximum number of tokens requested when the customization job
    # invokes the teacher model.
    member max_response_length_for_inference : ::Int32, "maxResponseLengthForInference"

    define_shape_methods
  end

  # Describes the usage terms of an offer.
  class TermDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member usage_based_pricing_term : AWS::Bedrock::PricingTerm, "usageBasedPricingTerm", required: true

    # **Required.**
    # Describes the legal terms.
    member legal_term : AWS::Bedrock::LegalTerm, "legalTerm", required: true

    # **Required.**
    # Describes the support terms.
    member support_term : AWS::Bedrock::SupportTerm, "supportTerm", required: true

    # Describes the validity terms.
    member validity_term : AWS::Bedrock::ValidityTerm, "validityTerm"

    define_shape_methods
  end

  # The configuration details for text generation using a language model via
  # the `RetrieveAndGenerate` function.
  class TextInferenceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls the random-ness of text generated by the language model,
    # influencing how much the model sticks to the most predictable next
    # words versus exploring more surprising options. A lower temperature
    # value (e.g. 0.2 or 0.3) makes model outputs more deterministic or
    # predictable, while a higher temperature (e.g. 0.8 or 0.9) makes the
    # outputs more creative or unpredictable.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # A probability distribution threshold which controls what the model
    # considers for the set of possible next tokens. The model will only
    # consider the top p% of the probability distribution when generating
    # the next token.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # The maximum number of tokens to generate in the output text. Do not
    # use the minimum of 0 or the maximum of 65536. The limit values
    # described here are arbitrary values, for actual values consult the
    # limits defined by your specific model.
    member max_tokens : ::Int32, "maxTokens"

    # A list of sequences of characters that, if generated, will cause the
    # model to stop generating further tokens. Do not use a minimum length
    # of 1 or a maximum length of 1000. The limit values described here are
    # arbitrary values, for actual values consult the limits defined by your
    # specific model.
    member stop_sequences : ::Array(::String), "stopSequences"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The number of requests exceeds the limit. Resubmit your request later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the resource with too many tags.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The request contains more tags than can be associated with a resource
  # (50 tags per resource). The maximum number of tags includes both
  # existing tags and those included in your current request.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # S3 Location of the training data.
  class TrainingDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 URI where the training data is stored.
    member s3_uri : ::String, "s3Uri"

    # Settings for using invocation logs to customize a model.
    member invocation_logs_config : AWS::Bedrock::InvocationLogsConfig, "invocationLogsConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_uri="
      @s3_uri.inspect(io)
      io << ", invocation_logs_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # For a Distillation job, the status details for the training sub-task of
  # the job.
  class TrainingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the training sub-task of the job.
    member status : (AWS::Bedrock::JobStatusDetails | ::String), "status", converter: AWS::Bedrock::Converters::JobStatusDetails

    # The start time of the training sub-task of the job.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The latest update to the training sub-task of the job.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Metrics associated with the custom job.
  class TrainingMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Loss metric associated with the custom job.
    member training_loss : ::Float32, "trainingLoss", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Result of preparing an application. A provider handoff does not submit an
  # application, grant eligibility, or change enrollment. Clients must
  # tolerate unknown union members.
  module TrustedAccessProgramApplicationResult
    module Readers
      define_variant_readers(
        {as_provider_handoff, Variants::ProviderHandoff, AWS::Bedrock::TrustedAccessProgramProviderHandoff},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information for continuing the application with the provider.
      class ProviderHandoff
        getter value : AWS::Bedrock::TrustedAccessProgramProviderHandoff

        def initialize(@value : AWS::Bedrock::TrustedAccessProgramProviderHandoff)
        end

        include Readers
        override_variant_reader(as_provider_handoff, AWS::Bedrock::TrustedAccessProgramProviderHandoff)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Bedrock::TrustedAccessProgramProviderHandoff.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProviderHandoff | Unknown

    define_variant_factories(
      {provider_handoff, ProviderHandoff, AWS::Bedrock::TrustedAccessProgramProviderHandoff},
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
                 when "providerHandoff" then Variants::ProviderHandoff.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TrustedAccessProgramApplicationResult",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TrustedAccessProgramApplicationResult",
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
              in Variants::ProviderHandoff then "providerHandoff"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Bedrock::TrustedAccessProgramApplicationResult::Unknown"))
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
        pull.read_array { arr << ::AWS::Bedrock::TrustedAccessProgramApplicationResult.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Bedrock::TrustedAccessProgramApplicationResult.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Bedrock::TrustedAccessProgramApplicationResult.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Bedrock::TrustedAccessProgramApplicationResult.to_json(__v, json) } }
        end
      end
    end
  end

  # Customer preference for a trusted access program. Clients must tolerate
  # unknown values.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::TrustedAccessProgramOptIn, TrustedAccessProgramOptIn,
    {Inherit, "inherit", "Defer to a broader scope without accepting or declining the program at\nthis scope."},
    {Enabled, "enabled", "Accept the program's terms and opt in at this scope."},
    {Disabled, "disabled", "Explicitly opt out at this scope."},
  )

  # Information needed to continue an application with the provider.
  class TrustedAccessProgramProviderHandoff
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Opaque token binding the application to the authenticated customer,
    # requested program, and scope.
    member application_token : ::String, "applicationToken", required: true

    # **Required.**
    # Deadline for the provider to accept the application context. Start
    # another application handoff if the token expires before acceptance.
    member application_token_expires_at : ::Time, "applicationTokenExpiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Provider intake URL. When present, open it and paste the complete
    # application token into the provider's token field. Omitted when the
    # provider receives the application token through a separate
    # integration.
    member enrollment_url : ::String, "enrollmentUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_token="
      io << "[REDACTED]"
      io << ", application_token_expires_at="
      @application_token_expires_at.inspect(io)
      io << ", enrollment_url="
      @enrollment_url.inspect(io)
      io << ">"
    end
  end

  # Scope supplying a trusted access decision. Clients must tolerate unknown
  # values.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::TrustedAccessProgramScope, TrustedAccessProgramScope,
    {Organization, "organization", "The calling account's current organization."},
    {Account, "account", "The calling AWS account."},
    {Project, "project", "The named project addressed by the request."},
    {ProgramDefault, "program_default", "Program fallback when no stored record decides the status. This is not a\nwritable scope."},
  )

  # Resolved participation status for a trusted access program. Clients must
  # tolerate unknown values.
  ::AWS::Core.define_aws_enum(::AWS::Bedrock::TrustedAccessProgramStatus, TrustedAccessProgramStatus,
    {Requestable, "requestable", "No applicable approval or revocation exists. The status reason explains\nhow to request access."},
    {Eligible, "eligible", "Approved with no resolved enabled or disabled preference, or qualified by\na read-only automatic eligibility preview."},
    {Enabled, "enabled", "Approved and opted in for the evaluated context."},
    {Disabled, "disabled", "Approved and explicitly opted out at the deciding enrollment scope."},
    {Revoked, "revoked", "An applicable revocation removes eligibility. The saved opt-in preference\nis preserved."},
  )

  # Program details and participation resolved for the calling account and
  # optional named project.
  class TrustedAccessProgramSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier of the trusted access program.
    member program_id : ::String, "programId", required: true

    # **Required.**
    # Display name of the program.
    member name : ::String, "name", required: true

    # **Required.**
    # Description of the program and its effects on model access or data
    # handling.
    member description : ::String, "description", required: true

    # **Required.**
    # Name of the model provider offering the program.
    member provider_name : ::String, "providerName", required: true

    # **Required.**
    # URL with program details, terms, and instructions for obtaining
    # access.
    member details_url : ::String, "detailsUrl", required: true

    # **Required.**
    # Participation status resolved for the account and optional project
    # context.
    member status : (AWS::Bedrock::TrustedAccessProgramStatus | ::String), "status", converter: AWS::Bedrock::Converters::TrustedAccessProgramStatus, required: true

    # **Required.**
    # Scope deciding the status. This can differ from the scope supplying
    # the resolved opt-in preference and enrollment timestamps.
    member source : (AWS::Bedrock::TrustedAccessProgramScope | ::String), "source", converter: AWS::Bedrock::Converters::TrustedAccessProgramScope, required: true

    # **Required.**
    # Account and optional project context for which participation was
    # resolved.
    member resolved_for : AWS::Bedrock::TrustedAccessResolutionContext, "resolvedFor", required: true

    # **Required.**
    # Resolved customer preference, preserved independently of eligibility,
    # including while revoked.
    member opt_in : (AWS::Bedrock::TrustedAccessProgramOptIn | ::String), "optIn", converter: AWS::Bedrock::Converters::TrustedAccessProgramOptIn, required: true

    # Provider application intake URL. Omitted when the program has no
    # customer-facing intake URL.
    member enrollment_url : ::String, "enrollmentUrl"

    # Nonempty explanation for requestable or revoked status. Omitted for
    # other statuses.
    member status_reason : ::String, "statusReason"

    # Scope supplying the applicable approval or most-specific revocation.
    # Omitted when no approval or revocation applies.
    member eligibility_scope : (AWS::Bedrock::TrustedAccessProgramScope | ::String), "eligibilityScope", converter: AWS::Bedrock::Converters::TrustedAccessProgramScope

    # Last change to the enrollment supplying the resolved opt-in. Present
    # for enabled or disabled, including while revoked; omitted for inherit.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Account and optional project context evaluated when resolving a trusted
  # access program's status.
  class TrustedAccessResolutionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # AWS account for which the program status was resolved, including
    # applicable organization settings.
    member account_id : ::String, "accountId", required: true

    # The canonical ARN of the authorized named project for which
    # participation was resolved. Omitted when the request has no project
    # context.
    member project_arn : ::String, "projectArn"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to untag.
    member resource_arn : ::String, "resourceARN", required: true

    # **Required.**
    # Tag keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAutomatedReasoningPolicyAnnotationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy whose
    # annotations you want to update.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the build workflow whose annotations you want
    # to update.
    member build_workflow_id : ::String, "buildWorkflowId", ignore_serialize: true, required: true, http: {location: :label, wire: "buildWorkflowId"}

    # **Required.**
    # The updated annotations containing modified rules, variables, and
    # types for the policy.
    member annotations : ::Array(AWS::Bedrock::AutomatedReasoningPolicyAnnotation::Type), "annotations", converter: AWS::Bedrock::AutomatedReasoningPolicyAnnotation::JSONArrayConverter, required: true

    # **Required.**
    # The hash value of the annotation set that you're updating. This is
    # used for optimistic concurrency control to prevent conflicting
    # updates.
    member last_updated_annotation_set_hash : ::String, "lastUpdatedAnnotationSetHash", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", build_workflow_id="
      @build_workflow_id.inspect(io)
      io << ", annotations="
      io << "[REDACTED]"
      io << ", last_updated_annotation_set_hash="
      @last_updated_annotation_set_hash.inspect(io)
      io << ">"
    end
  end

  class UpdateAutomatedReasoningPolicyAnnotationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The unique identifier of the build workflow.
    member build_workflow_id : ::String, "buildWorkflowId", required: true

    # **Required.**
    # The new hash value representing the updated state of the annotations.
    member annotation_set_hash : ::String, "annotationSetHash", required: true

    # **Required.**
    # The timestamp when the annotations were updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class UpdateAutomatedReasoningPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy to
    # update. This must be the ARN of a draft policy.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The updated policy definition containing the formal logic rules,
    # variables, and types.
    member policy_definition : AWS::Bedrock::AutomatedReasoningPolicyDefinition, "policyDefinition", required: true

    # The updated name for the Automated Reasoning policy.
    member name : ::String, "name"

    # The updated description for the Automated Reasoning policy.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", policy_definition="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAutomatedReasoningPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The updated name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The hash of the updated policy definition.
    member definition_hash : ::String, "definitionHash", required: true

    # **Required.**
    # The timestamp when the policy was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", definition_hash="
      @definition_hash.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class UpdateAutomatedReasoningPolicyTestCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Automated Reasoning policy that
    # contains the test.
    member policy_arn : ::String, "policyArn", ignore_serialize: true, required: true, http: {location: :label, wire: "policyArn"}

    # **Required.**
    # The unique identifier of the test to update.
    member test_case_id : ::String, "testCaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "testCaseId"}

    # **Required.**
    # The updated content to be validated by the Automated Reasoning policy.
    member guard_content : ::String, "guardContent", required: true

    # The updated input query or prompt that generated the content.
    member query_content : ::String, "queryContent"

    # **Required.**
    # The timestamp when the test was last updated. This is used as a
    # concurrency token to prevent conflicting modifications.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The updated expected result of the Automated Reasoning check.
    member expected_aggregated_findings_result : (AWS::Bedrock::AutomatedReasoningCheckResult | ::String), "expectedAggregatedFindingsResult", converter: AWS::Bedrock::Converters::AutomatedReasoningCheckResult, required: true

    # The updated minimum confidence level for logic validation. If null is
    # provided, the threshold will be removed.
    member confidence_threshold : ::Float64, "confidenceThreshold", converter: AWS::JSON::Float64Converter

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_arn="
      @policy_arn.inspect(io)
      io << ", test_case_id="
      @test_case_id.inspect(io)
      io << ", guard_content="
      io << "[REDACTED]"
      io << ", query_content="
      io << "[REDACTED]"
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", expected_aggregated_findings_result="
      @expected_aggregated_findings_result.inspect(io)
      io << ", confidence_threshold="
      @confidence_threshold.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ">"
    end
  end

  class UpdateAutomatedReasoningPolicyTestCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy that contains the updated
    # test.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The unique identifier of the updated test.
    member test_case_id : ::String, "testCaseId", required: true

    define_shape_methods
  end

  class UpdateCustomModelDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the new custom model to deploy. This replaces the currently
    # deployed model.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # Identifier of the custom model deployment to update with the new
    # custom model.
    member custom_model_deployment_identifier : ::String, "customModelDeploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "customModelDeploymentIdentifier"}

    define_shape_methods
  end

  class UpdateCustomModelDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the custom model deployment being updated.
    member custom_model_deployment_arn : ::String, "customModelDeploymentArn", required: true

    define_shape_methods
  end

  class UpdateGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the guardrail. This can be an ID or the ARN.
    member guardrail_identifier : ::String, "guardrailIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "guardrailIdentifier"}

    # **Required.**
    # A name for the guardrail.
    member name : ::String, "name", required: true

    # A description of the guardrail.
    member description : ::String, "description"

    # The topic policy to configure for the guardrail.
    member topic_policy_config : AWS::Bedrock::GuardrailTopicPolicyConfig, "topicPolicyConfig"

    # The content policy to configure for the guardrail.
    member content_policy_config : AWS::Bedrock::GuardrailContentPolicyConfig, "contentPolicyConfig"

    # The word policy to configure for the guardrail.
    member word_policy_config : AWS::Bedrock::GuardrailWordPolicyConfig, "wordPolicyConfig"

    # The sensitive information policy to configure for the guardrail.
    member sensitive_information_policy_config : AWS::Bedrock::GuardrailSensitiveInformationPolicyConfig, "sensitiveInformationPolicyConfig"

    # The contextual grounding policy configuration used to update a
    # guardrail.
    member contextual_grounding_policy_config : AWS::Bedrock::GuardrailContextualGroundingPolicyConfig, "contextualGroundingPolicyConfig"

    # Updated configuration for Automated Reasoning policies associated with
    # the guardrail.
    member automated_reasoning_policy_config : AWS::Bedrock::GuardrailAutomatedReasoningPolicyConfig, "automatedReasoningPolicyConfig"

    # The system-defined guardrail profile that you're using with your
    # guardrail. Guardrail profiles define the destination Amazon Web
    # Services Regions where guardrail inference requests can be
    # automatically routed.
    #
    # For more information, see the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails-cross-region.html).
    member cross_region_config : AWS::Bedrock::GuardrailCrossRegionConfig, "crossRegionConfig"

    # **Required.**
    # The message to return when the guardrail blocks a prompt.
    member blocked_input_messaging : ::String, "blockedInputMessaging", required: true

    # **Required.**
    # The message to return when the guardrail blocks a model response.
    member blocked_outputs_messaging : ::String, "blockedOutputsMessaging", required: true

    # The ARN of the KMS key with which to encrypt the guardrail.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " guardrail_identifier="
      @guardrail_identifier.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", topic_policy_config="
      io << "[REDACTED]"
      io << ", content_policy_config="
      io << "[REDACTED]"
      io << ", word_policy_config="
      io << "[REDACTED]"
      io << ", sensitive_information_policy_config="
      @sensitive_information_policy_config.inspect(io)
      io << ", contextual_grounding_policy_config="
      io << "[REDACTED]"
      io << ", automated_reasoning_policy_config="
      @automated_reasoning_policy_config.inspect(io)
      io << ", cross_region_config="
      @cross_region_config.inspect(io)
      io << ", blocked_input_messaging="
      io << "[REDACTED]"
      io << ", blocked_outputs_messaging="
      io << "[REDACTED]"
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ">"
    end
  end

  class UpdateGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the guardrail
    member guardrail_id : ::String, "guardrailId", required: true

    # **Required.**
    # The ARN of the guardrail.
    member guardrail_arn : ::String, "guardrailArn", required: true

    # **Required.**
    # The version of the guardrail.
    member version : ::String, "version", required: true

    # **Required.**
    # The date and time at which the guardrail was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class UpdateMarketplaceModelEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint you want to update.
    member endpoint_arn : ::String, "endpointArn", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointArn"}

    # **Required.**
    # The new configuration for the endpoint, including the number and type
    # of instances to use.
    member endpoint_config : AWS::Bedrock::EndpointConfig::Type, "endpointConfig", converter: AWS::Bedrock::EndpointConfig, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. This token is listed as not required
    # because Amazon Web Services SDKs automatically generate it for you and
    # set this parameter. If you're not using the Amazon Web Services SDK or
    # the CLI, you must provide this token or the action will fail.
    member client_request_token : ::String, "clientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateMarketplaceModelEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the updated endpoint.
    member marketplace_model_endpoint : AWS::Bedrock::MarketplaceModelEndpoint, "marketplaceModelEndpoint", required: true

    define_shape_methods
  end

  # Identifies the project and the field to update. Specify exactly one of
  # `name` or `dataRetention`.
  class UpdateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id or ARN of the project to update.
    member project_identifier : ::String, "projectIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "projectIdentifier"}

    # The project's new display name. Specify this field only when
    # `dataRetention` is omitted. Project names do not have to be unique.
    member name : ::String, "name"

    # The project's new data-retention mode. Must be set on its own.
    member data_retention : AWS::Bedrock::ProjectDataRetention, "dataRetention"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " project_identifier="
      @project_identifier.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", data_retention="
      @data_retention.inspect(io)
      io << ">"
    end
  end

  # The project after the update.
  class UpdateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The project ID. The account's default project uses `default`; a named
    # project's generated ID starts with `proj_`.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the project.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The project's display name. Project names do not have to be unique.
    member name : ::String, "name", required: true

    # **Required.**
    # The project's lifecycle status.
    member status : (AWS::Bedrock::ProjectStatus | ::String), "status", converter: AWS::Bedrock::Converters::ProjectStatus, required: true

    # **Required.**
    # The time the project was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The project's data retention setting. A mode of `inherit` defers to
    # the account setting or model default.
    member data_retention : AWS::Bedrock::ProjectDataRetention, "dataRetention", required: true

    # The time the project was archived.
    member archived_at : ::Time, "archivedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", data_retention="
      @data_retention.inspect(io)
      io << ", archived_at="
      @archived_at.inspect(io)
      io << ">"
    end
  end

  class UpdateProvisionedModelThroughputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or name of the Provisioned Throughput
    # to update.
    member provisioned_model_id : ::String, "provisionedModelId", ignore_serialize: true, required: true, http: {location: :label, wire: "provisionedModelId"}

    # The new name for this Provisioned Throughput.
    member desired_provisioned_model_name : ::String, "desiredProvisionedModelName"

    # The Amazon Resource Name (ARN) of the new model to associate with this
    # Provisioned Throughput. You can't specify this field if this
    # Provisioned Throughput is associated with a base model.
    #
    # If this Provisioned Throughput is associated with a custom model, you
    # can specify one of the following options:
    #
    # - The base model from which the custom model was customized.
    # - Another custom model that was customized from the same base model as
    #   the custom model.
    member desired_model_id : ::String, "desiredModelId"

    define_shape_methods
  end

  class UpdateProvisionedModelThroughputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Array of up to 10 validators.
  class ValidationDataConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Information about the validators.
    member validators : ::Array(AWS::Bedrock::Validator), "validators", required: true

    define_shape_methods
  end

  # For a Distillation job, the status details for the validation sub-task
  # of the job.
  class ValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the validation sub-task of the job.
    member status : (AWS::Bedrock::JobStatusDetails | ::String), "status", converter: AWS::Bedrock::Converters::JobStatusDetails

    # The start time of the validation sub-task of the job.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter

    # The latest update to the validation sub-task of the job.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Input validation failed. Check your request parameters and retry the
  # request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a validator.
  class Validator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI where the validation data is stored.
    member s3_uri : ::String, "s3Uri", required: true

    define_shape_methods
  end

  # The metric for the validator.
  class ValidatorMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The validation loss associated with this validator.
    member validation_loss : ::Float32, "validationLoss", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Describes the validity terms.
  class ValidityTerm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the agreement duration.
    member agreement_duration : ::String, "agreementDuration"

    define_shape_methods
  end

  # Configuration for using Amazon Bedrock foundation models to rerank
  # Knowledge Base vector search results. This enables more sophisticated
  # relevance ranking using large language models.
  class VectorSearchBedrockRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for the Amazon Bedrock foundation model used for
    # reranking. This includes the model ARN and any additional request
    # fields required by the model.
    member model_configuration : AWS::Bedrock::VectorSearchBedrockRerankingModelConfiguration, "modelConfiguration", required: true

    # The maximum number of results to rerank. This limits how many of the
    # initial vector search results will be processed by the reranking
    # model. A smaller number improves performance but may exclude
    # potentially relevant results.
    member number_of_reranked_results : ::Int32, "numberOfRerankedResults"

    # Configuration for how document metadata should be used during the
    # reranking process. This determines which metadata fields are included
    # when reordering search results.
    member metadata_configuration : AWS::Bedrock::MetadataConfigurationForReranking, "metadataConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_configuration="
      @model_configuration.inspect(io)
      io << ", number_of_reranked_results="
      @number_of_reranked_results.inspect(io)
      io << ", metadata_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for the Amazon Bedrock foundation model used for reranking
  # vector search results. This specifies which model to use and any
  # additional parameters required by the model.
  class VectorSearchBedrockRerankingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the foundation model to use for
    # reranking. This model processes the query and search results to
    # determine a more relevant ordering.
    member model_arn : ::String, "modelArn", required: true

    # A list of additional fields to include in the model request during
    # reranking. These fields provide extra context or configuration options
    # specific to the selected foundation model.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods
  end

  # Configuration for reranking vector search results to improve relevance.
  # Reranking applies additional relevance models to reorder the initial
  # vector search results based on more sophisticated criteria.
  class VectorSearchRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of reranking to apply to vector search results. Currently,
    # the only supported value is BEDROCK, which uses Amazon Bedrock
    # foundation models for reranking.
    member type_ : (AWS::Bedrock::VectorSearchRerankingConfigurationType | ::String), "type", converter: AWS::Bedrock::Converters::VectorSearchRerankingConfigurationType, required: true

    # Configuration for using Amazon Bedrock foundation models to rerank
    # search results. This is required when the reranking type is set to
    # BEDROCK.
    member bedrock_reranking_configuration : AWS::Bedrock::VectorSearchBedrockRerankingConfiguration, "bedrockRerankingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", bedrock_reranking_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Bedrock::VectorSearchRerankingConfigurationType, VectorSearchRerankingConfigurationType,
    {BedrockRerankingModel, "BEDROCK_RERANKING_MODEL", ""},
  )

  # The configuration of a virtual private cloud (VPC). For more
  # information, see [Protect your data using Amazon Virtual Private Cloud
  # and Amazon Web Services
  # PrivateLink](https://docs.aws.amazon.com/bedrock/latest/userguide/usingVPC.html).
  class VpcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of IDs for each subnet in the VPC to use.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # An array of IDs for each security group in the VPC to use.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    define_shape_methods
  end
end
