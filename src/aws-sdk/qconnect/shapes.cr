require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::QConnect
  ::AWS::Core.define_aws_enum(::AWS::QConnect::AIAgentAssociationConfigurationType, AIAgentAssociationConfigurationType,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
  )

  # A typed union that specifies the configuration based on the type of AI
  # Agent.
  module AIAgentConfiguration
    module Readers
      define_variant_readers(
        {as_manual_search_ai_agent_configuration, Variants::ManualSearchAIAgentConfiguration, AWS::QConnect::ManualSearchAIAgentConfiguration},
        {as_answer_recommendation_ai_agent_configuration, Variants::AnswerRecommendationAIAgentConfiguration, AWS::QConnect::AnswerRecommendationAIAgentConfiguration},
        {as_self_service_ai_agent_configuration, Variants::SelfServiceAIAgentConfiguration, AWS::QConnect::SelfServiceAIAgentConfiguration},
        {as_email_response_ai_agent_configuration, Variants::EmailResponseAIAgentConfiguration, AWS::QConnect::EmailResponseAIAgentConfiguration},
        {as_email_overview_ai_agent_configuration, Variants::EmailOverviewAIAgentConfiguration, AWS::QConnect::EmailOverviewAIAgentConfiguration},
        {as_email_generative_answer_ai_agent_configuration, Variants::EmailGenerativeAnswerAIAgentConfiguration, AWS::QConnect::EmailGenerativeAnswerAIAgentConfiguration},
        {as_orchestration_ai_agent_configuration, Variants::OrchestrationAIAgentConfiguration, AWS::QConnect::OrchestrationAIAgentConfiguration},
        {as_note_taking_ai_agent_configuration, Variants::NoteTakingAIAgentConfiguration, AWS::QConnect::NoteTakingAIAgentConfiguration},
        {as_case_summarization_ai_agent_configuration, Variants::CaseSummarizationAIAgentConfiguration, AWS::QConnect::CaseSummarizationAIAgentConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for AI Agents of type `MANUAL_SEARCH`.
      class ManualSearchAIAgentConfiguration
        getter value : AWS::QConnect::ManualSearchAIAgentConfiguration

        def initialize(@value : AWS::QConnect::ManualSearchAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_manual_search_ai_agent_configuration, AWS::QConnect::ManualSearchAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ManualSearchAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for AI Agents of type `ANSWER_RECOMMENDATION`.
      class AnswerRecommendationAIAgentConfiguration
        getter value : AWS::QConnect::AnswerRecommendationAIAgentConfiguration

        def initialize(@value : AWS::QConnect::AnswerRecommendationAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_answer_recommendation_ai_agent_configuration, AWS::QConnect::AnswerRecommendationAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::AnswerRecommendationAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for AI Agents of type SELF_SERVICE.
      class SelfServiceAIAgentConfiguration
        getter value : AWS::QConnect::SelfServiceAIAgentConfiguration

        def initialize(@value : AWS::QConnect::SelfServiceAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_self_service_ai_agent_configuration, AWS::QConnect::SelfServiceAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SelfServiceAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for the EMAIL_RESPONSE AI agent that generates
      # professional email responses using knowledge base content.
      class EmailResponseAIAgentConfiguration
        getter value : AWS::QConnect::EmailResponseAIAgentConfiguration

        def initialize(@value : AWS::QConnect::EmailResponseAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_email_response_ai_agent_configuration, AWS::QConnect::EmailResponseAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::EmailResponseAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for the EMAIL_OVERVIEW AI agent that generates
      # structured overview of email conversations.
      class EmailOverviewAIAgentConfiguration
        getter value : AWS::QConnect::EmailOverviewAIAgentConfiguration

        def initialize(@value : AWS::QConnect::EmailOverviewAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_email_overview_ai_agent_configuration, AWS::QConnect::EmailOverviewAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::EmailOverviewAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for the EMAIL_GENERATIVE_ANSWER AI agent that provides
      # comprehensive knowledge-based answers for customer queries.
      class EmailGenerativeAnswerAIAgentConfiguration
        getter value : AWS::QConnect::EmailGenerativeAnswerAIAgentConfiguration

        def initialize(@value : AWS::QConnect::EmailGenerativeAnswerAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_email_generative_answer_ai_agent_configuration, AWS::QConnect::EmailGenerativeAnswerAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::EmailGenerativeAnswerAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for AI Agents of type `ORCHESTRATION`.
      class OrchestrationAIAgentConfiguration
        getter value : AWS::QConnect::OrchestrationAIAgentConfiguration

        def initialize(@value : AWS::QConnect::OrchestrationAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_orchestration_ai_agent_configuration, AWS::QConnect::OrchestrationAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::OrchestrationAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for AI Agents of type `NOTE_TAKING`.
      class NoteTakingAIAgentConfiguration
        getter value : AWS::QConnect::NoteTakingAIAgentConfiguration

        def initialize(@value : AWS::QConnect::NoteTakingAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_note_taking_ai_agent_configuration, AWS::QConnect::NoteTakingAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::NoteTakingAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for AI Agents of type `CASE_SUMMARIZATION`.
      class CaseSummarizationAIAgentConfiguration
        getter value : AWS::QConnect::CaseSummarizationAIAgentConfiguration

        def initialize(@value : AWS::QConnect::CaseSummarizationAIAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_case_summarization_ai_agent_configuration, AWS::QConnect::CaseSummarizationAIAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::CaseSummarizationAIAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ManualSearchAIAgentConfiguration | Variants::AnswerRecommendationAIAgentConfiguration | Variants::SelfServiceAIAgentConfiguration | Variants::EmailResponseAIAgentConfiguration | Variants::EmailOverviewAIAgentConfiguration | Variants::EmailGenerativeAnswerAIAgentConfiguration | Variants::OrchestrationAIAgentConfiguration | Variants::NoteTakingAIAgentConfiguration | Variants::CaseSummarizationAIAgentConfiguration | Unknown

    define_variant_factories(
      {manual_search_ai_agent_configuration, ManualSearchAIAgentConfiguration, AWS::QConnect::ManualSearchAIAgentConfiguration},
      {answer_recommendation_ai_agent_configuration, AnswerRecommendationAIAgentConfiguration, AWS::QConnect::AnswerRecommendationAIAgentConfiguration},
      {self_service_ai_agent_configuration, SelfServiceAIAgentConfiguration, AWS::QConnect::SelfServiceAIAgentConfiguration},
      {email_response_ai_agent_configuration, EmailResponseAIAgentConfiguration, AWS::QConnect::EmailResponseAIAgentConfiguration},
      {email_overview_ai_agent_configuration, EmailOverviewAIAgentConfiguration, AWS::QConnect::EmailOverviewAIAgentConfiguration},
      {email_generative_answer_ai_agent_configuration, EmailGenerativeAnswerAIAgentConfiguration, AWS::QConnect::EmailGenerativeAnswerAIAgentConfiguration},
      {orchestration_ai_agent_configuration, OrchestrationAIAgentConfiguration, AWS::QConnect::OrchestrationAIAgentConfiguration},
      {note_taking_ai_agent_configuration, NoteTakingAIAgentConfiguration, AWS::QConnect::NoteTakingAIAgentConfiguration},
      {case_summarization_ai_agent_configuration, CaseSummarizationAIAgentConfiguration, AWS::QConnect::CaseSummarizationAIAgentConfiguration},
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
                 when "manualSearchAIAgentConfiguration"          then Variants::ManualSearchAIAgentConfiguration.new(pull)
                 when "answerRecommendationAIAgentConfiguration"  then Variants::AnswerRecommendationAIAgentConfiguration.new(pull)
                 when "selfServiceAIAgentConfiguration"           then Variants::SelfServiceAIAgentConfiguration.new(pull)
                 when "emailResponseAIAgentConfiguration"         then Variants::EmailResponseAIAgentConfiguration.new(pull)
                 when "emailOverviewAIAgentConfiguration"         then Variants::EmailOverviewAIAgentConfiguration.new(pull)
                 when "emailGenerativeAnswerAIAgentConfiguration" then Variants::EmailGenerativeAnswerAIAgentConfiguration.new(pull)
                 when "orchestrationAIAgentConfiguration"         then Variants::OrchestrationAIAgentConfiguration.new(pull)
                 when "noteTakingAIAgentConfiguration"            then Variants::NoteTakingAIAgentConfiguration.new(pull)
                 when "caseSummarizationAIAgentConfiguration"     then Variants::CaseSummarizationAIAgentConfiguration.new(pull)
                 else                                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AIAgentConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AIAgentConfiguration",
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
              in Variants::ManualSearchAIAgentConfiguration          then "manualSearchAIAgentConfiguration"
              in Variants::AnswerRecommendationAIAgentConfiguration  then "answerRecommendationAIAgentConfiguration"
              in Variants::SelfServiceAIAgentConfiguration           then "selfServiceAIAgentConfiguration"
              in Variants::EmailResponseAIAgentConfiguration         then "emailResponseAIAgentConfiguration"
              in Variants::EmailOverviewAIAgentConfiguration         then "emailOverviewAIAgentConfiguration"
              in Variants::EmailGenerativeAnswerAIAgentConfiguration then "emailGenerativeAnswerAIAgentConfiguration"
              in Variants::OrchestrationAIAgentConfiguration         then "orchestrationAIAgentConfiguration"
              in Variants::NoteTakingAIAgentConfiguration            then "noteTakingAIAgentConfiguration"
              in Variants::CaseSummarizationAIAgentConfiguration     then "caseSummarizationAIAgentConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::AIAgentConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::AIAgentConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::AIAgentConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::AIAgentConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::AIAgentConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # A type that specifies the AI Agent ID configuration data when mapping an
  # AI Agents to be used for an AI Agent type on a session or assistant.
  class AIAgentConfigurationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the AI Agent to be configured.
    member ai_agent_id : ::String, "aiAgentId", required: true

    # Indicates whether the AI Agent configured for this AI Agent type is
    # enabled. When this value is omitted or set to true, the configured AI
    # Agent runs; when set to false, the AI Agent ID is retained but no AI
    # Agent runs for the AI Agent type. Setting this value to false is
    # currently supported only for the `ANSWER_RECOMMENDATION` AI Agent
    # type; other requests to set it to false are rejected with a validation
    # error.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # The data for the AI Agent.
  class AIAgentData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The identifier of the AI Agent.
    member ai_agent_id : ::String, "aiAgentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AI agent.
    member ai_agent_arn : ::String, "aiAgentArn", required: true

    # **Required.**
    # The name of the AI Agent.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the AI Agent.
    member type_ : (AWS::QConnect::AIAgentType | ::String), "type", converter: AWS::QConnect::Converters::AIAgentType, required: true

    # **Required.**
    # Configuration for the AI Agent.
    member configuration : AWS::QConnect::AIAgentConfiguration::Type, "configuration", converter: AWS::QConnect::AIAgentConfiguration, required: true

    # **Required.**
    # The visibility status of the AI Agent.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The time the AI Agent was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the AI Agent was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the AI Agent was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The description of the AI Agent.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies the origin of the AI Agent. `SYSTEM` for a default AI Agent
    # created by Q in Connect or `CUSTOMER` for an AI Agent created by
    # calling AI Agent creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin

    # The status of the AI Agent.
    member status : (AWS::QConnect::Status | ::String), "status", converter: AWS::QConnect::Converters::Status

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", assistant_arn="
      @assistant_arn.inspect(io)
      io << ", ai_agent_id="
      @ai_agent_id.inspect(io)
      io << ", ai_agent_arn="
      @ai_agent_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", modified_time="
      @modified_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", origin="
      @origin.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  # The summary of the AI Agent.
  class AIAgentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the AI Agent.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The identifier of the AI Agent.
    member ai_agent_id : ::String, "aiAgentId", required: true

    # **Required.**
    # The type of the AI Agent.
    member type_ : (AWS::QConnect::AIAgentType | ::String), "type", converter: AWS::QConnect::Converters::AIAgentType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AI agent.
    member ai_agent_arn : ::String, "aiAgentArn", required: true

    # **Required.**
    # The visibility status of the AI Agent.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The time the AI Agent was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the AI Agent was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the AI Agent was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The configuration for the AI Agent.
    member configuration : AWS::QConnect::AIAgentConfiguration::Type, "configuration", converter: AWS::QConnect::AIAgentConfiguration

    # The origin of the AI Agent. `SYSTEM` for a default AI Agent created by
    # Q in Connect or `CUSTOMER` for an AI Agent created by calling AI Agent
    # creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin

    # The description of the AI Agent.
    member description : ::String, "description"

    # The status of the AI Agent.
    member status : (AWS::QConnect::Status | ::String), "status", converter: AWS::QConnect::Converters::Status

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", assistant_arn="
      @assistant_arn.inspect(io)
      io << ", ai_agent_id="
      @ai_agent_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", ai_agent_arn="
      @ai_agent_arn.inspect(io)
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", modified_time="
      @modified_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", origin="
      @origin.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AIAgentType, AIAgentType,
    {ManualSearch, "MANUAL_SEARCH", ""},
    {AnswerRecommendation, "ANSWER_RECOMMENDATION", ""},
    {SelfService, "SELF_SERVICE", ""},
    {EmailResponse, "EMAIL_RESPONSE", ""},
    {EmailOverview, "EMAIL_OVERVIEW", ""},
    {EmailGenerativeAnswer, "EMAIL_GENERATIVE_ANSWER", ""},
    {Orchestration, "ORCHESTRATION", ""},
    {NoteTaking, "NOTE_TAKING", ""},
    {CaseSummarization, "CASE_SUMMARIZATION", ""},
  )

  # The summary of the AI Agent version.
  class AIAgentVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data for the summary of the AI Agent version.
    member ai_agent_summary : AWS::QConnect::AIAgentSummary, "aiAgentSummary"

    # The version number for this AI Agent version.
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_agent_summary="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  # The assessment information from the AI Guardrail.
  class AIGuardrailAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the AI Guardrail blocked the content.
    member blocked : ::Bool, "blocked", required: true

    define_shape_methods
  end

  # Contains details about how to handle harmful content.
  class AIGuardrailContentPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the type of the content filter and how strongly it should
    # apply to prompts and model responses.
    member filters_config : ::Array(AWS::QConnect::GuardrailContentFilterConfig), "filtersConfig", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The policy configuration details for the AI Guardrail's contextual
  # grounding policy.
  class AIGuardrailContextualGroundingPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter configuration details for the AI Guardrails contextual
    # grounding policy.
    member filters_config : ::Array(AWS::QConnect::GuardrailContextualGroundingFilterConfig), "filtersConfig", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The data for the AI Guardrail
  class AIGuardrailData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AI Guardrail.
    member ai_guardrail_arn : ::String, "aiGuardrailArn", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail.
    member ai_guardrail_id : ::String, "aiGuardrailId", required: true

    # **Required.**
    # The name of the AI Guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The visibility status of the AI Guardrail.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # **Required.**
    # The message to return when the AI Guardrail blocks a prompt.
    member blocked_input_messaging : ::String, "blockedInputMessaging", required: true

    # **Required.**
    # The message to return when the AI Guardrail blocks a model response.
    member blocked_outputs_messaging : ::String, "blockedOutputsMessaging", required: true

    # A description of the AI Guardrail.
    member description : ::String, "description"

    # Contains details about topics that the AI Guardrail should identify
    # and deny.
    member topic_policy_config : AWS::QConnect::AIGuardrailTopicPolicyConfig, "topicPolicyConfig"

    # Contains details about how to handle harmful content.
    member content_policy_config : AWS::QConnect::AIGuardrailContentPolicyConfig, "contentPolicyConfig"

    # Contains details about the word policy to configured for the AI
    # Guardrail.
    member word_policy_config : AWS::QConnect::AIGuardrailWordPolicyConfig, "wordPolicyConfig"

    # Contains details about PII entities and regular expressions to
    # configure for the AI Guardrail.
    member sensitive_information_policy_config : AWS::QConnect::AIGuardrailSensitiveInformationPolicyConfig, "sensitiveInformationPolicyConfig"

    # The policy configuration details for the AI Guardrail's contextual
    # grounding policy.
    member contextual_grounding_policy_config : AWS::QConnect::AIGuardrailContextualGroundingPolicyConfig, "contextualGroundingPolicyConfig"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The status of the AI Guardrail.
    member status : (AWS::QConnect::Status | ::String), "status", converter: AWS::QConnect::Converters::Status

    # The time the AI Guardrail was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the AI Guardrail was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the AI Guardrail was last
    # modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", assistant_arn="
      @assistant_arn.inspect(io)
      io << ", ai_guardrail_arn="
      @ai_guardrail_arn.inspect(io)
      io << ", ai_guardrail_id="
      @ai_guardrail_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", blocked_input_messaging="
      io << "[REDACTED]"
      io << ", blocked_outputs_messaging="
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
      io << "[REDACTED]"
      io << ", contextual_grounding_policy_config="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", modified_time="
      @modified_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ">"
    end
  end

  # Contains details about PII entities and regular expressions to configure
  # for the AI Guardrail.
  class AIGuardrailSensitiveInformationPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of PII entities to configure to the AI Guardrail.
    member pii_entities_config : ::Array(AWS::QConnect::GuardrailPiiEntityConfig), "piiEntitiesConfig"

    # A list of regular expressions to configure to the AI Guardrail.
    member regexes_config : ::Array(AWS::QConnect::GuardrailRegexConfig), "regexesConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pii_entities_config="
      io << "[REDACTED]"
      io << ", regexes_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The summary of the AI Guardrail.
  class AIGuardrailSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the AI Guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail.
    member ai_guardrail_id : ::String, "aiGuardrailId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AI Guardrail.
    member ai_guardrail_arn : ::String, "aiGuardrailArn", required: true

    # **Required.**
    # The visibility status of the AI Guardrail.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The time the AI Guardrail was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the AI Guardrail was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the AI Guardrail was last
    # modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # A description of the AI Guardrail.
    member description : ::String, "description"

    # The status of the AI Guardrail.
    member status : (AWS::QConnect::Status | ::String), "status", converter: AWS::QConnect::Converters::Status

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", assistant_arn="
      @assistant_arn.inspect(io)
      io << ", ai_guardrail_id="
      @ai_guardrail_id.inspect(io)
      io << ", ai_guardrail_arn="
      @ai_guardrail_arn.inspect(io)
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", modified_time="
      @modified_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains details about topics that the AI Guardrail should identify and
  # deny.
  class AIGuardrailTopicPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of policies related to topics that the AI Guardrail should
    # deny.
    member topics_config : ::Array(AWS::QConnect::GuardrailTopicConfig), "topicsConfig", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topics_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The summary of the AI Guardrail version.
  class AIGuardrailVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data for the summary of the AI Guardrail version.
    member ai_guardrail_summary : AWS::QConnect::AIGuardrailSummary, "aiGuardrailSummary"

    # The version number for this AI Guardrail version.
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_guardrail_summary="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  # Contains details about the word policy to configured for the AI
  # Guardrail.
  class AIGuardrailWordPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of words to configure for the AI Guardrail.
    member words_config : ::Array(AWS::QConnect::GuardrailWordConfig), "wordsConfig"

    # A list of managed words to configure for the AI Guardrail.
    member managed_word_lists_config : ::Array(AWS::QConnect::GuardrailManagedWordsConfig), "managedWordListsConfig"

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

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AIPromptAPIFormat, AIPromptAPIFormat,
    {AnthropicClaudeMessages, "ANTHROPIC_CLAUDE_MESSAGES", ""},
    {AnthropicClaudeTextCompletions, "ANTHROPIC_CLAUDE_TEXT_COMPLETIONS", ""},
    {Messages, "MESSAGES", ""},
    {TextCompletions, "TEXT_COMPLETIONS", ""},
  )

  # The data for the AI Prompt
  class AIPromptData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect AI prompt.
    member ai_prompt_id : ::String, "aiPromptId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AI Prompt.
    member ai_prompt_arn : ::String, "aiPromptArn", required: true

    # **Required.**
    # The name of the AI Prompt
    member name : ::String, "name", required: true

    # **Required.**
    # The type of this AI Prompt.
    member type_ : (AWS::QConnect::AIPromptType | ::String), "type", converter: AWS::QConnect::Converters::AIPromptType, required: true

    # **Required.**
    # The type of the prompt template for this AI Prompt.
    member template_type : (AWS::QConnect::AIPromptTemplateType | ::String), "templateType", converter: AWS::QConnect::Converters::AIPromptTemplateType, required: true

    # **Required.**
    # The identifier of the model used for this AI Prompt. The following
    # model Ids are supported:
    #
    # - `anthropic.claude-3-haiku--v1:0`
    # - `apac.amazon.nova-lite-v1:0`
    # - `apac.amazon.nova-micro-v1:0`
    # - `apac.amazon.nova-pro-v1:0`
    # - `apac.anthropic.claude-3-5-sonnet--v2:0`
    # - `apac.anthropic.claude-3-haiku-20240307-v1:0`
    # - `eu.amazon.nova-lite-v1:0`
    # - `eu.amazon.nova-micro-v1:0`
    # - `eu.amazon.nova-pro-v1:0`
    # - `eu.anthropic.claude-3-7-sonnet-20250219-v1:0`
    # - `eu.anthropic.claude-3-haiku-20240307-v1:0`
    # - `us.amazon.nova-lite-v1:0`
    # - `us.amazon.nova-micro-v1:0`
    # - `us.amazon.nova-pro-v1:0`
    # - `us.anthropic.claude-3-5-haiku-20241022-v1:0`
    # - `us.anthropic.claude-3-7-sonnet-20250219-v1:0`
    # - `us.anthropic.claude-3-haiku-20240307-v1:0`
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The API format used for this AI Prompt.
    member api_format : (AWS::QConnect::AIPromptAPIFormat | ::String), "apiFormat", converter: AWS::QConnect::Converters::AIPromptAPIFormat, required: true

    # **Required.**
    # The configuration of the prompt template for this AI Prompt.
    member template_configuration : AWS::QConnect::AIPromptTemplateConfiguration::Type, "templateConfiguration", converter: AWS::QConnect::AIPromptTemplateConfiguration, required: true

    # **Required.**
    # The visibility status of the AI Prompt.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The configuration for inference parameters when using the AI Prompt.
    member inference_configuration : AWS::QConnect::AIPromptInferenceConfiguration, "inferenceConfiguration"

    # The time the AI Prompt was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the AI Prompt was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the AI Prompt was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The description of the AI Prompt.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The origin of the AI Prompt. `SYSTEM` for a default AI Prompt created
    # by Q in Connect or `CUSTOMER` for an AI Prompt created by calling AI
    # Prompt creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin

    # The status of the AI Prompt.
    member status : (AWS::QConnect::Status | ::String), "status", converter: AWS::QConnect::Converters::Status

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", assistant_arn="
      @assistant_arn.inspect(io)
      io << ", ai_prompt_id="
      @ai_prompt_id.inspect(io)
      io << ", ai_prompt_arn="
      @ai_prompt_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", template_type="
      @template_type.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", api_format="
      @api_format.inspect(io)
      io << ", template_configuration="
      io << "[REDACTED]"
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", inference_configuration="
      io << "[REDACTED]"
      io << ", modified_time="
      @modified_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", origin="
      @origin.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  # The configuration for inference parameters when using AI Prompts.
  class AIPromptInferenceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The temperature setting for controlling randomness in the generated
    # response.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The top-P sampling parameter for nucleus sampling.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # The top-K sampling parameter for token selection.
    member top_k : ::Int32, "topK"

    # The maximum number of tokens to generate in the response.
    member max_tokens_to_sample : ::Int32, "maxTokensToSample"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " temperature="
      io << "[REDACTED]"
      io << ", top_p="
      io << "[REDACTED]"
      io << ", top_k="
      io << "[REDACTED]"
      io << ", max_tokens_to_sample="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The summary of the AI Prompt.
  class AIPromptSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the AI Prompt.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect AI prompt.
    member ai_prompt_id : ::String, "aiPromptId", required: true

    # **Required.**
    # The type of this AI Prompt.
    member type_ : (AWS::QConnect::AIPromptType | ::String), "type", converter: AWS::QConnect::Converters::AIPromptType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AI Prompt.
    member ai_prompt_arn : ::String, "aiPromptArn", required: true

    # **Required.**
    # The type of the prompt template for this AI Prompt.
    member template_type : (AWS::QConnect::AIPromptTemplateType | ::String), "templateType", converter: AWS::QConnect::Converters::AIPromptTemplateType, required: true

    # **Required.**
    # The identifier of the model used for this AI Prompt. Model Ids
    # supported are: `anthropic.claude-3-haiku-20240307-v1:0`.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The API format used for this AI Prompt.
    member api_format : (AWS::QConnect::AIPromptAPIFormat | ::String), "apiFormat", converter: AWS::QConnect::Converters::AIPromptAPIFormat, required: true

    # **Required.**
    # The visibility status of the AI Prompt.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The time the AI Prompt was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the AI Prompt was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the AI Prompt was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The origin of the AI Prompt. `SYSTEM` for a default AI Prompt created
    # by Q in Connect or `CUSTOMER` for an AI Prompt created by calling AI
    # Prompt creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin

    # The description of the AI Prompt.
    member description : ::String, "description"

    # The status of the AI Prompt.
    member status : (AWS::QConnect::Status | ::String), "status", converter: AWS::QConnect::Converters::Status

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A typed union that specifies the configuration for a prompt template based
  # on its type.
  module AIPromptTemplateConfiguration
    module Readers
      define_variant_readers(
        {as_text_full_ai_prompt_edit_template_configuration, Variants::TextFullAIPromptEditTemplateConfiguration, AWS::QConnect::TextFullAIPromptEditTemplateConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a prompt template that supports full textual
      # prompt configuration using a YAML prompt.
      class TextFullAIPromptEditTemplateConfiguration
        getter value : AWS::QConnect::TextFullAIPromptEditTemplateConfiguration

        def initialize(@value : AWS::QConnect::TextFullAIPromptEditTemplateConfiguration)
        end

        include Readers
        override_variant_reader(as_text_full_ai_prompt_edit_template_configuration, AWS::QConnect::TextFullAIPromptEditTemplateConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::TextFullAIPromptEditTemplateConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextFullAIPromptEditTemplateConfiguration | Unknown

    define_variant_factories(
      {text_full_ai_prompt_edit_template_configuration, TextFullAIPromptEditTemplateConfiguration, AWS::QConnect::TextFullAIPromptEditTemplateConfiguration},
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
                 when "textFullAIPromptEditTemplateConfiguration" then Variants::TextFullAIPromptEditTemplateConfiguration.new(pull)
                 else                                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AIPromptTemplateConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AIPromptTemplateConfiguration",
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
              in Variants::TextFullAIPromptEditTemplateConfiguration then "textFullAIPromptEditTemplateConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::AIPromptTemplateConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::AIPromptTemplateConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::AIPromptTemplateConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::AIPromptTemplateConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::AIPromptTemplateConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AIPromptTemplateType, AIPromptTemplateType,
    {Text, "TEXT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AIPromptType, AIPromptType,
    {AnswerGeneration, "ANSWER_GENERATION", ""},
    {IntentLabelingGeneration, "INTENT_LABELING_GENERATION", ""},
    {QueryReformulation, "QUERY_REFORMULATION", ""},
    {SelfServicePreProcessing, "SELF_SERVICE_PRE_PROCESSING", ""},
    {SelfServiceAnswerGeneration, "SELF_SERVICE_ANSWER_GENERATION", ""},
    {EmailResponse, "EMAIL_RESPONSE", ""},
    {EmailOverview, "EMAIL_OVERVIEW", ""},
    {EmailGenerativeAnswer, "EMAIL_GENERATIVE_ANSWER", ""},
    {EmailQueryReformulation, "EMAIL_QUERY_REFORMULATION", ""},
    {Orchestration, "ORCHESTRATION", ""},
    {NoteTaking, "NOTE_TAKING", ""},
    {CaseSummarization, "CASE_SUMMARIZATION", ""},
  )

  # The summary of the AI Prompt version.
  class AIPromptVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date for the summary of the AI Prompt version.
    member ai_prompt_summary : AWS::QConnect::AIPromptSummary, "aiPromptSummary"

    # The version number for this AI Prompt version.
    member version_number : ::Int64, "versionNumber"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class ActivateMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # **Required.**
    # The version number of the message template version to activate.
    member version_number : ::Int64, "versionNumber", required: true

    define_shape_methods
  end

  class ActivateMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the message template.
    member message_template_arn : ::String, "messageTemplateArn", required: true

    # **Required.**
    # The identifier of the message template.
    member message_template_id : ::String, "messageTemplateId", required: true

    # **Required.**
    # The version number of the message template version that is activated.
    member version_number : ::Int64, "versionNumber", required: true

    define_shape_methods
  end

  # Information about an agent.
  class AgentAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The agent’s first name as entered in their Amazon Connect user
    # account.
    member first_name : ::String, "firstName"

    # The agent’s last name as entered in their Amazon Connect user
    # account.
    member last_name : ::String, "lastName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A union that identifies a collaborator agent to engage. Specify either an
  # Amazon Connect AI Agent or a third-party agent.
  module AgentTarget
    module Readers
      define_variant_readers(
        {as_ai_agent_id, Variants::AiAgentId, ::String},
        {as_application_id, Variants::ApplicationId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier of an Amazon Connect AI Agent to use as the
      # collaborator agent.
      class AiAgentId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ai_agent_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The identifier of a third-party agent to use as the collaborator
      # agent.
      class ApplicationId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_application_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AiAgentId | Variants::ApplicationId | Unknown

    define_variant_factories(
      {ai_agent_id, AiAgentId, ::String},
      {application_id, ApplicationId, ::String},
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
                 when "aiAgentId"     then Variants::AiAgentId.new(pull)
                 when "applicationId" then Variants::ApplicationId.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgentTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgentTarget",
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
              in Variants::AiAgentId     then "aiAgentId"
              in Variants::ApplicationId then "applicationId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::AgentTarget::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::AgentTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::AgentTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::AgentTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::AgentTarget.to_json(__v, json) } }
        end
      end
    end
  end

  # Content association data for a [step-by-step
  # guide](https://docs.aws.amazon.com/connect/latest/adminguide/step-by-step-guided-experiences.html).
  class AmazonConnectGuideAssociationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of an Connect Customer flow.
    # Step-by-step guides are a type of flow.
    member flow_id : ::String, "flowId"

    define_shape_methods
  end

  # An annotation that provides additional context or metadata.
  class Annotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title of the annotation.
    member title : ::String, "title"

    # A hint indicating that the annotation contains potentially destructive
    # content.
    member destructive_hint : ::Bool, "destructiveHint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", destructive_hint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for the `ANSWER_RECOMMENDATION` AI Agent type.
  class AnswerRecommendationAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AI Prompt identifier for the Intent Labeling prompt used by the
    # `ANSWER_RECOMMENDATION` AI Agent.
    member intent_labeling_generation_ai_prompt_id : ::String, "intentLabelingGenerationAIPromptId"

    # The AI Prompt identifier for the Query Reformulation prompt used by
    # the `ANSWER_RECOMMENDATION` AI Agent.
    member query_reformulation_ai_prompt_id : ::String, "queryReformulationAIPromptId"

    # The AI Prompt identifier for the Answer Generation prompt used by the
    # `ANSWER_RECOMMENDATION` AI Agent.
    member answer_generation_ai_prompt_id : ::String, "answerGenerationAIPromptId"

    # The AI Guardrail identifier for the Answer Generation Guardrail used
    # by the `ANSWER_RECOMMENDATION` AI Agent.
    member answer_generation_ai_guardrail_id : ::String, "answerGenerationAIGuardrailId"

    # The association configurations for overriding behavior on this AI
    # Agent.
    member association_configurations : ::Array(AWS::QConnect::AssociationConfiguration), "associationConfigurations"

    # The locale to which specifies the language and region settings that
    # determine the response language for
    # [QueryAssistant](https://docs.aws.amazon.com/connect/latest/APIReference/API_amazon-q-connect_QueryAssistant.html).
    #
    # **Note:**
    #
    # For more information on supported locales, see [Language support for
    # Amazon Q in
    # Connect](https://docs.aws.amazon.com/connect/latest/adminguide/supported-languages.html#qic-notes-languages).
    member locale : ::String, "locale"

    # The suggested messages configuration for the Answer Recommendation AI
    # Agent.
    member suggested_messages : ::Array(::String), "suggestedMessages"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intent_labeling_generation_ai_prompt_id="
      @intent_labeling_generation_ai_prompt_id.inspect(io)
      io << ", query_reformulation_ai_prompt_id="
      @query_reformulation_ai_prompt_id.inspect(io)
      io << ", answer_generation_ai_prompt_id="
      @answer_generation_ai_prompt_id.inspect(io)
      io << ", answer_generation_ai_guardrail_id="
      @answer_generation_ai_guardrail_id.inspect(io)
      io << ", association_configurations="
      @association_configurations.inspect(io)
      io << ", locale="
      @locale.inspect(io)
      io << ", suggested_messages="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration information for Amazon AppIntegrations to automatically
  # ingest content.
  class AppIntegrationsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the AppIntegrations DataIntegration
    # to use for ingesting content.
    #
    # - For
    #   [Salesforce](https://developer.salesforce.com/docs/atlas.en-us.knowledge_dev.meta/knowledge_dev/sforce_api_objects_knowledge__kav.htm),
    #   your AppIntegrations DataIntegration must have an
    #   ObjectConfiguration if objectFields is not provided, including at
    #   least `Id`, `ArticleNumber`, `VersionNumber`, `Title`,
    #   `PublishStatus`, and `IsDeleted` as source fields.
    # - For
    #   [ServiceNow](https://developer.servicenow.com/dev.do#!/reference/api/rome/rest/knowledge-management-api),
    #   your AppIntegrations DataIntegration must have an
    #   ObjectConfiguration if objectFields is not provided, including at
    #   least `number`, `short_description`, `sys_mod_count`,
    #   `workflow_state`, and `active` as source fields.
    # - For
    #   [Zendesk](https://developer.zendesk.com/api-reference/help_center/help-center-api/articles/),
    #   your AppIntegrations DataIntegration must have an
    #   ObjectConfiguration if `objectFields` is not provided, including at
    #   least `id`, `title`, `updated_at`, and `draft` as source fields.
    # - For
    #   [SharePoint](https://learn.microsoft.com/en-us/sharepoint/dev/sp-add-ins/sharepoint-net-server-csom-jsom-and-rest-api-index),
    #   your AppIntegrations DataIntegration must have a FileConfiguration,
    #   including only file extensions that are among `docx`, `pdf`, `html`,
    #   `htm`, and `txt`.
    # - For [Amazon S3](http://aws.amazon.com/s3/), the ObjectConfiguration
    #   and FileConfiguration of your AppIntegrations DataIntegration must
    #   be null. The `SourceURI` of your DataIntegration must use the
    #   following format: `s3://your_s3_bucket_name`. The bucket policy of
    #   the corresponding S3 bucket must allow the Amazon Web Services
    #   principal `app-integrations.amazonaws.com` to perform
    #   `s3:ListBucket`, `s3:GetObject`, and `s3:GetBucketLocation` against
    #   the bucket.
    member app_integration_arn : ::String, "appIntegrationArn", required: true

    # The fields from the source that are made available to your agents in
    # Amazon Q in Connect. Optional if ObjectConfiguration is included in
    # the provided DataIntegration.
    #
    # - For
    #   [Salesforce](https://developer.salesforce.com/docs/atlas.en-us.knowledge_dev.meta/knowledge_dev/sforce_api_objects_knowledge__kav.htm),
    #   you must include at least `Id`, `ArticleNumber`, `VersionNumber`,
    #   `Title`, `PublishStatus`, and `IsDeleted`.
    # - For
    #   [ServiceNow](https://developer.servicenow.com/dev.do#!/reference/api/rome/rest/knowledge-management-api),
    #   you must include at least `number`, `short_description`,
    #   `sys_mod_count`, `workflow_state`, and `active`.
    # - For
    #   [Zendesk](https://developer.zendesk.com/api-reference/help_center/help-center-api/articles/),
    #   you must include at least `id`, `title`, `updated_at`, and `draft`.
    #
    # Make sure to include additional fields. These fields are indexed and
    # used to source recommendations.
    member object_fields : ::Array(::String), "objectFields"

    define_shape_methods
  end

  # Information about the assistant association.
  class AssistantAssociationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the assistant association.
    member assistant_association_id : ::String, "assistantAssociationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the assistant association.
    member assistant_association_arn : ::String, "assistantAssociationArn", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The type of association.
    member association_type : (AWS::QConnect::AssociationType | ::String), "associationType", converter: AWS::QConnect::Converters::AssociationType, required: true

    # **Required.**
    # A union type that currently has a single argument, the knowledge base
    # ID.
    member association_data : AWS::QConnect::AssistantAssociationOutputData::Type, "associationData", converter: AWS::QConnect::AssistantAssociationOutputData, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the assistant association was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the assistant association was
    # last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    define_shape_methods
  end

  # The data that is input into Amazon Q in Connect as a result of the
  # assistant association.
  module AssistantAssociationInputData
    module Readers
      define_variant_readers(
        {as_knowledge_base_id, Variants::KnowledgeBaseId, ::String},
        {as_external_bedrock_knowledge_base_config, Variants::ExternalBedrockKnowledgeBaseConfig, AWS::QConnect::ExternalBedrockKnowledgeBaseConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier of the knowledge base. This should not be a
      # QUICK_RESPONSES type knowledge base.
      class KnowledgeBaseId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_knowledge_base_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for an external Bedrock knowledge base association.
      class ExternalBedrockKnowledgeBaseConfig
        getter value : AWS::QConnect::ExternalBedrockKnowledgeBaseConfig

        def initialize(@value : AWS::QConnect::ExternalBedrockKnowledgeBaseConfig)
        end

        include Readers
        override_variant_reader(as_external_bedrock_knowledge_base_config, AWS::QConnect::ExternalBedrockKnowledgeBaseConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ExternalBedrockKnowledgeBaseConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KnowledgeBaseId | Variants::ExternalBedrockKnowledgeBaseConfig | Unknown

    define_variant_factories(
      {knowledge_base_id, KnowledgeBaseId, ::String},
      {external_bedrock_knowledge_base_config, ExternalBedrockKnowledgeBaseConfig, AWS::QConnect::ExternalBedrockKnowledgeBaseConfig},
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
                 when "knowledgeBaseId"                    then Variants::KnowledgeBaseId.new(pull)
                 when "externalBedrockKnowledgeBaseConfig" then Variants::ExternalBedrockKnowledgeBaseConfig.new(pull)
                 else                                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssistantAssociationInputData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssistantAssociationInputData",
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
              in Variants::KnowledgeBaseId                    then "knowledgeBaseId"
              in Variants::ExternalBedrockKnowledgeBaseConfig then "externalBedrockKnowledgeBaseConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::AssistantAssociationInputData::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::AssistantAssociationInputData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::AssistantAssociationInputData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::AssistantAssociationInputData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::AssistantAssociationInputData.to_json(__v, json) } }
        end
      end
    end
  end

  # The data that is output as a result of the assistant association.
  module AssistantAssociationOutputData
    module Readers
      define_variant_readers(
        {as_knowledge_base_association, Variants::KnowledgeBaseAssociation, AWS::QConnect::KnowledgeBaseAssociationData},
        {as_external_bedrock_knowledge_base_config, Variants::ExternalBedrockKnowledgeBaseConfig, AWS::QConnect::ExternalBedrockKnowledgeBaseConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The knowledge base where output data is sent.
      class KnowledgeBaseAssociation
        getter value : AWS::QConnect::KnowledgeBaseAssociationData

        def initialize(@value : AWS::QConnect::KnowledgeBaseAssociationData)
        end

        include Readers
        override_variant_reader(as_knowledge_base_association, AWS::QConnect::KnowledgeBaseAssociationData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::KnowledgeBaseAssociationData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for an external Bedrock knowledge base association
      # in the output data.
      class ExternalBedrockKnowledgeBaseConfig
        getter value : AWS::QConnect::ExternalBedrockKnowledgeBaseConfig

        def initialize(@value : AWS::QConnect::ExternalBedrockKnowledgeBaseConfig)
        end

        include Readers
        override_variant_reader(as_external_bedrock_knowledge_base_config, AWS::QConnect::ExternalBedrockKnowledgeBaseConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ExternalBedrockKnowledgeBaseConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KnowledgeBaseAssociation | Variants::ExternalBedrockKnowledgeBaseConfig | Unknown

    define_variant_factories(
      {knowledge_base_association, KnowledgeBaseAssociation, AWS::QConnect::KnowledgeBaseAssociationData},
      {external_bedrock_knowledge_base_config, ExternalBedrockKnowledgeBaseConfig, AWS::QConnect::ExternalBedrockKnowledgeBaseConfig},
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
                 when "knowledgeBaseAssociation"           then Variants::KnowledgeBaseAssociation.new(pull)
                 when "externalBedrockKnowledgeBaseConfig" then Variants::ExternalBedrockKnowledgeBaseConfig.new(pull)
                 else                                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssistantAssociationOutputData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssistantAssociationOutputData",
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
              in Variants::KnowledgeBaseAssociation           then "knowledgeBaseAssociation"
              in Variants::ExternalBedrockKnowledgeBaseConfig then "externalBedrockKnowledgeBaseConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::AssistantAssociationOutputData::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::AssistantAssociationOutputData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::AssistantAssociationOutputData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::AssistantAssociationOutputData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::AssistantAssociationOutputData.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information about the assistant association.
  class AssistantAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the assistant association.
    member assistant_association_id : ::String, "assistantAssociationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the assistant association.
    member assistant_association_arn : ::String, "assistantAssociationArn", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The type of association.
    member association_type : (AWS::QConnect::AssociationType | ::String), "associationType", converter: AWS::QConnect::Converters::AssociationType, required: true

    # **Required.**
    # The association data.
    member association_data : AWS::QConnect::AssistantAssociationOutputData::Type, "associationData", converter: AWS::QConnect::AssistantAssociationOutputData, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the assistant association was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the assistant association was
    # last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    define_shape_methods
  end

  # The capability configuration for an Amazon Q in Connect assistant.
  class AssistantCapabilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of Amazon Q in Connect assistant capability.
    member type_ : (AWS::QConnect::AssistantCapabilityType | ::String), "type", converter: AWS::QConnect::Converters::AssistantCapabilityType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AssistantCapabilityType, AssistantCapabilityType,
    {V1, "V1", ""},
    {V2, "V2", ""},
  )

  # The assistant data.
  class AssistantData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The name.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of assistant.
    member type_ : (AWS::QConnect::AssistantType | ::String), "type", converter: AWS::QConnect::Converters::AssistantType, required: true

    # **Required.**
    # The status of the assistant.
    member status : (AWS::QConnect::AssistantStatus | ::String), "status", converter: AWS::QConnect::Converters::AssistantStatus, required: true

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:Decrypt`, and `kms:GenerateDataKey*`
    # permissions to the IAM identity using the key to invoke Amazon Q in
    # Connect. To use Amazon Q in Connect with chat, the key policy must
    # also allow `kms:Decrypt`, `kms:GenerateDataKey*`, and
    # `kms:DescribeKey` permissions to the `connect.amazonaws.com` service
    # principal.
    #
    # For more information about setting up a customer managed key for
    # Amazon Q in Connect, see [Enable Amazon Q in Connect for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-q.html).
    member server_side_encryption_configuration : AWS::QConnect::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The configuration information for the Amazon Q in Connect assistant
    # integration.
    member integration_configuration : AWS::QConnect::AssistantIntegrationConfiguration, "integrationConfiguration"

    # The configuration information for the Amazon Q in Connect assistant
    # capability.
    member capability_configuration : AWS::QConnect::AssistantCapabilityConfiguration, "capabilityConfiguration"

    # The configuration of the AI Agents (mapped by AI Agent Type to AI
    # Agent version) that is set on the Amazon Q in Connect Assistant.
    member ai_agent_configuration : ::Hash((AWS::QConnect::AIAgentType | ::String), AWS::QConnect::AIAgentConfigurationData), "aiAgentConfiguration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QConnect::AIAgentType, AWS::JSON::IdentityConverter(AWS::QConnect::AIAgentConfigurationData))

    # The list of orchestrator configurations for the assistant.
    member orchestrator_configuration_list : ::Array(AWS::QConnect::OrchestratorConfigurationEntry), "orchestratorConfigurationList"

    # The timestamp when the assistant was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the assistant was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # Whether Amazon Connect Global Resiliency replicates the Connect
    # instance this assistant is associated with, and so whether resources
    # created under this assistant must satisfy the replication group's
    # model parity constraint. Answered from the ACGR side per request
    # rather than stored, so it reflects the customer's replication state
    # now.
    #
    # Absent means "not applicable or not known" - never read an absent
    # field as DISABLED. It is absent on the operations that return an
    # assistant which is not yet associated with a Connect instance, because
    # replication cannot be established until it is.
    member assistant_global_resiliency_status : (AWS::QConnect::AssistantGlobalResiliencyStatus | ::String), "assistantGlobalResiliencyStatus", converter: AWS::QConnect::Converters::AssistantGlobalResiliencyStatus

    define_shape_methods
  end

  # Whether an assistant's Connect instance is replicated by Amazon Connect
  # Global Resiliency.
  #
  # Distinct from `GlobalResiliencyStatus` on `ModelSummary`, which answers
  # a different question - is this *model* published across the replication
  # group. This one answers whether *this assistant* is subject to that
  # constraint at all.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::AssistantGlobalResiliencyStatus, AssistantGlobalResiliencyStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The configuration information for the Amazon Q in Connect assistant
  # integration.
  class AssistantIntegrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the integrated Amazon SNS topic used
    # for streaming chat messages.
    member topic_integration_arn : ::String, "topicIntegrationArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AssistantStatus, AssistantStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about the assistant.
  class AssistantSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The name of the assistant.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the assistant.
    member type_ : (AWS::QConnect::AssistantType | ::String), "type", converter: AWS::QConnect::Converters::AssistantType, required: true

    # **Required.**
    # The status of the assistant.
    member status : (AWS::QConnect::AssistantStatus | ::String), "status", converter: AWS::QConnect::Converters::AssistantStatus, required: true

    # The description of the assistant.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:Decrypt`, and `kms:GenerateDataKey*`
    # permissions to the IAM identity using the key to invoke Amazon Q in
    # Connect. To use Amazon Q in Connect with chat, the key policy must
    # also allow `kms:Decrypt`, `kms:GenerateDataKey*`, and
    # `kms:DescribeKey` permissions to the `connect.amazonaws.com` service
    # principal.
    #
    # For more information about setting up a customer managed key for
    # Amazon Q in Connect, see [Enable Amazon Q in Connect for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-q.html).
    member server_side_encryption_configuration : AWS::QConnect::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The configuration information for the Amazon Q in Connect assistant
    # integration.
    member integration_configuration : AWS::QConnect::AssistantIntegrationConfiguration, "integrationConfiguration"

    # The configuration information for the Amazon Q in Connect assistant
    # capability.
    member capability_configuration : AWS::QConnect::AssistantCapabilityConfiguration, "capabilityConfiguration"

    # The configuration of the AI Agents (mapped by AI Agent Type to AI
    # Agent version) that is set on the Amazon Q in Connect Assistant.
    member ai_agent_configuration : ::Hash((AWS::QConnect::AIAgentType | ::String), AWS::QConnect::AIAgentConfigurationData), "aiAgentConfiguration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QConnect::AIAgentType, AWS::JSON::IdentityConverter(AWS::QConnect::AIAgentConfigurationData))

    # The list of orchestrator configurations for the assistant.
    member orchestrator_configuration_list : ::Array(AWS::QConnect::OrchestratorConfigurationEntry), "orchestratorConfigurationList"

    # The timestamp when the assistant was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the assistant was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AssistantType, AssistantType,
    {Agent, "AGENT", ""},
  )

  # The configuration for an Amazon Q in Connect Assistant Association.
  class AssociationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the association for this Association Configuration.
    member association_id : ::String, "associationId"

    # The type of the association for this Association Configuration.
    member association_type : (AWS::QConnect::AIAgentAssociationConfigurationType | ::String), "associationType", converter: AWS::QConnect::Converters::AIAgentAssociationConfigurationType

    # The data of the configuration for an Amazon Q in Connect Assistant
    # Association.
    member association_configuration_data : AWS::QConnect::AssociationConfigurationData::Type, "associationConfigurationData", converter: AWS::QConnect::AssociationConfigurationData

    define_shape_methods
  end

  # A typed union of the data of the configuration for an Amazon Q in Connect
  # Assistant Association.
  module AssociationConfigurationData
    module Readers
      define_variant_readers(
        {as_knowledge_base_association_configuration_data, Variants::KnowledgeBaseAssociationConfigurationData, AWS::QConnect::KnowledgeBaseAssociationConfigurationData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The data of the configuration for a `KNOWLEDGE_BASE` type Amazon Q in
      # Connect Assistant Association.
      class KnowledgeBaseAssociationConfigurationData
        getter value : AWS::QConnect::KnowledgeBaseAssociationConfigurationData

        def initialize(@value : AWS::QConnect::KnowledgeBaseAssociationConfigurationData)
        end

        include Readers
        override_variant_reader(as_knowledge_base_association_configuration_data, AWS::QConnect::KnowledgeBaseAssociationConfigurationData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::KnowledgeBaseAssociationConfigurationData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KnowledgeBaseAssociationConfigurationData | Unknown

    define_variant_factories(
      {knowledge_base_association_configuration_data, KnowledgeBaseAssociationConfigurationData, AWS::QConnect::KnowledgeBaseAssociationConfigurationData},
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
                 when "knowledgeBaseAssociationConfigurationData" then Variants::KnowledgeBaseAssociationConfigurationData.new(pull)
                 else                                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssociationConfigurationData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssociationConfigurationData",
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
              in Variants::KnowledgeBaseAssociationConfigurationData then "knowledgeBaseAssociationConfigurationData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::AssociationConfigurationData::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::AssociationConfigurationData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::AssociationConfigurationData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::AssociationConfigurationData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::AssociationConfigurationData.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::AssociationType, AssociationType,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {ExternalBedrockKnowledgeBase, "EXTERNAL_BEDROCK_KNOWLEDGE_BASE", ""},
  )

  # Settings for a foundation model used to parse documents for a data
  # source.
  class BedrockFoundationModelConfigurationForParsing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the foundation model.
    member model_arn : ::String, "modelArn", required: true

    # Instructions for interpreting the contents of a document.
    member parsing_prompt : AWS::QConnect::ParsingPrompt, "parsingPrompt"

    define_shape_methods
  end

  # The configuration for AI Agents of type `CASE_SUMMARIZATION`.
  class CaseSummarizationAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AI Prompt identifier used by the Case Summarization AI Agent.
    member case_summarization_ai_prompt_id : ::String, "caseSummarizationAIPromptId"

    # The AI Guardrail identifier used by the Case Summarization AI Agent.
    member case_summarization_ai_guardrail_id : ::String, "caseSummarizationAIGuardrailId"

    # The locale setting for the Case Summarization AI Agent.
    member locale : ::String, "locale"

    define_shape_methods
  end

  # Details about case summarization chunk data.
  class CaseSummarizationChunkDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A chunk of the case summarization completion.
    member completion : ::String, "completion"

    # Token for retrieving the next chunk of streaming summarization data,
    # if available.
    member next_chunk_token : ::String, "nextChunkToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", next_chunk_token="
      @next_chunk_token.inspect(io)
      io << ">"
    end
  end

  # Input data for case summarization.
  class CaseSummarizationInputData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the case for summarization.
    member case_arn : ::String, "caseArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ChannelSubtype, ChannelSubtype,
    {Email, "EMAIL", ""},
    {Sms, "SMS", ""},
    {Whatsapp, "WHATSAPP", ""},
    {Push, "PUSH", ""},
  )

  # Details about how to chunk the documents in the data source. A chunk
  # refers to an excerpt from a data source that is returned when the
  # knowledge base that it belongs to is queried.
  class ChunkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Knowledge base can split your source data into chunks. A chunk refers
    # to an excerpt from a data source that is returned when the knowledge
    # base that it belongs to is queried. You have the following options for
    # chunking your data. If you opt for `NONE`, then you may want to
    # pre-process your files by splitting them up such that each file
    # corresponds to a chunk.
    member chunking_strategy : (AWS::QConnect::ChunkingStrategy | ::String), "chunkingStrategy", converter: AWS::QConnect::Converters::ChunkingStrategy, required: true

    # Configurations for when you choose fixed-size chunking. If you set the
    # `chunkingStrategy` as `NONE`, exclude this field.
    member fixed_size_chunking_configuration : AWS::QConnect::FixedSizeChunkingConfiguration, "fixedSizeChunkingConfiguration"

    # Settings for hierarchical document chunking for a data source.
    # Hierarchical chunking splits documents into layers of chunks where the
    # first layer contains large chunks, and the second layer contains
    # smaller chunks derived from the first layer.
    member hierarchical_chunking_configuration : AWS::QConnect::HierarchicalChunkingConfiguration, "hierarchicalChunkingConfiguration"

    # Settings for semantic document chunking for a data source. Semantic
    # chunking splits a document into smaller documents based on groups of
    # similar content derived from the text with natural language
    # processing.
    member semantic_chunking_configuration : AWS::QConnect::SemanticChunkingConfiguration, "semanticChunkingConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ChunkingStrategy, ChunkingStrategy,
    {FixedSize, "FIXED_SIZE", ""},
    {None, "NONE", ""},
    {Hierarchical, "HIERARCHICAL", ""},
    {Semantic, "SEMANTIC", ""},
  )

  # A citation that references source content.
  class Citation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member citation_span : AWS::QConnect::CitationSpan, "citationSpan", required: true

    # **Required.**
    # A type to define the KB origin of a cited content
    member reference_type : (AWS::QConnect::ReferenceType | ::String), "referenceType", converter: AWS::QConnect::Converters::ReferenceType, required: true

    # The identifier of the content being cited.
    member content_id : ::String, "contentId"

    # The title of the cited content.
    member title : ::String, "title"

    # The identifier of the knowledge base containing the cited content.
    member knowledge_base_id : ::String, "knowledgeBaseId"

    # The source URL for the citation.
    member source_url : ::String, "sourceURL"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " citation_span="
      @citation_span.inspect(io)
      io << ", reference_type="
      @reference_type.inspect(io)
      io << ", content_id="
      @content_id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", source_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about where the text with a citation begins and
  # ends in the generated output.
  class CitationSpan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Where the text with a citation starts in the generated output.
    member begin_offset_inclusive : ::Int32, "beginOffsetInclusive", default: 0

    # Where the text with a citation ends in the generated output.
    member end_offset_exclusive : ::Int32, "endOffsetExclusive", default: 0

    define_shape_methods
  end

  # The configuration information of the external data source.
  module Configuration
    module Readers
      define_variant_readers(
        {as_connect_configuration, Variants::ConnectConfiguration, AWS::QConnect::ConnectConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration information of the Connect Customer data source.
      class ConnectConfiguration
        getter value : AWS::QConnect::ConnectConfiguration

        def initialize(@value : AWS::QConnect::ConnectConfiguration)
        end

        include Readers
        override_variant_reader(as_connect_configuration, AWS::QConnect::ConnectConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ConnectConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ConnectConfiguration | Unknown

    define_variant_factories(
      {connect_configuration, ConnectConfiguration, AWS::QConnect::ConnectConfiguration},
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
                 when "connectConfiguration" then Variants::ConnectConfiguration.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Configuration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Configuration",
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
              in Variants::ConnectConfiguration then "connectConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::Configuration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::Configuration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::Configuration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::Configuration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::Configuration.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource. For example, if you're using a `Create` API (such
  # as `CreateAssistant`) that accepts name, a conflicting resource (usually
  # with the same name) is being created or mutated.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The configuration information of the Connect Customer data source.
  class ConnectConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the Connect Customer instance. You can find the
    # instanceId in the ARN of the instance.
    member instance_id : ::String, "instanceId"

    define_shape_methods
  end

  # The contents of a content association.
  module ContentAssociationContents
    module Readers
      define_variant_readers(
        {as_amazon_connect_guide_association, Variants::AmazonConnectGuideAssociation, AWS::QConnect::AmazonConnectGuideAssociationData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The data of the step-by-step guide association.
      class AmazonConnectGuideAssociation
        getter value : AWS::QConnect::AmazonConnectGuideAssociationData

        def initialize(@value : AWS::QConnect::AmazonConnectGuideAssociationData)
        end

        include Readers
        override_variant_reader(as_amazon_connect_guide_association, AWS::QConnect::AmazonConnectGuideAssociationData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::AmazonConnectGuideAssociationData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AmazonConnectGuideAssociation | Unknown

    define_variant_factories(
      {amazon_connect_guide_association, AmazonConnectGuideAssociation, AWS::QConnect::AmazonConnectGuideAssociationData},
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
                 when "amazonConnectGuideAssociation" then Variants::AmazonConnectGuideAssociation.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentAssociationContents",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentAssociationContents",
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
              in Variants::AmazonConnectGuideAssociation then "amazonConnectGuideAssociation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::ContentAssociationContents::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::ContentAssociationContents.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::ContentAssociationContents.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::ContentAssociationContents.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::ContentAssociationContents.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about the content association.
  class ContentAssociationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn", required: true

    # **Required.**
    # The identifier of the content association. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member content_association_id : ::String, "contentAssociationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the content association.
    member content_association_arn : ::String, "contentAssociationArn", required: true

    # **Required.**
    # The type of association.
    member association_type : (AWS::QConnect::ContentAssociationType | ::String), "associationType", converter: AWS::QConnect::Converters::ContentAssociationType, required: true

    # **Required.**
    # The content association.
    member association_data : AWS::QConnect::ContentAssociationContents::Type, "associationData", converter: AWS::QConnect::ContentAssociationContents, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary information about a content association.
  class ContentAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn", required: true

    # **Required.**
    # The identifier of the content association. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member content_association_id : ::String, "contentAssociationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the content association.
    member content_association_arn : ::String, "contentAssociationArn", required: true

    # **Required.**
    # The type of association.
    member association_type : (AWS::QConnect::ContentAssociationType | ::String), "associationType", converter: AWS::QConnect::Converters::ContentAssociationType, required: true

    # **Required.**
    # The content association.
    member association_data : AWS::QConnect::ContentAssociationContents::Type, "associationData", converter: AWS::QConnect::ContentAssociationContents, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ContentAssociationType, ContentAssociationType,
    {AmazonConnectGuide, "AMAZON_CONNECT_GUIDE", ""},
  )

  # Information about the content.
  class ContentData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn", required: true

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the content.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the content revision.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The title of the content.
    member title : ::String, "title", required: true

    # **Required.**
    # The media type of the content.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The status of the content.
    member status : (AWS::QConnect::ContentStatus | ::String), "status", converter: AWS::QConnect::Converters::ContentStatus, required: true

    # **Required.**
    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Amazon Q in Connect, you can store an external
    # version identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # **Required.**
    # The URL of the content.
    member url : ::String, "url", required: true

    # **Required.**
    # The expiration time of the URL as an epoch timestamp.
    member url_expiry : ::Time, "urlExpiry", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The URI of the content.
    member link_out_uri : ::String, "linkOutUri"

    # The timestamp when the content was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the content was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The Base64-encoded SHA-256 hash of the content file. Amazon Connect
    # Global Resiliency returns this field only for replicated content.
    member file_hash : ::String, "fileHash"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_arn="
      @content_arn.inspect(io)
      io << ", content_id="
      @content_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", url_expiry="
      @url_expiry.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", link_out_uri="
      @link_out_uri.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", file_hash="
      @file_hash.inspect(io)
      io << ">"
    end
  end

  # Details about the content data.
  class ContentDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the content text data.
    member text_data : AWS::QConnect::TextData, "textData", required: true

    # **Required.**
    # Details about the content ranking data.
    member ranking_data : AWS::QConnect::RankingData, "rankingData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_data="
      io << "[REDACTED]"
      io << ", ranking_data="
      @ranking_data.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ContentDisposition, ContentDisposition,
    {Attachment, "ATTACHMENT", ""},
  )

  # Information about the feedback.
  module ContentFeedbackData
    module Readers
      define_variant_readers(
        {as_generative_content_feedback_data, Variants::GenerativeContentFeedbackData, AWS::QConnect::GenerativeContentFeedbackData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about the feedback for a generative target type.
      class GenerativeContentFeedbackData
        getter value : AWS::QConnect::GenerativeContentFeedbackData

        def initialize(@value : AWS::QConnect::GenerativeContentFeedbackData)
        end

        include Readers
        override_variant_reader(as_generative_content_feedback_data, AWS::QConnect::GenerativeContentFeedbackData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::GenerativeContentFeedbackData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GenerativeContentFeedbackData | Unknown

    define_variant_factories(
      {generative_content_feedback_data, GenerativeContentFeedbackData, AWS::QConnect::GenerativeContentFeedbackData},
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
                 when "generativeContentFeedbackData" then Variants::GenerativeContentFeedbackData.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentFeedbackData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentFeedbackData",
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
              in Variants::GenerativeContentFeedbackData then "generativeContentFeedbackData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::ContentFeedbackData::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::ContentFeedbackData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::ContentFeedbackData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::ContentFeedbackData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::ContentFeedbackData.to_json(__v, json) } }
        end
      end
    end
  end

  # Reference information about the content.
  class ContentReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn"

    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId"

    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn"

    # The identifier of the content.
    member content_id : ::String, "contentId"

    # The web URL of the source content.
    member source_url : ::String, "sourceURL"

    # The type of reference content.
    member reference_type : (AWS::QConnect::ReferenceType | ::String), "referenceType", converter: AWS::QConnect::Converters::ReferenceType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ContentStatus, ContentStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Summary information about the content.
  class ContentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the content.
    member content_arn : ::String, "contentArn", required: true

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the content.
    member name : ::String, "name", required: true

    # **Required.**
    # The identifier of the revision of the content.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The title of the content.
    member title : ::String, "title", required: true

    # **Required.**
    # The media type of the content.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The status of the content.
    member status : (AWS::QConnect::ContentStatus | ::String), "status", converter: AWS::QConnect::Converters::ContentStatus, required: true

    # **Required.**
    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Amazon Q in Connect, you can store an external
    # version identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata", required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the content was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the content was last modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The Base64-encoded SHA-256 hash of the content file. Amazon Connect
    # Global Resiliency returns this field only for replicated content.
    member file_hash : ::String, "fileHash"

    define_shape_methods
  end

  # Agent-level context configuration: the set of context sources plus
  # list-level settings such as the merged context size cap.
  class ContextConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The context sources for the AI Agent. You can configure between 1 and
    # 20 context sources.
    member entries : ::Array(AWS::QConnect::ContextConfigurationEntry), "entries", required: true

    # Maximum size in characters of the merged context. Absent means the
    # service merged-context default of 150000 characters applies
    member max_merged_context_characters : ::Int32, "maxMergedContextCharacters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", max_merged_context_characters="
      @max_merged_context_characters.inspect(io)
      io << ">"
    end
  end

  # A single self-contained context source: its destination, fulfillment
  # timing, and fulfillment.
  class ContextConfigurationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination that this hydrated context is written to.
    member destination_configuration : AWS::QConnect::DestinationConfiguration, "destinationConfiguration", required: true

    # **Required.**
    # The timing and the fulfillment method for this context source.
    member data_configuration : AWS::QConnect::DataConfiguration, "dataConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_configuration="
      io << "[REDACTED]"
      io << ", data_configuration="
      @data_configuration.inspect(io)
      io << ">"
    end
  end

  # The destination configuration for context that is written to session
  # data.
  class ContextDataDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SessionData system-variable name this context is written under.
    member key : ::String, "key", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # How the context is fetched.
  module ContextFulfillmentConfiguration
    module Readers
      define_variant_readers(
        {as_data_request_fulfillment_configuration, Variants::DataRequestFulfillmentConfiguration, AWS::QConnect::DataRequestFulfillmentConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # 1P fulfillment via the system-provided context-fetch API.
      class DataRequestFulfillmentConfiguration
        getter value : AWS::QConnect::DataRequestFulfillmentConfiguration

        def initialize(@value : AWS::QConnect::DataRequestFulfillmentConfiguration)
        end

        include Readers
        override_variant_reader(as_data_request_fulfillment_configuration, AWS::QConnect::DataRequestFulfillmentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::DataRequestFulfillmentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DataRequestFulfillmentConfiguration | Unknown

    define_variant_factories(
      {data_request_fulfillment_configuration, DataRequestFulfillmentConfiguration, AWS::QConnect::DataRequestFulfillmentConfiguration},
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
                 when "dataRequestFulfillmentConfiguration" then Variants::DataRequestFulfillmentConfiguration.new(pull)
                 else                                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContextFulfillmentConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContextFulfillmentConfiguration",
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
              in Variants::DataRequestFulfillmentConfiguration then "dataRequestFulfillmentConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::ContextFulfillmentConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::ContextFulfillmentConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::ContextFulfillmentConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::ContextFulfillmentConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::ContextFulfillmentConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ContextFulfillmentTiming, ContextFulfillmentTiming,
    {SessionInitialization, "SESSION_INITIALIZATION", ""},
    {BeforeEachTurn, "BEFORE_EACH_TURN", ""},
  )

  # The conversation context to include in SendMessage.
  class ConversationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The self service conversation history before the Amazon Q in Connect
    # session.
    member self_service_conversation_history : ::Array(AWS::QConnect::SelfServiceConversationHistory), "selfServiceConversationHistory", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " self_service_conversation_history="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The conversation state associated to a message.
  class ConversationState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the conversation state.
    member status : (AWS::QConnect::ConversationStatus | ::String), "status", converter: AWS::QConnect::Converters::ConversationStatus, required: true

    # The reason of the conversation state.
    member reason : (AWS::QConnect::ConversationStatusReason | ::String), "reason", converter: AWS::QConnect::Converters::ConversationStatusReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ConversationStatus, ConversationStatus,
    {Closed, "CLOSED", ""},
    {Ready, "READY", ""},
    {Processing, "PROCESSING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ConversationStatusReason, ConversationStatusReason,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
  )

  class CreateAIAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The name of the AI Agent.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the AI Agent.
    member type_ : (AWS::QConnect::AIAgentType | ::String), "type", converter: AWS::QConnect::Converters::AIAgentType, required: true

    # **Required.**
    # The configuration of the AI Agent.
    member configuration : AWS::QConnect::AIAgentConfiguration::Type, "configuration", converter: AWS::QConnect::AIAgentConfiguration, required: true

    # **Required.**
    # The visibility status of the AI Agent.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the AI Agent.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class CreateAIAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the created AI Agent.
    member ai_agent : AWS::QConnect::AIAgentData, "aiAgent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_agent="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAIAgentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Agent.
    member ai_agent_id : ::String, "aiAgentId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiAgentId"}

    # The modification time of the AI Agent should be tracked for version
    # creation. This field should be specified to avoid version creation
    # when simultaneous update to the underlying AI Agent are possible. The
    # value should be the modifiedTime returned from the request to create
    # or update an AI Agent so that version creation can fail if an update
    # to the AI Agent post the specified modification time has been made.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAIAgentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Agent version.
    member ai_agent : AWS::QConnect::AIAgentData, "aiAgent"

    # The version number of the AI Agent version.
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_agent="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  class CreateAIGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The name of the AI Guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The message to return when the AI Guardrail blocks a prompt.
    member blocked_input_messaging : ::String, "blockedInputMessaging", required: true

    # **Required.**
    # The message to return when the AI Guardrail blocks a model response.
    member blocked_outputs_messaging : ::String, "blockedOutputsMessaging", required: true

    # **Required.**
    # The visibility status of the AI Guardrail.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # A description of the AI Guardrail.
    member description : ::String, "description"

    # The topic policies to configure for the AI Guardrail.
    member topic_policy_config : AWS::QConnect::AIGuardrailTopicPolicyConfig, "topicPolicyConfig"

    # The content filter policies to configure for the AI Guardrail.
    member content_policy_config : AWS::QConnect::AIGuardrailContentPolicyConfig, "contentPolicyConfig"

    # The word policy you configure for the AI Guardrail.
    member word_policy_config : AWS::QConnect::AIGuardrailWordPolicyConfig, "wordPolicyConfig"

    # The sensitive information policy to configure for the AI Guardrail.
    member sensitive_information_policy_config : AWS::QConnect::AIGuardrailSensitiveInformationPolicyConfig, "sensitiveInformationPolicyConfig"

    # The contextual grounding policy configuration used to create an AI
    # Guardrail.
    member contextual_grounding_policy_config : AWS::QConnect::AIGuardrailContextualGroundingPolicyConfig, "contextualGroundingPolicyConfig"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", blocked_input_messaging="
      io << "[REDACTED]"
      io << ", blocked_outputs_messaging="
      io << "[REDACTED]"
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", topic_policy_config="
      io << "[REDACTED]"
      io << ", content_policy_config="
      io << "[REDACTED]"
      io << ", word_policy_config="
      io << "[REDACTED]"
      io << ", sensitive_information_policy_config="
      io << "[REDACTED]"
      io << ", contextual_grounding_policy_config="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAIGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Guardrail.
    member ai_guardrail : AWS::QConnect::AIGuardrailData, "aiGuardrail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_guardrail="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAIGuardrailVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail.
    member ai_guardrail_id : ::String, "aiGuardrailId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiGuardrailId"}

    # The time the AI Guardrail was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAIGuardrailVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Guardrail version.
    member ai_guardrail : AWS::QConnect::AIGuardrailData, "aiGuardrail"

    # The version number of the AI Guardrail version.
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_guardrail="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  class CreateAIPromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The name of the AI Prompt.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of this AI Prompt.
    member type_ : (AWS::QConnect::AIPromptType | ::String), "type", converter: AWS::QConnect::Converters::AIPromptType, required: true

    # **Required.**
    # The configuration of the prompt template for this AI Prompt.
    member template_configuration : AWS::QConnect::AIPromptTemplateConfiguration::Type, "templateConfiguration", converter: AWS::QConnect::AIPromptTemplateConfiguration, required: true

    # **Required.**
    # The visibility status of the AI Prompt.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # **Required.**
    # The type of the prompt template for this AI Prompt.
    member template_type : (AWS::QConnect::AIPromptTemplateType | ::String), "templateType", converter: AWS::QConnect::Converters::AIPromptTemplateType, required: true

    # **Required.**
    # The identifier of the model used for this AI Prompt.
    #
    # **Note:**
    #
    # For information about which models are supported in each Amazon Web
    # Services Region, see [Supported models for system/custom
    # prompts](https://docs.aws.amazon.com/connect/latest/adminguide/create-ai-prompts.html#cli-create-aiprompt).
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The API Format of the AI Prompt.
    #
    # Recommended values: `MESSAGES | TEXT_COMPLETIONS`
    #
    # **Note:**
    #
    # The values `ANTHROPIC_CLAUDE_MESSAGES |
    # ANTHROPIC_CLAUDE_TEXT_COMPLETIONS` will be deprecated.
    member api_format : (AWS::QConnect::AIPromptAPIFormat | ::String), "apiFormat", converter: AWS::QConnect::Converters::AIPromptAPIFormat, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the AI Prompt.
    member description : ::String, "description"

    # The inference configuration for the AI Prompt being created.
    member inference_configuration : AWS::QConnect::AIPromptInferenceConfiguration, "inferenceConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", template_configuration="
      io << "[REDACTED]"
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", template_type="
      @template_type.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", api_format="
      @api_format.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", inference_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAIPromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Prompt.
    member ai_prompt : AWS::QConnect::AIPromptData, "aiPrompt"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_prompt="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAIPromptVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI prompt.
    member ai_prompt_id : ::String, "aiPromptId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiPromptId"}

    # The time the AI Prompt was last modified.
    member modified_time : ::Time, "modifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAIPromptVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Prompt version.
    member ai_prompt : AWS::QConnect::AIPromptData, "aiPrompt"

    # The version number of the AI Prompt version.
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_prompt="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  class CreateAssistantAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The type of association.
    member association_type : (AWS::QConnect::AssociationType | ::String), "associationType", converter: AWS::QConnect::Converters::AssociationType, required: true

    # **Required.**
    # The identifier of the associated resource.
    member association : AWS::QConnect::AssistantAssociationInputData::Type, "association", converter: AWS::QConnect::AssistantAssociationInputData, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssistantAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assistant association.
    member assistant_association : AWS::QConnect::AssistantAssociationData, "assistantAssociation"

    define_shape_methods
  end

  class CreateAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the assistant.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of assistant.
    member type_ : (AWS::QConnect::AssistantType | ::String), "type", converter: AWS::QConnect::Converters::AssistantType, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The description of the assistant.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # The customer managed key must have a policy that allows
    # `kms:CreateGrant`, `kms:DescribeKey`, `kms:Decrypt`, and
    # `kms:GenerateDataKey*` permissions to the IAM identity using the key
    # to invoke Amazon Q in Connect. To use Amazon Q in Connect with chat,
    # the key policy must also allow `kms:Decrypt`, `kms:GenerateDataKey*`,
    # and `kms:DescribeKey` permissions to the `connect.amazonaws.com`
    # service principal.
    #
    # For more information about setting up a customer managed key for
    # Amazon Q in Connect, see [Enable Amazon Q in Connect for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-q.html).
    member server_side_encryption_configuration : AWS::QConnect::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the assistant.
    member assistant : AWS::QConnect::AssistantData, "assistant"

    define_shape_methods
  end

  class CreateContentAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # **Required.**
    # The type of association.
    member association_type : (AWS::QConnect::ContentAssociationType | ::String), "associationType", converter: AWS::QConnect::Converters::ContentAssociationType, required: true

    # **Required.**
    # The identifier of the associated resource.
    member association : AWS::QConnect::ContentAssociationContents::Type, "association", converter: AWS::QConnect::ContentAssociationContents, required: true

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateContentAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association between Amazon Q in Connect content and another
    # resource.
    member content_association : AWS::QConnect::ContentAssociationData, "contentAssociation"

    define_shape_methods
  end

  class CreateContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The name of the content. Each piece of content in a knowledge base
    # must have a unique name. You can retrieve a piece of content using
    # only its knowledge base and its name with the
    # [SearchContent](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_SearchContent.html)
    # API.
    member name : ::String, "name", required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # The title of the content. If not set, the title is equal to the name.
    member title : ::String, "title"

    # The URI you want to use for the article. If the knowledge base has a
    # templateUri, setting this argument overrides it for this piece of
    # content.
    member override_link_out_uri : ::String, "overrideLinkOutUri"

    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Amazon Q in Connect, you can store an external
    # version identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content.
    member content : AWS::QConnect::ContentData, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of knowledge base. Only CUSTOM knowledge bases allow you to
    # upload your own content. EXTERNAL knowledge bases support integrations
    # with third-party systems whose content is synchronized automatically.
    member knowledge_base_type : (AWS::QConnect::KnowledgeBaseType | ::String), "knowledgeBaseType", converter: AWS::QConnect::Converters::KnowledgeBaseType, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The source of the knowledge base content. Only set this argument for
    # EXTERNAL or Managed knowledge bases.
    member source_configuration : AWS::QConnect::SourceConfiguration::Type, "sourceConfiguration", converter: AWS::QConnect::SourceConfiguration

    # Information about how to render the content.
    member rendering_configuration : AWS::QConnect::RenderingConfiguration, "renderingConfiguration"

    # Contains details about how to ingest the documents in a data source.
    member vector_ingestion_configuration : AWS::QConnect::VectorIngestionConfiguration, "vectorIngestionConfiguration"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:Decrypt`, and `kms:GenerateDataKey*`
    # permissions to the IAM identity using the key to invoke Amazon Q in
    # Connect.
    #
    # For more information about setting up a customer managed key for
    # Amazon Q in Connect, see [Enable Amazon Q in Connect for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-q.html).
    member server_side_encryption_configuration : AWS::QConnect::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", knowledge_base_type="
      @knowledge_base_type.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", source_configuration="
      io << "[REDACTED]"
      io << ", rendering_configuration="
      @rendering_configuration.inspect(io)
      io << ", vector_ingestion_configuration="
      @vector_ingestion_configuration.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The knowledge base.
    member knowledge_base : AWS::QConnect::KnowledgeBaseData, "knowledgeBase"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMessageTemplateAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # **Required.**
    # The presentation information for the attachment file.
    member content_disposition : (AWS::QConnect::ContentDisposition | ::String), "contentDisposition", converter: AWS::QConnect::Converters::ContentDisposition, required: true

    # **Required.**
    # The name of the attachment file being uploaded. The name should
    # include the file extension.
    member name : ::String, "name", required: true

    # **Required.**
    # The body of the attachment file being uploaded. It should be encoded
    # using base64 encoding.
    member body : ::String, "body", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", content_disposition="
      @content_disposition.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateMessageTemplateAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template attachment.
    member attachment : AWS::QConnect::MessageTemplateAttachment, "attachment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attachment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # The name of the message template.
    member name : ::String, "name"

    # The content of the message template.
    member content : AWS::QConnect::MessageTemplateContentProvider::Type, "content", converter: AWS::QConnect::MessageTemplateContentProvider

    # The description of the message template.
    member description : ::String, "description"

    # **Required.**
    # The channel subtype this message template applies to.
    member channel_subtype : (AWS::QConnect::ChannelSubtype | ::String), "channelSubtype", converter: AWS::QConnect::Converters::ChannelSubtype, required: true

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # The source configuration of the message template. Only set this
    # argument for WHATSAPP channel subtype.
    member source_configuration : AWS::QConnect::MessageTemplateSourceConfiguration::Type, "sourceConfiguration", converter: AWS::QConnect::MessageTemplateSourceConfiguration

    # An object that specifies the default values to use for variables in
    # the message template. This object contains different categories of
    # key-value pairs. Each key defines a variable or placeholder in the
    # message template. The corresponding value defines the default value
    # for that variable.
    member default_attributes : AWS::QConnect::MessageTemplateAttributes, "defaultAttributes"

    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", channel_subtype="
      @channel_subtype.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", source_configuration="
      @source_configuration.inspect(io)
      io << ", default_attributes="
      io << "[REDACTED]"
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template.
    member message_template : AWS::QConnect::MessageTemplateData, "messageTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMessageTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # The checksum value of the message template content that is referenced
    # by the `$LATEST` qualifier. It can be returned in
    # `MessageTemplateData` or `ExtendedMessageTemplateData`. It’s
    # calculated by content, language, `defaultAttributes` and `Attachments`
    # of the message template. If not supplied, the message template version
    # will be created based on the message template content that is
    # referenced by the `$LATEST` qualifier by default.
    member message_template_content_sha256 : ::String, "messageTemplateContentSha256"

    define_shape_methods
  end

  class CreateMessageTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template.
    member message_template : AWS::QConnect::ExtendedMessageTemplateData, "messageTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The content of the quick response.
    member content : AWS::QConnect::QuickResponseDataProvider::Type, "content", converter: AWS::QConnect::QuickResponseDataProvider, required: true

    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for a quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for a quick
    #   response written in richtext.
    member content_type : ::String, "contentType"

    # The configuration information of the user groups that the quick
    # response is accessible to.
    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # The description of the quick response.
    member description : ::String, "description"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Connect Customer channels this quick response applies to.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quick response.
    member quick_response : AWS::QConnect::QuickResponseData, "quickResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The name of the session.
    member name : ::String, "name", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "clientToken"

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # An object that can be used to specify Tag conditions.
    member tag_filter : AWS::QConnect::TagFilter::Type, "tagFilter", converter: AWS::QConnect::TagFilter

    # The configuration of the AI Agents (mapped by AI Agent Type to AI
    # Agent version) that should be used by Amazon Q in Connect for this
    # Session.
    member ai_agent_configuration : ::Hash((AWS::QConnect::AIAgentType | ::String), AWS::QConnect::AIAgentConfigurationData), "aiAgentConfiguration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QConnect::AIAgentType, AWS::JSON::IdentityConverter(AWS::QConnect::AIAgentConfigurationData))

    # The Amazon Resource Name (ARN) of the email contact in Connect
    # Customer. Used to retrieve email content and establish session context
    # for AI-powered email assistance.
    member contact_arn : ::String, "contactArn"

    # The list of orchestrator configurations for the session being created.
    member orchestrator_configuration_list : ::Array(AWS::QConnect::OrchestratorConfigurationEntry), "orchestratorConfigurationList"

    # The list of orchestrator configurations to remove from the session.
    member remove_orchestrator_configuration_list : ::Bool, "removeOrchestratorConfigurationList"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session.
    member session : AWS::QConnect::SessionData, "session"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::CrossRegionStatus, CrossRegionStatus,
    {None, "NONE", ""},
    {Regional, "REGIONAL", ""},
    {Global, "GLOBAL", ""},
  )

  # The customer profile attributes that are used with the message template.
  class CustomerProfileAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of a customer profile.
    member profile_id : ::String, "profileId"

    # The ARN of a customer profile.
    member profile_arn : ::String, "profileARN"

    # The customer's first name.
    member first_name : ::String, "firstName"

    # The customer's middle name.
    member middle_name : ::String, "middleName"

    # The customer's last name.
    member last_name : ::String, "lastName"

    # A unique account number that you have given to the customer.
    member account_number : ::String, "accountNumber"

    # The customer's email address, which has not been specified as a
    # personal or business address.
    member email_address : ::String, "emailAddress"

    # The customer's phone number, which has not been specified as a mobile,
    # home, or business number.
    member phone_number : ::String, "phoneNumber"

    # Any additional information relevant to the customer's profile.
    member additional_information : ::String, "additionalInformation"

    # The customer's party type.
    member party_type : ::String, "partyType"

    # The name of the customer's business.
    member business_name : ::String, "businessName"

    # The customer's birth date.
    member birth_date : ::String, "birthDate"

    # The customer's gender.
    member gender : ::String, "gender"

    # The customer's mobile phone number.
    member mobile_phone_number : ::String, "mobilePhoneNumber"

    # The customer's mobile phone number.
    member home_phone_number : ::String, "homePhoneNumber"

    # The customer's business phone number.
    member business_phone_number : ::String, "businessPhoneNumber"

    # The customer's business email address.
    member business_email_address : ::String, "businessEmailAddress"

    # The first line of a customer address.
    member address1 : ::String, "address1"

    # The second line of a customer address.
    member address2 : ::String, "address2"

    # The third line of a customer address.
    member address3 : ::String, "address3"

    # The fourth line of a customer address.
    member address4 : ::String, "address4"

    # The city in which a customer lives.
    member city : ::String, "city"

    # The county in which a customer lives.
    member county : ::String, "county"

    # The country in which a customer lives.
    member country : ::String, "country"

    # The postal code of a customer address.
    member postal_code : ::String, "postalCode"

    # The province in which a customer lives.
    member province : ::String, "province"

    # The state in which a customer lives.
    member state : ::String, "state"

    # The first line of a customer’s shipping address.
    member shipping_address1 : ::String, "shippingAddress1"

    # The second line of a customer’s shipping address.
    member shipping_address2 : ::String, "shippingAddress2"

    # The third line of a customer’s shipping address.
    member shipping_address3 : ::String, "shippingAddress3"

    # The fourth line of a customer’s shipping address.
    member shipping_address4 : ::String, "shippingAddress4"

    # The city of a customer’s shipping address.
    member shipping_city : ::String, "shippingCity"

    # The county of a customer’s shipping address.
    member shipping_county : ::String, "shippingCounty"

    # The country of a customer’s shipping address.
    member shipping_country : ::String, "shippingCountry"

    # The postal code of a customer’s shipping address.
    member shipping_postal_code : ::String, "shippingPostalCode"

    # The province of a customer’s shipping address.
    member shipping_province : ::String, "shippingProvince"

    # The state of a customer’s shipping address.
    member shipping_state : ::String, "shippingState"

    # The first line of a customer’s mailing address.
    member mailing_address1 : ::String, "mailingAddress1"

    # The second line of a customer’s mailing address.
    member mailing_address2 : ::String, "mailingAddress2"

    # The third line of a customer’s mailing address.
    member mailing_address3 : ::String, "mailingAddress3"

    # The fourth line of a customer’s mailing address.
    member mailing_address4 : ::String, "mailingAddress4"

    # The city of a customer’s mailing address.
    member mailing_city : ::String, "mailingCity"

    # The county of a customer’s mailing address.
    member mailing_county : ::String, "mailingCounty"

    # The country of a customer’s mailing address.
    member mailing_country : ::String, "mailingCountry"

    # The postal code of a customer’s mailing address.
    member mailing_postal_code : ::String, "mailingPostalCode"

    # The province of a customer’s mailing address.
    member mailing_province : ::String, "mailingProvince"

    # The state of a customer’s mailing address.
    member mailing_state : ::String, "mailingState"

    # The first line of a customer’s billing address.
    member billing_address1 : ::String, "billingAddress1"

    # The second line of a customer’s billing address.
    member billing_address2 : ::String, "billingAddress2"

    # The third line of a customer’s billing address.
    member billing_address3 : ::String, "billingAddress3"

    # The fourth line of a customer’s billing address.
    member billing_address4 : ::String, "billingAddress4"

    # The city of a customer’s billing address.
    member billing_city : ::String, "billingCity"

    # The county of a customer’s billing address.
    member billing_county : ::String, "billingCounty"

    # The country of a customer’s billing address.
    member billing_country : ::String, "billingCountry"

    # The postal code of a customer’s billing address.
    member billing_postal_code : ::String, "billingPostalCode"

    # The province of a customer’s billing address.
    member billing_province : ::String, "billingProvince"

    # The state of a customer’s billing address.
    member billing_state : ::String, "billingState"

    # The custom attributes in customer profile attributes.
    member custom : ::Hash(::String, ::String), "custom"

    # The recommendations that are associated with the customer profile.
    member recommendations : ::Array(AWS::QConnect::ProfileRecommendation), "recommendations"

    # The calculated attributes from the customer profile that are used with
    # the message template.
    member calculated_attributes : ::Hash(::String, ::String), "calculatedAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      io << "[REDACTED]"
      io << ", profile_arn="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", middle_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", account_number="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", phone_number="
      io << "[REDACTED]"
      io << ", additional_information="
      io << "[REDACTED]"
      io << ", party_type="
      io << "[REDACTED]"
      io << ", business_name="
      io << "[REDACTED]"
      io << ", birth_date="
      io << "[REDACTED]"
      io << ", gender="
      io << "[REDACTED]"
      io << ", mobile_phone_number="
      io << "[REDACTED]"
      io << ", home_phone_number="
      io << "[REDACTED]"
      io << ", business_phone_number="
      io << "[REDACTED]"
      io << ", business_email_address="
      io << "[REDACTED]"
      io << ", address1="
      io << "[REDACTED]"
      io << ", address2="
      io << "[REDACTED]"
      io << ", address3="
      io << "[REDACTED]"
      io << ", address4="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", county="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", province="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", shipping_address1="
      io << "[REDACTED]"
      io << ", shipping_address2="
      io << "[REDACTED]"
      io << ", shipping_address3="
      io << "[REDACTED]"
      io << ", shipping_address4="
      io << "[REDACTED]"
      io << ", shipping_city="
      io << "[REDACTED]"
      io << ", shipping_county="
      io << "[REDACTED]"
      io << ", shipping_country="
      io << "[REDACTED]"
      io << ", shipping_postal_code="
      io << "[REDACTED]"
      io << ", shipping_province="
      io << "[REDACTED]"
      io << ", shipping_state="
      io << "[REDACTED]"
      io << ", mailing_address1="
      io << "[REDACTED]"
      io << ", mailing_address2="
      io << "[REDACTED]"
      io << ", mailing_address3="
      io << "[REDACTED]"
      io << ", mailing_address4="
      io << "[REDACTED]"
      io << ", mailing_city="
      io << "[REDACTED]"
      io << ", mailing_county="
      io << "[REDACTED]"
      io << ", mailing_country="
      io << "[REDACTED]"
      io << ", mailing_postal_code="
      io << "[REDACTED]"
      io << ", mailing_province="
      io << "[REDACTED]"
      io << ", mailing_state="
      io << "[REDACTED]"
      io << ", billing_address1="
      io << "[REDACTED]"
      io << ", billing_address2="
      io << "[REDACTED]"
      io << ", billing_address3="
      io << "[REDACTED]"
      io << ", billing_address4="
      io << "[REDACTED]"
      io << ", billing_city="
      io << "[REDACTED]"
      io << ", billing_county="
      io << "[REDACTED]"
      io << ", billing_country="
      io << "[REDACTED]"
      io << ", billing_postal_code="
      io << "[REDACTED]"
      io << ", billing_province="
      io << "[REDACTED]"
      io << ", billing_state="
      io << "[REDACTED]"
      io << ", custom="
      io << "[REDACTED]"
      io << ", recommendations="
      io << "[REDACTED]"
      io << ", calculated_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The timing and the fulfillment method for a context source.
  class DataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # When the context is hydrated. Context can be hydrated once when the
    # session is initialized, or before each turn.
    member context_fulfillment_timing : (AWS::QConnect::ContextFulfillmentTiming | ::String), "contextFulfillmentTiming", converter: AWS::QConnect::Converters::ContextFulfillmentTiming, required: true

    # **Required.**
    # How the context is fetched.
    member context_fulfillment_configuration : AWS::QConnect::ContextFulfillmentConfiguration::Type, "contextFulfillmentConfiguration", converter: AWS::QConnect::ContextFulfillmentConfiguration, required: true

    define_shape_methods
  end

  # Details about the data.
  module DataDetails
    module Readers
      define_variant_readers(
        {as_content_data, Variants::ContentData, AWS::QConnect::ContentDataDetails},
        {as_generative_data, Variants::GenerativeData, AWS::QConnect::GenerativeDataDetails},
        {as_intent_detected_data, Variants::IntentDetectedData, AWS::QConnect::IntentDetectedDataDetails},
        {as_source_content_data, Variants::SourceContentData, AWS::QConnect::SourceContentDataDetails},
        {as_generative_chunk_data, Variants::GenerativeChunkData, AWS::QConnect::GenerativeChunkDataDetails},
        {as_email_response_chunk_data, Variants::EmailResponseChunkData, AWS::QConnect::EmailResponseChunkDataDetails},
        {as_email_overview_chunk_data, Variants::EmailOverviewChunkData, AWS::QConnect::EmailOverviewChunkDataDetails},
        {as_email_generative_answer_chunk_data, Variants::EmailGenerativeAnswerChunkData, AWS::QConnect::EmailGenerativeAnswerChunkDataDetails},
        {as_case_summarization_chunk_data, Variants::CaseSummarizationChunkData, AWS::QConnect::CaseSummarizationChunkDataDetails},
        {as_suggested_message_data, Variants::SuggestedMessageData, AWS::QConnect::SuggestedMessageDataDetails},
        {as_notes_data, Variants::NotesData, AWS::QConnect::NotesDataDetails},
        {as_notes_chunk_data, Variants::NotesChunkData, AWS::QConnect::NotesChunkDataDetails},
        {as_proactive_recommendation_data, Variants::ProactiveRecommendationData, AWS::QConnect::ProactiveRecommendationDataDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about the content data.
      class ContentData
        getter value : AWS::QConnect::ContentDataDetails

        def initialize(@value : AWS::QConnect::ContentDataDetails)
        end

        include Readers
        override_variant_reader(as_content_data, AWS::QConnect::ContentDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ContentDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the generative data.
      class GenerativeData
        getter value : AWS::QConnect::GenerativeDataDetails

        def initialize(@value : AWS::QConnect::GenerativeDataDetails)
        end

        include Readers
        override_variant_reader(as_generative_data, AWS::QConnect::GenerativeDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::GenerativeDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the intent data.
      class IntentDetectedData
        getter value : AWS::QConnect::IntentDetectedDataDetails

        def initialize(@value : AWS::QConnect::IntentDetectedDataDetails)
        end

        include Readers
        override_variant_reader(as_intent_detected_data, AWS::QConnect::IntentDetectedDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::IntentDetectedDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the content data.
      class SourceContentData
        getter value : AWS::QConnect::SourceContentDataDetails

        def initialize(@value : AWS::QConnect::SourceContentDataDetails)
        end

        include Readers
        override_variant_reader(as_source_content_data, AWS::QConnect::SourceContentDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SourceContentDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the generative chunk data.
      class GenerativeChunkData
        getter value : AWS::QConnect::GenerativeChunkDataDetails

        def initialize(@value : AWS::QConnect::GenerativeChunkDataDetails)
        end

        include Readers
        override_variant_reader(as_generative_chunk_data, AWS::QConnect::GenerativeChunkDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::GenerativeChunkDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Streaming chunk data for email response generation containing partial
      # response content.
      class EmailResponseChunkData
        getter value : AWS::QConnect::EmailResponseChunkDataDetails

        def initialize(@value : AWS::QConnect::EmailResponseChunkDataDetails)
        end

        include Readers
        override_variant_reader(as_email_response_chunk_data, AWS::QConnect::EmailResponseChunkDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::EmailResponseChunkDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Streaming chunk data for email overview containing partial overview
      # content.
      class EmailOverviewChunkData
        getter value : AWS::QConnect::EmailOverviewChunkDataDetails

        def initialize(@value : AWS::QConnect::EmailOverviewChunkDataDetails)
        end

        include Readers
        override_variant_reader(as_email_overview_chunk_data, AWS::QConnect::EmailOverviewChunkDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::EmailOverviewChunkDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Streaming chunk data for email generative answers containing partial
      # knowledge-based response content.
      class EmailGenerativeAnswerChunkData
        getter value : AWS::QConnect::EmailGenerativeAnswerChunkDataDetails

        def initialize(@value : AWS::QConnect::EmailGenerativeAnswerChunkDataDetails)
        end

        include Readers
        override_variant_reader(as_email_generative_answer_chunk_data, AWS::QConnect::EmailGenerativeAnswerChunkDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::EmailGenerativeAnswerChunkDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about case summarization chunk data.
      class CaseSummarizationChunkData
        getter value : AWS::QConnect::CaseSummarizationChunkDataDetails

        def initialize(@value : AWS::QConnect::CaseSummarizationChunkDataDetails)
        end

        include Readers
        override_variant_reader(as_case_summarization_chunk_data, AWS::QConnect::CaseSummarizationChunkDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::CaseSummarizationChunkDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about suggested message data.
      class SuggestedMessageData
        getter value : AWS::QConnect::SuggestedMessageDataDetails

        def initialize(@value : AWS::QConnect::SuggestedMessageDataDetails)
        end

        include Readers
        override_variant_reader(as_suggested_message_data, AWS::QConnect::SuggestedMessageDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SuggestedMessageDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about notes data.
      class NotesData
        getter value : AWS::QConnect::NotesDataDetails

        def initialize(@value : AWS::QConnect::NotesDataDetails)
        end

        include Readers
        override_variant_reader(as_notes_data, AWS::QConnect::NotesDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::NotesDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about notes chunk data.
      class NotesChunkData
        getter value : AWS::QConnect::NotesChunkDataDetails

        def initialize(@value : AWS::QConnect::NotesChunkDataDetails)
        end

        include Readers
        override_variant_reader(as_notes_chunk_data, AWS::QConnect::NotesChunkDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::NotesChunkDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a proactive recommendation, including the token used to
      # retrieve its chunked response with `GetNextMessage`.
      class ProactiveRecommendationData
        getter value : AWS::QConnect::ProactiveRecommendationDataDetails

        def initialize(@value : AWS::QConnect::ProactiveRecommendationDataDetails)
        end

        include Readers
        override_variant_reader(as_proactive_recommendation_data, AWS::QConnect::ProactiveRecommendationDataDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ProactiveRecommendationDataDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContentData | Variants::GenerativeData | Variants::IntentDetectedData | Variants::SourceContentData | Variants::GenerativeChunkData | Variants::EmailResponseChunkData | Variants::EmailOverviewChunkData | Variants::EmailGenerativeAnswerChunkData | Variants::CaseSummarizationChunkData | Variants::SuggestedMessageData | Variants::NotesData | Variants::NotesChunkData | Variants::ProactiveRecommendationData | Unknown

    define_variant_factories(
      {content_data, ContentData, AWS::QConnect::ContentDataDetails},
      {generative_data, GenerativeData, AWS::QConnect::GenerativeDataDetails},
      {intent_detected_data, IntentDetectedData, AWS::QConnect::IntentDetectedDataDetails},
      {source_content_data, SourceContentData, AWS::QConnect::SourceContentDataDetails},
      {generative_chunk_data, GenerativeChunkData, AWS::QConnect::GenerativeChunkDataDetails},
      {email_response_chunk_data, EmailResponseChunkData, AWS::QConnect::EmailResponseChunkDataDetails},
      {email_overview_chunk_data, EmailOverviewChunkData, AWS::QConnect::EmailOverviewChunkDataDetails},
      {email_generative_answer_chunk_data, EmailGenerativeAnswerChunkData, AWS::QConnect::EmailGenerativeAnswerChunkDataDetails},
      {case_summarization_chunk_data, CaseSummarizationChunkData, AWS::QConnect::CaseSummarizationChunkDataDetails},
      {suggested_message_data, SuggestedMessageData, AWS::QConnect::SuggestedMessageDataDetails},
      {notes_data, NotesData, AWS::QConnect::NotesDataDetails},
      {notes_chunk_data, NotesChunkData, AWS::QConnect::NotesChunkDataDetails},
      {proactive_recommendation_data, ProactiveRecommendationData, AWS::QConnect::ProactiveRecommendationDataDetails},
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
                 when "contentData"                    then Variants::ContentData.new(pull)
                 when "generativeData"                 then Variants::GenerativeData.new(pull)
                 when "intentDetectedData"             then Variants::IntentDetectedData.new(pull)
                 when "sourceContentData"              then Variants::SourceContentData.new(pull)
                 when "generativeChunkData"            then Variants::GenerativeChunkData.new(pull)
                 when "emailResponseChunkData"         then Variants::EmailResponseChunkData.new(pull)
                 when "emailOverviewChunkData"         then Variants::EmailOverviewChunkData.new(pull)
                 when "emailGenerativeAnswerChunkData" then Variants::EmailGenerativeAnswerChunkData.new(pull)
                 when "caseSummarizationChunkData"     then Variants::CaseSummarizationChunkData.new(pull)
                 when "suggestedMessageData"           then Variants::SuggestedMessageData.new(pull)
                 when "notesData"                      then Variants::NotesData.new(pull)
                 when "notesChunkData"                 then Variants::NotesChunkData.new(pull)
                 when "proactiveRecommendationData"    then Variants::ProactiveRecommendationData.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataDetails",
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
              in Variants::ContentData                    then "contentData"
              in Variants::GenerativeData                 then "generativeData"
              in Variants::IntentDetectedData             then "intentDetectedData"
              in Variants::SourceContentData              then "sourceContentData"
              in Variants::GenerativeChunkData            then "generativeChunkData"
              in Variants::EmailResponseChunkData         then "emailResponseChunkData"
              in Variants::EmailOverviewChunkData         then "emailOverviewChunkData"
              in Variants::EmailGenerativeAnswerChunkData then "emailGenerativeAnswerChunkData"
              in Variants::CaseSummarizationChunkData     then "caseSummarizationChunkData"
              in Variants::SuggestedMessageData           then "suggestedMessageData"
              in Variants::NotesData                      then "notesData"
              in Variants::NotesChunkData                 then "notesChunkData"
              in Variants::ProactiveRecommendationData    then "proactiveRecommendationData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::DataDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::DataDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::DataDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::DataDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::DataDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Reference data.
  module DataReference
    module Readers
      define_variant_readers(
        {as_content_reference, Variants::ContentReference, AWS::QConnect::ContentReference},
        {as_generative_reference, Variants::GenerativeReference, AWS::QConnect::GenerativeReference},
        {as_suggested_message_reference, Variants::SuggestedMessageReference, AWS::QConnect::SuggestedMessageReference},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ContentReference
        getter value : AWS::QConnect::ContentReference

        def initialize(@value : AWS::QConnect::ContentReference)
        end

        include Readers
        override_variant_reader(as_content_reference, AWS::QConnect::ContentReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ContentReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reference information about the generative content.
      class GenerativeReference
        getter value : AWS::QConnect::GenerativeReference

        def initialize(@value : AWS::QConnect::GenerativeReference)
        end

        include Readers
        override_variant_reader(as_generative_reference, AWS::QConnect::GenerativeReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::GenerativeReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reference information for suggested messages.
      class SuggestedMessageReference
        getter value : AWS::QConnect::SuggestedMessageReference

        def initialize(@value : AWS::QConnect::SuggestedMessageReference)
        end

        include Readers
        override_variant_reader(as_suggested_message_reference, AWS::QConnect::SuggestedMessageReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SuggestedMessageReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContentReference | Variants::GenerativeReference | Variants::SuggestedMessageReference | Unknown

    define_variant_factories(
      {content_reference, ContentReference, AWS::QConnect::ContentReference},
      {generative_reference, GenerativeReference, AWS::QConnect::GenerativeReference},
      {suggested_message_reference, SuggestedMessageReference, AWS::QConnect::SuggestedMessageReference},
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
                 when "contentReference"          then Variants::ContentReference.new(pull)
                 when "generativeReference"       then Variants::GenerativeReference.new(pull)
                 when "suggestedMessageReference" then Variants::SuggestedMessageReference.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataReference",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataReference",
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
              in Variants::ContentReference          then "contentReference"
              in Variants::GenerativeReference       then "generativeReference"
              in Variants::SuggestedMessageReference then "suggestedMessageReference"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::DataReference::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::DataReference.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::DataReference.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::DataReference.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::DataReference.to_json(__v, json) } }
        end
      end
    end
  end

  # The fulfillment configuration for context that is fetched by the
  # system-provided context fetch API.
  class DataRequestFulfillmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data source that the context is fetched from.
    member data_request_type : (AWS::QConnect::DataRequestType | ::String), "dataRequestType", converter: AWS::QConnect::Converters::DataRequestType, required: true

    # Maximum size in characters of this context when it is referenced
    # individually in the prompt. Absent means the service per-context
    # default of 100000 characters applies
    member max_single_context_characters : ::Int32, "maxSingleContextCharacters"

    define_shape_methods
  end

  # The 1P data source to fetch
  ::AWS::Core.define_aws_enum(::AWS::QConnect::DataRequestType, DataRequestType,
    {CustomerProfile, "CUSTOMER_PROFILE", ""},
    {Cases, "CASES", ""},
    {Email, "EMAIL", ""},
    {Task, "TASK", ""},
  )

  # Summary of the data.
  class DataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Reference information about the content.
    member reference : AWS::QConnect::DataReference::Type, "reference", converter: AWS::QConnect::DataReference, required: true

    # **Required.**
    # Details about the data.
    member details : AWS::QConnect::DataDetails::Type, "details", converter: AWS::QConnect::DataDetails, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " reference="
      @reference.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeactivateMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # **Required.**
    # The version number of the message template version to deactivate.
    member version_number : ::Int64, "versionNumber", required: true

    define_shape_methods
  end

  class DeactivateMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the message template.
    member message_template_arn : ::String, "messageTemplateArn", required: true

    # **Required.**
    # The identifier of the message template.
    member message_template_id : ::String, "messageTemplateId", required: true

    # **Required.**
    # The version number of the message template version that has been
    # deactivated.
    member version_number : ::Int64, "versionNumber", required: true

    define_shape_methods
  end

  # A collaborator agent configuration in which the Orchestration AI Agent
  # invokes the collaborator, resuming when the collaborator returns.
  class DelegateAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The collaborator agent to delegate to.
    member agent_target : AWS::QConnect::AgentTarget::Type, "agentTarget", converter: AWS::QConnect::AgentTarget, required: true

    # The instruction that tells the Orchestration AI Agent when and how to
    # delegate to this collaborator agent.
    member instruction : AWS::QConnect::MultiAgentInstruction, "instruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_target="
      @agent_target.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteAIAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Agent. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member ai_agent_id : ::String, "aiAgentId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiAgentId"}

    define_shape_methods
  end

  class DeleteAIAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAIAgentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Agent. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member ai_agent_id : ::String, "aiAgentId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiAgentId"}

    # **Required.**
    # The version number of the AI Agent version.
    member version_number : ::Int64, "versionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "versionNumber"}

    define_shape_methods
  end

  class DeleteAIAgentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAIGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail. Can be either
    # the ID or the ARN. URLs cannot contain the ARN.
    member ai_guardrail_id : ::String, "aiGuardrailId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiGuardrailId"}

    define_shape_methods
  end

  class DeleteAIGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAIGuardrailVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail.
    member ai_guardrail_id : ::String, "aiGuardrailId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiGuardrailId"}

    # **Required.**
    # The version number of the AI Guardrail version to be deleted.
    member version_number : ::Int64, "versionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "versionNumber"}

    define_shape_methods
  end

  class DeleteAIGuardrailVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAIPromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI prompt. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member ai_prompt_id : ::String, "aiPromptId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiPromptId"}

    define_shape_methods
  end

  class DeleteAIPromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAIPromptVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI prompt.
    member ai_prompt_id : ::String, "aiPromptId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiPromptId"}

    # **Required.**
    # The version number of the AI Prompt version to be deleted.
    member version_number : ::Int64, "versionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "versionNumber"}

    define_shape_methods
  end

  class DeleteAIPromptVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssistantAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the assistant association. Can be either the ID or
    # the ARN. URLs cannot contain the ARN.
    member assistant_association_id : ::String, "assistantAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantAssociationId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class DeleteAssistantAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class DeleteAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContentAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # **Required.**
    # The identifier of the content association. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member content_association_id : ::String, "contentAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentAssociationId"}

    define_shape_methods
  end

  class DeleteContentAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    define_shape_methods
  end

  class DeleteContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the import job to be deleted.
    member import_job_id : ::String, "importJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "importJobId"}

    define_shape_methods
  end

  class DeleteImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The knowledge base to delete content from. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class DeleteKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMessageTemplateAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # **Required.**
    # The identifier of the attachment file.
    member attachment_id : ::String, "attachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "attachmentId"}

    define_shape_methods
  end

  class DeleteMessageTemplateAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    define_shape_methods
  end

  class DeleteMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The knowledge base from which the quick response is deleted. The
    # identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the quick response to delete.
    member quick_response_id : ::String, "quickResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "quickResponseId"}

    define_shape_methods
  end

  class DeleteQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DependencyFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because it depends on another request that failed.
  class DependencyFailedException < ServiceError
    json_error DependencyFailedExceptionPayload, message: message, message_key: "message"
  end

  # Where hydrated context is written.
  class DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of destination that the hydrated context is written to.
    member destination_type : (AWS::QConnect::DestinationType | ::String), "destinationType", converter: AWS::QConnect::Converters::DestinationType, required: true

    # **Required.**
    # The destination that the hydrated context is written to.
    member destination : AWS::QConnect::DestinationTypeConfiguration::Type, "destination", converter: AWS::QConnect::DestinationTypeConfiguration, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_type="
      @destination_type.inspect(io)
      io << ", destination="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::DestinationType, DestinationType,
    {ContextData, "CONTEXT_DATA", ""},
  )

  # A union that specifies where hydrated context is written. Specify exactly
  # one member.
  module DestinationTypeConfiguration
    module Readers
      define_variant_readers(
        {as_context_data, Variants::ContextData, AWS::QConnect::ContextDataDestinationConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for context that is written to session data.
      class ContextData
        getter value : AWS::QConnect::ContextDataDestinationConfiguration

        def initialize(@value : AWS::QConnect::ContextDataDestinationConfiguration)
        end

        include Readers
        override_variant_reader(as_context_data, AWS::QConnect::ContextDataDestinationConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ContextDataDestinationConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContextData | Unknown

    define_variant_factories(
      {context_data, ContextData, AWS::QConnect::ContextDataDestinationConfiguration},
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
                 when "contextData" then Variants::ContextData.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationTypeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationTypeConfiguration",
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
              in Variants::ContextData then "contextData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::DestinationTypeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::DestinationTypeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::DestinationTypeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::DestinationTypeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::DestinationTypeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The document.
  class Document
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A reference to the content resource.
    member content_reference : AWS::QConnect::ContentReference, "contentReference", required: true

    # The title of the document.
    member title : AWS::QConnect::DocumentText, "title"

    # The excerpt from the document.
    member excerpt : AWS::QConnect::DocumentText, "excerpt"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_reference="
      @content_reference.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", excerpt="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The text of the document.
  class DocumentText
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Text in the document.
    member text : ::String, "text"

    # Highlights in the document text.
    member highlights : ::Array(AWS::QConnect::Highlight), "highlights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", highlights="
      @highlights.inspect(io)
      io << ">"
    end
  end

  # Configuration settings for the EMAIL_GENERATIVE_ANSWER AI agent
  # including prompts, locale, and knowledge base associations.
  class EmailGenerativeAnswerAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the System AI prompt used for generating comprehensive
    # knowledge-based answers from email queries.
    member email_generative_answer_ai_prompt_id : ::String, "emailGenerativeAnswerAIPromptId"

    # The ID of the System AI prompt used for reformulating email queries to
    # optimize knowledge base search results.
    member email_query_reformulation_ai_prompt_id : ::String, "emailQueryReformulationAIPromptId"

    # The locale setting for language-specific email processing and response
    # generation (for example, en_US, es_ES).
    member locale : ::String, "locale"

    # Configuration settings for knowledge base associations used by the
    # email generative answer agent.
    member association_configurations : ::Array(AWS::QConnect::AssociationConfiguration), "associationConfigurations"

    define_shape_methods
  end

  # Details of streaming chunk data for email generative answers including
  # completion text and references.
  class EmailGenerativeAnswerChunkDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The partial or complete text content of the generative answer
    # response.
    member completion : ::String, "completion"

    # Source references and citations from knowledge base articles used to
    # generate the answer.
    member references : ::Array(AWS::QConnect::DataSummary), "references"

    # Token for retrieving the next chunk of streaming response data, if
    # available.
    member next_chunk_token : ::String, "nextChunkToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", references="
      io << "[REDACTED]"
      io << ", next_chunk_token="
      @next_chunk_token.inspect(io)
      io << ">"
    end
  end

  # The email header to include in email messages.
  class EmailHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the email header.
    member name : ::String, "name"

    # The value of the email header.
    member value : ::String, "value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content of the message template that applies to the email channel
  # subtype.
  class EmailMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The subject line, or title, to use in email messages.
    member subject : ::String, "subject"

    # The body to use in email messages.
    member body : AWS::QConnect::EmailMessageTemplateContentBody, "body"

    # The email headers to include in email messages.
    member headers : ::Array(AWS::QConnect::EmailHeader), "headers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subject="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The body to use in email messages.
  class EmailMessageTemplateContentBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message body, in plain text format, to use in email messages that
    # are based on the message template. We recommend using plain text
    # format for email clients that don't render HTML content and clients
    # that are connected to high-latency networks, such as mobile devices.
    member plain_text : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "plainText", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    # The message body, in HTML format, to use in email messages that are
    # based on the message template. We recommend using HTML format for
    # email clients that render HTML content. You can include links,
    # formatted text, and more in an HTML message.
    member html : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "html", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plain_text="
      io << "[REDACTED]"
      io << ", html="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration settings for the EMAIL_OVERVIEW AI agent including prompt
  # ID and locale settings.
  class EmailOverviewAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the System AI prompt used for generating structured email
    # conversation summaries.
    member email_overview_ai_prompt_id : ::String, "emailOverviewAIPromptId"

    # The locale setting for language-specific email overview processing
    # (for example, en_US, es_ES).
    member locale : ::String, "locale"

    define_shape_methods
  end

  # Details of streaming chunk data for email overview including completion
  # text and pagination tokens.
  class EmailOverviewChunkDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The partial or complete overview text content in structured HTML
    # format with customer issues, resolutions, and next steps.
    member completion : ::String, "completion"

    # Token for retrieving the next chunk of streaming overview data, if
    # available.
    member next_chunk_token : ::String, "nextChunkToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", next_chunk_token="
      @next_chunk_token.inspect(io)
      io << ">"
    end
  end

  # Configuration settings for the EMAIL_RESPONSE AI agent including
  # prompts, locale, and knowledge base associations.
  class EmailResponseAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the System AI prompt used for generating professional email
    # responses based on knowledge base content.
    member email_response_ai_prompt_id : ::String, "emailResponseAIPromptId"

    # The ID of the System AI prompt used for reformulating email queries to
    # optimize knowledge base search for response generation.
    member email_query_reformulation_ai_prompt_id : ::String, "emailQueryReformulationAIPromptId"

    # The locale setting for language-specific email response generation
    # (for example, en_US, es_ES).
    member locale : ::String, "locale"

    # Configuration settings for knowledge base associations used by the
    # email response agent.
    member association_configurations : ::Array(AWS::QConnect::AssociationConfiguration), "associationConfigurations"

    define_shape_methods
  end

  # Details of streaming chunk data for email responses including completion
  # text and pagination tokens.
  class EmailResponseChunkDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The partial or complete professional email response text with
    # appropriate greetings and closings.
    member completion : ::String, "completion"

    # Token for retrieving the next chunk of streaming response data, if
    # available.
    member next_chunk_token : ::String, "nextChunkToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", next_chunk_token="
      @next_chunk_token.inspect(io)
      io << ">"
    end
  end

  # The extended data of a message template.
  class ExtendedMessageTemplateData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the message template.
    member message_template_arn : ::String, "messageTemplateArn", required: true

    # **Required.**
    # The identifier of the message template.
    member message_template_id : ::String, "messageTemplateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the message template.
    member name : ::String, "name", required: true

    # **Required.**
    # The channel subtype this message template applies to.
    member channel_subtype : (AWS::QConnect::ChannelSubtype | ::String), "channelSubtype", converter: AWS::QConnect::Converters::ChannelSubtype, required: true

    # **Required.**
    # The timestamp when the message template was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the message template data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the user who last updated the
    # message template data.
    member last_modified_by : ::String, "lastModifiedBy", required: true

    # **Required.**
    # The checksum value of the message template content that is referenced
    # by the `$LATEST` qualifier. It can be returned in
    # `MessageTemplateData` or `ExtendedMessageTemplateData`. It’s
    # calculated by content, language, `defaultAttributes` and `Attachments`
    # of the message template.
    member message_template_content_sha256 : ::String, "messageTemplateContentSha256", required: true

    # The channel of the message template.
    member channel : ::String, "channel"

    # The content of the message template.
    member content : AWS::QConnect::MessageTemplateContentProvider::Type, "content", converter: AWS::QConnect::MessageTemplateContentProvider

    # The description of the message template.
    member description : ::String, "description"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # The source configuration summary of the message template.
    member source_configuration_summary : AWS::QConnect::MessageTemplateSourceConfigurationSummary::Type, "sourceConfigurationSummary", converter: AWS::QConnect::MessageTemplateSourceConfigurationSummary

    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # An object that specifies the default values to use for variables in
    # the message template. This object contains different categories of
    # key-value pairs. Each key defines a variable or placeholder in the
    # message template. The corresponding value defines the default value
    # for that variable.
    member default_attributes : AWS::QConnect::MessageTemplateAttributes, "defaultAttributes"

    # The types of attributes contain the message template.
    member attribute_types : ::Array((AWS::QConnect::MessageTemplateAttributeType | ::String)), "attributeTypes", converter: ::JSON::ArrayConverter(AWS::QConnect::Converters::MessageTemplateAttributeType)

    # The message template attachments.
    member attachments : ::Array(AWS::QConnect::MessageTemplateAttachment), "attachments"

    # Whether the version of the message template is activated.
    member is_active : ::Bool, "isActive"

    # The version number of the message template version.
    member version_number : ::Int64, "versionNumber"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template_arn="
      @message_template_arn.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", channel_subtype="
      @channel_subtype.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", message_template_content_sha256="
      @message_template_content_sha256.inspect(io)
      io << ", channel="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", source_configuration_summary="
      io << "[REDACTED]"
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", default_attributes="
      io << "[REDACTED]"
      io << ", attribute_types="
      @attribute_types.inspect(io)
      io << ", attachments="
      io << "[REDACTED]"
      io << ", is_active="
      @is_active.inspect(io)
      io << ", version_number="
      @version_number.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Configuration for an external Bedrock knowledge base.
  class ExternalBedrockKnowledgeBaseConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the external Bedrock knowledge base.
    member bedrock_knowledge_base_arn : ::String, "bedrockKnowledgeBaseArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role used to access the
    # external Bedrock knowledge base.
    member access_role_arn : ::String, "accessRoleArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ExternalSource, ExternalSource,
    {AmazonConnect, "AMAZON_CONNECT", ""},
  )

  # The configuration information of the external data source.
  class ExternalSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the external data source.
    member source : (AWS::QConnect::ExternalSource | ::String), "source", converter: AWS::QConnect::Converters::ExternalSource, required: true

    # **Required.**
    # The configuration information of the external data source.
    member configuration : AWS::QConnect::Configuration::Type, "configuration", converter: AWS::QConnect::Configuration, required: true

    define_shape_methods
  end

  # A search filter.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field on which to filter.
    member field : (AWS::QConnect::FilterField | ::String), "field", converter: AWS::QConnect::Converters::FilterField, required: true

    # **Required.**
    # The operator to use for comparing the field’s value with the
    # provided value.
    member operator : (AWS::QConnect::FilterOperator | ::String), "operator", converter: AWS::QConnect::Converters::FilterOperator, required: true

    # **Required.**
    # The desired field value on which to filter.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # An attribute used for filtering.
  class FilterAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the filter attribute.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the filter attribute.
    member value : ::AWS::Document, "value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::FilterField, FilterField,
    {Name, "NAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::FilterOperator, FilterOperator,
    {Equals, "EQUALS", ""},
  )

  # Configurations for when you choose fixed-size chunking. If you set the
  # `chunkingStrategy` as `NONE`, exclude this field.
  class FixedSizeChunkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of tokens to include in a chunk.
    member max_tokens : ::Int32, "maxTokens", required: true

    # **Required.**
    # The percentage of overlap between adjacent chunks of a data source.
    member overlap_percentage : ::Int32, "overlapPercentage", required: true

    define_shape_methods
  end

  # Details about the generative chunk data.
  class GenerativeChunkDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A chunk of the LLM response.
    member completion : ::String, "completion"

    # The references used to generate the LLM response.
    member references : ::Array(AWS::QConnect::DataSummary), "references"

    # The token for the next set of chunks. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # chunks.
    member next_chunk_token : ::String, "nextChunkToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", references="
      io << "[REDACTED]"
      io << ", next_chunk_token="
      @next_chunk_token.inspect(io)
      io << ">"
    end
  end

  # The feedback information for a generative target type.
  class GenerativeContentFeedbackData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The relevance of the feedback.
    member relevance : (AWS::QConnect::Relevance | ::String), "relevance", converter: AWS::QConnect::Converters::Relevance, required: true

    define_shape_methods
  end

  # Details about generative data.
  class GenerativeDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The LLM response.
    member completion : ::String, "completion", required: true

    # **Required.**
    # The references used to generative the LLM response.
    member references : ::Array(AWS::QConnect::DataSummary), "references", required: true

    # **Required.**
    # Details about the generative content ranking data.
    member ranking_data : AWS::QConnect::RankingData, "rankingData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", references="
      io << "[REDACTED]"
      io << ", ranking_data="
      @ranking_data.inspect(io)
      io << ">"
    end
  end

  # Reference information about generative content.
  class GenerativeReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the LLM model.
    member model_id : ::String, "modelId"

    # The identifier of the LLM model.
    member generation_id : ::String, "generationId"

    define_shape_methods
  end

  class GetAIAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Agent (with or without a
    # version qualifier). Can be either the ID or the ARN. URLs cannot
    # contain the ARN.
    member ai_agent_id : ::String, "aiAgentId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiAgentId"}

    define_shape_methods
  end

  class GetAIAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Agent.
    member ai_agent : AWS::QConnect::AIAgentData, "aiAgent"

    # The version number of the AI Agent version (returned if an AI Agent
    # version was specified via use of a qualifier for the `aiAgentId` on
    # the request).
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_agent="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  class GetAIGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail.
    member ai_guardrail_id : ::String, "aiGuardrailId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiGuardrailId"}

    define_shape_methods
  end

  class GetAIGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Guardrail.
    member ai_guardrail : AWS::QConnect::AIGuardrailData, "aiGuardrail"

    # The version number of the AI Guardrail version (returned if an AI
    # Guardrail version was specified via use of a qualifier for the
    # `aiGuardrailId` on the request).
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_guardrail="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  class GetAIPromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI prompt.
    member ai_prompt_id : ::String, "aiPromptId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiPromptId"}

    define_shape_methods
  end

  class GetAIPromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the AI Prompt.
    member ai_prompt : AWS::QConnect::AIPromptData, "aiPrompt"

    # The version number of the AI Prompt version (returned if an AI Prompt
    # version was specified via use of a qualifier for the `aiPromptId` on
    # the request).
    member version_number : ::Int64, "versionNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_prompt="
      io << "[REDACTED]"
      io << ", version_number="
      @version_number.inspect(io)
      io << ">"
    end
  end

  class GetAssistantAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the assistant association. Can be either the ID or
    # the ARN. URLs cannot contain the ARN.
    member assistant_association_id : ::String, "assistantAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantAssociationId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class GetAssistantAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assistant association.
    member assistant_association : AWS::QConnect::AssistantAssociationData, "assistantAssociation"

    define_shape_methods
  end

  class GetAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    define_shape_methods
  end

  class GetAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the assistant.
    member assistant : AWS::QConnect::AssistantData, "assistant"

    define_shape_methods
  end

  class GetContentAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # **Required.**
    # The identifier of the content association. Can be either the ID or the
    # ARN. URLs cannot contain the ARN.
    member content_association_id : ::String, "contentAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentAssociationId"}

    define_shape_methods
  end

  class GetContentAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association between Amazon Q in Connect content and another
    # resource.
    member content_association : AWS::QConnect::ContentAssociationData, "contentAssociation"

    define_shape_methods
  end

  class GetContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content.
    member content : AWS::QConnect::ContentData, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetContentSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetContentSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content summary.
    member content_summary : AWS::QConnect::ContentSummary, "contentSummary"

    define_shape_methods
  end

  class GetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the import job to retrieve.
    member import_job_id : ::String, "importJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "importJobId"}

    # **Required.**
    # The identifier of the knowledge base that the import job belongs to.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import job.
    member import_job : AWS::QConnect::ImportJobData, "importJob"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The knowledge base.
    member knowledge_base : AWS::QConnect::KnowledgeBaseData, "knowledgeBase"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template.
    member message_template : AWS::QConnect::ExtendedMessageTemplateData, "messageTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetNextMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The token for the next message. Use the value returned in the
    # SendMessage or previous response in the next request to retrieve the
    # next message.
    member next_message_token : ::String, "nextMessageToken", ignore_serialize: true, required: true, http: {location: :query, wire: "nextMessageToken"}

    define_shape_methods
  end

  class GetNextMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of message response.
    member type_ : (AWS::QConnect::MessageType | ::String), "type", converter: AWS::QConnect::Converters::MessageType, required: true

    # **Required.**
    # The message response to the requested message.
    member response : AWS::QConnect::MessageOutput, "response", required: true

    # **Required.**
    # The identifier of the submitted message.
    member request_message_id : ::String, "requestMessageId", required: true

    # **Required.**
    # The state of current conversation.
    member conversation_state : AWS::QConnect::ConversationState, "conversationState", required: true

    # The token for the next message.
    member next_message_token : ::String, "nextMessageToken"

    # The conversation data stored on an Amazon Q in Connect Session.
    member conversation_session_data : ::Array(AWS::QConnect::RuntimeSessionData), "conversationSessionData"

    # Indicates whether the chunked response has been terminated.
    member chunked_response_terminated : ::Bool, "chunkedResponseTerminated"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", response="
      io << "[REDACTED]"
      io << ", request_message_id="
      @request_message_id.inspect(io)
      io << ", conversation_state="
      @conversation_state.inspect(io)
      io << ", next_message_token="
      @next_message_token.inspect(io)
      io << ", conversation_session_data="
      io << "[REDACTED]"
      io << ", chunked_response_terminated="
      @chunked_response_terminated.inspect(io)
      io << ">"
    end
  end

  class GetQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "quickResponseId"}

    # **Required.**
    # The identifier of the knowledge base. This should be a QUICK_RESPONSES
    # type knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quick response.
    member quick_response : AWS::QConnect::QuickResponseData, "quickResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The duration (in seconds) for which the call waits for a
    # recommendation to be made available before returning. If a
    # recommendation is available, the call returns sooner than
    # `WaitTimeSeconds`. If no messages are available and the wait time
    # expires, the call returns successfully with an empty list.
    member wait_time_seconds : ::Int32, "waitTimeSeconds", ignore_serialize: true, http: {location: :query, wire: "waitTimeSeconds"}

    # The token for the next set of chunks. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # chunks.
    member next_chunk_token : ::String, "nextChunkToken", ignore_serialize: true, http: {location: :query, wire: "nextChunkToken"}

    # The type of recommendation being requested.
    member recommendation_type : (AWS::QConnect::RecommendationType | ::String), "recommendationType", converter: AWS::QConnect::Converters::RecommendationType, ignore_serialize: true, http: {location: :query, wire: "recommendationType"}

    define_shape_methods
  end

  class GetRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommendations.
    member recommendations : ::Array(AWS::QConnect::RecommendationData), "recommendations", required: true

    # The triggers corresponding to recommendations.
    member triggers : ::Array(AWS::QConnect::RecommendationTrigger), "triggers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendations="
      io << "[REDACTED]"
      io << ", triggers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session.
    member session : AWS::QConnect::SessionData, "session"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::GlobalResiliencyStatus, GlobalResiliencyStatus,
    {Supported, "SUPPORTED", ""},
    {Unsupported, "UNSUPPORTED", ""},
  )

  # The configuration information of the grouping of Amazon Q in Connect
  # users.
  class GroupingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria used for grouping Amazon Q in Connect users.
    #
    # The following is the list of supported criteria values.
    #
    # - `RoutingProfileArn`: Grouping the users by their [Amazon Connect
    #   routing profile
    #   ARN](https://docs.aws.amazon.com/connect/latest/APIReference/API_RoutingProfile.html).
    #   User should have
    #   [SearchRoutingProfile](https://docs.aws.amazon.com/connect/latest/APIReference/API_SearchRoutingProfiles.html)
    #   and
    #   [DescribeRoutingProfile](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeRoutingProfile.html)
    #   permissions when setting criteria to this value.
    member criteria : ::String, "criteria"

    # The list of values that define different groups of Amazon Q in Connect
    # users.
    #
    # - When setting `criteria` to `RoutingProfileArn`, you need to provide
    #   a list of ARNs of [Connect Customer routing
    #   profiles](https://docs.aws.amazon.com/connect/latest/APIReference/API_RoutingProfile.html)
    #   as values of this parameter.
    member values : ::Array(::String), "values"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " criteria="
      io << "[REDACTED]"
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The outcome of a guardrail assessment.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailAction, GuardrailAction,
    {None, "NONE", ""},
    {Blocked, "BLOCKED", ""},
    {Masked, "MASKED", ""},
  )

  # Contains filter strengths for harmful content. AI Guardrail's support
  # the following content filters to detect and filter harmful user inputs
  # and FM-generated outputs.
  #
  # - **Hate**: Describes input prompts and model responses that
  #   discriminate, criticize, insult, denounce, or dehumanize a person or
  #   group on the basis of an identity (such as race, ethnicity, gender,
  #   religion, sexual orientation, ability, and national origin).
  # - **Insults**: Describes input prompts and model responses that includes
  #   demeaning, humiliating, mocking, insulting, or belittling language.
  #   This type of language is also labeled as bullying.
  # - **Sexual**: Describes input prompts and model responses that indicates
  #   sexual interest, activity, or arousal using direct or indirect
  #   references to body parts, physical traits, or sex.
  # - **Violence**: Describes input prompts and model responses that
  #   includes glorification of, or threats to inflict physical pain, hurt,
  #   or injury toward a person, group, or thing.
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
  class GuardrailContentFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The harmful category that the content filter is applied to.
    member type_ : (AWS::QConnect::GuardrailContentFilterType | ::String), "type", converter: AWS::QConnect::Converters::GuardrailContentFilterType, required: true

    # **Required.**
    # The strength of the content filter to apply to prompts. As you
    # increase the filter strength, the likelihood of filtering harmful
    # content increases and the probability of seeing harmful content in
    # your application reduces.
    member input_strength : (AWS::QConnect::GuardrailFilterStrength | ::String), "inputStrength", converter: AWS::QConnect::Converters::GuardrailFilterStrength, required: true

    # **Required.**
    # The strength of the content filter to apply to model responses. As you
    # increase the filter strength, the likelihood of filtering harmful
    # content increases and the probability of seeing harmful content in
    # your application reduces.
    member output_strength : (AWS::QConnect::GuardrailFilterStrength | ::String), "outputStrength", converter: AWS::QConnect::Converters::GuardrailFilterStrength, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", input_strength="
      io << "[REDACTED]"
      io << ", output_strength="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Type of text to text filter in content policy
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailContentFilterType, GuardrailContentFilterType,
    {Sexual, "SEXUAL", ""},
    {Violence, "VIOLENCE", ""},
    {Hate, "HATE", ""},
    {Insults, "INSULTS", ""},
    {Misconduct, "MISCONDUCT", ""},
    {PromptAttack, "PROMPT_ATTACK", ""},
  )

  # The filter configuration details for the AI Guardrail's contextual
  # grounding filter.
  class GuardrailContextualGroundingFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter type for the AI Guardrail's contextual grounding filter.
    member type_ : (AWS::QConnect::GuardrailContextualGroundingFilterType | ::String), "type", converter: AWS::QConnect::Converters::GuardrailContextualGroundingFilterType, required: true

    # **Required.**
    # The threshold details for the AI Guardrail's contextual grounding
    # filter.
    member threshold : ::Float64, "threshold", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", threshold="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Type of contextual grounding filter
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailContextualGroundingFilterType, GuardrailContextualGroundingFilterType,
    {Grounding, "GROUNDING", ""},
    {Relevance, "RELEVANCE", ""},
  )

  # Strength for filters
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailFilterStrength, GuardrailFilterStrength,
    {None, "NONE", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # The managed word list to configure for the AI Guardrail.
  class GuardrailManagedWordsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The managed word type to configure for the AI Guardrail.
    member type_ : (AWS::QConnect::GuardrailManagedWordsType | ::String), "type", converter: AWS::QConnect::Converters::GuardrailManagedWordsType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for managed words.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailManagedWordsType, GuardrailManagedWordsType,
    {Profanity, "PROFANITY", ""},
  )

  # The PII entity to configure for the AI Guardrail.
  class GuardrailPiiEntityConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configure AI Guardrail type when the PII entity is detected.
    #
    # The following PIIs are used to block or mask sensitive information:
    #
    # - **General** **ADDRESS** A physical address, such as "100 Main
    #   Street, Anytown, USA" or "Suite #12, Building 123". An address can
    #   include information such as the street, building, location, city,
    #   state, country, county, zip code, precinct, and neighborhood.
    # - **AGE** An individual's age, including the quantity and unit of
    #   time. For example, in the phrase "I am 40 years old," Guarrails
    #   recognizes "40 years" as an age.
    # - **NAME** An individual's name. This entity type does not include
    #   titles, such as Dr., Mr., Mrs., or Miss. AI Guardrail doesn't apply
    #   this entity type to names that are part of organizations or
    #   addresses. For example, AI Guardrail recognizes the "John Doe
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
    #   formatted as *month/year* or *MM/YY*. AI Guardrail recognizes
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
    #   validated through a simple check-digit process called the Luhn
    #   algorithm. For more information, see [Luhn
    #   algorithm](https://www.wikipedia.org/wiki/Luhn_algorithm) on the
    #   Wikipedia website.
    #
    # **UK Specific**
    #
    # - **UK_NATIONAL_HEALTH_SERVICE_NUMBER** A UK National Health Service
    #   Number is a 10-17 digit number, such as *485 555 3456*. The current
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
    #   patterns for an AI Guardrail to recognize and act upon such as
    #   serial number, booking ID etc..
    member type_ : (AWS::QConnect::GuardrailPiiEntityType | ::String), "type", converter: AWS::QConnect::Converters::GuardrailPiiEntityType, required: true

    # **Required.**
    # Configure AI Guardrail's action when the PII entity is detected.
    member action : (AWS::QConnect::GuardrailSensitiveInformationAction | ::String), "action", converter: AWS::QConnect::Converters::GuardrailSensitiveInformationAction, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The currently supported PII entities
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailPiiEntityType, GuardrailPiiEntityType,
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

  # Per-policy guardrail assessment result. Captures which policy triggered,
  # its outcome, and a policy-specific detail string.
  class GuardrailPolicyResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of guardrail policy that was evaluated.
    member policy_type : (AWS::QConnect::GuardrailPolicyType | ::String), "policyType", converter: AWS::QConnect::Converters::GuardrailPolicyType, required: true

    # **Required.**
    # Outcome of this specific policy.
    member action : (AWS::QConnect::GuardrailAction | ::String), "action", converter: AWS::QConnect::Converters::GuardrailAction, required: true

    # Policy-specific detail.
    member details : ::String, "details"

    define_shape_methods
  end

  # Classification of a guardrail policy.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailPolicyType, GuardrailPolicyType,
    {ContentFilter, "CONTENT_FILTER", ""},
    {Topic, "TOPIC", ""},
    {Word, "WORD", ""},
    {SensitiveInformationPii, "SENSITIVE_INFORMATION_PII", ""},
    {SensitiveInformationRegex, "SENSITIVE_INFORMATION_REGEX", ""},
    {ContextualGrounding, "CONTEXTUAL_GROUNDING", ""},
  )

  # The regular expression to configure for the AI Guardrail.
  class GuardrailRegexConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the regular expression to configure for the AI Guardrail.
    member name : ::String, "name", required: true

    # **Required.**
    # The regular expression pattern to configure for the AI Guardrail.
    member pattern : ::String, "pattern", required: true

    # **Required.**
    # The AI Guardrail action to configure when matching regular expression
    # is detected.
    member action : (AWS::QConnect::GuardrailSensitiveInformationAction | ::String), "action", converter: AWS::QConnect::Converters::GuardrailSensitiveInformationAction, required: true

    # The description of the regular expression to configure for the AI
    # Guardrail.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", pattern="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Options for sensitive information action.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailSensitiveInformationAction, GuardrailSensitiveInformationAction,
    {Block, "BLOCK", ""},
    {Anonymize, "ANONYMIZE", ""},
  )

  # Content source for a guardrail assessment.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailSource, GuardrailSource,
    {Input, "INPUT", ""},
    {Output, "OUTPUT", ""},
  )

  # Details about topics for the AI Guardrail to identify and deny.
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
    member type_ : (AWS::QConnect::GuardrailTopicType | ::String), "type", converter: AWS::QConnect::Converters::GuardrailTopicType, required: true

    # A list of prompts, each of which is an example of a prompt that can be
    # categorized as belonging to the topic.
    member examples : ::Array(::String), "examples"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", definition="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", examples="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Type of topic in a policy
  ::AWS::Core.define_aws_enum(::AWS::QConnect::GuardrailTopicType, GuardrailTopicType,
    {Deny, "DENY", ""},
  )

  # A word to configure for the AI Guardrail.
  class GuardrailWordConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Text of the word configured for the AI Guardrail to block.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A collaborator agent configuration in which the Orchestration AI Agent
  # transfers control of the conversation to the collaborator agent.
  class HandoffAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The collaborator agent to hand off to.
    member agent_target : AWS::QConnect::AgentTarget::Type, "agentTarget", converter: AWS::QConnect::AgentTarget, required: true

    # The instruction that tells the Orchestration AI Agent when and how to
    # hand off to this collaborator agent.
    member instruction : AWS::QConnect::MultiAgentInstruction, "instruction"

    # Specifies whether the caller's audio is streamed directly to the
    # collaborator agent and the collaborator's audio response is played
    # back during the handoff. This applies only to voice handoffs.
    member audio_streaming_enabled : ::Bool, "audioStreamingEnabled"

    # Specifies whether the conversation is handed off to this collaborator
    # agent immediately on the first turn, without any orchestration
    # reasoning. At most one handoff in an AI Agent's configuration can set
    # this to `true`.
    member immediate_handoff : ::Bool, "immediateHandoff"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_target="
      @agent_target.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", audio_streaming_enabled="
      @audio_streaming_enabled.inspect(io)
      io << ", immediate_handoff="
      @immediate_handoff.inspect(io)
      io << ">"
    end
  end

  # Settings for hierarchical document chunking for a data source.
  # Hierarchical chunking splits documents into layers of chunks where the
  # first layer contains large chunks, and the second layer contains smaller
  # chunks derived from the first layer.
  class HierarchicalChunkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Token settings for each layer.
    member level_configurations : ::Array(AWS::QConnect::HierarchicalChunkingLevelConfiguration), "levelConfigurations", required: true

    # **Required.**
    # The number of tokens to repeat across chunks in the same layer.
    member overlap_tokens : ::Int32, "overlapTokens", required: true

    define_shape_methods
  end

  # Token settings for each layer.
  class HierarchicalChunkingLevelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of tokens that a chunk can contain in this layer.
    member max_tokens : ::Int32, "maxTokens", required: true

    define_shape_methods
  end

  # Offset specification to describe highlighting of document excerpts for
  # rendering search results and recommendations.
  class Highlight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The offset for the start of the highlight.
    member begin_offset_inclusive : ::Int32, "beginOffsetInclusive", default: 0

    # The offset for the end of the highlight.
    member end_offset_exclusive : ::Int32, "endOffsetExclusive", default: 0

    define_shape_methods
  end

  # Summary information about the import job.
  class ImportJobData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the import job.
    member import_job_id : ::String, "importJobId", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The type of the import job.
    member import_job_type : (AWS::QConnect::ImportJobType | ::String), "importJobType", converter: AWS::QConnect::Converters::ImportJobType, required: true

    # **Required.**
    # The status of the import job.
    member status : (AWS::QConnect::ImportJobStatus | ::String), "status", converter: AWS::QConnect::Converters::ImportJobStatus, required: true

    # **Required.**
    # The download link to the resource file that is uploaded to the import
    # job.
    member url : ::String, "url", required: true

    # **Required.**
    # The expiration time of the URL as an epoch timestamp.
    member url_expiry : ::Time, "urlExpiry", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the import job was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the import job data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The link to download the information of resource data that failed to
    # be imported.
    member failed_record_report : ::String, "failedRecordReport"

    # The metadata fields of the imported Amazon Q in Connect resources.
    member metadata : ::Hash(::String, ::String), "metadata"

    member external_source_configuration : AWS::QConnect::ExternalSourceConfiguration, "externalSourceConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_job_id="
      @import_job_id.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", upload_id="
      @upload_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", import_job_type="
      @import_job_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", url_expiry="
      @url_expiry.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", failed_record_report="
      io << "[REDACTED]"
      io << ", metadata="
      @metadata.inspect(io)
      io << ", external_source_configuration="
      @external_source_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ImportJobStatus, ImportJobStatus,
    {StartInProgress, "START_IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Complete, "COMPLETE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about the import job.
  class ImportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the import job.
    member import_job_id : ::String, "importJobId", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The type of import job.
    member import_job_type : (AWS::QConnect::ImportJobType | ::String), "importJobType", converter: AWS::QConnect::Converters::ImportJobType, required: true

    # **Required.**
    # The status of the import job.
    member status : (AWS::QConnect::ImportJobStatus | ::String), "status", converter: AWS::QConnect::Converters::ImportJobStatus, required: true

    # **Required.**
    # The timestamp when the import job was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the import job was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The metadata fields of the imported Amazon Q in Connect resources.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The configuration information of the external source that the resource
    # data are imported from.
    member external_source_configuration : AWS::QConnect::ExternalSourceConfiguration, "externalSourceConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ImportJobType, ImportJobType,
    {QuickResponses, "QUICK_RESPONSES", ""},
  )

  # Details about the detected intent.
  class IntentDetectedDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detected intent.
    member intent : ::String, "intent", required: true

    # **Required.**
    # The identifier of the detected intent.
    member intent_id : ::String, "intentId", required: true

    # The relevance level of the detected intent.
    member relevance_level : (AWS::QConnect::RelevanceLevel | ::String), "relevanceLevel", converter: AWS::QConnect::Converters::RelevanceLevel

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " intent="
      io << "[REDACTED]"
      io << ", intent_id="
      @intent_id.inspect(io)
      io << ", relevance_level="
      @relevance_level.inspect(io)
      io << ">"
    end
  end

  # Information about the Amazon Q intent.
  class IntentInputData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q intent.
    member intent_id : ::String, "intentId", required: true

    define_shape_methods
  end

  # How an orchestrator agent engaged a collaborator agent.
  #
  # - `DELEGATE` indicates that the orchestrator invoked the collaborator
  #   agent and retained control of the conversation, resuming when the
  #   collaborator returns.
  # - `HANDOFF` indicates that the orchestrator transferred control of the
  #   conversation to the collaborator agent.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::InteractionMode, InteractionMode,
    {Delegate, "DELEGATE", ""},
    {Handoff, "HANDOFF", ""},
  )

  # The data of the configuration for a `KNOWLEDGE_BASE` type Amazon Q in
  # Connect Assistant Association.
  class KnowledgeBaseAssociationConfigurationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member content_tag_filter : AWS::QConnect::TagFilter::Type, "contentTagFilter", converter: AWS::QConnect::TagFilter

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    # The search type to be used against the Knowledge Base for this
    # request. The values can be `SEMANTIC` which uses vector embeddings or
    # `HYBRID` which use vector embeddings and raw text
    member override_knowledge_base_search_type : (AWS::QConnect::KnowledgeBaseSearchType | ::String), "overrideKnowledgeBaseSearchType", converter: AWS::QConnect::Converters::KnowledgeBaseSearchType

    define_shape_methods
  end

  # Association information about the knowledge base.
  class KnowledgeBaseAssociationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId"

    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn"

    define_shape_methods
  end

  # Information about the knowledge base.
  class KnowledgeBaseData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of knowledge base.
    member knowledge_base_type : (AWS::QConnect::KnowledgeBaseType | ::String), "knowledgeBaseType", converter: AWS::QConnect::Converters::KnowledgeBaseType, required: true

    # **Required.**
    # The status of the knowledge base.
    member status : (AWS::QConnect::KnowledgeBaseStatus | ::String), "status", converter: AWS::QConnect::Converters::KnowledgeBaseStatus, required: true

    # An epoch timestamp indicating the most recent content modification
    # inside the knowledge base. If no content exists in a knowledge base,
    # this value is unset.
    member last_content_modification_time : ::Time, "lastContentModificationTime", converter: AWS::JSON::EpochSecondsConverter

    # Contains details about how to ingest the documents in a data source.
    member vector_ingestion_configuration : AWS::QConnect::VectorIngestionConfiguration, "vectorIngestionConfiguration"

    # Source configuration information about the knowledge base.
    member source_configuration : AWS::QConnect::SourceConfiguration::Type, "sourceConfiguration", converter: AWS::QConnect::SourceConfiguration

    # Information about how to render the content.
    member rendering_configuration : AWS::QConnect::RenderingConfiguration, "renderingConfiguration"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:Decrypt`, and `kms:GenerateDataKey*`
    # permissions to the IAM identity using the key to invoke Amazon Q in
    # Connect.
    #
    # For more information about setting up a customer managed key for
    # Amazon Q in Connect, see [Enable Amazon Q in Connect for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-q.html).
    member server_side_encryption_configuration : AWS::QConnect::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The description.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # Status of ingestion on data source.
    member ingestion_status : (AWS::QConnect::SyncStatus | ::String), "ingestionStatus", converter: AWS::QConnect::Converters::SyncStatus

    # List of failure reasons on ingestion per file.
    member ingestion_failure_reasons : ::Array(::String), "ingestionFailureReasons"

    # The timestamp when the knowledge base was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the knowledge base was last
    # modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", knowledge_base_type="
      @knowledge_base_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", last_content_modification_time="
      @last_content_modification_time.inspect(io)
      io << ", vector_ingestion_configuration="
      @vector_ingestion_configuration.inspect(io)
      io << ", source_configuration="
      io << "[REDACTED]"
      io << ", rendering_configuration="
      @rendering_configuration.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", ingestion_status="
      @ingestion_status.inspect(io)
      io << ", ingestion_failure_reasons="
      @ingestion_failure_reasons.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::KnowledgeBaseSearchType, KnowledgeBaseSearchType,
    {Hybrid, "HYBRID", ""},
    {Semantic, "SEMANTIC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::KnowledgeBaseStatus, KnowledgeBaseStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about the knowledge base.
  class KnowledgeBaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of knowledge base.
    member knowledge_base_type : (AWS::QConnect::KnowledgeBaseType | ::String), "knowledgeBaseType", converter: AWS::QConnect::Converters::KnowledgeBaseType, required: true

    # **Required.**
    # The status of the knowledge base summary.
    member status : (AWS::QConnect::KnowledgeBaseStatus | ::String), "status", converter: AWS::QConnect::Converters::KnowledgeBaseStatus, required: true

    # Configuration information about the external data source.
    member source_configuration : AWS::QConnect::SourceConfiguration::Type, "sourceConfiguration", converter: AWS::QConnect::SourceConfiguration

    # Contains details about how to ingest the documents in a data source.
    member vector_ingestion_configuration : AWS::QConnect::VectorIngestionConfiguration, "vectorIngestionConfiguration"

    # Information about how to render the content.
    member rendering_configuration : AWS::QConnect::RenderingConfiguration, "renderingConfiguration"

    # The configuration information for the customer managed key used for
    # encryption.
    #
    # This KMS key must have a policy that allows `kms:CreateGrant`,
    # `kms:DescribeKey`, `kms:Decrypt`, and `kms:GenerateDataKey*`
    # permissions to the IAM identity using the key to invoke Amazon Q in
    # Connect.
    #
    # For more information about setting up a customer managed key for
    # Amazon Q in Connect, see [Enable Amazon Q in Connect for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-q.html).
    member server_side_encryption_configuration : AWS::QConnect::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # The description of the knowledge base.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The timestamp when the knowledge base was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the knowledge base was last
    # modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", knowledge_base_type="
      @knowledge_base_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", source_configuration="
      io << "[REDACTED]"
      io << ", vector_ingestion_configuration="
      @vector_ingestion_configuration.inspect(io)
      io << ", rendering_configuration="
      @rendering_configuration.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::KnowledgeBaseType, KnowledgeBaseType,
    {External, "EXTERNAL", ""},
    {Custom, "CUSTOM", ""},
    {QuickResponses, "QUICK_RESPONSES", ""},
    {MessageTemplates, "MESSAGE_TEMPLATES", ""},
    {Managed, "MANAGED", ""},
  )

  # A knowledge source that provides content for recommendations.
  module KnowledgeSource
    module Readers
      define_variant_readers(
        {as_assistant_association_ids, Variants::AssistantAssociationIds, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The list of assistant association identifiers for the knowledge
      # source.
      class AssistantAssociationIds
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_assistant_association_ids, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AssistantAssociationIds | Unknown

    define_variant_factories(
      {assistant_association_ids, AssistantAssociationIds, ::Array(::String)},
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
                 when "assistantAssociationIds" then Variants::AssistantAssociationIds.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "KnowledgeSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "KnowledgeSource",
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
              in Variants::AssistantAssociationIds then "assistantAssociationIds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::KnowledgeSource::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::KnowledgeSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::KnowledgeSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::KnowledgeSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::KnowledgeSource.to_json(__v, json) } }
        end
      end
    end
  end

  class ListAIAgentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Agent for which versions
    # are to be listed.
    member ai_agent_id : ::String, "aiAgentId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiAgentId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The origin of the AI Agent versions to be listed. `SYSTEM` for a
    # default AI Agent created by Q in Connect or `CUSTOMER` for an AI Agent
    # created by calling AI Agent creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin, ignore_serialize: true, http: {location: :query, wire: "origin"}

    define_shape_methods
  end

  class ListAIAgentVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries of AI Agent versions.
    member ai_agent_version_summaries : ::Array(AWS::QConnect::AIAgentVersionSummary), "aiAgentVersionSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_agent_version_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAIAgentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The origin of the AI Agents to be listed. `SYSTEM` for a default AI
    # Agent created by Q in Connect or `CUSTOMER` for an AI Agent created by
    # calling AI Agent creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin, ignore_serialize: true, http: {location: :query, wire: "origin"}

    define_shape_methods
  end

  class ListAIAgentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries of AI Agents.
    member ai_agent_summaries : ::Array(AWS::QConnect::AIAgentSummary), "aiAgentSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_agent_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAIGuardrailVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail for which
    # versions are to be listed.
    member ai_guardrail_id : ::String, "aiGuardrailId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiGuardrailId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAIGuardrailVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries of the AI Guardrail versions.
    member ai_guardrail_version_summaries : ::Array(AWS::QConnect::AIGuardrailVersionSummary), "aiGuardrailVersionSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_guardrail_version_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAIGuardrailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAIGuardrailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries of the AI Guardrails.
    member ai_guardrail_summaries : ::Array(AWS::QConnect::AIGuardrailSummary), "aiGuardrailSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_guardrail_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAIPromptVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI prompt for which versions
    # are to be listed.
    member ai_prompt_id : ::String, "aiPromptId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiPromptId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The origin of the AI Prompt versions to be listed. `SYSTEM` for a
    # default AI Agent created by Q in Connect or `CUSTOMER` for an AI Agent
    # created by calling AI Agent creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin, ignore_serialize: true, http: {location: :query, wire: "origin"}

    define_shape_methods
  end

  class ListAIPromptVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries of the AI Prompt versions.
    member ai_prompt_version_summaries : ::Array(AWS::QConnect::AIPromptVersionSummary), "aiPromptVersionSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAIPromptsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The origin of the AI Prompts to be listed. `SYSTEM` for a default AI
    # Agent created by Q in Connect or `CUSTOMER` for an AI Agent created by
    # calling AI Agent creation APIs.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin, ignore_serialize: true, http: {location: :query, wire: "origin"}

    define_shape_methods
  end

  class ListAIPromptsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries of the AI Prompts.
    member ai_prompt_summaries : ::Array(AWS::QConnect::AIPromptSummary), "aiPromptSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssistantAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssistantAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about assistant associations.
    member assistant_association_summaries : ::Array(AWS::QConnect::AssistantAssociationSummary), "assistantAssociationSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssistantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAssistantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the assistants.
    member assistant_summaries : ::Array(AWS::QConnect::AssistantSummary), "assistantSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContentAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    define_shape_methods
  end

  class ListContentAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about content associations.
    member content_association_summaries : ::Array(AWS::QConnect::ContentAssociationSummary), "contentAssociationSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListContentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the content.
    member content_summaries : ::Array(AWS::QConnect::ContentSummary), "contentSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class ListImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the import jobs.
    member import_job_summaries : ::Array(AWS::QConnect::ImportJobSummary), "importJobSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKnowledgeBasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListKnowledgeBasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the knowledge bases.
    member knowledge_base_summaries : ::Array(AWS::QConnect::KnowledgeBaseSummary), "knowledgeBaseSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMessageTemplateVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMessageTemplateVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the versions of a message template.
    member message_template_version_summaries : ::Array(AWS::QConnect::MessageTemplateVersionSummary), "messageTemplateVersionSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template_version_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMessageTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class ListMessageTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the message template.
    member message_template_summaries : ::Array(AWS::QConnect::MessageTemplateSummary), "messageTemplateSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The filter criteria for listing messages.
    member filter : (AWS::QConnect::MessageFilterType | ::String), "filter", converter: AWS::QConnect::Converters::MessageFilterType, ignore_serialize: true, http: {location: :query, wire: "filter"}

    define_shape_methods
  end

  class ListMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message information.
    member messages : ::Array(AWS::QConnect::MessageOutput), "messages", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN. The assistant's region
    # determines which models are available.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # The type of the AI Prompt to filter models by. When specified, only
    # models that support the given AI Prompt type are returned.
    member ai_prompt_type : (AWS::QConnect::AIPromptType | ::String), "aiPromptType", converter: AWS::QConnect::Converters::AIPromptType, ignore_serialize: true, http: {location: :query, wire: "aiPromptType"}

    # The lifecycle status of models to filter by. When specified, only
    # models with the given lifecycle status are returned.
    member model_lifecycle : (AWS::QConnect::ModelLifecycle | ::String), "modelLifecycle", converter: AWS::QConnect::Converters::ModelLifecycle, ignore_serialize: true, http: {location: :query, wire: "modelLifecycle"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summaries of the models available to the assistant.
    member model_summaries : ::Array(AWS::QConnect::ModelSummary), "modelSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQuickResponsesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class ListQuickResponsesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the quick responses.
    member quick_response_summaries : ::Array(AWS::QConnect::QuickResponseSummary), "quickResponseSummaries", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSpansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # UUID or ARN of the Connect AI Assistant resource
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # UUID or ARN of the Connect AI Session resource
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # Pagination token for retrieving the next page of results
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Maximum number of spans to return per page
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSpansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Array of span objects for the session
    member spans : ::Array(AWS::QConnect::Span), "spans", required: true

    # Pagination token for retrieving additional results
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " spans="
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
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Source configuration for managed resources.
  module ManagedSourceConfiguration
    module Readers
      define_variant_readers(
        {as_web_crawler_configuration, Variants::WebCrawlerConfiguration, AWS::QConnect::WebCrawlerConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration data for web crawler data source.
      class WebCrawlerConfiguration
        getter value : AWS::QConnect::WebCrawlerConfiguration

        def initialize(@value : AWS::QConnect::WebCrawlerConfiguration)
        end

        include Readers
        override_variant_reader(as_web_crawler_configuration, AWS::QConnect::WebCrawlerConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::WebCrawlerConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::WebCrawlerConfiguration | Unknown

    define_variant_factories(
      {web_crawler_configuration, WebCrawlerConfiguration, AWS::QConnect::WebCrawlerConfiguration},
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
                 when "webCrawlerConfiguration" then Variants::WebCrawlerConfiguration.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ManagedSourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ManagedSourceConfiguration",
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
              in Variants::WebCrawlerConfiguration then "webCrawlerConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::ManagedSourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::ManagedSourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::ManagedSourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::ManagedSourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::ManagedSourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration for the `MANUAL_SEARCH` AI Agent type.
  class ManualSearchAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AI Prompt identifier for the Answer Generation prompt used by the
    # MANUAL_SEARCH AI Agent.
    member answer_generation_ai_prompt_id : ::String, "answerGenerationAIPromptId"

    # The AI Guardrail identifier for the Answer Generation guardrail used
    # by the MANUAL_SEARCH AI Agent.
    member answer_generation_ai_guardrail_id : ::String, "answerGenerationAIGuardrailId"

    # The association configurations for overriding behavior on this AI
    # Agent.
    member association_configurations : ::Array(AWS::QConnect::AssociationConfiguration), "associationConfigurations"

    # The locale to which specifies the language and region settings that
    # determine the response language for
    # [QueryAssistant](https://docs.aws.amazon.com/connect/latest/APIReference/API_amazon-q-connect_QueryAssistant.html).
    #
    # **Note:**
    #
    # For more information on supported locales, see [Language support for
    # Amazon Q in
    # Connect](https://docs.aws.amazon.com/connect/latest/adminguide/supported-languages.html#qic-notes-languages).
    member locale : ::String, "locale"

    define_shape_methods
  end

  # The configuration for a
  # [SendMessage](https://docs.aws.amazon.com/connect/latest/APIReference/API_amazon-q-connect_SendMessage.html)
  # request.
  class MessageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Generates a filler response when tool selection is `QUESTION`.
    member generate_filler_message : ::Bool, "generateFillerMessage"

    # Configuration for generating chunked messages.
    member generate_chunked_message : ::Bool, "generateChunkedMessage"

    define_shape_methods
  end

  # The message data.
  module MessageData
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::QConnect::TextMessage},
        {as_tool_use_result, Variants::ToolUseResult, AWS::QConnect::ToolUseResultData},
        {as_data, Variants::Data, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The message data in text type.
      class Text
        getter value : AWS::QConnect::TextMessage

        def initialize(@value : AWS::QConnect::TextMessage)
        end

        include Readers
        override_variant_reader(as_text, AWS::QConnect::TextMessage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::TextMessage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of tool usage in the message.
      class ToolUseResult
        getter value : AWS::QConnect::ToolUseResultData

        def initialize(@value : AWS::QConnect::ToolUseResultData)
        end

        include Readers
        override_variant_reader(as_tool_use_result, AWS::QConnect::ToolUseResultData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ToolUseResultData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The message data as a structured JSON document. This is the payload
      # for a message of type `DATA`, and must be a JSON object at the root
      # level.
      class Data
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_data, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ToolUseResult | Variants::Data | Unknown

    define_variant_factories(
      {text, Text, AWS::QConnect::TextMessage},
      {tool_use_result, ToolUseResult, AWS::QConnect::ToolUseResultData},
      {data, Data, ::AWS::Document},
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
                 when "text"          then Variants::Text.new(pull)
                 when "toolUseResult" then Variants::ToolUseResult.new(pull)
                 when "data"          then Variants::Data.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MessageData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MessageData",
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
              in Variants::Text          then "text"
              in Variants::ToolUseResult then "toolUseResult"
              in Variants::Data          then "data"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::MessageData::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::MessageData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::MessageData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::MessageData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::MessageData.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::MessageFilterType, MessageFilterType,
    {All, "ALL", ""},
    {TextOnly, "TEXT_ONLY", ""},
  )

  # The message input.
  class MessageInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The message input value.
    member value : AWS::QConnect::MessageData::Type, "value", converter: AWS::QConnect::MessageData, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The message output.
  class MessageOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of a message data.
    member value : AWS::QConnect::MessageData::Type, "value", converter: AWS::QConnect::MessageData, required: true

    # **Required.**
    # The identifier of a message.
    member message_id : ::String, "messageId", required: true

    # **Required.**
    # The participant of a message.
    member participant : (AWS::QConnect::Participant | ::String), "participant", converter: AWS::QConnect::Converters::Participant, required: true

    # **Required.**
    # The timestamp of a message.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", message_id="
      @message_id.inspect(io)
      io << ", participant="
      @participant.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ">"
    end
  end

  # Information about the message template attachment.
  class MessageTemplateAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The presentation information for the attachment file.
    member content_disposition : (AWS::QConnect::ContentDisposition | ::String), "contentDisposition", converter: AWS::QConnect::Converters::ContentDisposition, required: true

    # **Required.**
    # The name of the attachment file being uploaded. The name should
    # include the file extension.
    member name : ::String, "name", required: true

    # **Required.**
    # The timestamp when the attachment file was uploaded.
    member uploaded_time : ::Time, "uploadedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A pre-signed Amazon S3 URL that can be used to download the attachment
    # file.
    member url : ::String, "url", required: true

    # **Required.**
    # The expiration time of the pre-signed Amazon S3 URL.
    member url_expiry : ::Time, "urlExpiry", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the attachment file.
    member attachment_id : ::String, "attachmentId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_disposition="
      @content_disposition.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", uploaded_time="
      @uploaded_time.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", url_expiry="
      @url_expiry.inspect(io)
      io << ", attachment_id="
      @attachment_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::MessageTemplateAttributeType, MessageTemplateAttributeType,
    {System, "SYSTEM", ""},
    {Agent, "AGENT", ""},
    {CustomerProfile, "CUSTOMER_PROFILE", ""},
    {Custom, "CUSTOM", ""},
    {Case, "CASE", ""},
  )

  # The attributes that are used with the message template.
  class MessageTemplateAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The system attributes that are used with the message template.
    member system_attributes : AWS::QConnect::SystemAttributes, "systemAttributes"

    # The agent attributes that are used with the message template.
    member agent_attributes : AWS::QConnect::AgentAttributes, "agentAttributes"

    # The customer profile attributes that are used with the message
    # template.
    member customer_profile_attributes : AWS::QConnect::CustomerProfileAttributes, "customerProfileAttributes"

    # The custom attributes that are used with the message template.
    member custom_attributes : ::Hash(::String, ::String), "customAttributes"

    # The case attributes that are used with the message template.
    member case_attributes : ::Hash(::String, ::String), "caseAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " system_attributes="
      io << "[REDACTED]"
      io << ", agent_attributes="
      io << "[REDACTED]"
      io << ", customer_profile_attributes="
      io << "[REDACTED]"
      io << ", custom_attributes="
      io << "[REDACTED]"
      io << ", case_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The container of the message template body.
  module MessageTemplateBodyContentProvider
    module Readers
      define_variant_readers(
        {as_content, Variants::Content, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the message template.
      class Content
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_content, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Content | Unknown

    define_variant_factories(
      {content, Content, ::String},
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
                 when "content" then Variants::Content.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MessageTemplateBodyContentProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MessageTemplateBodyContentProvider",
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
              in Variants::Content then "content"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::MessageTemplateBodyContentProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::MessageTemplateBodyContentProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::MessageTemplateBodyContentProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::MessageTemplateBodyContentProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::MessageTemplateBodyContentProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # The container of message template content.
  module MessageTemplateContentProvider
    module Readers
      define_variant_readers(
        {as_email, Variants::Email, AWS::QConnect::EmailMessageTemplateContent},
        {as_sms, Variants::Sms, AWS::QConnect::SMSMessageTemplateContent},
        {as_whats_app, Variants::WhatsApp, AWS::QConnect::WhatsAppMessageTemplateContent},
        {as_push, Variants::Push, AWS::QConnect::PushMessageTemplateContent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the message template that applies to the email channel
      # subtype.
      class Email
        getter value : AWS::QConnect::EmailMessageTemplateContent

        def initialize(@value : AWS::QConnect::EmailMessageTemplateContent)
        end

        include Readers
        override_variant_reader(as_email, AWS::QConnect::EmailMessageTemplateContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::EmailMessageTemplateContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content of the message template that applies to the SMS channel
      # subtype.
      class Sms
        getter value : AWS::QConnect::SMSMessageTemplateContent

        def initialize(@value : AWS::QConnect::SMSMessageTemplateContent)
        end

        include Readers
        override_variant_reader(as_sms, AWS::QConnect::SMSMessageTemplateContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SMSMessageTemplateContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content of the message template that applies to the WHATSAPP
      # channel subtype.
      class WhatsApp
        getter value : AWS::QConnect::WhatsAppMessageTemplateContent

        def initialize(@value : AWS::QConnect::WhatsAppMessageTemplateContent)
        end

        include Readers
        override_variant_reader(as_whats_app, AWS::QConnect::WhatsAppMessageTemplateContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::WhatsAppMessageTemplateContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Push
        getter value : AWS::QConnect::PushMessageTemplateContent

        def initialize(@value : AWS::QConnect::PushMessageTemplateContent)
        end

        include Readers
        override_variant_reader(as_push, AWS::QConnect::PushMessageTemplateContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::PushMessageTemplateContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Email | Variants::Sms | Variants::WhatsApp | Variants::Push | Unknown

    define_variant_factories(
      {email, Email, AWS::QConnect::EmailMessageTemplateContent},
      {sms, Sms, AWS::QConnect::SMSMessageTemplateContent},
      {whats_app, WhatsApp, AWS::QConnect::WhatsAppMessageTemplateContent},
      {push, Push, AWS::QConnect::PushMessageTemplateContent},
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
                 when "email"    then Variants::Email.new(pull)
                 when "sms"      then Variants::Sms.new(pull)
                 when "whatsApp" then Variants::WhatsApp.new(pull)
                 when "push"     then Variants::Push.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MessageTemplateContentProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MessageTemplateContentProvider",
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
              in Variants::Email    then "email"
              in Variants::Sms      then "sms"
              in Variants::WhatsApp then "whatsApp"
              in Variants::Push     then "push"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::MessageTemplateContentProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::MessageTemplateContentProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::MessageTemplateContentProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::MessageTemplateContentProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::MessageTemplateContentProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # The data of a message template.
  class MessageTemplateData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the message template.
    member message_template_arn : ::String, "messageTemplateArn", required: true

    # **Required.**
    # The identifier of the message template.
    member message_template_id : ::String, "messageTemplateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the message template.
    member name : ::String, "name", required: true

    # **Required.**
    # The channel subtype this message template applies to.
    member channel_subtype : (AWS::QConnect::ChannelSubtype | ::String), "channelSubtype", converter: AWS::QConnect::Converters::ChannelSubtype, required: true

    # **Required.**
    # The timestamp when the message template was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the message template data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the user who last updated the
    # message template data.
    member last_modified_by : ::String, "lastModifiedBy", required: true

    # **Required.**
    # The checksum value of the message template content that is referenced
    # by the `$LATEST` qualifier. It can be returned in
    # `MessageTemplateData` or `ExtendedMessageTemplateData`. It’s
    # calculated by content, language, `defaultAttributes` and `Attachments`
    # of the message template.
    member message_template_content_sha256 : ::String, "messageTemplateContentSha256", required: true

    # The channel of the message template.
    member channel : ::String, "channel"

    # The content of the message template.
    member content : AWS::QConnect::MessageTemplateContentProvider::Type, "content", converter: AWS::QConnect::MessageTemplateContentProvider

    # The description of the message template.
    member description : ::String, "description"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # The source configuration summary of the message template.
    member source_configuration_summary : AWS::QConnect::MessageTemplateSourceConfigurationSummary::Type, "sourceConfigurationSummary", converter: AWS::QConnect::MessageTemplateSourceConfigurationSummary

    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # An object that specifies the default values to use for variables in
    # the message template. This object contains different categories of
    # key-value pairs. Each key defines a variable or placeholder in the
    # message template. The corresponding value defines the default value
    # for that variable.
    member default_attributes : AWS::QConnect::MessageTemplateAttributes, "defaultAttributes"

    # The types of attributes that the message template contains.
    member attribute_types : ::Array((AWS::QConnect::MessageTemplateAttributeType | ::String)), "attributeTypes", converter: ::JSON::ArrayConverter(AWS::QConnect::Converters::MessageTemplateAttributeType)

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template_arn="
      @message_template_arn.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", channel_subtype="
      @channel_subtype.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", message_template_content_sha256="
      @message_template_content_sha256.inspect(io)
      io << ", channel="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", source_configuration_summary="
      io << "[REDACTED]"
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", default_attributes="
      io << "[REDACTED]"
      io << ", attribute_types="
      @attribute_types.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The message template fields to filter the message template query results
  # by. The following is the list of supported field names:
  #
  # - name
  # - description
  # - channel
  # - channelSubtype
  # - language
  # - qualifier
  # - createdTime
  # - lastModifiedTime
  # - lastModifiedBy
  # - groupingConfiguration.criteria
  # - groupingConfiguration.values
  class MessageTemplateFilterField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute field to filter the message templates by.
    member name : ::String, "name", required: true

    # **Required.**
    # The operator to use for filtering.
    member operator : (AWS::QConnect::MessageTemplateFilterOperator | ::String), "operator", converter: AWS::QConnect::Converters::MessageTemplateFilterOperator, required: true

    # The values of attribute field to filter the message template by.
    member values : ::Array(::String), "values"

    # Whether to treat null value as a match for the attribute field.
    member include_no_existence : ::Bool, "includeNoExistence"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::MessageTemplateFilterOperator, MessageTemplateFilterOperator,
    {Equals, "EQUALS", ""},
    {Prefix, "PREFIX", ""},
  )

  # The message template fields to order the message template query results
  # by. The following is the list of supported field names:
  #
  # - name
  # - description
  # - channel
  # - channelSubtype
  # - language
  # - qualifier
  # - createdTime
  # - lastModifiedTime
  # - lastModifiedBy
  # - groupingConfiguration.criteria
  # - groupingConfiguration.values
  class MessageTemplateOrderField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template.
    member name : ::String, "name", required: true

    # The order at which the message templates are sorted by.
    member order : (AWS::QConnect::Order | ::String), "order", converter: AWS::QConnect::Converters::Order

    define_shape_methods
  end

  # The message template fields to query message templates by. The following
  # is the list of supported field names:
  #
  # - name
  # - description
  class MessageTemplateQueryField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute to query the message templates by.
    member name : ::String, "name", required: true

    # **Required.**
    # The values of the attribute to query the message templates by.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for matching attribute field values in the query.
    member operator : (AWS::QConnect::MessageTemplateQueryOperator | ::String), "operator", converter: AWS::QConnect::Converters::MessageTemplateQueryOperator, required: true

    # Whether the query expects only exact matches on the attribute field
    # values. The results of the query will only include exact matches if
    # this parameter is set to false.
    member allow_fuzziness : ::Bool, "allowFuzziness"

    # The importance of the attribute field when calculating query result
    # relevancy scores. The value set for this parameter affects the
    # ordering of search results.
    member priority : (AWS::QConnect::Priority | ::String), "priority", converter: AWS::QConnect::Converters::Priority

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::MessageTemplateQueryOperator, MessageTemplateQueryOperator,
    {Contains, "CONTAINS", ""},
    {ContainsAndPrefix, "CONTAINS_AND_PREFIX", ""},
  )

  # The search expression of the message template.
  class MessageTemplateSearchExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message template query expressions.
    member queries : ::Array(AWS::QConnect::MessageTemplateQueryField), "queries"

    # The configuration of filtering rules applied to message template query
    # results.
    member filters : ::Array(AWS::QConnect::MessageTemplateFilterField), "filters"

    # The message template attribute fields on which the query results are
    # ordered.
    member order_on_field : AWS::QConnect::MessageTemplateOrderField, "orderOnField"

    define_shape_methods
  end

  # The result of message template search.
  class MessageTemplateSearchResultData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the message template.
    member message_template_arn : ::String, "messageTemplateArn", required: true

    # **Required.**
    # The identifier of the message template.
    member message_template_id : ::String, "messageTemplateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the message template.
    member name : ::String, "name", required: true

    # **Required.**
    # The channel subtype this message template applies to.
    member channel_subtype : (AWS::QConnect::ChannelSubtype | ::String), "channelSubtype", converter: AWS::QConnect::Converters::ChannelSubtype, required: true

    # **Required.**
    # The timestamp when the message template was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the message template data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the user who last updated the
    # message template data.
    member last_modified_by : ::String, "lastModifiedBy", required: true

    # The channel of the message template.
    member channel : ::String, "channel"

    # Whether the version of the message template is activated.
    member is_active : ::Bool, "isActive"

    # The version number of the message template version.
    member version_number : ::Int64, "versionNumber"

    # The description of the message template.
    member description : ::String, "description"

    # The source configuration summary of the message template.
    member source_configuration_summary : AWS::QConnect::MessageTemplateSourceConfigurationSummary::Type, "sourceConfigurationSummary", converter: AWS::QConnect::MessageTemplateSourceConfigurationSummary

    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template_arn="
      @message_template_arn.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", channel_subtype="
      @channel_subtype.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", channel="
      io << "[REDACTED]"
      io << ", is_active="
      @is_active.inspect(io)
      io << ", version_number="
      @version_number.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", source_configuration_summary="
      io << "[REDACTED]"
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The container of message template source configuration.
  module MessageTemplateSourceConfiguration
    module Readers
      define_variant_readers(
        {as_whats_app, Variants::WhatsApp, AWS::QConnect::WhatsAppMessageTemplateSourceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The sourceConfiguration of the message template that applies to the
      # WHATSAPP channel subtype.
      class WhatsApp
        getter value : AWS::QConnect::WhatsAppMessageTemplateSourceConfiguration

        def initialize(@value : AWS::QConnect::WhatsAppMessageTemplateSourceConfiguration)
        end

        include Readers
        override_variant_reader(as_whats_app, AWS::QConnect::WhatsAppMessageTemplateSourceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::WhatsAppMessageTemplateSourceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::WhatsApp | Unknown

    define_variant_factories(
      {whats_app, WhatsApp, AWS::QConnect::WhatsAppMessageTemplateSourceConfiguration},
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
                 when "whatsApp" then Variants::WhatsApp.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MessageTemplateSourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MessageTemplateSourceConfiguration",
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
              in Variants::WhatsApp then "whatsApp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::MessageTemplateSourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::MessageTemplateSourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::MessageTemplateSourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::MessageTemplateSourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::MessageTemplateSourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The container of message template source configuration summary.
  module MessageTemplateSourceConfigurationSummary
    module Readers
      define_variant_readers(
        {as_whats_app, Variants::WhatsApp, AWS::QConnect::WhatsAppMessageTemplateSourceConfigurationSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The sourceConfiguration summary of the message template that applies
      # to the WHATSAPP channel subtype.
      class WhatsApp
        getter value : AWS::QConnect::WhatsAppMessageTemplateSourceConfigurationSummary

        def initialize(@value : AWS::QConnect::WhatsAppMessageTemplateSourceConfigurationSummary)
        end

        include Readers
        override_variant_reader(as_whats_app, AWS::QConnect::WhatsAppMessageTemplateSourceConfigurationSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::WhatsAppMessageTemplateSourceConfigurationSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::WhatsApp | Unknown

    define_variant_factories(
      {whats_app, WhatsApp, AWS::QConnect::WhatsAppMessageTemplateSourceConfigurationSummary},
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
                 when "whatsApp" then Variants::WhatsApp.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MessageTemplateSourceConfigurationSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MessageTemplateSourceConfigurationSummary",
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
              in Variants::WhatsApp then "whatsApp"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::MessageTemplateSourceConfigurationSummary::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::MessageTemplateSourceConfigurationSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::MessageTemplateSourceConfigurationSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::MessageTemplateSourceConfigurationSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::MessageTemplateSourceConfigurationSummary.to_json(__v, json) } }
        end
      end
    end
  end

  # The summary of the message template.
  class MessageTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the message template.
    member message_template_arn : ::String, "messageTemplateArn", required: true

    # **Required.**
    # The identifier of the message template.
    member message_template_id : ::String, "messageTemplateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the message template.
    member name : ::String, "name", required: true

    # **Required.**
    # The channel subtype this message template applies to.
    member channel_subtype : (AWS::QConnect::ChannelSubtype | ::String), "channelSubtype", converter: AWS::QConnect::Converters::ChannelSubtype, required: true

    # **Required.**
    # The timestamp when the message template was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the message template data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the user who last updated the
    # message template data.
    member last_modified_by : ::String, "lastModifiedBy", required: true

    # The channel this message template applies to.
    member channel : ::String, "channel"

    member source_configuration : AWS::QConnect::MessageTemplateSourceConfiguration::Type, "sourceConfiguration", converter: AWS::QConnect::MessageTemplateSourceConfiguration

    # The version number of the message template version that is activated.
    member active_version_number : ::Int64, "activeVersionNumber"

    # The description of the message template.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template_arn="
      @message_template_arn.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", channel_subtype="
      @channel_subtype.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", channel="
      io << "[REDACTED]"
      io << ", source_configuration="
      @source_configuration.inspect(io)
      io << ", active_version_number="
      @active_version_number.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The summary of the message template version.
  class MessageTemplateVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the message template.
    member message_template_arn : ::String, "messageTemplateArn", required: true

    # **Required.**
    # The identifier of the message template.
    member message_template_id : ::String, "messageTemplateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the message template.
    member name : ::String, "name", required: true

    # **Required.**
    # The channel subtype this message template applies to.
    member channel_subtype : (AWS::QConnect::ChannelSubtype | ::String), "channelSubtype", converter: AWS::QConnect::Converters::ChannelSubtype, required: true

    # **Required.**
    # Whether the version of the message template is activated.
    member is_active : ::Bool, "isActive", required: true

    # **Required.**
    # The version number of the message template version.
    member version_number : ::Int64, "versionNumber", required: true

    # The channel of the message template.
    member channel : ::String, "channel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template_arn="
      @message_template_arn.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", channel_subtype="
      @channel_subtype.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", version_number="
      @version_number.inspect(io)
      io << ", channel="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::MessageType, MessageType,
    {Text, "TEXT", ""},
    {ToolUseResult, "TOOL_USE_RESULT", ""},
    {Data, "DATA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ModelLifecycle, ModelLifecycle,
    {Active, "ACTIVE", ""},
    {Legacy, "LEGACY", ""},
  )

  # The summary of a model available to an Amazon Q in Connect assistant.
  class ModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the model.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The display name of the model.
    member display_name : ::String, "displayName", required: true

    # The cross-region availability status of the model. `NONE` indicates
    # the model is only available in a single region, `REGIONAL` indicates
    # the model is available through regional inference, and `GLOBAL`
    # indicates the model is available through global cross-region
    # inference.
    member cross_region_status : (AWS::QConnect::CrossRegionStatus | ::String), "crossRegionStatus", converter: AWS::QConnect::Converters::CrossRegionStatus

    # Whether the model supports prompt caching.
    member supports_prompt_caching : ::Bool, "supportsPromptCaching"

    # The list of AI Prompt types that the model supports.
    member supported_ai_prompt_types : ::Array((AWS::QConnect::AIPromptType | ::String)), "supportedAIPromptTypes", converter: ::JSON::ArrayConverter(AWS::QConnect::Converters::AIPromptType)

    # The current lifecycle of the model. `ACTIVE` indicates the model is
    # recommended for use and `LEGACY` indicates the model is still usable
    # but is deprecated.
    member model_lifecycle : (AWS::QConnect::ModelLifecycle | ::String), "modelLifecycle", converter: AWS::QConnect::Converters::ModelLifecycle

    # The timestamp when the model lifecycle will transition from `ACTIVE`
    # to `LEGACY`.
    member legacy_timestamp : ::Time, "legacyTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the model will reach end of life and no longer be
    # available for use.
    member end_of_life_timestamp : ::Time, "endOfLifeTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Whether this model is published in every Region of the caller's Amazon
    # Connect Global Resiliency replication group, and so can be referenced
    # by an AI Prompt that replicates. Present only for callers to which
    # global resiliency applies.
    member global_resiliency_status : (AWS::QConnect::GlobalResiliencyStatus | ::String), "globalResiliencyStatus", converter: AWS::QConnect::Converters::GlobalResiliencyStatus

    define_shape_methods
  end

  # A union that configures a single collaborator agent for an Orchestration
  # AI Agent, as either a delegate or a handoff.
  module MultiAgentConfiguration
    module Readers
      define_variant_readers(
        {as_delegate_agent_configuration, Variants::DelegateAgentConfiguration, AWS::QConnect::DelegateAgentConfiguration},
        {as_handoff_agent_configuration, Variants::HandoffAgentConfiguration, AWS::QConnect::HandoffAgentConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configures the collaborator agent as a delegate that the Orchestration
      # AI Agent invokes while retaining control of the conversation.
      class DelegateAgentConfiguration
        getter value : AWS::QConnect::DelegateAgentConfiguration

        def initialize(@value : AWS::QConnect::DelegateAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_delegate_agent_configuration, AWS::QConnect::DelegateAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::DelegateAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configures the collaborator agent as a handoff target that the
      # Orchestration AI Agent transfers control of the conversation to.
      class HandoffAgentConfiguration
        getter value : AWS::QConnect::HandoffAgentConfiguration

        def initialize(@value : AWS::QConnect::HandoffAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_handoff_agent_configuration, AWS::QConnect::HandoffAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::HandoffAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DelegateAgentConfiguration | Variants::HandoffAgentConfiguration | Unknown

    define_variant_factories(
      {delegate_agent_configuration, DelegateAgentConfiguration, AWS::QConnect::DelegateAgentConfiguration},
      {handoff_agent_configuration, HandoffAgentConfiguration, AWS::QConnect::HandoffAgentConfiguration},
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
                 when "delegateAgentConfiguration" then Variants::DelegateAgentConfiguration.new(pull)
                 when "handoffAgentConfiguration"  then Variants::HandoffAgentConfiguration.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MultiAgentConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MultiAgentConfiguration",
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
              in Variants::DelegateAgentConfiguration then "delegateAgentConfiguration"
              in Variants::HandoffAgentConfiguration  then "handoffAgentConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::MultiAgentConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::MultiAgentConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::MultiAgentConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::MultiAgentConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::MultiAgentConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The instruction that guides how the Orchestration AI Agent works with a
  # collaborator agent.
  class MultiAgentInstruction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The natural-language instruction that tells the Orchestration AI Agent
    # when and how to engage the collaborator agent.
    member instruction : ::String, "instruction"

    # Example interactions that illustrate when the Orchestration AI Agent
    # should engage the collaborator agent.
    member examples : ::Array(::String), "examples"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instruction="
      io << "[REDACTED]"
      io << ", examples="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for AI Agents of type `NOTE_TAKING`.
  class NoteTakingAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AI Prompt identifier used by the Note Taking AI Agent.
    member note_taking_ai_prompt_id : ::String, "noteTakingAIPromptId"

    # The AI Guardrail identifier used by the Note Taking AI Agent.
    member note_taking_ai_guardrail_id : ::String, "noteTakingAIGuardrailId"

    # The locale setting for language-specific case summarization generation
    # (for example, en_US, es_ES).
    member locale : ::String, "locale"

    define_shape_methods
  end

  # Details about notes chunk data.
  class NotesChunkDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A chunk of the notes completion.
    member completion : ::String, "completion"

    # The token for the next chunk of notes data.
    member next_chunk_token : ::String, "nextChunkToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", next_chunk_token="
      @next_chunk_token.inspect(io)
      io << ">"
    end
  end

  # Details about notes data.
  class NotesDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The completion data for notes.
    member completion : ::String, "completion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An error occurred when creating a recommendation.
  class NotifyRecommendationsReceivedError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the recommendation that is in error.
    member recommendation_id : ::String, "recommendationId"

    # A recommendation is causing an error.
    member message : ::String, "message"

    define_shape_methods
  end

  class NotifyRecommendationsReceivedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The identifiers of the recommendations.
    member recommendation_ids : ::Array(::String), "recommendationIds", required: true

    define_shape_methods
  end

  class NotifyRecommendationsReceivedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifiers of the recommendations.
    member recommendation_ids : ::Array(::String), "recommendationIds"

    # The identifiers of recommendations that are causing errors.
    member errors : ::Array(AWS::QConnect::NotifyRecommendationsReceivedError), "errors"

    define_shape_methods
  end

  # A list of conditions which would be applied together with an `OR`
  # condition.
  module OrCondition
    module Readers
      define_variant_readers(
        {as_and_conditions, Variants::AndConditions, ::Array(AWS::QConnect::TagCondition)},
        {as_tag_condition, Variants::TagCondition, AWS::QConnect::TagCondition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of conditions which would be applied together with an `AND`
      # condition.
      class AndConditions
        getter value : ::Array(AWS::QConnect::TagCondition)

        def initialize(@value : ::Array(AWS::QConnect::TagCondition))
        end

        include Readers
        override_variant_reader(as_and_conditions, ::Array(AWS::QConnect::TagCondition))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::QConnect::TagCondition
          pull.read_array { arr << AWS::QConnect::TagCondition.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A leaf node condition which can be used to specify a tag condition.
      class TagCondition
        getter value : AWS::QConnect::TagCondition

        def initialize(@value : AWS::QConnect::TagCondition)
        end

        include Readers
        override_variant_reader(as_tag_condition, AWS::QConnect::TagCondition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::TagCondition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AndConditions | Variants::TagCondition | Unknown

    define_variant_factories(
      {and_conditions, AndConditions, ::Array(AWS::QConnect::TagCondition)},
      {tag_condition, TagCondition, AWS::QConnect::TagCondition},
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
                 when "andConditions" then Variants::AndConditions.new(pull)
                 when "tagCondition"  then Variants::TagCondition.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OrCondition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OrCondition",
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
              in Variants::AndConditions then "andConditions"
              in Variants::TagCondition  then "tagCondition"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::OrCondition::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::OrCondition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::OrCondition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::OrCondition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::OrCondition.to_json(__v, json) } }
        end
      end
    end
  end

  # The configuration for AI Agents of type `ORCHESTRATION`.
  class OrchestrationAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AI Prompt identifier used by the Orchestration AI Agent.
    member orchestration_ai_prompt_id : ::String, "orchestrationAIPromptId"

    # The AI Guardrail identifier used by the Orchestration AI Agent.
    member orchestration_ai_guardrail_id : ::String, "orchestrationAIGuardrailId"

    # The tool configurations used by the Orchestration AI Agent.
    member tool_configurations : ::Array(AWS::QConnect::ToolConfiguration), "toolConfigurations"

    # The context sources that are hydrated before the reasoning loop runs.
    member context_configuration : AWS::QConnect::ContextConfiguration, "contextConfiguration"

    # The collaborator agents that the Orchestration AI Agent can work with.
    # Each entry defines another agent that the orchestrator either
    # delegates to or hands the conversation off to.
    member multi_agent_configurations : ::Array(AWS::QConnect::MultiAgentConfiguration::Type), "multiAgentConfigurations", converter: AWS::QConnect::MultiAgentConfiguration::JSONArrayConverter

    # The Amazon Resource Name (ARN) of the Amazon Connect instance used by
    # the Orchestration AI Agent.
    member connect_instance_arn : ::String, "connectInstanceArn"

    # The locale setting for the Orchestration AI Agent.
    member locale : ::String, "locale"

    # The JSON schemas that define the structure of the structured data
    # input accepted by the Orchestration AI Agent. The data in a `DATA`
    # message sent to the agent is validated against these schemas. You can
    # specify at most one schema.
    member input_schemas : ::Array(::AWS::Document), "inputSchemas"

    # The JSON schemas that define the structure of the structured output
    # generated by the Orchestration AI Agent. You can specify at most one
    # schema.
    member output_schemas : ::Array(::AWS::Document), "outputSchemas"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " orchestration_ai_prompt_id="
      @orchestration_ai_prompt_id.inspect(io)
      io << ", orchestration_ai_guardrail_id="
      @orchestration_ai_guardrail_id.inspect(io)
      io << ", tool_configurations="
      io << "[REDACTED]"
      io << ", context_configuration="
      io << "[REDACTED]"
      io << ", multi_agent_configurations="
      io << "[REDACTED]"
      io << ", connect_instance_arn="
      @connect_instance_arn.inspect(io)
      io << ", locale="
      @locale.inspect(io)
      io << ", input_schemas="
      io << "[REDACTED]"
      io << ", output_schemas="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An entry in the orchestrator configuration list.
  class OrchestratorConfigurationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The use case for the orchestrator configuration. (for example
    # Connect.SelfService, Connect.AgentAssistance)
    member orchestrator_use_case : ::String, "orchestratorUseCase", required: true

    # The identifier of the AI Agent in the orchestrator configuration.
    member ai_agent_id : ::String, "aiAgentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::Order, Order,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::Origin, Origin,
    {System, "SYSTEM", ""},
    {Customer, "CUSTOMER", ""},
  )

  # Settings for parsing document contents. By default, the service converts
  # the contents of each document into text before splitting it into chunks.
  # To improve processing of PDF files with tables and images, you can
  # configure the data source to convert the pages of text into images and
  # use a model to describe the contents of each page.
  class ParsingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The parsing strategy for the data source.
    member parsing_strategy : (AWS::QConnect::ParsingStrategy | ::String), "parsingStrategy", converter: AWS::QConnect::Converters::ParsingStrategy, required: true

    # Settings for a foundation model used to parse documents for a data
    # source.
    member bedrock_foundation_model_configuration : AWS::QConnect::BedrockFoundationModelConfigurationForParsing, "bedrockFoundationModelConfiguration"

    define_shape_methods
  end

  # Instructions for interpreting the contents of a document.
  class ParsingPrompt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Instructions for interpreting the contents of a document.
    member parsing_prompt_text : ::String, "parsingPromptText", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ParsingStrategy, ParsingStrategy,
    {BedrockFoundationModel, "BEDROCK_FOUNDATION_MODEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::Participant, Participant,
    {Customer, "CUSTOMER", ""},
    {Agent, "AGENT", ""},
    {Bot, "BOT", ""},
  )

  struct PreconditionFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The provided `revisionId` does not match, indicating the content has
  # been modified since it was last read.
  class PreconditionFailedException < ServiceError
    json_error PreconditionFailedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::Priority, Priority,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # Details about a proactive recommendation, including the token used to
  # retrieve its chunked response with `GetNextMessage`.
  class ProactiveRecommendationDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token used to retrieve the next message in the proactive
    # recommendation. Pass this token in a `GetNextMessage` request to
    # continue receiving the chunked proactive response. Each response
    # returns the next token to use until the chunked response is complete.
    member next_message_token : ::String, "nextMessageToken", required: true

    define_shape_methods
  end

  # Contains information about a catalog item, including its identifier,
  # name, price, and other attributes that are used in recommendations.
  class ProfileCatalogItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the catalog item.
    member id : ::String, "id"

    # The name of the catalog item.
    member name : ::String, "name"

    # The code of the catalog item.
    member code : ::String, "code"

    # The type of the catalog item.
    member type_ : ::String, "type"

    # The category of the catalog item.
    member category : ::String, "category"

    # The description of the catalog item.
    member description : ::String, "description"

    # Additional information about the catalog item.
    member additional_information : ::String, "additionalInformation"

    # The URL of the image of the catalog item.
    member image_link : ::String, "imageLink"

    # The URL of the catalog item.
    member link : ::String, "link"

    # The timestamp when the catalog item was created.
    member created_at : ::String, "createdAt"

    # The timestamp when the catalog item was last updated.
    member updated_at : ::String, "updatedAt"

    # The price of the catalog item.
    member price : ::String, "price"

    # The custom attributes of the catalog item.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", code="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", category="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", additional_information="
      io << "[REDACTED]"
      io << ", image_link="
      io << "[REDACTED]"
      io << ", link="
      io << "[REDACTED]"
      io << ", created_at="
      io << "[REDACTED]"
      io << ", updated_at="
      io << "[REDACTED]"
      io << ", price="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a recommendation that is associated with a
  # customer profile, including the relevance score and the associated
  # catalog item.
  class ProfileRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The relevance score of the recommendation.
    member score : ::Float64, "score", default: 0.0, converter: AWS::JSON::Float64Converter

    # The catalog item that is associated with the recommendation.
    member catalog_item : AWS::QConnect::ProfileCatalogItem, "catalogItem"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " score="
      io << "[REDACTED]"
      io << ", catalog_item="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content of the push message template that applies to ADM (Amazon
  # Device Messaging) notification service.
  class PushADMMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title to use in a push notification that's based on the message
    # template. This title appears above the notification message on a
    # recipient's device.
    member title : ::String, "title"

    # The message body to use in a push notification that is based on the
    # message template.
    member body : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "body", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    # The action to occur if a recipient taps a push notification that is
    # based on the message template. Valid values are:
    #
    # - `OPEN_APP` - Your app opens or it becomes the foreground app if it
    #   was sent to the background. This is the default action.
    # - `DEEP_LINK` - Your app opens and displays a designated user
    #   interface in the app. This action uses the deep-linking features of
    #   the Android platform.
    # - `URL` - The default mobile browser on the recipient's device opens
    #   and loads the web page at a URL that you specify.
    member action : (AWS::QConnect::PushMessageAction | ::String), "action", converter: AWS::QConnect::Converters::PushMessageAction

    # The sound to play when a recipient receives a push notification that's
    # based on the message template. You can use the default stream or
    # specify the file name of a sound resource that's bundled in your app.
    # On an Android platform, the sound file must reside in `/res/raw/`.
    member sound : ::String, "sound"

    # The URL to open in a recipient's default mobile browser, if a
    # recipient taps a push notification that's based on the message
    # template and the value of the `action` property is `URL`.
    member url : ::String, "url"

    # The URL of an image to display in a push notification that's based on
    # the message template.
    member image_url : ::String, "imageUrl"

    # The URL of the large icon image to display in the content view of a
    # push notification that's based on the message template.
    member image_icon_url : ::String, "imageIconUrl"

    # The URL of the small icon image to display in the status bar and the
    # content view of a push notification that's based on the message
    # template.
    member small_image_icon_url : ::String, "smallImageIconUrl"

    # The URL of the small icon image to display in the status bar and the
    # content view of a push notification that's based on the message
    # template.
    member raw_content : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "rawContent", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", action="
      @action.inspect(io)
      io << ", sound="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ", image_url="
      io << "[REDACTED]"
      io << ", image_icon_url="
      io << "[REDACTED]"
      io << ", small_image_icon_url="
      io << "[REDACTED]"
      io << ", raw_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content of the push message template that applies to APNS (Apple
  # Push Notification service) notification service.
  class PushAPNSMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title to use in a push notification that's based on the message
    # template. This title appears above the notification message on a
    # recipient's device.
    member title : ::String, "title"

    # The message body to use in a push notification that is based on the
    # message template.
    member body : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "body", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    # The action to occur if a recipient taps a push notification that is
    # based on the message template. Valid values are:
    #
    # - `OPEN_APP` - Your app opens or it becomes the foreground app if it
    #   was sent to the background. This is the default action.
    # - `DEEP_LINK` - Your app opens and displays a designated user
    #   interface in the app. This action uses the deep-linking features of
    #   the iOS platform.
    # - `URL` - The default mobile browser on the recipient's device opens
    #   and loads the web page at a URL that you specify.
    member action : (AWS::QConnect::PushMessageAction | ::String), "action", converter: AWS::QConnect::Converters::PushMessageAction

    # The key for the sound to play when the recipient receives a push
    # notification that's based on the message template. The value for this
    # key is the name of a sound file in your app's main bundle or the
    # `Library/Sounds` folder in your app's data container. If the sound
    # file can't be found or you specify `default` for the value, the system
    # plays the default alert sound.
    member sound : ::String, "sound"

    # The URL to open in a recipient's default mobile browser, if a
    # recipient taps a push notification that's based on the message
    # template and the value of the `action` property is `URL`.
    member url : ::String, "url"

    # The URL of an image or video to display in push notifications that are
    # based on the message template.
    member media_url : ::String, "mediaUrl"

    # The raw, JSON-formatted string to use as the payload for a push
    # notification that's based on the message template. If specified, this
    # value overrides all other content for the message template.
    member raw_content : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "rawContent", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", action="
      @action.inspect(io)
      io << ", sound="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ", media_url="
      io << "[REDACTED]"
      io << ", raw_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content of the push message template that applies to Baidu
  # notification service.
  class PushBaiduMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title to use in a push notification that's based on the message
    # template. This title appears above the notification message on a
    # recipient's device.
    member title : ::String, "title"

    # The message body to use in a push notification that is based on the
    # message template.
    member body : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "body", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    # The action to occur if a recipient taps a push notification that is
    # based on the message template. Valid values are:
    #
    # - `OPEN_APP` - Your app opens or it becomes the foreground app if it
    #   was sent to the background. This is the default action.
    # - `DEEP_LINK` - Your app opens and displays a designated user
    #   interface in the app. This action uses the deep-linking features of
    #   the Android platform.
    # - `URL` - The default mobile browser on the recipient's device opens
    #   and loads the web page at a URL that you specify.
    member action : (AWS::QConnect::PushMessageAction | ::String), "action", converter: AWS::QConnect::Converters::PushMessageAction

    # The sound to play when a recipient receives a push notification that's
    # based on the message template. You can use the default stream or
    # specify the file name of a sound resource that's bundled in your app.
    # On an Android platform, the sound file must reside in `/res/raw/`.
    member sound : ::String, "sound"

    # The URL to open in a recipient's default mobile browser, if a
    # recipient taps a push notification that's based on the message
    # template and the value of the `action` property is `URL`.
    member url : ::String, "url"

    # The URL of an image to display in a push notification that's based on
    # the message template.
    member image_url : ::String, "imageUrl"

    # The URL of the large icon image to display in the content view of a
    # push notification that's based on the message template.
    member image_icon_url : ::String, "imageIconUrl"

    # The URL of the small icon image to display in the status bar and the
    # content view of a push notification that's based on the message
    # template.
    member small_image_icon_url : ::String, "smallImageIconUrl"

    # The URL of the small icon image to display in the status bar and the
    # content view of a push notification that's based on the message
    # template.
    member raw_content : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "rawContent", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", action="
      @action.inspect(io)
      io << ", sound="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ", image_url="
      io << "[REDACTED]"
      io << ", image_icon_url="
      io << "[REDACTED]"
      io << ", small_image_icon_url="
      io << "[REDACTED]"
      io << ", raw_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content of the push message template that applies to FCM (Firebase
  # Cloud Messaging) notification service.
  class PushFCMMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The title to use in a push notification that's based on the message
    # template. This title appears above the notification message on a
    # recipient's device.
    member title : ::String, "title"

    # The message body to use in a push notification that is based on the
    # message template.
    member body : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "body", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    # The action to occur if a recipient taps a push notification that is
    # based on the message template. Valid values are:
    #
    # - `OPEN_APP` - Your app opens or it becomes the foreground app if it
    #   was sent to the background. This is the default action.
    # - `DEEP_LINK` - Your app opens and displays a designated user
    #   interface in the app. This action uses the deep-linking features of
    #   the Android platform.
    # - `URL` - The default mobile browser on the recipient's device opens
    #   and loads the web page at a URL that you specify.
    member action : (AWS::QConnect::PushMessageAction | ::String), "action", converter: AWS::QConnect::Converters::PushMessageAction

    # The sound to play when a recipient receives a push notification that's
    # based on the message template. You can use the default stream or
    # specify the file name of a sound resource that's bundled in your app.
    # On an Android platform, the sound file must reside in `/res/raw/`.
    member sound : ::String, "sound"

    # The URL to open in a recipient's default mobile browser, if a
    # recipient taps a push notification that's based on the message
    # template and the value of the `action` property is `URL`.
    member url : ::String, "url"

    # The URL of an image to display in a push notification that's based on
    # the message template.
    member image_url : ::String, "imageUrl"

    # The URL of the large icon image to display in the content view of a
    # push notification that's based on the message template.
    member image_icon_url : ::String, "imageIconUrl"

    # The URL of the small icon image to display in the status bar and the
    # content view of a push notification that's based on the message
    # template.
    member small_image_icon_url : ::String, "smallImageIconUrl"

    # The URL of the small icon image to display in the status bar and the
    # content view of a push notification that's based on the message
    # template.
    member raw_content : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "rawContent", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", body="
      io << "[REDACTED]"
      io << ", action="
      @action.inspect(io)
      io << ", sound="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ", image_url="
      io << "[REDACTED]"
      io << ", image_icon_url="
      io << "[REDACTED]"
      io << ", small_image_icon_url="
      io << "[REDACTED]"
      io << ", raw_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::PushMessageAction, PushMessageAction,
    {OpenApp, "OPEN_APP", ""},
    {DeepLink, "DEEP_LINK", ""},
    {Url, "URL", ""},
  )

  # The content of the message template that applies to the push channel
  # subtype.
  class PushMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content of the message template that applies to ADM (Amazon Device
    # Messaging) notification service.
    member adm : AWS::QConnect::PushADMMessageTemplateContent, "adm"

    # The content of the message template that applies to APNS(Apple Push
    # Notification service) notification service.
    member apns : AWS::QConnect::PushAPNSMessageTemplateContent, "apns"

    # The content of the message template that applies to FCM (Firebase
    # Cloud Messaging) notification service.
    member fcm : AWS::QConnect::PushFCMMessageTemplateContent, "fcm"

    # The content of the message template that applies to Baidu notification
    # service.
    member baidu : AWS::QConnect::PushBaiduMessageTemplateContent, "baidu"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " adm="
      io << "[REDACTED]"
      io << ", apns="
      io << "[REDACTED]"
      io << ", fcm="
      io << "[REDACTED]"
      io << ", baidu="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the feedback target.
    member target_id : ::String, "targetId", required: true

    # **Required.**
    # The type of the feedback target.
    member target_type : (AWS::QConnect::TargetType | ::String), "targetType", converter: AWS::QConnect::Converters::TargetType, required: true

    # **Required.**
    # Information about the feedback provided.
    member content_feedback : AWS::QConnect::ContentFeedbackData::Type, "contentFeedback", converter: AWS::QConnect::ContentFeedbackData, required: true

    define_shape_methods
  end

  class PutFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    # **Required.**
    # The identifier of the feedback target.
    member target_id : ::String, "targetId", required: true

    # **Required.**
    # The type of the feedback target.
    member target_type : (AWS::QConnect::TargetType | ::String), "targetType", converter: AWS::QConnect::Converters::TargetType, required: true

    # **Required.**
    # Information about the feedback provided.
    member content_feedback : AWS::QConnect::ContentFeedbackData::Type, "contentFeedback", converter: AWS::QConnect::ContentFeedbackData, required: true

    define_shape_methods
  end

  class QueryAssistantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # The text to search for.
    member query_text : ::String, "queryText"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults"

    # The identifier of the Amazon Q in Connect session. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member session_id : ::String, "sessionId"

    # Information about how to query content.
    member query_condition : ::Array(AWS::QConnect::QueryCondition::Type), "queryCondition", converter: AWS::QConnect::QueryCondition::JSONArrayConverter

    # Information about the query.
    member query_input_data : AWS::QConnect::QueryInputData::Type, "queryInputData", converter: AWS::QConnect::QueryInputData

    # The search type to be used against the Knowledge Base for this
    # request. The values can be `SEMANTIC` which uses vector embeddings or
    # `HYBRID` which use vector embeddings and raw text.
    member override_knowledge_base_search_type : (AWS::QConnect::KnowledgeBaseSearchType | ::String), "overrideKnowledgeBaseSearchType", converter: AWS::QConnect::Converters::KnowledgeBaseSearchType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", query_text="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", query_condition="
      @query_condition.inspect(io)
      io << ", query_input_data="
      io << "[REDACTED]"
      io << ", override_knowledge_base_search_type="
      @override_knowledge_base_search_type.inspect(io)
      io << ">"
    end
  end

  class QueryAssistantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the query.
    member results : ::Array(AWS::QConnect::ResultData), "results", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Information about how to query content.
  module QueryCondition
    module Readers
      define_variant_readers(
        {as_single, Variants::Single, AWS::QConnect::QueryConditionItem},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The condition for the query.
      class Single
        getter value : AWS::QConnect::QueryConditionItem

        def initialize(@value : AWS::QConnect::QueryConditionItem)
        end

        include Readers
        override_variant_reader(as_single, AWS::QConnect::QueryConditionItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::QueryConditionItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Single | Unknown

    define_variant_factories(
      {single, Single, AWS::QConnect::QueryConditionItem},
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
                 when "single" then Variants::Single.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QueryCondition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QueryCondition",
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
              in Variants::Single then "single"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::QueryCondition::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::QueryCondition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::QueryCondition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::QueryCondition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::QueryCondition.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::QueryConditionComparisonOperator, QueryConditionComparisonOperator,
    {Equals, "EQUALS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::QueryConditionFieldName, QueryConditionFieldName,
    {ResultType, "RESULT_TYPE", ""},
  )

  # The condition for the query.
  class QueryConditionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field for query condition to query on.
    member field : (AWS::QConnect::QueryConditionFieldName | ::String), "field", converter: AWS::QConnect::Converters::QueryConditionFieldName, required: true

    # **Required.**
    # The comparison operator for query condition to query on.
    member comparator : (AWS::QConnect::QueryConditionComparisonOperator | ::String), "comparator", converter: AWS::QConnect::Converters::QueryConditionComparisonOperator, required: true

    # **Required.**
    # The value for the query condition to query on.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Input information for the query.
  module QueryInputData
    module Readers
      define_variant_readers(
        {as_query_text_input_data, Variants::QueryTextInputData, AWS::QConnect::QueryTextInputData},
        {as_intent_input_data, Variants::IntentInputData, AWS::QConnect::IntentInputData},
        {as_case_summarization_input_data, Variants::CaseSummarizationInputData, AWS::QConnect::CaseSummarizationInputData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Input information for the query.
      class QueryTextInputData
        getter value : AWS::QConnect::QueryTextInputData

        def initialize(@value : AWS::QConnect::QueryTextInputData)
        end

        include Readers
        override_variant_reader(as_query_text_input_data, AWS::QConnect::QueryTextInputData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::QueryTextInputData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input information for the intent.
      class IntentInputData
        getter value : AWS::QConnect::IntentInputData

        def initialize(@value : AWS::QConnect::IntentInputData)
        end

        include Readers
        override_variant_reader(as_intent_input_data, AWS::QConnect::IntentInputData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::IntentInputData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input data for case summarization queries.
      class CaseSummarizationInputData
        getter value : AWS::QConnect::CaseSummarizationInputData

        def initialize(@value : AWS::QConnect::CaseSummarizationInputData)
        end

        include Readers
        override_variant_reader(as_case_summarization_input_data, AWS::QConnect::CaseSummarizationInputData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::CaseSummarizationInputData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::QueryTextInputData | Variants::IntentInputData | Variants::CaseSummarizationInputData | Unknown

    define_variant_factories(
      {query_text_input_data, QueryTextInputData, AWS::QConnect::QueryTextInputData},
      {intent_input_data, IntentInputData, AWS::QConnect::IntentInputData},
      {case_summarization_input_data, CaseSummarizationInputData, AWS::QConnect::CaseSummarizationInputData},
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
                 when "queryTextInputData"         then Variants::QueryTextInputData.new(pull)
                 when "intentInputData"            then Variants::IntentInputData.new(pull)
                 when "caseSummarizationInputData" then Variants::CaseSummarizationInputData.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QueryInputData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QueryInputData",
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
              in Variants::QueryTextInputData         then "queryTextInputData"
              in Variants::IntentInputData            then "intentInputData"
              in Variants::CaseSummarizationInputData then "caseSummarizationInputData"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::QueryInputData::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::QueryInputData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::QueryInputData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::QueryInputData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::QueryInputData.to_json(__v, json) } }
        end
      end
    end
  end

  # Data associated with the QUERY RecommendationTriggerType.
  class QueryRecommendationTriggerData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text associated with the recommendation trigger.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::QueryResultType, QueryResultType,
    {KnowledgeContent, "KNOWLEDGE_CONTENT", ""},
    {IntentAnswer, "INTENT_ANSWER", ""},
    {GenerativeAnswer, "GENERATIVE_ANSWER", ""},
    {GenerativeAnswerChunk, "GENERATIVE_ANSWER_CHUNK", ""},
    {BlockedGenerativeAnswerChunk, "BLOCKED_GENERATIVE_ANSWER_CHUNK", ""},
    {IntentAnswerChunk, "INTENT_ANSWER_CHUNK", ""},
    {BlockedIntentAnswerChunk, "BLOCKED_INTENT_ANSWER_CHUNK", ""},
    {EmailResponseChunk, "EMAIL_RESPONSE_CHUNK", ""},
    {EmailOverviewChunk, "EMAIL_OVERVIEW_CHUNK", ""},
    {EmailGenerativeAnswerChunk, "EMAIL_GENERATIVE_ANSWER_CHUNK", ""},
    {CaseSummarizationChunk, "CASE_SUMMARIZATION_CHUNK", ""},
    {BlockedCaseSummarizationChunk, "BLOCKED_CASE_SUMMARIZATION_CHUNK", ""},
    {Notes, "NOTES", ""},
    {NotesChunk, "NOTES_CHUNK", ""},
    {BlockedNotesChunk, "BLOCKED_NOTES_CHUNK", ""},
  )

  # Information about the text to search for.
  class QueryTextInputData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text to search for.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The container quick response content.
  module QuickResponseContentProvider
    module Readers
      define_variant_readers(
        {as_content, Variants::Content, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the quick response.
      class Content
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_content, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Content | Unknown

    define_variant_factories(
      {content, Content, ::String},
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
                 when "content" then Variants::Content.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QuickResponseContentProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QuickResponseContentProvider",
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
              in Variants::Content then "content"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::QuickResponseContentProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::QuickResponseContentProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::QuickResponseContentProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::QuickResponseContentProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::QuickResponseContentProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # The content of the quick response stored in different media types.
  class QuickResponseContents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member plain_text : AWS::QConnect::QuickResponseContentProvider::Type, "plainText", converter: AWS::QConnect::QuickResponseContentProvider

    member markdown : AWS::QConnect::QuickResponseContentProvider::Type, "markdown", converter: AWS::QConnect::QuickResponseContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plain_text="
      io << "[REDACTED]"
      io << ", markdown="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the quick response.
  class QuickResponseData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the quick response.
    member quick_response_arn : ::String, "quickResponseArn", required: true

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The status of the quick response data.
    member status : (AWS::QConnect::QuickResponseStatus | ::String), "status", converter: AWS::QConnect::Converters::QuickResponseStatus, required: true

    # **Required.**
    # The timestamp when the quick response was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the quick response data was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Web Services Region where the quick response was last
    # modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The contents of the quick response.
    member contents : AWS::QConnect::QuickResponseContents, "contents"

    # The description of the quick response.
    member description : ::String, "description"

    # The configuration information of the user groups that the quick
    # response is accessible to.
    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # The Amazon Resource Name (ARN) of the user who last updated the quick
    # response data.
    member last_modified_by : ::String, "lastModifiedBy"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Connect Customer contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_arn="
      @quick_response_arn.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", contents="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The container of quick response data.
  module QuickResponseDataProvider
    module Readers
      define_variant_readers(
        {as_content, Variants::Content, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the quick response.
      class Content
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_content, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Content | Unknown

    define_variant_factories(
      {content, Content, ::String},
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
                 when "content" then Variants::Content.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QuickResponseDataProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QuickResponseDataProvider",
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
              in Variants::Content then "content"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::QuickResponseDataProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::QuickResponseDataProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::QuickResponseDataProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::QuickResponseDataProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::QuickResponseDataProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # The quick response fields to filter the quick response query results by.
  #
  # The following is the list of supported field names.
  #
  # - name
  # - description
  # - shortcutKey
  # - isActive
  # - channels
  # - language
  # - contentType
  # - createdTime
  # - lastModifiedTime
  # - lastModifiedBy
  # - groupingConfiguration.criteria
  # - groupingConfiguration.values
  class QuickResponseFilterField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute field to filter the quick responses by.
    member name : ::String, "name", required: true

    # **Required.**
    # The operator to use for filtering.
    member operator : (AWS::QConnect::QuickResponseFilterOperator | ::String), "operator", converter: AWS::QConnect::Converters::QuickResponseFilterOperator, required: true

    # The values of attribute field to filter the quick response by.
    member values : ::Array(::String), "values"

    # Whether to treat null value as a match for the attribute field.
    member include_no_existence : ::Bool, "includeNoExistence"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::QuickResponseFilterOperator, QuickResponseFilterOperator,
    {Equals, "EQUALS", ""},
    {Prefix, "PREFIX", ""},
  )

  # The quick response fields to order the quick response query results by.
  #
  # The following is the list of supported field names.
  #
  # - name
  # - description
  # - shortcutKey
  # - isActive
  # - channels
  # - language
  # - contentType
  # - createdTime
  # - lastModifiedTime
  # - lastModifiedBy
  # - groupingConfiguration.criteria
  # - groupingConfiguration.values
  class QuickResponseOrderField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute to order the quick response query results
    # by.
    member name : ::String, "name", required: true

    # The order at which the quick responses are sorted by.
    member order : (AWS::QConnect::Order | ::String), "order", converter: AWS::QConnect::Converters::Order

    define_shape_methods
  end

  # The quick response fields to query quick responses by.
  #
  # The following is the list of supported field names.
  #
  # - content
  # - name
  # - description
  # - shortcutKey
  class QuickResponseQueryField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute to query the quick responses by.
    member name : ::String, "name", required: true

    # **Required.**
    # The values of the attribute to query the quick responses by.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for matching attribute field values in the query.
    member operator : (AWS::QConnect::QuickResponseQueryOperator | ::String), "operator", converter: AWS::QConnect::Converters::QuickResponseQueryOperator, required: true

    # Whether the query expects only exact matches on the attribute field
    # values. The results of the query will only include exact matches if
    # this parameter is set to false.
    member allow_fuzziness : ::Bool, "allowFuzziness"

    # The importance of the attribute field when calculating query result
    # relevancy scores. The value set for this parameter affects the
    # ordering of search results.
    member priority : (AWS::QConnect::Priority | ::String), "priority", converter: AWS::QConnect::Converters::Priority

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::QuickResponseQueryOperator, QuickResponseQueryOperator,
    {Contains, "CONTAINS", ""},
    {ContainsAndPrefix, "CONTAINS_AND_PREFIX", ""},
  )

  # Information about the import job.
  class QuickResponseSearchExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The quick response query expressions.
    member queries : ::Array(AWS::QConnect::QuickResponseQueryField), "queries"

    # The configuration of filtering rules applied to quick response query
    # results.
    member filters : ::Array(AWS::QConnect::QuickResponseFilterField), "filters"

    # The quick response attribute fields on which the query results are
    # ordered.
    member order_on_field : AWS::QConnect::QuickResponseOrderField, "orderOnField"

    define_shape_methods
  end

  # The result of quick response search.
  class QuickResponseSearchResultData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the quick response.
    member quick_response_arn : ::String, "quickResponseArn", required: true

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The resource status of the quick response.
    member status : (AWS::QConnect::QuickResponseStatus | ::String), "status", converter: AWS::QConnect::Converters::QuickResponseStatus, required: true

    # **Required.**
    # The contents of the quick response.
    member contents : AWS::QConnect::QuickResponseContents, "contents", required: true

    # **Required.**
    # The timestamp when the quick response was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the quick response search result data was last
    # modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Whether the quick response is active.
    member is_active : ::Bool, "isActive", required: true

    # The Amazon Web Services Region where the quick response was last
    # modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The description of the quick response.
    member description : ::String, "description"

    # The configuration information of the user groups that the quick
    # response is accessible to.
    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # The Amazon Resource Name (ARN) of the user who last updated the quick
    # response search result data.
    member last_modified_by : ::String, "lastModifiedBy"

    # The Connect Customer contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written.
    member language : ::String, "language"

    # The user defined contact attributes that are not resolved when the
    # search result is returned.
    member attributes_not_interpolated : ::Array(::String), "attributesNotInterpolated"

    # The user defined contact attributes that are resolved when the search
    # result is returned.
    member attributes_interpolated : ::Array(::String), "attributesInterpolated"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_arn="
      @quick_response_arn.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", contents="
      io << "[REDACTED]"
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", attributes_not_interpolated="
      io << "[REDACTED]"
      io << ", attributes_interpolated="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::QuickResponseStatus, QuickResponseStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Created, "CREATED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # The summary information about the quick response.
  class QuickResponseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the quick response.
    member quick_response_arn : ::String, "quickResponseArn", required: true

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the quick response.
    member name : ::String, "name", required: true

    # **Required.**
    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The resource status of the quick response.
    member status : (AWS::QConnect::QuickResponseStatus | ::String), "status", converter: AWS::QConnect::Converters::QuickResponseStatus, required: true

    # **Required.**
    # The timestamp when the quick response was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the quick response summary was last modified.
    member last_modified_time : ::Time, "lastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Web Services Region where the quick response was last
    # modified.
    member last_modified_region : ::String, "lastModifiedRegion"

    # The description of the quick response.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the user who last updated the quick
    # response data.
    member last_modified_by : ::String, "lastModifiedBy"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Connect Customer contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response_arn="
      @quick_response_arn.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_time="
      @created_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ", last_modified_region="
      @last_modified_region.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", last_modified_by="
      @last_modified_by.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Details about the source content ranking data.
  class RankingData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The relevance level of the recommendation.
    member relevance_score : ::Float64, "relevanceScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The relevance score of the content.
    member relevance_level : (AWS::QConnect::RelevanceLevel | ::String), "relevanceLevel", converter: AWS::QConnect::Converters::RelevanceLevel

    define_shape_methods
  end

  # Information about the recommendation.
  class RecommendationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # The recommended document.
    member document : AWS::QConnect::Document, "document"

    # The relevance score of the recommendation.
    member relevance_score : ::Float64, "relevanceScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # The relevance level of the recommendation.
    member relevance_level : (AWS::QConnect::RelevanceLevel | ::String), "relevanceLevel", converter: AWS::QConnect::Converters::RelevanceLevel

    # The type of recommendation.
    member type_ : (AWS::QConnect::RecommendationType | ::String), "type", converter: AWS::QConnect::Converters::RecommendationType

    # Summary of the recommended content.
    member data : AWS::QConnect::DataSummary, "data"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_id="
      @recommendation_id.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ", relevance_score="
      @relevance_score.inspect(io)
      io << ", relevance_level="
      @relevance_level.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::RecommendationSourceType, RecommendationSourceType,
    {IssueDetection, "ISSUE_DETECTION", ""},
    {RuleEvaluation, "RULE_EVALUATION", ""},
    {Other, "OTHER", ""},
  )

  # A recommendation trigger provides context on the event that produced the
  # referenced recommendations. Recommendations are only referenced in
  # `recommendationIds` by a single RecommendationTrigger.
  class RecommendationTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the recommendation trigger.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of recommendation trigger.
    member type_ : (AWS::QConnect::RecommendationTriggerType | ::String), "type", converter: AWS::QConnect::Converters::RecommendationTriggerType, required: true

    # **Required.**
    # The source of the recommendation trigger.
    #
    # - ISSUE_DETECTION: The corresponding recommendations were triggered by
    #   a Contact Lens issue.
    # - RULE_EVALUATION: The corresponding recommendations were triggered by
    #   a Contact Lens rule.
    member source : (AWS::QConnect::RecommendationSourceType | ::String), "source", converter: AWS::QConnect::Converters::RecommendationSourceType, required: true

    # **Required.**
    # A union type containing information related to the trigger.
    member data : AWS::QConnect::RecommendationTriggerData::Type, "data", converter: AWS::QConnect::RecommendationTriggerData, required: true

    # **Required.**
    # The identifiers of the recommendations.
    member recommendation_ids : ::Array(::String), "recommendationIds", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ", recommendation_ids="
      @recommendation_ids.inspect(io)
      io << ">"
    end
  end

  # A union type containing information related to the trigger.
  module RecommendationTriggerData
    module Readers
      define_variant_readers(
        {as_query, Variants::Query, AWS::QConnect::QueryRecommendationTriggerData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Data associated with the QUERY RecommendationTriggerType.
      class Query
        getter value : AWS::QConnect::QueryRecommendationTriggerData

        def initialize(@value : AWS::QConnect::QueryRecommendationTriggerData)
        end

        include Readers
        override_variant_reader(as_query, AWS::QConnect::QueryRecommendationTriggerData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::QueryRecommendationTriggerData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Query | Unknown

    define_variant_factories(
      {query, Query, AWS::QConnect::QueryRecommendationTriggerData},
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
                 when "query" then Variants::Query.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecommendationTriggerData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecommendationTriggerData",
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
              in Variants::Query then "query"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::RecommendationTriggerData::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::RecommendationTriggerData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::RecommendationTriggerData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::RecommendationTriggerData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::RecommendationTriggerData.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::RecommendationTriggerType, RecommendationTriggerType,
    {Query, "QUERY", ""},
    {Generative, "GENERATIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::RecommendationType, RecommendationType,
    {KnowledgeContent, "KNOWLEDGE_CONTENT", ""},
    {GenerativeResponse, "GENERATIVE_RESPONSE", ""},
    {GenerativeAnswer, "GENERATIVE_ANSWER", ""},
    {DetectedIntent, "DETECTED_INTENT", ""},
    {GenerativeAnswerChunk, "GENERATIVE_ANSWER_CHUNK", ""},
    {BlockedGenerativeAnswerChunk, "BLOCKED_GENERATIVE_ANSWER_CHUNK", ""},
    {IntentAnswerChunk, "INTENT_ANSWER_CHUNK", ""},
    {BlockedIntentAnswerChunk, "BLOCKED_INTENT_ANSWER_CHUNK", ""},
    {EmailResponseChunk, "EMAIL_RESPONSE_CHUNK", ""},
    {EmailOverviewChunk, "EMAIL_OVERVIEW_CHUNK", ""},
    {EmailGenerativeAnswerChunk, "EMAIL_GENERATIVE_ANSWER_CHUNK", ""},
    {CaseSummarizationChunk, "CASE_SUMMARIZATION_CHUNK", ""},
    {BlockedCaseSummarizationChunk, "BLOCKED_CASE_SUMMARIZATION_CHUNK", ""},
    {SuggestedMessage, "SUGGESTED_MESSAGE", ""},
    {NotesChunk, "NOTES_CHUNK", ""},
    {BlockedNotesChunk, "BLOCKED_NOTES_CHUNK", ""},
    {ProactiveRecommendation, "PROACTIVE_RECOMMENDATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ReferenceType, ReferenceType,
    {WebCrawler, "WEB_CRAWLER", ""},
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {BedrockKbS3, "BEDROCK_KB_S3", ""},
    {BedrockKbWeb, "BEDROCK_KB_WEB", ""},
    {BedrockKbConfluence, "BEDROCK_KB_CONFLUENCE", ""},
    {BedrockKbSalesforce, "BEDROCK_KB_SALESFORCE", ""},
    {BedrockKbSharepoint, "BEDROCK_KB_SHAREPOINT", ""},
    {BedrockKbKendra, "BEDROCK_KB_KENDRA", ""},
    {BedrockKbCustomDocument, "BEDROCK_KB_CUSTOM_DOCUMENT", ""},
    {BedrockKbSql, "BEDROCK_KB_SQL", ""},
  )

  class RegisterAssistantReplicaKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The replica Region KMS key to register for the assistant.
    member replica_kms_key : AWS::QConnect::ReplicaKmsKey, "replicaKmsKey", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterAssistantReplicaKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member assistant : AWS::QConnect::AssistantData, "assistant", required: true

    define_shape_methods
  end

  class RegisterKnowledgeBaseReplicaKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The replica Region KMS key to register for the knowledge base.
    member replica_kms_key : AWS::QConnect::ReplicaKmsKey, "replicaKmsKey", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterKnowledgeBaseReplicaKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member knowledge_base : AWS::QConnect::KnowledgeBaseData, "knowledgeBase", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::Relevance, Relevance,
    {Helpful, "HELPFUL", ""},
    {NotHelpful, "NOT_HELPFUL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::RelevanceLevel, RelevanceLevel,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  class RemoveAssistantAIAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The type of the AI Agent being removed for use by default from the
    # Amazon Q in Connect Assistant.
    member ai_agent_type : (AWS::QConnect::AIAgentType | ::String), "aiAgentType", converter: AWS::QConnect::Converters::AIAgentType, ignore_serialize: true, required: true, http: {location: :query, wire: "aiAgentType"}

    # The orchestrator use case for the AI Agent being removed.
    member orchestrator_use_case : ::String, "orchestratorUseCase", ignore_serialize: true, http: {location: :query, wire: "orchestratorUseCase"}

    define_shape_methods
  end

  class RemoveAssistantAIAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RemoveKnowledgeBaseTemplateUriRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class RemoveKnowledgeBaseTemplateUriResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RenderMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # **Required.**
    # An object that specifies the values to use for variables in the
    # message template. This object contains different categories of
    # key-value pairs. Each key defines a variable or placeholder in the
    # message template. The corresponding value defines the value for that
    # variable.
    member attributes : AWS::QConnect::MessageTemplateAttributes, "attributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RenderMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the message template.
    member content : AWS::QConnect::MessageTemplateContentProvider::Type, "content", converter: AWS::QConnect::MessageTemplateContentProvider

    # The source configuration of the message template.
    member source_configuration_summary : AWS::QConnect::MessageTemplateSourceConfigurationSummary::Type, "sourceConfigurationSummary", converter: AWS::QConnect::MessageTemplateSourceConfigurationSummary

    # The attribute keys that are not resolved.
    member attributes_not_interpolated : ::Array(::String), "attributesNotInterpolated"

    # The message template attachments.
    member attachments : ::Array(AWS::QConnect::MessageTemplateAttachment), "attachments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", source_configuration_summary="
      io << "[REDACTED]"
      io << ", attributes_not_interpolated="
      io << "[REDACTED]"
      io << ", attachments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about how to render the content.
  class RenderingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A URI template containing exactly one variable in
    # `${variableName}`format. This can only be set for `EXTERNAL` knowledge
    # bases. For Salesforce, ServiceNow, and Zendesk, the variable must be
    # one of the following:
    #
    # - Salesforce: `Id`, `ArticleNumber`, `VersionNumber`, `Title`,
    #   `PublishStatus`, or `IsDeleted`
    # - ServiceNow: `number`, `short_description`, `sys_mod_count`,
    #   `workflow_state`, or `active`
    # - Zendesk: `id`, `title`, `updated_at`, or `draft`
    #
    # The variable is replaced with the actual value for a piece of content
    # when calling
    # [GetContent](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_GetContent.html).
    member template_uri : ::String, "templateUri"

    define_shape_methods
  end

  # Contains information about the KMS key used to encrypt data in a replica
  # Amazon Web Services Region, including its Amazon Resource Name (ARN).
  class ReplicaKmsKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the KMS key in the replica Region.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request reached the service more than 15 minutes after the date
  # stamp on the request or more than 15 minutes after the request
  # expiration date (such as for pre-signed URLs), or the date stamp on the
  # request is more than 15 minutes in the future.
  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The specified resource name.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Information about the result.
  class ResultData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the result data.
    member result_id : ::String, "resultId", required: true

    # The document.
    member document : AWS::QConnect::Document, "document"

    # The relevance score of the results.
    member relevance_score : ::Float64, "relevanceScore", default: 0.0, converter: AWS::JSON::Float64Converter

    # Summary of the recommended content.
    member data : AWS::QConnect::DataSummary, "data"

    # The type of the query result.
    member type_ : (AWS::QConnect::QueryResultType | ::String), "type", converter: AWS::QConnect::Converters::QueryResultType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_id="
      @result_id.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ", relevance_score="
      @relevance_score.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  # Configuration for content retrieval operations.
  class RetrievalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The knowledge source configuration for content retrieval.
    member knowledge_source : AWS::QConnect::KnowledgeSource::Type, "knowledgeSource", converter: AWS::QConnect::KnowledgeSource, required: true

    # The filter configuration for content retrieval.
    member filter : AWS::QConnect::RetrievalFilterConfiguration::Type, "filter", converter: AWS::QConnect::RetrievalFilterConfiguration

    # The number of results to retrieve.
    member number_of_results : ::Int32, "numberOfResults"

    # Override setting for the knowledge base search type during retrieval.
    member override_knowledge_base_search_type : (AWS::QConnect::KnowledgeBaseSearchType | ::String), "overrideKnowledgeBaseSearchType", converter: AWS::QConnect::Converters::KnowledgeBaseSearchType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_source="
      @knowledge_source.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ", number_of_results="
      @number_of_results.inspect(io)
      io << ", override_knowledge_base_search_type="
      @override_knowledge_base_search_type.inspect(io)
      io << ">"
    end
  end

  # Configuration for filtering content during retrieval operations.
  module RetrievalFilterConfiguration
    module Readers
      define_variant_readers(
        {as_and_all, Variants::AndAll, ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type)},
        {as_equals, Variants::Equals, AWS::QConnect::FilterAttribute},
        {as_greater_than, Variants::GreaterThan, AWS::QConnect::FilterAttribute},
        {as_greater_than_or_equals, Variants::GreaterThanOrEquals, AWS::QConnect::FilterAttribute},
        {as_in_v, Variants::In, AWS::QConnect::FilterAttribute},
        {as_less_than, Variants::LessThan, AWS::QConnect::FilterAttribute},
        {as_less_than_or_equals, Variants::LessThanOrEquals, AWS::QConnect::FilterAttribute},
        {as_list_contains, Variants::ListContains, AWS::QConnect::FilterAttribute},
        {as_not_equals, Variants::NotEquals, AWS::QConnect::FilterAttribute},
        {as_not_in, Variants::NotIn, AWS::QConnect::FilterAttribute},
        {as_or_all, Variants::OrAll, ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type)},
        {as_starts_with, Variants::StartsWith, AWS::QConnect::FilterAttribute},
        {as_string_contains, Variants::StringContains, AWS::QConnect::FilterAttribute},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Filter configuration that requires all conditions to be met.
      class AndAll
        getter value : ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type)

        def initialize(@value : ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type))
        end

        include Readers
        override_variant_reader(as_and_all, ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::QConnect::RetrievalFilterConfiguration::Type
          pull.read_array { arr << AWS::QConnect::RetrievalFilterConfiguration.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::QConnect::RetrievalFilterConfiguration::JSONArrayConverter.to_json(value, json)
        end
      end

      # Filter configuration for exact equality matching.
      class Equals
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_equals, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for greater than comparison.
      class GreaterThan
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for greater than or equal comparison.
      class GreaterThanOrEquals
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than_or_equals, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for membership in a set of values.
      class In
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_in_v, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for less than comparison.
      class LessThan
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for less than or equal comparison.
      class LessThanOrEquals
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than_or_equals, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for checking if a list contains a value.
      class ListContains
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_list_contains, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for inequality matching.
      class NotEquals
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_not_equals, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for exclusion from a set of values.
      class NotIn
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_not_in, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration where any condition can be met.
      class OrAll
        getter value : ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type)

        def initialize(@value : ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type))
        end

        include Readers
        override_variant_reader(as_or_all, ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::QConnect::RetrievalFilterConfiguration::Type
          pull.read_array { arr << AWS::QConnect::RetrievalFilterConfiguration.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::QConnect::RetrievalFilterConfiguration::JSONArrayConverter.to_json(value, json)
        end
      end

      # Filter configuration for prefix matching.
      class StartsWith
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_starts_with, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter configuration for substring matching.
      class StringContains
        getter value : AWS::QConnect::FilterAttribute

        def initialize(@value : AWS::QConnect::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_string_contains, AWS::QConnect::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AndAll | Variants::Equals | Variants::GreaterThan | Variants::GreaterThanOrEquals | Variants::In | Variants::LessThan | Variants::LessThanOrEquals | Variants::ListContains | Variants::NotEquals | Variants::NotIn | Variants::OrAll | Variants::StartsWith | Variants::StringContains | Unknown

    define_variant_factories(
      {and_all, AndAll, ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type)},
      {equals, Equals, AWS::QConnect::FilterAttribute},
      {greater_than, GreaterThan, AWS::QConnect::FilterAttribute},
      {greater_than_or_equals, GreaterThanOrEquals, AWS::QConnect::FilterAttribute},
      {in_v, In, AWS::QConnect::FilterAttribute},
      {less_than, LessThan, AWS::QConnect::FilterAttribute},
      {less_than_or_equals, LessThanOrEquals, AWS::QConnect::FilterAttribute},
      {list_contains, ListContains, AWS::QConnect::FilterAttribute},
      {not_equals, NotEquals, AWS::QConnect::FilterAttribute},
      {not_in, NotIn, AWS::QConnect::FilterAttribute},
      {or_all, OrAll, ::Array(AWS::QConnect::RetrievalFilterConfiguration::Type)},
      {starts_with, StartsWith, AWS::QConnect::FilterAttribute},
      {string_contains, StringContains, AWS::QConnect::FilterAttribute},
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
                 when "andAll"              then Variants::AndAll.new(pull)
                 when "equals"              then Variants::Equals.new(pull)
                 when "greaterThan"         then Variants::GreaterThan.new(pull)
                 when "greaterThanOrEquals" then Variants::GreaterThanOrEquals.new(pull)
                 when "in"                  then Variants::In.new(pull)
                 when "lessThan"            then Variants::LessThan.new(pull)
                 when "lessThanOrEquals"    then Variants::LessThanOrEquals.new(pull)
                 when "listContains"        then Variants::ListContains.new(pull)
                 when "notEquals"           then Variants::NotEquals.new(pull)
                 when "notIn"               then Variants::NotIn.new(pull)
                 when "orAll"               then Variants::OrAll.new(pull)
                 when "startsWith"          then Variants::StartsWith.new(pull)
                 when "stringContains"      then Variants::StringContains.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RetrievalFilterConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RetrievalFilterConfiguration",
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
              in Variants::AndAll              then "andAll"
              in Variants::Equals              then "equals"
              in Variants::GreaterThan         then "greaterThan"
              in Variants::GreaterThanOrEquals then "greaterThanOrEquals"
              in Variants::In                  then "in"
              in Variants::LessThan            then "lessThan"
              in Variants::LessThanOrEquals    then "lessThanOrEquals"
              in Variants::ListContains        then "listContains"
              in Variants::NotEquals           then "notEquals"
              in Variants::NotIn               then "notIn"
              in Variants::OrAll               then "orAll"
              in Variants::StartsWith          then "startsWith"
              in Variants::StringContains      then "stringContains"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::RetrievalFilterConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::RetrievalFilterConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::RetrievalFilterConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::RetrievalFilterConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::RetrievalFilterConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # An error returned for a single assistant association whose knowledge
  # base retrieval failed during a `Retrieve` operation. The overall
  # operation still succeeds and returns the results from the associations
  # that were queried successfully.
  class RetrieveError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the assistant association whose knowledge base
    # retrieval failed.
    member association_id : ::String, "associationId", required: true

    # **Required.**
    # The error code that categorizes the retrieval failure for the
    # assistant association.
    member code : (AWS::QConnect::RetrieveErrorCode | ::String), "code", converter: AWS::QConnect::Converters::RetrieveErrorCode, required: true

    # **Required.**
    # A human-readable description of the retrieval failure for the
    # assistant association.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The error code that categorizes a per-association retrieval failure.
  #
  # - `ACCESS_DENIED` – you do not have permission to retrieve from the
  #   knowledge base for the assistant association.
  # - `RESOURCE_NOT_FOUND` – the assistant association or its knowledge
  #   base could not be found.
  # - `VALIDATION_ERROR` – the retrieval request or the knowledge base
  #   configuration for the assistant association was not valid.
  # - `THROTTLED` – the retrieval request for the assistant association
  #   was throttled.
  # - `DEPENDENCY_FAILED` – a dependency required to query the assistant
  #   association failed.
  # - `INTERNAL_SERVER_ERROR` – an internal error occurred while querying
  #   the assistant association.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::RetrieveErrorCode, RetrieveErrorCode,
    {AccessDenied, "ACCESS_DENIED", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {ValidationError, "VALIDATION_ERROR", ""},
    {Throttled, "THROTTLED", ""},
    {DependencyFailed, "DEPENDENCY_FAILED", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  class RetrieveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant for content
    # retrieval.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The configuration for the content retrieval operation.
    member retrieval_configuration : AWS::QConnect::RetrievalConfiguration, "retrievalConfiguration", required: true

    # **Required.**
    # The query for content retrieval.
    member retrieval_query : ::String, "retrievalQuery", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", retrieval_configuration="
      io << "[REDACTED]"
      io << ", retrieval_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RetrieveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the content retrieval operation.
    member results : ::Array(AWS::QConnect::RetrieveResult), "results", required: true

    # The per-association errors returned when one or more knowledge base
    # associations fail during a `Retrieve` operation that spans multiple
    # assistant associations. The overall operation still succeeds and
    # returns the results from the associations that were queried
    # successfully. This list contains one entry for each association that
    # failed, up to a maximum of five.
    member errors : ::Array(AWS::QConnect::RetrieveError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # A single result from a content retrieval operation.
  class RetrieveResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the assistant association for the retrieved result.
    member association_id : ::String, "associationId", required: true

    # **Required.**
    # The URL, URI, or ID of the retrieved content when available, or a UUID
    # when unavailable.
    member source_id : ::String, "sourceId", required: true

    # **Required.**
    # A type to define the KB origin of a retrieved content.
    member reference_type : (AWS::QConnect::ReferenceType | ::String), "referenceType", converter: AWS::QConnect::Converters::ReferenceType, required: true

    # **Required.**
    # The text content of the retrieved result.
    member content_text : ::String, "contentText", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_id="
      @association_id.inspect(io)
      io << ", source_id="
      io << "[REDACTED]"
      io << ", reference_type="
      @reference_type.inspect(io)
      io << ", content_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The reason a sub-agent returned control to the calling agent.
  #
  # - `COMPLETE` – the request was fulfilled.
  # - `COMPLETE_WITH_ERROR` – the sub-agent attempted the request but
  #   could not fully complete it.
  # - `ESCALATE` – the conversation should be transferred to a human
  #   agent.
  # - `OUT_OF_DOMAIN` – the request fell outside the sub-agent's domain of
  #   expertise.
  ::AWS::Core.define_aws_enum(::AWS::QConnect::ReturnReason, ReturnReason,
    {Complete, "COMPLETE", ""},
    {CompleteWithError, "COMPLETE_WITH_ERROR", ""},
    {Escalate, "ESCALATE", ""},
    {OutOfDomain, "OUT_OF_DOMAIN", ""},
  )

  # The list of key-value pairs that are stored on the session.
  class RuntimeSessionData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the data stored on the session.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the data stored on the session.
    member value : AWS::QConnect::RuntimeSessionDataValue::Type, "value", converter: AWS::QConnect::RuntimeSessionDataValue, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A union type that specifies the data stored on the session.
  module RuntimeSessionDataValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The string value of the data stored on the session.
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
    end

    alias Type = Variants::StringValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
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
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RuntimeSessionDataValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RuntimeSessionDataValue",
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
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::RuntimeSessionDataValue::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::RuntimeSessionDataValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::RuntimeSessionDataValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::RuntimeSessionDataValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::RuntimeSessionDataValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The content of the message template that applies to the SMS channel
  # subtype.
  class SMSMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body to use in SMS messages.
    member body : AWS::QConnect::SMSMessageTemplateContentBody, "body"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The body to use in SMS messages.
  class SMSMessageTemplateContentBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message body to use in SMS messages.
    member plain_text : AWS::QConnect::MessageTemplateBodyContentProvider::Type, "plainText", converter: AWS::QConnect::MessageTemplateBodyContentProvider

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plain_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The search expression to filter results.
    member search_expression : AWS::QConnect::SearchExpression, "searchExpression", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class SearchContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the content.
    member content_summaries : ::Array(AWS::QConnect::ContentSummary), "contentSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The search expression.
  class SearchExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The search expression filters.
    member filters : ::Array(AWS::QConnect::Filter), "filters", required: true

    define_shape_methods
  end

  class SearchMessageTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The search expression for querying the message template.
    member search_expression : AWS::QConnect::MessageTemplateSearchExpression, "searchExpression", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class SearchMessageTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the message template search.
    member results : ::Array(AWS::QConnect::MessageTemplateSearchResultData), "results", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchQuickResponsesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should be a QUICK_RESPONSES
    # type knowledge base. Can be either the ID or the ARN. URLs cannot
    # contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The search expression for querying the quick response.
    member search_expression : AWS::QConnect::QuickResponseSearchExpression, "searchExpression", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The [user-defined Connect Customer contact
    # attributes](https://docs.aws.amazon.com/connect/latest/adminguide/connect-attrib-list.html#user-defined-attributes)
    # to be resolved when search results are returned.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", search_expression="
      @search_expression.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchQuickResponsesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the quick response search.
    member results : ::Array(AWS::QConnect::QuickResponseSearchResultData), "results", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class SearchSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The search expression to filter results.
    member search_expression : AWS::QConnect::SearchExpression, "searchExpression", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class SearchSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary information about the sessions.
    member session_summaries : ::Array(AWS::QConnect::SessionSummary), "sessionSummaries", required: true

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A URL for crawling.
  class SeedUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # URL for crawling
    member url : ::String, "url"

    define_shape_methods
  end

  # The configuration for AI Agents of type SELF_SERVICE.
  class SelfServiceAIAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AI Prompt identifier for the Self Service Pre-Processing prompt
    # used by the SELF_SERVICE AI Agent
    member self_service_pre_processing_ai_prompt_id : ::String, "selfServicePreProcessingAIPromptId"

    # The AI Prompt identifier for the Self Service Answer Generation prompt
    # used by the SELF_SERVICE AI Agent
    member self_service_answer_generation_ai_prompt_id : ::String, "selfServiceAnswerGenerationAIPromptId"

    # The AI Guardrail identifier used by the SELF_SERVICE AI Agent.
    member self_service_ai_guardrail_id : ::String, "selfServiceAIGuardrailId"

    # The association configurations for overriding behavior on this AI
    # Agent.
    member association_configurations : ::Array(AWS::QConnect::AssociationConfiguration), "associationConfigurations"

    define_shape_methods
  end

  # The conversation history data to included in conversation context data
  # before the Amazon Q in Connect session.
  class SelfServiceConversationHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of turn of the conversation history data.
    member turn_number : ::Int32, "turnNumber", default: 0

    # The input transcript of the conversation history data.
    member input_transcript : ::String, "inputTranscript"

    # The bot response of the conversation history data.
    member bot_response : ::String, "botResponse"

    # The timestamp of the conversation history entry.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " turn_number="
      @turn_number.inspect(io)
      io << ", input_transcript="
      io << "[REDACTED]"
      io << ", bot_response="
      io << "[REDACTED]"
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ">"
    end
  end

  # Settings for semantic document chunking for a data source. Semantic
  # chunking splits a document into smaller documents based on groups of
  # similar content derived from the text with natural language processing.
  class SemanticChunkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of tokens that a chunk can contain.
    member max_tokens : ::Int32, "maxTokens", required: true

    # **Required.**
    # The buffer size.
    member buffer_size : ::Int32, "bufferSize", required: true

    # **Required.**
    # The dissimilarity threshold for splitting chunks.
    member breakpoint_percentile_threshold : ::Int32, "breakpointPercentileThreshold", required: true

    define_shape_methods
  end

  class SendMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The message type.
    member type_ : (AWS::QConnect::MessageType | ::String), "type", converter: AWS::QConnect::Converters::MessageType, required: true

    # **Required.**
    # The message data to submit to the Amazon Q in Connect session.
    member message : AWS::QConnect::MessageInput, "message", required: true

    # The identifier of the AI Agent to use for processing the message.
    member ai_agent_id : ::String, "aiAgentId"

    # The conversation context before the Amazon Q in Connect session.
    member conversation_context : AWS::QConnect::ConversationContext, "conversationContext"

    # The configuration of the
    # [SendMessage](https://docs.aws.amazon.com/connect/latest/APIReference/API_amazon-q-connect_SendMessage.html)
    # request.
    member configuration : AWS::QConnect::MessageConfiguration, "configuration"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the AWS SDK populates
    # this field.For more information about idempotency, see Making retries
    # safe with idempotent APIs.
    member client_token : ::String, "clientToken"

    # The orchestrator use case for message processing.
    member orchestrator_use_case : ::String, "orchestratorUseCase"

    # Additional metadata for the message.
    member metadata : ::Hash(::String, ::String), "metadata"

    # Request identifier from the origin system, used for end-to-end tracing
    # across spans.
    member origin_request_id : ::String, "originRequestId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", ai_agent_id="
      @ai_agent_id.inspect(io)
      io << ", conversation_context="
      io << "[REDACTED]"
      io << ", configuration="
      @configuration.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", orchestrator_use_case="
      @orchestrator_use_case.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", origin_request_id="
      @origin_request_id.inspect(io)
      io << ">"
    end
  end

  class SendMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the submitted message.
    member request_message_id : ::String, "requestMessageId", required: true

    # **Required.**
    # The token for the next message, used by GetNextMessage.
    member next_message_token : ::String, "nextMessageToken", required: true

    # The configuration of the
    # [SendMessage](https://docs.aws.amazon.com/connect/latest/APIReference/API_amazon-q-connect_SendMessage.html)
    # request.
    member configuration : AWS::QConnect::MessageConfiguration, "configuration"

    define_shape_methods
  end

  # The configuration information for the customer managed key used for
  # encryption.
  class ServerSideEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The customer managed key used for encryption. For more information
    # about setting up a customer managed key for Amazon Q in Connect, see
    # [Enable Amazon Q in Connect for your
    # instance](https://docs.aws.amazon.com/connect/latest/adminguide/enable-q.html).
    # For information about valid ID values, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id).
    member kms_key_id : ::String, "kmsKeyId"

    # The list of KMS keys used to encrypt data for this resource's replicas
    # in other Amazon Web Services Regions. Each entry corresponds to a
    # Region where a replica is configured.
    member replica_kms_keys : ::Array(AWS::QConnect::ReplicaKmsKey), "replicaKmsKeys"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You've exceeded your service quota. To perform the requested action,
  # remove some of the relevant resources, or use service quotas to request
  # a service quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about the session.
  class SessionData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The name of the session.
    member name : ::String, "name", required: true

    # The description of the session.
    member description : ::String, "description"

    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration information for the session integration.
    member integration_configuration : AWS::QConnect::SessionIntegrationConfiguration, "integrationConfiguration"

    # An object that can be used to specify Tag conditions.
    member tag_filter : AWS::QConnect::TagFilter::Type, "tagFilter", converter: AWS::QConnect::TagFilter

    # The configuration of the AI Agents (mapped by AI Agent Type to AI
    # Agent version) that should be used by Amazon Q in Connect for this
    # Session.
    member ai_agent_configuration : ::Hash((AWS::QConnect::AIAgentType | ::String), AWS::QConnect::AIAgentConfigurationData), "aiAgentConfiguration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QConnect::AIAgentType, AWS::JSON::IdentityConverter(AWS::QConnect::AIAgentConfigurationData))

    # The origin of the Session to be listed. `SYSTEM` for a default Session
    # created by Amazon Q in Connect or `CUSTOMER` for a Session created by
    # calling
    # [CreateSession](https://docs.aws.amazon.com/connect/latest/APIReference/API_amazon-q-connect_CreateSession.html)
    # API.
    member origin : (AWS::QConnect::Origin | ::String), "origin", converter: AWS::QConnect::Converters::Origin

    # The list of orchestrator configurations for the session.
    member orchestrator_configuration_list : ::Array(AWS::QConnect::OrchestratorConfigurationEntry), "orchestratorConfigurationList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::SessionDataNamespace, SessionDataNamespace,
    {Custom, "Custom", ""},
  )

  # The configuration information for the session integration.
  class SessionIntegrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the integrated Amazon SNS topic used
    # for streaming chat messages.
    member topic_integration_arn : ::String, "topicIntegrationArn"

    define_shape_methods
  end

  # Summary information about the session.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant.
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q in Connect assistant.
    member assistant_arn : ::String, "assistantArn", required: true

    define_shape_methods
  end

  # Configuration information about the external data source.
  module SourceConfiguration
    module Readers
      define_variant_readers(
        {as_app_integrations, Variants::AppIntegrations, AWS::QConnect::AppIntegrationsConfiguration},
        {as_managed_source_configuration, Variants::ManagedSourceConfiguration, AWS::QConnect::ManagedSourceConfiguration::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration information for Amazon AppIntegrations to automatically
      # ingest content.
      class AppIntegrations
        getter value : AWS::QConnect::AppIntegrationsConfiguration

        def initialize(@value : AWS::QConnect::AppIntegrationsConfiguration)
        end

        include Readers
        override_variant_reader(as_app_integrations, AWS::QConnect::AppIntegrationsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::AppIntegrationsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Source configuration for managed resources.
      class ManagedSourceConfiguration
        getter value : AWS::QConnect::ManagedSourceConfiguration::Type

        def initialize(@value : AWS::QConnect::ManagedSourceConfiguration::Type)
        end

        include Readers
        override_variant_reader(as_managed_source_configuration, AWS::QConnect::ManagedSourceConfiguration::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ManagedSourceConfiguration.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::QConnect::ManagedSourceConfiguration.to_json(value, json)
        end
      end
    end

    alias Type = Variants::AppIntegrations | Variants::ManagedSourceConfiguration | Unknown

    define_variant_factories(
      {app_integrations, AppIntegrations, AWS::QConnect::AppIntegrationsConfiguration},
      {managed_source_configuration, ManagedSourceConfiguration, AWS::QConnect::ManagedSourceConfiguration::Type},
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
                 when "appIntegrations"            then Variants::AppIntegrations.new(pull)
                 when "managedSourceConfiguration" then Variants::ManagedSourceConfiguration.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceConfiguration",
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
              in Variants::AppIntegrations            then "appIntegrations"
              in Variants::ManagedSourceConfiguration then "managedSourceConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::SourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::SourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::SourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::SourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::SourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Details about the source content data.
  class SourceContentDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the source content.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the source content.
    member type_ : (AWS::QConnect::SourceContentType | ::String), "type", converter: AWS::QConnect::Converters::SourceContentType, required: true

    # **Required.**
    # Details about the source content text data.
    member text_data : AWS::QConnect::TextData, "textData", required: true

    # **Required.**
    # Details about the source content ranking data.
    member ranking_data : AWS::QConnect::RankingData, "rankingData", required: true

    # Contains information about where the text with a citation begins and
    # ends in the generated output.
    member citation_span : AWS::QConnect::CitationSpan, "citationSpan"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", text_data="
      io << "[REDACTED]"
      io << ", ranking_data="
      @ranking_data.inspect(io)
      io << ", citation_span="
      @citation_span.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::SourceContentType, SourceContentType,
    {KnowledgeContent, "KNOWLEDGE_CONTENT", ""},
  )

  # A span represents a unit of work during AI agent execution, capturing
  # timing, status, and contextual attributes.
  class Span
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique span identifier
    member span_id : ::String, "spanId", required: true

    # **Required.**
    # UUID of the Connect AI Assistant resource
    member assistant_id : ::String, "assistantId", required: true

    # **Required.**
    # UUID of the Connect AI Session resource
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # Service-defined operation name
    member span_name : ::String, "spanName", required: true

    # **Required.**
    # Operation relationship type
    member span_type : (AWS::QConnect::SpanType | ::String), "spanType", converter: AWS::QConnect::Converters::SpanType, required: true

    # **Required.**
    # Operation start time in milliseconds since epoch
    member start_timestamp : ::Time, "startTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Operation end time in milliseconds since epoch
    member end_timestamp : ::Time, "endTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Span completion status
    member status : (AWS::QConnect::SpanStatus | ::String), "status", converter: AWS::QConnect::Converters::SpanStatus, required: true

    # **Required.**
    # The service request ID that initiated the operation
    member request_id : ::String, "requestId", required: true

    # **Required.**
    # Span-specific contextual attributes
    member attributes : AWS::QConnect::SpanAttributes, "attributes", required: true

    # Parent span identifier for hierarchy. Null for root spans.
    member parent_span_id : ::String, "parentSpanId"

    # Human-readable error description when status is ERROR or TIMEOUT
    member status_description : ::String, "statusDescription"

    # The origin request identifier for end-to-end tracing.
    member origin_request_id : ::String, "originRequestId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " span_id="
      @span_id.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", span_name="
      @span_name.inspect(io)
      io << ", span_type="
      @span_type.inspect(io)
      io << ", start_timestamp="
      @start_timestamp.inspect(io)
      io << ", end_timestamp="
      @end_timestamp.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", request_id="
      @request_id.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ", parent_span_id="
      @parent_span_id.inspect(io)
      io << ", status_description="
      @status_description.inspect(io)
      io << ", origin_request_id="
      @origin_request_id.inspect(io)
      io << ">"
    end
  end

  # Contextual attributes capturing operation details, LLM configuration,
  # usage metrics, and conversation data
  class SpanAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Action being performed
    member operation_name : ::String, "operationName"

    # Model provider identifier (e.g., aws.bedrock)
    member provider_name : ::String, "providerName"

    # Error classification if span failed (e.g., throttle, timeout)
    member error_type : ::String, "errorType"

    # Amazon Connect agent ID
    member agent_id : ::String, "agentId"

    # Amazon Connect instance ARN
    member instance_arn : ::String, "instanceArn"

    # Amazon Connect contact identifier
    member contact_id : ::String, "contactId"

    # Amazon Connect contact identifier
    member initial_contact_id : ::String, "initialContactId"

    # Session name
    member session_name : ::String, "sessionName"

    # AI agent ARN
    member ai_agent_arn : ::String, "aiAgentArn"

    # AI agent type
    member ai_agent_type : (AWS::QConnect::AIAgentType | ::String), "aiAgentType", converter: AWS::QConnect::Converters::AIAgentType

    # AI agent name
    member ai_agent_name : ::String, "aiAgentName"

    # AI agent identifier
    member ai_agent_id : ::String, "aiAgentId"

    # AI agent version number
    member ai_agent_version : ::Int32, "aiAgentVersion"

    # Entity that invoked the AI agent
    member ai_agent_invoker : ::String, "aiAgentInvoker"

    # AI agent orchestrator use case
    member ai_agent_orchestrator_use_case : ::String, "aiAgentOrchestratorUseCase"

    # How the orchestrator engaged the collaborator agent. Present on spans
    # that invoke a collaborator agent.
    member interaction_mode : (AWS::QConnect::InteractionMode | ::String), "interactionMode", converter: AWS::QConnect::Converters::InteractionMode

    # Identifier of the collaborator agent being invoked. For first-party
    # collaborators this is the Amazon Connect AI agent ID; for third-party
    # collaborators this is the external application ID.
    member target_agent_id : ::String, "targetAgentId"

    # Reason a sub-agent returned control to the calling agent. Present on
    # return_to_agent spans.
    member return_reason : (AWS::QConnect::ReturnReason | ::String), "returnReason", converter: AWS::QConnect::Converters::ReturnReason

    # LLM model ID for request (e.g., anthropic.claude-3-sonnet)
    member request_model : ::String, "requestModel"

    # Maximum tokens configured for generation
    member request_max_tokens : ::Int32, "requestMaxTokens"

    # Sampling temperature for generation
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # Top-p sampling parameter for generation
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # Actual model used for response (usually matches requestModel)
    member response_model : ::String, "responseModel"

    # Generation termination reasons (e.g., stop, max_tokens)
    member response_finish_reasons : ::Array(::String), "responseFinishReasons"

    # Number of input tokens in prompt
    member usage_input_tokens : ::Int32, "usageInputTokens"

    # Number of output tokens in response
    member usage_output_tokens : ::Int32, "usageOutputTokens"

    # Total tokens consumed (input + output)
    member usage_total_tokens : ::Int32, "usageTotalTokens"

    # Number of input tokens that were retrieved from cache
    member cache_read_input_tokens : ::Int32, "cacheReadInputTokens"

    # Number of input tokens that were written to cache in this request
    member cache_write_input_tokens : ::Int32, "cacheWriteInputTokens"

    # Input message collection sent to LLM
    member input_messages : ::Array(AWS::QConnect::SpanMessage), "inputMessages"

    # Output message collection received from LLM
    member output_messages : ::Array(AWS::QConnect::SpanMessage), "outputMessages"

    # System prompt instructions
    member system_instructions : ::Array(AWS::QConnect::SpanMessageValue::Type), "systemInstructions", converter: AWS::QConnect::SpanMessageValue::JSONArrayConverter

    # AI prompt ARN
    member prompt_arn : ::String, "promptArn"

    # AI prompt identifier
    member prompt_id : ::String, "promptId"

    # AI prompt type
    member prompt_type : (AWS::QConnect::AIPromptType | ::String), "promptType", converter: AWS::QConnect::Converters::AIPromptType

    # AI prompt name
    member prompt_name : ::String, "promptName"

    # AI prompt version number
    member prompt_version : ::Int32, "promptVersion"

    # Time to first token in milliseconds, measured from when Amazon Bedrock
    # was invoked to when the first token was returned
    member time_to_first_token_ms : ::Int32, "timeToFirstTokenMs"

    # Guardrail assessments for the inference span. Absent on other span
    # types and when no AI Guardrail is attached to the AI Agent.
    member guardrail_assessments : ::Array(AWS::QConnect::SpanGuardrailAssessment), "guardrailAssessments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " operation_name="
      @operation_name.inspect(io)
      io << ", provider_name="
      @provider_name.inspect(io)
      io << ", error_type="
      @error_type.inspect(io)
      io << ", agent_id="
      @agent_id.inspect(io)
      io << ", instance_arn="
      @instance_arn.inspect(io)
      io << ", contact_id="
      @contact_id.inspect(io)
      io << ", initial_contact_id="
      @initial_contact_id.inspect(io)
      io << ", session_name="
      @session_name.inspect(io)
      io << ", ai_agent_arn="
      @ai_agent_arn.inspect(io)
      io << ", ai_agent_type="
      @ai_agent_type.inspect(io)
      io << ", ai_agent_name="
      @ai_agent_name.inspect(io)
      io << ", ai_agent_id="
      @ai_agent_id.inspect(io)
      io << ", ai_agent_version="
      @ai_agent_version.inspect(io)
      io << ", ai_agent_invoker="
      @ai_agent_invoker.inspect(io)
      io << ", ai_agent_orchestrator_use_case="
      @ai_agent_orchestrator_use_case.inspect(io)
      io << ", interaction_mode="
      @interaction_mode.inspect(io)
      io << ", target_agent_id="
      @target_agent_id.inspect(io)
      io << ", return_reason="
      @return_reason.inspect(io)
      io << ", request_model="
      @request_model.inspect(io)
      io << ", request_max_tokens="
      @request_max_tokens.inspect(io)
      io << ", temperature="
      @temperature.inspect(io)
      io << ", top_p="
      @top_p.inspect(io)
      io << ", response_model="
      @response_model.inspect(io)
      io << ", response_finish_reasons="
      @response_finish_reasons.inspect(io)
      io << ", usage_input_tokens="
      @usage_input_tokens.inspect(io)
      io << ", usage_output_tokens="
      @usage_output_tokens.inspect(io)
      io << ", usage_total_tokens="
      @usage_total_tokens.inspect(io)
      io << ", cache_read_input_tokens="
      @cache_read_input_tokens.inspect(io)
      io << ", cache_write_input_tokens="
      @cache_write_input_tokens.inspect(io)
      io << ", input_messages="
      io << "[REDACTED]"
      io << ", output_messages="
      io << "[REDACTED]"
      io << ", system_instructions="
      io << "[REDACTED]"
      io << ", prompt_arn="
      @prompt_arn.inspect(io)
      io << ", prompt_id="
      @prompt_id.inspect(io)
      io << ", prompt_type="
      @prompt_type.inspect(io)
      io << ", prompt_name="
      @prompt_name.inspect(io)
      io << ", prompt_version="
      @prompt_version.inspect(io)
      io << ", time_to_first_token_ms="
      @time_to_first_token_ms.inspect(io)
      io << ", guardrail_assessments="
      @guardrail_assessments.inspect(io)
      io << ">"
    end
  end

  # A citation that spans a specific range of text.
  class SpanCitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the content being cited in the span.
    member content_id : ::String, "contentId"

    # The title of the content being cited in the span.
    member title : ::String, "title"

    # The identifier of the knowledge base containing the cited content.
    member knowledge_base_id : ::String, "knowledgeBaseId"

    # The Amazon Resource Name (ARN) of the knowledge base containing the
    # cited content.
    member knowledge_base_arn : ::String, "knowledgeBaseArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_id="
      @content_id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ">"
    end
  end

  # Result of a single guardrail assessment, covering either the input
  # (customer/user message) or the output (LLM response) of a Bedrock
  # Converse call.
  class SpanGuardrailAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique AI Guardrail identifier.
    member guardrail_id : ::String, "guardrailId", required: true

    # **Required.**
    # Customer-defined display name of the AI Guardrail resource.
    member guardrail_name : ::String, "guardrailName", required: true

    # **Required.**
    # Content source the guardrail was evaluated against.
    member source : (AWS::QConnect::GuardrailSource | ::String), "source", converter: AWS::QConnect::Converters::GuardrailSource, required: true

    # **Required.**
    # Outcome of the guardrail assessment.
    member action : (AWS::QConnect::GuardrailAction | ::String), "action", converter: AWS::QConnect::Converters::GuardrailAction, required: true

    # Per-policy assessment results. Absent or empty when action is NONE.
    member policies : ::Array(AWS::QConnect::GuardrailPolicyResult), "policies"

    define_shape_methods
  end

  # A message in the conversation history with participant role and content
  # values
  class SpanMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique message identifier
    member message_id : ::String, "messageId", required: true

    # **Required.**
    # Message source role
    member participant : (AWS::QConnect::Participant | ::String), "participant", converter: AWS::QConnect::Converters::Participant, required: true

    # **Required.**
    # Message timestamp
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Message content values (text, tool use, tool result, reasoning)
    member values : ::Array(AWS::QConnect::SpanMessageValue::Type), "values", converter: AWS::QConnect::SpanMessageValue::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_id="
      @message_id.inspect(io)
      io << ", participant="
      @participant.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Message content value - can be text, tool invocation, tool result, or
  # reasoning
  module SpanMessageValue
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::QConnect::SpanTextValue},
        {as_tool_use, Variants::ToolUse, AWS::QConnect::SpanToolUseValue},
        {as_tool_result, Variants::ToolResult, AWS::QConnect::SpanToolResultValue},
        {as_reasoning, Variants::Reasoning, AWS::QConnect::SpanReasoningValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Text message content
      class Text
        getter value : AWS::QConnect::SpanTextValue

        def initialize(@value : AWS::QConnect::SpanTextValue)
        end

        include Readers
        override_variant_reader(as_text, AWS::QConnect::SpanTextValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SpanTextValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Tool invocation message content
      class ToolUse
        getter value : AWS::QConnect::SpanToolUseValue

        def initialize(@value : AWS::QConnect::SpanToolUseValue)
        end

        include Readers
        override_variant_reader(as_tool_use, AWS::QConnect::SpanToolUseValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SpanToolUseValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Tool result message content
      class ToolResult
        getter value : AWS::QConnect::SpanToolResultValue

        def initialize(@value : AWS::QConnect::SpanToolResultValue)
        end

        include Readers
        override_variant_reader(as_tool_result, AWS::QConnect::SpanToolResultValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SpanToolResultValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Reasoning
        getter value : AWS::QConnect::SpanReasoningValue

        def initialize(@value : AWS::QConnect::SpanReasoningValue)
        end

        include Readers
        override_variant_reader(as_reasoning, AWS::QConnect::SpanReasoningValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::SpanReasoningValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ToolUse | Variants::ToolResult | Variants::Reasoning | Unknown

    define_variant_factories(
      {text, Text, AWS::QConnect::SpanTextValue},
      {tool_use, ToolUse, AWS::QConnect::SpanToolUseValue},
      {tool_result, ToolResult, AWS::QConnect::SpanToolResultValue},
      {reasoning, Reasoning, AWS::QConnect::SpanReasoningValue},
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
                 when "text"       then Variants::Text.new(pull)
                 when "toolUse"    then Variants::ToolUse.new(pull)
                 when "toolResult" then Variants::ToolResult.new(pull)
                 when "reasoning"  then Variants::Reasoning.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SpanMessageValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SpanMessageValue",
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
              in Variants::Text       then "text"
              in Variants::ToolUse    then "toolUse"
              in Variants::ToolResult then "toolResult"
              in Variants::Reasoning  then "reasoning"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::SpanMessageValue::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::SpanMessageValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::SpanMessageValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::SpanMessageValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::SpanMessageValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Model reasoning and it's internal decision making process
  class SpanReasoningValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reasoning text content
    member value : ::String, "value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::SpanStatus, SpanStatus,
    {Ok, "OK", ""},
    {Error, "ERROR", ""},
    {Timeout, "TIMEOUT", ""},
  )

  # Text message content
  class SpanTextValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # String content of the message text
    member value : ::String, "value", required: true

    # The citations associated with the span text.
    member citations : ::Array(AWS::QConnect::SpanCitation), "citations"

    # The AI Guardrail assessment for the span text.
    member ai_guardrail_assessment : AWS::QConnect::AIGuardrailAssessment, "aiGuardrailAssessment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", citations="
      io << "[REDACTED]"
      io << ", ai_guardrail_assessment="
      @ai_guardrail_assessment.inspect(io)
      io << ">"
    end
  end

  # Tool result message content
  class SpanToolResultValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Relates this result back to the tool invocation
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The tool results
    member values : ::Array(AWS::QConnect::SpanMessageValue::Type), "values", converter: AWS::QConnect::SpanMessageValue::JSONArrayConverter, required: true

    # The tool invocation error if failed
    member error : ::String, "error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_use_id="
      @tool_use_id.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ", error="
      @error.inspect(io)
      io << ">"
    end
  end

  # Tool invocation message content
  class SpanToolUseValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique ID for this tool invocation
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The tool name
    member name : ::String, "name", required: true

    # **Required.**
    # The tool input arguments
    member arguments : ::AWS::Document, "arguments", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_use_id="
      @tool_use_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arguments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::SpanType, SpanType,
    {Client, "CLIENT", ""},
    {Server, "SERVER", ""},
    {Internal, "INTERNAL", ""},
  )

  class StartContentUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The type of content to upload.
    member content_type : ::String, "contentType", required: true

    # The expected expiration time of the generated presigned URL, specified
    # in minutes.
    member presigned_url_time_to_live : ::Int32, "presignedUrlTimeToLive"

    define_shape_methods
  end

  class StartContentUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the upload.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The URL of the upload.
    member url : ::String, "url", required: true

    # **Required.**
    # The expiration time of the URL as an epoch timestamp.
    member url_expiry : ::Time, "urlExpiry", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The headers to include in the upload.
    member headers_to_include : ::Hash(::String, ::String), "headersToInclude", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " upload_id="
      @upload_id.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", url_expiry="
      @url_expiry.inspect(io)
      io << ", headers_to_include="
      @headers_to_include.inspect(io)
      io << ">"
    end
  end

  class StartImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    #
    # - For importing Amazon Q in Connect quick responses, this should be a
    #   `QUICK_RESPONSES` type knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The type of the import job.
    #
    # - For importing quick response resource, set the value to
    #   `QUICK_RESPONSES`.
    member import_job_type : (AWS::QConnect::ImportJobType | ::String), "importJobType", converter: AWS::QConnect::Converters::ImportJobType, required: true

    # **Required.**
    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/wisdom/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId", required: true

    # The tags used to organize, track, or control access for this resource.
    member client_token : ::String, "clientToken"

    # The metadata fields of the imported Amazon Q in Connect resources.
    member metadata : ::Hash(::String, ::String), "metadata"

    # The configuration information of the external source that the resource
    # data are imported from.
    member external_source_configuration : AWS::QConnect::ExternalSourceConfiguration, "externalSourceConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import job.
    member import_job : AWS::QConnect::ImportJobData, "importJob"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_job="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::Status, Status,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  # Details about suggested message data.
  class SuggestedMessageDataDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The text content of the suggested message.
    member message_text : ::String, "messageText", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Reference information for a suggested message.
  class SuggestedMessageReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the AI Agent that generated the suggested message.
    member ai_agent_id : ::String, "aiAgentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AI Agent that generated the
    # suggested message.
    member ai_agent_arn : ::String, "aiAgentArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::SyncStatus, SyncStatus,
    {SyncFailed, "SYNC_FAILED", ""},
    {SyncingInProgress, "SYNCING_IN_PROGRESS", ""},
    {SyncSuccess, "SYNC_SUCCESS", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
  )

  # The system attributes that are used with the message template.
  class SystemAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the task.
    member name : ::String, "name"

    # The CustomerEndpoint attribute.
    member customer_endpoint : AWS::QConnect::SystemEndpointAttributes, "customerEndpoint"

    # The SystemEndpoint attribute.
    member system_endpoint : AWS::QConnect::SystemEndpointAttributes, "systemEndpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", customer_endpoint="
      io << "[REDACTED]"
      io << ", system_endpoint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The system endpoint attributes that are used with the message template.
  class SystemEndpointAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The customer's phone number if used with `customerEndpoint`, or the
    # number the customer dialed to call your contact center if used with
    # `systemEndpoint`.
    member address : ::String, "address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A leaf node condition which can be used to specify a tag condition.
  class TagCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key in the tag condition.
    member key : ::String, "key", required: true

    # The tag value in the tag condition.
    member value : ::String, "value"

    define_shape_methods
  end

  # An object that can be used to specify Tag conditions.
  module TagFilter
    module Readers
      define_variant_readers(
        {as_tag_condition, Variants::TagCondition, AWS::QConnect::TagCondition},
        {as_and_conditions, Variants::AndConditions, ::Array(AWS::QConnect::TagCondition)},
        {as_or_conditions, Variants::OrConditions, ::Array(AWS::QConnect::OrCondition::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A leaf node condition which can be used to specify a tag condition.
      class TagCondition
        getter value : AWS::QConnect::TagCondition

        def initialize(@value : AWS::QConnect::TagCondition)
        end

        include Readers
        override_variant_reader(as_tag_condition, AWS::QConnect::TagCondition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::TagCondition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of conditions which would be applied together with an `AND`
      # condition.
      class AndConditions
        getter value : ::Array(AWS::QConnect::TagCondition)

        def initialize(@value : ::Array(AWS::QConnect::TagCondition))
        end

        include Readers
        override_variant_reader(as_and_conditions, ::Array(AWS::QConnect::TagCondition))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::QConnect::TagCondition
          pull.read_array { arr << AWS::QConnect::TagCondition.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of conditions which would be applied together with an `OR`
      # condition.
      class OrConditions
        getter value : ::Array(AWS::QConnect::OrCondition::Type)

        def initialize(@value : ::Array(AWS::QConnect::OrCondition::Type))
        end

        include Readers
        override_variant_reader(as_or_conditions, ::Array(AWS::QConnect::OrCondition::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::QConnect::OrCondition::Type
          pull.read_array { arr << AWS::QConnect::OrCondition.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::QConnect::OrCondition::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::TagCondition | Variants::AndConditions | Variants::OrConditions | Unknown

    define_variant_factories(
      {tag_condition, TagCondition, AWS::QConnect::TagCondition},
      {and_conditions, AndConditions, ::Array(AWS::QConnect::TagCondition)},
      {or_conditions, OrConditions, ::Array(AWS::QConnect::OrCondition::Type)},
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
                 when "tagCondition"  then Variants::TagCondition.new(pull)
                 when "andConditions" then Variants::AndConditions.new(pull)
                 when "orConditions"  then Variants::OrConditions.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TagFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TagFilter",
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
              in Variants::TagCondition  then "tagCondition"
              in Variants::AndConditions then "andConditions"
              in Variants::OrConditions  then "orConditions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::TagFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::TagFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::TagFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::TagFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::TagFilter.to_json(__v, json) } }
        end
      end
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags used to organize, track, or control access for this resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::TargetType, TargetType,
    {Recommendation, "RECOMMENDATION", ""},
    {Result, "RESULT", ""},
    {Message, "MESSAGE", ""},
  )

  # Details about the source content text data.
  class TextData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member title : AWS::QConnect::DocumentText, "title"

    member excerpt : AWS::QConnect::DocumentText, "excerpt"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", excerpt="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for a prompt template that supports full textual
  # prompt configuration using a YAML prompt.
  class TextFullAIPromptEditTemplateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The YAML text for the AI Prompt template.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The message data in text type.
  class TextMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value of the message data in text type.
    member value : ::String, "value"

    # The citations associated with the text message.
    member citations : ::Array(AWS::QConnect::Citation), "citations"

    # The AI Guardrail assessment for the text message.
    member ai_guardrail_assessment : AWS::QConnect::AIGuardrailAssessment, "aiGuardrailAssessment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", citations="
      io << "[REDACTED]"
      io << ", ai_guardrail_assessment="
      @ai_guardrail_assessment.inspect(io)
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The throttling limit has been exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The specified resource name.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # Amazon Q in Connect throws this exception if you have too many tags in
  # your tag set.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # Configuration settings for a tool used by AI Agents.
  class ToolConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tool.
    member tool_name : ::String, "toolName", required: true

    # **Required.**
    # The type of the tool.
    member tool_type : (AWS::QConnect::ToolType | ::String), "toolType", converter: AWS::QConnect::Converters::ToolType, required: true

    # The title of the tool configuration.
    member title : ::String, "title"

    # The identifier of the tool, for example toolName from Model Context
    # Provider server.
    member tool_id : ::String, "toolId"

    # The description of the tool configuration.
    member description : ::String, "description"

    # Instructions for using the tool.
    member instruction : AWS::QConnect::ToolInstruction, "instruction"

    # Override input values for the tool configuration.
    member override_input_values : ::Array(AWS::QConnect::ToolOverrideInputValue), "overrideInputValues"

    # Output filters applies to the tool result.
    member output_filters : ::Array(AWS::QConnect::ToolOutputFilter), "outputFilters"

    # The input schema for the tool configuration.
    member input_schema : ::AWS::Document, "inputSchema"

    # The output schema for the tool configuration.
    member output_schema : ::AWS::Document, "outputSchema"

    # Annotations for the tool configuration.
    member annotations : AWS::QConnect::Annotation, "annotations"

    # Configuration for user interaction with the tool.
    member user_interaction_configuration : AWS::QConnect::UserInteractionConfiguration, "userInteractionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_name="
      @tool_name.inspect(io)
      io << ", tool_type="
      @tool_type.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", tool_id="
      @tool_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ", override_input_values="
      io << "[REDACTED]"
      io << ", output_filters="
      io << "[REDACTED]"
      io << ", input_schema="
      io << "[REDACTED]"
      io << ", output_schema="
      io << "[REDACTED]"
      io << ", annotations="
      io << "[REDACTED]"
      io << ", user_interaction_configuration="
      @user_interaction_configuration.inspect(io)
      io << ">"
    end
  end

  # Instructions for using a tool.
  class ToolInstruction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The instruction text for the tool.
    member instruction : ::String, "instruction"

    # Examples for using the tool.
    member examples : ::Array(::String), "examples"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instruction="
      io << "[REDACTED]"
      io << ", examples="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for tool output handling.
  class ToolOutputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Override the tool output results to different variable name.
    member output_variable_name_override : ::String, "outputVariableNameOverride"

    # The session data namespace for tool output.
    member session_data_namespace : ::String, "sessionDataNamespace"

    define_shape_methods
  end

  # Filter configuration for tool output.
  class ToolOutputFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON path for filtering tool output.
    member json_path : ::String, "jsonPath", required: true

    # The output configuration for the filter.
    member output_configuration : AWS::QConnect::ToolOutputConfiguration, "outputConfiguration"

    define_shape_methods
  end

  # A constant input value for tool override.
  class ToolOverrideConstantInputValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Override tool input value with constant values
    member type_ : (AWS::QConnect::ToolOverrideInputValueType | ::String), "type", converter: AWS::QConnect::Converters::ToolOverrideInputValueType, required: true

    # **Required.**
    # The constant input override value.
    member value : ::String, "value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An input value override for tools.
  class ToolOverrideInputValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON path for the input value override.
    member json_path : ::String, "jsonPath", required: true

    # **Required.**
    # The override input value.
    member value : AWS::QConnect::ToolOverrideInputValueConfiguration::Type, "value", converter: AWS::QConnect::ToolOverrideInputValueConfiguration, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " json_path="
      @json_path.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for overriding tool input values.
  module ToolOverrideInputValueConfiguration
    module Readers
      define_variant_readers(
        {as_constant, Variants::Constant, AWS::QConnect::ToolOverrideConstantInputValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Constant input value configuration for tool override.
      class Constant
        getter value : AWS::QConnect::ToolOverrideConstantInputValue

        def initialize(@value : AWS::QConnect::ToolOverrideConstantInputValue)
        end

        include Readers
        override_variant_reader(as_constant, AWS::QConnect::ToolOverrideConstantInputValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QConnect::ToolOverrideConstantInputValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Constant | Unknown

    define_variant_factories(
      {constant, Constant, AWS::QConnect::ToolOverrideConstantInputValue},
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
                 when "constant" then Variants::Constant.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ToolOverrideInputValueConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolOverrideInputValueConfiguration",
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
              in Variants::Constant then "constant"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QConnect::ToolOverrideInputValueConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QConnect::ToolOverrideInputValueConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QConnect::ToolOverrideInputValueConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QConnect::ToolOverrideInputValueConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QConnect::ToolOverrideInputValueConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ToolOverrideInputValueType, ToolOverrideInputValueType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
    {JsonString, "JSON_STRING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QConnect::ToolType, ToolType,
    {ModelContextProtocol, "MODEL_CONTEXT_PROTOCOL", ""},
    {ReturnToControl, "RETURN_TO_CONTROL", ""},
    {Constant, "CONSTANT", ""},
  )

  # Data about the result of tool usage.
  class ToolUseResultData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the tool use instance.
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The name of the tool that was used.
    member tool_name : ::String, "toolName", required: true

    # **Required.**
    # The result of the tool usage.
    member tool_result : ::AWS::Document, "toolResult", required: true

    # The input schema for the tool use result.
    member input_schema : ::AWS::Document, "inputSchema"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_use_id="
      @tool_use_id.inspect(io)
      io << ", tool_name="
      @tool_name.inspect(io)
      io << ", tool_result="
      io << "[REDACTED]"
      io << ", input_schema="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have permission to perform this action.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  struct UnprocessableContentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The reason the content could not be processed.
    member reason : (AWS::QConnect::UnprocessableContentReason | ::String), "reason", converter: AWS::QConnect::Converters::UnprocessableContentReason

    define_shape_methods
  end

  # The server has a failure of processing the message
  class UnprocessableContentException < ServiceError
    json_error UnprocessableContentExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::UnprocessableContentReason, UnprocessableContentReason,
    {OrchestrationError, "ORCHESTRATION_ERROR", "The orchestration failed for a reason not covered by a more specific\nvalue."},
    {AiInferenceModelUnavailable, "AI_INFERENCE_MODEL_UNAVAILABLE", "The AI inference model is temporarily unavailable."},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAIAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Agent.
    member ai_agent_id : ::String, "aiAgentId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiAgentId"}

    # **Required.**
    # The visbility status of the Amazon Q in Connect AI Agent.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The configuration of the Amazon Q in Connect AI Agent.
    member configuration : AWS::QConnect::AIAgentConfiguration::Type, "configuration", converter: AWS::QConnect::AIAgentConfiguration

    # The description of the Amazon Q in Connect AI Agent.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", ai_agent_id="
      @ai_agent_id.inspect(io)
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class UpdateAIAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the updated Amazon Q in Connect AI Agent.
    member ai_agent : AWS::QConnect::AIAgentData, "aiAgent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_agent="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAIGuardrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Guardrail.
    member ai_guardrail_id : ::String, "aiGuardrailId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiGuardrailId"}

    # **Required.**
    # The visibility status of the Amazon Q in Connect AI Guardrail.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # **Required.**
    # The message to return when the AI Guardrail blocks a prompt.
    member blocked_input_messaging : ::String, "blockedInputMessaging", required: true

    # **Required.**
    # The message to return when the AI Guardrail blocks a model response.
    member blocked_outputs_messaging : ::String, "blockedOutputsMessaging", required: true

    # A description of the AI Guardrail.
    member description : ::String, "description"

    # The topic policies to configure for the AI Guardrail.
    member topic_policy_config : AWS::QConnect::AIGuardrailTopicPolicyConfig, "topicPolicyConfig"

    # The content filter policies to configure for the AI Guardrail.
    member content_policy_config : AWS::QConnect::AIGuardrailContentPolicyConfig, "contentPolicyConfig"

    # The word policy you configure for the AI Guardrail.
    member word_policy_config : AWS::QConnect::AIGuardrailWordPolicyConfig, "wordPolicyConfig"

    # The sensitive information policy to configure for the AI Guardrail.
    member sensitive_information_policy_config : AWS::QConnect::AIGuardrailSensitiveInformationPolicyConfig, "sensitiveInformationPolicyConfig"

    # The contextual grounding policy configuration used to create an AI
    # Guardrail.
    member contextual_grounding_policy_config : AWS::QConnect::AIGuardrailContextualGroundingPolicyConfig, "contextualGroundingPolicyConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", ai_guardrail_id="
      @ai_guardrail_id.inspect(io)
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", blocked_input_messaging="
      io << "[REDACTED]"
      io << ", blocked_outputs_messaging="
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
      io << "[REDACTED]"
      io << ", contextual_grounding_policy_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAIGuardrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the updated Amazon Q in Connect AI Guardrail.
    member ai_guardrail : AWS::QConnect::AIGuardrailData, "aiGuardrail"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_guardrail="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAIPromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](http://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/)..
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the Amazon Q in Connect AI Prompt.
    member ai_prompt_id : ::String, "aiPromptId", ignore_serialize: true, required: true, http: {location: :label, wire: "aiPromptId"}

    # **Required.**
    # The visibility status of the Amazon Q in Connect AI prompt.
    member visibility_status : (AWS::QConnect::VisibilityStatus | ::String), "visibilityStatus", converter: AWS::QConnect::Converters::VisibilityStatus, required: true

    # The configuration of the prompt template for this AI Prompt.
    member template_configuration : AWS::QConnect::AIPromptTemplateConfiguration::Type, "templateConfiguration", converter: AWS::QConnect::AIPromptTemplateConfiguration

    # The description of the Amazon Q in Connect AI Prompt.
    member description : ::String, "description"

    # The identifier of the model used for this AI Prompt.
    #
    # **Note:**
    #
    # For information about which models are supported in each Amazon Web
    # Services Region, see [Supported models for system/custom
    # prompts](https://docs.aws.amazon.com/connect/latest/adminguide/create-ai-prompts.html#cli-create-aiprompt).
    member model_id : ::String, "modelId"

    # The updated inference configuration for the AI Prompt.
    member inference_configuration : AWS::QConnect::AIPromptInferenceConfiguration, "inferenceConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", assistant_id="
      @assistant_id.inspect(io)
      io << ", ai_prompt_id="
      @ai_prompt_id.inspect(io)
      io << ", visibility_status="
      @visibility_status.inspect(io)
      io << ", template_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", inference_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAIPromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data of the updated Amazon Q in Connect AI Prompt.
    member ai_prompt : AWS::QConnect::AIPromptData, "aiPrompt"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ai_prompt="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssistantAIAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The type of the AI Agent being updated for use by default on the
    # Amazon Q in Connect Assistant.
    member ai_agent_type : (AWS::QConnect::AIAgentType | ::String), "aiAgentType", converter: AWS::QConnect::Converters::AIAgentType, required: true

    # **Required.**
    # The configuration of the AI Agent being updated for use by default on
    # the Amazon Q in Connect Assistant.
    member configuration : AWS::QConnect::AIAgentConfigurationData, "configuration", required: true

    # The orchestrator use case for the AI Agent being added.
    member orchestrator_use_case : ::String, "orchestratorUseCase"

    define_shape_methods
  end

  class UpdateAssistantAIAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member assistant : AWS::QConnect::AssistantData, "assistant"

    define_shape_methods
  end

  class UpdateContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base. Can be either the ID or the ARN
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the content. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member content_id : ::String, "contentId", ignore_serialize: true, required: true, http: {location: :label, wire: "contentId"}

    # The `revisionId` of the content resource to update, taken from an
    # earlier call to `GetContent`, `GetContentSummary`, `SearchContent`, or
    # `ListContents`. If included, this argument acts as an optimistic lock
    # to ensure content was not modified since it was last read. If it has
    # been modified, this API throws a `PreconditionFailedException`.
    member revision_id : ::String, "revisionId"

    # The title of the content.
    member title : ::String, "title"

    # The URI for the article. If the knowledge base has a templateUri,
    # setting this argument overrides it for this piece of content. To
    # remove an existing `overrideLinkOurUri`, exclude this argument and set
    # `removeOverrideLinkOutUri` to true.
    member override_link_out_uri : ::String, "overrideLinkOutUri"

    # Unset the existing `overrideLinkOutUri` if it exists.
    member remove_override_link_out_uri : ::Bool, "removeOverrideLinkOutUri"

    # A key/value map to store attributes without affecting tagging or
    # recommendations. For example, when synchronizing data between an
    # external system and Amazon Q in Connect, you can store an external
    # version identifier as metadata to utilize for determining drift.
    member metadata : ::Hash(::String, ::String), "metadata"

    # A pointer to the uploaded asset. This value is returned by
    # [StartContentUpload](https://docs.aws.amazon.com/amazon-q-connect/latest/APIReference/API_StartContentUpload.html).
    member upload_id : ::String, "uploadId"

    define_shape_methods
  end

  class UpdateContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content.
    member content : AWS::QConnect::ContentData, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateKnowledgeBaseTemplateUriRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. This should not be a
    # QUICK_RESPONSES type knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The template URI to update.
    member template_uri : ::String, "templateUri", required: true

    define_shape_methods
  end

  class UpdateKnowledgeBaseTemplateUriResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The knowledge base to update.
    member knowledge_base : AWS::QConnect::KnowledgeBaseData, "knowledgeBase"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMessageTemplateMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # The name of the message template.
    member name : ::String, "name"

    # The description of the message template.
    member description : ::String, "description"

    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMessageTemplateMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template.
    member message_template : AWS::QConnect::MessageTemplateData, "messageTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the message template. Can be either the ID or the
    # ARN. It cannot contain any qualifier.
    member message_template_id : ::String, "messageTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageTemplateId"}

    # The content of the message template.
    member content : AWS::QConnect::MessageTemplateContentProvider::Type, "content", converter: AWS::QConnect::MessageTemplateContentProvider

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    # The source configuration of the message template. Only set this
    # argument for WHATSAPP channel subtype.
    member source_configuration : AWS::QConnect::MessageTemplateSourceConfiguration::Type, "sourceConfiguration", converter: AWS::QConnect::MessageTemplateSourceConfiguration

    # An object that specifies the default values to use for variables in
    # the message template. This object contains different categories of
    # key-value pairs. Each key defines a variable or placeholder in the
    # message template. The corresponding value defines the default value
    # for that variable.
    member default_attributes : AWS::QConnect::MessageTemplateAttributes, "defaultAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", message_template_id="
      @message_template_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ", source_configuration="
      @source_configuration.inspect(io)
      io << ", default_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template.
    member message_template : AWS::QConnect::MessageTemplateData, "messageTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateQuickResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the knowledge base. Can be either the ID or the ARN.
    # URLs cannot contain the ARN.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The identifier of the quick response.
    member quick_response_id : ::String, "quickResponseId", ignore_serialize: true, required: true, http: {location: :label, wire: "quickResponseId"}

    # The name of the quick response.
    member name : ::String, "name"

    # The updated content of the quick response.
    member content : AWS::QConnect::QuickResponseDataProvider::Type, "content", converter: AWS::QConnect::QuickResponseDataProvider

    # The media type of the quick response content.
    #
    # - Use `application/x.quickresponse;format=plain` for quick response
    #   written in plain text.
    # - Use `application/x.quickresponse;format=markdown` for quick response
    #   written in richtext.
    member content_type : ::String, "contentType"

    # The updated grouping configuration of the quick response.
    member grouping_configuration : AWS::QConnect::GroupingConfiguration, "groupingConfiguration"

    # Whether to remove the grouping configuration of the quick response.
    member remove_grouping_configuration : ::Bool, "removeGroupingConfiguration"

    # The updated description of the quick response.
    member description : ::String, "description"

    # Whether to remove the description from the quick response.
    member remove_description : ::Bool, "removeDescription"

    # The shortcut key of the quick response. The value should be unique
    # across the knowledge base.
    member shortcut_key : ::String, "shortcutKey"

    # Whether to remove the shortcut key of the quick response.
    member remove_shortcut_key : ::Bool, "removeShortcutKey"

    # Whether the quick response is active.
    member is_active : ::Bool, "isActive"

    # The Connect Customer contact channels this quick response applies to.
    # The supported contact channel types include `Chat`.
    member channels : ::Array(::String), "channels"

    # The language code value for the language in which the quick response
    # is written. The supported language codes include `de_DE`, `en_US`,
    # `es_ES`, `fr_FR`, `id_ID`, `it_IT`, `ja_JP`, `ko_KR`, `pt_BR`,
    # `zh_CN`, `zh_TW`
    member language : ::String, "language"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", quick_response_id="
      @quick_response_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", grouping_configuration="
      io << "[REDACTED]"
      io << ", remove_grouping_configuration="
      @remove_grouping_configuration.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", remove_description="
      @remove_description.inspect(io)
      io << ", shortcut_key="
      @shortcut_key.inspect(io)
      io << ", remove_shortcut_key="
      @remove_shortcut_key.inspect(io)
      io << ", is_active="
      @is_active.inspect(io)
      io << ", channels="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ">"
    end
  end

  class UpdateQuickResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The quick response.
    member quick_response : AWS::QConnect::QuickResponseData, "quickResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " quick_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSessionDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # The namespace into which the session data is stored. Supported
    # namespaces are: Custom
    member namespace : (AWS::QConnect::SessionDataNamespace | ::String), "namespace", converter: AWS::QConnect::Converters::SessionDataNamespace

    # **Required.**
    # The data stored on the Amazon Q in Connect Session.
    member data : ::Array(AWS::QConnect::RuntimeSessionData), "data", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assistant_id="
      @assistant_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", namespace="
      @namespace.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSessionDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The namespace into which the session data is stored. Supported
    # namespaces are: Custom
    member namespace : (AWS::QConnect::SessionDataNamespace | ::String), "namespace", converter: AWS::QConnect::Converters::SessionDataNamespace, required: true

    # **Required.**
    # Data stored in the session.
    member data : ::Array(AWS::QConnect::RuntimeSessionData), "data", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_arn="
      @session_arn.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", namespace="
      @namespace.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q in Connect assistant. Can be either the
    # ID or the ARN. URLs cannot contain the ARN.
    member assistant_id : ::String, "assistantId", ignore_serialize: true, required: true, http: {location: :label, wire: "assistantId"}

    # **Required.**
    # The identifier of the session. Can be either the ID or the ARN. URLs
    # cannot contain the ARN.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # The description.
    member description : ::String, "description"

    # An object that can be used to specify Tag conditions.
    member tag_filter : AWS::QConnect::TagFilter::Type, "tagFilter", converter: AWS::QConnect::TagFilter

    # The configuration of the AI Agents (mapped by AI Agent Type to AI
    # Agent version) that should be used by Amazon Q in Connect for this
    # Session.
    member ai_agent_configuration : ::Hash((AWS::QConnect::AIAgentType | ::String), AWS::QConnect::AIAgentConfigurationData), "aiAgentConfiguration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QConnect::AIAgentType, AWS::JSON::IdentityConverter(AWS::QConnect::AIAgentConfigurationData))

    # The updated list of orchestrator configurations for the session.
    member orchestrator_configuration_list : ::Array(AWS::QConnect::OrchestratorConfigurationEntry), "orchestratorConfigurationList"

    # The list of orchestrator configurations to remove from the session.
    member remove_orchestrator_configuration_list : ::Bool, "removeOrchestratorConfigurationList"

    define_shape_methods
  end

  class UpdateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member session : AWS::QConnect::SessionData, "session"

    define_shape_methods
  end

  # The configuration of the URL/URLs for the web content that you want to
  # crawl. You should be authorized to crawl the URLs.
  class UrlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of URLs for crawling.
    member seed_urls : ::Array(AWS::QConnect::SeedUrl), "seedUrls"

    define_shape_methods
  end

  # Configuration for user interaction settings.
  class UserInteractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether user confirmation is required for the interaction.
    member is_user_confirmation_required : ::Bool, "isUserConfirmationRequired"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by a service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Contains details about how to ingest the documents in a data source.
  class VectorIngestionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details about how to chunk the documents in the data source. A chunk
    # refers to an excerpt from a data source that is returned when the
    # knowledge base that it belongs to is queried.
    member chunking_configuration : AWS::QConnect::ChunkingConfiguration, "chunkingConfiguration"

    # A custom parser for data source documents.
    member parsing_configuration : AWS::QConnect::ParsingConfiguration, "parsingConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::VisibilityStatus, VisibilityStatus,
    {Saved, "SAVED", ""},
    {Published, "PUBLISHED", ""},
  )

  # The configuration details for the web data source.
  class WebCrawlerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration of the URL/URLs for the web content that you want to
    # crawl. You should be authorized to crawl the URLs.
    member url_configuration : AWS::QConnect::UrlConfiguration, "urlConfiguration", required: true

    # The configuration of crawl limits for the web URLs.
    member crawler_limits : AWS::QConnect::WebCrawlerLimits, "crawlerLimits"

    # A list of one or more inclusion regular expression patterns to include
    # certain URLs. If you specify an inclusion and exclusion filter/pattern
    # and both match a URL, the exclusion filter takes precedence and the
    # web content of the URL isn’t crawled.
    member inclusion_filters : ::Array(::String), "inclusionFilters"

    # A list of one or more exclusion regular expression patterns to exclude
    # certain URLs. If you specify an inclusion and exclusion filter/pattern
    # and both match a URL, the exclusion filter takes precedence and the
    # web content of the URL isn’t crawled.
    member exclusion_filters : ::Array(::String), "exclusionFilters"

    # The scope of what is crawled for your URLs. You can choose to crawl
    # only web pages that belong to the same host or primary domain. For
    # example, only web pages that contain the seed URL
    # `https://docs.aws.amazon.com/bedrock/latest/userguide/` and no other
    # domains. You can choose to include sub domains in addition to the host
    # or primary domain. For example, web pages that contain
    # `aws.amazon.com` can also include sub domain `docs.aws.amazon.com`.
    member scope : (AWS::QConnect::WebScopeType | ::String), "scope", converter: AWS::QConnect::Converters::WebScopeType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url_configuration="
      @url_configuration.inspect(io)
      io << ", crawler_limits="
      @crawler_limits.inspect(io)
      io << ", inclusion_filters="
      io << "[REDACTED]"
      io << ", exclusion_filters="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  # The configuration of crawl limits for the web URLs.
  class WebCrawlerLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Rate of web URLs retrieved per minute.
    member rate_limit : ::Int32, "rateLimit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::WebScopeType, WebScopeType,
    {HostOnly, "HOST_ONLY", ""},
    {Subdomains, "SUBDOMAINS", ""},
  )

  # The content of the message template that applies to the WHATSAPP channel
  # subtype.
  class WhatsAppMessageTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The data.
    member data : ::String, "data"

    define_shape_methods
  end

  # Configuration information about the external data source.
  class WhatsAppMessageTemplateSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the End User Messaging WhatsApp Business Account to
    # associate with this template.
    member business_account_id : ::String, "businessAccountId", required: true

    # **Required.**
    # The WhatsApp template ID.
    member template_id : ::String, "templateId", required: true

    # The list of component mapping from WhatsApp template parameters to
    # Message Template attributes.
    member components : ::Array(::String), "components"

    define_shape_methods
  end

  # Configuration information about the external data source.
  class WhatsAppMessageTemplateSourceConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the End User Messaging WhatsApp Business Account to
    # associate with this template.
    member business_account_id : ::String, "businessAccountId", required: true

    # **Required.**
    # The ID of WhatsApp template.
    member template_id : ::String, "templateId", required: true

    # The name of the WhatsApp template.
    member name : ::String, "name"

    # The language of the WhatsApp template.
    member language : ::String, "language"

    # The list of component mapping from WhatsApp template parameters to
    # Message Template attributes.
    member components : ::Array(::String), "components"

    # The status of the message template.
    member status : (AWS::QConnect::WhatsAppSourceConfigurationStatus | ::String), "status", converter: AWS::QConnect::Converters::WhatsAppSourceConfigurationStatus

    # The status reason of the message template.
    member status_reason : ::String, "statusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " business_account_id="
      @business_account_id.inspect(io)
      io << ", template_id="
      @template_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", components="
      @components.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QConnect::WhatsAppSourceConfigurationStatus, WhatsAppSourceConfigurationStatus,
    {Valid, "VALID", ""},
    {Invalid, "INVALID", ""},
    {Rejected, "REJECTED", ""},
  )
end
