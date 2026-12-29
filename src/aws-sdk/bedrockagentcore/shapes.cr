require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BedrockAgentCore
  # The A2A (Agent-to-Agent) descriptor configuration for a registry record.
  class A2aDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agent card definition that describes the agent's capabilities and
    # interface.
    member agent_card : AWS::BedrockAgentCore::AgentCardDefinition, "agentCard", required: true

    define_shape_methods
  end

  # The evaluation configuration for an A/B test, specifying which online
  # evaluation configurations to use for measuring variant performance.
  module ABTestEvaluationConfig
    module Readers
      define_variant_readers(
        {as_online_evaluation_config_arn, Variants::OnlineEvaluationConfigArn, ::String},
        {as_per_variant_online_evaluation_config, Variants::PerVariantOnlineEvaluationConfig, ::Array(AWS::BedrockAgentCore::PerVariantOnlineEvaluationConfig)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of a single online evaluation
      # configuration to use for both variants.
      class OnlineEvaluationConfigArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_online_evaluation_config_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Per-variant online evaluation configurations, allowing different
      # evaluation settings for each variant.
      class PerVariantOnlineEvaluationConfig
        getter value : ::Array(AWS::BedrockAgentCore::PerVariantOnlineEvaluationConfig)

        def initialize(@value : ::Array(AWS::BedrockAgentCore::PerVariantOnlineEvaluationConfig))
        end

        include Readers
        override_variant_reader(as_per_variant_online_evaluation_config, ::Array(AWS::BedrockAgentCore::PerVariantOnlineEvaluationConfig))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentCore::PerVariantOnlineEvaluationConfig
          pull.read_array { arr << AWS::BedrockAgentCore::PerVariantOnlineEvaluationConfig.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OnlineEvaluationConfigArn | Variants::PerVariantOnlineEvaluationConfig | Unknown

    define_variant_factories(
      {online_evaluation_config_arn, OnlineEvaluationConfigArn, ::String},
      {per_variant_online_evaluation_config, PerVariantOnlineEvaluationConfig, ::Array(AWS::BedrockAgentCore::PerVariantOnlineEvaluationConfig)},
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
                 when "onlineEvaluationConfigArn"        then Variants::OnlineEvaluationConfigArn.new(pull)
                 when "perVariantOnlineEvaluationConfig" then Variants::PerVariantOnlineEvaluationConfig.new(pull)
                 else                                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ABTestEvaluationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ABTestEvaluationConfig",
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
              in Variants::OnlineEvaluationConfigArn        then "onlineEvaluationConfigArn"
              in Variants::PerVariantOnlineEvaluationConfig then "perVariantOnlineEvaluationConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ABTestEvaluationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ABTestEvaluationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ABTestEvaluationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ABTestEvaluationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ABTestEvaluationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ABTestExecutionStatus, ABTestExecutionStatus,
    {Paused, "PAUSED", ""},
    {Running, "RUNNING", ""},
    {Stopped, "STOPPED", ""},
    {NotStarted, "NOT_STARTED", ""},
  )

  # The statistical results of an A/B test.
  class ABTestResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The per-evaluator metrics comparing control and treatment variants.
    member evaluator_metrics : ::Array(AWS::BedrockAgentCore::EvaluatorMetric), "evaluatorMetrics", required: true

    # The timestamp when the analysis was performed.
    member analysis_timestamp : ::Time, "analysisTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ABTestStatus, ABTestStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information about an A/B test.
  class ABTestSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the A/B test.
    member ab_test_id : ::String, "abTestId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the A/B test.
    member ab_test_arn : ::String, "abTestArn", required: true

    # **Required.**
    # The name of the A/B test.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the A/B test.
    member status : (AWS::BedrockAgentCore::ABTestStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::ABTestStatus, required: true

    # **Required.**
    # The execution status of the A/B test.
    member execution_status : (AWS::BedrockAgentCore::ABTestExecutionStatus | ::String), "executionStatus", converter: AWS::BedrockAgentCore::Converters::ABTestExecutionStatus, required: true

    # **Required.**
    # The timestamp when the A/B test was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the A/B test was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the A/B test.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the gateway used for traffic
    # splitting.
    member gateway_arn : ::String, "gatewayArn"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when you do not have sufficient permissions to
  # perform an action. Verify that your IAM policy includes the necessary
  # permissions for the operation you are trying to perform.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains summary information about an actor in an AgentCore Memory
  # resource.
  class ActorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the actor.
    member actor_id : ::String, "actorId", required: true

    define_shape_methods
  end

  # A session affected by a detected failure pattern, including root cause
  # details.
  class AffectedSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the affected session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # An explanation of how the failure manifested in this session.
    member explanation : ::String, "explanation", required: true

    # **Required.**
    # The type of fix recommended for this failure.
    member fix_type : ::String, "fixType", required: true

    # **Required.**
    # The specific fix recommendation for this session.
    member recommendation : ::String, "recommendation", required: true

    # **Required.**
    # The list of spans where failures were detected in this session.
    member failure_spans : ::Array(AWS::BedrockAgentCore::FailureSpanDetail), "failureSpans", required: true

    define_shape_methods
  end

  # The agent card definition for A2A descriptors, including the schema
  # version and inline content that describes the agent's capabilities.
  class AgentCardDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schema version of the agent card definition.
    member schema_version : ::String, "schemaVersion"

    # The inline content of the agent card definition.
    member inline_content : ::String, "inlineContent"

    define_shape_methods
  end

  # The configuration for invoking an agent hosted on AgentCore Runtime.
  # Each scenario runs in its own runtime session, and the turns of a
  # scenario are sent in order within that session. The batch evaluation
  # uses your credentials to read the agent runtime endpoint and the
  # dataset, invoke the agent runtime, and read the resulting traces. You
  # must have permission for these actions.
  class AgentCoreRuntimeInvocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the agent runtime endpoint to
    # invoke. Specify an endpoint in the same account and Region as the
    # batch evaluation. The service requires the endpoint and its agent
    # runtime version to be ready. The agent runtime must use the HTTP
    # protocol and IAM inbound authorization.
    member agent_runtime_endpoint_arn : ::String, "agentRuntimeEndpointArn", required: true

    # A JSON object template for the request payload sent to the agent for
    # each turn. The template must contain the placeholder `{{turn.input}}`
    # exactly once, as the complete value of a JSON string and not as a
    # field name. The service replaces the placeholder with the input of the
    # turn. If the input isn't a string, the service inserts it as a JSON
    # value. If you don't specify a template, the service uses `{"prompt":
    # "{{turn.input}}"}`.
    member request_template : ::String, "requestTemplate"

    define_shape_methods
  end

  # The details of the agent hosted on AgentCore Runtime that a batch
  # evaluation invoked.
  class AgentCoreRuntimeInvocationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the agent runtime endpoint that the
    # batch evaluation invoked.
    member agent_runtime_endpoint_arn : ::String, "agentRuntimeEndpointArn", required: true

    # **Required.**
    # The version of the agent runtime that the endpoint pointed to when the
    # batch evaluation started. If you update the endpoint after the batch
    # evaluation starts, each later turn uses the version that the endpoint
    # points to when the turn runs.
    member agent_runtime_version : ::String, "agentRuntimeVersion", required: true

    # The request payload template that the batch evaluation used for each
    # turn. If the request didn't specify a template, this is the default
    # template.
    member request_template : ::String, "requestTemplate"

    define_shape_methods
  end

  # Specifies whether an Agent Insight is active or archived. Valid values:
  #
  # - `ACTIVE` - The insight is currently active.
  # - `ARCHIVED` - The insight has been archived.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::AgentInsightArchiveStatus, AgentInsightArchiveStatus,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
  )

  # Whether customer-encrypted metadata is available for an Agent Insight.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::AgentInsightCustomerMetadataStatus, AgentInsightCustomerMetadataStatus,
    {Available, "AVAILABLE", ""},
    {CustomerKeyUnavailable, "CUSTOMER_KEY_UNAVAILABLE", ""},
    {Unavailable, "UNAVAILABLE", ""},
  )

  # Contains summary information about an Amazon Bedrock AgentCore Agent
  # Insight, including its label, description, and creation time. This
  # structure is returned by `ListAgentInsights`; use `GetAgentInsight` to
  # retrieve the sample sessions and root causes for a specific insight.
  class AgentInsightSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member type_ : (AWS::BedrockAgentCore::InsightType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::InsightType, required: true

    # **Required.**
    # A generated display label for the Agent Insight. This is a
    # human-readable summary of the detected pattern, not an identifier.
    member name : ::String, "name", required: true

    # **Required.**
    # A generated description of the Agent Insight that explains the
    # detected pattern and its observed behavior across sessions.
    member description : ::String, "description", required: true

    # **Required.**
    # The date and time when the Agent Insight was first created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the Agent Insight.
    member agent_insight_id : ::String, "agentInsightId", required: true

    # **Required.**
    # The application that the Agent Insight belongs to.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # Specifies whether customer-encrypted metadata is available for the
    # Agent Insight.
    member customer_metadata_status : (AWS::BedrockAgentCore::AgentInsightCustomerMetadataStatus | ::String), "customerMetadataStatus", converter: AWS::BedrockAgentCore::Converters::AgentInsightCustomerMetadataStatus, required: true

    # **Required.**
    # The date and time when the Agent Insight was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Specifies whether the Agent Insight is active or archived. Valid
    # values:
    #
    # - `ACTIVE` - The insight is currently active.
    # - `ARCHIVED` - The insight has been archived.
    member archive_status : (AWS::BedrockAgentCore::AgentInsightArchiveStatus | ::String), "archiveStatus", converter: AWS::BedrockAgentCore::Converters::AgentInsightArchiveStatus, required: true

    # The number of sessions affected by the insight pattern.
    member affected_session_count : ::Int32, "affectedSessionCount"

    # The Batch Evaluation that produced this Insight, when applicable.
    member batch_evaluation_id : ::String, "batchEvaluationId"

    # The most recent date and time when the insight pattern was observed.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", agent_insight_id="
      @agent_insight_id.inspect(io)
      io << ", application_name="
      @application_name.inspect(io)
      io << ", customer_metadata_status="
      @customer_metadata_status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", archive_status="
      @archive_status.inspect(io)
      io << ", affected_session_count="
      @affected_session_count.inspect(io)
      io << ", batch_evaluation_id="
      @batch_evaluation_id.inspect(io)
      io << ", last_seen_at="
      @last_seen_at.inspect(io)
      io << ">"
    end
  end

  # The agent that the batch evaluation invokes with each scenario in the
  # dataset.
  module AgentInvocationConfig
    module Readers
      define_variant_readers(
        {as_agent_core_runtime, Variants::AgentCoreRuntime, AWS::BedrockAgentCore::AgentCoreRuntimeInvocation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for invoking an agent hosted on AgentCore Runtime.
      class AgentCoreRuntime
        getter value : AWS::BedrockAgentCore::AgentCoreRuntimeInvocation

        def initialize(@value : AWS::BedrockAgentCore::AgentCoreRuntimeInvocation)
        end

        include Readers
        override_variant_reader(as_agent_core_runtime, AWS::BedrockAgentCore::AgentCoreRuntimeInvocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::AgentCoreRuntimeInvocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentCoreRuntime | Unknown

    define_variant_factories(
      {agent_core_runtime, AgentCoreRuntime, AWS::BedrockAgentCore::AgentCoreRuntimeInvocation},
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
                 when "agentCoreRuntime" then Variants::AgentCoreRuntime.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgentInvocationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgentInvocationConfig",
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
              in Variants::AgentCoreRuntime then "agentCoreRuntime"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::AgentInvocationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::AgentInvocationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::AgentInvocationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::AgentInvocationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::AgentInvocationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The agent that a batch evaluation invoked with each scenario in the
  # dataset.
  module AgentInvocationDetails
    module Readers
      define_variant_readers(
        {as_agent_core_runtime, Variants::AgentCoreRuntime, AWS::BedrockAgentCore::AgentCoreRuntimeInvocationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details of the agent hosted on AgentCore Runtime that the batch
      # evaluation invoked.
      class AgentCoreRuntime
        getter value : AWS::BedrockAgentCore::AgentCoreRuntimeInvocationDetails

        def initialize(@value : AWS::BedrockAgentCore::AgentCoreRuntimeInvocationDetails)
        end

        include Readers
        override_variant_reader(as_agent_core_runtime, AWS::BedrockAgentCore::AgentCoreRuntimeInvocationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::AgentCoreRuntimeInvocationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentCoreRuntime | Unknown

    define_variant_factories(
      {agent_core_runtime, AgentCoreRuntime, AWS::BedrockAgentCore::AgentCoreRuntimeInvocationDetails},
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
                 when "agentCoreRuntime" then Variants::AgentCoreRuntime.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgentInvocationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgentInvocationDetails",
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
              in Variants::AgentCoreRuntime then "agentCoreRuntime"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::AgentInvocationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::AgentInvocationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::AgentInvocationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::AgentInvocationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::AgentInvocationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The agent skills descriptor configuration for a registry record.
  class AgentSkillsDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The skill description in markdown format.
    member skill_md : AWS::BedrockAgentCore::SkillMdDefinition, "skillMd", required: true

    # The structured skill definition with a schema version and content.
    member skill_definition : AWS::BedrockAgentCore::SkillDefinition, "skillDefinition"

    define_shape_methods
  end

  # The configuration specifying where to read agent traces from for
  # recommendation analysis.
  module AgentTracesConfig
    module Readers
      define_variant_readers(
        {as_session_spans, Variants::SessionSpans, ::Array(::AWS::Document)},
        {as_cloudwatch_logs, Variants::CloudwatchLogs, AWS::BedrockAgentCore::CloudWatchLogsTraceConfig},
        {as_batch_evaluation, Variants::BatchEvaluation, AWS::BedrockAgentCore::BatchEvaluationTraceConfig},
        {as_online_evaluation, Variants::OnlineEvaluation, AWS::BedrockAgentCore::OnlineEvaluationTraceConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Agent traces provided as inline session spans in OpenTelemetry format.
      class SessionSpans
        getter value : ::Array(::AWS::Document)

        def initialize(@value : ::Array(::AWS::Document))
        end

        include Readers
        override_variant_reader(as_session_spans, ::Array(::AWS::Document))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::AWS::Document
          pull.read_array { arr << ::AWS::Document.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Agent traces read from CloudWatch Logs.
      class CloudwatchLogs
        getter value : AWS::BedrockAgentCore::CloudWatchLogsTraceConfig

        def initialize(@value : AWS::BedrockAgentCore::CloudWatchLogsTraceConfig)
        end

        include Readers
        override_variant_reader(as_cloudwatch_logs, AWS::BedrockAgentCore::CloudWatchLogsTraceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CloudWatchLogsTraceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Use a completed batch evaluation as the source of agent traces.
      class BatchEvaluation
        getter value : AWS::BedrockAgentCore::BatchEvaluationTraceConfig

        def initialize(@value : AWS::BedrockAgentCore::BatchEvaluationTraceConfig)
        end

        include Readers
        override_variant_reader(as_batch_evaluation, AWS::BedrockAgentCore::BatchEvaluationTraceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::BatchEvaluationTraceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Agent traces from an online evaluation configuration over a specified
      # time range.
      class OnlineEvaluation
        getter value : AWS::BedrockAgentCore::OnlineEvaluationTraceConfig

        def initialize(@value : AWS::BedrockAgentCore::OnlineEvaluationTraceConfig)
        end

        include Readers
        override_variant_reader(as_online_evaluation, AWS::BedrockAgentCore::OnlineEvaluationTraceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OnlineEvaluationTraceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SessionSpans | Variants::CloudwatchLogs | Variants::BatchEvaluation | Variants::OnlineEvaluation | Unknown

    define_variant_factories(
      {session_spans, SessionSpans, ::Array(::AWS::Document)},
      {cloudwatch_logs, CloudwatchLogs, AWS::BedrockAgentCore::CloudWatchLogsTraceConfig},
      {batch_evaluation, BatchEvaluation, AWS::BedrockAgentCore::BatchEvaluationTraceConfig},
      {online_evaluation, OnlineEvaluation, AWS::BedrockAgentCore::OnlineEvaluationTraceConfig},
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
                 when "sessionSpans"     then Variants::SessionSpans.new(pull)
                 when "cloudwatchLogs"   then Variants::CloudwatchLogs.new(pull)
                 when "batchEvaluation"  then Variants::BatchEvaluation.new(pull)
                 when "onlineEvaluation" then Variants::OnlineEvaluation.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgentTracesConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgentTracesConfig",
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
              in Variants::SessionSpans     then "sessionSpans"
              in Variants::CloudwatchLogs   then "cloudwatchLogs"
              in Variants::BatchEvaluation  then "batchEvaluation"
              in Variants::OnlineEvaluation then "onlineEvaluation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::AgentTracesConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::AgentTracesConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::AgentTracesConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::AgentTracesConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::AgentTracesConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a monetary amount with a currency.
  class Amount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The numeric value of the amount.
    member value : ::String, "value", required: true

    # **Required.**
    # The currency code for the amount.
    member currency : (AWS::BedrockAgentCore::Currency | ::String), "currency", converter: AWS::BedrockAgentCore::Converters::Currency, required: true

    define_shape_methods
  end

  # Specifies how the service interprets the total amount of a payment
  # intent.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::AmountMode, AmountMode,
    {Exact, "EXACT", "Charges exactly the total amount. This is the default, for a purchase that\nthe buyer completes now."},
    {Upto, "UPTO", "Treats the total amount as a maximum. Off-session charges can add up to\nthis amount, and the service rejects any charge that would take the total\nabove it. Use it with the `SETUP` capture strategy."},
  )

  # Request structure for authorizing a payment intent.
  class AuthorizePaymentIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment intent.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment intent to authorize. The payment intent must be
    # in the `INITIATED` status.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # The result that the payment provider returns after the buyer completes
    # the provider's checkout. The content depends on the payment provider:
    #
    # - Amazon Pay - Required. The Amazon Pay checkout session ID.
    # - PayPal - Not required.
    # - Stripe - Not required. The buyer confirms the payment in the
    #   browser.
    member partner_callback_result : ::String, "partnerCallbackResult"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", agent_name="
      @agent_name.inspect(io)
      io << ", payment_manager_arn="
      @payment_manager_arn.inspect(io)
      io << ", payment_intent_id="
      @payment_intent_id.inspect(io)
      io << ", partner_callback_result="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Response structure for authorizing a payment intent.
  class AuthorizePaymentIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated payment intent. Its status is `AUTHORIZED` for the
    # `FUTURE` capture strategy and `CAPTURED` for the `INSTANT` capture
    # strategy. Its `partnerAuthorizationReference` contains the payment
    # provider's authorization reference.
    #
    # For the `INSTANT` capture strategy, if the payment provider accepted
    # the capture but hasn't settled it (capture status `CAPTURE_PENDING`),
    # the payment intent stays `INITIATED`. Call `AuthorizePaymentIntent`
    # again to refresh it.
    member payment_intent : AWS::BedrockAgentCore::PaymentIntent, "paymentIntent", required: true

    # The capture created at authorization, for the `INSTANT` capture
    # strategy.
    member capture : AWS::BedrockAgentCore::Capture, "capture"

    define_shape_methods
  end

  # The configuration for a stream that enables programmatic control of a
  # browser session in Amazon Bedrock AgentCore. This stream provides a
  # bidirectional communication channel for sending commands to the browser
  # and receiving responses, allowing agents to automate web interactions
  # such as navigation, form filling, and element clicking.
  class AutomationStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The endpoint URL for the automation stream. This URL is used to
    # establish a WebSocket connection to the stream for sending commands
    # and receiving responses.
    member stream_endpoint : ::String, "streamEndpoint", required: true

    # **Required.**
    # The current status of the automation stream. This indicates whether
    # the stream is available for use. Possible values include ACTIVE,
    # CONNECTING, and DISCONNECTED.
    member stream_status : (AWS::BedrockAgentCore::AutomationStreamStatus | ::String), "streamStatus", converter: AWS::BedrockAgentCore::Converters::AutomationStreamStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::AutomationStreamStatus, AutomationStreamStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about an update to an automation stream.
  class AutomationStreamUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the automation stream.
    member stream_status : (AWS::BedrockAgentCore::AutomationStreamStatus | ::String), "streamStatus", converter: AWS::BedrockAgentCore::Converters::AutomationStreamStatus

    define_shape_methods
  end

  # The available spending limits for a payment session.
  class AvailableLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The remaining available amount that can be spent.
    member available_spend_amount : AWS::BedrockAgentCore::Amount, "availableSpendAmount"

    # The timestamp when the available limits were last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Optional settings for an Amazon Web Services Billing payment.
  class AwsBillingPaymentOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The agent's public key for Demonstrating Proof of Possession (DPoP),
    # as described in RFC 9449. If you specify a key, the payment token is
    # bound to it, and the seller can verify that the token is presented by
    # the holder of the matching private key. If you don't specify a key,
    # the payment token isn't bound to a key.
    member dpop_jwk : AWS::BedrockAgentCore::DpopJwk, "dpopJwk"

    define_shape_methods
  end

  # The input for an Amazon Web Services Billing x402 payment. The payment
  # pays an Amazon Web Services Marketplace seller's x402 (HTTP 402) payment
  # requirement and is billed to the Amazon Web Services account that owns
  # the payment manager, through the payment manager's Amazon Web Services
  # Billing payment connector.
  class AwsBillingX402PaymentInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The x402 protocol version of the seller's HTTP 402 response, from its
    # `x402Version` field. For example, `2`.
    member version : ::String, "version", required: true

    # **Required.**
    # The seller's x402 payment requirement for Amazon Web Services Billing,
    # passed unchanged as a JSON object. The service reads the seller-signed
    # quote token from `extra.quoteToken` and returns a
    # `ValidationException` if it is missing or invalid. Any change to the
    # quote token invalidates its signature.
    member payload : ::AWS::Document, "payload", required: true

    # Optional settings for the Amazon Web Services Billing payment.
    member options : AWS::BedrockAgentCore::AwsBillingPaymentOptions, "options"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " version="
      @version.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", options="
      @options.inspect(io)
      io << ">"
    end
  end

  # The output of an Amazon Web Services Billing x402 payment.
  class AwsBillingX402PaymentOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The x402 protocol version. This is the same value as the `version` in
    # the request.
    member version : ::String, "version", required: true

    # **Required.**
    # The payment token, a signed JSON Web Token (JWT). Include it when you
    # retry your request to the seller. Treat the payment token as a
    # credential: don't log or share it.
    member payment_token : ::String, "paymentToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " version="
      @version.inspect(io)
      io << ", payment_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for HTTP Basic Authentication using credentials stored in
  # Amazon Web Services Secrets Manager. The secret must contain a JSON
  # object with `username` and `password` string fields. Username allows
  # alphanumeric characters and `@._+=-` symbols (pattern:
  # `^[a-zA-Z0-9@._+=\-]+$`). Password allows alphanumeric characters and
  # `@._+=-!#$%&*` symbols (pattern: `^[a-zA-Z0-9@._+=\-!#$%&*]+$`). Both
  # fields have a maximum length of 256 characters.
  class BasicAuth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret containing proxy credentials. The secret must be a JSON
    # object with `username` and `password` string fields that meet
    # validation requirements. The caller must have
    # `secretsmanager:GetSecretValue` permission for this ARN. Example
    # secret format: `{"username": "proxy_user", "password":
    # "secure_password"}`
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  class BatchCreateMemoryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the memory resource where records will be created.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # A list of memory record creation inputs to be processed in the batch
    # operation.
    member records : ::Array(AWS::BedrockAgentCore::MemoryRecordCreateInput), "records", required: true

    # A unique, case-sensitive identifier to ensure idempotent processing of
    # the batch request.
    member client_token : ::String, "clientToken"

    # The record expiry (long-term memory time-to-live) applied to every
    # record created by this request. Set `recordExpiryDurationDays` to the
    # number of days after which the records expire. Only the expiry
    # provided here is applied; the records' strategy association has no
    # effect on their expiry. If you do not provide this value, the records
    # do not expire. The `REMOVE` action does not apply when creating
    # records.
    member record_expiry_specification : AWS::BedrockAgentCore::RecordExpirySpecification::Type, "recordExpirySpecification", converter: AWS::BedrockAgentCore::RecordExpirySpecification

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", records="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", record_expiry_specification="
      @record_expiry_specification.inspect(io)
      io << ">"
    end
  end

  class BatchCreateMemoryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of memory records that were successfully created during the
    # batch operation.
    member successful_records : ::Array(AWS::BedrockAgentCore::MemoryRecordOutput), "successfulRecords", required: true

    # **Required.**
    # A list of memory records that failed to be created, including error
    # details for each failure.
    member failed_records : ::Array(AWS::BedrockAgentCore::MemoryRecordOutput), "failedRecords", required: true

    define_shape_methods
  end

  class BatchDeleteMemoryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the memory resource where records will be deleted.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # A list of memory record deletion inputs to be processed in the batch
    # operation.
    member records : ::Array(AWS::BedrockAgentCore::MemoryRecordDeleteInput), "records", required: true

    define_shape_methods
  end

  class BatchDeleteMemoryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of memory records that were successfully deleted during the
    # batch operation.
    member successful_records : ::Array(AWS::BedrockAgentCore::MemoryRecordOutput), "successfulRecords", required: true

    # **Required.**
    # A list of memory records that failed to be deleted, including error
    # details for each failure.
    member failed_records : ::Array(AWS::BedrockAgentCore::MemoryRecordOutput), "failedRecords", required: true

    define_shape_methods
  end

  # A batch evaluation source for a dataset generation. The generation reads
  # the sessions the batch evaluation evaluated, so there is no time window.
  class BatchEvaluationSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch evaluation.
    member batch_evaluation_arn : ::String, "batchEvaluationArn", required: true

    define_shape_methods
  end

  # The lifecycle status of a batch evaluation job.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::BatchEvaluationStatus, BatchEvaluationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Failed, "FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary representation for list responses.
  class BatchEvaluationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the batch evaluation.
    member batch_evaluation_id : ::String, "batchEvaluationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch evaluation.
    member batch_evaluation_arn : ::String, "batchEvaluationArn", required: true

    # **Required.**
    # The name of the batch evaluation.
    member batch_evaluation_name : ::String, "batchEvaluationName", required: true

    # **Required.**
    # The current status of the batch evaluation.
    member status : (AWS::BedrockAgentCore::BatchEvaluationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BatchEvaluationStatus, required: true

    # **Required.**
    # The timestamp when the batch evaluation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the batch evaluation.
    member description : ::String, "description"

    # The list of evaluators applied during the batch evaluation.
    member evaluators : ::Array(AWS::BedrockAgentCore::Evaluator), "evaluators"

    # The list of insight analyses applied during the batch evaluation.
    member insights : ::Array(AWS::BedrockAgentCore::Insight), "insights"

    # The aggregated evaluation results.
    member evaluation_results : AWS::BedrockAgentCore::EvaluationJobResults, "evaluationResults"

    # The error details if the batch evaluation encountered failures.
    member error_details : ::Array(::String), "errorDetails"

    # The ARN of the KMS key used to encrypt evaluation data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The timestamp when the batch evaluation was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Configuration for using a batch evaluation as the source of agent traces
  # for recommendations.
  class BatchEvaluationTraceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the completed batch evaluation to use as the trace source.
    member batch_evaluation_arn : ::String, "batchEvaluationArn", required: true

    define_shape_methods
  end

  class BatchUpdateMemoryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the memory resource where records will be updated.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # A list of memory record update inputs to be processed in the batch
    # operation.
    member records : ::Array(AWS::BedrockAgentCore::MemoryRecordUpdateInput), "records", required: true

    # The record expiry (long-term memory time-to-live) applied to every
    # record updated by this request. Set `recordExpiryDurationDays` to
    # configure or overwrite the number of days after which the records
    # expire, or set `action` to `REMOVE` to clear a previously configured
    # expiry so that the records no longer expire.
    #
    # When you do not provide this value, the service determines each
    # record's expiry from its current state:
    #
    # - If the record already has an expiry configured, the service resets
    #   and reapplies the expiry based on the last applied
    #   `recordExpiryDurationDays`.
    # - If the record does not have an expiry configured, no expiry is
    #   applied and the record remains non-expiring. This is the outcome
    #   regardless of whether the record's strategy configures an expiry.
    #
    # Providing an explicit `recordExpiryDurationDays` always takes
    # precedence: it overwrites an existing expiry, or sets one on a record
    # that previously had none.
    member record_expiry_specification : AWS::BedrockAgentCore::RecordExpirySpecification::Type, "recordExpirySpecification", converter: AWS::BedrockAgentCore::RecordExpirySpecification

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", records="
      io << "[REDACTED]"
      io << ", record_expiry_specification="
      @record_expiry_specification.inspect(io)
      io << ">"
    end
  end

  class BatchUpdateMemoryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of memory records that were successfully updated during the
    # batch operation.
    member successful_records : ::Array(AWS::BedrockAgentCore::MemoryRecordOutput), "successfulRecords", required: true

    # **Required.**
    # A list of memory records that failed to be updated, including error
    # details for each failure.
    member failed_records : ::Array(AWS::BedrockAgentCore::MemoryRecordOutput), "failedRecords", required: true

    define_shape_methods
  end

  # Supported blockchain chain identifiers for balance queries. Each value
  # maps to a specific chain supported by the underlying providers (Privy,
  # Coinbase).
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::BlockchainChainId, BlockchainChainId,
    {Base, "BASE", "Base Mainnet (EVM L2)"},
    {BaseSepolia, "BASE_SEPOLIA", "Base Sepolia testnet (EVM L2)"},
    {Ethereum, "ETHEREUM", "Ethereum Mainnet (EVM L1)"},
    {Solana, "SOLANA", "Solana Mainnet"},
    {SolanaDevnet, "SOLANA_DEVNET", "Solana Devnet testnet"},
  )

  # Contains information about a branch in an AgentCore Memory resource.
  # Branches allow for organizing events into different conversation threads
  # or paths.
  class Branch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the branch.
    member name : ::String, "name", required: true

    # The identifier of the root event for this branch.
    member root_event_id : ::String, "rootEventId"

    define_shape_methods
  end

  # Contains filter criteria for branches when listing events.
  class BranchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the branch to filter by.
    member name : ::String, "name", required: true

    # Specifies whether to include parent branches in the results. Set to
    # true to include parent branches, or false to exclude them.
    member include_parent_branches : ::Bool, "includeParentBranches", default: true

    define_shape_methods
  end

  # The browser action to perform. Exactly one member must be set per request.
  module BrowserAction
    module Readers
      define_variant_readers(
        {as_mouse_click, Variants::MouseClick, AWS::BedrockAgentCore::MouseClickArguments},
        {as_mouse_move, Variants::MouseMove, AWS::BedrockAgentCore::MouseMoveArguments},
        {as_mouse_drag, Variants::MouseDrag, AWS::BedrockAgentCore::MouseDragArguments},
        {as_mouse_scroll, Variants::MouseScroll, AWS::BedrockAgentCore::MouseScrollArguments},
        {as_key_type, Variants::KeyType, AWS::BedrockAgentCore::KeyTypeArguments},
        {as_key_press, Variants::KeyPress, AWS::BedrockAgentCore::KeyPressArguments},
        {as_key_shortcut, Variants::KeyShortcut, AWS::BedrockAgentCore::KeyShortcutArguments},
        {as_screenshot, Variants::Screenshot, AWS::BedrockAgentCore::ScreenshotArguments},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Click at the specified coordinates.
      class MouseClick
        getter value : AWS::BedrockAgentCore::MouseClickArguments

        def initialize(@value : AWS::BedrockAgentCore::MouseClickArguments)
        end

        include Readers
        override_variant_reader(as_mouse_click, AWS::BedrockAgentCore::MouseClickArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseClickArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Move the cursor to the specified coordinates.
      class MouseMove
        getter value : AWS::BedrockAgentCore::MouseMoveArguments

        def initialize(@value : AWS::BedrockAgentCore::MouseMoveArguments)
        end

        include Readers
        override_variant_reader(as_mouse_move, AWS::BedrockAgentCore::MouseMoveArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseMoveArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Drag from a start position to an end position.
      class MouseDrag
        getter value : AWS::BedrockAgentCore::MouseDragArguments

        def initialize(@value : AWS::BedrockAgentCore::MouseDragArguments)
        end

        include Readers
        override_variant_reader(as_mouse_drag, AWS::BedrockAgentCore::MouseDragArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseDragArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Scroll at the specified position.
      class MouseScroll
        getter value : AWS::BedrockAgentCore::MouseScrollArguments

        def initialize(@value : AWS::BedrockAgentCore::MouseScrollArguments)
        end

        include Readers
        override_variant_reader(as_mouse_scroll, AWS::BedrockAgentCore::MouseScrollArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseScrollArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Type a string of text.
      class KeyType
        getter value : AWS::BedrockAgentCore::KeyTypeArguments

        def initialize(@value : AWS::BedrockAgentCore::KeyTypeArguments)
        end

        include Readers
        override_variant_reader(as_key_type, AWS::BedrockAgentCore::KeyTypeArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::KeyTypeArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Press a key one or more times.
      class KeyPress
        getter value : AWS::BedrockAgentCore::KeyPressArguments

        def initialize(@value : AWS::BedrockAgentCore::KeyPressArguments)
        end

        include Readers
        override_variant_reader(as_key_press, AWS::BedrockAgentCore::KeyPressArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::KeyPressArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Press a key combination.
      class KeyShortcut
        getter value : AWS::BedrockAgentCore::KeyShortcutArguments

        def initialize(@value : AWS::BedrockAgentCore::KeyShortcutArguments)
        end

        include Readers
        override_variant_reader(as_key_shortcut, AWS::BedrockAgentCore::KeyShortcutArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::KeyShortcutArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Capture a full-screen screenshot.
      class Screenshot
        getter value : AWS::BedrockAgentCore::ScreenshotArguments

        def initialize(@value : AWS::BedrockAgentCore::ScreenshotArguments)
        end

        include Readers
        override_variant_reader(as_screenshot, AWS::BedrockAgentCore::ScreenshotArguments)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ScreenshotArguments.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MouseClick | Variants::MouseMove | Variants::MouseDrag | Variants::MouseScroll | Variants::KeyType | Variants::KeyPress | Variants::KeyShortcut | Variants::Screenshot | Unknown

    define_variant_factories(
      {mouse_click, MouseClick, AWS::BedrockAgentCore::MouseClickArguments},
      {mouse_move, MouseMove, AWS::BedrockAgentCore::MouseMoveArguments},
      {mouse_drag, MouseDrag, AWS::BedrockAgentCore::MouseDragArguments},
      {mouse_scroll, MouseScroll, AWS::BedrockAgentCore::MouseScrollArguments},
      {key_type, KeyType, AWS::BedrockAgentCore::KeyTypeArguments},
      {key_press, KeyPress, AWS::BedrockAgentCore::KeyPressArguments},
      {key_shortcut, KeyShortcut, AWS::BedrockAgentCore::KeyShortcutArguments},
      {screenshot, Screenshot, AWS::BedrockAgentCore::ScreenshotArguments},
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
                 when "mouseClick"  then Variants::MouseClick.new(pull)
                 when "mouseMove"   then Variants::MouseMove.new(pull)
                 when "mouseDrag"   then Variants::MouseDrag.new(pull)
                 when "mouseScroll" then Variants::MouseScroll.new(pull)
                 when "keyType"     then Variants::KeyType.new(pull)
                 when "keyPress"    then Variants::KeyPress.new(pull)
                 when "keyShortcut" then Variants::KeyShortcut.new(pull)
                 when "screenshot"  then Variants::Screenshot.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BrowserAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BrowserAction",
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
              in Variants::MouseClick  then "mouseClick"
              in Variants::MouseMove   then "mouseMove"
              in Variants::MouseDrag   then "mouseDrag"
              in Variants::MouseScroll then "mouseScroll"
              in Variants::KeyType     then "keyType"
              in Variants::KeyPress    then "keyPress"
              in Variants::KeyShortcut then "keyShortcut"
              in Variants::Screenshot  then "screenshot"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::BrowserAction::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::BrowserAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::BrowserAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::BrowserAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::BrowserAction.to_json(__v, json) } }
        end
      end
    end
  end

  # The result of a browser action execution. Exactly one member is set,
  # matching the action that was performed.
  module BrowserActionResult
    module Readers
      define_variant_readers(
        {as_mouse_click, Variants::MouseClick, AWS::BedrockAgentCore::MouseClickResult},
        {as_mouse_move, Variants::MouseMove, AWS::BedrockAgentCore::MouseMoveResult},
        {as_mouse_drag, Variants::MouseDrag, AWS::BedrockAgentCore::MouseDragResult},
        {as_mouse_scroll, Variants::MouseScroll, AWS::BedrockAgentCore::MouseScrollResult},
        {as_key_type, Variants::KeyType, AWS::BedrockAgentCore::KeyTypeResult},
        {as_key_press, Variants::KeyPress, AWS::BedrockAgentCore::KeyPressResult},
        {as_key_shortcut, Variants::KeyShortcut, AWS::BedrockAgentCore::KeyShortcutResult},
        {as_screenshot, Variants::Screenshot, AWS::BedrockAgentCore::ScreenshotResult},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The result of a mouse click action.
      class MouseClick
        getter value : AWS::BedrockAgentCore::MouseClickResult

        def initialize(@value : AWS::BedrockAgentCore::MouseClickResult)
        end

        include Readers
        override_variant_reader(as_mouse_click, AWS::BedrockAgentCore::MouseClickResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseClickResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a mouse move action.
      class MouseMove
        getter value : AWS::BedrockAgentCore::MouseMoveResult

        def initialize(@value : AWS::BedrockAgentCore::MouseMoveResult)
        end

        include Readers
        override_variant_reader(as_mouse_move, AWS::BedrockAgentCore::MouseMoveResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseMoveResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a mouse drag action.
      class MouseDrag
        getter value : AWS::BedrockAgentCore::MouseDragResult

        def initialize(@value : AWS::BedrockAgentCore::MouseDragResult)
        end

        include Readers
        override_variant_reader(as_mouse_drag, AWS::BedrockAgentCore::MouseDragResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseDragResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a mouse scroll action.
      class MouseScroll
        getter value : AWS::BedrockAgentCore::MouseScrollResult

        def initialize(@value : AWS::BedrockAgentCore::MouseScrollResult)
        end

        include Readers
        override_variant_reader(as_mouse_scroll, AWS::BedrockAgentCore::MouseScrollResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MouseScrollResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a key type action.
      class KeyType
        getter value : AWS::BedrockAgentCore::KeyTypeResult

        def initialize(@value : AWS::BedrockAgentCore::KeyTypeResult)
        end

        include Readers
        override_variant_reader(as_key_type, AWS::BedrockAgentCore::KeyTypeResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::KeyTypeResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a key press action.
      class KeyPress
        getter value : AWS::BedrockAgentCore::KeyPressResult

        def initialize(@value : AWS::BedrockAgentCore::KeyPressResult)
        end

        include Readers
        override_variant_reader(as_key_press, AWS::BedrockAgentCore::KeyPressResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::KeyPressResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a key shortcut action.
      class KeyShortcut
        getter value : AWS::BedrockAgentCore::KeyShortcutResult

        def initialize(@value : AWS::BedrockAgentCore::KeyShortcutResult)
        end

        include Readers
        override_variant_reader(as_key_shortcut, AWS::BedrockAgentCore::KeyShortcutResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::KeyShortcutResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a screenshot action.
      class Screenshot
        getter value : AWS::BedrockAgentCore::ScreenshotResult

        def initialize(@value : AWS::BedrockAgentCore::ScreenshotResult)
        end

        include Readers
        override_variant_reader(as_screenshot, AWS::BedrockAgentCore::ScreenshotResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ScreenshotResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MouseClick | Variants::MouseMove | Variants::MouseDrag | Variants::MouseScroll | Variants::KeyType | Variants::KeyPress | Variants::KeyShortcut | Variants::Screenshot | Unknown

    define_variant_factories(
      {mouse_click, MouseClick, AWS::BedrockAgentCore::MouseClickResult},
      {mouse_move, MouseMove, AWS::BedrockAgentCore::MouseMoveResult},
      {mouse_drag, MouseDrag, AWS::BedrockAgentCore::MouseDragResult},
      {mouse_scroll, MouseScroll, AWS::BedrockAgentCore::MouseScrollResult},
      {key_type, KeyType, AWS::BedrockAgentCore::KeyTypeResult},
      {key_press, KeyPress, AWS::BedrockAgentCore::KeyPressResult},
      {key_shortcut, KeyShortcut, AWS::BedrockAgentCore::KeyShortcutResult},
      {screenshot, Screenshot, AWS::BedrockAgentCore::ScreenshotResult},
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
                 when "mouseClick"  then Variants::MouseClick.new(pull)
                 when "mouseMove"   then Variants::MouseMove.new(pull)
                 when "mouseDrag"   then Variants::MouseDrag.new(pull)
                 when "mouseScroll" then Variants::MouseScroll.new(pull)
                 when "keyType"     then Variants::KeyType.new(pull)
                 when "keyPress"    then Variants::KeyPress.new(pull)
                 when "keyShortcut" then Variants::KeyShortcut.new(pull)
                 when "screenshot"  then Variants::Screenshot.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BrowserActionResult",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BrowserActionResult",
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
              in Variants::MouseClick  then "mouseClick"
              in Variants::MouseMove   then "mouseMove"
              in Variants::MouseDrag   then "mouseDrag"
              in Variants::MouseScroll then "mouseScroll"
              in Variants::KeyType     then "keyType"
              in Variants::KeyPress    then "keyPress"
              in Variants::KeyShortcut then "keyShortcut"
              in Variants::Screenshot  then "screenshot"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::BrowserActionResult::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::BrowserActionResult.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::BrowserActionResult.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::BrowserActionResult.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::BrowserActionResult.to_json(__v, json) } }
        end
      end
    end
  end

  # The status of a browser action execution.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::BrowserActionStatus, BrowserActionStatus,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  # Browser enterprise policy configuration.
  class BrowserEnterprisePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the enterprise policy file.
    member location : AWS::BedrockAgentCore::ResourceLocation::Type, "location", converter: AWS::BedrockAgentCore::ResourceLocation, required: true

    # The enterprise policy type. See BrowserEnterprisePolicyType.
    member type_ : (AWS::BedrockAgentCore::BrowserEnterprisePolicyType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::BrowserEnterprisePolicyType

    define_shape_methods
  end

  # The type of browser enterprise policy. Available values are `MANAGED`
  # and `RECOMMENDED`.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::BrowserEnterprisePolicyType, BrowserEnterprisePolicyType,
    {Managed, "MANAGED", ""},
    {Recommended, "RECOMMENDED", ""},
  )

  # Browser extension configuration.
  class BrowserExtension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location where the browser extension files are stored. This
    # specifies the source from which the extension will be loaded and
    # installed.
    member location : AWS::BedrockAgentCore::ResourceLocation::Type, "location", converter: AWS::BedrockAgentCore::ResourceLocation, required: true

    define_shape_methods
  end

  # The configuration for a browser profile in Amazon Bedrock AgentCore. A
  # browser profile contains persistent browser data such as cookies and
  # local storage that can be saved from one browser session and reused in
  # subsequent sessions. Browser profiles enable continuity for tasks that
  # require authentication, maintain user preferences, or depend on
  # previously stored browser state.
  class BrowserProfileConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the browser profile. This identifier is used
    # to reference the profile when starting new browser sessions or saving
    # session data to the profile.
    member profile_identifier : ::String, "profileIdentifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::BrowserSessionStatus, BrowserSessionStatus,
    {Ready, "READY", ""},
    {Terminated, "TERMINATED", ""},
  )

  # The collection of streams associated with a browser session in Amazon
  # Bedrock AgentCore. These streams provide different ways to interact with
  # and observe the browser session, including programmatic control and
  # visual representation of the browser content.
  class BrowserSessionStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The stream that enables programmatic control of the browser. This
    # stream allows agents to perform actions such as navigating to URLs,
    # clicking elements, and filling forms.
    member automation_stream : AWS::BedrockAgentCore::AutomationStream, "automationStream", required: true

    # The stream that provides a visual representation of the browser
    # content. This stream allows agents to observe the current state of the
    # browser, including rendered web pages and visual elements.
    member live_view_stream : AWS::BedrockAgentCore::LiveViewStream, "liveViewStream"

    define_shape_methods
  end

  # A condensed representation of a browser session in Amazon Bedrock
  # AgentCore. This structure contains key information about a browser
  # session, including identifiers, status, and timestamps, without the full
  # details of the session configuration and streams.
  class BrowserSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the browser associated with the session. This
    # identifier specifies which browser environment is used for the
    # session.
    member browser_identifier : ::String, "browserIdentifier", required: true

    # **Required.**
    # The unique identifier of the browser session. This identifier is used
    # in operations that interact with the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The current status of the browser session. Possible values include
    # ACTIVE, STOPPING, and STOPPED.
    member status : (AWS::BedrockAgentCore::BrowserSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserSessionStatus, required: true

    # **Required.**
    # The timestamp when the browser session was created. This value is in
    # ISO 8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the browser session. This name helps identify and manage
    # the session.
    member name : ::String, "name"

    # The timestamp when the browser session was last updated. This value is
    # in ISO 8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The buyer approval status of the current version of a payment intent.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::BuyerApprovalStatus, BuyerApprovalStatus,
    {BuyerApprovalRequired, "BUYER_APPROVAL_REQUIRED", "The buyer hasn't started approving the current version of the payment\nintent."},
    {BuyerApprovalInProgress, "BUYER_APPROVAL_IN_PROGRESS", "The buyer opened the buyer approval URL and hasn't decided yet."},
    {BuyerApprovalConfirmed, "BUYER_APPROVAL_CONFIRMED", "The buyer approved the current version of the payment intent."},
    {BuyerApprovalRejected, "BUYER_APPROVAL_REJECTED", "The buyer declined the current version of the payment intent."},
    {BuyerApprovalExpired, "BUYER_APPROVAL_EXPIRED", "The buyer approval expired before the buyer decided."},
  )

  # Request structure for cancelling a payment intent.
  class CancelPaymentIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment intent.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment intent to cancel.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for cancelling a payment intent.
  class CancelPaymentIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated payment intent, with the status `CANCELLED`.
    member payment_intent : AWS::BedrockAgentCore::PaymentIntent, "paymentIntent", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::CapacityProviderSessionStatus, CapacityProviderSessionStatus,
    {Provisioning, "Provisioning", ""},
    {Deprovisioning, "Deprovisioning", ""},
    {Active, "Active", ""},
    {Deleting, "Deleting", ""},
    {Deleted, "Deleted", ""},
    {Stopped, "Stopped", ""},
  )

  # A capture of funds for a payment intent. `CapturePaymentIntent` creates
  # a capture, and so does `AuthorizePaymentIntent` for the `INSTANT`
  # capture strategy.
  class Capture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the capture.
    member capture_id : ::String, "captureId", required: true

    # **Required.**
    # The amount captured.
    member capture_amount : AWS::BedrockAgentCore::PaymentIntentAmount, "captureAmount", required: true

    # **Required.**
    # The status of the capture. Valid values:
    #
    # - `CAPTURE_PENDING` - The payment provider accepted the capture but
    #   hasn't confirmed it yet, for example a PayPal capture with the
    #   status `PENDING` or an Amazon Pay capture with the status `Pending`.
    #   A pending capture isn't counted in the payment intent's
    #   `capturedAmount` until it settles.
    # - `CAPTURED` - The funds were captured.
    # - `FAILED` - The capture failed.
    member status : (AWS::BedrockAgentCore::CaptureStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::CaptureStatus, required: true

    # **Required.**
    # The time when the capture was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time when the capture was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The payment provider's reference for the capture, such as the Stripe
    # PaymentIntent or charge ID, or the PayPal or Amazon Pay capture ID.
    member partner_capture_reference : ::String, "partnerCaptureReference"

    define_shape_methods
  end

  # Request structure for capturing a payment intent.
  class CapturePaymentIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment intent.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment intent to capture. The payment intent must be in
    # the `AUTHORIZED` or `PARTIALLY_CAPTURED` status, or, for the `SETUP`
    # capture strategy, in the `SAVED` status.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # The amount to capture. If you omit it, the service captures the
    # remaining authorized amount, or, for the `SETUP` capture strategy,
    # charges the rest of the total amount.
    member capture_amount : AWS::BedrockAgentCore::PaymentIntentAmount, "captureAmount"

    # A unique, case-sensitive identifier for this capture. The Amazon Web
    # Services SDKs and the Amazon Web Services CLI generate one
    # automatically.
    #
    # Because you can capture a payment intent more than once, the token is
    # what distinguishes a retry from a new capture. To retry a capture, use
    # the same `clientToken`: the original result is returned, and the
    # payment provider doesn't charge the buyer again. A new `clientToken`
    # always requests a new capture.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for capturing a payment intent.
  class CapturePaymentIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated payment intent, with the status `CAPTURED` or
    # `PARTIALLY_CAPTURED` and the updated `capturedAmount`.
    member payment_intent : AWS::BedrockAgentCore::PaymentIntent, "paymentIntent", required: true

    # **Required.**
    # The capture that was created.
    member capture : AWS::BedrockAgentCore::Capture, "capture", required: true

    define_shape_methods
  end

  # The status of a capture.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::CaptureStatus, CaptureStatus,
    {CapturePending, "CAPTURE_PENDING", "The payment provider accepted the capture but hasn't confirmed it yet, for\nexample a PayPal capture with the status `PENDING` or an Amazon Pay\ncapture with the status `Pending`. A pending capture isn't counted in the\npayment intent's `capturedAmount` until it settles."},
    {Captured, "CAPTURED", "The funds were captured."},
    {Failed, "FAILED", "The capture failed."},
  )

  # Specifies when the funds for a payment intent are captured.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::CaptureStrategy, CaptureStrategy,
    {Instant, "INSTANT", "Captures the funds when the payment intent is authorized."},
    {Future, "FUTURE", "Holds the funds when the payment intent is authorized, so that you can\ncapture them later with `CapturePaymentIntent`."},
    {Setup, "SETUP", "Saves a payment method without charging it. The service starts a\nStripe-hosted Checkout Session in setup mode. Later `CapturePaymentIntent`\ncalls charge the saved payment method off-session, one or more times,\nuntil the charges reach the total amount. Use it with the `UPTO` amount\nmode. Supported for Stripe payment connectors only."},
  )

  # A certificate to install in the browser or code interpreter session.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the certificate.
    member location : AWS::BedrockAgentCore::CertificateLocation::Type, "location", converter: AWS::BedrockAgentCore::CertificateLocation, required: true

    define_shape_methods
  end

  # The location from which to retrieve a certificate.
  module CertificateLocation
    module Readers
      define_variant_readers(
        {as_secrets_manager, Variants::SecretsManager, AWS::BedrockAgentCore::SecretsManagerLocation},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Web Services Secrets Manager location of the certificate.
      class SecretsManager
        getter value : AWS::BedrockAgentCore::SecretsManagerLocation

        def initialize(@value : AWS::BedrockAgentCore::SecretsManagerLocation)
        end

        include Readers
        override_variant_reader(as_secrets_manager, AWS::BedrockAgentCore::SecretsManagerLocation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::SecretsManagerLocation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SecretsManager | Unknown

    define_variant_factories(
      {secrets_manager, SecretsManager, AWS::BedrockAgentCore::SecretsManagerLocation},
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
                 when "secretsManager" then Variants::SecretsManager.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CertificateLocation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CertificateLocation",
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
              in Variants::SecretsManager then "secretsManager"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::CertificateLocation::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::CertificateLocation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::CertificateLocation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::CertificateLocation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::CertificateLocation.to_json(__v, json) } }
        end
      end
    end
  end

  # Filter configuration for narrowing down CloudWatch Logs sessions for
  # evaluation.
  class CloudWatchFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of specific session IDs to evaluate. If specified, only these
    # sessions are included in the evaluation.
    member session_ids : ::Array(::String), "sessionIds"

    # The time range filter for selecting sessions to evaluate.
    member time_range : AWS::BedrockAgentCore::SessionFilterConfig, "timeRange"

    # A list of session and trace ID pairs that restrict evaluation to
    # specific traces within a session. If specified, only the listed traces
    # are evaluated instead of the entire session.
    member session_trace_ids : ::Array(AWS::BedrockAgentCore::SessionTraceIds), "sessionTraceIds"

    define_shape_methods
  end

  # A filter for narrowing down agent traces from CloudWatch Logs based on
  # key-value comparisons.
  class CloudWatchLogsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key or field name to filter on within the agent trace data.
    member key : ::String, "key", required: true

    # **Required.**
    # The comparison operator to use for filtering.
    member operator : (AWS::BedrockAgentCore::CloudWatchLogsFilterOperator | ::String), "operator", converter: AWS::BedrockAgentCore::Converters::CloudWatchLogsFilterOperator, required: true

    # **Required.**
    # The value to compare against using the specified operator.
    member value : AWS::BedrockAgentCore::FilterValue::Type, "value", converter: AWS::BedrockAgentCore::FilterValue, required: true

    define_shape_methods
  end

  # The comparison operator used to filter CloudWatch Logs entries.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::CloudWatchLogsFilterOperator, CloudWatchLogsFilterOperator,
    {Equals, "Equals", ""},
    {NotEquals, "NotEquals", ""},
    {GreaterThan, "GreaterThan", ""},
    {LessThan, "LessThan", ""},
    {GreaterThanOrEqual, "GreaterThanOrEqual", ""},
    {LessThanOrEqual, "LessThanOrEqual", ""},
    {Contains, "Contains", ""},
    {NotContains, "NotContains", ""},
  )

  # A rule configuration for filtering agent traces from CloudWatch Logs.
  class CloudWatchLogsRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of filters to apply when reading agent traces.
    member filters : ::Array(AWS::BedrockAgentCore::CloudWatchLogsFilter), "filters"

    define_shape_methods
  end

  # The configuration for reading agent traces from CloudWatch Logs.
  class CloudWatchLogsSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of agent service names to filter traces within the specified
    # log groups.
    member service_names : ::Array(::String), "serviceNames", required: true

    # The list of CloudWatch log group names to read agent traces from.
    # Maximum of 10 log groups.
    member log_group_names : ::Array(::String), "logGroupNames", default: ::Array(::String).new

    # The list of CloudWatch log group name prefixes to read agent traces
    # from. Specify this instead of `logGroupNames` to match log groups by
    # prefix. Maximum of 5 prefixes. Specify either `logGroupNames` or
    # `logGroupNamePrefixes`, not both. One of the two is required.
    member log_group_name_prefixes : ::Array(::String), "logGroupNamePrefixes"

    # Optional filter configuration to narrow down which sessions to
    # evaluate.
    member filter_config : AWS::BedrockAgentCore::CloudWatchFilterConfig, "filterConfig"

    define_shape_methods
  end

  # A CloudWatch Logs source for a dataset generation. Specify either
  # `logGroupNames` or `logGroupNamePrefixes`.
  class CloudWatchLogsSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The service name of the agent, which matches the `service.name`
    # resource attribute in its traces. Specify exactly one.
    member service_names : ::Array(::String), "serviceNames", required: true

    # The names of the log groups to read, from 1 to 5. You can't specify
    # this together with `logGroupNamePrefixes`.
    member log_group_names : ::Array(::String), "logGroupNames"

    # Prefixes of the names of the log groups to read, from 1 to 5. You
    # can't specify this together with `logGroupNames`.
    member log_group_name_prefixes : ::Array(::String), "logGroupNamePrefixes"

    # The start of the time window to read sessions from. The default is 7
    # days before `endTime`.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The end of the time window to read sessions from. The default is the
    # time the generation starts.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Configuration for reading agent traces from CloudWatch Logs for
  # recommendation analysis.
  class CloudWatchLogsTraceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of CloudWatch log group ARNs to read agent traces from.
    member log_group_arns : ::Array(::String), "logGroupArns", required: true

    # **Required.**
    # The list of service names to filter traces within the specified log
    # groups.
    member service_names : ::Array(::String), "serviceNames", required: true

    # **Required.**
    # The start time of the time range to read traces from.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The end time of the time range to read traces from.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Optional rule configuration for filtering traces.
    member rule : AWS::BedrockAgentCore::CloudWatchLogsRule, "rule"

    define_shape_methods
  end

  # CloudWatch Logs destination for batch evaluation results.
  class CloudWatchOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the CloudWatch log group where evaluation results will be
    # written. This value doesn't apply when `resultDestination` is
    # `SOURCE_LOG_GROUP`, because results are written back to the trace
    # source log group. The name can't be under the service-reserved
    # `/aws/bedrock-agentcore/evaluations/` namespace, apart from the
    # service-managed default group.
    member log_group_name : ::String, "logGroupName", default: ""

    # The name of the CloudWatch log stream where evaluation results will be
    # written.
    member log_stream_name : ::String, "logStreamName", default: ""

    # The CloudWatch metrics namespace where evaluation result metrics are
    # published. If you omit this value, the service publishes metrics to
    # `Bedrock-AgentCore/Evaluations`. This value can't begin with `AWS/`.
    member metrics_namespace : ::String, "metricsNamespace"

    # The destination where evaluation results are written. Valid values:
    #
    # - `DEDICATED_LOG_GROUP` (default) – Writes results to a dedicated
    #   result log group.
    # - `SOURCE_LOG_GROUP` – Writes results back to the log group that the
    #   agent traces were read from. If you use this value, don't specify
    #   `logGroupName`.
    member result_destination : (AWS::BedrockAgentCore::ResultDestination | ::String), "resultDestination", default: AWS::BedrockAgentCore::ResultDestination::DedicatedLogGroup, converter: AWS::BedrockAgentCore::Converters::ResultDestination

    define_shape_methods
  end

  # The output produced by executing code in a code interpreter session in
  # Amazon Bedrock AgentCore. This structure contains the results of code
  # execution, including textual output, structured data, and error
  # information. Agents use these results to generate responses that
  # incorporate computation, data analysis, and visualization.
  class CodeInterpreterResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The textual content of the execution result. This includes standard
    # output from the code execution, such as print statements, console
    # output, and text representations of results.
    member content : ::Array(AWS::BedrockAgentCore::ContentBlock), "content", required: true

    # The structured content of the execution result. This includes
    # additional metadata about the execution, such as execution time,
    # memory usage, and structured representations of output data. The
    # format depends on the specific code interpreter and execution context.
    member structured_content : AWS::BedrockAgentCore::ToolResultStructuredContent, "structuredContent"

    # Indicates whether the result represents an error. If true, the content
    # contains error messages or exception information. If false, the
    # content contains successful execution results.
    member is_error : ::Bool, "isError"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::CodeInterpreterSessionStatus, CodeInterpreterSessionStatus,
    {Ready, "READY", ""},
    {Terminated, "TERMINATED", ""},
  )

  # A condensed representation of a code interpreter session in Amazon
  # Bedrock AgentCore. This structure contains key information about a code
  # interpreter session, including identifiers, status, and timestamps,
  # without the full details of the session configuration.
  class CodeInterpreterSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the code interpreter associated with the
    # session. This identifier specifies which code interpreter environment
    # is used for the session.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", required: true

    # **Required.**
    # The unique identifier of the code interpreter session. This identifier
    # is used in operations that interact with the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The current status of the code interpreter session. Possible values
    # include ACTIVE, STOPPING, and STOPPED.
    member status : (AWS::BedrockAgentCore::CodeInterpreterSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::CodeInterpreterSessionStatus, required: true

    # **Required.**
    # The timestamp when the code interpreter session was created. This
    # value is in ISO 8601 format.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the code interpreter session. This name helps identify and
    # manage the session.
    member name : ::String, "name"

    # The timestamp when the code interpreter session was last updated. This
    # value is in ISO 8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains output from a code interpreter stream.
  module CodeInterpreterStreamOutput
    module Readers
      define_variant_readers(
        {as_result, Variants::Result, AWS::BedrockAgentCore::CodeInterpreterResult},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentCore::AccessDeniedException},
        {as_conflict_exception, Variants::ConflictException, AWS::BedrockAgentCore::ConflictException},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentCore::InternalServerException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::BedrockAgentCore::ResourceNotFoundException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::BedrockAgentCore::ServiceQuotaExceededException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentCore::ThrottlingException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentCore::ValidationException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Result
        getter value : AWS::BedrockAgentCore::CodeInterpreterResult

        def initialize(@value : AWS::BedrockAgentCore::CodeInterpreterResult)
        end

        include Readers
        override_variant_reader(as_result, AWS::BedrockAgentCore::CodeInterpreterResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CodeInterpreterResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class AccessDeniedException
        getter value : AWS::BedrockAgentCore::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentCore::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentCore::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ConflictException
        getter value : AWS::BedrockAgentCore::ConflictException

        def initialize(@value : AWS::BedrockAgentCore::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::BedrockAgentCore::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalServerException
        getter value : AWS::BedrockAgentCore::InternalServerException

        def initialize(@value : AWS::BedrockAgentCore::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentCore::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ResourceNotFoundException
        getter value : AWS::BedrockAgentCore::ResourceNotFoundException

        def initialize(@value : AWS::BedrockAgentCore::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::BedrockAgentCore::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ServiceQuotaExceededException
        getter value : AWS::BedrockAgentCore::ServiceQuotaExceededException

        def initialize(@value : AWS::BedrockAgentCore::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::BedrockAgentCore::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ServiceQuotaExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ThrottlingException
        getter value : AWS::BedrockAgentCore::ThrottlingException

        def initialize(@value : AWS::BedrockAgentCore::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentCore::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ValidationException
        getter value : AWS::BedrockAgentCore::ValidationException

        def initialize(@value : AWS::BedrockAgentCore::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentCore::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Result | Variants::AccessDeniedException | Variants::ConflictException | Variants::InternalServerException | Variants::ResourceNotFoundException | Variants::ServiceQuotaExceededException | Variants::ThrottlingException | Variants::ValidationException | Unknown

    define_variant_factories(
      {result, Result, AWS::BedrockAgentCore::CodeInterpreterResult},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentCore::AccessDeniedException},
      {conflict_exception, ConflictException, AWS::BedrockAgentCore::ConflictException},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentCore::InternalServerException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::BedrockAgentCore::ResourceNotFoundException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::BedrockAgentCore::ServiceQuotaExceededException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentCore::ThrottlingException},
      {validation_exception, ValidationException, AWS::BedrockAgentCore::ValidationException},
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
                 when "result"                        then Variants::Result.new(pull)
                 when "accessDeniedException"         then Variants::AccessDeniedException.new(pull)
                 when "conflictException"             then Variants::ConflictException.new(pull)
                 when "internalServerException"       then Variants::InternalServerException.new(pull)
                 when "resourceNotFoundException"     then Variants::ResourceNotFoundException.new(pull)
                 when "serviceQuotaExceededException" then Variants::ServiceQuotaExceededException.new(pull)
                 when "throttlingException"           then Variants::ThrottlingException.new(pull)
                 when "validationException"           then Variants::ValidationException.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CodeInterpreterStreamOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CodeInterpreterStreamOutput",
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
              in Variants::Result                        then "result"
              in Variants::AccessDeniedException         then "accessDeniedException"
              in Variants::ConflictException             then "conflictException"
              in Variants::InternalServerException       then "internalServerException"
              in Variants::ResourceNotFoundException     then "resourceNotFoundException"
              in Variants::ServiceQuotaExceededException then "serviceQuotaExceededException"
              in Variants::ThrottlingException           then "throttlingException"
              in Variants::ValidationException           then "validationException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::CodeInterpreterStreamOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::CodeInterpreterStreamOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::CodeInterpreterStreamOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::CodeInterpreterStreamOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::CodeInterpreterStreamOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Coinbase CDP token request parameters.
  class CoinbaseCdpTokenRequestInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTP method for the payment API request.
    member request_method : (AWS::BedrockAgentCore::PaymentHttpMethodType | ::String), "requestMethod", converter: AWS::BedrockAgentCore::Converters::PaymentHttpMethodType, required: true

    # **Required.**
    # The path of the payment API request.
    member request_path : ::String, "requestPath", required: true

    # The host for the payment API request. Defaults to
    # "api.cdp.coinbase.com".
    member request_host : ::String, "requestHost"

    # Set to true for wallet write operations (requires walletSecret
    # configured).
    member include_wallet_auth_token : ::Bool, "includeWalletAuthToken", default: false

    # Request body JSON — used to generate wallet auth JWT.
    member request_body : ::String, "requestBody"

    define_shape_methods
  end

  # Coinbase CDP token response.
  class CoinbaseCdpTokenResponseOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Bearer Token for Authorization header.
    member bearer_token : ::String, "bearerToken", required: true

    # Wallet Auth Token for X-Wallet-Auth header.
    member wallet_auth_token : ::String, "walletAuthToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bearer_token="
      io << "[REDACTED]"
      io << ", wallet_auth_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::CommandExecutionStatus, CommandExecutionStatus,
    {Completed, "COMPLETED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  class CompleteResourceTokenAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OAuth2.0 token or user ID that was used to generate the workload
    # access token used for initiating the user authorization flow to
    # retrieve OAuth2.0 tokens.
    member user_identifier : AWS::BedrockAgentCore::UserIdentifier::Type, "userIdentifier", converter: AWS::BedrockAgentCore::UserIdentifier, required: true

    # **Required.**
    # Unique identifier for the user's authentication session for retrieving
    # OAuth2 tokens. This ID tracks the authorization flow state across
    # multiple requests and responses during the OAuth2 authentication
    # process.
    member session_uri : ::String, "sessionUri", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_identifier="
      io << "[REDACTED]"
      io << ", session_uri="
      @session_uri.inspect(io)
      io << ">"
    end
  end

  class CompleteResourceTokenAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A confidence interval for a statistical measurement.
  class ConfidenceInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The lower bound of the confidence interval.
    member lower : ::Float64, "lower", converter: AWS::JSON::Float64Converter

    # The upper bound of the confidence interval.
    member upper : ::Float64, "upper", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A reference to a specific version of a configuration bundle.
  class ConfigurationBundleRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration bundle.
    member bundle_arn : ::String, "bundleArn", required: true

    # **Required.**
    # The version of the configuration bundle.
    member bundle_version : ::String, "bundleVersion", required: true

    define_shape_methods
  end

  # Maps a tool name to its JSON path within a configuration bundle.
  class ConfigurationBundleToolEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tool.
    member tool_name : ::String, "toolName", required: true

    # **Required.**
    # The JSON path within the configuration bundle's components that
    # contains the tool description.
    member tool_description_json_path : ::String, "toolDescriptionJsonPath", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when the request conflicts with the current
  # state of the resource. This can happen when trying to modify a resource
  # that is currently being modified by another request, or when trying to
  # create a resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Contains the content of a memory item.
  module Content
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
      # The text content of the memory item.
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
            "Content",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Content",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::Content::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::Content.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::Content.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::Content.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::Content.to_json(__v, json) } }
        end
      end
    end
  end

  # A block of content in a response.
  class ContentBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of content in the block.
    member type_ : (AWS::BedrockAgentCore::ContentBlockType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::ContentBlockType, required: true

    # The text content of the block.
    member text : ::String, "text"

    # The binary data content of the block.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter

    # The MIME type of the content.
    member mime_type : ::String, "mimeType"

    # The URI of the content.
    member uri : ::String, "uri"

    # The name of the content block.
    member name : ::String, "name"

    # The description of the content block.
    member description : ::String, "description"

    # The size of the content in bytes.
    member size : ::Int64, "size"

    # The resource associated with the content block.
    member resource : AWS::BedrockAgentCore::ResourceContent, "resource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ContentBlockType, ContentBlockType,
    {Text, "text", ""},
    {Image, "image", ""},
    {EmbeddedResource, "resource", ""},
    {ResourceLink, "resource_link", ""},
  )

  # An event that contains incremental output from a command execution. This
  # event streams standard output and standard error content as it becomes
  # available during command execution.
  class ContentDeltaEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The standard output content from the command execution. This field
    # contains the incremental output written to stdout by the executing
    # command.
    member stdout : ::String, "stdout"

    # The standard error content from the command execution. This field
    # contains the incremental output written to stderr by the executing
    # command.
    member stderr : ::String, "stderr"

    define_shape_methods
  end

  # The source of the content to ingest. Only inline content is supported.
  module ContentSource
    module Readers
      define_variant_readers(
        {as_inline, Variants::Inline, AWS::BedrockAgentCore::InlineMemoryContent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content included directly in the request.
      class Inline
        getter value : AWS::BedrockAgentCore::InlineMemoryContent

        def initialize(@value : AWS::BedrockAgentCore::InlineMemoryContent)
        end

        include Readers
        override_variant_reader(as_inline, AWS::BedrockAgentCore::InlineMemoryContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::InlineMemoryContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Inline | Unknown

    define_variant_factories(
      {inline, Inline, AWS::BedrockAgentCore::InlineMemoryContent},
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
                 when "inline" then Variants::Inline.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentSource",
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
              in Variants::Inline then "inline"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ContentSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ContentSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ContentSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ContentSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ContentSource.to_json(__v, json) } }
        end
      end
    end
  end

  # An event that signals the start of content streaming from a command
  # execution. This event is sent when the command begins producing output.
  class ContentStartEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An event that signals the completion of a command execution. This event
  # contains the final status and exit code of the executed command.
  class ContentStopEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exit code returned by the executed command. An exit code of 0
    # indicates successful execution, -1 indicates a platform error, and
    # values greater than 0 indicate command-specific errors.
    member exit_code : ::Int32, "exitCode", required: true

    # **Required.**
    # The final status of the command execution. Valid values are
    # `COMPLETED` for successful completion or `TIMED_OUT` if the command
    # exceeded the specified timeout.
    member status : (AWS::BedrockAgentCore::CommandExecutionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::CommandExecutionStatus, required: true

    define_shape_methods
  end

  # The contextual information associated with an evaluation, including span
  # context details that identify the specific traces and sessions being
  # evaluated within the agent's execution flow.
  module Context
    module Readers
      define_variant_readers(
        {as_span_context, Variants::SpanContext, AWS::BedrockAgentCore::SpanContext},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The span context information that uniquely identifies the trace and
      # span being evaluated, including session ID, trace ID, and span ID for
      # precise targeting within the agent's execution flow.
      class SpanContext
        getter value : AWS::BedrockAgentCore::SpanContext

        def initialize(@value : AWS::BedrockAgentCore::SpanContext)
        end

        include Readers
        override_variant_reader(as_span_context, AWS::BedrockAgentCore::SpanContext)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::SpanContext.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SpanContext | Unknown

    define_variant_factories(
      {span_context, SpanContext, AWS::BedrockAgentCore::SpanContext},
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
                 when "spanContext" then Variants::SpanContext.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Context",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Context",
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
              in Variants::SpanContext then "spanContext"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::Context::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::Context.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::Context.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::Context.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::Context.to_json(__v, json) } }
        end
      end
    end
  end

  # Statistics for the control variant in an A/B test.
  class ControlStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the control variant.
    member variant_name : ::String, "variantName", required: true

    # **Required.**
    # The number of sessions evaluated for the control variant.
    member sample_size : ::Int32, "sampleSize", required: true

    # **Required.**
    # The mean evaluation score for the control variant.
    member mean : ::Float64, "mean", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Contains conversational content for an event payload.
  class Conversational
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content of the conversation message.
    member content : AWS::BedrockAgentCore::Content::Type, "content", converter: AWS::BedrockAgentCore::Content, required: true

    # **Required.**
    # The role of the participant in the conversation (for example, "user"
    # or "assistant").
    member role : (AWS::BedrockAgentCore::Role | ::String), "role", converter: AWS::BedrockAgentCore::Converters::Role, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", role="
      @role.inspect(io)
      io << ">"
    end
  end

  class CreateABTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the A/B test. Must be unique within your account.
    member name : ::String, "name", required: true

    # The description of the A/B test.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway to use for traffic
    # splitting.
    member gateway_arn : ::String, "gatewayArn", required: true

    # **Required.**
    # The list of variants for the A/B test. Must contain exactly two
    # variants: a control (C) and a treatment (T1), each with a
    # configuration bundle or target reference and a traffic weight.
    member variants : ::Array(AWS::BedrockAgentCore::Variant), "variants", required: true

    # Optional filter to restrict which gateway target paths are included in
    # the A/B test.
    member gateway_filter : AWS::BedrockAgentCore::GatewayFilter, "gatewayFilter"

    # **Required.**
    # The evaluation configuration specifying which online evaluation
    # configurations to use for measuring variant performance.
    member evaluation_config : AWS::BedrockAgentCore::ABTestEvaluationConfig::Type, "evaluationConfig", converter: AWS::BedrockAgentCore::ABTestEvaluationConfig, required: true

    # **Required.**
    # The IAM role ARN that grants permissions for the A/B test to access
    # gateway and evaluation resources.
    member role_arn : ::String, "roleArn", required: true

    # Whether to enable the A/B test immediately upon creation. If true,
    # traffic splitting begins automatically.
    member enable_on_create : ::Bool, "enableOnCreate"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    # A map of tag keys and values to associate with the A/B test.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateABTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created A/B test.
    member ab_test_id : ::String, "abTestId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created A/B test.
    member ab_test_arn : ::String, "abTestArn", required: true

    # **Required.**
    # The status of the A/B test.
    member status : (AWS::BedrockAgentCore::ABTestStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::ABTestStatus, required: true

    # **Required.**
    # The execution status indicating whether the A/B test is currently
    # running.
    member execution_status : (AWS::BedrockAgentCore::ABTestExecutionStatus | ::String), "executionStatus", converter: AWS::BedrockAgentCore::Converters::ABTestExecutionStatus, required: true

    # **Required.**
    # The timestamp when the A/B test was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the A/B test.
    member name : ::String, "name"

    define_shape_methods
  end

  # Request structure for creating a buyer approval URL.
  class CreateBuyerApprovalUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment intent.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment intent whose current version the buyer approves.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # **Required.**
    # The exact origin of the web page that is permitted to embed the buyer
    # approval widget.
    member parent_origin : ::String, "parentOrigin", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. A retry with the same token returns the
    # original URL.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for creating a buyer approval URL.
  class CreateBuyerApprovalUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the payment intent that the buyer approval URL is for.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # **Required.**
    # The version of the payment intent that the buyer approves through this
    # URL.
    member payment_intent_version : ::Int32, "paymentIntentVersion", required: true

    # **Required.**
    # The URL that opens buyer approval for the payment intent.
    member buyer_approval_url : ::String, "buyerApprovalUrl", required: true

    # **Required.**
    # The time by which the URL must first be opened.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_intent_id="
      @payment_intent_id.inspect(io)
      io << ", payment_intent_version="
      @payment_intent_version.inspect(io)
      io << ", buyer_approval_url="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  class CreateEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource in which to create the
    # event.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The identifier of the actor associated with this event. An actor
    # represents an entity that participates in sessions and generates
    # events.
    member actor_id : ::String, "actorId", required: true

    # The identifier of the session in which this event occurs. A session
    # represents a sequence of related events.
    member session_id : ::String, "sessionId"

    # **Required.**
    # The timestamp when the event occurred. If not specified, the current
    # time is used.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The content payload of the event. This can include conversational
    # data, JSON data, or binary content.
    member payload : ::Array(AWS::BedrockAgentCore::PayloadType::Type), "payload", converter: AWS::BedrockAgentCore::PayloadType::JSONArrayConverter, required: true

    # The branch information for this event. Branches allow for organizing
    # events into different conversation threads or paths.
    member branch : AWS::BedrockAgentCore::Branch, "branch"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, AgentCore ignores the request, but does not return an error.
    member client_token : ::String, "clientToken"

    # The key-value metadata to attach to the event.
    member metadata : ::Hash(::String, AWS::BedrockAgentCore::MetadataValue::Type), "metadata", converter: AWS::BedrockAgentCore::MetadataValue::JSONHashValueConverter

    # Controls long-term memory extraction for this event. When set to
    # `SKIP`, the event is stored in short-term memory but is excluded from
    # long-term memory extraction. If not specified, the event is processed
    # for extraction as usual.
    member extraction_mode : (AWS::BedrockAgentCore::ExtractionMode | ::String), "extractionMode", converter: AWS::BedrockAgentCore::Converters::ExtractionMode

    # The extraction configuration for long-term memory records. Use this
    # parameter to specify namespace variable keys and their values for
    # namespace substitution during extraction.
    member extraction_config : AWS::BedrockAgentCore::ExtractionConfig, "extractionConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", branch="
      @branch.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", extraction_mode="
      @extraction_mode.inspect(io)
      io << ", extraction_config="
      @extraction_config.inspect(io)
      io << ">"
    end
  end

  class CreateEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The event that was created.
    member event : AWS::BedrockAgentCore::Event, "event", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for creating a payment instrument.
  class CreatePaymentInstrumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment instrument.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment instrument.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment connector to use for this instrument.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The type of payment instrument being created.
    member payment_instrument_type : (AWS::BedrockAgentCore::PaymentInstrumentType | ::String), "paymentInstrumentType", converter: AWS::BedrockAgentCore::Converters::PaymentInstrumentType, required: true

    # **Required.**
    # The details of the payment instrument.
    member payment_instrument_details : AWS::BedrockAgentCore::PaymentInstrumentDetails::Type, "paymentInstrumentDetails", converter: AWS::BedrockAgentCore::PaymentInstrumentDetails, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", agent_name="
      @agent_name.inspect(io)
      io << ", payment_manager_arn="
      @payment_manager_arn.inspect(io)
      io << ", payment_connector_id="
      @payment_connector_id.inspect(io)
      io << ", payment_instrument_type="
      @payment_instrument_type.inspect(io)
      io << ", payment_instrument_details="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Response structure for creating a payment instrument.
  class CreatePaymentInstrumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created payment instrument.
    member payment_instrument : AWS::BedrockAgentCore::PaymentInstrument, "paymentInstrument", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_instrument="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for creating a payment intent.
  class CreatePaymentIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment intent.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment connector that processes this payment intent.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The checkout details for this payment intent, including the line items
    # and the total amount.
    member checkout_details : AWS::BedrockAgentCore::PaymentIntentCheckoutDetails, "checkoutDetails", required: true

    # **Required.**
    # When the funds are captured. Valid values:
    #
    # - `INSTANT` - Captures the funds when the payment intent is
    #   authorized.
    # - `FUTURE` - Holds the funds when the payment intent is authorized, so
    #   that you can capture them later with `CapturePaymentIntent`.
    # - `SETUP` - Saves a payment method without charging it. The service
    #   starts a Stripe-hosted Checkout Session in setup mode. Later
    #   `CapturePaymentIntent` calls charge the saved payment method
    #   off-session, one or more times, until the charges reach the total
    #   amount. Use it with the `UPTO` amount mode. Supported for Stripe
    #   payment connectors only.
    member capture_strategy : (AWS::BedrockAgentCore::CaptureStrategy | ::String), "captureStrategy", converter: AWS::BedrockAgentCore::Converters::CaptureStrategy, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for creating a payment intent.
  class CreatePaymentIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payment intent that you created.
    member payment_intent : AWS::BedrockAgentCore::PaymentIntent, "paymentIntent", required: true

    define_shape_methods
  end

  # Request structure for creating a payment session.
  class CreatePaymentSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment session.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this session.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # The spending limits for this payment session.
    member limits : AWS::BedrockAgentCore::SessionLimits, "limits"

    # **Required.**
    # The session expiry time in minutes. Must be between 15 and 480
    # minutes.
    member expiry_time_in_minutes : ::Int32, "expiryTimeInMinutes", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for creating a payment session.
  class CreatePaymentSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created payment session.
    member payment_session : AWS::BedrockAgentCore::PaymentSession, "paymentSession", required: true

    define_shape_methods
  end

  # Supported blockchain networks for crypto wallets.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::CryptoWalletNetwork, CryptoWalletNetwork,
    {Ethereum, "ETHEREUM", ""},
    {Solana, "SOLANA", ""},
  )

  # The input for a crypto X402 payment.
  class CryptoX402PaymentInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The version of the X402 protocol.
    member version : ::String, "version", required: true

    # **Required.**
    # The X402 payment payload.
    member payload : ::AWS::Document, "payload", required: true

    # The maximum on-chain Permit2 allowance to grant before signing the
    # payment authorization, in the asset's smallest denomination. This
    # field is valid only for the `upto` (metered) scheme; supplying it for
    # the `exact` scheme returns a validation error.
    #
    # When set, the service approves an ERC-20 allowance for this amount
    # before processing the payment. The approval sets, rather than adds to,
    # the wallet's allowance. Set this field only when the wallet needs
    # approving, for example on its first `upto` payment, to avoid a
    # redundant on-chain transaction. Omit the field to skip allowance
    # handling. This is the default, and the only behavior for the `exact`
    # scheme.
    member permit2_allowance_limit : ::String, "permit2AllowanceLimit"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " version="
      @version.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", permit2_allowance_limit="
      @permit2_allowance_limit.inspect(io)
      io << ">"
    end
  end

  # The output from a crypto X402 payment.
  class CryptoX402PaymentOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the X402 protocol.
    member version : ::String, "version", required: true

    # **Required.**
    # The X402 payment response payload.
    member payload : ::AWS::Document, "payload", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " version="
      @version.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Supported currency codes.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::Currency, Currency,
    {Usd, "USD", ""},
  )

  # A custom data identifier, defined by a regular expression.
  class CustomDataIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom data identifier. It can't be the same as the
    # name of a managed data identifier.
    member name : ::String, "name", required: true

    # **Required.**
    # The regular expression that matches the data to mask. Lookahead and
    # lookbehind aren't supported.
    member regex : ::String, "regex", required: true

    define_shape_methods
  end

  # A custom descriptor configuration for a registry record.
  class CustomDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inline content of the custom descriptor.
    member inline_content : ::String, "inlineContent"

    define_shape_methods
  end

  # Configuration for the data source used in evaluation.
  module DataSourceConfig
    module Readers
      define_variant_readers(
        {as_cloud_watch_logs, Variants::CloudWatchLogs, AWS::BedrockAgentCore::CloudWatchLogsSource},
        {as_online_evaluation_config_source, Variants::OnlineEvaluationConfigSource, AWS::BedrockAgentCore::OnlineEvaluationConfigSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for pulling agent session traces from CloudWatch Logs.
      class CloudWatchLogs
        getter value : AWS::BedrockAgentCore::CloudWatchLogsSource

        def initialize(@value : AWS::BedrockAgentCore::CloudWatchLogsSource)
        end

        include Readers
        override_variant_reader(as_cloud_watch_logs, AWS::BedrockAgentCore::CloudWatchLogsSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CloudWatchLogsSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reference an existing OnlineEvaluationConfig as session source
      class OnlineEvaluationConfigSource
        getter value : AWS::BedrockAgentCore::OnlineEvaluationConfigSource

        def initialize(@value : AWS::BedrockAgentCore::OnlineEvaluationConfigSource)
        end

        include Readers
        override_variant_reader(as_online_evaluation_config_source, AWS::BedrockAgentCore::OnlineEvaluationConfigSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OnlineEvaluationConfigSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CloudWatchLogs | Variants::OnlineEvaluationConfigSource | Unknown

    define_variant_factories(
      {cloud_watch_logs, CloudWatchLogs, AWS::BedrockAgentCore::CloudWatchLogsSource},
      {online_evaluation_config_source, OnlineEvaluationConfigSource, AWS::BedrockAgentCore::OnlineEvaluationConfigSource},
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
                 when "cloudWatchLogs"               then Variants::CloudWatchLogs.new(pull)
                 when "onlineEvaluationConfigSource" then Variants::OnlineEvaluationConfigSource.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataSourceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataSourceConfig",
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
              in Variants::CloudWatchLogs               then "cloudWatchLogs"
              in Variants::OnlineEvaluationConfigSource then "onlineEvaluationConfigSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::DataSourceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::DataSourceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::DataSourceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::DataSourceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::DataSourceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Identifies the dataset and the version of it that a batch evaluation
  # ran.
  class DatasetDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The version of the dataset that the batch evaluation ran. If the
    # request didn't specify a version, this is the latest published version
    # when the batch evaluation started.
    member dataset_version : ::String, "datasetVersion", required: true

    define_shape_methods
  end

  # The configuration for running the scenarios in a dataset against an
  # agent as part of a batch evaluation.
  class DatasetExecutionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dataset whose scenarios are sent to the agent. The dataset must
    # use the predefined evaluation schema, and the version that runs must
    # contain between 1 and 1,000 scenarios.
    member dataset : AWS::BedrockAgentCore::DatasetSource, "dataset", required: true

    # **Required.**
    # Specifies the agent runtime endpoint and the request template that the
    # batch evaluation uses to invoke the agent for each scenario in the
    # dataset.
    member agent_invocation : AWS::BedrockAgentCore::AgentInvocationConfig::Type, "agentInvocation", converter: AWS::BedrockAgentCore::AgentInvocationConfig, required: true

    define_shape_methods
  end

  # The details of the dataset and agent that a batch evaluation ran.
  class DatasetExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dataset and the version of it that the batch evaluation ran.
    member dataset : AWS::BedrockAgentCore::DatasetDetails, "dataset", required: true

    # **Required.**
    # The agent that the batch evaluation invoked.
    member agent_invocation : AWS::BedrockAgentCore::AgentInvocationDetails::Type, "agentInvocation", converter: AWS::BedrockAgentCore::AgentInvocationDetails, required: true

    define_shape_methods
  end

  # The status of a dataset generation.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::DatasetGenerationStatus, DatasetGenerationStatus,
    {InProgress, "IN_PROGRESS", "The generation is running."},
    {Completed, "COMPLETED", "The generation finished and added its examples to the dataset's draft."},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", "The generation finished, but some sessions failed. See `errorDetails` for\nthe errors."},
    {Failed, "FAILED", "The generation failed. See `failureReason` for the reason."},
    {Deleting, "DELETING", "The generation record is being deleted."},
  )

  # A summary of a dataset generation. To get its counts and the request it
  # was started with, call `GetDatasetGeneration`.
  class DatasetGenerationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dataset generation.
    member generation_id : ::String, "generationId", required: true

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The name of the dataset generation.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of scenario the generation produces.
    member scenario_type : (AWS::BedrockAgentCore::ScenarioType | ::String), "scenarioType", converter: AWS::BedrockAgentCore::Converters::ScenarioType, required: true

    # **Required.**
    # The status of the dataset generation.
    member status : (AWS::BedrockAgentCore::DatasetGenerationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::DatasetGenerationStatus, required: true

    # **Required.**
    # The time at which the dataset generation started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the dataset generation.
    member description : ::String, "description"

    # The time at which the dataset generation finished. Present only when
    # the generation has finished.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Identifies the dataset and the version of it to run.
  class DatasetSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # The number of a published version of the dataset. You can't run the
    # `DRAFT` version. If you don't specify a version, the batch evaluation
    # uses the latest published version.
    member dataset_version : ::String, "datasetVersion"

    define_shape_methods
  end

  class DeleteABTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the A/B test to delete.
    member ab_test_id : ::String, "abTestId", ignore_serialize: true, required: true, http: {location: :label, wire: "abTestId"}

    define_shape_methods
  end

  class DeleteABTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted A/B test.
    member ab_test_id : ::String, "abTestId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted A/B test.
    member ab_test_arn : ::String, "abTestArn", required: true

    # **Required.**
    # The status of the A/B test deletion operation.
    member status : (AWS::BedrockAgentCore::ABTestStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::ABTestStatus, required: true

    define_shape_methods
  end

  class DeleteBatchEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the batch evaluation to delete.
    member batch_evaluation_id : ::String, "batchEvaluationId", ignore_serialize: true, required: true, http: {location: :label, wire: "batchEvaluationId"}

    define_shape_methods
  end

  class DeleteBatchEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted batch evaluation.
    member batch_evaluation_id : ::String, "batchEvaluationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted batch evaluation.
    member batch_evaluation_arn : ::String, "batchEvaluationArn", required: true

    # **Required.**
    # The status of the batch evaluation deletion operation.
    member status : (AWS::BedrockAgentCore::BatchEvaluationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BatchEvaluationStatus, required: true

    define_shape_methods
  end

  class DeleteCapacityProviderSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the capacity provider associated with the
    # session.
    member capacity_provider_id : ::String, "capacityProviderId", ignore_serialize: true, required: true, http: {location: :label, wire: "capacityProviderId"}

    # **Required.**
    # The unique identifier of the capacity provider session to delete.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class DeleteCapacityProviderSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the capacity provider associated
    # with the deleted session.
    member capacity_provider_arn : ::String, "capacityProviderArn", required: true

    # **Required.**
    # The unique identifier of the deleted capacity provider session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The current status of the capacity provider session. When the status
    # is `Deleting`, the session is being deleted and is not available. When
    # the status is `Deleted`, the session is no longer available.
    member status : (AWS::BedrockAgentCore::CapacityProviderSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::CapacityProviderSessionStatus, required: true

    define_shape_methods
  end

  class DeleteDatasetGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The unique identifier of the dataset generation.
    member generation_id : ::String, "generationId", ignore_serialize: true, required: true, http: {location: :label, wire: "generationId"}

    define_shape_methods
  end

  class DeleteDatasetGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dataset generation.
    member generation_id : ::String, "generationId", required: true

    # **Required.**
    # The status of the dataset generation.
    member status : (AWS::BedrockAgentCore::DatasetGenerationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::DatasetGenerationStatus, required: true

    define_shape_methods
  end

  class DeleteEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource from which to delete
    # the event.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The identifier of the session containing the event to delete.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The identifier of the event to delete.
    member event_id : ::String, "eventId", ignore_serialize: true, required: true, http: {location: :label, wire: "eventId"}

    # **Required.**
    # The identifier of the actor associated with the event to delete.
    member actor_id : ::String, "actorId", ignore_serialize: true, required: true, http: {location: :label, wire: "actorId"}

    define_shape_methods
  end

  class DeleteEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the event that was deleted.
    member event_id : ::String, "eventId", required: true

    define_shape_methods
  end

  class DeleteMemoryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource from which to delete
    # the memory record.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The identifier of the memory record to delete.
    member memory_record_id : ::String, "memoryRecordId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryRecordId"}

    # The namespace of the memory record to delete. This value is used for
    # IAM condition key authorization.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    define_shape_methods
  end

  class DeleteMemoryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the memory record that was deleted.
    member memory_record_id : ::String, "memoryRecordId", required: true

    define_shape_methods
  end

  # Request structure for deleting a payment instrument.
  class DeletePaymentInstrumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID making the delete request. Must match the instrument's
    # userId.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # **Required.**
    # The payment manager ARN. Must match the instrument's
    # paymentManagerArn.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The payment connector ID. Must match the instrument's
    # paymentConnectorId.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The payment instrument ID to delete.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    define_shape_methods
  end

  # Response structure for deleting a payment instrument.
  class DeletePaymentInstrumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the instrument after deletion. Always DELETED for
    # successful soft delete.
    member status : (AWS::BedrockAgentCore::PaymentInstrumentStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::PaymentInstrumentStatus, required: true

    define_shape_methods
  end

  # Request structure for deleting a payment session.
  class DeletePaymentSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID making the delete request. Must match the session's
    # userId.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # **Required.**
    # The payment manager ARN. Must match the session's paymentManagerArn.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The payment session ID to delete.
    member payment_session_id : ::String, "paymentSessionId", required: true

    define_shape_methods
  end

  # Response structure for deleting a payment session.
  class DeletePaymentSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the deletion. Always DELETED for successful hard delete.
    member status : (AWS::BedrockAgentCore::PaymentSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::PaymentSessionStatus, required: true

    define_shape_methods
  end

  class DeleteRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the recommendation to delete.
    member recommendation_id : ::String, "recommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationId"}

    define_shape_methods
  end

  class DeleteRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the deleted recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # The status of the recommendation deletion operation.
    member status : (AWS::BedrockAgentCore::RecommendationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::RecommendationStatus, required: true

    define_shape_methods
  end

  # The type of descriptor associated with a registry record.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::DescriptorType, DescriptorType,
    {Mcp, "MCP", ""},
    {A2A, "A2A", ""},
    {Custom, "CUSTOM", ""},
    {AgentSkills, "AGENT_SKILLS", ""},
  )

  # Contains the descriptor configuration for a registry record. Only the
  # field that matches the record's `descriptorType` is populated.
  class Descriptors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MCP (Model Context Protocol) descriptor configuration. Populated
    # when the record's `descriptorType` is `MCP`.
    member mcp : AWS::BedrockAgentCore::McpDescriptor, "mcp"

    # The A2A (Agent-to-Agent) descriptor configuration. Populated when the
    # record's `descriptorType` is `A2A`.
    member a2a : AWS::BedrockAgentCore::A2aDescriptor, "a2a"

    # The custom descriptor configuration. Populated when the record's
    # `descriptorType` is `CUSTOM`.
    member custom : AWS::BedrockAgentCore::CustomDescriptor, "custom"

    # The agent skills descriptor configuration. Populated when the record's
    # `descriptorType` is `AGENT_SKILLS`.
    member agent_skills : AWS::BedrockAgentCore::AgentSkillsDescriptor, "agentSkills"

    define_shape_methods
  end

  # The domains to include in or exclude from the results. A root domain
  # also matches its subdomains. For example, `example.com` also matches
  # `docs.example.com`.
  class DomainFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domains to return results from. Results from other domains are not
    # returned.
    member include_ : ::Array(::String), "include"

    # The domains to never return results from.
    member exclude : ::Array(::String), "exclude"

    define_shape_methods
  end

  # An elliptic curve public key in JSON Web Key (JWK) format, as described
  # in RFC 7518 section 6.2, used to bind a payment token to the agent.
  class DpopJwk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key type. The only valid value is `EC`.
    member kty : (AWS::BedrockAgentCore::JwkKeyType | ::String), "kty", converter: AWS::BedrockAgentCore::Converters::JwkKeyType, required: true

    # **Required.**
    # The elliptic curve of the key.
    member crv : (AWS::BedrockAgentCore::JwkEllipticCurve | ::String), "crv", converter: AWS::BedrockAgentCore::Converters::JwkEllipticCurve, required: true

    # **Required.**
    # The x-coordinate of the elliptic curve point, base64url-encoded.
    member x : ::String, "x", required: true

    # **Required.**
    # The y-coordinate of the elliptic curve point, base64url-encoded.
    member y : ::String, "y", required: true

    define_shape_methods
  end

  struct DuplicateIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An exception thrown when attempting to create a resource with an
  # identifier that already exists.
  class DuplicateIdException < ServiceError
    json_error DuplicateIdExceptionPayload, message: message, message_key: "message"
  end

  # The configuration for mounting an Amazon Elastic File System (Amazon
  # EFS) access point that you own into a session.
  class EfsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Elastic File System
    # (Amazon EFS) access point to mount.
    member access_point_arn : ::String, "accessPointArn", required: true

    # **Required.**
    # The absolute path within the session at which the access point is
    # mounted, for example `/mnt/efs`. Each mount path must be unique across
    # all file system configurations in the session.
    member mount_path : ::String, "mountPath", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Elastic File System
    # (Amazon EFS) file system that owns the access point.
    member file_system_arn : ::String, "fileSystemArn", required: true

    define_shape_methods
  end

  # Embedded crypto wallet instrument details.
  class EmbeddedCryptoWallet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The blockchain network for this embedded crypto wallet. Supported
    # networks: ETHEREUM, SOLANA.
    member network : (AWS::BedrockAgentCore::CryptoWalletNetwork | ::String), "network", converter: AWS::BedrockAgentCore::Converters::CryptoWalletNetwork, required: true

    # **Required.**
    # List of linked accounts linked to this wallet. Each represents a way
    # the end user can authenticate to this wallet.
    member linked_accounts : ::Array(AWS::BedrockAgentCore::LinkedAccount::Type), "linkedAccounts", converter: AWS::BedrockAgentCore::LinkedAccount::JSONArrayConverter, required: true

    # The wallet address on the specified blockchain network.
    member wallet_address : ::String, "walletAddress"

    # URL for the end user to complete a provider-specific action such as
    # wallet linking or onboarding.
    member redirect_url : ::String, "redirectUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network="
      @network.inspect(io)
      io << ", linked_accounts="
      io << "[REDACTED]"
      io << ", wallet_address="
      @wallet_address.inspect(io)
      io << ", redirect_url="
      @redirect_url.inspect(io)
      io << ">"
    end
  end

  class EvaluateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the evaluator to use for scoring. Can be a
    # built-in evaluator (e.g., `Builtin.Helpfulness`,
    # `Builtin.Correctness`) or a custom evaluator Id created through the
    # control plane API.
    member evaluator_id : ::String, "evaluatorId", ignore_serialize: true, required: true, http: {location: :label, wire: "evaluatorId"}

    # **Required.**
    # The input data containing agent session spans to be evaluated.
    # Includes a list of spans in OpenTelemetry format from supported
    # frameworks like Strands (AgentCore Runtime) or LangGraph with
    # OpenInference instrumentation.
    member evaluation_input : AWS::BedrockAgentCore::EvaluationInput::Type, "evaluationInput", converter: AWS::BedrockAgentCore::EvaluationInput, required: true

    # The specific trace or span IDs to evaluate within the provided input.
    # Allows targeting evaluation at different levels: individual tool
    # calls, single request-response interactions (traces), or entire
    # conversation sessions.
    member evaluation_target : AWS::BedrockAgentCore::EvaluationTarget::Type, "evaluationTarget", converter: AWS::BedrockAgentCore::EvaluationTarget

    # Ground truth data to compare against agent responses during
    # evaluation. Allows to provide expected responses, assertions, and
    # expected tool trajectories at different evaluation levels.
    # Session-level reference inputs apply to the entire conversation, while
    # trace-level reference inputs target specific request-response
    # interactions identified by trace ID.
    member evaluation_reference_inputs : ::Array(AWS::BedrockAgentCore::EvaluationReferenceInput), "evaluationReferenceInputs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evaluator_id="
      @evaluator_id.inspect(io)
      io << ", evaluation_input="
      io << "[REDACTED]"
      io << ", evaluation_target="
      @evaluation_target.inspect(io)
      io << ", evaluation_reference_inputs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class EvaluateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed evaluation results containing scores, explanations, and
    # metadata. Includes the evaluator information, numerical or categorical
    # ratings based on the evaluator's rating scale, and token usage
    # statistics for the evaluation process.
    member evaluation_results : ::Array(AWS::BedrockAgentCore::EvaluationResultContent), "evaluationResults", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evaluation_results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A content block for ground truth data in evaluation reference inputs.
  # Supports text content for expected responses and assertions.
  module EvaluationContent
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
      # The text content of the ground truth data. Used for expected response
      # text and assertion statements.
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
            "EvaluationContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationContent",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::EvaluationContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::EvaluationContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::EvaluationContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::EvaluationContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::EvaluationContent.to_json(__v, json) } }
        end
      end
    end
  end

  # The expected tool call trajectory for trajectory-based evaluation.
  class EvaluationExpectedTrajectory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of tool names representing the expected tool call sequence.
    member tool_names : ::Array(::String), "toolNames"

    define_shape_methods
  end

  # The input data structure containing agent session spans in OpenTelemetry
  # format. Supports traces from frameworks like Strands (AgentCore Runtime)
  # and LangGraph with OpenInference instrumentation for comprehensive
  # evaluation.
  module EvaluationInput
    module Readers
      define_variant_readers(
        {as_session_spans, Variants::SessionSpans, ::Array(::AWS::Document)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The collection of spans representing agent execution traces within a
      # session. Each span contains detailed information about tool calls,
      # model interactions, and other agent activities that can be evaluated
      # for quality and performance.
      class SessionSpans
        getter value : ::Array(::AWS::Document)

        def initialize(@value : ::Array(::AWS::Document))
        end

        include Readers
        override_variant_reader(as_session_spans, ::Array(::AWS::Document))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::AWS::Document
          pull.read_array { arr << ::AWS::Document.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SessionSpans | Unknown

    define_variant_factories(
      {session_spans, SessionSpans, ::Array(::AWS::Document)},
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
                 when "sessionSpans" then Variants::SessionSpans.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationInput",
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
              in Variants::SessionSpans then "sessionSpans"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::EvaluationInput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::EvaluationInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::EvaluationInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::EvaluationInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::EvaluationInput.to_json(__v, json) } }
        end
      end
    end
  end

  # Aggregated results from a batch evaluation, including session completion
  # counts and evaluator score summaries.
  class EvaluationJobResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of sessions that have been successfully evaluated.
    member number_of_sessions_completed : ::Int32, "numberOfSessionsCompleted"

    # The number of sessions currently being evaluated.
    member number_of_sessions_in_progress : ::Int32, "numberOfSessionsInProgress"

    # The number of sessions that failed evaluation.
    member number_of_sessions_failed : ::Int32, "numberOfSessionsFailed"

    # The total number of sessions included in the batch evaluation.
    member total_number_of_sessions : ::Int32, "totalNumberOfSessions"

    # The number of sessions that were ignored during evaluation.
    member number_of_sessions_ignored : ::Int32, "numberOfSessionsIgnored"

    # A list of per-evaluator summary statistics.
    member evaluator_summaries : ::Array(AWS::BedrockAgentCore::EvaluatorSummary), "evaluatorSummaries"

    define_shape_methods
  end

  # Metadata for the evaluation, including session-specific ground truth data.
  module EvaluationMetadata
    module Readers
      define_variant_readers(
        {as_session_metadata, Variants::SessionMetadata, ::Array(AWS::BedrockAgentCore::SessionMetadataShape)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of session metadata entries containing ground truth data and
      # test scenario identifiers for specific sessions.
      class SessionMetadata
        getter value : ::Array(AWS::BedrockAgentCore::SessionMetadataShape)

        def initialize(@value : ::Array(AWS::BedrockAgentCore::SessionMetadataShape))
        end

        include Readers
        override_variant_reader(as_session_metadata, ::Array(AWS::BedrockAgentCore::SessionMetadataShape))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentCore::SessionMetadataShape
          pull.read_array { arr << AWS::BedrockAgentCore::SessionMetadataShape.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SessionMetadata | Unknown

    define_variant_factories(
      {session_metadata, SessionMetadata, ::Array(AWS::BedrockAgentCore::SessionMetadataShape)},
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
                 when "sessionMetadata" then Variants::SessionMetadata.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationMetadata",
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
              in Variants::SessionMetadata then "sessionMetadata"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::EvaluationMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::EvaluationMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::EvaluationMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::EvaluationMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::EvaluationMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  # A reference input containing ground truth data for evaluation, scoped to
  # a specific context level (session or trace) through its span context.
  class EvaluationReferenceInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The span context that identifies which session or trace this reference
    # input applies to, used for correlating ground truth with agent output.
    member context : AWS::BedrockAgentCore::Context::Type, "context", converter: AWS::BedrockAgentCore::Context, required: true

    # The expected response for trace-level evaluation. Built-in evaluators
    # that support this field compare the agent's actual response against
    # this value for assessment. Custom evaluators can access it through the
    # `{expected_response}` placeholder in their instructions.
    member expected_response : AWS::BedrockAgentCore::EvaluationContent::Type, "expectedResponse", converter: AWS::BedrockAgentCore::EvaluationContent

    # A list of assertion statements for session-level evaluation. Each
    # assertion describes an expected behavior or outcome the agent should
    # demonstrate during the session.
    member assertions : ::Array(AWS::BedrockAgentCore::EvaluationContent::Type), "assertions", converter: AWS::BedrockAgentCore::EvaluationContent::JSONArrayConverter

    # The expected tool call sequence for session-level trajectory
    # evaluation. Contains a list of tool names representing the tools the
    # agent is expected to invoke.
    member expected_trajectory : AWS::BedrockAgentCore::EvaluationExpectedTrajectory, "expectedTrajectory"

    define_shape_methods
  end

  # The comprehensive result of an evaluation containing the score,
  # explanation, evaluator metadata, and execution details. Provides both
  # quantitative ratings and qualitative insights about agent performance.
  class EvaluationResultContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluator used to generate this
    # result. For custom evaluators, this is the full ARN; for built-in
    # evaluators, this follows the pattern `Builtin.{EvaluatorName}`.
    member evaluator_arn : ::String, "evaluatorArn", required: true

    # **Required.**
    # The unique identifier of the evaluator that produced this result. This
    # matches the `evaluatorId` provided in the evaluation request and can
    # be used to identify which evaluator generated specific results.
    member evaluator_id : ::String, "evaluatorId", required: true

    # **Required.**
    # The human-readable name of the evaluator used for this evaluation. For
    # built-in evaluators, this is the descriptive name (e.g.,
    # "Helpfulness", "Correctness"); for custom evaluators, this is the
    # user-defined name.
    member evaluator_name : ::String, "evaluatorName", required: true

    # **Required.**
    # The contextual information associated with this evaluation result,
    # including span context details that identify the specific traces and
    # sessions that were evaluated.
    member context : AWS::BedrockAgentCore::Context::Type, "context", converter: AWS::BedrockAgentCore::Context, required: true

    # The name of the dimension that this result scores. This field is set
    # only on results produced by an evaluator that uses a multi-dimensional
    # rating scale, where each dimension is scored independently. For
    # evaluators with a single rating scale, this field is absent.
    member evaluation_dimension_name : ::String, "evaluationDimensionName"

    # The detailed explanation provided by the evaluator describing the
    # reasoning behind the assigned score. This qualitative feedback helps
    # understand why specific ratings were given and provides actionable
    # insights for improvement.
    member explanation : ::String, "explanation"

    # The numerical score assigned by the evaluator according to its
    # configured rating scale. For numerical scales, this is a decimal value
    # within the defined range. This field is not allowed for categorical
    # scales.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    # The categorical label assigned by the evaluator when using a
    # categorical rating scale. This provides a human-readable description
    # of the evaluation result (e.g., "Excellent", "Good", "Poor")
    # corresponding to the numerical value. For numerical scales, this field
    # is optional and provides a natural language explanation of what the
    # value means (e.g., value 0.5 = "Somewhat Helpful").
    member label : ::String, "label"

    # The token consumption statistics for this evaluation, including input
    # tokens, output tokens, and total tokens used by the underlying
    # language model during the evaluation process.
    member token_usage : AWS::BedrockAgentCore::TokenUsage, "tokenUsage"

    # The error message describing what went wrong if the evaluation failed.
    # Provides detailed information about evaluation failures to help
    # diagnose and resolve issues with evaluator configuration or input
    # data.
    member error_message : ::String, "errorMessage"

    # The error code indicating the type of failure that occurred during
    # evaluation. Used to programmatically identify and handle different
    # categories of evaluation errors.
    member error_code : ::String, "errorCode"

    # The list of reference input field names that were provided but not
    # used by the evaluator. Helps identify which ground truth data was not
    # consumed during evaluation.
    member ignored_reference_input_fields : ::Array(::String), "ignoredReferenceInputFields"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evaluator_arn="
      @evaluator_arn.inspect(io)
      io << ", evaluator_id="
      @evaluator_id.inspect(io)
      io << ", evaluator_name="
      @evaluator_name.inspect(io)
      io << ", context="
      @context.inspect(io)
      io << ", evaluation_dimension_name="
      @evaluation_dimension_name.inspect(io)
      io << ", explanation="
      io << "[REDACTED]"
      io << ", value="
      @value.inspect(io)
      io << ", label="
      @label.inspect(io)
      io << ", token_usage="
      @token_usage.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ", error_code="
      @error_code.inspect(io)
      io << ", ignored_reference_input_fields="
      @ignored_reference_input_fields.inspect(io)
      io << ">"
    end
  end

  # The specification of which trace or span IDs to evaluate within the
  # provided input data. Allows precise targeting of evaluation at different
  # levels: tool calls, traces, or sessions.
  module EvaluationTarget
    module Readers
      define_variant_readers(
        {as_span_ids, Variants::SpanIds, ::Array(::String)},
        {as_trace_ids, Variants::TraceIds, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The list of specific span IDs to evaluate within the provided traces.
      # Used to target evaluation at individual tool calls or specific
      # operations within the agent's execution flow.
      class SpanIds
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_span_ids, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The list of trace IDs to evaluate, representing complete
      # request-response interactions. Used to evaluate entire conversation
      # turns or specific agent interactions within a session.
      class TraceIds
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_trace_ids, ::Array(::String))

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

    alias Type = Variants::SpanIds | Variants::TraceIds | Unknown

    define_variant_factories(
      {span_ids, SpanIds, ::Array(::String)},
      {trace_ids, TraceIds, ::Array(::String)},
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
                 when "spanIds"  then Variants::SpanIds.new(pull)
                 when "traceIds" then Variants::TraceIds.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EvaluationTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EvaluationTarget",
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
              in Variants::SpanIds  then "spanIds"
              in Variants::TraceIds then "traceIds"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::EvaluationTarget::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::EvaluationTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::EvaluationTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::EvaluationTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::EvaluationTarget.to_json(__v, json) } }
        end
      end
    end
  end

  # An evaluator to run against sessions during batch evaluation.
  class Evaluator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the evaluator. Can reference built-in
    # evaluators (e.g., `Builtin.Helpfulness`) or custom evaluators.
    member evaluator_id : ::String, "evaluatorId", required: true

    define_shape_methods
  end

  # A condition on a session's evaluation result.
  class EvaluatorFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the evaluator whose result to compare.
    member evaluator_id : ::String, "evaluatorId", required: true

    # **Required.**
    # How to compare the evaluation result with `value`.
    member operator : (AWS::BedrockAgentCore::GenerationFilterOperator | ::String), "operator", converter: AWS::BedrockAgentCore::Converters::GenerationFilterOperator, required: true

    # **Required.**
    # The value to compare the evaluation result with. Use `doubleValue` for
    # a score and `stringValue` for a label. `booleanValue` isn't supported.
    member value : AWS::BedrockAgentCore::GenerationFilterValue::Type, "value", converter: AWS::BedrockAgentCore::GenerationFilterValue, required: true

    # The dimension of the evaluator's result to compare. Required for an
    # evaluator that scores more than one dimension. Don't specify it for
    # any other evaluator.
    member evaluation_dimension_name : ::String, "evaluationDimensionName"

    # How to combine the evaluator's per-trace or per-span results into one
    # result for the session. Required for an evaluator that scores traces
    # or spans. Don't specify it for an evaluator that scores sessions.
    member aggregation : (AWS::BedrockAgentCore::ResultAggregation | ::String), "aggregation", converter: AWS::BedrockAgentCore::Converters::ResultAggregation

    define_shape_methods
  end

  # Statistical metrics for a single evaluator comparing control and
  # treatment variants.
  class EvaluatorMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluator.
    member evaluator_arn : ::String, "evaluatorArn", required: true

    # **Required.**
    # The statistics for the control variant.
    member control_stats : AWS::BedrockAgentCore::ControlStats, "controlStats", required: true

    # **Required.**
    # The results for each treatment variant compared against the control.
    member variant_results : ::Array(AWS::BedrockAgentCore::VariantResult), "variantResults", required: true

    define_shape_methods
  end

  # Aggregated statistics for an evaluator.
  class EvaluatorStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The average score across all evaluated sessions for this evaluator.
    member average_score : ::Float64, "averageScore", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Summary statistics for a single evaluator within a batch evaluation.
  class EvaluatorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the evaluator.
    member evaluator_id : ::String, "evaluatorId"

    # The name of the dimension that this summary covers. This field is set
    # only for evaluators that use a multi-dimensional rating scale, where
    # each dimension is summarized separately. For single-scale evaluators,
    # this field is not set.
    member evaluation_dimension_name : ::String, "evaluationDimensionName"

    # The aggregated statistics for this evaluator.
    member statistics : AWS::BedrockAgentCore::EvaluatorStatistics, "statistics"

    # The total number of sessions evaluated by this evaluator.
    member total_evaluated : ::Int32, "totalEvaluated"

    # The total number of sessions that failed evaluation by this evaluator.
    member total_failed : ::Int32, "totalFailed"

    define_shape_methods
  end

  # Contains information about an event in an AgentCore Memory resource.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the AgentCore Memory resource containing the event.
    member memory_id : ::String, "memoryId", required: true

    # **Required.**
    # The identifier of the actor associated with the event.
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The identifier of the session containing the event.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The unique identifier of the event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The timestamp when the event occurred.
    member event_timestamp : ::Time, "eventTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The content payload of the event.
    member payload : ::Array(AWS::BedrockAgentCore::PayloadType::Type), "payload", converter: AWS::BedrockAgentCore::PayloadType::JSONArrayConverter, required: true

    # The branch information for the event.
    member branch : AWS::BedrockAgentCore::Branch, "branch"

    # Metadata associated with an event.
    member metadata : ::Hash(::String, AWS::BedrockAgentCore::MetadataValue::Type), "metadata", converter: AWS::BedrockAgentCore::MetadataValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", event_id="
      @event_id.inspect(io)
      io << ", event_timestamp="
      @event_timestamp.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", branch="
      @branch.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  # The condition to use for filtering sessions by events.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::EventFilterCondition, EventFilterCondition,
    {HasEvents, "HAS_EVENTS", ""},
  )

  # Filter expression for retrieving events based on metadata associated
  # with an event.
  class EventMetadataFilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Left operand of the event metadata filter expression.
    member left : AWS::BedrockAgentCore::LeftExpression::Type, "left", converter: AWS::BedrockAgentCore::LeftExpression, required: true

    # **Required.**
    # Operator applied to the event metadata filter expression.
    member operator : (AWS::BedrockAgentCore::OperatorType | ::String), "operator", converter: AWS::BedrockAgentCore::Converters::OperatorType, required: true

    # Right operand of the event metadata filter expression.
    member right : AWS::BedrockAgentCore::RightExpression::Type, "right", converter: AWS::BedrockAgentCore::RightExpression

    define_shape_methods
  end

  # A session associated with an execution summary cluster.
  class ExecutionSummaryAffectedSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The approach taken by the agent during this session.
    member approach_taken : ::String, "approachTaken", required: true

    # **Required.**
    # The final outcome of the session.
    member final_outcome : ::String, "finalOutcome", required: true

    define_shape_methods
  end

  # A cluster of similar execution patterns identified across sessions.
  class ExecutionSummaryCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the execution summary cluster.
    member cluster_id : ::Int32, "clusterId", required: true

    # **Required.**
    # The name of the execution pattern cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the execution pattern.
    member description : ::String, "description", required: true

    # **Required.**
    # The number of sessions with this execution pattern.
    member affected_session_count : ::Int32, "affectedSessionCount", required: true

    # **Required.**
    # The list of sessions with this execution pattern.
    member affected_sessions : ::Array(AWS::BedrockAgentCore::ExecutionSummaryAffectedSession), "affectedSessions", required: true

    define_shape_methods
  end

  # The execution summary clustering result containing grouped execution
  # patterns identified across evaluated sessions.
  class ExecutionSummaryClusteringResultContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of execution summary clusters identified across analyzed
    # sessions.
    member execution_summaries : ::Array(AWS::BedrockAgentCore::ExecutionSummaryCluster), "executionSummaries", required: true

    define_shape_methods
  end

  # Configuration for a customer-managed external proxy server. Includes
  # server location, optional domain-based routing patterns, and
  # authentication credentials.
  class ExternalProxy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The hostname of the proxy server. Must be a valid DNS hostname
    # (maximum 253 characters).
    member server : ::String, "server", required: true

    # **Required.**
    # The port number of the proxy server. Valid range: 1-65535.
    member port : ::Int32, "port", required: true

    # Optional array of domain patterns that should route through this
    # specific proxy. Supports `.example.com` for subdomain matching
    # (matches any subdomain of example.com) or `example.com` for exact
    # domain matching. If omitted, this proxy acts as a catch-all for
    # domains not matched by other proxies. Maximum 100 patterns per proxy,
    # each up to 253 characters.
    member domain_patterns : ::Array(::String), "domainPatterns"

    # Optional authentication credentials for the proxy server. If omitted,
    # the proxy is accessed without authentication (useful for
    # IP-allowlisted proxies).
    member credentials : AWS::BedrockAgentCore::ProxyCredentials::Type, "credentials", converter: AWS::BedrockAgentCore::ProxyCredentials

    define_shape_methods
  end

  # The configuration for extraction behavior. Use this structure to specify
  # namespace variable keys and their values for namespace substitution
  # during long-term memory extraction.
  class ExtractionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of `namespaceKeys` to their values. The service substitutes
    # these values into `namespaceTemplates` during long-term memory
    # extraction to control namespace hierarchy.
    member namespace_variables : ::Hash(::String, ::String), "namespaceVariables"

    define_shape_methods
  end

  # Represents the metadata of a memory extraction job such as the message
  # identifiers that compose this job.
  class ExtractionJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the extraction job.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  # Filters for querying memory extraction jobs based on various criteria.
  class ExtractionJobFilterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The memory strategy identifier to filter extraction jobs by. If
    # specified, only extraction jobs with this strategy ID are returned.
    member strategy_id : ::String, "strategyId"

    # The unique identifier of the session. If specified, only extraction
    # jobs with this session ID are returned.
    member session_id : ::String, "sessionId"

    # The identifier of the actor. If specified, only extraction jobs with
    # this actor ID are returned.
    member actor_id : ::String, "actorId"

    # The status of the extraction job. If specified, only extraction jobs
    # with this status are returned.
    member status : (AWS::BedrockAgentCore::ExtractionJobStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::ExtractionJobStatus

    define_shape_methods
  end

  # The list of messages that compose this extraction job.
  module ExtractionJobMessages
    module Readers
      define_variant_readers(
        {as_messages_list, Variants::MessagesList, ::Array(AWS::BedrockAgentCore::MessageMetadata)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The list of messages that compose this extraction job.
      class MessagesList
        getter value : ::Array(AWS::BedrockAgentCore::MessageMetadata)

        def initialize(@value : ::Array(AWS::BedrockAgentCore::MessageMetadata))
        end

        include Readers
        override_variant_reader(as_messages_list, ::Array(AWS::BedrockAgentCore::MessageMetadata))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentCore::MessageMetadata
          pull.read_array { arr << AWS::BedrockAgentCore::MessageMetadata.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MessagesList | Unknown

    define_variant_factories(
      {messages_list, MessagesList, ::Array(AWS::BedrockAgentCore::MessageMetadata)},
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
                 when "messagesList" then Variants::MessagesList.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExtractionJobMessages",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExtractionJobMessages",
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
              in Variants::MessagesList then "messagesList"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ExtractionJobMessages::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ExtractionJobMessages.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ExtractionJobMessages.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ExtractionJobMessages.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ExtractionJobMessages.to_json(__v, json) } }
        end
      end
    end
  end

  # Metadata information associated with this extraction job.
  class ExtractionJobMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the extraction job.
    member job_id : ::String, "jobID", required: true

    # **Required.**
    # The messages associated with the extraction job.
    member messages : AWS::BedrockAgentCore::ExtractionJobMessages::Type, "messages", converter: AWS::BedrockAgentCore::ExtractionJobMessages, required: true

    # The current status of the extraction job.
    member status : (AWS::BedrockAgentCore::ExtractionJobStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::ExtractionJobStatus

    # The cause of failure, if the job did not complete successfully.
    member failure_reason : ::String, "failureReason"

    # The identifier of the memory strategy for this extraction job.
    member strategy_id : ::String, "strategyId"

    # The identifier of the session for this extraction job.
    member session_id : ::String, "sessionId"

    # The identifier of the actor for this extraction job.
    member actor_id : ::String, "actorId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ExtractionJobStatus, ExtractionJobStatus,
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ExtractionMode, ExtractionMode,
    {Skip, "SKIP", ""},
  )

  # The failure analysis clustering result containing categorized failure
  # clusters with root causes and remediation recommendations.
  class FailureAnalysisResultContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of failure category clusters identified across analyzed
    # sessions.
    member failures : ::Array(AWS::BedrockAgentCore::FailureCategoryCluster), "failures", required: true

    define_shape_methods
  end

  # A top-level failure category identified by clustering similar failure
  # patterns across sessions.
  class FailureCategoryCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the failure category cluster.
    member cluster_id : ::Int32, "clusterId", required: true

    # **Required.**
    # The name of the failure category.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the failure category pattern.
    member description : ::String, "description", required: true

    # **Required.**
    # The number of sessions affected by this failure category.
    member affected_session_count : ::Int32, "affectedSessionCount", required: true

    # **Required.**
    # The list of failure subcategories within this category.
    member sub_categories : ::Array(AWS::BedrockAgentCore::FailureSubCategoryCluster), "subCategories", required: true

    define_shape_methods
  end

  # Details about a specific span where a failure was detected.
  class FailureSpanDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the span where the failure occurred.
    member span_id : ::String, "spanId", required: true

    # **Required.**
    # The trace identifier associated with the failure span.
    member trace_id : ::String, "traceId", required: true

    # **Required.**
    # The failure signals detected in this span.
    member signals : ::Array(AWS::BedrockAgentCore::InsightsFailureSignal), "signals", required: true

    define_shape_methods
  end

  # A subcategory of failures within a top-level failure category.
  class FailureSubCategoryCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the failure subcategory cluster.
    member cluster_id : ::Int32, "clusterId", required: true

    # **Required.**
    # The name of the failure subcategory.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the failure subcategory pattern.
    member description : ::String, "description", required: true

    # **Required.**
    # The number of sessions affected by this failure subcategory.
    member affected_session_count : ::Int32, "affectedSessionCount", required: true

    # **Required.**
    # The list of root cause clusters identified within this subcategory.
    member root_causes : ::Array(AWS::BedrockAgentCore::RootCauseCluster), "rootCauses", required: true

    define_shape_methods
  end

  # Contains filter criteria for listing events.
  class FilterInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The branch filter criteria to apply when listing events.
    member branch : AWS::BedrockAgentCore::BranchFilter, "branch"

    # Event metadata filter criteria to apply when retrieving events.
    member event_metadata : ::Array(AWS::BedrockAgentCore::EventMetadataFilterExpression), "eventMetadata"

    define_shape_methods
  end

  # A value used in filter comparisons, supporting different data types.
  module FilterValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string value for text-based filtering.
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

      # A numeric value for numerical filtering and comparisons.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # A boolean value for true/false filtering conditions.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::DoubleValue | Variants::BooleanValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {double_value, DoubleValue, ::Float64},
      {boolean_value, BooleanValue, ::Bool},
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
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FilterValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FilterValue",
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
              in Variants::StringValue  then "stringValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::BooleanValue then "booleanValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::FilterValue::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::FilterValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::FilterValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::FilterValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::FilterValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of location in a session that a finding points to: a span ID, a
  # trace ID, or a span name.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::FindingTargetType, FindingTargetType,
    {SpanId, "SPAN_ID", ""},
    {TraceId, "TRACE_ID", ""},
    {SpanName, "SPAN_NAME", ""},
  )

  # A filter to restrict which gateway target paths are included in the A/B
  # test.
  class GatewayFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of target path patterns to include in the A/B test.
    member target_paths : ::Array(::String), "targetPaths"

    define_shape_methods
  end

  # A condition on a session attribute.
  class GenerationAttributeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute key.
    member key : ::String, "key", required: true

    # **Required.**
    # How to compare the attribute with `value`.
    member operator : (AWS::BedrockAgentCore::GenerationFilterOperator | ::String), "operator", converter: AWS::BedrockAgentCore::Converters::GenerationFilterOperator, required: true

    # **Required.**
    # The value to compare the attribute with.
    member value : AWS::BedrockAgentCore::GenerationFilterValue::Type, "value", converter: AWS::BedrockAgentCore::GenerationFilterValue, required: true

    define_shape_methods
  end

  # The failures in a dataset generation that share an error code.
  class GenerationErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code, for example `ACCESS_DENIED` or `EXPIRED_CREDENTIALS`.
    # New codes can be added.
    member error_code : ::String, "errorCode"

    # A description of the error.
    member error_message : ::String, "errorMessage"

    # The number of sessions and traces that failed with this error code.
    # Absent for a generation that finished before failures were counted by
    # code. In that case, `sessionIds` is a sample.
    member count : ::Int32, "count"

    # Up to 10 of the sessions that failed with this error code. Each entry
    # is a session ID, or the ID of a trace named in the request.
    member session_ids : ::Array(::String), "sessionIds"

    define_shape_methods
  end

  # How a filter compares a value.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::GenerationFilterOperator, GenerationFilterOperator,
    {Equals, "Equals", ""},
    {NotEquals, "NotEquals", ""},
    {GreaterThan, "GreaterThan", ""},
    {LessThan, "LessThan", ""},
    {GreaterThanOrEqual, "GreaterThanOrEqual", ""},
    {LessThanOrEqual, "LessThanOrEqual", ""},
    {Contains, "Contains", ""},
    {NotContains, "NotContains", ""},
  )

  # The value a filter compares with. Specify exactly one. Attribute filters
  # support all three types. Evaluator filters support `stringValue` and
  # `doubleValue`.
  module GenerationFilterValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string value.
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

      # A numeric value.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # A Boolean value.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::DoubleValue | Variants::BooleanValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {double_value, DoubleValue, ::Float64},
      {boolean_value, BooleanValue, ::Bool},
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
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GenerationFilterValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GenerationFilterValue",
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
              in Variants::StringValue  then "stringValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::BooleanValue then "booleanValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::GenerationFilterValue::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::GenerationFilterValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::GenerationFilterValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::GenerationFilterValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::GenerationFilterValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Conditions that a session must meet to be selected. A session must meet
  # every condition you specify. Attribute and turn count filters work with
  # any source. Evaluator filters need a source that has evaluation results.
  class GenerationFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Attribute conditions, up to 5. A session must meet all of them. An
    # attribute on a span matches when any span in the session meets the
    # condition.
    member attribute_filters : ::Array(AWS::BedrockAgentCore::GenerationAttributeFilter), "attributeFilters"

    # The range of turns a session can have. For example, set `max` to 1 for
    # single-turn sessions only, or `min` to 2 for multi-turn sessions only.
    # Sessions with more than 100 turns are never selected.
    member turn_count : AWS::BedrockAgentCore::TurnCountRange, "turnCount"

    # Conditions on evaluation results, up to 10. A session must meet all of
    # them. You can use these only with an `onlineEvaluation` or
    # `batchEvaluation` source. A `cloudWatchLogs` source has no evaluation
    # results.
    member evaluator_filters : ::Array(AWS::BedrockAgentCore::EvaluatorFilter), "evaluatorFilters"

    define_shape_methods
  end

  # The number of session and trace IDs a dataset generation was started
  # with.
  class GenerationIdentifierCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of session IDs in the request.
    member session_id_count : ::Int32, "sessionIdCount"

    # The number of trace IDs in the request.
    member trace_id_count : ::Int32, "traceIdCount"

    define_shape_methods
  end

  # The sessions and traces to generate examples from. Specify at least one
  # session ID or trace ID. A session with more than 100 turns is reported
  # as an error and produces no example.
  class GenerationIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The IDs of the sessions to use, up to 25.
    member session_ids : ::Array(::String), "sessionIds"

    # The IDs of the traces to use, up to 25.
    member trace_ids : ::Array(::String), "traceIds"

    define_shape_methods
  end

  # Counts of the sessions, scenarios and examples a dataset generation has
  # processed.
  class GenerationResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of sessions that matched the filters or were named in the
    # request, before sampling. This includes sessions that later failed.
    member sessions_matched : ::Int32, "sessionsMatched"

    # The number of sessions left after sampling.
    member sessions_selected : ::Int32, "sessionsSelected"

    # The number of sessions left out because an evaluator filter had no
    # result to compare, either because the session wasn't evaluated yet or
    # because the evaluation failed.
    member sessions_unscored : ::Int32, "sessionsUnscored"

    # The number of sessions dropped because of an error. See `errorDetails`
    # for the errors.
    member sessions_failed : ::Int32, "sessionsFailed"

    # The number of scenarios generated.
    member scenarios_generated : ::Int32, "scenariosGenerated"

    # The number of scenarios left out as duplicates, of each other or of
    # examples already in the draft.
    member scenarios_deduplicated : ::Int32, "scenariosDeduplicated"

    # The number of examples added to the dataset's draft.
    member examples_written : ::Int32, "examplesWritten"

    # The number of added examples that have reference fields.
    member examples_with_ground_truth : ::Int32, "examplesWithGroundTruth"

    define_shape_methods
  end

  # How many scenarios a dataset generation produces.
  class GenerationSamplingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of scenarios to generate, from 1 to 1,000. The
    # default is 100. The generation produces at most one scenario for each
    # selected session. The dataset's draft examples plus this value can't
    # be more than 1,000.
    member max_scenarios : ::Int32, "maxScenarios"

    define_shape_methods
  end

  # How a dataset generation chooses sessions. Specify exactly one: filters,
  # to have AgentCore find matching sessions, or identifiers, to name the
  # sessions and traces yourself. Sessions and traces you name aren't filtered
  # further.
  module GenerationSelection
    module Readers
      define_variant_readers(
        {as_filters, Variants::Filters, AWS::BedrockAgentCore::GenerationFilters},
        {as_identifiers, Variants::Identifiers, AWS::BedrockAgentCore::GenerationIdentifiers},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Conditions that a session must meet to be selected.
      class Filters
        getter value : AWS::BedrockAgentCore::GenerationFilters

        def initialize(@value : AWS::BedrockAgentCore::GenerationFilters)
        end

        include Readers
        override_variant_reader(as_filters, AWS::BedrockAgentCore::GenerationFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::GenerationFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The sessions and traces to use.
      class Identifiers
        getter value : AWS::BedrockAgentCore::GenerationIdentifiers

        def initialize(@value : AWS::BedrockAgentCore::GenerationIdentifiers)
        end

        include Readers
        override_variant_reader(as_identifiers, AWS::BedrockAgentCore::GenerationIdentifiers)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::GenerationIdentifiers.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Filters | Variants::Identifiers | Unknown

    define_variant_factories(
      {filters, Filters, AWS::BedrockAgentCore::GenerationFilters},
      {identifiers, Identifiers, AWS::BedrockAgentCore::GenerationIdentifiers},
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
                 when "filters"     then Variants::Filters.new(pull)
                 when "identifiers" then Variants::Identifiers.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GenerationSelection",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GenerationSelection",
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
              in Variants::Filters     then "filters"
              in Variants::Identifiers then "identifiers"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::GenerationSelection::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::GenerationSelection.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::GenerationSelection.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::GenerationSelection.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::GenerationSelection.to_json(__v, json) } }
        end
      end
    end
  end

  # How a dataset generation was asked to choose sessions. Filters are
  # returned as submitted. Session and trace IDs are returned as counts, and
  # the IDs themselves are never returned.
  module GenerationSelectionRecord
    module Readers
      define_variant_readers(
        {as_filters, Variants::Filters, AWS::BedrockAgentCore::GenerationFilters},
        {as_identifiers, Variants::Identifiers, AWS::BedrockAgentCore::GenerationIdentifierCounts},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The filters the generation was started with.
      class Filters
        getter value : AWS::BedrockAgentCore::GenerationFilters

        def initialize(@value : AWS::BedrockAgentCore::GenerationFilters)
        end

        include Readers
        override_variant_reader(as_filters, AWS::BedrockAgentCore::GenerationFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::GenerationFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The number of session and trace IDs the generation was started with.
      class Identifiers
        getter value : AWS::BedrockAgentCore::GenerationIdentifierCounts

        def initialize(@value : AWS::BedrockAgentCore::GenerationIdentifierCounts)
        end

        include Readers
        override_variant_reader(as_identifiers, AWS::BedrockAgentCore::GenerationIdentifierCounts)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::GenerationIdentifierCounts.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Filters | Variants::Identifiers | Unknown

    define_variant_factories(
      {filters, Filters, AWS::BedrockAgentCore::GenerationFilters},
      {identifiers, Identifiers, AWS::BedrockAgentCore::GenerationIdentifierCounts},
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
                 when "filters"     then Variants::Filters.new(pull)
                 when "identifiers" then Variants::Identifiers.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GenerationSelectionRecord",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GenerationSelectionRecord",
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
              in Variants::Filters     then "filters"
              in Variants::Identifiers then "identifiers"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::GenerationSelectionRecord::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::GenerationSelectionRecord.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::GenerationSelectionRecord.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::GenerationSelectionRecord.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::GenerationSelectionRecord.to_json(__v, json) } }
        end
      end
    end
  end

  # The source of a dataset generation.
  module GenerationSource
    module Readers
      define_variant_readers(
        {as_trace_generation, Variants::TraceGeneration, AWS::BedrockAgentCore::TraceGenerationSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Generates examples from your agent's traces.
      class TraceGeneration
        getter value : AWS::BedrockAgentCore::TraceGenerationSource

        def initialize(@value : AWS::BedrockAgentCore::TraceGenerationSource)
        end

        include Readers
        override_variant_reader(as_trace_generation, AWS::BedrockAgentCore::TraceGenerationSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::TraceGenerationSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TraceGeneration | Unknown

    define_variant_factories(
      {trace_generation, TraceGeneration, AWS::BedrockAgentCore::TraceGenerationSource},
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
                 when "traceGeneration" then Variants::TraceGeneration.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GenerationSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GenerationSource",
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
              in Variants::TraceGeneration then "traceGeneration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::GenerationSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::GenerationSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::GenerationSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::GenerationSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::GenerationSource.to_json(__v, json) } }
        end
      end
    end
  end

  # The source a dataset generation was started with.
  module GenerationSourceRecord
    module Readers
      define_variant_readers(
        {as_trace_generation, Variants::TraceGeneration, AWS::BedrockAgentCore::TraceGenerationRecord},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The trace source the generation was started with.
      class TraceGeneration
        getter value : AWS::BedrockAgentCore::TraceGenerationRecord

        def initialize(@value : AWS::BedrockAgentCore::TraceGenerationRecord)
        end

        include Readers
        override_variant_reader(as_trace_generation, AWS::BedrockAgentCore::TraceGenerationRecord)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::TraceGenerationRecord.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TraceGeneration | Unknown

    define_variant_factories(
      {trace_generation, TraceGeneration, AWS::BedrockAgentCore::TraceGenerationRecord},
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
                 when "traceGeneration" then Variants::TraceGeneration.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GenerationSourceRecord",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GenerationSourceRecord",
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
              in Variants::TraceGeneration then "traceGeneration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::GenerationSourceRecord::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::GenerationSourceRecord.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::GenerationSourceRecord.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::GenerationSourceRecord.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::GenerationSourceRecord.to_json(__v, json) } }
        end
      end
    end
  end

  class GetABTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the A/B test to retrieve.
    member ab_test_id : ::String, "abTestId", ignore_serialize: true, required: true, http: {location: :label, wire: "abTestId"}

    define_shape_methods
  end

  class GetABTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the A/B test.
    member ab_test_id : ::String, "abTestId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the A/B test.
    member ab_test_arn : ::String, "abTestArn", required: true

    # **Required.**
    # The name of the A/B test.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the A/B test.
    member status : (AWS::BedrockAgentCore::ABTestStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::ABTestStatus, required: true

    # **Required.**
    # The execution status indicating whether the A/B test is currently
    # running.
    member execution_status : (AWS::BedrockAgentCore::ABTestExecutionStatus | ::String), "executionStatus", converter: AWS::BedrockAgentCore::Converters::ABTestExecutionStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the gateway used for traffic
    # splitting.
    member gateway_arn : ::String, "gatewayArn", required: true

    # **Required.**
    # The list of variants in the A/B test.
    member variants : ::Array(AWS::BedrockAgentCore::Variant), "variants", required: true

    # **Required.**
    # The evaluation configuration for measuring variant performance.
    member evaluation_config : AWS::BedrockAgentCore::ABTestEvaluationConfig::Type, "evaluationConfig", converter: AWS::BedrockAgentCore::ABTestEvaluationConfig, required: true

    # **Required.**
    # The timestamp when the A/B test was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the A/B test was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the A/B test.
    member description : ::String, "description"

    # The gateway filter restricting which target paths are included.
    member gateway_filter : AWS::BedrockAgentCore::GatewayFilter, "gatewayFilter"

    # The IAM role ARN used by the A/B test.
    member role_arn : ::String, "roleArn"

    # The identifier of the current run of the A/B test.
    member current_run_id : ::String, "currentRunId"

    # The error details if the A/B test encountered failures.
    member error_details : ::Array(::String), "errorDetails"

    # The timestamp when the A/B test was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the A/B test was stopped.
    member stopped_at : ::Time, "stoppedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the A/B test will automatically expire.
    member max_duration_expires_at : ::Time, "maxDurationExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The statistical results of the A/B test, including per-evaluator
    # metrics and significance analysis.
    member results : AWS::BedrockAgentCore::ABTestResults, "results"

    define_shape_methods
  end

  class GetAgentCardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The session ID that the AgentCore Runtime agent is using.
    member runtime_session_id : ::String, "runtimeSessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"}

    # **Required.**
    # The ARN of the AgentCore Runtime agent for which you want to get the
    # A2A agent card.
    member agent_runtime_arn : ::String, "agentRuntimeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "agentRuntimeArn"}

    # Optional qualifier to specify an agent alias, such as `prod`code> or
    # `dev`. If you don't provide a value, the DEFAULT alias is used.
    member qualifier : ::String, "qualifier", ignore_serialize: true, http: {location: :query, wire: "qualifier"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @runtime_session_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class GetAgentCardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An agent card document that contains metadata and capabilities for an
    # AgentCore Runtime agent.
    member agent_card : ::AWS::Document, "agentCard", ignore_serialize: true, required: true, http: {location: :payload, payload: :document, payload_required: true, member_name: "agentCard"}

    # The ID of the session associated with the AgentCore Runtime agent.
    member runtime_session_id : ::String, "runtimeSessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"}

    # The status code of the request.
    member status_code : ::Int32, "statusCode", ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  class GetAgentInsightRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application that the Agent Insight belongs to.
    member application_name : ::String, "applicationName", ignore_serialize: true, required: true, http: {location: :query, wire: "applicationName"}

    # **Required.**
    # The unique identifier of the Agent Insight to retrieve.
    member agent_insight_id : ::String, "agentInsightId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentInsightId"}

    define_shape_methods
  end

  class GetAgentInsightResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member type_ : (AWS::BedrockAgentCore::InsightType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::InsightType, required: true

    # **Required.**
    # A generated display label for the Agent Insight. This is a
    # human-readable summary of the detected pattern, not an identifier.
    member name : ::String, "name", required: true

    # **Required.**
    # A generated description of the Agent Insight that explains the
    # detected pattern and its observed behavior across sessions.
    member description : ::String, "description", required: true

    # **Required.**
    # The date and time when the Agent Insight was first created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the Agent Insight.
    member agent_insight_id : ::String, "agentInsightId", required: true

    # **Required.**
    # The application that the Agent Insight belongs to.
    member application_name : ::String, "applicationName", required: true

    # **Required.**
    # Specifies whether customer-encrypted metadata is available for the
    # Agent Insight.
    member customer_metadata_status : (AWS::BedrockAgentCore::AgentInsightCustomerMetadataStatus | ::String), "customerMetadataStatus", converter: AWS::BedrockAgentCore::Converters::AgentInsightCustomerMetadataStatus, required: true

    # **Required.**
    # The date and time when the Agent Insight was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Specifies whether the Agent Insight is active or archived. Valid
    # values:
    #
    # - `ACTIVE` - The insight is currently active.
    # - `ARCHIVED` - The insight has been archived.
    member archive_status : (AWS::BedrockAgentCore::AgentInsightArchiveStatus | ::String), "archiveStatus", converter: AWS::BedrockAgentCore::Converters::AgentInsightArchiveStatus, required: true

    # The number of sessions affected by the insight pattern.
    member affected_session_count : ::Int32, "affectedSessionCount"

    # A list of sample sessions that illustrate the Agent Insight, including
    # per-session findings that point to the relevant spans or traces.
    member sample_sessions : ::Array(AWS::BedrockAgentCore::SampleSession), "sampleSessions"

    # The root causes identified for the Agent Insight, each with an
    # explanation, an affected session count, an optional suggested fix, and
    # sample sessions that illustrate the root cause.
    member root_causes : ::Array(AWS::BedrockAgentCore::InsightRootCause), "rootCauses"

    # The Batch Evaluation that produced this Insight, when applicable.
    member batch_evaluation_id : ::String, "batchEvaluationId"

    # The most recent date and time when the insight pattern was observed.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", agent_insight_id="
      @agent_insight_id.inspect(io)
      io << ", application_name="
      @application_name.inspect(io)
      io << ", customer_metadata_status="
      @customer_metadata_status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", archive_status="
      @archive_status.inspect(io)
      io << ", affected_session_count="
      @affected_session_count.inspect(io)
      io << ", sample_sessions="
      io << "[REDACTED]"
      io << ", root_causes="
      io << "[REDACTED]"
      io << ", batch_evaluation_id="
      @batch_evaluation_id.inspect(io)
      io << ", last_seen_at="
      @last_seen_at.inspect(io)
      io << ">"
    end
  end

  class GetBatchEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the batch evaluation to retrieve.
    member batch_evaluation_id : ::String, "batchEvaluationId", ignore_serialize: true, required: true, http: {location: :label, wire: "batchEvaluationId"}

    define_shape_methods
  end

  class GetBatchEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the batch evaluation.
    member batch_evaluation_id : ::String, "batchEvaluationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the batch evaluation.
    member batch_evaluation_arn : ::String, "batchEvaluationArn", required: true

    # **Required.**
    # The name of the batch evaluation.
    member batch_evaluation_name : ::String, "batchEvaluationName", required: true

    # **Required.**
    # The current status of the batch evaluation.
    member status : (AWS::BedrockAgentCore::BatchEvaluationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BatchEvaluationStatus, required: true

    # **Required.**
    # The timestamp when the batch evaluation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The list of evaluators applied during the batch evaluation.
    member evaluators : ::Array(AWS::BedrockAgentCore::Evaluator), "evaluators"

    # The list of insight analyses applied during the batch evaluation.
    member insights : ::Array(AWS::BedrockAgentCore::Insight), "insights"

    # The data source configuration specifying where agent traces are pulled
    # from.
    member data_source_config : AWS::BedrockAgentCore::DataSourceConfig::Type, "dataSourceConfig", converter: AWS::BedrockAgentCore::DataSourceConfig

    # The output configuration specifying where evaluation results are
    # written.
    member output_config : AWS::BedrockAgentCore::OutputConfig::Type, "outputConfig", converter: AWS::BedrockAgentCore::OutputConfig

    # The aggregated evaluation results, including session completion counts
    # and evaluator score summaries.
    member evaluation_results : AWS::BedrockAgentCore::EvaluationJobResults, "evaluationResults"

    # The insights generated when the batch evaluation includes the
    # `Builtin.FailureAnalysis` evaluator. Each insight groups related
    # failures found across the evaluated sessions. An empty list means that
    # no failures were found. If the analysis fails, this field is omitted
    # and `errorDetails` describes the error.
    member insight_results : ::Array(AWS::BedrockAgentCore::InsightResult), "insightResults"

    # The failure analysis results from insights, containing categorized
    # failure clusters with root causes and recommendations.
    member failure_analysis_result : AWS::BedrockAgentCore::FailureAnalysisResultContent, "failureAnalysisResult"

    # The user intent clustering results from insights, containing grouped
    # user intents across evaluated sessions.
    member user_intent_result : AWS::BedrockAgentCore::UserIntentClusteringResultContent, "userIntentResult"

    # The execution summary clustering results from insights, containing
    # grouped execution patterns across evaluated sessions.
    member execution_summary_result : AWS::BedrockAgentCore::ExecutionSummaryClusteringResultContent, "executionSummaryResult"

    # The error details if the batch evaluation encountered failures.
    member error_details : ::Array(::String), "errorDetails"

    # The description of the batch evaluation.
    member description : ::String, "description"

    # The timestamp when the batch evaluation was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the KMS key used to encrypt evaluation data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The details of the dataset and agent that the batch evaluation ran,
    # including the dataset version and agent runtime version that the
    # service resolved when the batch evaluation started. This field is
    # present only if the batch evaluation was started with a
    # `datasetExecutionConfig`.
    member dataset_execution_details : AWS::BedrockAgentCore::DatasetExecutionDetails, "datasetExecutionDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " batch_evaluation_id="
      @batch_evaluation_id.inspect(io)
      io << ", batch_evaluation_arn="
      @batch_evaluation_arn.inspect(io)
      io << ", batch_evaluation_name="
      @batch_evaluation_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", evaluators="
      @evaluators.inspect(io)
      io << ", insights="
      @insights.inspect(io)
      io << ", data_source_config="
      @data_source_config.inspect(io)
      io << ", output_config="
      @output_config.inspect(io)
      io << ", evaluation_results="
      @evaluation_results.inspect(io)
      io << ", insight_results="
      io << "[REDACTED]"
      io << ", failure_analysis_result="
      @failure_analysis_result.inspect(io)
      io << ", user_intent_result="
      @user_intent_result.inspect(io)
      io << ", execution_summary_result="
      @execution_summary_result.inspect(io)
      io << ", error_details="
      @error_details.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", dataset_execution_details="
      @dataset_execution_details.inspect(io)
      io << ">"
    end
  end

  class GetBrowserSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the browser associated with the session.
    member browser_identifier : ::String, "browserIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "browserIdentifier"}

    # **Required.**
    # The unique identifier of the browser session to retrieve.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    define_shape_methods
  end

  class GetBrowserSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the browser.
    member browser_identifier : ::String, "browserIdentifier", required: true

    # **Required.**
    # The identifier of the browser session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The time at which the browser session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the browser session.
    member name : ::String, "name"

    member view_port : AWS::BedrockAgentCore::ViewPort, "viewPort"

    # The list of browser extensions that are configured in the browser
    # session.
    member extensions : ::Array(AWS::BedrockAgentCore::BrowserExtension), "extensions"

    # A list of files containing enterprise policies for the browser
    # session.
    member enterprise_policies : ::Array(AWS::BedrockAgentCore::BrowserEnterprisePolicy), "enterprisePolicies"

    # The browser profile configuration associated with this session.
    # Contains the profile identifier that links to persistent browser data
    # such as cookies and local storage.
    member profile_configuration : AWS::BedrockAgentCore::BrowserProfileConfiguration, "profileConfiguration"

    # The timeout period for the browser session in seconds.
    member session_timeout_seconds : ::Int32, "sessionTimeoutSeconds"

    # The current status of the browser session. Possible values include
    # ACTIVE, STOPPING, and STOPPED.
    member status : (AWS::BedrockAgentCore::BrowserSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserSessionStatus

    # The streams associated with this browser session. These include the
    # automation stream and live view stream.
    member streams : AWS::BedrockAgentCore::BrowserSessionStream, "streams"

    # The active proxy configuration for this browser session. This field is
    # only present if proxy configuration was provided when the session was
    # started using `StartBrowserSession`. The configuration includes proxy
    # servers, domain bypass rules and the proxy authentication credentials.
    member proxy_configuration : AWS::BedrockAgentCore::ProxyConfiguration, "proxyConfiguration"

    # The list of certificates installed in the browser session.
    member certificates : ::Array(AWS::BedrockAgentCore::Certificate), "certificates"

    # The file system configurations for the browser session. Each entry
    # describes an access point and its mount path.
    member filesystem_configurations : ::Array(AWS::BedrockAgentCore::ToolsFileSystemConfiguration::Type), "filesystemConfigurations", converter: AWS::BedrockAgentCore::ToolsFileSystemConfiguration::JSONArrayConverter

    # The artifact containing the session replay information.
    member session_replay_artifact : ::String, "sessionReplayArtifact"

    # The time at which the browser session was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetCodeInterpreterSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the code interpreter associated with the
    # session.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "codeInterpreterIdentifier"}

    # **Required.**
    # The unique identifier of the code interpreter session to retrieve.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    define_shape_methods
  end

  class GetCodeInterpreterSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the code interpreter.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", required: true

    # **Required.**
    # The identifier of the code interpreter session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The time at which the code interpreter session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the code interpreter session.
    member name : ::String, "name"

    # The timeout period for the code interpreter session in seconds.
    member session_timeout_seconds : ::Int32, "sessionTimeoutSeconds"

    # The current status of the code interpreter session. Possible values
    # include ACTIVE, STOPPING, and STOPPED.
    member status : (AWS::BedrockAgentCore::CodeInterpreterSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::CodeInterpreterSessionStatus

    # The list of certificates installed in the code interpreter session.
    member certificates : ::Array(AWS::BedrockAgentCore::Certificate), "certificates"

    # The file system configurations for the code interpreter session. Each
    # entry describes an access point and its mount path.
    member filesystem_configurations : ::Array(AWS::BedrockAgentCore::ToolsFileSystemConfiguration::Type), "filesystemConfigurations", converter: AWS::BedrockAgentCore::ToolsFileSystemConfiguration::JSONArrayConverter

    define_shape_methods
  end

  class GetDatasetGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The unique identifier of the dataset generation.
    member generation_id : ::String, "generationId", ignore_serialize: true, required: true, http: {location: :label, wire: "generationId"}

    define_shape_methods
  end

  class GetDatasetGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dataset generation.
    member generation_id : ::String, "generationId", required: true

    # **Required.**
    # The name of the dataset generation.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The type of scenario the generation produces. This is the value from
    # the request, or `DYNAMIC` if the request didn't specify one.
    member scenario_type : (AWS::BedrockAgentCore::ScenarioType | ::String), "scenarioType", converter: AWS::BedrockAgentCore::Converters::ScenarioType, required: true

    # **Required.**
    # The status of the dataset generation.
    member status : (AWS::BedrockAgentCore::DatasetGenerationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::DatasetGenerationStatus, required: true

    # **Required.**
    # The time at which the dataset generation started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the dataset generation.
    member description : ::String, "description"

    # The reason the dataset generation failed. Present only when the status
    # is `FAILED`.
    member failure_reason : ::String, "failureReason"

    # The time at which the dataset generation last changed status.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the dataset generation finished. Present only when
    # the generation has finished.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    # The source the generation was started with, including the resolved
    # time window. If you selected sessions and traces by ID, the response
    # gives the number of IDs instead of the IDs.
    member source : AWS::BedrockAgentCore::GenerationSourceRecord::Type, "source", converter: AWS::BedrockAgentCore::GenerationSourceRecord

    # Counts of the sessions, scenarios and examples the generation has
    # processed.
    member generation_results : AWS::BedrockAgentCore::GenerationResults, "generationResults"

    # A summary of what redaction found. Present only when the generation
    # was started with redaction.
    member redaction_summary : AWS::BedrockAgentCore::RedactionSummary, "redactionSummary"

    # The errors the generation hit, grouped by error code. The list holds
    # the 10 most frequent error codes, most frequent first.
    member error_details : ::Array(AWS::BedrockAgentCore::GenerationErrorDetail), "errorDetails"

    define_shape_methods
  end

  class GetEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource containing the event.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The identifier of the session containing the event.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The identifier of the actor associated with the event.
    member actor_id : ::String, "actorId", ignore_serialize: true, required: true, http: {location: :label, wire: "actorId"}

    # **Required.**
    # The identifier of the event to retrieve.
    member event_id : ::String, "eventId", ignore_serialize: true, required: true, http: {location: :label, wire: "eventId"}

    define_shape_methods
  end

  class GetEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested event information.
    member event : AWS::BedrockAgentCore::Event, "event", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetMemoryRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource containing the memory
    # record.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The identifier of the memory record to retrieve.
    member memory_record_id : ::String, "memoryRecordId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryRecordId"}

    # The namespace of the memory record to retrieve. This value is used for
    # IAM condition key authorization.
    member namespace : ::String, "namespace", ignore_serialize: true, http: {location: :query, wire: "namespace"}

    define_shape_methods
  end

  class GetMemoryRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested memory record.
    member memory_record : AWS::BedrockAgentCore::MemoryRecord, "memoryRecord", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_record="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for getting payment instrument balance.
  class GetPaymentInstrumentBalanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment instrument.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment instrument.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment connector associated with this instrument.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The ID of the payment instrument to query balance for.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    # **Required.**
    # The specific blockchain chain to query balance on. Required because
    # balances are chain-specific.
    member chain : (AWS::BedrockAgentCore::BlockchainChainId | ::String), "chain", converter: AWS::BedrockAgentCore::Converters::BlockchainChainId, required: true

    # **Required.**
    # The token to query balance for. Only tokens supported for X402
    # payments are returned.
    member token : (AWS::BedrockAgentCore::InstrumentBalanceToken | ::String), "token", converter: AWS::BedrockAgentCore::Converters::InstrumentBalanceToken, required: true

    define_shape_methods
  end

  # Response structure for getting payment instrument balance.
  class GetPaymentInstrumentBalanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the payment instrument.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    # **Required.**
    # The balance of the supported token on the requested chain.
    member token_balance : AWS::BedrockAgentCore::TokenBalance, "tokenBalance", required: true

    define_shape_methods
  end

  # Request structure for getting a payment instrument.
  class GetPaymentInstrumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment instrument.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment instrument.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # The ID of the payment connector.
    member payment_connector_id : ::String, "paymentConnectorId"

    # **Required.**
    # The ID of the payment instrument to retrieve.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    define_shape_methods
  end

  # Response structure for getting a payment instrument.
  class GetPaymentInstrumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payment instrument details.
    member payment_instrument : AWS::BedrockAgentCore::PaymentInstrument, "paymentInstrument", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_instrument="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for getting a payment intent.
  class GetPaymentIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment intent.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment intent to get.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    define_shape_methods
  end

  # Response structure for getting a payment intent.
  class GetPaymentIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested payment intent.
    member payment_intent : AWS::BedrockAgentCore::PaymentIntent, "paymentIntent", required: true

    define_shape_methods
  end

  # Request structure for getting a payment session.
  class GetPaymentSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment session.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this session.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment session to retrieve.
    member payment_session_id : ::String, "paymentSessionId", required: true

    define_shape_methods
  end

  # Response structure for getting a payment session.
  class GetPaymentSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payment session details.
    member payment_session : AWS::BedrockAgentCore::PaymentSession, "paymentSession", required: true

    define_shape_methods
  end

  class GetRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the recommendation to retrieve.
    member recommendation_id : ::String, "recommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationId"}

    define_shape_methods
  end

  class GetRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The name of the recommendation.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of recommendation.
    member type_ : (AWS::BedrockAgentCore::RecommendationType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::RecommendationType, required: true

    # **Required.**
    # The configuration for the recommendation.
    member recommendation_config : AWS::BedrockAgentCore::RecommendationConfig::Type, "recommendationConfig", converter: AWS::BedrockAgentCore::RecommendationConfig, required: true

    # **Required.**
    # The current status of the recommendation.
    member status : (AWS::BedrockAgentCore::RecommendationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::RecommendationStatus, required: true

    # **Required.**
    # The timestamp when the recommendation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the recommendation was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the recommendation.
    member description : ::String, "description"

    # The result of the recommendation, containing the optimized system
    # prompt or tool descriptions. Only present when the recommendation
    # status is `COMPLETED`.
    member recommendation_result : AWS::BedrockAgentCore::RecommendationResult::Type, "recommendationResult", converter: AWS::BedrockAgentCore::RecommendationResult

    # The ARN of the KMS key used to encrypt recommendation data.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_id="
      @recommendation_id.inspect(io)
      io << ", recommendation_arn="
      @recommendation_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", recommendation_config="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", recommendation_result="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  class GetResourceApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identity token of the workload from which you want to retrieve the
    # API key.
    member workload_identity_token : ::String, "workloadIdentityToken", required: true

    # **Required.**
    # The credential provider name for the resource from which you are
    # retrieving the API key.
    member resource_credential_provider_name : ::String, "resourceCredentialProviderName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_identity_token="
      io << "[REDACTED]"
      io << ", resource_credential_provider_name="
      @resource_credential_provider_name.inspect(io)
      io << ">"
    end
  end

  class GetResourceApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The API key associated with the resource requested.
    member api_key : ::String, "apiKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourceOauth2TokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identity token of the workload from which you want to retrieve the
    # OAuth2 token.
    member workload_identity_token : ::String, "workloadIdentityToken", required: true

    # **Required.**
    # The name of the resource's credential provider.
    member resource_credential_provider_name : ::String, "resourceCredentialProviderName", required: true

    # **Required.**
    # The OAuth scopes being requested.
    member scopes : ::Array(::String), "scopes", required: true

    # **Required.**
    # The type of flow to be performed.
    member oauth2_flow : (AWS::BedrockAgentCore::Oauth2FlowType | ::String), "oauth2Flow", converter: AWS::BedrockAgentCore::Converters::Oauth2FlowType, required: true

    # Unique identifier for the user's authentication session for retrieving
    # OAuth2 tokens. This ID tracks the authorization flow state across
    # multiple requests and responses during the OAuth2 authentication
    # process.
    member session_uri : ::String, "sessionUri"

    # The callback URL to redirect to after the OAuth 2.0 token retrieval is
    # complete. This URL must be one of the provided URLs configured for the
    # workload identity.
    member resource_oauth2_return_url : ::String, "resourceOauth2ReturnUrl"

    # Indicates whether to always initiate a new three-legged OAuth (3LO)
    # flow, regardless of any existing session.
    member force_authentication : ::Bool, "forceAuthentication"

    # A map of custom parameters to include in the authorization request to
    # the resource credential provider. These parameters are in addition to
    # the standard OAuth 2.0 flow parameters, and will not override them.
    member custom_parameters : ::Hash(::String, ::String), "customParameters"

    # An opaque string that will be sent back to the callback URL provided
    # in resourceOauth2ReturnUrl. This state should be used to protect the
    # callback URL of your application against CSRF attacks by ensuring the
    # response corresponds to the original request.
    member custom_state : ::String, "customState"

    # The resources to include in the token request. These are used to
    # specify the target resources for which the OAuth2 token is being
    # requested.
    member resources : ::Array(::String), "resources"

    # The audiences to include in the token request. These are used to
    # specify the intended recipients of the OAuth2 token.
    member audiences : ::Array(::String), "audiences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_identity_token="
      io << "[REDACTED]"
      io << ", resource_credential_provider_name="
      @resource_credential_provider_name.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", oauth2_flow="
      @oauth2_flow.inspect(io)
      io << ", session_uri="
      @session_uri.inspect(io)
      io << ", resource_oauth2_return_url="
      @resource_oauth2_return_url.inspect(io)
      io << ", force_authentication="
      @force_authentication.inspect(io)
      io << ", custom_parameters="
      io << "[REDACTED]"
      io << ", custom_state="
      io << "[REDACTED]"
      io << ", resources="
      @resources.inspect(io)
      io << ", audiences="
      @audiences.inspect(io)
      io << ">"
    end
  end

  class GetResourceOauth2TokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL to initiate the authorization process, provided when the
    # access token requires user authorization.
    member authorization_url : ::String, "authorizationUrl"

    # The OAuth 2.0 access token to use.
    member access_token : ::String, "accessToken"

    # Unique identifier for the user's authorization session for retrieving
    # OAuth2 tokens. This matches the sessionId from the request and can be
    # used to track the session state.
    member session_uri : ::String, "sessionUri"

    # Status indicating whether the user's authorization session is in
    # progress or has failed. This helps determine the next steps in the
    # OAuth2 authentication flow.
    member session_status : (AWS::BedrockAgentCore::SessionStatus | ::String), "sessionStatus", converter: AWS::BedrockAgentCore::Converters::SessionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization_url="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", session_uri="
      @session_uri.inspect(io)
      io << ", session_status="
      @session_status.inspect(io)
      io << ">"
    end
  end

  class GetResourcePaymentTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Workload access token for authorization.
    member workload_identity_token : ::String, "workloadIdentityToken", required: true

    # **Required.**
    # Name of the payment credential provider to use.
    member resource_credential_provider_name : ::String, "resourceCredentialProviderName", required: true

    # **Required.**
    # Vendor-specific token request input. Contains all request parameters
    # in a type-safe, vendor-specific structure.
    member payment_token_request : AWS::BedrockAgentCore::PaymentTokenRequestInput::Type, "paymentTokenRequest", converter: AWS::BedrockAgentCore::PaymentTokenRequestInput, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_identity_token="
      io << "[REDACTED]"
      io << ", resource_credential_provider_name="
      @resource_credential_provider_name.inspect(io)
      io << ", payment_token_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourcePaymentTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Vendor-specific token response output. Contains all response data in a
    # type-safe, vendor-specific structure.
    member payment_token_response : AWS::BedrockAgentCore::PaymentTokenResponseOutput::Type, "paymentTokenResponse", converter: AWS::BedrockAgentCore::PaymentTokenResponseOutput, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_token_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetWorkloadAccessTokenForJWTRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the registered workload.
    member workload_name : ::String, "workloadName", required: true

    # **Required.**
    # The OAuth 2.0 token issued by the user's identity provider.
    member user_token : ::String, "userToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_name="
      @workload_name.inspect(io)
      io << ", user_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetWorkloadAccessTokenForJWTResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An opaque token representing the identity of both the workload and the
    # user.
    member workload_access_token : ::String, "workloadAccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetWorkloadAccessTokenForUserIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workload from which you want to retrieve the access
    # token.
    member workload_name : ::String, "workloadName", required: true

    # **Required.**
    # The ID of the user for whom you are retrieving the access token.
    member user_id : ::String, "userId", required: true

    define_shape_methods
  end

  class GetWorkloadAccessTokenForUserIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access token for the specified workload.
    member workload_access_token : ::String, "workloadAccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetWorkloadAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the registered workload.
    member workload_name : ::String, "workloadName", required: true

    define_shape_methods
  end

  class GetWorkloadAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An opaque token representing the identity of both the workload and the
    # user.
    member workload_access_token : ::String, "workloadAccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workload_access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Reference fields to copy from the sessions into the generated examples.
  class GroundTruthConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reference fields to copy. Values are copied from the session as
    # observed, not generated.
    member fields : ::Array((AWS::BedrockAgentCore::GroundTruthField | ::String)), "fields", converter: ::JSON::ArrayConverter(AWS::BedrockAgentCore::Converters::GroundTruthField), required: true

    # Evaluator conditions that a selected session must also meet to have
    # reference fields copied. If you don't specify these, the generation
    # uses the evaluator filters from `selection`. If the selection names
    # sessions and traces by ID, every selected session gets reference
    # fields. Specify an empty list to give every selected session reference
    # fields. You can't specify quality filters with a `cloudWatchLogs`
    # source.
    member quality_filters : ::Array(AWS::BedrockAgentCore::EvaluatorFilter), "qualityFilters"

    define_shape_methods
  end

  # A reference field in a dataset example.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::GroundTruthField, GroundTruthField,
    {ExpectedResponse, "expected_response", "The agent's final response."},
    {ExpectedTrajectory, "expected_trajectory", "The sequence of tool calls the agent made."},
  )

  # Where to pull ground truth from.
  module GroundTruthSource
    module Readers
      define_variant_readers(
        {as_inline, Variants::Inline, AWS::BedrockAgentCore::InlineGroundTruth},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Inline ground truth data provided directly in the request.
      class Inline
        getter value : AWS::BedrockAgentCore::InlineGroundTruth

        def initialize(@value : AWS::BedrockAgentCore::InlineGroundTruth)
        end

        include Readers
        override_variant_reader(as_inline, AWS::BedrockAgentCore::InlineGroundTruth)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::InlineGroundTruth.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Inline | Unknown

    define_variant_factories(
      {inline, Inline, AWS::BedrockAgentCore::InlineGroundTruth},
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
                 when "inline" then Variants::Inline.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GroundTruthSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GroundTruthSource",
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
              in Variants::Inline then "inline"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::GroundTruthSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::GroundTruthSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::GroundTruthSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::GroundTruthSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::GroundTruthSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Ground truth data for a single conversation turn.
  class GroundTruthTurn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The input for this conversation turn.
    member input : AWS::BedrockAgentCore::GroundTruthTurnInput::Type, "input", converter: AWS::BedrockAgentCore::GroundTruthTurnInput

    # The expected response for this conversation turn.
    member expected_response : AWS::BedrockAgentCore::EvaluationContent::Type, "expectedResponse", converter: AWS::BedrockAgentCore::EvaluationContent

    define_shape_methods
  end

  # The input for a ground truth conversation turn.
  module GroundTruthTurnInput
    module Readers
      define_variant_readers(
        {as_prompt, Variants::Prompt, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text prompt for this conversation turn.
      class Prompt
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_prompt, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Prompt | Unknown

    define_variant_factories(
      {prompt, Prompt, ::String},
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
                 when "prompt" then Variants::Prompt.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GroundTruthTurnInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GroundTruthTurnInput",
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
              in Variants::Prompt then "prompt"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::GroundTruthTurnInput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::GroundTruthTurnInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::GroundTruthTurnInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::GroundTruthTurnInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::GroundTruthTurnInput.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for AgentCore Browser.
  class HarnessAgentCoreBrowserConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If not populated, the built-in Browser ARN is used.
    member browser_arn : ::String, "browserArn"

    define_shape_methods
  end

  # Configuration for AgentCore Code Interpreter.
  class HarnessAgentCoreCodeInterpreterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If not populated, the built-in Code Interpreter ARN is used.
    member code_interpreter_arn : ::String, "codeInterpreterArn"

    define_shape_methods
  end

  # Configuration for AgentCore Gateway.
  class HarnessAgentCoreGatewayConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the desired AgentCore Gateway.
    member gateway_arn : ::String, "gatewayArn", required: true

    # How harness authenticates to this Gateway. Defaults to AWS_IAM (SigV4)
    # if omitted.
    member outbound_auth : AWS::BedrockAgentCore::HarnessGatewayOutboundAuth::Type, "outboundAuth", converter: AWS::BedrockAgentCore::HarnessGatewayOutboundAuth

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " gateway_arn="
      @gateway_arn.inspect(io)
      io << ", outbound_auth="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessBedrockApiFormat, HarnessBedrockApiFormat,
    {ConverseStream, "converse_stream", "Use the Bedrock Converse Stream API format."},
    {Responses, "responses", "Use the Responses API format."},
    {ChatCompletions, "chat_completions", "Use the Chat Completions API format."},
  )

  # Configuration for an Amazon Bedrock model provider.
  class HarnessBedrockModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Bedrock model ID.
    member model_id : ::String, "modelId", required: true

    # The maximum number of tokens to allow in the generated response per
    # iteration.
    member max_tokens : ::Int32, "maxTokens"

    # The temperature to set when calling the model.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The topP set when calling the model.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # The API format to use when calling the Bedrock provider.
    member api_format : (AWS::BedrockAgentCore::HarnessBedrockApiFormat | ::String), "apiFormat", converter: AWS::BedrockAgentCore::Converters::HarnessBedrockApiFormat

    # Provider-specific parameters passed through to the model provider
    # unchanged.
    member additional_params : ::AWS::Document, "additionalParams"

    define_shape_methods
  end

  # A content block within a message.
  module HarnessContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_tool_use, Variants::ToolUse, AWS::BedrockAgentCore::HarnessToolUseBlock},
        {as_tool_result, Variants::ToolResult, AWS::BedrockAgentCore::HarnessToolResultBlock},
        {as_reasoning_content, Variants::ReasoningContent, AWS::BedrockAgentCore::HarnessReasoningContentBlock::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Text content.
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

      # A tool use request from the model.
      class ToolUse
        getter value : AWS::BedrockAgentCore::HarnessToolUseBlock

        def initialize(@value : AWS::BedrockAgentCore::HarnessToolUseBlock)
        end

        include Readers
        override_variant_reader(as_tool_use, AWS::BedrockAgentCore::HarnessToolUseBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessToolUseBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tool execution result.
      class ToolResult
        getter value : AWS::BedrockAgentCore::HarnessToolResultBlock

        def initialize(@value : AWS::BedrockAgentCore::HarnessToolResultBlock)
        end

        include Readers
        override_variant_reader(as_tool_result, AWS::BedrockAgentCore::HarnessToolResultBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessToolResultBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Model reasoning content.
      class ReasoningContent
        getter value : AWS::BedrockAgentCore::HarnessReasoningContentBlock::Type

        def initialize(@value : AWS::BedrockAgentCore::HarnessReasoningContentBlock::Type)
        end

        include Readers
        override_variant_reader(as_reasoning_content, AWS::BedrockAgentCore::HarnessReasoningContentBlock::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessReasoningContentBlock.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentCore::HarnessReasoningContentBlock.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ToolUse | Variants::ToolResult | Variants::ReasoningContent | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {tool_use, ToolUse, AWS::BedrockAgentCore::HarnessToolUseBlock},
      {tool_result, ToolResult, AWS::BedrockAgentCore::HarnessToolResultBlock},
      {reasoning_content, ReasoningContent, AWS::BedrockAgentCore::HarnessReasoningContentBlock::Type},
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
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessContentBlock",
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
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # A delta update to a content block.
  module HarnessContentBlockDelta
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_tool_use, Variants::ToolUse, AWS::BedrockAgentCore::HarnessToolUseBlockDelta},
        {as_tool_result, Variants::ToolResult, ::Array(AWS::BedrockAgentCore::HarnessToolResultBlockDelta::Type)},
        {as_reasoning_content, Variants::ReasoningContent, AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta::Type},
        {as_tool_result_metadata, Variants::ToolResultMetadata, AWS::BedrockAgentCore::HarnessToolResultMetadataBlockDelta},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A text delta.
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

      # A tool use input delta.
      class ToolUse
        getter value : AWS::BedrockAgentCore::HarnessToolUseBlockDelta

        def initialize(@value : AWS::BedrockAgentCore::HarnessToolUseBlockDelta)
        end

        include Readers
        override_variant_reader(as_tool_use, AWS::BedrockAgentCore::HarnessToolUseBlockDelta)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessToolUseBlockDelta.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tool result delta.
      class ToolResult
        getter value : ::Array(AWS::BedrockAgentCore::HarnessToolResultBlockDelta::Type)

        def initialize(@value : ::Array(AWS::BedrockAgentCore::HarnessToolResultBlockDelta::Type))
        end

        include Readers
        override_variant_reader(as_tool_result, ::Array(AWS::BedrockAgentCore::HarnessToolResultBlockDelta::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentCore::HarnessToolResultBlockDelta::Type
          pull.read_array { arr << AWS::BedrockAgentCore::HarnessToolResultBlockDelta.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentCore::HarnessToolResultBlockDelta::JSONArrayConverter.to_json(value, json)
        end
      end

      # A reasoning content delta.
      class ReasoningContent
        getter value : AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta::Type

        def initialize(@value : AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta::Type)
        end

        include Readers
        override_variant_reader(as_reasoning_content, AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta.to_json(value, json)
        end
      end

      # A tool result metadata delta.
      class ToolResultMetadata
        getter value : AWS::BedrockAgentCore::HarnessToolResultMetadataBlockDelta

        def initialize(@value : AWS::BedrockAgentCore::HarnessToolResultMetadataBlockDelta)
        end

        include Readers
        override_variant_reader(as_tool_result_metadata, AWS::BedrockAgentCore::HarnessToolResultMetadataBlockDelta)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessToolResultMetadataBlockDelta.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ToolUse | Variants::ToolResult | Variants::ReasoningContent | Variants::ToolResultMetadata | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {tool_use, ToolUse, AWS::BedrockAgentCore::HarnessToolUseBlockDelta},
      {tool_result, ToolResult, ::Array(AWS::BedrockAgentCore::HarnessToolResultBlockDelta::Type)},
      {reasoning_content, ReasoningContent, AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta::Type},
      {tool_result_metadata, ToolResultMetadata, AWS::BedrockAgentCore::HarnessToolResultMetadataBlockDelta},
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
                 when "text"               then Variants::Text.new(pull)
                 when "toolUse"            then Variants::ToolUse.new(pull)
                 when "toolResult"         then Variants::ToolResult.new(pull)
                 when "reasoningContent"   then Variants::ReasoningContent.new(pull)
                 when "toolResultMetadata" then Variants::ToolResultMetadata.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessContentBlockDelta",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessContentBlockDelta",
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
              in Variants::Text               then "text"
              in Variants::ToolUse            then "toolUse"
              in Variants::ToolResult         then "toolResult"
              in Variants::ReasoningContent   then "reasoningContent"
              in Variants::ToolResultMetadata then "toolResultMetadata"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessContentBlockDelta::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessContentBlockDelta.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessContentBlockDelta.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessContentBlockDelta.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessContentBlockDelta.to_json(__v, json) } }
        end
      end
    end
  end

  # Event containing a delta update to a content block.
  class HarnessContentBlockDeltaEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index of the content block being updated.
    member content_block_index : ::Int32, "contentBlockIndex", required: true

    # **Required.**
    # The delta payload.
    member delta : AWS::BedrockAgentCore::HarnessContentBlockDelta::Type, "delta", converter: AWS::BedrockAgentCore::HarnessContentBlockDelta, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_block_index="
      @content_block_index.inspect(io)
      io << ", delta="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The start payload for a content block.
  module HarnessContentBlockStart
    module Readers
      define_variant_readers(
        {as_tool_use, Variants::ToolUse, AWS::BedrockAgentCore::HarnessToolUseBlockStart},
        {as_tool_result, Variants::ToolResult, AWS::BedrockAgentCore::HarnessToolResultBlockStart},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Start of a tool use content block.
      class ToolUse
        getter value : AWS::BedrockAgentCore::HarnessToolUseBlockStart

        def initialize(@value : AWS::BedrockAgentCore::HarnessToolUseBlockStart)
        end

        include Readers
        override_variant_reader(as_tool_use, AWS::BedrockAgentCore::HarnessToolUseBlockStart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessToolUseBlockStart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Start of a tool result content block.
      class ToolResult
        getter value : AWS::BedrockAgentCore::HarnessToolResultBlockStart

        def initialize(@value : AWS::BedrockAgentCore::HarnessToolResultBlockStart)
        end

        include Readers
        override_variant_reader(as_tool_result, AWS::BedrockAgentCore::HarnessToolResultBlockStart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessToolResultBlockStart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ToolUse | Variants::ToolResult | Unknown

    define_variant_factories(
      {tool_use, ToolUse, AWS::BedrockAgentCore::HarnessToolUseBlockStart},
      {tool_result, ToolResult, AWS::BedrockAgentCore::HarnessToolResultBlockStart},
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
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessContentBlockStart",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessContentBlockStart",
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
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessContentBlockStart::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessContentBlockStart.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessContentBlockStart.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessContentBlockStart.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessContentBlockStart.to_json(__v, json) } }
        end
      end
    end
  end

  # Event indicating the start of a content block.
  class HarnessContentBlockStartEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index of the content block within the message.
    member content_block_index : ::Int32, "contentBlockIndex", required: true

    # **Required.**
    # The content block start payload.
    member start : AWS::BedrockAgentCore::HarnessContentBlockStart::Type, "start", converter: AWS::BedrockAgentCore::HarnessContentBlockStart, required: true

    define_shape_methods
  end

  # Event indicating the end of a content block.
  class HarnessContentBlockStopEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index of the content block that ended.
    member content_block_index : ::Int32, "contentBlockIndex", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessConversationRole, HarnessConversationRole,
    {User, "user", ""},
    {Assistant, "assistant", ""},
  )

  # Authentication method for calling a Gateway.
  module HarnessGatewayOutboundAuth
    module Readers
      define_variant_readers(
        {as_oauth, Variants::Oauth, AWS::BedrockAgentCore::OAuthCredentialProvider},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # SigV4-sign requests using the agent's execution role.
      class AwsIam
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # No authentication.
      class None
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # OAuth 2.0 authentication via AgentCore Identity.
      #
      # The `AUTHORIZATION_CODE` grant type is not supported for outbound
      # authentication from a harness to an AgentCore Gateway, even when
      # `defaultReturnUrl` is specified.
      #
      # Scope discovery (`enableScopeDiscovery`) is not supported for outbound
      # authentication from a harness to an AgentCore Gateway.
      class Oauth
        getter value : AWS::BedrockAgentCore::OAuthCredentialProvider

        def initialize(@value : AWS::BedrockAgentCore::OAuthCredentialProvider)
        end

        include Readers
        override_variant_reader(as_oauth, AWS::BedrockAgentCore::OAuthCredentialProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OAuthCredentialProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AwsIam | Variants::None | Variants::Oauth | Unknown

    define_variant_factories(
      {aws_iam, AwsIam, ::Nil},
      {none, None, ::Nil},
      {oauth, Oauth, AWS::BedrockAgentCore::OAuthCredentialProvider},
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
                 when "awsIam" then Variants::AwsIam.new(pull)
                 when "none"   then Variants::None.new(pull)
                 when "oauth"  then Variants::Oauth.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessGatewayOutboundAuth",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessGatewayOutboundAuth",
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
              in Variants::AwsIam then "awsIam"
              in Variants::None   then "none"
              in Variants::Oauth  then "oauth"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessGatewayOutboundAuth::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessGatewayOutboundAuth.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessGatewayOutboundAuth.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessGatewayOutboundAuth.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessGatewayOutboundAuth.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for a Google Gemini model provider. Requires an API key
  # stored in AgentCore Identity.
  class HarnessGeminiModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Gemini model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The ARN of your Gemini API key on AgentCore Identity.
    member api_key_arn : ::String, "apiKeyArn", required: true

    # The maximum number of tokens to allow in the generated response per
    # iteration.
    member max_tokens : ::Int32, "maxTokens"

    # The temperature to set when calling the model.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The topP set when calling the model.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # The topK set when calling the model.
    member top_k : ::Int32, "topK"

    # Provider-specific parameters passed through to the Gemini model
    # provider unchanged.
    member additional_params : ::AWS::Document, "additionalParams"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessHookDecision, HarnessHookDecision,
    {Allow, "allow", ""},
    {Deny, "deny", ""},
  )

  # A lifecycle hook event emitted in the invocation stream for visibility
  # into hook decisions.
  class HarnessHookEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this hook event.
    member hook_event_id : ::String, "hookEventId", required: true

    # **Required.**
    # The name of the hook that ran.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of lifecycle hook event.
    member type_ : (AWS::BedrockAgentCore::HarnessHookEventType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::HarnessHookEventType, required: true

    # The decision applied to the hook event. This field is present only for
    # blocking Lambda targets.
    member decision : (AWS::BedrockAgentCore::HarnessHookDecision | ::String), "decision", converter: AWS::BedrockAgentCore::Converters::HarnessHookDecision

    # The optional reason for the applied decision.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessHookEventType, HarnessHookEventType,
    {BeforeToolCall, "before_tool_call", ""},
    {AfterToolCall, "after_tool_call", ""},
    {BeforeInvocation, "before_invocation", ""},
    {AfterInvocation, "after_invocation", ""},
  )

  # Configuration for an inline function tool. When the agent calls this
  # tool, the tool call is returned to the caller for external execution.
  class HarnessInlineFunctionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Description of what the tool does, provided to the model.
    member description : ::String, "description", required: true

    # **Required.**
    # JSON Schema describing the tool's input parameters.
    member input_schema : ::AWS::Document, "inputSchema", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      io << "[REDACTED]"
      io << ", input_schema="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for a LiteLLM model provider, enabling connection to
  # third-party model providers.
  class HarnessLiteLlmModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The LiteLLM model identifier (e.g., "anthropic/claude-3-sonnet").
    member model_id : ::String, "modelId", required: true

    # The ARN of the API key in AgentCore Identity for authenticating with
    # the model provider.
    member api_key_arn : ::String, "apiKeyArn"

    # The base URL for the model provider's API endpoint.
    member api_base : ::String, "apiBase"

    # The maximum number of tokens to allow in the generated response per
    # iteration.
    member max_tokens : ::Int32, "maxTokens"

    # The temperature to set when calling the model.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The topP set when calling the model.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # Provider-specific parameters passed through to the model provider
    # unchanged.
    member additional_params : ::AWS::Document, "additionalParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_id="
      @model_id.inspect(io)
      io << ", api_key_arn="
      @api_key_arn.inspect(io)
      io << ", api_base="
      io << "[REDACTED]"
      io << ", max_tokens="
      @max_tokens.inspect(io)
      io << ", temperature="
      @temperature.inspect(io)
      io << ", top_p="
      @top_p.inspect(io)
      io << ", additional_params="
      @additional_params.inspect(io)
      io << ">"
    end
  end

  # A message in the conversation.
  class HarnessMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role of the message sender.
    member role : (AWS::BedrockAgentCore::HarnessConversationRole | ::String), "role", converter: AWS::BedrockAgentCore::Converters::HarnessConversationRole, required: true

    # **Required.**
    # The content blocks of the message.
    member content : ::Array(AWS::BedrockAgentCore::HarnessContentBlock::Type), "content", converter: AWS::BedrockAgentCore::HarnessContentBlock::JSONArrayConverter, required: true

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

  # Event indicating the start of a message.
  class HarnessMessageStartEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The role of the message sender.
    member role : (AWS::BedrockAgentCore::HarnessConversationRole | ::String), "role", converter: AWS::BedrockAgentCore::Converters::HarnessConversationRole, required: true

    define_shape_methods
  end

  # Event indicating the end of a message.
  class HarnessMessageStopEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason the agent stopped generating.
    member stop_reason : (AWS::BedrockAgentCore::HarnessStopReason | ::String), "stopReason", converter: AWS::BedrockAgentCore::Converters::HarnessStopReason, required: true

    define_shape_methods
  end

  # Token usage and latency metrics for the invocation.
  class HarnessMetadataEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Token usage counts.
    member usage : AWS::BedrockAgentCore::HarnessTokenUsage, "usage", required: true

    # **Required.**
    # Latency metrics.
    member metrics : AWS::BedrockAgentCore::HarnessStreamMetrics, "metrics", required: true

    define_shape_methods
  end

  # Specification of which model to use.
  module HarnessModelConfiguration
    module Readers
      define_variant_readers(
        {as_bedrock_model_config, Variants::BedrockModelConfig, AWS::BedrockAgentCore::HarnessBedrockModelConfig},
        {as_open_ai_model_config, Variants::OpenAiModelConfig, AWS::BedrockAgentCore::HarnessOpenAiModelConfig},
        {as_gemini_model_config, Variants::GeminiModelConfig, AWS::BedrockAgentCore::HarnessGeminiModelConfig},
        {as_lite_llm_model_config, Variants::LiteLlmModelConfig, AWS::BedrockAgentCore::HarnessLiteLlmModelConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for an Amazon Bedrock model.
      class BedrockModelConfig
        getter value : AWS::BedrockAgentCore::HarnessBedrockModelConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessBedrockModelConfig)
        end

        include Readers
        override_variant_reader(as_bedrock_model_config, AWS::BedrockAgentCore::HarnessBedrockModelConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessBedrockModelConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for an OpenAI model.
      class OpenAiModelConfig
        getter value : AWS::BedrockAgentCore::HarnessOpenAiModelConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessOpenAiModelConfig)
        end

        include Readers
        override_variant_reader(as_open_ai_model_config, AWS::BedrockAgentCore::HarnessOpenAiModelConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessOpenAiModelConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for a Google Gemini model.
      class GeminiModelConfig
        getter value : AWS::BedrockAgentCore::HarnessGeminiModelConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessGeminiModelConfig)
        end

        include Readers
        override_variant_reader(as_gemini_model_config, AWS::BedrockAgentCore::HarnessGeminiModelConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessGeminiModelConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The LiteLLM model configuration for connecting to third-party model
      # providers.
      class LiteLlmModelConfig
        getter value : AWS::BedrockAgentCore::HarnessLiteLlmModelConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessLiteLlmModelConfig)
        end

        include Readers
        override_variant_reader(as_lite_llm_model_config, AWS::BedrockAgentCore::HarnessLiteLlmModelConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessLiteLlmModelConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BedrockModelConfig | Variants::OpenAiModelConfig | Variants::GeminiModelConfig | Variants::LiteLlmModelConfig | Unknown

    define_variant_factories(
      {bedrock_model_config, BedrockModelConfig, AWS::BedrockAgentCore::HarnessBedrockModelConfig},
      {open_ai_model_config, OpenAiModelConfig, AWS::BedrockAgentCore::HarnessOpenAiModelConfig},
      {gemini_model_config, GeminiModelConfig, AWS::BedrockAgentCore::HarnessGeminiModelConfig},
      {lite_llm_model_config, LiteLlmModelConfig, AWS::BedrockAgentCore::HarnessLiteLlmModelConfig},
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
                 when "bedrockModelConfig" then Variants::BedrockModelConfig.new(pull)
                 when "openAiModelConfig"  then Variants::OpenAiModelConfig.new(pull)
                 when "geminiModelConfig"  then Variants::GeminiModelConfig.new(pull)
                 when "liteLlmModelConfig" then Variants::LiteLlmModelConfig.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessModelConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessModelConfiguration",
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
              in Variants::BedrockModelConfig then "bedrockModelConfig"
              in Variants::OpenAiModelConfig  then "openAiModelConfig"
              in Variants::GeminiModelConfig  then "geminiModelConfig"
              in Variants::LiteLlmModelConfig then "liteLlmModelConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessModelConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessModelConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessModelConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessModelConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessModelConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessOpenAiApiFormat, HarnessOpenAiApiFormat,
    {ChatCompletions, "chat_completions", "Use the Chat Completions API format."},
    {Responses, "responses", "Use the Responses API format."},
  )

  # Configuration for an OpenAI model provider. Requires an API key stored
  # in AgentCore Identity.
  class HarnessOpenAiModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OpenAI model ID.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The ARN of your OpenAI API key on AgentCore Identity.
    member api_key_arn : ::String, "apiKeyArn", required: true

    # Optional custom endpoint URL for an OpenAI-compatible endpoint.
    member api_base : ::String, "apiBase"

    # The maximum number of tokens to allow in the generated response per
    # iteration.
    member max_tokens : ::Int32, "maxTokens"

    # The temperature to set when calling the model.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The topP set when calling the model.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # The API format to use when calling the OpenAI provider.
    member api_format : (AWS::BedrockAgentCore::HarnessOpenAiApiFormat | ::String), "apiFormat", converter: AWS::BedrockAgentCore::Converters::HarnessOpenAiApiFormat

    # Provider-specific parameters passed through to the model provider
    # unchanged.
    member additional_params : ::AWS::Document, "additionalParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_id="
      @model_id.inspect(io)
      io << ", api_key_arn="
      @api_key_arn.inspect(io)
      io << ", api_base="
      io << "[REDACTED]"
      io << ", max_tokens="
      @max_tokens.inspect(io)
      io << ", temperature="
      @temperature.inspect(io)
      io << ", top_p="
      @top_p.inspect(io)
      io << ", api_format="
      @api_format.inspect(io)
      io << ", additional_params="
      @additional_params.inspect(io)
      io << ">"
    end
  end

  # Reasoning content from the model.
  module HarnessReasoningContentBlock
    module Readers
      define_variant_readers(
        {as_reasoning_text, Variants::ReasoningText, AWS::BedrockAgentCore::HarnessReasoningTextBlock},
        {as_redacted_content, Variants::RedactedContent, ::Bytes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The reasoning text.
      class ReasoningText
        getter value : AWS::BedrockAgentCore::HarnessReasoningTextBlock

        def initialize(@value : AWS::BedrockAgentCore::HarnessReasoningTextBlock)
        end

        include Readers
        override_variant_reader(as_reasoning_text, AWS::BedrockAgentCore::HarnessReasoningTextBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessReasoningTextBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Redacted reasoning content.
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
      {reasoning_text, ReasoningText, AWS::BedrockAgentCore::HarnessReasoningTextBlock},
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
            "HarnessReasoningContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessReasoningContentBlock",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessReasoningContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessReasoningContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessReasoningContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessReasoningContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessReasoningContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # A delta update to a reasoning content block.
  module HarnessReasoningContentBlockDelta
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
      # Reasoning text delta.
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

      # Redacted reasoning content.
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

      # Signature for the reasoning content.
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
            "HarnessReasoningContentBlockDelta",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessReasoningContentBlockDelta",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessReasoningContentBlockDelta::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessReasoningContentBlockDelta.to_json(__v, json) } }
        end
      end
    end
  end

  # A block of reasoning text from the model.
  class HarnessReasoningTextBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The reasoning text.
    member text : ::String, "text", required: true

    # Signature for verifying the reasoning content.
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

  # Configuration for connecting to a remote MCP server.
  class HarnessRemoteMcpConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # URL of the MCP endpoint.
    member url : ::String, "url", required: true

    # Custom headers to include when connecting to the remote MCP server.
    member headers : ::Hash(::String, ::String), "headers"

    # How the harness authenticates to this MCP server. Defaults to no
    # authentication.
    member outbound_auth : AWS::BedrockAgentCore::HarnessRemoteMcpOutboundAuth::Type, "outboundAuth", converter: AWS::BedrockAgentCore::HarnessRemoteMcpOutboundAuth

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", headers="
      io << "[REDACTED]"
      io << ", outbound_auth="
      @outbound_auth.inspect(io)
      io << ">"
    end
  end

  # Authentication method for calling a remote MCP server.
  module HarnessRemoteMcpOutboundAuth
    module Readers
      define_variant_readers(
        {as_aws_iam, Variants::AwsIam, AWS::BedrockAgentCore::IamCredentialProvider},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Sign requests to the remote MCP server with Signature Version 4
      # (SigV4) using the harness execution role. If you don't specify a
      # Region, the harness Region is used.
      class AwsIam
        getter value : AWS::BedrockAgentCore::IamCredentialProvider

        def initialize(@value : AWS::BedrockAgentCore::IamCredentialProvider)
        end

        include Readers
        override_variant_reader(as_aws_iam, AWS::BedrockAgentCore::IamCredentialProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::IamCredentialProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # No authentication.
      class None
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end
    end

    alias Type = Variants::AwsIam | Variants::None | Unknown

    define_variant_factories(
      {aws_iam, AwsIam, AWS::BedrockAgentCore::IamCredentialProvider},
      {none, None, ::Nil},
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
                 when "awsIam" then Variants::AwsIam.new(pull)
                 when "none"   then Variants::None.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessRemoteMcpOutboundAuth",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessRemoteMcpOutboundAuth",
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
              in Variants::AwsIam then "awsIam"
              in Variants::None   then "none"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessRemoteMcpOutboundAuth::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessRemoteMcpOutboundAuth.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessRemoteMcpOutboundAuth.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessRemoteMcpOutboundAuth.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessRemoteMcpOutboundAuth.to_json(__v, json) } }
        end
      end
    end
  end

  # A skill available to the agent.
  module HarnessSkill
    module Readers
      define_variant_readers(
        {as_path, Variants::Path, ::String},
        {as_s3, Variants::S3, AWS::BedrockAgentCore::HarnessSkillS3Source},
        {as_git, Variants::Git, AWS::BedrockAgentCore::HarnessSkillGitSource},
        {as_aws_skills, Variants::AwsSkills, AWS::BedrockAgentCore::HarnessSkillAwsSkillsSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The filesystem path to the skill definition.
      class Path
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_path, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An S3 source containing the skill.
      class S3
        getter value : AWS::BedrockAgentCore::HarnessSkillS3Source

        def initialize(@value : AWS::BedrockAgentCore::HarnessSkillS3Source)
        end

        include Readers
        override_variant_reader(as_s3, AWS::BedrockAgentCore::HarnessSkillS3Source)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessSkillS3Source.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A git repository containing the skill.
      class Git
        getter value : AWS::BedrockAgentCore::HarnessSkillGitSource

        def initialize(@value : AWS::BedrockAgentCore::HarnessSkillGitSource)
        end

        include Readers
        override_variant_reader(as_git, AWS::BedrockAgentCore::HarnessSkillGitSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessSkillGitSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Amazon Web Services Skills baked into the Harness's underlying
      # Runtime.
      class AwsSkills
        getter value : AWS::BedrockAgentCore::HarnessSkillAwsSkillsSource

        def initialize(@value : AWS::BedrockAgentCore::HarnessSkillAwsSkillsSource)
        end

        include Readers
        override_variant_reader(as_aws_skills, AWS::BedrockAgentCore::HarnessSkillAwsSkillsSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessSkillAwsSkillsSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Path | Variants::S3 | Variants::Git | Variants::AwsSkills | Unknown

    define_variant_factories(
      {path, Path, ::String},
      {s3, S3, AWS::BedrockAgentCore::HarnessSkillS3Source},
      {git, Git, AWS::BedrockAgentCore::HarnessSkillGitSource},
      {aws_skills, AwsSkills, AWS::BedrockAgentCore::HarnessSkillAwsSkillsSource},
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
                 when "path"      then Variants::Path.new(pull)
                 when "s3"        then Variants::S3.new(pull)
                 when "git"       then Variants::Git.new(pull)
                 when "awsSkills" then Variants::AwsSkills.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessSkill",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessSkill",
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
              in Variants::Path      then "path"
              in Variants::S3        then "s3"
              in Variants::Git       then "git"
              in Variants::AwsSkills then "awsSkills"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessSkill::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessSkill.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessSkill.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessSkill.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessSkill.to_json(__v, json) } }
        end
      end
    end
  end

  # Passed to show that Amazon Web Services Skills should be included.
  class HarnessSkillAwsSkillsSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optionally filter allowed skills with glob syntax, e.g.,
    # ['core-skills/*'].
    member paths : ::Array(::String), "paths"

    define_shape_methods
  end

  # Authentication configuration for accessing a private git repository.
  class HarnessSkillGitAuth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the credential in AgentCore Identity containing the
    # password or personal access token.
    member credential_arn : ::String, "credentialArn", required: true

    # Username for authentication. Defaults to 'oauth2' if not specified.
    member username : ::String, "username"

    define_shape_methods
  end

  # A git repository source for a skill.
  class HarnessSkillGitSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTPS URL of the git repository.
    member url : ::String, "url", required: true

    # Subdirectory within the repository containing the skill.
    member path : ::String, "path"

    # Authentication configuration for private repositories.
    member auth : AWS::BedrockAgentCore::HarnessSkillGitAuth, "auth"

    define_shape_methods
  end

  # An S3 source for a skill.
  class HarnessSkillS3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI pointing to the skill directory (e.g.,
    # s3://bucket/skills/my-skill/).
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessStopReason, HarnessStopReason,
    {EndTurn, "end_turn", ""},
    {ToolUse, "tool_use", ""},
    {ToolResult, "tool_result", ""},
    {MaxTokens, "max_tokens", ""},
    {StopSequence, "stop_sequence", ""},
    {ContentFiltered, "content_filtered", ""},
    {MalformedModelOutput, "malformed_model_output", ""},
    {MalformedToolUse, "malformed_tool_use", ""},
    {Interrupted, "interrupted", ""},
    {PartialTurn, "partial_turn", ""},
    {ModelContextWindowExceeded, "model_context_window_exceeded", ""},
    {MaxIterationsExceeded, "max_iterations_exceeded", ""},
    {MaxOutputTokensExceeded, "max_output_tokens_exceeded", ""},
    {TimeoutExceeded, "timeout_exceeded", ""},
    {HookStopped, "hook_stopped", ""},
  )

  # Latency metrics for the invocation.
  class HarnessStreamMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The end-to-end latency of the invocation in milliseconds.
    member latency_ms : ::Int64, "latencyMs", required: true

    define_shape_methods
  end

  # A content block in the system prompt.
  module HarnessSystemContentBlock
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
      # The text content of the system prompt block.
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
            "HarnessSystemContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessSystemContentBlock",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessSystemContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessSystemContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessSystemContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessSystemContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessSystemContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Token usage counts for the invocation.
  class HarnessTokenUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of input tokens consumed.
    member input_tokens : ::Int32, "inputTokens", required: true

    # **Required.**
    # The number of output tokens generated.
    member output_tokens : ::Int32, "outputTokens", required: true

    # **Required.**
    # The total number of tokens consumed.
    member total_tokens : ::Int32, "totalTokens", required: true

    # The number of input tokens read from cache.
    member cache_read_input_tokens : ::Int32, "cacheReadInputTokens"

    # The number of input tokens written to cache.
    member cache_write_input_tokens : ::Int32, "cacheWriteInputTokens"

    define_shape_methods
  end

  # A tool available to the agent loop.
  class HarnessTool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of tool.
    member type_ : (AWS::BedrockAgentCore::HarnessToolType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::HarnessToolType, required: true

    # Unique name for the tool. If not provided, a name will be inferred or
    # generated.
    member name : ::String, "name"

    # Tool-specific configuration.
    member config : AWS::BedrockAgentCore::HarnessToolConfiguration::Type, "config", converter: AWS::BedrockAgentCore::HarnessToolConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration union for different tool types.
  module HarnessToolConfiguration
    module Readers
      define_variant_readers(
        {as_remote_mcp, Variants::RemoteMcp, AWS::BedrockAgentCore::HarnessRemoteMcpConfig},
        {as_agent_core_browser, Variants::AgentCoreBrowser, AWS::BedrockAgentCore::HarnessAgentCoreBrowserConfig},
        {as_agent_core_gateway, Variants::AgentCoreGateway, AWS::BedrockAgentCore::HarnessAgentCoreGatewayConfig},
        {as_inline_function, Variants::InlineFunction, AWS::BedrockAgentCore::HarnessInlineFunctionConfig},
        {as_agent_core_code_interpreter, Variants::AgentCoreCodeInterpreter, AWS::BedrockAgentCore::HarnessAgentCoreCodeInterpreterConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for remote MCP server.
      class RemoteMcp
        getter value : AWS::BedrockAgentCore::HarnessRemoteMcpConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessRemoteMcpConfig)
        end

        include Readers
        override_variant_reader(as_remote_mcp, AWS::BedrockAgentCore::HarnessRemoteMcpConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessRemoteMcpConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for AgentCore Browser.
      class AgentCoreBrowser
        getter value : AWS::BedrockAgentCore::HarnessAgentCoreBrowserConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessAgentCoreBrowserConfig)
        end

        include Readers
        override_variant_reader(as_agent_core_browser, AWS::BedrockAgentCore::HarnessAgentCoreBrowserConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessAgentCoreBrowserConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for AgentCore Gateway.
      class AgentCoreGateway
        getter value : AWS::BedrockAgentCore::HarnessAgentCoreGatewayConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessAgentCoreGatewayConfig)
        end

        include Readers
        override_variant_reader(as_agent_core_gateway, AWS::BedrockAgentCore::HarnessAgentCoreGatewayConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessAgentCoreGatewayConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for an inline function tool.
      class InlineFunction
        getter value : AWS::BedrockAgentCore::HarnessInlineFunctionConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessInlineFunctionConfig)
        end

        include Readers
        override_variant_reader(as_inline_function, AWS::BedrockAgentCore::HarnessInlineFunctionConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessInlineFunctionConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for AgentCore Code Interpreter.
      class AgentCoreCodeInterpreter
        getter value : AWS::BedrockAgentCore::HarnessAgentCoreCodeInterpreterConfig

        def initialize(@value : AWS::BedrockAgentCore::HarnessAgentCoreCodeInterpreterConfig)
        end

        include Readers
        override_variant_reader(as_agent_core_code_interpreter, AWS::BedrockAgentCore::HarnessAgentCoreCodeInterpreterConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessAgentCoreCodeInterpreterConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RemoteMcp | Variants::AgentCoreBrowser | Variants::AgentCoreGateway | Variants::InlineFunction | Variants::AgentCoreCodeInterpreter | Unknown

    define_variant_factories(
      {remote_mcp, RemoteMcp, AWS::BedrockAgentCore::HarnessRemoteMcpConfig},
      {agent_core_browser, AgentCoreBrowser, AWS::BedrockAgentCore::HarnessAgentCoreBrowserConfig},
      {agent_core_gateway, AgentCoreGateway, AWS::BedrockAgentCore::HarnessAgentCoreGatewayConfig},
      {inline_function, InlineFunction, AWS::BedrockAgentCore::HarnessInlineFunctionConfig},
      {agent_core_code_interpreter, AgentCoreCodeInterpreter, AWS::BedrockAgentCore::HarnessAgentCoreCodeInterpreterConfig},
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
                 when "remoteMcp"                then Variants::RemoteMcp.new(pull)
                 when "agentCoreBrowser"         then Variants::AgentCoreBrowser.new(pull)
                 when "agentCoreGateway"         then Variants::AgentCoreGateway.new(pull)
                 when "inlineFunction"           then Variants::InlineFunction.new(pull)
                 when "agentCoreCodeInterpreter" then Variants::AgentCoreCodeInterpreter.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "HarnessToolConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessToolConfiguration",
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
              in Variants::RemoteMcp                then "remoteMcp"
              in Variants::AgentCoreBrowser         then "agentCoreBrowser"
              in Variants::AgentCoreGateway         then "agentCoreGateway"
              in Variants::InlineFunction           then "inlineFunction"
              in Variants::AgentCoreCodeInterpreter then "agentCoreCodeInterpreter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessToolConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessToolConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessToolConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessToolConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessToolConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The result of a tool execution.
  class HarnessToolResultBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tool use ID that this result corresponds to.
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The content of the tool result.
    member content : ::Array(AWS::BedrockAgentCore::HarnessToolResultContentBlock::Type), "content", converter: AWS::BedrockAgentCore::HarnessToolResultContentBlock::JSONArrayConverter, required: true

    # The status of the tool execution.
    member status : (AWS::BedrockAgentCore::HarnessToolUseStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::HarnessToolUseStatus

    # The type of tool use that produced this result.
    member type_ : (AWS::BedrockAgentCore::HarnessToolUseType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::HarnessToolUseType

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

  # A delta update to a tool result content block.
  module HarnessToolResultBlockDelta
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
      # A text tool result delta.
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

      # A JSON tool result delta.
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
            "HarnessToolResultBlockDelta",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessToolResultBlockDelta",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessToolResultBlockDelta::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessToolResultBlockDelta.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessToolResultBlockDelta.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessToolResultBlockDelta.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessToolResultBlockDelta.to_json(__v, json) } }
        end
      end
    end
  end

  # Start payload for a tool result content block.
  class HarnessToolResultBlockStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tool use ID that this result corresponds to.
    member tool_use_id : ::String, "toolUseId", required: true

    # The status of the tool execution.
    member status : (AWS::BedrockAgentCore::HarnessToolUseStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::HarnessToolUseStatus

    define_shape_methods
  end

  # A content block within a tool result.
  module HarnessToolResultContentBlock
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
      # Text content.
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

      # JSON content.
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
            "HarnessToolResultContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "HarnessToolResultContentBlock",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::HarnessToolResultContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::HarnessToolResultContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::HarnessToolResultContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::HarnessToolResultContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::HarnessToolResultContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Delta payload for a tool result metadata.
  class HarnessToolResultMetadataBlockDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The partial JSON-string fragment of the tool result metadata.
    member metadata : ::String, "metadata", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessToolType, HarnessToolType,
    {RemoteMcp, "remote_mcp", ""},
    {AgentcoreBrowser, "agentcore_browser", ""},
    {AgentcoreGateway, "agentcore_gateway", ""},
    {InlineFunction, "inline_function", ""},
    {AgentcoreCodeInterpreter, "agentcore_code_interpreter", ""},
  )

  # A tool use request from the model.
  class HarnessToolUseBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tool to call.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique ID of this tool use.
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The JSON input to pass to the tool.
    member input : ::AWS::Document, "input", required: true

    # The type of tool use.
    member type_ : (AWS::BedrockAgentCore::HarnessToolUseType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::HarnessToolUseType

    # The name of the MCP server providing this tool.
    member server_name : ::String, "serverName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", tool_use_id="
      @tool_use_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", server_name="
      @server_name.inspect(io)
      io << ">"
    end
  end

  # Delta payload for tool use input.
  class HarnessToolUseBlockDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The partial JSON input for the tool call.
    member input : ::String, "input", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Start payload for a tool use content block.
  class HarnessToolUseBlockStart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of this tool use.
    member tool_use_id : ::String, "toolUseId", required: true

    # **Required.**
    # The name of the tool being called.
    member name : ::String, "name", required: true

    # The type of tool use.
    member type_ : (AWS::BedrockAgentCore::HarnessToolUseType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::HarnessToolUseType

    # The name of the MCP server providing this tool.
    member server_name : ::String, "serverName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessToolUseStatus, HarnessToolUseStatus,
    {Success, "success", ""},
    {Error, "error", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::HarnessToolUseType, HarnessToolUseType,
    {ToolUse, "tool_use", ""},
    {ServerToolUse, "server_tool_use", ""},
    {McpToolUse, "mcp_tool_use", ""},
  )

  # An IAM credential provider for authenticating requests. This structure
  # contains the configuration for authenticating with a target endpoint
  # using IAM credentials and SigV4 signing.
  class IamCredentialProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Web Services service used for SigV4 signing.
    # This value identifies the service to authenticate with when sending
    # requests to the target endpoint.
    member service : ::String, "service", required: true

    # The Amazon Web Services Region used for SigV4 signing. If not
    # specified, defaults to the Region of the resource that makes the
    # request.
    member region : ::String, "region"

    define_shape_methods
  end

  class IngestDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource to ingest content
    # into.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The content to ingest. Only inline content is supported.
    member source : AWS::BedrockAgentCore::ContentSource::Type, "source", converter: AWS::BedrockAgentCore::ContentSource, required: true

    # **Required.**
    # The timestamp of when the content occurred.
    member content_timestamp : ::Time, "contentTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The identifier of the actor associated with this content. An actor
    # represents an entity that participates in sessions and generates
    # content.
    member actor_id : ::String, "actorId", required: true

    # The identifier of the session that the content belongs to. If not
    # provided, a session identifier is generated and returned in the
    # response.
    member session_id : ::String, "sessionId"

    # The extraction configuration for long-term memory records. Use this
    # parameter to specify namespace variable keys and their values for
    # namespace substitution during extraction.
    member extraction_config : AWS::BedrockAgentCore::ExtractionConfig, "extractionConfig"

    # The key-value metadata to attach to the content.
    member metadata : ::Hash(::String, AWS::BedrockAgentCore::MetadataValue::Type), "metadata", converter: AWS::BedrockAgentCore::MetadataValue::JSONHashValueConverter

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, AgentCore ignores the request, but does not return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", content_timestamp="
      @content_timestamp.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", extraction_config="
      @extraction_config.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class IngestDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the session that the service ingested the content
    # into. This value echoes the session identifier from the request, or
    # the identifier that the service generated when you did not provide
    # one.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # A single content payload item to ingest. A payload item contains either
  # conversational or JSON content.
  module IngestPayloadType
    module Readers
      define_variant_readers(
        {as_conversational, Variants::Conversational, AWS::BedrockAgentCore::Conversational},
        {as_json, Variants::Json, AWS::BedrockAgentCore::MemoryJsonData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The conversational content for this payload item.
      class Conversational
        getter value : AWS::BedrockAgentCore::Conversational

        def initialize(@value : AWS::BedrockAgentCore::Conversational)
        end

        include Readers
        override_variant_reader(as_conversational, AWS::BedrockAgentCore::Conversational)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::Conversational.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The JSON content for this payload item.
      class Json
        getter value : AWS::BedrockAgentCore::MemoryJsonData

        def initialize(@value : AWS::BedrockAgentCore::MemoryJsonData)
        end

        include Readers
        override_variant_reader(as_json, AWS::BedrockAgentCore::MemoryJsonData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MemoryJsonData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Conversational | Variants::Json | Unknown

    define_variant_factories(
      {conversational, Conversational, AWS::BedrockAgentCore::Conversational},
      {json, Json, AWS::BedrockAgentCore::MemoryJsonData},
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
                 when "conversational" then Variants::Conversational.new(pull)
                 when "json"           then Variants::Json.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IngestPayloadType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IngestPayloadType",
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
              in Variants::Conversational then "conversational"
              in Variants::Json           then "json"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::IngestPayloadType::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::IngestPayloadType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::IngestPayloadType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::IngestPayloadType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::IngestPayloadType.to_json(__v, json) } }
        end
      end
    end
  end

  # Request structure for initiating a payment intent.
  class InitiatePaymentIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment intent.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment intent to initiate.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for initiating a payment intent.
  class InitiatePaymentIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the payment manager.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment connector that the payment intent was initiated
    # with.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The ID of the payment intent that was initiated.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # **Required.**
    # The payment provider's reference for the payment session, which your
    # checkout page uses to show the provider's payment experience.
    member partner_intent_reference : ::String, "partnerIntentReference", required: true

    # **Required.**
    # The data that your checkout page needs to show the payment provider's
    # payment experience.
    #
    # For the `SETUP` capture strategy, this contains the URL of the
    # Stripe-hosted Checkout Session where the buyer saves a payment method
    # without being charged. `InitiatePaymentIntent` creates this Checkout
    # Session; `CreatePaymentIntent` doesn't.
    member partner_intent_data : ::AWS::Document, "partnerIntentData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_manager_arn="
      @payment_manager_arn.inspect(io)
      io << ", payment_connector_id="
      @payment_connector_id.inspect(io)
      io << ", payment_intent_id="
      @payment_intent_id.inspect(io)
      io << ", partner_intent_reference="
      @partner_intent_reference.inspect(io)
      io << ", partner_intent_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Inline ground truth data containing assertions, expected trajectories,
  # and per-turn expected responses.
  class InlineGroundTruth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Assertions for evaluation, reuses common model EvaluationContentList.
    member assertions : ::Array(AWS::BedrockAgentCore::EvaluationContent::Type), "assertions", converter: AWS::BedrockAgentCore::EvaluationContent::JSONArrayConverter

    # The expected tool call sequence for trajectory evaluation.
    member expected_trajectory : AWS::BedrockAgentCore::EvaluationExpectedTrajectory, "expectedTrajectory"

    # A list of per-turn ground truth data, each containing an input prompt
    # and expected response.
    member turns : ::Array(AWS::BedrockAgentCore::GroundTruthTurn), "turns"

    define_shape_methods
  end

  # The content included directly in the request as one or more payload
  # items.
  class InlineMemoryContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of content payload items to ingest.
    member payload : ::Array(AWS::BedrockAgentCore::IngestPayloadType::Type), "payload", converter: AWS::BedrockAgentCore::IngestPayloadType::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A block of input content.
  class InputContentBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to the input content.
    member path : ::String, "path", required: true

    # The text input content.
    member text : ::String, "text"

    # The binary input content.
    member blob : ::Bytes, "blob", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " path="
      @path.inspect(io)
      io << ", text="
      @text.inspect(io)
      io << ", blob="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A reference to an insight analysis to run against sessions during batch
  # evaluation. Insights provide deeper analysis beyond individual evaluator
  # scores, including failure detection, user intent clustering, and
  # execution summarization.
  class Insight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the insight to run.
    member insight_id : ::String, "insightId", required: true

    define_shape_methods
  end

  # An insight that groups related failures found across the sessions in a
  # batch evaluation.
  class InsightResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of insight. `FAILURE` indicates a group of related failures.
    member type_ : (AWS::BedrockAgentCore::InsightType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::InsightType, required: true

    # **Required.**
    # A generated label for the insight. The name is not an identifier and
    # can differ between batch evaluations.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the failure pattern that the insight represents.
    member description : ::String, "description", required: true

    # **Required.**
    # The timestamp when the insight was generated.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The number of distinct sessions affected by the insight.
    member affected_session_count : ::Int32, "affectedSessionCount"

    # A sample of up to 10 sessions affected by the insight. Returned only
    # when the insight has no root causes. Otherwise, sample sessions are
    # returned for each root cause.
    member sample_sessions : ::Array(AWS::BedrockAgentCore::SampleSession), "sampleSessions"

    # The root causes identified for the insight.
    member root_causes : ::Array(AWS::BedrockAgentCore::InsightRootCause), "rootCauses"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", affected_session_count="
      @affected_session_count.inspect(io)
      io << ", sample_sessions="
      io << "[REDACTED]"
      io << ", root_causes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A root cause that contributes to an insight.
  class InsightRootCause
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A generated label for the root cause.
    member name : ::String, "name", required: true

    # **Required.**
    # An explanation of how the root cause leads to the failures in the
    # insight.
    member explanation : ::String, "explanation", required: true

    # The number of distinct sessions affected by the root cause. A session
    # can be affected by more than one root cause of the same insight.
    member affected_session_count : ::Int32, "affectedSessionCount"

    # A suggested change to the agent that addresses the root cause.
    member suggested_fix : ::String, "suggestedFix"

    # A sample of up to 10 sessions affected by the root cause.
    member sample_sessions : ::Array(AWS::BedrockAgentCore::SampleSession), "sampleSessions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", explanation="
      io << "[REDACTED]"
      io << ", affected_session_count="
      @affected_session_count.inspect(io)
      io << ", suggested_fix="
      io << "[REDACTED]"
      io << ", sample_sessions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The type of insight.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::InsightType, InsightType,
    {Failure, "FAILURE", ""},
  )

  # Failure category taxonomy for agent session insights. Values must stay
  # in sync with the category registry in AgentCoreLens
  # (amzn_agentcore_lens.config.failure_detection.FAILURE_CATEGORIES).
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::InsightsFailureCategory, InsightsFailureCategory,
    {ExecutionErrorAuthentication, "execution-error-category-authentication", ""},
    {ExecutionErrorResourceNotFound, "execution-error-category-resource-not-found", ""},
    {ExecutionErrorServiceErrors, "execution-error-category-service-errors", ""},
    {ExecutionErrorRateLimiting, "execution-error-category-rate-limiting", ""},
    {ExecutionErrorFormatting, "execution-error-category-formatting", ""},
    {ExecutionErrorTimeout, "execution-error-category-timeout", ""},
    {ExecutionErrorResourceExhaustion, "execution-error-category-resource-exhaustion", ""},
    {ExecutionErrorEnvironment, "execution-error-category-environment", ""},
    {ExecutionErrorToolSchema, "execution-error-category-tool-schema", ""},
    {TaskInstructionNonCompliance, "task-instruction-category-non-compliance", ""},
    {TaskInstructionProblemId, "task-instruction-category-problem-id", ""},
    {IncorrectActionsToolSelection, "incorrect-actions-category-tool-selection", ""},
    {IncorrectActionsPoorInformationRetrieval, "incorrect-actions-category-poor-information-retrieval", ""},
    {IncorrectActionsClarification, "incorrect-actions-category-clarification", ""},
    {IncorrectActionsInappropriateInfoRequest, "incorrect-actions-category-inappropriate-info-request", ""},
    {ContextHandlingFailures, "context-handling-error-category-context-handling-failures", ""},
    {HallucinationCapabilities, "hallucination-category-hall-capabilities", ""},
    {HallucinationMisunderstand, "hallucination-category-hall-misunderstand", ""},
    {HallucinationUsage, "hallucination-category-hall-usage", ""},
    {HallucinationHistory, "hallucination-category-hall-history", ""},
    {HallucinationParams, "hallucination-category-hall-params", ""},
    {HallucinationFabricateToolOutputs, "hallucination-category-fabricate-tool-outputs", ""},
    {RepetitiveBehaviorTool, "repetitive-behavior-category-repetition-tool", ""},
    {RepetitiveBehaviorInfo, "repetitive-behavior-category-repetition-info", ""},
    {RepetitiveBehaviorStep, "repetitive-behavior-category-step-repetition", ""},
    {OrchestrationReasoningMismatch, "orchestration-related-errors-category-reasoning-mismatch", ""},
    {OrchestrationGoalDeviation, "orchestration-related-errors-category-goal-deviation", ""},
    {OrchestrationPrematureTermination, "orchestration-related-errors-category-premature-termination", ""},
    {OrchestrationUnawareTermination, "orchestration-related-errors-category-unaware-termination", ""},
    {LlmOutputNonsensical, "llm-output-category-nonsensical", ""},
    {ConfigurationMismatchToolDefinition, "configuration-mismatch-category-tool-definition", ""},
    {CodingEdgeCaseOversights, "coding-use-case-specific-failure-types-category-edge-case-oversights", ""},
    {CodingDependencyIssues, "coding-use-case-specific-failure-types-category-dependency-issues", ""},
    {Other, "other", ""},
  )

  # A signal indicating a detected failure within a span.
  class InsightsFailureSignal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The failure category classification for this signal.
    member category : (AWS::BedrockAgentCore::InsightsFailureCategory | ::String), "category", converter: AWS::BedrockAgentCore::Converters::InsightsFailureCategory, required: true

    # **Required.**
    # The evidence supporting the failure detection.
    member evidence : ::String, "evidence", required: true

    # **Required.**
    # The confidence score of the failure detection.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Supported tokens for instrument balance queries. Only tokens supported
  # for X402 payments are returned.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::InstrumentBalanceToken, InstrumentBalanceToken,
    {Usdc, "USDC", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when the service encounters an unexpected
  # internal error. This is a temporary condition that will resolve itself
  # with retries. We recommend implementing exponential backoff retry logic
  # in your application.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidInputExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by AgentCore. Check
  # your input values and try again.
  class InvalidInputException < ServiceError
    json_error InvalidInputExceptionPayload, message: message, message_key: "message"
  end

  # Request for InvokeAgentRuntimeCommand operation.
  class InvokeAgentRuntimeCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The MIME type of the input data in the request payload. This tells the
    # agent runtime how to interpret the payload data. Common values include
    # application/json for JSON data.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type for the response from the agent runtime command.
    # This tells the agent runtime what format to use for the response data.
    # Common values include application/json for JSON data.
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # The unique identifier of the runtime session in which to execute the
    # command. This session ID is used to maintain state and context across
    # multiple command invocations.
    member runtime_session_id : ::String, "runtimeSessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"}

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # The trace state information for distributed tracing.
    member trace_state : ::String, "traceState", ignore_serialize: true, http: {location: :header, wire: "tracestate"}

    # Additional context information for distributed tracing.
    member baggage : ::String, "baggage", ignore_serialize: true, http: {location: :header, wire: "baggage"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the agent runtime on which to
    # execute the command. This identifies the specific agent runtime
    # environment where the command will run.
    member agent_runtime_arn : ::String, "agentRuntimeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "agentRuntimeArn"}

    # The qualifier to use for the agent runtime. This is an endpoint name
    # that points to a specific version. If not specified, Amazon Bedrock
    # AgentCore uses the default endpoint of the agent runtime.
    member qualifier : ::String, "qualifier", ignore_serialize: true, http: {location: :query, wire: "qualifier"}

    # The identifier of the Amazon Web Services account for the agent
    # runtime resource. This parameter is required when you specify an agent
    # ID instead of the full ARN for `agentRuntimeArn`.
    member account_id : ::String, "accountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # **Required.**
    # The request body containing the command to execute and optional
    # configuration parameters such as timeout settings.
    member body : AWS::BedrockAgentCore::InvokeAgentRuntimeCommandRequestBody, "body", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @runtime_session_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # The request body structure for the `InvokeAgentRuntimeCommand`
  # operation, containing the command to execute and optional configuration
  # parameters.
  class InvokeAgentRuntimeCommandRequestBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The shell command to execute on the agent runtime. This command is
    # executed in the runtime environment and its output is streamed back to
    # the caller.
    member command : ::String, "command", required: true

    # The maximum duration in seconds to wait for the command to complete.
    # If the command execution exceeds this timeout, it will be terminated.
    # Default is 300 seconds. Minimum is 1 second. Maximum is 3600 seconds.
    member timeout : ::Int32, "timeout"

    define_shape_methods
  end

  # Response for InvokeAgentRuntimeCommand operation.
  class InvokeAgentRuntimeCommandResponse
    include ::JSON::Serializable

    # **Required.**
    # The MIME type of the response data. This indicates how to interpret
    # the response data. Common values include application/json for JSON
    # data.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # **Required.**
    # The streaming output from the command execution. This stream contains
    # events that provide real-time updates including standard output,
    # standard error, and completion status.
    @[::JSON::Field(key: "stream", ignore: true)]
    @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Type)? = nil
    define_field_accessors(stream, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Type))

    # The unique identifier of the runtime session in which the command was
    # executed.
    @[::JSON::Field(key: "runtimeSessionId", ignore_serialize: true)]
    @runtime_session_id : ::String? = nil
    define_field_accessors(runtime_session_id, ::String)

    # The trace identifier for request tracking.
    @[::JSON::Field(key: "traceId", ignore_serialize: true)]
    @trace_id : ::String? = nil
    define_field_accessors(trace_id, ::String)

    # The parent trace information for distributed tracing.
    @[::JSON::Field(key: "traceParent", ignore_serialize: true)]
    @trace_parent : ::String? = nil
    define_field_accessors(trace_parent, ::String)

    # The trace state information for distributed tracing.
    @[::JSON::Field(key: "traceState", ignore_serialize: true)]
    @trace_state : ::String? = nil
    define_field_accessors(trace_state, ::String)

    # Additional context information for distributed tracing.
    @[::JSON::Field(key: "baggage", ignore_serialize: true)]
    @baggage : ::String? = nil
    define_field_accessors(baggage, ::String)

    # The HTTP status code of the response. A status code of 200 indicates a
    # successful operation. Other status codes indicate various error
    # conditions.
    @[::JSON::Field(key: "statusCode", ignore_serialize: true)]
    @status_code : ::Int32? = nil
    define_field_accessors(status_code, ::Int32)

    def initialize(
      @content_type : ::String? = nil,
      @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Type)? = nil,
      @runtime_session_id : ::String? = nil,
      @trace_id : ::String? = nil,
      @trace_parent : ::String? = nil,
      @trace_state : ::String? = nil,
      @baggage : ::String? = nil,
      @status_code : ::Int32? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @content_type = "" if @content_type.nil?
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Type)) : self
      result = new
      result.stream = event_stream
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.runtime_session_id = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"]?, ::String)
      result.trace_id = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Trace-Id"]?, ::String)
      result.trace_parent = AWS::Core::HttpField.from_header(response.headers["traceparent"]?, ::String)
      result.trace_state = AWS::Core::HttpField.from_header(response.headers["tracestate"]?, ::String)
      result.baggage = AWS::Core::HttpField.from_header(response.headers["baggage"]?, ::String)
      result.status_code = response.status_code
      result
    end
  end

  # The streaming output union for the `InvokeAgentRuntimeCommand` operation.
  # This union delivers typed events: `contentStart` (first), `contentDelta`
  # (middle), and `contentStop` (last).
  module InvokeAgentRuntimeCommandStreamOutput
    module Readers
      define_variant_readers(
        {as_chunk, Variants::Chunk, AWS::BedrockAgentCore::ResponseChunk},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentCore::AccessDeniedException},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentCore::InternalServerException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::BedrockAgentCore::ResourceNotFoundException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::BedrockAgentCore::ServiceQuotaExceededException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentCore::ThrottlingException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentCore::ValidationException},
        {as_runtime_client_error, Variants::RuntimeClientError, AWS::BedrockAgentCore::RuntimeClientError},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A response chunk containing command execution events such as content
      # start, content delta, or content stop events.
      class Chunk
        getter value : AWS::BedrockAgentCore::ResponseChunk

        def initialize(@value : AWS::BedrockAgentCore::ResponseChunk)
        end

        include Readers
        override_variant_reader(as_chunk, AWS::BedrockAgentCore::ResponseChunk)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ResponseChunk.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Exception events for error streaming.
      class AccessDeniedException
        getter value : AWS::BedrockAgentCore::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentCore::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentCore::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalServerException
        getter value : AWS::BedrockAgentCore::InternalServerException

        def initialize(@value : AWS::BedrockAgentCore::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentCore::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ResourceNotFoundException
        getter value : AWS::BedrockAgentCore::ResourceNotFoundException

        def initialize(@value : AWS::BedrockAgentCore::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::BedrockAgentCore::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ServiceQuotaExceededException
        getter value : AWS::BedrockAgentCore::ServiceQuotaExceededException

        def initialize(@value : AWS::BedrockAgentCore::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::BedrockAgentCore::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ServiceQuotaExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ThrottlingException
        getter value : AWS::BedrockAgentCore::ThrottlingException

        def initialize(@value : AWS::BedrockAgentCore::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentCore::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ValidationException
        getter value : AWS::BedrockAgentCore::ValidationException

        def initialize(@value : AWS::BedrockAgentCore::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentCore::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class RuntimeClientError
        getter value : AWS::BedrockAgentCore::RuntimeClientError

        def initialize(@value : AWS::BedrockAgentCore::RuntimeClientError)
        end

        include Readers
        override_variant_reader(as_runtime_client_error, AWS::BedrockAgentCore::RuntimeClientError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::RuntimeClientError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Chunk | Variants::AccessDeniedException | Variants::InternalServerException | Variants::ResourceNotFoundException | Variants::ServiceQuotaExceededException | Variants::ThrottlingException | Variants::ValidationException | Variants::RuntimeClientError | Unknown

    define_variant_factories(
      {chunk, Chunk, AWS::BedrockAgentCore::ResponseChunk},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentCore::AccessDeniedException},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentCore::InternalServerException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::BedrockAgentCore::ResourceNotFoundException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::BedrockAgentCore::ServiceQuotaExceededException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentCore::ThrottlingException},
      {validation_exception, ValidationException, AWS::BedrockAgentCore::ValidationException},
      {runtime_client_error, RuntimeClientError, AWS::BedrockAgentCore::RuntimeClientError},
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
                 when "chunk"                         then Variants::Chunk.new(pull)
                 when "accessDeniedException"         then Variants::AccessDeniedException.new(pull)
                 when "internalServerException"       then Variants::InternalServerException.new(pull)
                 when "resourceNotFoundException"     then Variants::ResourceNotFoundException.new(pull)
                 when "serviceQuotaExceededException" then Variants::ServiceQuotaExceededException.new(pull)
                 when "throttlingException"           then Variants::ThrottlingException.new(pull)
                 when "validationException"           then Variants::ValidationException.new(pull)
                 when "runtimeClientError"            then Variants::RuntimeClientError.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvokeAgentRuntimeCommandStreamOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvokeAgentRuntimeCommandStreamOutput",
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
              in Variants::Chunk                         then "chunk"
              in Variants::AccessDeniedException         then "accessDeniedException"
              in Variants::InternalServerException       then "internalServerException"
              in Variants::ResourceNotFoundException     then "resourceNotFoundException"
              in Variants::ServiceQuotaExceededException then "serviceQuotaExceededException"
              in Variants::ThrottlingException           then "throttlingException"
              in Variants::ValidationException           then "validationException"
              in Variants::RuntimeClientError            then "runtimeClientError"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::InvokeAgentRuntimeCommandStreamOutput.to_json(__v, json) } }
        end
      end
    end
  end

  class InvokeAgentRuntimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The MIME type of the input data in the payload. This tells the agent
    # runtime how to interpret the payload data. Common values include
    # application/json for JSON data.
    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The desired MIME type for the response from the agent runtime. This
    # tells the agent runtime what format to use for the response data.
    # Common values include application/json for JSON data.
    member accept : ::String, "accept", ignore_serialize: true, http: {location: :header, wire: "Accept"}

    # The identifier of the MCP session.
    member mcp_session_id : ::String, "mcpSessionId", ignore_serialize: true, http: {location: :header, wire: "Mcp-Session-Id"}

    # The identifier of the runtime session.
    member runtime_session_id : ::String, "runtimeSessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"}

    # The version of the MCP protocol being used.
    member mcp_protocol_version : ::String, "mcpProtocolVersion", ignore_serialize: true, http: {location: :header, wire: "Mcp-Protocol-Version"}

    # The MCP method being invoked. For example, `tools/call`,
    # `resources/read`, or `prompts/get`.
    member mcp_method : ::String, "mcpMethod", ignore_serialize: true, http: {location: :header, wire: "Mcp-Method"}

    # The name of the MCP resource, tool, or prompt being accessed. The
    # value depends on the method:
    #
    # - `tools/call` – The tool name.
    # - `resources/read` – The resource URI.
    # - `prompts/get` – The prompt name.
    member mcp_name : ::String, "mcpName", ignore_serialize: true, http: {location: :header, wire: "Mcp-Name"}

    # The identifier of the runtime user.
    member runtime_user_id : ::String, "runtimeUserId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-User-Id"}

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # The trace state information for distributed tracing.
    member trace_state : ::String, "traceState", ignore_serialize: true, http: {location: :header, wire: "tracestate"}

    # Additional context information for distributed tracing.
    member baggage : ::String, "baggage", ignore_serialize: true, http: {location: :header, wire: "baggage"}

    # **Required.**
    # The identifier of the agent runtime to invoke. You can specify either
    # the full Amazon Web Services Resource Name (ARN) or the agent ID. If
    # you use the agent ID, you must also provide the `accountId` query
    # parameter.
    member agent_runtime_arn : ::String, "agentRuntimeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "agentRuntimeArn"}

    # The qualifier to use for the agent runtime. This is an endpoint name
    # that points to a specific version. If not specified, Amazon Bedrock
    # AgentCore uses the default endpoint of the agent runtime.
    member qualifier : ::String, "qualifier", ignore_serialize: true, http: {location: :query, wire: "qualifier"}

    # The identifier of the Amazon Web Services account for the agent
    # runtime resource. This parameter is required when you specify an agent
    # ID instead of the full ARN for `agentRuntimeArn`.
    member account_id : ::String, "accountId", ignore_serialize: true, http: {location: :query, wire: "accountId"}

    # **Required.**
    # The input data to send to the agent runtime. The format of this data
    # depends on the specific agent configuration and must match the
    # specified content type. For most agents, this is a JSON object
    # containing the user's request.
    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @runtime_session_id ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_type="
      @content_type.inspect(io)
      io << ", accept="
      @accept.inspect(io)
      io << ", mcp_session_id="
      @mcp_session_id.inspect(io)
      io << ", runtime_session_id="
      @runtime_session_id.inspect(io)
      io << ", mcp_protocol_version="
      @mcp_protocol_version.inspect(io)
      io << ", mcp_method="
      @mcp_method.inspect(io)
      io << ", mcp_name="
      @mcp_name.inspect(io)
      io << ", runtime_user_id="
      @runtime_user_id.inspect(io)
      io << ", trace_id="
      @trace_id.inspect(io)
      io << ", trace_parent="
      @trace_parent.inspect(io)
      io << ", trace_state="
      @trace_state.inspect(io)
      io << ", baggage="
      @baggage.inspect(io)
      io << ", agent_runtime_arn="
      @agent_runtime_arn.inspect(io)
      io << ", qualifier="
      @qualifier.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvokeAgentRuntimeResponse
    include ::JSON::Serializable

    # **Required.**
    # The MIME type of the response data. This indicates how to interpret
    # the response data. Common values include application/json for JSON
    # data.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The identifier of the runtime session.
    @[::JSON::Field(key: "runtimeSessionId", ignore_serialize: true)]
    @runtime_session_id : ::String? = nil
    define_field_accessors(runtime_session_id, ::String)

    # The HTTPS endpoint that addresses this runtime session directly. This
    # value is returned only when the agent runtime is configured with
    # allowed ports and direct runtime access is available for the session.
    # If this value is not present, use `InvokeAgentRuntime` to communicate
    # with the session.
    @[::JSON::Field(key: "sessionEndpointUrl", ignore_serialize: true)]
    @session_endpoint_url : ::String? = nil
    define_field_accessors(session_endpoint_url, ::String)

    # The identifier of the MCP session.
    @[::JSON::Field(key: "mcpSessionId", ignore_serialize: true)]
    @mcp_session_id : ::String? = nil
    define_field_accessors(mcp_session_id, ::String)

    # The version of the MCP protocol being used.
    @[::JSON::Field(key: "mcpProtocolVersion", ignore_serialize: true)]
    @mcp_protocol_version : ::String? = nil
    define_field_accessors(mcp_protocol_version, ::String)

    # The trace identifier for request tracking.
    @[::JSON::Field(key: "traceId", ignore_serialize: true)]
    @trace_id : ::String? = nil
    define_field_accessors(trace_id, ::String)

    # The parent trace information for distributed tracing.
    @[::JSON::Field(key: "traceParent", ignore_serialize: true)]
    @trace_parent : ::String? = nil
    define_field_accessors(trace_parent, ::String)

    # The trace state information for distributed tracing.
    @[::JSON::Field(key: "traceState", ignore_serialize: true)]
    @trace_state : ::String? = nil
    define_field_accessors(trace_state, ::String)

    # Additional context information for distributed tracing.
    @[::JSON::Field(key: "baggage", ignore_serialize: true)]
    @baggage : ::String? = nil
    define_field_accessors(baggage, ::String)

    # The response data from the agent runtime. The format of this data
    # depends on the specific agent configuration and the requested accept
    # type. For most agents, this is a JSON object containing the agent's
    # response to the user's request.
    @[::JSON::Field(key: "response", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @response : ::IO? = nil
    define_field_accessors(response, ::IO)

    # The HTTP status code of the response. A status code of 200 indicates a
    # successful operation. Other status codes indicate various error
    # conditions.
    @[::JSON::Field(key: "statusCode", ignore_serialize: true)]
    @status_code : ::Int32? = nil
    define_field_accessors(status_code, ::Int32)

    def initialize(
      @content_type : ::String? = nil,
      @runtime_session_id : ::String? = nil,
      @session_endpoint_url : ::String? = nil,
      @mcp_session_id : ::String? = nil,
      @mcp_protocol_version : ::String? = nil,
      @trace_id : ::String? = nil,
      @trace_parent : ::String? = nil,
      @trace_state : ::String? = nil,
      @baggage : ::String? = nil,
      @response : ::IO? = nil,
      @status_code : ::Int32? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @content_type = "" if @content_type.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.runtime_session_id = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"]?, ::String)
      result.session_endpoint_url = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-AgentCore-Runtime-Session-Endpoint-Url"]?, ::String)
      result.mcp_session_id = AWS::Core::HttpField.from_header(response.headers["Mcp-Session-Id"]?, ::String)
      result.mcp_protocol_version = AWS::Core::HttpField.from_header(response.headers["Mcp-Protocol-Version"]?, ::String)
      result.trace_id = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Trace-Id"]?, ::String)
      result.trace_parent = AWS::Core::HttpField.from_header(response.headers["traceparent"]?, ::String)
      result.trace_state = AWS::Core::HttpField.from_header(response.headers["tracestate"]?, ::String)
      result.baggage = AWS::Core::HttpField.from_header(response.headers["baggage"]?, ::String)
      result.response = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.status_code = response.status_code
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.response = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.runtime_session_id = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"]?, ::String)
      result.session_endpoint_url = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Bedrock-AgentCore-Runtime-Session-Endpoint-Url"]?, ::String)
      result.mcp_session_id = AWS::Core::HttpField.from_header(response.headers["Mcp-Session-Id"]?, ::String)
      result.mcp_protocol_version = AWS::Core::HttpField.from_header(response.headers["Mcp-Protocol-Version"]?, ::String)
      result.trace_id = AWS::Core::HttpField.from_header(response.headers["X-Amzn-Trace-Id"]?, ::String)
      result.trace_parent = AWS::Core::HttpField.from_header(response.headers["traceparent"]?, ::String)
      result.trace_state = AWS::Core::HttpField.from_header(response.headers["tracestate"]?, ::String)
      result.baggage = AWS::Core::HttpField.from_header(response.headers["baggage"]?, ::String)
      result.status_code = response.status_code
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content_type="
      @content_type.inspect(io)
      io << ", runtime_session_id="
      @runtime_session_id.inspect(io)
      io << ", session_endpoint_url="
      @session_endpoint_url.inspect(io)
      io << ", mcp_session_id="
      @mcp_session_id.inspect(io)
      io << ", mcp_protocol_version="
      @mcp_protocol_version.inspect(io)
      io << ", trace_id="
      @trace_id.inspect(io)
      io << ", trace_parent="
      @trace_parent.inspect(io)
      io << ", trace_state="
      @trace_state.inspect(io)
      io << ", baggage="
      @baggage.inspect(io)
      io << ", response="
      io << "[REDACTED]"
      io << ", status_code="
      @status_code.inspect(io)
      io << ">"
    end
  end

  # Request for the InvokeBrowser operation.
  class InvokeBrowserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the browser associated with the session. This
    # must match the identifier used when creating the session with
    # `StartBrowserSession`.
    member browser_identifier : ::String, "browserIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "browserIdentifier"}

    # **Required.**
    # The unique identifier of the browser session on which to perform the
    # action. This must be an active session created with
    # `StartBrowserSession`.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-browser-session-id"}

    # **Required.**
    # The browser action to perform. Exactly one member of the
    # `BrowserAction` union must be set per request.
    member action : AWS::BedrockAgentCore::BrowserAction::Type, "action", converter: AWS::BedrockAgentCore::BrowserAction, required: true

    define_shape_methods
  end

  # Response for the InvokeBrowser operation.
  class InvokeBrowserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The result of the browser action. The member set in the result
    # corresponds to the action that was performed.
    member result : AWS::BedrockAgentCore::BrowserActionResult::Type, "result", converter: AWS::BedrockAgentCore::BrowserActionResult, required: true

    # **Required.**
    # The unique identifier of the browser session on which the action was
    # performed.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-browser-session-id"}

    define_shape_methods
  end

  class InvokeCodeInterpreterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the code interpreter associated with the
    # session. This must match the identifier used when creating the session
    # with `StartCodeInterpreterSession`.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "codeInterpreterIdentifier"}

    # The unique identifier of the code interpreter session to use. This
    # must be an active session created with `StartCodeInterpreterSession`.
    # If the session has expired or been stopped, the request will fail.
    member session_id : ::String, "sessionId", ignore_serialize: true, http: {location: :header, wire: "x-amzn-code-interpreter-session-id"}

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # **Required.**
    # The name of the code interpreter to invoke.
    member name : (AWS::BedrockAgentCore::ToolName | ::String), "name", converter: AWS::BedrockAgentCore::Converters::ToolName, required: true

    # The arguments for the code interpreter. This includes the code to
    # execute and any additional parameters such as the programming
    # language, whether to clear the execution context, and other execution
    # options. The structure of this parameter depends on the specific code
    # interpreter being used.
    member arguments : AWS::BedrockAgentCore::ToolArguments, "arguments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code_interpreter_identifier="
      @code_interpreter_identifier.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", trace_id="
      @trace_id.inspect(io)
      io << ", trace_parent="
      @trace_parent.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", arguments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class InvokeCodeInterpreterResponse
    include ::JSON::Serializable

    # **Required.**
    # The stream containing the results of the code execution. This includes
    # output, errors, and execution status.
    @[::JSON::Field(key: "stream", ignore: true)]
    @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Type)? = nil
    define_field_accessors(stream, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Type))

    # The identifier of the code interpreter session.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    def initialize(
      @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Type)? = nil,
      @session_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::CodeInterpreterStreamOutput::Type)) : self
      result = new
      result.stream = event_stream
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-code-interpreter-session-id"]?, ::String)
      result
    end
  end

  class InvokeHarnessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the harness to invoke.
    member harness_arn : ::String, "harnessArn", ignore_serialize: true, required: true, http: {location: :query, wire: "harnessArn"}

    # The endpoint name to invoke. If omitted, the DEFAULT endpoint is used.
    member qualifier : ::String, "qualifier", ignore_serialize: true, http: {location: :query, wire: "qualifier"}

    # **Required.**
    # The session ID for the invocation. Use the same session ID across
    # requests to continue a conversation.
    member runtime_session_id : ::String, "runtimeSessionId", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"}

    # An identifier for the end user making the request. This value is
    # passed through to the runtime container.
    member runtime_user_id : ::String, "runtimeUserId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-User-Id"}

    # W3C trace context parent header containing version, trace ID, parent
    # span ID, and trace flags.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # W3C trace context state header for vendor-specific trace information.
    member trace_state : ::String, "traceState", ignore_serialize: true, http: {location: :header, wire: "tracestate"}

    # Trace ID for maintaining observability through the operation.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # W3C Baggage header for user-defined context propagation. Format:
    # key1=value1,key2=value2
    member baggage : ::String, "baggage", ignore_serialize: true, http: {location: :header, wire: "baggage"}

    # **Required.**
    # The messages to send to the agent.
    member messages : ::Array(AWS::BedrockAgentCore::HarnessMessage), "messages", required: true

    # The model configuration to use for this invocation. If specified,
    # overrides the harness default.
    member model : AWS::BedrockAgentCore::HarnessModelConfiguration::Type, "model", converter: AWS::BedrockAgentCore::HarnessModelConfiguration

    # The system prompt to use for this invocation. If specified, overrides
    # the harness default.
    member system_prompt : ::Array(AWS::BedrockAgentCore::HarnessSystemContentBlock::Type), "systemPrompt", converter: AWS::BedrockAgentCore::HarnessSystemContentBlock::JSONArrayConverter

    # The tools available to the agent for this invocation. If specified,
    # overrides the harness default.
    member tools : ::Array(AWS::BedrockAgentCore::HarnessTool), "tools"

    # The skills available to the agent for this invocation. If specified,
    # overrides the harness default.
    member skills : ::Array(AWS::BedrockAgentCore::HarnessSkill::Type), "skills", converter: AWS::BedrockAgentCore::HarnessSkill::JSONArrayConverter

    # The tools that the agent is allowed to use for this invocation. If
    # specified, overrides the harness default.
    member allowed_tools : ::Array(::String), "allowedTools"

    # The maximum number of iterations the agent loop can execute. If
    # specified, overrides the harness default.
    member max_iterations : ::Int32, "maxIterations"

    # The maximum number of tokens the agent can generate per iteration. If
    # specified, overrides the harness default.
    member max_tokens : ::Int32, "maxTokens"

    # The maximum duration in seconds for the agent loop execution. If
    # specified, overrides the harness default.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The actor ID for memory operations. Overrides the actor ID configured
    # on the harness.
    member actor_id : ::String, "actorId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " harness_arn="
      @harness_arn.inspect(io)
      io << ", qualifier="
      @qualifier.inspect(io)
      io << ", runtime_session_id="
      @runtime_session_id.inspect(io)
      io << ", runtime_user_id="
      @runtime_user_id.inspect(io)
      io << ", trace_parent="
      @trace_parent.inspect(io)
      io << ", trace_state="
      @trace_state.inspect(io)
      io << ", trace_id="
      @trace_id.inspect(io)
      io << ", baggage="
      @baggage.inspect(io)
      io << ", messages="
      io << "[REDACTED]"
      io << ", model="
      io << "[REDACTED]"
      io << ", system_prompt="
      io << "[REDACTED]"
      io << ", tools="
      io << "[REDACTED]"
      io << ", skills="
      @skills.inspect(io)
      io << ", allowed_tools="
      @allowed_tools.inspect(io)
      io << ", max_iterations="
      @max_iterations.inspect(io)
      io << ", max_tokens="
      @max_tokens.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", actor_id="
      @actor_id.inspect(io)
      io << ">"
    end
  end

  class InvokeHarnessResponse
    include ::JSON::Serializable

    # **Required.**
    # The streaming output from the harness invocation.
    @[::JSON::Field(key: "stream", ignore: true)]
    @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type)? = nil
    define_field_accessors(stream, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type))

    def initialize(
      @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentCore::InvokeHarnessStreamOutput::Type)) : self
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

  # The streaming events returned by a harness invocation.
  module InvokeHarnessStreamOutput
    module Readers
      define_variant_readers(
        {as_message_start, Variants::MessageStart, AWS::BedrockAgentCore::HarnessMessageStartEvent},
        {as_content_block_start, Variants::ContentBlockStart, AWS::BedrockAgentCore::HarnessContentBlockStartEvent},
        {as_content_block_delta, Variants::ContentBlockDelta, AWS::BedrockAgentCore::HarnessContentBlockDeltaEvent},
        {as_content_block_stop, Variants::ContentBlockStop, AWS::BedrockAgentCore::HarnessContentBlockStopEvent},
        {as_message_stop, Variants::MessageStop, AWS::BedrockAgentCore::HarnessMessageStopEvent},
        {as_metadata, Variants::Metadata, AWS::BedrockAgentCore::HarnessMetadataEvent},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentCore::InternalServerException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentCore::ValidationException},
        {as_runtime_client_error, Variants::RuntimeClientError, AWS::BedrockAgentCore::RuntimeClientError},
        {as_hook_event, Variants::HookEvent, AWS::BedrockAgentCore::HarnessHookEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indicates the start of a new message from the agent.
      class MessageStart
        getter value : AWS::BedrockAgentCore::HarnessMessageStartEvent

        def initialize(@value : AWS::BedrockAgentCore::HarnessMessageStartEvent)
        end

        include Readers
        override_variant_reader(as_message_start, AWS::BedrockAgentCore::HarnessMessageStartEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessMessageStartEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates the start of a new content block.
      class ContentBlockStart
        getter value : AWS::BedrockAgentCore::HarnessContentBlockStartEvent

        def initialize(@value : AWS::BedrockAgentCore::HarnessContentBlockStartEvent)
        end

        include Readers
        override_variant_reader(as_content_block_start, AWS::BedrockAgentCore::HarnessContentBlockStartEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessContentBlockStartEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A delta update to the current content block.
      class ContentBlockDelta
        getter value : AWS::BedrockAgentCore::HarnessContentBlockDeltaEvent

        def initialize(@value : AWS::BedrockAgentCore::HarnessContentBlockDeltaEvent)
        end

        include Readers
        override_variant_reader(as_content_block_delta, AWS::BedrockAgentCore::HarnessContentBlockDeltaEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessContentBlockDeltaEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates the end of the current content block.
      class ContentBlockStop
        getter value : AWS::BedrockAgentCore::HarnessContentBlockStopEvent

        def initialize(@value : AWS::BedrockAgentCore::HarnessContentBlockStopEvent)
        end

        include Readers
        override_variant_reader(as_content_block_stop, AWS::BedrockAgentCore::HarnessContentBlockStopEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessContentBlockStopEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates the end of the current message.
      class MessageStop
        getter value : AWS::BedrockAgentCore::HarnessMessageStopEvent

        def initialize(@value : AWS::BedrockAgentCore::HarnessMessageStopEvent)
        end

        include Readers
        override_variant_reader(as_message_stop, AWS::BedrockAgentCore::HarnessMessageStopEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessMessageStopEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Token usage and latency metrics for the invocation.
      class Metadata
        getter value : AWS::BedrockAgentCore::HarnessMetadataEvent

        def initialize(@value : AWS::BedrockAgentCore::HarnessMetadataEvent)
        end

        include Readers
        override_variant_reader(as_metadata, AWS::BedrockAgentCore::HarnessMetadataEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessMetadataEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InternalServerException
        getter value : AWS::BedrockAgentCore::InternalServerException

        def initialize(@value : AWS::BedrockAgentCore::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentCore::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ValidationException
        getter value : AWS::BedrockAgentCore::ValidationException

        def initialize(@value : AWS::BedrockAgentCore::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentCore::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An error returned by the runtime container during agent execution.
      class RuntimeClientError
        getter value : AWS::BedrockAgentCore::RuntimeClientError

        def initialize(@value : AWS::BedrockAgentCore::RuntimeClientError)
        end

        include Readers
        override_variant_reader(as_runtime_client_error, AWS::BedrockAgentCore::RuntimeClientError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::RuntimeClientError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A lifecycle hook event emitted when a configured hook runs.
      class HookEvent
        getter value : AWS::BedrockAgentCore::HarnessHookEvent

        def initialize(@value : AWS::BedrockAgentCore::HarnessHookEvent)
        end

        include Readers
        override_variant_reader(as_hook_event, AWS::BedrockAgentCore::HarnessHookEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::HarnessHookEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MessageStart | Variants::ContentBlockStart | Variants::ContentBlockDelta | Variants::ContentBlockStop | Variants::MessageStop | Variants::Metadata | Variants::InternalServerException | Variants::ValidationException | Variants::RuntimeClientError | Variants::HookEvent | Unknown

    define_variant_factories(
      {message_start, MessageStart, AWS::BedrockAgentCore::HarnessMessageStartEvent},
      {content_block_start, ContentBlockStart, AWS::BedrockAgentCore::HarnessContentBlockStartEvent},
      {content_block_delta, ContentBlockDelta, AWS::BedrockAgentCore::HarnessContentBlockDeltaEvent},
      {content_block_stop, ContentBlockStop, AWS::BedrockAgentCore::HarnessContentBlockStopEvent},
      {message_stop, MessageStop, AWS::BedrockAgentCore::HarnessMessageStopEvent},
      {metadata, Metadata, AWS::BedrockAgentCore::HarnessMetadataEvent},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentCore::InternalServerException},
      {validation_exception, ValidationException, AWS::BedrockAgentCore::ValidationException},
      {runtime_client_error, RuntimeClientError, AWS::BedrockAgentCore::RuntimeClientError},
      {hook_event, HookEvent, AWS::BedrockAgentCore::HarnessHookEvent},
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
                 when "messageStart"            then Variants::MessageStart.new(pull)
                 when "contentBlockStart"       then Variants::ContentBlockStart.new(pull)
                 when "contentBlockDelta"       then Variants::ContentBlockDelta.new(pull)
                 when "contentBlockStop"        then Variants::ContentBlockStop.new(pull)
                 when "messageStop"             then Variants::MessageStop.new(pull)
                 when "metadata"                then Variants::Metadata.new(pull)
                 when "internalServerException" then Variants::InternalServerException.new(pull)
                 when "validationException"     then Variants::ValidationException.new(pull)
                 when "runtimeClientError"      then Variants::RuntimeClientError.new(pull)
                 when "hookEvent"               then Variants::HookEvent.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvokeHarnessStreamOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvokeHarnessStreamOutput",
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
              in Variants::MessageStart            then "messageStart"
              in Variants::ContentBlockStart       then "contentBlockStart"
              in Variants::ContentBlockDelta       then "contentBlockDelta"
              in Variants::ContentBlockStop        then "contentBlockStop"
              in Variants::MessageStop             then "messageStop"
              in Variants::Metadata                then "metadata"
              in Variants::InternalServerException then "internalServerException"
              in Variants::ValidationException     then "validationException"
              in Variants::RuntimeClientError      then "runtimeClientError"
              in Variants::HookEvent               then "hookEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::InvokeHarnessStreamOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::InvokeHarnessStreamOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Request for the `InvokeWebSearch` operation.
  class InvokeWebSearchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the web search tool to invoke. The Amazon Web
    # Services-managed web search tool is `web-search.v1`.
    member web_search_id : ::String, "webSearchId", ignore_serialize: true, required: true, http: {location: :label, wire: "webSearchId"}

    # **Required.**
    # The text to search for.
    member search_query : ::String, "searchQuery", required: true

    # The maximum number of results to return. Defaults to 25.
    member max_results : ::Int32, "maxResults"

    # The filters to apply to the search results.
    member filters : AWS::BedrockAgentCore::WebSearchFilters, "filters"

    # `userLocation` may allow for Web Search results to be refined for that
    # location. This is done by supplying a `country`. The field is
    # optional.
    #
    # The value is checked against assigned ISO 3166-1 alpha-2 codes, so
    # unassigned and user-assigned codes such as `UK` and `XK`, empty or
    # whitespace-only values are rejected. An omitted value is treated as
    # absent. Without location, as a fallback Web Search may use your query
    # to localize results or default to `en_US`.
    member user_location : AWS::BedrockAgentCore::WebSearchUserLocation, "userLocation"

    define_shape_methods
  end

  # Response for the `InvokeWebSearch` operation.
  class InvokeWebSearchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The search results, in ranked order.
    member results : ::Array(AWS::BedrockAgentCore::WebSearchResult), "results", required: true

    define_shape_methods
  end

  # The elliptic curve of a JSON Web Key.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::JwkEllipticCurve, JwkEllipticCurve,
    {P256, "P-256", ""},
    {P384, "P-384", ""},
    {P521, "P-521", ""},
  )

  # The JSON Web Key type.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::JwkKeyType, JwkKeyType,
    {Ec, "EC", ""},
  )

  # Arguments for a key press action.
  class KeyPressArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key name to press (for example, `enter`, `tab`, `escape`).
    member key : ::String, "key", required: true

    # The number of times to press the key. Valid range: 1–100. Defaults
    # to 1.
    member presses : ::Int32, "presses"

    define_shape_methods
  end

  # The result of a key press action.
  class KeyPressResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    define_shape_methods
  end

  # Arguments for a key shortcut action.
  class KeyShortcutArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key combination to press (for example, `["ctrl", "s"]`). Maximum 5
    # keys.
    member keys : ::Array(::String), "keys", required: true

    define_shape_methods
  end

  # The result of a key shortcut action.
  class KeyShortcutResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    define_shape_methods
  end

  # Arguments for a key type action.
  class KeyTypeArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text string to type. Maximum length: 10,000 characters.
    member text : ::String, "text", required: true

    define_shape_methods
  end

  # The result of a key type action.
  class KeyTypeResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::LanguageRuntime, LanguageRuntime,
    {Nodejs, "nodejs", ""},
    {Deno, "deno", ""},
    {Python, "python", ""},
  )

  # Left expression of the event metadata filter.
  module LeftExpression
    module Readers
      define_variant_readers(
        {as_metadata_key, Variants::MetadataKey, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Key associated with the metadata in an event.
      class MetadataKey
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_metadata_key, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MetadataKey | Unknown

    define_variant_factories(
      {metadata_key, MetadataKey, ::String},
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
                 when "metadataKey" then Variants::MetadataKey.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LeftExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LeftExpression",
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
              in Variants::MetadataKey then "metadataKey"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::LeftExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::LeftExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::LeftExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::LeftExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::LeftExpression.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents different linked accounts that can be linked to an embedded
  # wallet. Supports email, SMS, JWT, and OAuth2 approaches.
  module LinkedAccount
    module Readers
      define_variant_readers(
        {as_email, Variants::Email, AWS::BedrockAgentCore::LinkedAccountEmail},
        {as_sms, Variants::Sms, AWS::BedrockAgentCore::LinkedAccountSms},
        {as_developer_jwt, Variants::DeveloperJwt, AWS::BedrockAgentCore::LinkedAccountDeveloperJwt},
        {as_o_auth2, Variants::OAuth2, AWS::BedrockAgentCore::LinkedAccountOAuth2::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Email-based linked account.
      class Email
        getter value : AWS::BedrockAgentCore::LinkedAccountEmail

        def initialize(@value : AWS::BedrockAgentCore::LinkedAccountEmail)
        end

        include Readers
        override_variant_reader(as_email, AWS::BedrockAgentCore::LinkedAccountEmail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::LinkedAccountEmail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # SMS-based linked account using phone number.
      class Sms
        getter value : AWS::BedrockAgentCore::LinkedAccountSms

        def initialize(@value : AWS::BedrockAgentCore::LinkedAccountSms)
        end

        include Readers
        override_variant_reader(as_sms, AWS::BedrockAgentCore::LinkedAccountSms)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::LinkedAccountSms.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Developer JWT linked account with key ID and subject.
      class DeveloperJwt
        getter value : AWS::BedrockAgentCore::LinkedAccountDeveloperJwt

        def initialize(@value : AWS::BedrockAgentCore::LinkedAccountDeveloperJwt)
        end

        include Readers
        override_variant_reader(as_developer_jwt, AWS::BedrockAgentCore::LinkedAccountDeveloperJwt)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::LinkedAccountDeveloperJwt.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # OAuth2 provider linked account (Google, Apple, X, Telegram, GitHub).
      class OAuth2
        getter value : AWS::BedrockAgentCore::LinkedAccountOAuth2::Type

        def initialize(@value : AWS::BedrockAgentCore::LinkedAccountOAuth2::Type)
        end

        include Readers
        override_variant_reader(as_o_auth2, AWS::BedrockAgentCore::LinkedAccountOAuth2::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::LinkedAccountOAuth2.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentCore::LinkedAccountOAuth2.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Email | Variants::Sms | Variants::DeveloperJwt | Variants::OAuth2 | Unknown

    define_variant_factories(
      {email, Email, AWS::BedrockAgentCore::LinkedAccountEmail},
      {sms, Sms, AWS::BedrockAgentCore::LinkedAccountSms},
      {developer_jwt, DeveloperJwt, AWS::BedrockAgentCore::LinkedAccountDeveloperJwt},
      {o_auth2, OAuth2, AWS::BedrockAgentCore::LinkedAccountOAuth2::Type},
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
                 when "email"        then Variants::Email.new(pull)
                 when "sms"          then Variants::Sms.new(pull)
                 when "developerJwt" then Variants::DeveloperJwt.new(pull)
                 when "oAuth2"       then Variants::OAuth2.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LinkedAccount",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LinkedAccount",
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
              in Variants::Email        then "email"
              in Variants::Sms          then "sms"
              in Variants::DeveloperJwt then "developerJwt"
              in Variants::OAuth2       then "oAuth2"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::LinkedAccount::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::LinkedAccount.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::LinkedAccount.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::LinkedAccount.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::LinkedAccount.to_json(__v, json) } }
        end
      end
    end
  end

  # Authentication method using JWT with key ID and subject claims.
  class LinkedAccountDeveloperJwt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key ID (kid) from the JWT header. Identifies which key was used to
    # sign the JWT.
    member kid : ::String, "kid", required: true

    # **Required.**
    # The subject (sub) claim from the JWT payload. Identifies the principal
    # that is the subject of the JWT.
    member sub : ::String, "sub", required: true

    define_shape_methods
  end

  # Linked account using an email address.
  class LinkedAccountEmail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address used for the linked account. Must be a valid email
    # format.
    member email_address : ::String, "emailAddress", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Authentication method using OAuth2 providers. Supports Google, Apple, X,
  # Telegram, and GitHub providers.
  module LinkedAccountOAuth2
    module Readers
      define_variant_readers(
        {as_google, Variants::Google, AWS::BedrockAgentCore::OAuth2Authentication},
        {as_apple, Variants::Apple, AWS::BedrockAgentCore::OAuth2Authentication},
        {as_x, Variants::X, AWS::BedrockAgentCore::OAuth2Authentication},
        {as_telegram, Variants::Telegram, AWS::BedrockAgentCore::OAuth2Authentication},
        {as_github, Variants::Github, AWS::BedrockAgentCore::OAuth2Authentication},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Google OAuth2 authentication.
      class Google
        getter value : AWS::BedrockAgentCore::OAuth2Authentication

        def initialize(@value : AWS::BedrockAgentCore::OAuth2Authentication)
        end

        include Readers
        override_variant_reader(as_google, AWS::BedrockAgentCore::OAuth2Authentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OAuth2Authentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Apple OAuth2 authentication.
      class Apple
        getter value : AWS::BedrockAgentCore::OAuth2Authentication

        def initialize(@value : AWS::BedrockAgentCore::OAuth2Authentication)
        end

        include Readers
        override_variant_reader(as_apple, AWS::BedrockAgentCore::OAuth2Authentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OAuth2Authentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # X (formerly Twitter) OAuth2 authentication.
      class X
        getter value : AWS::BedrockAgentCore::OAuth2Authentication

        def initialize(@value : AWS::BedrockAgentCore::OAuth2Authentication)
        end

        include Readers
        override_variant_reader(as_x, AWS::BedrockAgentCore::OAuth2Authentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OAuth2Authentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Telegram OAuth2 authentication.
      class Telegram
        getter value : AWS::BedrockAgentCore::OAuth2Authentication

        def initialize(@value : AWS::BedrockAgentCore::OAuth2Authentication)
        end

        include Readers
        override_variant_reader(as_telegram, AWS::BedrockAgentCore::OAuth2Authentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OAuth2Authentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # GitHub OAuth2 authentication.
      class Github
        getter value : AWS::BedrockAgentCore::OAuth2Authentication

        def initialize(@value : AWS::BedrockAgentCore::OAuth2Authentication)
        end

        include Readers
        override_variant_reader(as_github, AWS::BedrockAgentCore::OAuth2Authentication)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OAuth2Authentication.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Google | Variants::Apple | Variants::X | Variants::Telegram | Variants::Github | Unknown

    define_variant_factories(
      {google, Google, AWS::BedrockAgentCore::OAuth2Authentication},
      {apple, Apple, AWS::BedrockAgentCore::OAuth2Authentication},
      {x, X, AWS::BedrockAgentCore::OAuth2Authentication},
      {telegram, Telegram, AWS::BedrockAgentCore::OAuth2Authentication},
      {github, Github, AWS::BedrockAgentCore::OAuth2Authentication},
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
                 when "google"   then Variants::Google.new(pull)
                 when "apple"    then Variants::Apple.new(pull)
                 when "x"        then Variants::X.new(pull)
                 when "telegram" then Variants::Telegram.new(pull)
                 when "github"   then Variants::Github.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "LinkedAccountOAuth2",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "LinkedAccountOAuth2",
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
              in Variants::Google   then "google"
              in Variants::Apple    then "apple"
              in Variants::X        then "x"
              in Variants::Telegram then "telegram"
              in Variants::Github   then "github"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::LinkedAccountOAuth2::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::LinkedAccountOAuth2.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::LinkedAccountOAuth2.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::LinkedAccountOAuth2.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::LinkedAccountOAuth2.to_json(__v, json) } }
        end
      end
    end
  end

  # Linked account using a phone number in E.164 format.
  class LinkedAccountSms
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number in E.164 format (e.g., +1234567890).
    member phone_number : ::String, "phoneNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListABTestsRequest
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

    define_shape_methods
  end

  class ListABTestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of A/B test summaries.
    member ab_tests : ::Array(AWS::BedrockAgentCore::ABTestSummary), "abTests", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListActorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource for which to list
    # actors.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # The maximum number of results to return in a single call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListActorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of actor summaries.
    member actor_summaries : ::Array(AWS::BedrockAgentCore::ActorSummary), "actorSummaries", required: true

    # The token to use in a subsequent request to get the next set of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the results to Agent Insights for an application.
    member application_name : ::String, "applicationName", ignore_serialize: true, http: {location: :query, wire: "applicationName"}

    # Filters the results to Agent Insights produced by a batch evaluation.
    member batch_evaluation_id : ::String, "batchEvaluationId", ignore_serialize: true, http: {location: :query, wire: "batchEvaluationId"}

    # Filters the results by archive status.
    member archive_status : (AWS::BedrockAgentCore::AgentInsightArchiveStatus | ::String), "archiveStatus", converter: AWS::BedrockAgentCore::Converters::AgentInsightArchiveStatus, ignore_serialize: true, http: {location: :query, wire: "archiveStatus"}

    # The maximum number of Agent Insight summaries to return in one
    # response. If you don't specify a value, the operation returns up to 50
    # summaries.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to specify where to start paginating the results. This token
    # is returned in a previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAgentInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Agent Insight summaries.
    member agent_insights : ::Array(AWS::BedrockAgentCore::AgentInsightSummary), "agentInsights", required: true

    # A token to use to retrieve the next page of results. This value is
    # present only when additional results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_insights="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBatchEvaluationsRequest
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

    define_shape_methods
  end

  class ListBatchEvaluationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of batch evaluation summaries.
    member batch_evaluations : ::Array(AWS::BedrockAgentCore::BatchEvaluationSummary), "batchEvaluations", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBrowserSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the browser to list sessions for. If
    # specified, only sessions for this browser are returned. If not
    # specified, sessions for all browsers are returned.
    member browser_identifier : ::String, "browserIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "browserIdentifier"}

    # The maximum number of results to return in a single call. The default
    # value is 10. Valid values range from 1 to 100. To retrieve the
    # remaining results, make another call with the returned `nextToken`
    # value.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results. If not specified, Amazon Bedrock AgentCore returns the first
    # page of results.
    member next_token : ::String, "nextToken"

    # The status of the browser sessions to list. Valid values include
    # ACTIVE, STOPPING, and STOPPED. If not specified, sessions with any
    # status are returned.
    member status : (AWS::BedrockAgentCore::BrowserSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserSessionStatus

    define_shape_methods
  end

  class ListBrowserSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of browser sessions that match the specified criteria.
    member items : ::Array(AWS::BedrockAgentCore::BrowserSessionSummary), "items", required: true

    # The token to use in a subsequent `ListBrowserSessions` request to get
    # the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCodeInterpreterSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the code interpreter to list sessions for. If
    # specified, only sessions for this code interpreter are returned. If
    # not specified, sessions for all code interpreters are returned.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "codeInterpreterIdentifier"}

    # The maximum number of results to return in a single call. The default
    # value is 10. Valid values range from 1 to 100. To retrieve the
    # remaining results, make another call with the returned `nextToken`
    # value.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results. If not specified, Amazon Bedrock AgentCore returns the first
    # page of results.
    member next_token : ::String, "nextToken"

    # The status of the code interpreter sessions to list. Valid values
    # include ACTIVE, STOPPING, and STOPPED. If not specified, sessions with
    # any status are returned.
    member status : (AWS::BedrockAgentCore::CodeInterpreterSessionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::CodeInterpreterSessionStatus

    define_shape_methods
  end

  class ListCodeInterpreterSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of code interpreter sessions that match the specified
    # criteria.
    member items : ::Array(AWS::BedrockAgentCore::CodeInterpreterSessionSummary), "items", required: true

    # The token to use in a subsequent `ListCodeInterpreterSessions` request
    # to get the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDatasetGenerationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # The maximum number of results to return in the response. The default
    # is 20. If the total number of results is greater than this value, use
    # the token returned in the response in the `nextToken` field when
    # making another request to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDatasetGenerationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The dataset generations.
    member dataset_generations : ::Array(AWS::BedrockAgentCore::DatasetGenerationSummary), "datasetGenerations", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource for which to list
    # events.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The identifier of the session for which to list events.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The identifier of the actor for which to list events.
    member actor_id : ::String, "actorId", ignore_serialize: true, required: true, http: {location: :label, wire: "actorId"}

    # Specifies whether to include event payloads in the response. Set to
    # true to include payloads, or false to exclude them.
    member include_payloads : ::Bool, "includePayloads"

    # Filter criteria to apply when listing events.
    member filter : AWS::BedrockAgentCore::FilterInput, "filter"

    # The maximum number of results to return in a single call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of events that match the specified criteria.
    member events : ::Array(AWS::BedrockAgentCore::Event), "events", required: true

    # The token to use in a subsequent request to get the next set of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListMemoryExtractionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the memory to list extraction jobs for.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # The maximum number of results to return in a single call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults"

    # Filter criteria to apply when listing extraction jobs.
    member filter : AWS::BedrockAgentCore::ExtractionJobFilterInput, "filter"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMemoryExtractionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of extraction job metadata matching the specified criteria.
    member jobs : ::Array(AWS::BedrockAgentCore::ExtractionJobMetadata), "jobs", required: true

    # Token to retrieve the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMemoryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource for which to list
    # memory records.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # The exact namespace to filter memory records by. Returns all memory
    # records that matches the provided namespace. Either `namespace` or
    # `namespacePath` is required.
    member namespace : ::String, "namespace"

    # Use namespacePath for hierarchical retrievals. Return all memory
    # records where namespace falls under the same parent hierarchy. Either
    # `namespace` or `namespacePath` is required.
    member namespace_path : ::String, "namespacePath"

    # The memory strategy identifier to filter memory records by. If
    # specified, only memory records with this strategy ID are returned.
    member memory_strategy_id : ::String, "memoryStrategyId"

    # The maximum number of results to return in a single call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # A list of metadata filter expressions to scope the returned memory
    # records.
    member metadata_filters : ::Array(AWS::BedrockAgentCore::MemoryMetadataFilterExpression), "metadataFilters"

    define_shape_methods
  end

  class ListMemoryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of memory record summaries that match the specified criteria.
    member memory_record_summaries : ::Array(AWS::BedrockAgentCore::MemoryRecordSummary), "memoryRecordSummaries", required: true

    # The token to use in a subsequent request to get the next set of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_record_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Request structure for listing payment instruments.
  class ListPaymentInstrumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with the payment instruments.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns the payment instruments.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # The ID of the payment connector to filter by.
    member payment_connector_id : ::String, "paymentConnectorId"

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return in a single response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Response structure for listing payment instruments.
  class ListPaymentInstrumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of payment instrument summaries matching the request criteria.
    member payment_instruments : ::Array(AWS::BedrockAgentCore::PaymentInstrumentSummary), "paymentInstruments", required: true

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing payment sessions.
  class ListPaymentSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with the payment sessions.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager that owns the sessions.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    # Maximum number of results to return in a single response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  # Response structure for listing payment sessions.
  class ListPaymentSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of payment session summaries matching the request criteria.
    member payment_sessions : ::Array(AWS::BedrockAgentCore::PaymentSessionSummary), "paymentSessions", required: true

    # Token for pagination to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationsRequest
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

    # Optional filter to return only recommendations with the specified
    # status.
    member status_filter : (AWS::BedrockAgentCore::RecommendationStatus | ::String), "statusFilter", converter: AWS::BedrockAgentCore::Converters::RecommendationStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of recommendation summaries.
    member recommendation_summaries : ::Array(AWS::BedrockAgentCore::RecommendationSummary), "recommendationSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource for which to list
    # sessions.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # The identifier of the actor for which to list sessions.
    member actor_id : ::String, "actorId", ignore_serialize: true, required: true, http: {location: :label, wire: "actorId"}

    # The maximum number of results to return in a single call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # Filter criteria to apply when listing sessions.
    member filter : AWS::BedrockAgentCore::SessionFilter, "filter"

    define_shape_methods
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of session summaries that match the specified criteria.
    member session_summaries : ::Array(AWS::BedrockAgentCore::SessionSummary), "sessionSummaries", required: true

    # The token to use in a subsequent request to get the next set of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The configuration for a stream that provides a visual representation of
  # a browser session in Amazon Bedrock AgentCore. This stream enables
  # agents to observe the current state of the browser, including rendered
  # web pages, visual elements, and the results of interactions.
  class LiveViewStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint URL for the live view stream. This URL is used to
    # establish a connection to receive visual updates from the browser
    # session.
    member stream_endpoint : ::String, "streamEndpoint"

    define_shape_methods
  end

  # The MCP (Model Context Protocol) descriptor configuration for a registry
  # record. Contains the server definition and tools definition.
  class McpDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The MCP server definition that describes the server configuration.
    member server : AWS::BedrockAgentCore::ServerDefinition, "server", required: true

    # **Required.**
    # The MCP tools definition that describes the available tools.
    member tools : AWS::BedrockAgentCore::ToolsDefinition, "tools", required: true

    define_shape_methods
  end

  # Contains the content of a memory record.
  module MemoryContent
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
      # The text content of the memory record.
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
            "MemoryContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MemoryContent",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::MemoryContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::MemoryContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::MemoryContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::MemoryContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::MemoryContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains non-conversational, JSON-formatted content for an event
  # payload. JSON payloads are extracted into long-term memory.
  class MemoryJsonData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON content of the payload. Accepts any JSON value, including
    # objects, arrays, strings, numbers, booleans, and null. The maximum
    # size is 100 KB.
    member content : ::AWS::Document, "content", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Filters to apply to metadata associated with a memory. Specify the
  # metadata key and value in the `left` and `right` fields and use the
  # `operator` field to define the relationship to match.
  class MemoryMetadataFilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata key to evaluate.
    member left : AWS::BedrockAgentCore::MemoryRecordLeftExpression::Type, "left", converter: AWS::BedrockAgentCore::MemoryRecordLeftExpression, required: true

    # **Required.**
    # The relationship between the metadata key and value to match when
    # applying the metadata filter.
    member operator : (AWS::BedrockAgentCore::MemoryRecordOperatorType | ::String), "operator", converter: AWS::BedrockAgentCore::Converters::MemoryRecordOperatorType, required: true

    # The value to compare against. Required for all operators except EXISTS
    # and NOT_EXISTS.
    member right : AWS::BedrockAgentCore::MemoryRecordRightExpression::Type, "right", converter: AWS::BedrockAgentCore::MemoryRecordRightExpression

    define_shape_methods
  end

  # Contains information about a memory record in an AgentCore Memory
  # resource.
  class MemoryRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the memory record.
    member memory_record_id : ::String, "memoryRecordId", required: true

    # **Required.**
    # The content of the memory record.
    member content : AWS::BedrockAgentCore::MemoryContent::Type, "content", converter: AWS::BedrockAgentCore::MemoryContent, required: true

    # **Required.**
    # The identifier of the memory strategy associated with this record.
    member memory_strategy_id : ::String, "memoryStrategyId", required: true

    # **Required.**
    # The namespaces associated with this memory record. Namespaces help
    # organize and categorize memory records.
    member namespaces : ::Array(::String), "namespaces", required: true

    # **Required.**
    # The timestamp when the memory record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The timestamp based on which the memory record was ingested. This
    # reflects the time of the source content that the record was derived
    # from, which can differ from `createdAt`, the time the record itself
    # was written.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # A map of metadata key-value pairs associated with a memory record.
    member metadata : ::Hash(::String, AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type), "metadata", converter: AWS::BedrockAgentCore::MemoryRecordMetadataValue::JSONHashValueConverter

    # The timestamp at which the memory record expires and becomes eligible
    # for deletion. This value is set when a record expiry (long-term memory
    # time-to-live) applies to the record, either from the strategy the
    # record belongs to or from a record expiry provided on the batch
    # request that created or updated it. If the record has no expiry
    # configured, this value is not present and the record does not expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_record_id="
      @memory_record_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", memory_strategy_id="
      @memory_strategy_id.inspect(io)
      io << ", namespaces="
      @namespaces.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # Input structure to create a new memory record.
  class MemoryRecordCreateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A client-provided identifier for tracking this specific record
    # creation request.
    member request_identifier : ::String, "requestIdentifier", required: true

    # **Required.**
    # A list of namespace identifiers that categorize or group the memory
    # record.
    member namespaces : ::Array(::String), "namespaces", required: true

    # **Required.**
    # The content to be stored within the memory record.
    member content : AWS::BedrockAgentCore::MemoryContent::Type, "content", converter: AWS::BedrockAgentCore::MemoryContent, required: true

    # **Required.**
    # Time at which the memory record was created.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the memory strategy that defines how this memory record is
    # grouped.
    member memory_strategy_id : ::String, "memoryStrategyId"

    # Metadata key-value pairs to be stored with the memory record.
    member metadata : ::Hash(::String, AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type), "metadata", converter: AWS::BedrockAgentCore::MemoryRecordMetadataValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " request_identifier="
      @request_identifier.inspect(io)
      io << ", namespaces="
      @namespaces.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", memory_strategy_id="
      @memory_strategy_id.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  # Input structure to delete an existing memory record.
  class MemoryRecordDeleteInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the memory record to be deleted.
    member memory_record_id : ::String, "memoryRecordId", required: true

    # The namespace of the memory record being deleted. This value is used
    # for IAM condition key authorization.
    member namespace : ::String, "namespace"

    define_shape_methods
  end

  # The left-hand side of a memory record metadata filter expression.
  module MemoryRecordLeftExpression
    module Readers
      define_variant_readers(
        {as_metadata_key, Variants::MetadataKey, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The metadata key to filter on.
      class MetadataKey
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_metadata_key, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MetadataKey | Unknown

    define_variant_factories(
      {metadata_key, MetadataKey, ::String},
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
                 when "metadataKey" then Variants::MetadataKey.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MemoryRecordLeftExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MemoryRecordLeftExpression",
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
              in Variants::MetadataKey then "metadataKey"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::MemoryRecordLeftExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::MemoryRecordLeftExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::MemoryRecordLeftExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::MemoryRecordLeftExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::MemoryRecordLeftExpression.to_json(__v, json) } }
        end
      end
    end
  end

  # The value of a memory record metadata entry.
  module MemoryRecordMetadataValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
        {as_number_value, Variants::NumberValue, ::Float64},
        {as_date_time_value, Variants::DateTimeValue, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string value.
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

      # A list of string values.
      class StringListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A numeric value.
      class NumberValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_number_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # A timestamp value in ISO 8601 UTC format.
      class DateTimeValue
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_date_time_value, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::StringListValue | Variants::NumberValue | Variants::DateTimeValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {string_list_value, StringListValue, ::Array(::String)},
      {number_value, NumberValue, ::Float64},
      {date_time_value, DateTimeValue, ::Time},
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
                 when "stringValue"     then Variants::StringValue.new(pull)
                 when "stringListValue" then Variants::StringListValue.new(pull)
                 when "numberValue"     then Variants::NumberValue.new(pull)
                 when "dateTimeValue"   then Variants::DateTimeValue.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MemoryRecordMetadataValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MemoryRecordMetadataValue",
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
              in Variants::StringValue     then "stringValue"
              in Variants::StringListValue then "stringListValue"
              in Variants::NumberValue     then "numberValue"
              in Variants::DateTimeValue   then "dateTimeValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::MemoryRecordMetadataValue::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::MemoryRecordMetadataValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::MemoryRecordMetadataValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::MemoryRecordMetadataValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::MemoryRecordMetadataValue.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::MemoryRecordOperatorType, MemoryRecordOperatorType,
    {EqualsTo, "EQUALS_TO", ""},
    {Exists, "EXISTS", ""},
    {NotExists, "NOT_EXISTS", ""},
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
    {Contains, "CONTAINS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {GreaterThanOrEquals, "GREATER_THAN_OR_EQUALS", ""},
    {LessThan, "LESS_THAN", ""},
    {LessThanOrEquals, "LESS_THAN_OR_EQUALS", ""},
  )

  # Output information returned after processing a memory record operation.
  class MemoryRecordOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID associated to the memory record.
    member memory_record_id : ::String, "memoryRecordId", required: true

    # **Required.**
    # The status of the memory record operation (e.g., SUCCEEDED, FAILED).
    member status : (AWS::BedrockAgentCore::MemoryRecordStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::MemoryRecordStatus, required: true

    # The client-provided identifier that was used to track this record
    # operation.
    member request_identifier : ::String, "requestIdentifier"

    # The error code returned when the memory record operation fails.
    member error_code : ::Int32, "errorCode"

    # A human-readable error message describing why the memory record
    # operation failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The right-hand side of a memory record metadata filter expression.
  module MemoryRecordRightExpression
    module Readers
      define_variant_readers(
        {as_metadata_value, Variants::MetadataValue, AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The metadata value to compare against.
      class MetadataValue
        getter value : AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type

        def initialize(@value : AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type)
        end

        include Readers
        override_variant_reader(as_metadata_value, AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MemoryRecordMetadataValue.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentCore::MemoryRecordMetadataValue.to_json(value, json)
        end
      end
    end

    alias Type = Variants::MetadataValue | Unknown

    define_variant_factories(
      {metadata_value, MetadataValue, AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type},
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
                 when "metadataValue" then Variants::MetadataValue.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MemoryRecordRightExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MemoryRecordRightExpression",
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
              in Variants::MetadataValue then "metadataValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::MemoryRecordRightExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::MemoryRecordRightExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::MemoryRecordRightExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::MemoryRecordRightExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::MemoryRecordRightExpression.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::MemoryRecordStatus, MemoryRecordStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Contains summary information about a memory record.
  class MemoryRecordSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the memory record.
    member memory_record_id : ::String, "memoryRecordId", required: true

    # **Required.**
    # The content of the memory record.
    member content : AWS::BedrockAgentCore::MemoryContent::Type, "content", converter: AWS::BedrockAgentCore::MemoryContent, required: true

    # **Required.**
    # The identifier of the memory strategy associated with this record.
    member memory_strategy_id : ::String, "memoryStrategyId", required: true

    # **Required.**
    # The namespaces associated with this memory record.
    member namespaces : ::Array(::String), "namespaces", required: true

    # **Required.**
    # The timestamp when the memory record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The relevance score of the memory record when returned as part of a
    # search result. Higher values indicate greater relevance to the search
    # query.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # The timestamp based on which the memory record was ingested. This
    # reflects the time of the source content that the record was derived
    # from, which can differ from `createdAt`, the time the record itself
    # was written.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # A map of metadata key-value pairs associated with a memory record.
    member metadata : ::Hash(::String, AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type), "metadata", converter: AWS::BedrockAgentCore::MemoryRecordMetadataValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_record_id="
      @memory_record_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", memory_strategy_id="
      @memory_strategy_id.inspect(io)
      io << ", namespaces="
      @namespaces.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", score="
      @score.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  # Input structure to update an existing memory record.
  class MemoryRecordUpdateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the memory record to be updated.
    member memory_record_id : ::String, "memoryRecordId", required: true

    # **Required.**
    # Time at which the memory record was updated
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The content to be stored within the memory record.
    member content : AWS::BedrockAgentCore::MemoryContent::Type, "content", converter: AWS::BedrockAgentCore::MemoryContent

    # The updated list of namespace identifiers for categorizing the memory
    # record.
    member namespaces : ::Array(::String), "namespaces"

    # The namespaces of the source memory record being updated. This value
    # is used for IAM condition key authorization.
    member source_namespaces : ::Array(::String), "sourceNamespaces"

    # The updated ID of the memory strategy that defines how this memory
    # record is grouped.
    member memory_strategy_id : ::String, "memoryStrategyId"

    # Metadata key-value pairs to be stored with the memory record.
    member metadata : ::Hash(::String, AWS::BedrockAgentCore::MemoryRecordMetadataValue::Type), "metadata", converter: AWS::BedrockAgentCore::MemoryRecordMetadataValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_record_id="
      @memory_record_id.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", namespaces="
      @namespaces.inspect(io)
      io << ", source_namespaces="
      @source_namespaces.inspect(io)
      io << ", memory_strategy_id="
      @memory_strategy_id.inspect(io)
      io << ", metadata="
      @metadata.inspect(io)
      io << ">"
    end
  end

  # The merchant (payee) that receives a payment.
  class Merchant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the merchant. The buyer approval widget shows it to the
    # buyer.
    member name : ::String, "name", required: true

    # The website URL of the merchant. The buyer approval widget shows it so
    # that the buyer can confirm who they are paying.
    member website : ::String, "website"

    define_shape_methods
  end

  # Metadata information associated with this message.
  class MessageMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the event associated with this message.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The position of this message within that event’s ordered list of
    # messages.
    member message_index : ::Int32, "messageIndex", required: true

    define_shape_methods
  end

  # Value associated with the `eventMetadata` key.
  module MetadataValue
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
      # Value associated with the `eventMetadata` key.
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
            "MetadataValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MetadataValue",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::MetadataValue::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::MetadataValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::MetadataValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::MetadataValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::MetadataValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The mouse button to use for a browser mouse action.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::MouseButton, MouseButton,
    {Left, "LEFT", ""},
    {Right, "RIGHT", ""},
    {Middle, "MIDDLE", ""},
  )

  # Arguments for a mouse click action.
  class MouseClickArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The X coordinate on screen where the click occurs.
    member x : ::Int32, "x", required: true

    # **Required.**
    # The Y coordinate on screen where the click occurs.
    member y : ::Int32, "y", required: true

    # The mouse button to use. Defaults to `LEFT`.
    member button : (AWS::BedrockAgentCore::MouseButton | ::String), "button", converter: AWS::BedrockAgentCore::Converters::MouseButton

    # The number of clicks to perform. Valid range: 1–10. Defaults to 1.
    member click_count : ::Int32, "clickCount"

    define_shape_methods
  end

  # The result of a mouse click action.
  class MouseClickResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    define_shape_methods
  end

  # Arguments for a mouse drag action.
  class MouseDragArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ending X coordinate for the drag.
    member end_x : ::Int32, "endX", required: true

    # **Required.**
    # The ending Y coordinate for the drag.
    member end_y : ::Int32, "endY", required: true

    # **Required.**
    # The starting X coordinate for the drag.
    member start_x : ::Int32, "startX", required: true

    # **Required.**
    # The starting Y coordinate for the drag.
    member start_y : ::Int32, "startY", required: true

    # The mouse button to use for the drag. Defaults to `LEFT`.
    member button : (AWS::BedrockAgentCore::MouseButton | ::String), "button", converter: AWS::BedrockAgentCore::Converters::MouseButton

    define_shape_methods
  end

  # The result of a mouse drag action.
  class MouseDragResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    define_shape_methods
  end

  # Arguments for a mouse move action.
  class MouseMoveArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target X coordinate on screen.
    member x : ::Int32, "x", required: true

    # **Required.**
    # The target Y coordinate on screen.
    member y : ::Int32, "y", required: true

    define_shape_methods
  end

  # The result of a mouse move action.
  class MouseMoveResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    define_shape_methods
  end

  # Arguments for a mouse scroll action.
  class MouseScrollArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The X coordinate on screen where the scroll occurs.
    member x : ::Int32, "x", required: true

    # **Required.**
    # The Y coordinate on screen where the scroll occurs.
    member y : ::Int32, "y", required: true

    # The horizontal scroll delta. Valid range: -1000 to 1000.
    member delta_x : ::Int32, "deltaX"

    # The vertical scroll delta. Valid range: -1000 to 1000. Negative values
    # scroll down.
    member delta_y : ::Int32, "deltaY"

    define_shape_methods
  end

  # The result of a mouse scroll action.
  class MouseScrollResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    define_shape_methods
  end

  # Contains the payment challenge from a 402 Payment Required response.
  # Forward the raw `WWW-Authenticate: Payment` header value verbatim. In
  # response, you receive a payment credential that satisfies the challenge.
  # Provide exactly one challenge per request.
  class MppPaymentInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The MPP protocol version, for example "1" or "2".
    member version : ::String, "version", required: true

    # **Required.**
    # The raw `WWW-Authenticate: Payment` header value from the 402
    # response, passed verbatim. Provide exactly one entry. The service uses
    # this value to generate the payment credential.
    member www_authenticate_headers : ::Array(::String), "wwwAuthenticateHeaders", required: true

    # Authorizes the service to sign a payment whose blockchain network
    # (gas) fees are charged to your wallet, on top of the payment amount.
    #
    # The challenge indicates who sponsors the network fees. When the
    # challenge does not sponsor them, the service signs the payment only if
    # this field is `true`. Otherwise it returns a validation error, so you
    # can decide whether to pay the fees or obtain a challenge that sponsors
    # them.
    #
    # Optional. When omitted or `false`, you decline to pay network fees.
    # This field has no effect on challenges that already sponsor the fees.
    member buyer_pays_gas_fees : ::Bool, "buyerPaysGasFees"

    define_shape_methods
  end

  # Contains the payment credential, ready to retry the request.
  class MppPaymentOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The MPP protocol version, for example "1" or "2".
    member version : ::String, "version", required: true

    # **Required.**
    # The id of the challenge that was paid, echoed from the input challenge
    # so you can correlate the result without decoding the credential.
    member selected_payment_id : ::String, "selectedPaymentId", required: true

    # **Required.**
    # Ready-to-send value for the `Authorization` header, in the form
    # "Payment <base64url-token>". Attach this header and retry the original
    # request. To inspect the full credential, base64url-decode the token.
    member payment_credential : ::String, "paymentCredential", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " version="
      @version.inspect(io)
      io << ", selected_payment_id="
      @selected_payment_id.inspect(io)
      io << ", payment_credential="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # OAuth2 authentication information for third-party providers.
  class OAuth2Authentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subject (sub) claim from the OAuth2 provider. Uniquely identifies
    # the user at the provider.
    member sub : ::String, "sub", required: true

    # The email address from the OAuth2 provider.
    member email_address : ::String, "emailAddress"

    # The user's name from the OAuth2 provider.
    member name : ::String, "name"

    # The username from the OAuth2 provider.
    member username : ::String, "username"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sub="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for an OAuth 2.0 credential provider used to authenticate
  # tool calls.
  class OAuthCredentialProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the OAuth 2.0 credential provider in AgentCore Identity.
    member provider_arn : ::String, "providerArn", required: true

    # **Required.**
    # The OAuth 2.0 scopes to request when obtaining an access token.
    member scopes : ::Array(::String), "scopes", required: true

    # Additional custom parameters to include in the OAuth 2.0 token
    # request.
    member custom_parameters : ::Hash(::String, ::String), "customParameters"

    # The OAuth 2.0 grant type to use for authentication.
    member grant_type : (AWS::BedrockAgentCore::OAuthGrantType | ::String), "grantType", default: AWS::BedrockAgentCore::OAuthGrantType::ClientCredentials, converter: AWS::BedrockAgentCore::Converters::OAuthGrantType

    # The default return URL for the OAuth 2.0 authorization flow.
    member default_return_url : ::String, "defaultReturnUrl"

    # Scope discovery is not supported for outbound authentication from a
    # harness to an AgentCore Gateway.
    member enable_scope_discovery : ::Bool, "enableScopeDiscovery"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider_arn="
      @provider_arn.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", custom_parameters="
      io << "[REDACTED]"
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", default_return_url="
      @default_return_url.inspect(io)
      io << ", enable_scope_discovery="
      @enable_scope_discovery.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::OAuthGrantType, OAuthGrantType,
    {ClientCredentials, "CLIENT_CREDENTIALS", ""},
    {AuthorizationCode, "AUTHORIZATION_CODE", ""},
    {TokenExchange, "TOKEN_EXCHANGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::Oauth2FlowType, Oauth2FlowType,
    {UserFederation, "USER_FEDERATION", ""},
    {M2M, "M2M", ""},
    {OnBehalfOfTokenExchange, "ON_BEHALF_OF_TOKEN_EXCHANGE", ""},
  )

  # A reference to an existing online evaluation configuration to use as the
  # data source for batch evaluation.
  class OnlineEvaluationConfigSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the online evaluation configuration
    # to use as the session source.
    member online_evaluation_config_arn : ::String, "onlineEvaluationConfigArn", required: true

    # Optional session filter configuration to narrow down which sessions
    # from the online evaluation configuration to include.
    member time_range : AWS::BedrockAgentCore::SessionFilterConfig, "timeRange"

    define_shape_methods
  end

  # An online evaluation source for a dataset generation.
  class OnlineEvaluationSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the online evaluation configuration.
    member online_evaluation_config_arn : ::String, "onlineEvaluationConfigArn", required: true

    # The start of the time window to read sessions from. The default is 7
    # days before `endTime`.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The end of the time window to read sessions from. The default is the
    # time the generation starts.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the configuration for reusing agent traces from an online
  # evaluation configuration for recommendation analysis. Because online
  # evaluation is a continuous stream, a time range specifies which
  # evaluated sessions the recommendation includes.
  class OnlineEvaluationTraceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the online evaluation configuration to reuse sessions from.
    member online_evaluation_config_arn : ::String, "onlineEvaluationConfigArn", required: true

    # **Required.**
    # The start time of the time range. Only sessions evaluated at or after
    # this timestamp are included.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The end time of the time range. Only sessions evaluated before this
    # timestamp are included.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::OperatorType, OperatorType,
    {EqualsTo, "EQUALS_TO", ""},
    {Exists, "EXISTS", ""},
    {NotExists, "NOT_EXISTS", ""},
  )

  # Output destination configuration.
  module OutputConfig
    module Readers
      define_variant_readers(
        {as_cloud_watch_config, Variants::CloudWatchConfig, AWS::BedrockAgentCore::CloudWatchOutputConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The CloudWatch Logs configuration for writing evaluation results.
      class CloudWatchConfig
        getter value : AWS::BedrockAgentCore::CloudWatchOutputConfig

        def initialize(@value : AWS::BedrockAgentCore::CloudWatchOutputConfig)
        end

        include Readers
        override_variant_reader(as_cloud_watch_config, AWS::BedrockAgentCore::CloudWatchOutputConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CloudWatchOutputConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CloudWatchConfig | Unknown

    define_variant_factories(
      {cloud_watch_config, CloudWatchConfig, AWS::BedrockAgentCore::CloudWatchOutputConfig},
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
                 when "cloudWatchConfig" then Variants::CloudWatchConfig.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutputConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutputConfig",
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
              in Variants::CloudWatchConfig then "cloudWatchConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::OutputConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::OutputConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::OutputConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::OutputConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::OutputConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # PayPal API environment. LIVE for production (api-m.paypal.com), SANDBOX
  # for test (api-m.sandbox.paypal.com).
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PayPalEnvironmentType, PayPalEnvironmentType,
    {Live, "LIVE", ""},
    {Sandbox, "SANDBOX", ""},
  )

  # PayPal token request parameters. This structure has no members. Set it
  # to request a short-lived PayPal OAuth 2.0 access token, which the
  # service creates from the client ID and client secret that the payment
  # credential provider stores.
  class PayPalTokenRequestInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # PayPal token response, containing a short-lived OAuth 2.0 access token
  # and the PayPal environment that the token is valid in.
  class PayPalTokenResponseOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A short-lived PayPal OAuth 2.0 access token, created from the client
    # ID and client secret that the payment credential provider stores. Send
    # it in the `Authorization` header of PayPal API requests as a bearer
    # token.
    member bearer_token : ::String, "bearerToken", required: true

    # The time when the access token expires, as a Unix timestamp in
    # seconds.
    member token_expiry : ::Int64, "tokenExpiry"

    # The OAuth 2.0 scopes granted to the access token, separated by spaces.
    # Returned when PayPal provides them.
    member scope : ::String, "scope"

    # The PayPal environment that the access token is valid in. Use the
    # token only with that environment's API. Valid values:
    #
    # - `LIVE` - The PayPal live environment (`https://api-m.paypal.com`).
    # - `SANDBOX` - The PayPal sandbox environment
    #   (`https://api-m.sandbox.paypal.com`).
    member environment : (AWS::BedrockAgentCore::PayPalEnvironmentType | ::String), "environment", converter: AWS::BedrockAgentCore::Converters::PayPalEnvironmentType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bearer_token="
      io << "[REDACTED]"
      io << ", token_expiry="
      @token_expiry.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ", environment="
      @environment.inspect(io)
      io << ">"
    end
  end

  # Contains the payload content for an event.
  module PayloadType
    module Readers
      define_variant_readers(
        {as_conversational, Variants::Conversational, AWS::BedrockAgentCore::Conversational},
        {as_blob, Variants::Blob, ::AWS::Document},
        {as_json, Variants::Json, AWS::BedrockAgentCore::MemoryJsonData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The conversational content of the payload.
      class Conversational
        getter value : AWS::BedrockAgentCore::Conversational

        def initialize(@value : AWS::BedrockAgentCore::Conversational)
        end

        include Readers
        override_variant_reader(as_conversational, AWS::BedrockAgentCore::Conversational)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::Conversational.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The binary content of the payload.
      class Blob
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_blob, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The JSON content of the payload. Use this type to store
      # non-conversational, JSON-formatted data, such as behavioral events,
      # activity logs, or system events.
      class Json
        getter value : AWS::BedrockAgentCore::MemoryJsonData

        def initialize(@value : AWS::BedrockAgentCore::MemoryJsonData)
        end

        include Readers
        override_variant_reader(as_json, AWS::BedrockAgentCore::MemoryJsonData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MemoryJsonData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Conversational | Variants::Blob | Variants::Json | Unknown

    define_variant_factories(
      {conversational, Conversational, AWS::BedrockAgentCore::Conversational},
      {blob, Blob, ::AWS::Document},
      {json, Json, AWS::BedrockAgentCore::MemoryJsonData},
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
                 when "conversational" then Variants::Conversational.new(pull)
                 when "blob"           then Variants::Blob.new(pull)
                 when "json"           then Variants::Json.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PayloadType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PayloadType",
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
              in Variants::Conversational then "conversational"
              in Variants::Blob           then "blob"
              in Variants::Json           then "json"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::PayloadType::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::PayloadType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::PayloadType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::PayloadType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::PayloadType.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentHttpMethodType, PaymentHttpMethodType,
    {Get, "GET", ""},
    {Post, "POST", ""},
    {Put, "PUT", ""},
    {Delete, "DELETE", ""},
    {Patch, "PATCH", ""},
  )

  # The payment input details, which vary by payment type.
  module PaymentInput
    module Readers
      define_variant_readers(
        {as_crypto_x402, Variants::CryptoX402, AWS::BedrockAgentCore::CryptoX402PaymentInput},
        {as_mpp, Variants::Mpp, AWS::BedrockAgentCore::MppPaymentInput},
        {as_aws_billing_x402, Variants::AwsBillingX402, AWS::BedrockAgentCore::AwsBillingX402PaymentInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Input for a crypto X402 payment.
      class CryptoX402
        getter value : AWS::BedrockAgentCore::CryptoX402PaymentInput

        def initialize(@value : AWS::BedrockAgentCore::CryptoX402PaymentInput)
        end

        include Readers
        override_variant_reader(as_crypto_x402, AWS::BedrockAgentCore::CryptoX402PaymentInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CryptoX402PaymentInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Mpp
        getter value : AWS::BedrockAgentCore::MppPaymentInput

        def initialize(@value : AWS::BedrockAgentCore::MppPaymentInput)
        end

        include Readers
        override_variant_reader(as_mpp, AWS::BedrockAgentCore::MppPaymentInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MppPaymentInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input for an Amazon Web Services Billing x402 payment, which pays an
      # Amazon Web Services Marketplace seller's quote and charges it to the
      # Amazon Web Services account that owns the payment manager.
      class AwsBillingX402
        getter value : AWS::BedrockAgentCore::AwsBillingX402PaymentInput

        def initialize(@value : AWS::BedrockAgentCore::AwsBillingX402PaymentInput)
        end

        include Readers
        override_variant_reader(as_aws_billing_x402, AWS::BedrockAgentCore::AwsBillingX402PaymentInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::AwsBillingX402PaymentInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CryptoX402 | Variants::Mpp | Variants::AwsBillingX402 | Unknown

    define_variant_factories(
      {crypto_x402, CryptoX402, AWS::BedrockAgentCore::CryptoX402PaymentInput},
      {mpp, Mpp, AWS::BedrockAgentCore::MppPaymentInput},
      {aws_billing_x402, AwsBillingX402, AWS::BedrockAgentCore::AwsBillingX402PaymentInput},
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
                 when "cryptoX402"     then Variants::CryptoX402.new(pull)
                 when "mpp"            then Variants::Mpp.new(pull)
                 when "awsBillingX402" then Variants::AwsBillingX402.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PaymentInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PaymentInput",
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
              in Variants::CryptoX402     then "cryptoX402"
              in Variants::Mpp            then "mpp"
              in Variants::AwsBillingX402 then "awsBillingX402"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::PaymentInput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::PaymentInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::PaymentInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::PaymentInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::PaymentInput.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a payment instrument.
  class PaymentInstrument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this payment instrument.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    # **Required.**
    # The ARN of the payment manager that owns this payment instrument.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment connector associated with this instrument.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The user ID associated with this payment instrument.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The type of payment instrument (e.g., EMBEDDED_CRYPTO_WALLET).
    member payment_instrument_type : (AWS::BedrockAgentCore::PaymentInstrumentType | ::String), "paymentInstrumentType", converter: AWS::BedrockAgentCore::Converters::PaymentInstrumentType, required: true

    # **Required.**
    # The details specific to the payment instrument type.
    member payment_instrument_details : AWS::BedrockAgentCore::PaymentInstrumentDetails::Type, "paymentInstrumentDetails", converter: AWS::BedrockAgentCore::PaymentInstrumentDetails, required: true

    # **Required.**
    # The timestamp when this payment instrument was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of this payment instrument.
    member status : (AWS::BedrockAgentCore::PaymentInstrumentStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::PaymentInstrumentStatus, required: true

    # **Required.**
    # The timestamp when this payment instrument was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_instrument_id="
      @payment_instrument_id.inspect(io)
      io << ", payment_manager_arn="
      @payment_manager_arn.inspect(io)
      io << ", payment_connector_id="
      @payment_connector_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", payment_instrument_type="
      @payment_instrument_type.inspect(io)
      io << ", payment_instrument_details="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Details specific to the instrument type.
  module PaymentInstrumentDetails
    module Readers
      define_variant_readers(
        {as_embedded_crypto_wallet, Variants::EmbeddedCryptoWallet, AWS::BedrockAgentCore::EmbeddedCryptoWallet},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Embedded crypto wallet managed directly by end user.
      class EmbeddedCryptoWallet
        getter value : AWS::BedrockAgentCore::EmbeddedCryptoWallet

        def initialize(@value : AWS::BedrockAgentCore::EmbeddedCryptoWallet)
        end

        include Readers
        override_variant_reader(as_embedded_crypto_wallet, AWS::BedrockAgentCore::EmbeddedCryptoWallet)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::EmbeddedCryptoWallet.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EmbeddedCryptoWallet | Unknown

    define_variant_factories(
      {embedded_crypto_wallet, EmbeddedCryptoWallet, AWS::BedrockAgentCore::EmbeddedCryptoWallet},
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
                 when "embeddedCryptoWallet" then Variants::EmbeddedCryptoWallet.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PaymentInstrumentDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PaymentInstrumentDetails",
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
              in Variants::EmbeddedCryptoWallet then "embeddedCryptoWallet"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::PaymentInstrumentDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::PaymentInstrumentDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::PaymentInstrumentDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::PaymentInstrumentDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::PaymentInstrumentDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The status of a payment instrument.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentInstrumentStatus, PaymentInstrumentStatus,
    {Initiated, "INITIATED", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
    {Deleted, "DELETED", ""},
    {Blocked, "BLOCKED", ""},
  )

  # Summary of a payment instrument for list operations.
  class PaymentInstrumentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this payment instrument.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    # **Required.**
    # The ARN of the payment manager that owns this payment instrument.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment connector associated with this instrument.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The user ID associated with this payment instrument.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The type of payment instrument (e.g., EMBEDDED_CRYPTO_WALLET).
    member payment_instrument_type : (AWS::BedrockAgentCore::PaymentInstrumentType | ::String), "paymentInstrumentType", converter: AWS::BedrockAgentCore::Converters::PaymentInstrumentType, required: true

    # **Required.**
    # The current status of this payment instrument.
    member status : (AWS::BedrockAgentCore::PaymentInstrumentStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::PaymentInstrumentStatus, required: true

    # **Required.**
    # The timestamp when this payment instrument was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when this payment instrument was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The type of payment instrument.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentInstrumentType, PaymentInstrumentType,
    {EmbeddedCryptoWallet, "EMBEDDED_CRYPTO_WALLET", ""},
  )

  # A payment intent, which represents a buyer's intention to pay a
  # merchant.
  class PaymentIntent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the payment intent.
    member payment_intent_id : ::String, "paymentIntentId", required: true

    # **Required.**
    # The ARN of the payment manager that owns this payment intent.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The version of the payment intent that this response represents. Buyer
    # approval applies to a specific version.
    member version : ::Int32, "version", required: true

    # **Required.**
    # The buyer approval status of the current version of the payment
    # intent. Valid values:
    #
    # - `BUYER_APPROVAL_REQUIRED` - The buyer hasn't started approving the
    #   current version of the payment intent.
    # - `BUYER_APPROVAL_IN_PROGRESS` - The buyer opened the buyer approval
    #   URL and hasn't decided yet.
    # - `BUYER_APPROVAL_CONFIRMED` - The buyer approved the current version
    #   of the payment intent.
    # - `BUYER_APPROVAL_REJECTED` - The buyer declined the current version
    #   of the payment intent.
    # - `BUYER_APPROVAL_EXPIRED` - The buyer approval expired before the
    #   buyer decided.
    member buyer_approval_status : (AWS::BedrockAgentCore::BuyerApprovalStatus | ::String), "buyerApprovalStatus", converter: AWS::BedrockAgentCore::Converters::BuyerApprovalStatus, required: true

    # **Required.**
    # The ID of the payment connector that you specified when you created
    # the payment intent.
    member payment_connector_id : ::String, "paymentConnectorId", required: true

    # **Required.**
    # The checkout details for this payment intent.
    member checkout_details : AWS::BedrockAgentCore::PaymentIntentCheckoutDetails, "checkoutDetails", required: true

    # **Required.**
    # The status of the payment intent. Valid values:
    #
    # - `CREATED` - The payment intent was created.
    # - `INITIATED` - The payment intent was initiated with the payment
    #   provider.
    # - `AUTHORIZED` - The funds are authorized (held) but not yet captured.
    #   Applies to the `FUTURE` capture strategy.
    # - `PARTIALLY_CAPTURED` - Part of the authorized funds was captured,
    #   and more captures can follow. For the `SETUP` capture strategy, part
    #   of the total amount was charged off-session, and more charges can
    #   follow until the total amount is reached.
    # - `CAPTURED` - The funds were captured.
    # - `FAILED` - The payment failed, for example because it was declined,
    #   the authorization expired, or a terminal error occurred.
    # - `CANCELLED` - The payment intent was cancelled before authorization,
    #   or its authorization was voided.
    # - `SAVE_PENDING` - For the `SETUP` capture strategy, the Stripe-hosted
    #   setup Checkout Session was created and is waiting for the buyer to
    #   save a payment method.
    # - `SAVED` - For the `SETUP` capture strategy, a payment method was
    #   saved and can be charged off-session.
    # - `SAVE_FAILED` - For the `SETUP` capture strategy, the buyer
    #   abandoned or failed to save a payment method. This status is
    #   terminal.
    # - `REAUTH_REQUIRED` - For the `SETUP` capture strategy, the first
    #   off-session charge requires the buyer to authenticate again. This
    #   status is terminal. A later charge that requires authentication
    #   fails without changing a `PARTIALLY_CAPTURED` payment intent.
    # - `PAYMENT_DECLINED` - For the `SETUP` capture strategy, the first
    #   off-session charge against the saved payment method was declined.
    #   This status is terminal. A later declined charge fails without
    #   changing a `PARTIALLY_CAPTURED` payment intent.
    member status : (AWS::BedrockAgentCore::PaymentIntentStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::PaymentIntentStatus, required: true

    # **Required.**
    # The time when the payment intent was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time when the payment intent was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # When the funds are captured. You set it when you create the payment
    # intent. Valid values:
    #
    # - `INSTANT` - Captures the funds when the payment intent is
    #   authorized.
    # - `FUTURE` - Holds the funds when the payment intent is authorized, so
    #   that you can capture them later with `CapturePaymentIntent`.
    # - `SETUP` - Saves a payment method without charging it. The service
    #   starts a Stripe-hosted Checkout Session in setup mode. Later
    #   `CapturePaymentIntent` calls charge the saved payment method
    #   off-session, one or more times, until the charges reach the total
    #   amount. Use it with the `UPTO` amount mode. Supported for Stripe
    #   payment connectors only.
    member capture_strategy : (AWS::BedrockAgentCore::CaptureStrategy | ::String), "captureStrategy", converter: AWS::BedrockAgentCore::Converters::CaptureStrategy

    # The amount held at authorization, for the `FUTURE` capture strategy.
    # It is normally equal to `checkoutDetails.totalAmount`.
    member authorized_amount : AWS::BedrockAgentCore::PaymentIntentAmount, "authorizedAmount"

    # The total amount captured across all captures.
    member captured_amount : AWS::BedrockAgentCore::PaymentIntentAmount, "capturedAmount"

    # The payment provider's reference for the payment session that
    # `InitiatePaymentIntent` created.
    member partner_intent_reference : ::String, "partnerIntentReference"

    # The payment provider's authorization reference, such as the Stripe
    # PaymentIntent ID, the PayPal authorization ID, or the Amazon Pay
    # charge ID. It is used to capture or cancel the payment intent.
    member partner_authorization_reference : ::String, "partnerAuthorizationReference"

    # The captures of this payment intent, returned by `GetPaymentIntent`.
    # The list is empty until the first capture.
    member captures : ::Array(AWS::BedrockAgentCore::Capture), "captures"

    define_shape_methods
  end

  # A monetary amount and its currency, for a payment intent or a capture.
  class PaymentIntentAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The numeric value of the amount.
    member value : ::String, "value", required: true

    # **Required.**
    # The currency of the amount. Valid values:
    #
    # - `USD` - US dollar.
    # - `EUR` - Euro.
    member currency : (AWS::BedrockAgentCore::PaymentIntentCurrency | ::String), "currency", converter: AWS::BedrockAgentCore::Converters::PaymentIntentCurrency, required: true

    define_shape_methods
  end

  # The parts of a payment intent's total that aren't line items. Each
  # amount is optional, must be zero or more, and must be in the same
  # currency as `totalAmount`.
  class PaymentIntentAmountBreakdown
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The shipping charge for the order.
    member shipping : AWS::BedrockAgentCore::PaymentIntentAmount, "shipping"

    # The tax charged on the order.
    member tax : AWS::BedrockAgentCore::PaymentIntentAmount, "tax"

    # The discount applied to the order, as a positive amount that is
    # subtracted from the total.
    member discount : AWS::BedrockAgentCore::PaymentIntentAmount, "discount"

    define_shape_methods
  end

  # The checkout details for a payment intent.
  class PaymentIntentCheckoutDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The total amount of this payment intent.
    member total_amount : AWS::BedrockAgentCore::PaymentIntentAmount, "totalAmount", required: true

    # **Required.**
    # The merchant (payee) that receives this payment. The service records
    # the merchant when the buyer approves the payment intent, so the agent
    # doesn't provide it at authorization.
    member merchant : AWS::BedrockAgentCore::Merchant, "merchant", required: true

    # The line items in this payment intent. When you provide line items,
    # the sum of `amount` × `quantity` across them, plus
    # `amountBreakdown.shipping` and `amountBreakdown.tax`, minus
    # `amountBreakdown.discount`, must equal `totalAmount`. For a payment
    # intent that uses the `UPTO` amount mode, where `totalAmount` is a
    # maximum, the sum must not exceed it.
    member line_items : ::Array(AWS::BedrockAgentCore::PaymentLineItem), "lineItems"

    # The shipping, tax, and discount that make up `totalAmount` together
    # with the line items. If you omit it, none of them apply.
    member amount_breakdown : AWS::BedrockAgentCore::PaymentIntentAmountBreakdown, "amountBreakdown"

    # How the service interprets `totalAmount`. If you omit it, the default
    # is `EXACT`. Valid values:
    #
    # - `EXACT` - Charges exactly the total amount. This is the default, for
    #   a purchase that the buyer completes now.
    # - `UPTO` - Treats the total amount as a maximum. Off-session charges
    #   can add up to this amount, and the service rejects any charge that
    #   would take the total above it. Use it with the `SETUP` capture
    #   strategy.
    member amount_mode : (AWS::BedrockAgentCore::AmountMode | ::String), "amountMode", converter: AWS::BedrockAgentCore::Converters::AmountMode

    # The URL to redirect the buyer to after they select a payment method.
    member return_url : ::String, "returnUrl"

    # Your reference for this payment intent, such as an order number. The
    # service sends it to the payment provider.
    member reference_id : ::String, "referenceId"

    define_shape_methods
  end

  # The currencies that payment intents support. The currency must be one
  # that the merchant's payment provider account accepts.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentIntentCurrency, PaymentIntentCurrency,
    {Usd, "USD", "US dollar."},
    {Eur, "EUR", "Euro."},
  )

  # The status of a payment intent.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentIntentStatus, PaymentIntentStatus,
    {Created, "CREATED", "The payment intent was created."},
    {Initiated, "INITIATED", "The payment intent was initiated with the payment provider."},
    {Authorized, "AUTHORIZED", "The funds are authorized (held) but not yet captured. Applies to the\n`FUTURE` capture strategy."},
    {PartiallyCaptured, "PARTIALLY_CAPTURED", "Part of the authorized funds was captured, and more captures can follow.\nFor the `SETUP` capture strategy, part of the total amount was charged\noff-session, and more charges can follow until the total amount is\nreached."},
    {Captured, "CAPTURED", "The funds were captured."},
    {Failed, "FAILED", "The payment failed, for example because it was declined, the authorization\nexpired, or a terminal error occurred."},
    {Cancelled, "CANCELLED", "The payment intent was cancelled before authorization, or its\nauthorization was voided."},
    {SavePending, "SAVE_PENDING", "For the `SETUP` capture strategy, the Stripe-hosted setup Checkout Session\nwas created and is waiting for the buyer to save a payment method."},
    {Saved, "SAVED", "For the `SETUP` capture strategy, a payment method was saved and can be\ncharged off-session."},
    {SaveFailed, "SAVE_FAILED", "For the `SETUP` capture strategy, the buyer abandoned or failed to save a\npayment method. This status is terminal."},
    {ReauthRequired, "REAUTH_REQUIRED", "For the `SETUP` capture strategy, the first off-session charge requires\nthe buyer to authenticate again. This status is terminal. A later charge\nthat requires authentication fails without changing a `PARTIALLY_CAPTURED`\npayment intent."},
    {PaymentDeclined, "PAYMENT_DECLINED", "For the `SETUP` capture strategy, the first off-session charge against the\nsaved payment method was declined. This status is terminal. A later\ndeclined charge fails without changing a `PARTIALLY_CAPTURED` payment\nintent."},
  )

  # A line item in a payment intent.
  class PaymentLineItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SKU of this line item.
    member sku : ::String, "sku", required: true

    # **Required.**
    # The quantity of this line item. Must be at least 1.
    member quantity : ::Int32, "quantity", required: true

    # **Required.**
    # The unit price of one item. The line total is `amount` × `quantity`.
    member amount : AWS::BedrockAgentCore::PaymentIntentAmount, "amount", required: true

    define_shape_methods
  end

  # The payment output details, which vary by payment type.
  module PaymentOutput
    module Readers
      define_variant_readers(
        {as_crypto_x402, Variants::CryptoX402, AWS::BedrockAgentCore::CryptoX402PaymentOutput},
        {as_mpp, Variants::Mpp, AWS::BedrockAgentCore::MppPaymentOutput},
        {as_aws_billing_x402, Variants::AwsBillingX402, AWS::BedrockAgentCore::AwsBillingX402PaymentOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Output from a crypto X402 payment.
      class CryptoX402
        getter value : AWS::BedrockAgentCore::CryptoX402PaymentOutput

        def initialize(@value : AWS::BedrockAgentCore::CryptoX402PaymentOutput)
        end

        include Readers
        override_variant_reader(as_crypto_x402, AWS::BedrockAgentCore::CryptoX402PaymentOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CryptoX402PaymentOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Mpp
        getter value : AWS::BedrockAgentCore::MppPaymentOutput

        def initialize(@value : AWS::BedrockAgentCore::MppPaymentOutput)
        end

        include Readers
        override_variant_reader(as_mpp, AWS::BedrockAgentCore::MppPaymentOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MppPaymentOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Output from an Amazon Web Services Billing x402 payment.
      class AwsBillingX402
        getter value : AWS::BedrockAgentCore::AwsBillingX402PaymentOutput

        def initialize(@value : AWS::BedrockAgentCore::AwsBillingX402PaymentOutput)
        end

        include Readers
        override_variant_reader(as_aws_billing_x402, AWS::BedrockAgentCore::AwsBillingX402PaymentOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::AwsBillingX402PaymentOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CryptoX402 | Variants::Mpp | Variants::AwsBillingX402 | Unknown

    define_variant_factories(
      {crypto_x402, CryptoX402, AWS::BedrockAgentCore::CryptoX402PaymentOutput},
      {mpp, Mpp, AWS::BedrockAgentCore::MppPaymentOutput},
      {aws_billing_x402, AwsBillingX402, AWS::BedrockAgentCore::AwsBillingX402PaymentOutput},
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
                 when "cryptoX402"     then Variants::CryptoX402.new(pull)
                 when "mpp"            then Variants::Mpp.new(pull)
                 when "awsBillingX402" then Variants::AwsBillingX402.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PaymentOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PaymentOutput",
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
              in Variants::CryptoX402     then "cryptoX402"
              in Variants::Mpp            then "mpp"
              in Variants::AwsBillingX402 then "awsBillingX402"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::PaymentOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::PaymentOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::PaymentOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::PaymentOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::PaymentOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # A payment session for managing payment transactions.
  class PaymentSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the payment session.
    member payment_session_id : ::String, "paymentSessionId", required: true

    # **Required.**
    # The ARN of the payment manager that owns this session.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The user ID associated with this session.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The session expiry time in minutes.
    member expiry_time_in_minutes : ::Int32, "expiryTimeInMinutes", required: true

    # **Required.**
    # The timestamp when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the session was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The spending limits for the payment session.
    member limits : AWS::BedrockAgentCore::SessionLimits, "limits"

    # The current available spending limits.
    member available_limits : AWS::BedrockAgentCore::AvailableLimits, "availableLimits"

    define_shape_methods
  end

  # The status of a payment session.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentSessionStatus, PaymentSessionStatus,
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {Deleted, "DELETED", ""},
  )

  # Summary information about a payment session.
  class PaymentSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the payment session.
    member payment_session_id : ::String, "paymentSessionId", required: true

    # **Required.**
    # The ARN of the payment manager that owns this session.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The user ID associated with this session.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The session expiry time in minutes.
    member expiry_time_in_minutes : ::Int32, "expiryTimeInMinutes", required: true

    # **Required.**
    # The timestamp when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the session was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Transaction status enum.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentStatus, PaymentStatus,
    {ProofGenerated, "PROOF_GENERATED", ""},
  )

  # Vendor-specific token request configuration.
  module PaymentTokenRequestInput
    module Readers
      define_variant_readers(
        {as_coinbase_cdp_token_request, Variants::CoinbaseCdpTokenRequest, AWS::BedrockAgentCore::CoinbaseCdpTokenRequestInput},
        {as_stripe_privy_token_request, Variants::StripePrivyTokenRequest, AWS::BedrockAgentCore::StripePrivyTokenRequestInput},
        {as_stripe_token_request, Variants::StripeTokenRequest, AWS::BedrockAgentCore::StripeTokenRequestInput},
        {as_pay_pal_token_request, Variants::PayPalTokenRequest, AWS::BedrockAgentCore::PayPalTokenRequestInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Coinbase CDP token request.
      class CoinbaseCdpTokenRequest
        getter value : AWS::BedrockAgentCore::CoinbaseCdpTokenRequestInput

        def initialize(@value : AWS::BedrockAgentCore::CoinbaseCdpTokenRequestInput)
        end

        include Readers
        override_variant_reader(as_coinbase_cdp_token_request, AWS::BedrockAgentCore::CoinbaseCdpTokenRequestInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CoinbaseCdpTokenRequestInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Stripe Privy token request.
      class StripePrivyTokenRequest
        getter value : AWS::BedrockAgentCore::StripePrivyTokenRequestInput

        def initialize(@value : AWS::BedrockAgentCore::StripePrivyTokenRequestInput)
        end

        include Readers
        override_variant_reader(as_stripe_privy_token_request, AWS::BedrockAgentCore::StripePrivyTokenRequestInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::StripePrivyTokenRequestInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Stripe token request. Returns the Stripe restricted key that the
      # payment credential provider stores.
      class StripeTokenRequest
        getter value : AWS::BedrockAgentCore::StripeTokenRequestInput

        def initialize(@value : AWS::BedrockAgentCore::StripeTokenRequestInput)
        end

        include Readers
        override_variant_reader(as_stripe_token_request, AWS::BedrockAgentCore::StripeTokenRequestInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::StripeTokenRequestInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The PayPal token request. Returns a short-lived PayPal OAuth 2.0
      # access token.
      class PayPalTokenRequest
        getter value : AWS::BedrockAgentCore::PayPalTokenRequestInput

        def initialize(@value : AWS::BedrockAgentCore::PayPalTokenRequestInput)
        end

        include Readers
        override_variant_reader(as_pay_pal_token_request, AWS::BedrockAgentCore::PayPalTokenRequestInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::PayPalTokenRequestInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CoinbaseCdpTokenRequest | Variants::StripePrivyTokenRequest | Variants::StripeTokenRequest | Variants::PayPalTokenRequest | Unknown

    define_variant_factories(
      {coinbase_cdp_token_request, CoinbaseCdpTokenRequest, AWS::BedrockAgentCore::CoinbaseCdpTokenRequestInput},
      {stripe_privy_token_request, StripePrivyTokenRequest, AWS::BedrockAgentCore::StripePrivyTokenRequestInput},
      {stripe_token_request, StripeTokenRequest, AWS::BedrockAgentCore::StripeTokenRequestInput},
      {pay_pal_token_request, PayPalTokenRequest, AWS::BedrockAgentCore::PayPalTokenRequestInput},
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
                 when "coinbaseCdpTokenRequest" then Variants::CoinbaseCdpTokenRequest.new(pull)
                 when "stripePrivyTokenRequest" then Variants::StripePrivyTokenRequest.new(pull)
                 when "stripeTokenRequest"      then Variants::StripeTokenRequest.new(pull)
                 when "payPalTokenRequest"      then Variants::PayPalTokenRequest.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PaymentTokenRequestInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PaymentTokenRequestInput",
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
              in Variants::CoinbaseCdpTokenRequest then "coinbaseCdpTokenRequest"
              in Variants::StripePrivyTokenRequest then "stripePrivyTokenRequest"
              in Variants::StripeTokenRequest      then "stripeTokenRequest"
              in Variants::PayPalTokenRequest      then "payPalTokenRequest"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::PaymentTokenRequestInput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::PaymentTokenRequestInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::PaymentTokenRequestInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::PaymentTokenRequestInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::PaymentTokenRequestInput.to_json(__v, json) } }
        end
      end
    end
  end

  # Vendor-specific token response configuration.
  module PaymentTokenResponseOutput
    module Readers
      define_variant_readers(
        {as_coinbase_cdp_token_response, Variants::CoinbaseCdpTokenResponse, AWS::BedrockAgentCore::CoinbaseCdpTokenResponseOutput},
        {as_stripe_privy_token_response, Variants::StripePrivyTokenResponse, AWS::BedrockAgentCore::StripePrivyTokenResponseOutput},
        {as_stripe_token_response, Variants::StripeTokenResponse, AWS::BedrockAgentCore::StripeTokenResponseOutput},
        {as_pay_pal_token_response, Variants::PayPalTokenResponse, AWS::BedrockAgentCore::PayPalTokenResponseOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Coinbase CDP token response.
      class CoinbaseCdpTokenResponse
        getter value : AWS::BedrockAgentCore::CoinbaseCdpTokenResponseOutput

        def initialize(@value : AWS::BedrockAgentCore::CoinbaseCdpTokenResponseOutput)
        end

        include Readers
        override_variant_reader(as_coinbase_cdp_token_response, AWS::BedrockAgentCore::CoinbaseCdpTokenResponseOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CoinbaseCdpTokenResponseOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Stripe Privy token response.
      class StripePrivyTokenResponse
        getter value : AWS::BedrockAgentCore::StripePrivyTokenResponseOutput

        def initialize(@value : AWS::BedrockAgentCore::StripePrivyTokenResponseOutput)
        end

        include Readers
        override_variant_reader(as_stripe_privy_token_response, AWS::BedrockAgentCore::StripePrivyTokenResponseOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::StripePrivyTokenResponseOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Stripe token response, containing the Stripe restricted key.
      class StripeTokenResponse
        getter value : AWS::BedrockAgentCore::StripeTokenResponseOutput

        def initialize(@value : AWS::BedrockAgentCore::StripeTokenResponseOutput)
        end

        include Readers
        override_variant_reader(as_stripe_token_response, AWS::BedrockAgentCore::StripeTokenResponseOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::StripeTokenResponseOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The PayPal token response, containing a short-lived OAuth 2.0 access
      # token and its PayPal environment.
      class PayPalTokenResponse
        getter value : AWS::BedrockAgentCore::PayPalTokenResponseOutput

        def initialize(@value : AWS::BedrockAgentCore::PayPalTokenResponseOutput)
        end

        include Readers
        override_variant_reader(as_pay_pal_token_response, AWS::BedrockAgentCore::PayPalTokenResponseOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::PayPalTokenResponseOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CoinbaseCdpTokenResponse | Variants::StripePrivyTokenResponse | Variants::StripeTokenResponse | Variants::PayPalTokenResponse | Unknown

    define_variant_factories(
      {coinbase_cdp_token_response, CoinbaseCdpTokenResponse, AWS::BedrockAgentCore::CoinbaseCdpTokenResponseOutput},
      {stripe_privy_token_response, StripePrivyTokenResponse, AWS::BedrockAgentCore::StripePrivyTokenResponseOutput},
      {stripe_token_response, StripeTokenResponse, AWS::BedrockAgentCore::StripeTokenResponseOutput},
      {pay_pal_token_response, PayPalTokenResponse, AWS::BedrockAgentCore::PayPalTokenResponseOutput},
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
                 when "coinbaseCdpTokenResponse" then Variants::CoinbaseCdpTokenResponse.new(pull)
                 when "stripePrivyTokenResponse" then Variants::StripePrivyTokenResponse.new(pull)
                 when "stripeTokenResponse"      then Variants::StripeTokenResponse.new(pull)
                 when "payPalTokenResponse"      then Variants::PayPalTokenResponse.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PaymentTokenResponseOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PaymentTokenResponseOutput",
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
              in Variants::CoinbaseCdpTokenResponse then "coinbaseCdpTokenResponse"
              in Variants::StripePrivyTokenResponse then "stripePrivyTokenResponse"
              in Variants::StripeTokenResponse      then "stripeTokenResponse"
              in Variants::PayPalTokenResponse      then "payPalTokenResponse"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::PaymentTokenResponseOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::PaymentTokenResponseOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::PaymentTokenResponseOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::PaymentTokenResponseOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::PaymentTokenResponseOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Payment type enum.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::PaymentType, PaymentType,
    {CryptoX402, "CRYPTO_X402", ""},
    {Mpp, "MPP", ""},
    {AwsBillingX402, "AWS_BILLING_X402", ""},
  )

  # An online evaluation configuration associated with a specific A/B test
  # variant.
  class PerVariantOnlineEvaluationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the variant this evaluation configuration applies to.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the online evaluation configuration
    # for this variant.
    member online_evaluation_config_arn : ::String, "onlineEvaluationConfigArn", required: true

    define_shape_methods
  end

  # Request structure for processing a payment.
  class ProcessPaymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ID associated with this payment.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-User-Id"}

    # The agent name associated with this request, used for observability.
    member agent_name : ::String, "agentName", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Payments-Agent-Name"}

    # **Required.**
    # The ARN of the payment manager.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment session.
    member payment_session_id : ::String, "paymentSessionId", required: true

    # **Required.**
    # The ID of the payment instrument to use. For the `CRYPTO_X402` and
    # `MPP` payment types, specify the ID of a payment instrument that you
    # created. For the `AWS_BILLING_X402` payment type, specify the
    # service-managed instrument ID `aws.agentcorepayments.awsbilling.v1`.
    # You don't create this instrument; it's available for any payment
    # manager that has an Amazon Web Services Billing payment connector.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    # **Required.**
    # The type of payment to process.
    member payment_type : (AWS::BedrockAgentCore::PaymentType | ::String), "paymentType", converter: AWS::BedrockAgentCore::Converters::PaymentType, required: true

    # **Required.**
    # The payment input details specific to the payment type.
    member payment_input : AWS::BedrockAgentCore::PaymentInput::Type, "paymentInput", converter: AWS::BedrockAgentCore::PaymentInput, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", agent_name="
      @agent_name.inspect(io)
      io << ", payment_manager_arn="
      @payment_manager_arn.inspect(io)
      io << ", payment_session_id="
      @payment_session_id.inspect(io)
      io << ", payment_instrument_id="
      @payment_instrument_id.inspect(io)
      io << ", payment_type="
      @payment_type.inspect(io)
      io << ", payment_input="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Response structure for processing a payment.
  class ProcessPaymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the processed payment.
    member process_payment_id : ::String, "processPaymentId", required: true

    # **Required.**
    # The ARN of the payment manager.
    member payment_manager_arn : ::String, "paymentManagerArn", required: true

    # **Required.**
    # The ID of the payment session used.
    member payment_session_id : ::String, "paymentSessionId", required: true

    # **Required.**
    # The ID of the payment instrument used. For the `AWS_BILLING_X402`
    # payment type, this is the service-managed instrument ID
    # `aws.agentcorepayments.awsbilling.v1`.
    member payment_instrument_id : ::String, "paymentInstrumentId", required: true

    # **Required.**
    # The type of payment processed.
    member payment_type : (AWS::BedrockAgentCore::PaymentType | ::String), "paymentType", converter: AWS::BedrockAgentCore::Converters::PaymentType, required: true

    # **Required.**
    # The status of the payment.
    member status : (AWS::BedrockAgentCore::PaymentStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::PaymentStatus, required: true

    # **Required.**
    # The payment output details specific to the payment type.
    member payment_output : AWS::BedrockAgentCore::PaymentOutput::Type, "paymentOutput", converter: AWS::BedrockAgentCore::PaymentOutput, required: true

    # **Required.**
    # The timestamp when the payment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the payment was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " process_payment_id="
      @process_payment_id.inspect(io)
      io << ", payment_manager_arn="
      @payment_manager_arn.inspect(io)
      io << ", payment_session_id="
      @payment_session_id.inspect(io)
      io << ", payment_instrument_id="
      @payment_instrument_id.inspect(io)
      io << ", payment_type="
      @payment_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", payment_output="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ProgrammingLanguage, ProgrammingLanguage,
    {Python, "python", ""},
    {Javascript, "javascript", ""},
    {Typescript, "typescript", ""},
  )

  # Union type representing different proxy configurations. Currently supports
  # external customer-managed proxies.
  module Proxy
    module Readers
      define_variant_readers(
        {as_external_proxy, Variants::ExternalProxy, AWS::BedrockAgentCore::ExternalProxy},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for an external customer-managed proxy server.
      class ExternalProxy
        getter value : AWS::BedrockAgentCore::ExternalProxy

        def initialize(@value : AWS::BedrockAgentCore::ExternalProxy)
        end

        include Readers
        override_variant_reader(as_external_proxy, AWS::BedrockAgentCore::ExternalProxy)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ExternalProxy.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ExternalProxy | Unknown

    define_variant_factories(
      {external_proxy, ExternalProxy, AWS::BedrockAgentCore::ExternalProxy},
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
                 when "externalProxy" then Variants::ExternalProxy.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Proxy",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Proxy",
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
              in Variants::ExternalProxy then "externalProxy"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::Proxy::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::Proxy.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::Proxy.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::Proxy.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::Proxy.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for domains that should bypass all proxies and connect
  # directly to the internet. These bypass rules take precedence over all
  # proxy routing rules.
  class ProxyBypass
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Array of domain patterns that should bypass the proxy. Supports
    # `.amazonaws.com` for subdomain matching or `amazonaws.com` for exact
    # domain matching. Requests to these domains connect directly without
    # using any proxy. Maximum 253 characters per pattern.
    member domain_patterns : ::Array(::String), "domainPatterns"

    define_shape_methods
  end

  # Configuration for routing browser traffic through customer-managed proxy
  # servers. Supports 1-5 proxy servers for domain-based routing and proxy
  # bypass rules.
  class ProxyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of 1-5 proxy server configurations for domain-based routing.
    # Each proxy can specify which domains it handles via `domainPatterns`,
    # enabling flexible routing of different traffic through different
    # proxies based on destination domain.
    member proxies : ::Array(AWS::BedrockAgentCore::Proxy::Type), "proxies", converter: AWS::BedrockAgentCore::Proxy::JSONArrayConverter, required: true

    # Optional configuration for domains that should bypass all proxies and
    # connect directly to their destination, like the internet. Takes
    # precedence over all proxy routing rules.
    member bypass : AWS::BedrockAgentCore::ProxyBypass, "bypass"

    define_shape_methods
  end

  # Union type representing different proxy authentication methods. Currently
  # supports HTTP Basic Authentication (username and password).
  module ProxyCredentials
    module Readers
      define_variant_readers(
        {as_basic_auth, Variants::BasicAuth, AWS::BedrockAgentCore::BasicAuth},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # HTTP Basic Authentication credentials (username and password) stored
      # in Amazon Web Services Secrets Manager.
      class BasicAuth
        getter value : AWS::BedrockAgentCore::BasicAuth

        def initialize(@value : AWS::BedrockAgentCore::BasicAuth)
        end

        include Readers
        override_variant_reader(as_basic_auth, AWS::BedrockAgentCore::BasicAuth)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::BasicAuth.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BasicAuth | Unknown

    define_variant_factories(
      {basic_auth, BasicAuth, AWS::BedrockAgentCore::BasicAuth},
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
                 when "basicAuth" then Variants::BasicAuth.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProxyCredentials",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProxyCredentials",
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
              in Variants::BasicAuth then "basicAuth"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ProxyCredentials::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ProxyCredentials.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ProxyCredentials.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ProxyCredentials.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ProxyCredentials.to_json(__v, json) } }
        end
      end
    end
  end

  # A publication time range for the results. Both bounds are optional, and
  # both are inclusive. If `publishedAfter` is later than `publishedBefore`,
  # the request fails with a `ValidationException`.
  class PublishedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The earliest publication time of the results, inclusive.
    member published_after : ::Time, "publishedAfter", converter: AWS::JSON::DateTimeStringConverter

    # The latest publication time of the results, inclusive. A date without
    # a time, such as one passed to the Amazon Web Services CLI, means
    # midnight UTC. To include a whole day, use the last second of that day,
    # for example `2026-01-31T23:59:59Z`.
    member published_before : ::Time, "publishedBefore", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The configuration for a recommendation, varying by recommendation type.
  module RecommendationConfig
    module Readers
      define_variant_readers(
        {as_system_prompt_recommendation_config, Variants::SystemPromptRecommendationConfig, AWS::BedrockAgentCore::SystemPromptRecommendationConfig},
        {as_tool_description_recommendation_config, Variants::ToolDescriptionRecommendationConfig, AWS::BedrockAgentCore::ToolDescriptionRecommendationConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for a system prompt recommendation.
      class SystemPromptRecommendationConfig
        getter value : AWS::BedrockAgentCore::SystemPromptRecommendationConfig

        def initialize(@value : AWS::BedrockAgentCore::SystemPromptRecommendationConfig)
        end

        include Readers
        override_variant_reader(as_system_prompt_recommendation_config, AWS::BedrockAgentCore::SystemPromptRecommendationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::SystemPromptRecommendationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a tool description recommendation.
      class ToolDescriptionRecommendationConfig
        getter value : AWS::BedrockAgentCore::ToolDescriptionRecommendationConfig

        def initialize(@value : AWS::BedrockAgentCore::ToolDescriptionRecommendationConfig)
        end

        include Readers
        override_variant_reader(as_tool_description_recommendation_config, AWS::BedrockAgentCore::ToolDescriptionRecommendationConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ToolDescriptionRecommendationConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SystemPromptRecommendationConfig | Variants::ToolDescriptionRecommendationConfig | Unknown

    define_variant_factories(
      {system_prompt_recommendation_config, SystemPromptRecommendationConfig, AWS::BedrockAgentCore::SystemPromptRecommendationConfig},
      {tool_description_recommendation_config, ToolDescriptionRecommendationConfig, AWS::BedrockAgentCore::ToolDescriptionRecommendationConfig},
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
                 when "systemPromptRecommendationConfig"    then Variants::SystemPromptRecommendationConfig.new(pull)
                 when "toolDescriptionRecommendationConfig" then Variants::ToolDescriptionRecommendationConfig.new(pull)
                 else                                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecommendationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecommendationConfig",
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
              in Variants::SystemPromptRecommendationConfig    then "systemPromptRecommendationConfig"
              in Variants::ToolDescriptionRecommendationConfig then "toolDescriptionRecommendationConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::RecommendationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::RecommendationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::RecommendationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::RecommendationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::RecommendationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The evaluation configuration for assessing recommendation quality.
  class RecommendationEvaluationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of evaluators to use for assessing recommendation quality.
    member evaluators : ::Array(AWS::BedrockAgentCore::RecommendationEvaluatorReference), "evaluators", required: true

    define_shape_methods
  end

  # A reference to an evaluator used for recommendation assessment.
  class RecommendationEvaluatorReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the evaluator.
    member evaluator_arn : ::String, "evaluatorArn", required: true

    define_shape_methods
  end

  # The result of a recommendation, containing the optimized output.
  module RecommendationResult
    module Readers
      define_variant_readers(
        {as_system_prompt_recommendation_result, Variants::SystemPromptRecommendationResult, AWS::BedrockAgentCore::SystemPromptRecommendationResult},
        {as_tool_description_recommendation_result, Variants::ToolDescriptionRecommendationResult, AWS::BedrockAgentCore::ToolDescriptionRecommendationResult},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The result of a system prompt recommendation.
      class SystemPromptRecommendationResult
        getter value : AWS::BedrockAgentCore::SystemPromptRecommendationResult

        def initialize(@value : AWS::BedrockAgentCore::SystemPromptRecommendationResult)
        end

        include Readers
        override_variant_reader(as_system_prompt_recommendation_result, AWS::BedrockAgentCore::SystemPromptRecommendationResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::SystemPromptRecommendationResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result of a tool description recommendation.
      class ToolDescriptionRecommendationResult
        getter value : AWS::BedrockAgentCore::ToolDescriptionRecommendationResult

        def initialize(@value : AWS::BedrockAgentCore::ToolDescriptionRecommendationResult)
        end

        include Readers
        override_variant_reader(as_tool_description_recommendation_result, AWS::BedrockAgentCore::ToolDescriptionRecommendationResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ToolDescriptionRecommendationResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SystemPromptRecommendationResult | Variants::ToolDescriptionRecommendationResult | Unknown

    define_variant_factories(
      {system_prompt_recommendation_result, SystemPromptRecommendationResult, AWS::BedrockAgentCore::SystemPromptRecommendationResult},
      {tool_description_recommendation_result, ToolDescriptionRecommendationResult, AWS::BedrockAgentCore::ToolDescriptionRecommendationResult},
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
                 when "systemPromptRecommendationResult"    then Variants::SystemPromptRecommendationResult.new(pull)
                 when "toolDescriptionRecommendationResult" then Variants::ToolDescriptionRecommendationResult.new(pull)
                 else                                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecommendationResult",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecommendationResult",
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
              in Variants::SystemPromptRecommendationResult    then "systemPromptRecommendationResult"
              in Variants::ToolDescriptionRecommendationResult then "toolDescriptionRecommendationResult"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::RecommendationResult::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::RecommendationResult.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::RecommendationResult.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::RecommendationResult.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::RecommendationResult.to_json(__v, json) } }
        end
      end
    end
  end

  # A configuration bundle reference in a recommendation result.
  class RecommendationResultConfigurationBundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration bundle.
    member bundle_arn : ::String, "bundleArn", required: true

    # **Required.**
    # The version identifier of the configuration bundle containing the
    # recommendation.
    member version_id : ::String, "versionId", required: true

    define_shape_methods
  end

  # The lifecycle status of a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::RecommendationStatus, RecommendationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary information about a recommendation.
  class RecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommendation.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The name of the recommendation.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of recommendation.
    member type_ : (AWS::BedrockAgentCore::RecommendationType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::RecommendationType, required: true

    # **Required.**
    # The current status of the recommendation.
    member status : (AWS::BedrockAgentCore::RecommendationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::RecommendationStatus, required: true

    # **Required.**
    # The timestamp when the recommendation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the recommendation was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the recommendation.
    member description : ::String, "description"

    define_shape_methods
  end

  # The type of recommendation to generate.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::RecommendationType, RecommendationType,
    {SystemPromptRecommendation, "SYSTEM_PROMPT_RECOMMENDATION", ""},
    {ToolDescriptionRecommendation, "TOOL_DESCRIPTION_RECOMMENDATION", ""},
  )

  # The action to apply to an existing record expiry (long-term memory
  # time-to-live) configuration. `REMOVE` removes a previously configured
  # expiry so that the records no longer expire.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::RecordExpiryAction, RecordExpiryAction,
    {Remove, "REMOVE", ""},
  )

  # Specifies the record expiry (long-term memory time-to-live) applied to the
  # records in a batch request. Provide exactly one of
  # `recordExpiryDurationDays` or `action`. Set `recordExpiryDurationDays` to
  # configure or update the expiry, or set `action` to `REMOVE` to remove a
  # previously configured expiry.
  module RecordExpirySpecification
    module Readers
      define_variant_readers(
        {as_record_expiry_duration_days, Variants::RecordExpiryDurationDays, ::Int32},
        {as_action, Variants::Action, (AWS::BedrockAgentCore::RecordExpiryAction | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The duration, in days, after which the records in this request expire.
      # The minimum is 31 days.
      class RecordExpiryDurationDays
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_record_expiry_duration_days, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The action to apply to the existing record expiry configuration. Set
      # to `REMOVE` to remove a previously configured expiry so that the
      # records no longer expire. This value does not apply when creating
      # records.
      class Action
        getter value : (AWS::BedrockAgentCore::RecordExpiryAction | ::String)

        def initialize(@value : (AWS::BedrockAgentCore::RecordExpiryAction | ::String))
        end

        include Readers
        override_variant_reader(as_action, (AWS::BedrockAgentCore::RecordExpiryAction | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::Converters::RecordExpiryAction.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentCore::Converters::RecordExpiryAction.to_json(value, json)
        end
      end
    end

    alias Type = Variants::RecordExpiryDurationDays | Variants::Action | Unknown

    define_variant_factories(
      {record_expiry_duration_days, RecordExpiryDurationDays, ::Int32},
      {action, Action, (AWS::BedrockAgentCore::RecordExpiryAction | ::String)},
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
                 when "recordExpiryDurationDays" then Variants::RecordExpiryDurationDays.new(pull)
                 when "action"                   then Variants::Action.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecordExpirySpecification",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecordExpirySpecification",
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
              in Variants::RecordExpiryDurationDays then "recordExpiryDurationDays"
              in Variants::Action                   then "action"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::RecordExpirySpecification::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::RecordExpirySpecification.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::RecordExpirySpecification.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::RecordExpirySpecification.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::RecordExpirySpecification.to_json(__v, json) } }
        end
      end
    end
  end

  # Sensitive data to mask in generated examples. Nothing is redacted unless
  # you specify at least one identifier. Each character of a match is
  # replaced with `*`, so a masked value keeps its length. If detection
  # fails, the generation fails and no examples are written.
  class RedactionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The managed data identifiers to apply. These match the CloudWatch Logs
    # managed data identifiers.
    member identifiers : ::Array((AWS::BedrockAgentCore::RedactionIdentifier | ::String)), "identifiers", converter: ::JSON::ArrayConverter(AWS::BedrockAgentCore::Converters::RedactionIdentifier)

    # Custom data identifiers to apply, up to 10. You can use custom
    # identifiers without any managed identifiers.
    member custom_data_identifiers : ::Array(AWS::BedrockAgentCore::CustomDataIdentifier), "customDataIdentifiers"

    define_shape_methods
  end

  # A managed data identifier. The values match the CloudWatch Logs managed
  # data identifiers.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::RedactionIdentifier, RedactionIdentifier,
    {Address, "ADDRESS", ""},
    {AwsSecretKey, "AWS_SECRET_KEY", ""},
    {BankAccountNumberDe, "BANK_ACCOUNT_NUMBER_DE", ""},
    {BankAccountNumberEs, "BANK_ACCOUNT_NUMBER_ES", ""},
    {BankAccountNumberFr, "BANK_ACCOUNT_NUMBER_FR", ""},
    {BankAccountNumberGb, "BANK_ACCOUNT_NUMBER_GB", ""},
    {BankAccountNumberIt, "BANK_ACCOUNT_NUMBER_IT", ""},
    {BankAccountNumberUs, "BANK_ACCOUNT_NUMBER_US", ""},
    {CepCodeBr, "CEP_CODE_BR", ""},
    {CnpjBr, "CNPJ_BR", ""},
    {CpfCodeBr, "CPF_CODE_BR", ""},
    {CreditCardExpiration, "CREDIT_CARD_EXPIRATION", ""},
    {CreditCardMagneticStripe, "CREDIT_CARD_MAGNETIC_STRIPE", ""},
    {CreditCardNumber, "CREDIT_CARD_NUMBER", ""},
    {CreditCardSecurityCode, "CREDIT_CARD_SECURITY_CODE", ""},
    {DateOfBirth, "DATE_OF_BIRTH", ""},
    {DriversLicenseAt, "DRIVERS_LICENSE_AT", ""},
    {DriversLicenseAu, "DRIVERS_LICENSE_AU", ""},
    {DriversLicenseBe, "DRIVERS_LICENSE_BE", ""},
    {DriversLicenseBg, "DRIVERS_LICENSE_BG", ""},
    {DriversLicenseCa, "DRIVERS_LICENSE_CA", ""},
    {DriversLicenseCy, "DRIVERS_LICENSE_CY", ""},
    {DriversLicenseCz, "DRIVERS_LICENSE_CZ", ""},
    {DriversLicenseDe, "DRIVERS_LICENSE_DE", ""},
    {DriversLicenseDk, "DRIVERS_LICENSE_DK", ""},
    {DriversLicenseEe, "DRIVERS_LICENSE_EE", ""},
    {DriversLicenseEs, "DRIVERS_LICENSE_ES", ""},
    {DriversLicenseFi, "DRIVERS_LICENSE_FI", ""},
    {DriversLicenseFr, "DRIVERS_LICENSE_FR", ""},
    {DriversLicenseGb, "DRIVERS_LICENSE_GB", ""},
    {DriversLicenseGr, "DRIVERS_LICENSE_GR", ""},
    {DriversLicenseHr, "DRIVERS_LICENSE_HR", ""},
    {DriversLicenseHu, "DRIVERS_LICENSE_HU", ""},
    {DriversLicenseIe, "DRIVERS_LICENSE_IE", ""},
    {DriversLicenseIt, "DRIVERS_LICENSE_IT", ""},
    {DriversLicenseLt, "DRIVERS_LICENSE_LT", ""},
    {DriversLicenseLu, "DRIVERS_LICENSE_LU", ""},
    {DriversLicenseLv, "DRIVERS_LICENSE_LV", ""},
    {DriversLicenseMt, "DRIVERS_LICENSE_MT", ""},
    {DriversLicenseNl, "DRIVERS_LICENSE_NL", ""},
    {DriversLicensePl, "DRIVERS_LICENSE_PL", ""},
    {DriversLicensePt, "DRIVERS_LICENSE_PT", ""},
    {DriversLicenseRo, "DRIVERS_LICENSE_RO", ""},
    {DriversLicenseSe, "DRIVERS_LICENSE_SE", ""},
    {DriversLicenseSi, "DRIVERS_LICENSE_SI", ""},
    {DriversLicenseSk, "DRIVERS_LICENSE_SK", ""},
    {DriversLicenseUs, "DRIVERS_LICENSE_US", ""},
    {DrugEnforcementAgencyNumberUs, "DRUG_ENFORCEMENT_AGENCY_NUMBER_US", ""},
    {ElectoralRollNumberGb, "ELECTORAL_ROLL_NUMBER_GB", ""},
    {EmailAddress, "EMAIL_ADDRESS", ""},
    {HealthInsuranceCardNumberEu, "HEALTH_INSURANCE_CARD_NUMBER_EU", ""},
    {HealthInsuranceClaimNumberUs, "HEALTH_INSURANCE_CLAIM_NUMBER_US", ""},
    {HealthInsuranceNumberFr, "HEALTH_INSURANCE_NUMBER_FR", ""},
    {HealthcareProcedureCodeUs, "HEALTHCARE_PROCEDURE_CODE_US", ""},
    {IndividualTaxIdentificationNumberUs, "INDIVIDUAL_TAX_IDENTIFICATION_NUMBER_US", ""},
    {InseeCodeFr, "INSEE_CODE_FR", ""},
    {IpAddress, "IP_ADDRESS", ""},
    {LatLong, "LAT_LONG", ""},
    {MedicareBeneficiaryNumberUs, "MEDICARE_BENEFICIARY_NUMBER_US", ""},
    {Name, "NAME", ""},
    {NationalDrugCodeUs, "NATIONAL_DRUG_CODE_US", ""},
    {NationalIdentificationNumberDe, "NATIONAL_IDENTIFICATION_NUMBER_DE", ""},
    {NationalIdentificationNumberEs, "NATIONAL_IDENTIFICATION_NUMBER_ES", ""},
    {NationalIdentificationNumberIt, "NATIONAL_IDENTIFICATION_NUMBER_IT", ""},
    {NationalInsuranceNumberGb, "NATIONAL_INSURANCE_NUMBER_GB", ""},
    {NationalProviderIdUs, "NATIONAL_PROVIDER_ID_US", ""},
    {NhsNumberGb, "NHS_NUMBER_GB", ""},
    {NieNumberEs, "NIE_NUMBER_ES", ""},
    {NifNumberEs, "NIF_NUMBER_ES", ""},
    {OpenSshPrivateKey, "OPEN_SSH_PRIVATE_KEY", ""},
    {PassportNumberCa, "PASSPORT_NUMBER_CA", ""},
    {PassportNumberDe, "PASSPORT_NUMBER_DE", ""},
    {PassportNumberEs, "PASSPORT_NUMBER_ES", ""},
    {PassportNumberFr, "PASSPORT_NUMBER_FR", ""},
    {PassportNumberGb, "PASSPORT_NUMBER_GB", ""},
    {PassportNumberIt, "PASSPORT_NUMBER_IT", ""},
    {PassportNumberUs, "PASSPORT_NUMBER_US", ""},
    {PermanentResidenceNumberCa, "PERMANENT_RESIDENCE_NUMBER_CA", ""},
    {PersonalHealthNumberCa, "PERSONAL_HEALTH_NUMBER_CA", ""},
    {PgpPrivateKey, "PGP_PRIVATE_KEY", ""},
    {PhoneNumberBr, "PHONE_NUMBER_BR", ""},
    {PhoneNumberDe, "PHONE_NUMBER_DE", ""},
    {PhoneNumberEs, "PHONE_NUMBER_ES", ""},
    {PhoneNumberFr, "PHONE_NUMBER_FR", ""},
    {PhoneNumberGb, "PHONE_NUMBER_GB", ""},
    {PhoneNumberIt, "PHONE_NUMBER_IT", ""},
    {PhoneNumberUs, "PHONE_NUMBER_US", ""},
    {PkcsPrivateKey, "PKCS_PRIVATE_KEY", ""},
    {PostalCodeCa, "POSTAL_CODE_CA", ""},
    {PuttyPrivateKey, "PUTTY_PRIVATE_KEY", ""},
    {RgNumberBr, "RG_NUMBER_BR", ""},
    {SocialInsuranceNumberCa, "SOCIAL_INSURANCE_NUMBER_CA", ""},
    {SsnEs, "SSN_ES", ""},
    {SsnUs, "SSN_US", ""},
    {TaxIdDe, "TAX_ID_DE", ""},
    {TaxIdEs, "TAX_ID_ES", ""},
    {TaxIdFr, "TAX_ID_FR", ""},
    {TaxIdGb, "TAX_ID_GB", ""},
    {VehicleIdentificationNumber, "VEHICLE_IDENTIFICATION_NUMBER", ""},
    {ZipCodeUs, "ZIP_CODE_US", ""},
  )

  # A summary of what redaction found in a dataset generation. It contains
  # counts only, never the masked data.
  class RedactionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of scenarios scanned for sensitive data.
    member scenarios_scanned : ::Int32, "scenariosScanned"

    # The number of matches for each data identifier.
    member finding_counts : ::Hash(::String, ::Int32), "findingCounts"

    define_shape_methods
  end

  # The status of a registry record in its lifecycle.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::RegistryRecordStatus, RegistryRecordStatus,
    {Draft, "DRAFT", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  # Summary information about a registry record.
  class RegistryRecordSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry that this record
    # belongs to.
    member registry_arn : ::String, "registryArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the registry record.
    member record_arn : ::String, "recordArn", required: true

    # **Required.**
    # The unique identifier of the registry record.
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The name of the registry record.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of descriptor associated with this registry record.
    member descriptor_type : (AWS::BedrockAgentCore::DescriptorType | ::String), "descriptorType", converter: AWS::BedrockAgentCore::Converters::DescriptorType, required: true

    # **Required.**
    # The descriptor configurations for this registry record.
    member descriptors : AWS::BedrockAgentCore::Descriptors, "descriptors", required: true

    # **Required.**
    # The version of the registry record.
    member version : ::String, "version", required: true

    # **Required.**
    # The current status of the registry record.
    member status : (AWS::BedrockAgentCore::RegistryRecordStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::RegistryRecordStatus, required: true

    # **Required.**
    # The date and time when the registry record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the registry record was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the registry record.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_arn="
      @registry_arn.inspect(io)
      io << ", record_arn="
      @record_arn.inspect(io)
      io << ", record_id="
      @record_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", descriptor_type="
      @descriptor_type.inspect(io)
      io << ", descriptors="
      @descriptors.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about resource content.
  class ResourceContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of resource content.
    member type_ : (AWS::BedrockAgentCore::ResourceContentType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::ResourceContentType, required: true

    # The URI of the resource content.
    member uri : ::String, "uri"

    # The MIME type of the resource content.
    member mime_type : ::String, "mimeType"

    # The text resource content.
    member text : ::String, "text"

    # The binary resource content.
    member blob : ::Bytes, "blob", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ResourceContentType, ResourceContentType,
    {Text, "text", ""},
    {Blob, "blob", ""},
  )

  # The location of the browser extension.
  module ResourceLocation
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::BedrockAgentCore::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 location of the resource. Use this when the resource is
      # stored in an Amazon S3 bucket.
      class S3
        getter value : AWS::BedrockAgentCore::S3Location

        def initialize(@value : AWS::BedrockAgentCore::S3Location)
        end

        include Readers
        override_variant_reader(as_s3, AWS::BedrockAgentCore::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::BedrockAgentCore::S3Location},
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
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceLocation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceLocation",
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
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ResourceLocation::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ResourceLocation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ResourceLocation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ResourceLocation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ResourceLocation.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when the specified resource does not exist.
  # This can happen when using an invalid identifier or when trying to
  # access a resource that has been deleted.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A structure representing a response chunk that contains exactly one of
  # the possible event types: `contentStart`, `contentDelta`, or
  # `contentStop`.
  class ResponseChunk
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An event indicating the start of content streaming from the command
    # execution. This is the first chunk received.
    member content_start : AWS::BedrockAgentCore::ContentStartEvent, "contentStart"

    # An event containing incremental output (stdout or stderr) from the
    # command execution. These are the middle chunks.
    member content_delta : AWS::BedrockAgentCore::ContentDeltaEvent, "contentDelta"

    # An event indicating the completion of the command execution, including
    # the exit code and final status. This is the last chunk received.
    member content_stop : AWS::BedrockAgentCore::ContentStopEvent, "contentStop"

    define_shape_methods
  end

  # How to combine per-trace or per-span evaluation results into one result
  # for the session.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ResultAggregation, ResultAggregation,
    {Min, "Min", "Uses the lowest score."},
    {Max, "Max", "Uses the highest score."},
    {Mean, "Mean", "Uses the average score."},
    {AllMatch, "AllMatch", "Matches when every result has the label."},
    {AnyMatch, "AnyMatch", "Matches when at least one result has the label."},
  )

  # Where evaluation results are written: dedicated results log group
  # (default) or the source log group.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ResultDestination, ResultDestination,
    {DedicatedLogGroup, "DEDICATED_LOG_GROUP", ""},
    {SourceLogGroup, "SOURCE_LOG_GROUP", ""},
  )

  class RetrieveMemoryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource from which to retrieve
    # memory records.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # The exact namespace to filter memory records by. Searches for memory
    # records that matches the provided namespace value. Either `namespace`
    # or `namespacePath` is required.
    member namespace : ::String, "namespace"

    # Use namespacePath for hierarchical retrievals. Return all memory
    # records where namespace falls under the same parent hierarchy. Either
    # `namespace` or `namespacePath` is required.
    member namespace_path : ::String, "namespacePath"

    # **Required.**
    # The search criteria to use for finding relevant memory records. This
    # includes the search query, memory strategy ID, and other search
    # parameters.
    member search_criteria : AWS::BedrockAgentCore::SearchCriteria, "searchCriteria", required: true

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_id="
      @memory_id.inspect(io)
      io << ", namespace="
      @namespace.inspect(io)
      io << ", namespace_path="
      @namespace_path.inspect(io)
      io << ", search_criteria="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class RetrieveMemoryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of memory record summaries that match the search criteria,
    # ordered by relevance.
    member memory_record_summaries : ::Array(AWS::BedrockAgentCore::MemoryRecordSummary), "memoryRecordSummaries", required: true

    # The token to use in a subsequent request to get the next set of
    # results. This value is null when there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " memory_record_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  struct RetryableConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when there is a retryable conflict performing
  # an operation. This is a temporary condition that may resolve itself with
  # retries. We recommend implementing exponential backoff retry logic in
  # your application.
  class RetryableConflictException < ServiceError
    json_error RetryableConflictExceptionPayload, message: message, message_key: "message"
  end

  # Right expression of the `eventMetadata`filter.
  module RightExpression
    module Readers
      define_variant_readers(
        {as_metadata_value, Variants::MetadataValue, AWS::BedrockAgentCore::MetadataValue::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Value associated with the key in `eventMetadata`.
      class MetadataValue
        getter value : AWS::BedrockAgentCore::MetadataValue::Type

        def initialize(@value : AWS::BedrockAgentCore::MetadataValue::Type)
        end

        include Readers
        override_variant_reader(as_metadata_value, AWS::BedrockAgentCore::MetadataValue::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::MetadataValue.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentCore::MetadataValue.to_json(value, json)
        end
      end
    end

    alias Type = Variants::MetadataValue | Unknown

    define_variant_factories(
      {metadata_value, MetadataValue, AWS::BedrockAgentCore::MetadataValue::Type},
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
                 when "metadataValue" then Variants::MetadataValue.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RightExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RightExpression",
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
              in Variants::MetadataValue then "metadataValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::RightExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::RightExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::RightExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::RightExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::RightExpression.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::Role, Role,
    {Assistant, "ASSISTANT", ""},
    {User, "USER", ""},
    {Tool, "TOOL", ""},
    {Other, "OTHER", ""},
  )

  # A cluster of similar root causes identified within a failure
  # subcategory.
  class RootCauseCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the root cause cluster.
    member cluster_id : ::Int32, "clusterId", required: true

    # **Required.**
    # The name of the root cause cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # The root cause explanation for this cluster of failures.
    member root_cause : ::String, "rootCause", required: true

    # **Required.**
    # The recommended fix for this root cause.
    member recommendation : ::String, "recommendation", required: true

    # **Required.**
    # The number of sessions affected by this root cause.
    member affected_session_count : ::Int32, "affectedSessionCount", required: true

    # **Required.**
    # The list of sessions affected by this root cause.
    member affected_sessions : ::Array(AWS::BedrockAgentCore::AffectedSession), "affectedSessions", required: true

    define_shape_methods
  end

  struct RuntimeClientErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when there is an error in the runtime client.
  # This can happen due to network issues, invalid configuration, or other
  # client-side problems. Check the error message for specific details about
  # the error.
  class RuntimeClientError < ServiceError
    json_error RuntimeClientErrorPayload, message: message, message_key: "message"
  end

  # The configuration for mounting an Amazon Simple Storage Service (Amazon
  # S3) Files access point that you own into a session.
  class S3FilesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Simple Storage Service
    # (Amazon S3) Files access point to mount.
    member access_point_arn : ::String, "accessPointArn", required: true

    # **Required.**
    # The absolute path within the session at which the access point is
    # mounted, for example `/mnt/s3data`. Each mount path must be unique
    # across all file system configurations in the session.
    member mount_path : ::String, "mountPath", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Simple Storage Service
    # (Amazon S3) Files file system that owns the access point.
    member file_system_arn : ::String, "fileSystemArn", required: true

    define_shape_methods
  end

  # The Amazon S3 location configuration of a resource.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket where the resource is stored.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The name of the Amazon S3 prefix/key where the resource is stored.
    member prefix : ::String, "prefix", required: true

    # The name of the Amazon S3 version ID where the resource is stored
    # (Optional).
    member version_id : ::String, "versionId"

    define_shape_methods
  end

  # A session affected by an insight or root cause. Use the session ID to
  # find the per-session evaluation results in CloudWatch Logs.
  class SampleSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # The latest timestamp observed for the session in the batch evaluation
    # input.
    member last_seen_at : ::Time, "lastSeenAt", converter: AWS::JSON::DateTimeStringConverter

    # The failures found in the session that belong to the insight or root
    # cause, up to 10.
    member findings : ::Array(AWS::BedrockAgentCore::SessionFinding), "findings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", last_seen_at="
      @last_seen_at.inspect(io)
      io << ", findings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SaveBrowserSessionProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # **Required.**
    # The unique identifier for the browser profile. This identifier is used
    # to reference the profile when starting new browser sessions. The
    # identifier must follow the pattern of an alphanumeric name (up to 48
    # characters) followed by a hyphen and a 10-character alphanumeric
    # suffix.
    member profile_identifier : ::String, "profileIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "profileIdentifier"}

    # **Required.**
    # The unique identifier of the browser associated with the session from
    # which to save the profile.
    member browser_identifier : ::String, "browserIdentifier", required: true

    # **Required.**
    # The unique identifier of the browser session from which to save the
    # profile. The session must be active when saving the profile.
    member session_id : ::String, "sessionId", required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock AgentCore ignores the request, but does not
    # return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SaveBrowserSessionProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the saved browser profile.
    member profile_identifier : ::String, "profileIdentifier", required: true

    # **Required.**
    # The unique identifier of the browser associated with the session from
    # which the profile was saved.
    member browser_identifier : ::String, "browserIdentifier", required: true

    # **Required.**
    # The unique identifier of the browser session from which the profile
    # was saved.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The timestamp when the browser profile was last updated. This value is
    # in ISO 8601 format.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The type of scenario a dataset generation produces. Each generation
  # produces one type.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ScenarioType, ScenarioType,
    {Fixed, "FIXED", "A fixed list of turns, with an optional expected response and expected\ntrajectory."},
    {Dynamic, "DYNAMIC", "A conversation driven by a simulated user, described by an actor profile,\nan initial input and a maximum number of turns."},
  )

  # Arguments for a screenshot action.
  class ScreenshotArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The image format for the screenshot. Defaults to `PNG`.
    member format : (AWS::BedrockAgentCore::ScreenshotFormat | ::String), "format", converter: AWS::BedrockAgentCore::Converters::ScreenshotFormat

    define_shape_methods
  end

  # The image format for a browser screenshot.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ScreenshotFormat, ScreenshotFormat,
    {Png, "PNG", ""},
  )

  # The result of a screenshot action.
  class ScreenshotResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the action execution.
    member status : (AWS::BedrockAgentCore::BrowserActionStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BrowserActionStatus, required: true

    # The error message. Present only when the action failed.
    member error : ::String, "error"

    # The base64-encoded image data. Present only when the action succeeded.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # Contains search criteria for retrieving memory records.
  class SearchCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The search query to use for finding relevant memory records.
    member search_query : ::String, "searchQuery", required: true

    # The memory strategy identifier to filter memory records by.
    member memory_strategy_id : ::String, "memoryStrategyId"

    # The maximum number of top-scoring memory records to return. This value
    # is used for semantic search ranking.
    member top_k : ::Int32, "topK", default: 10

    # Filters to apply to metadata associated with a memory.
    member metadata_filters : ::Array(AWS::BedrockAgentCore::MemoryMetadataFilterExpression), "metadataFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " search_query="
      io << "[REDACTED]"
      io << ", memory_strategy_id="
      @memory_strategy_id.inspect(io)
      io << ", top_k="
      @top_k.inspect(io)
      io << ", metadata_filters="
      @metadata_filters.inspect(io)
      io << ">"
    end
  end

  class SearchRegistryRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The search query to find matching registry records.
    member search_query : ::String, "searchQuery", required: true

    # **Required.**
    # The list of registry identifiers to search within. Currently, you can
    # specify exactly one registry identifier. You can provide either the
    # full Amazon Web Services Resource Name (ARN) or the 12-character
    # alphanumeric registry ID.
    member registry_ids : ::Array(::String), "registryIds", required: true

    # The maximum number of records to return in a single call. Valid values
    # are 1 through 20. The default value is 10.
    member max_results : ::Int32, "maxResults"

    # A metadata filter expression to narrow search results. Uses structured
    # JSON operators including field-level operators (`$eq`, `$ne`, `$in`)
    # and logical operators (`$and`, `$or`) on filterable fields (`name`,
    # `descriptorType`, `version`). For example, to filter by descriptor
    # type: `{"descriptorType": {"$eq": "MCP"}}`. To combine filters:
    # `{"$and": [{"descriptorType": {"$eq": "MCP"}}, {"name": {"$eq":
    # "my-tool"}}]}`.
    member filters : ::AWS::Document, "filters"

    define_shape_methods
  end

  class SearchRegistryRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of registry records that match the search query, ordered by
    # relevance.
    member registry_records : ::Array(AWS::BedrockAgentCore::RegistryRecordSummary), "registryRecords", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registry_records="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Amazon Web Services Secrets Manager location configuration.
  class SecretsManagerLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Web Services Secrets Manager secret containing
    # the certificate.
    member secret_arn : ::String, "secretArn", required: true

    define_shape_methods
  end

  # The MCP server definition with a schema version and inline content. The
  # `schemaVersion` identifies the version of the MCP server configuration
  # schema.
  class ServerDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schema version of the MCP server configuration. The schema version
    # identifies the format of the server definition content.
    member schema_version : ::String, "schemaVersion"

    # The inline content of the server definition.
    member inline_content : ::String, "inlineContent"

    define_shape_methods
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service encountered an internal error. Try your request again later.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when the request would cause a service quota
  # to be exceeded. Review your service quotas and either reduce your
  # request rate or request a quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The number of seconds to wait before you retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The service can't handle the request right now. Retry the request. If
  # the response includes `retryAfterSeconds`, wait that many seconds before
  # you retry.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Contains filter criteria for listing sessions.
  class SessionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The event filter condition to apply. Use this to filter sessions based
    # on event presence.
    member event_filter : (AWS::BedrockAgentCore::EventFilterCondition | ::String), "eventFilter", converter: AWS::BedrockAgentCore::Converters::EventFilterCondition

    define_shape_methods
  end

  # A time range filter for selecting sessions. Specifies the start and end
  # times to narrow down which sessions are included.
  class SessionFilterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start time of the time range. Only sessions with activity at or
    # after this timestamp are included.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The end time of the time range. Only sessions with activity before
    # this timestamp are included.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A failure found in a session.
  class SessionFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the failure.
    member description : ::String, "description", required: true

    # The identifier or name of the location in the session where the
    # failure was found, interpreted according to `targetType`.
    member target_id : ::String, "targetId"

    # The type of location that `targetId` refers to.
    member target_type : (AWS::BedrockAgentCore::FindingTargetType | ::String), "targetType", converter: AWS::BedrockAgentCore::Converters::FindingTargetType

    # The category of the failure.
    member category : ::String, "category"

    # The confidence that the finding is a failure, from 0 to 1.
    member confidence : ::Float64, "confidence", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      io << "[REDACTED]"
      io << ", target_id="
      @target_id.inspect(io)
      io << ", target_type="
      @target_type.inspect(io)
      io << ", category="
      @category.inspect(io)
      io << ", confidence="
      @confidence.inspect(io)
      io << ">"
    end
  end

  # The spending limits configuration for a payment session.
  class SessionLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum amount that can be spent in the session.
    member max_spend_amount : AWS::BedrockAgentCore::Amount, "maxSpendAmount", required: true

    define_shape_methods
  end

  # Metadata for a specific session in a batch evaluation, including ground
  # truth data and test scenario identifiers.
  class SessionMetadataShape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the session this metadata applies to.
    member session_id : ::String, "sessionId", required: true

    # An optional test scenario identifier for categorizing and tracking
    # evaluation results.
    member test_scenario_id : ::String, "testScenarioId"

    # The ground truth data for this session, including expected responses
    # and assertions.
    member ground_truth : AWS::BedrockAgentCore::GroundTruthSource::Type, "groundTruth", converter: AWS::BedrockAgentCore::GroundTruthSource

    # Additional key-value metadata associated with this session.
    member metadata : ::Hash(::String, ::String), "metadata"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::SessionStatus, SessionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # Contains summary information about a session in an AgentCore Memory
  # resource.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The identifier of the actor associated with the session.
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The timestamp when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A pairing of a session with the specific trace IDs to evaluate within
  # that session. Use this to evaluate individual traces rather than an
  # entire session.
  class SessionTraceIds
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the session that contains the traces to
    # evaluate.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The list of trace IDs within the session to evaluate.
    member trace_ids : ::Array(::String), "traceIds", required: true

    define_shape_methods
  end

  # The structured skill definition with a schema version and inline
  # content.
  class SkillDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schema version of the skill definition. If you don't specify a
    # version, the service detects it automatically.
    member schema_version : ::String, "schemaVersion"

    # The inline content of the skill definition.
    member inline_content : ::String, "inlineContent"

    define_shape_methods
  end

  # The skill markdown definition for agent skills descriptors.
  class SkillMdDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inline markdown content of the skill definition.
    member inline_content : ::String, "inlineContent"

    define_shape_methods
  end

  # The contextual information that uniquely identifies a span within the
  # distributed tracing system. Contains session, trace, and span
  # identifiers used to correlate evaluation results with specific agent
  # execution points.
  class SpanContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the session containing this span. Sessions
    # represent complete conversation flows and are detected using
    # configurable `SessionTimeoutMinutes` (default 15 minutes).
    member session_id : ::String, "sessionId", required: true

    # The unique identifier of the trace containing this span. Traces
    # represent individual request-response interactions within a session
    # and group related spans together.
    member trace_id : ::String, "traceId"

    # The unique identifier of the specific span being referenced. Spans
    # represent individual operations like tool calls, model invocations, or
    # other discrete actions within the agent's execution.
    member span_id : ::String, "spanId"

    define_shape_methods
  end

  class StartBatchEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the batch evaluation. Must be unique within your account.
    member batch_evaluation_name : ::String, "batchEvaluationName", required: true

    # The list of evaluators to apply during the batch evaluation. Can
    # include both built-in evaluators and custom evaluators. Maximum of 10
    # evaluators.
    member evaluators : ::Array(AWS::BedrockAgentCore::Evaluator), "evaluators"

    # The list of insight analyses to run against sessions during the batch
    # evaluation. Maximum of 10 insights.
    member insights : ::Array(AWS::BedrockAgentCore::Insight), "insights"

    # **Required.**
    # The data source configuration that specifies where to pull agent
    # session traces from for evaluation.
    member data_source_config : AWS::BedrockAgentCore::DataSourceConfig::Type, "dataSourceConfig", converter: AWS::BedrockAgentCore::DataSourceConfig, required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    # Optional metadata for the evaluation, including session-specific
    # ground truth data and test scenario identifiers.
    member evaluation_metadata : AWS::BedrockAgentCore::EvaluationMetadata::Type, "evaluationMetadata", converter: AWS::BedrockAgentCore::EvaluationMetadata

    # A map of tag keys and values to associate with the batch evaluation.
    member tags : ::Hash(::String, ::String), "tags"

    # The ARN of the KMS key used to encrypt evaluation data. If provided,
    # customer data is encrypted at rest with the specified key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The description of the batch evaluation.
    member description : ::String, "description"

    member output_config : AWS::BedrockAgentCore::OutputConfig::Type, "outputConfig", converter: AWS::BedrockAgentCore::OutputConfig

    # The configuration for running the scenarios in a dataset against an
    # agent before evaluating the resulting sessions. When you specify this
    # field, the batch evaluation runs each scenario in the dataset against
    # the agent. It then evaluates the sessions that the agent produces. You
    # must also specify `evaluators` and a `dataSourceConfig` that uses
    # `cloudWatchLogs`. Configure `cloudWatchLogs` with the service name and
    # log groups that the agent uses for its traces. You can't specify
    # `insights` or an `onlineEvaluationConfigSource` data source with this
    # field.
    member dataset_execution_config : AWS::BedrockAgentCore::DatasetExecutionConfig, "datasetExecutionConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartBatchEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created batch evaluation.
    member batch_evaluation_id : ::String, "batchEvaluationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created batch evaluation.
    member batch_evaluation_arn : ::String, "batchEvaluationArn", required: true

    # **Required.**
    # The name of the batch evaluation.
    member batch_evaluation_name : ::String, "batchEvaluationName", required: true

    # **Required.**
    # The status of the batch evaluation.
    member status : (AWS::BedrockAgentCore::BatchEvaluationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BatchEvaluationStatus, required: true

    # **Required.**
    # The timestamp when the batch evaluation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The list of evaluators applied during the batch evaluation.
    member evaluators : ::Array(AWS::BedrockAgentCore::Evaluator), "evaluators"

    # The list of insight analyses applied during the batch evaluation.
    member insights : ::Array(AWS::BedrockAgentCore::Insight), "insights"

    # The output configuration specifying where evaluation results are
    # written.
    member output_config : AWS::BedrockAgentCore::OutputConfig::Type, "outputConfig", converter: AWS::BedrockAgentCore::OutputConfig

    # The tags associated with the batch evaluation.
    member tags : ::Hash(::String, ::String), "tags"

    # The ARN of the KMS key used to encrypt evaluation data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The description of the batch evaluation.
    member description : ::String, "description"

    define_shape_methods
  end

  class StartBrowserSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # **Required.**
    # The unique identifier of the browser to use for this session. This
    # identifier specifies which browser environment to initialize for the
    # session.
    member browser_identifier : ::String, "browserIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "browserIdentifier"}

    # The name of the browser session. This name helps you identify and
    # manage the session. The name does not need to be unique.
    member name : ::String, "name"

    # The duration in seconds (time-to-live) after which the session
    # automatically terminates, regardless of ongoing activity. Defaults to
    # 3600 seconds (1 hour). Recommended minimum: 60 seconds. Maximum
    # allowed: 28,800 seconds (8 hours).
    member session_timeout_seconds : ::Int32, "sessionTimeoutSeconds"

    # The dimensions of the browser viewport for this session. This
    # determines the visible area of the web content and affects how web
    # pages are rendered. If not specified, Amazon Bedrock AgentCore uses a
    # default viewport size.
    member view_port : AWS::BedrockAgentCore::ViewPort, "viewPort"

    # A list of browser extensions to load into the browser session.
    member extensions : ::Array(AWS::BedrockAgentCore::BrowserExtension), "extensions"

    # The browser profile configuration to use for this session. A browser
    # profile contains persistent data such as cookies and local storage
    # that can be reused across multiple browser sessions. If specified, the
    # session initializes with the profile's stored data, enabling
    # continuity for tasks that require authentication or personalized
    # settings.
    member profile_configuration : AWS::BedrockAgentCore::BrowserProfileConfiguration, "profileConfiguration"

    # Optional proxy configuration for routing browser traffic through
    # customer-specified proxy servers. When provided, enables HTTP Basic
    # authentication via Amazon Web Services Secrets Manager and
    # domain-based routing rules. Requires `secretsmanager:GetSecretValue`
    # IAM permission for the specified secret ARNs.
    member proxy_configuration : AWS::BedrockAgentCore::ProxyConfiguration, "proxyConfiguration"

    # A list of files containing enterprise policies for the browser.
    member enterprise_policies : ::Array(AWS::BedrockAgentCore::BrowserEnterprisePolicy), "enterprisePolicies"

    # A list of certificates to install in the browser session.
    member certificates : ::Array(AWS::BedrockAgentCore::Certificate), "certificates"

    # The file system configurations to mount into the browser session. Use
    # these configurations to mount your own Amazon Simple Storage Service
    # (Amazon S3) Files or Amazon Elastic File System (Amazon EFS) access
    # points. Your session can then read and write your data. If you don't
    # specify this field, no additional file systems are mounted.
    member filesystem_configurations : ::Array(AWS::BedrockAgentCore::ToolsFileSystemConfiguration::Type), "filesystemConfigurations", converter: AWS::BedrockAgentCore::ToolsFileSystemConfiguration::JSONArrayConverter

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock AgentCore ignores the request, but does not
    # return an error. This parameter helps prevent the creation of
    # duplicate sessions if there are temporary network issues.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartBrowserSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the browser.
    member browser_identifier : ::String, "browserIdentifier", required: true

    # **Required.**
    # The unique identifier of the created browser session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The timestamp when the browser session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The streams associated with this browser session. These include the
    # automation stream and live view stream.
    member streams : AWS::BedrockAgentCore::BrowserSessionStream, "streams"

    define_shape_methods
  end

  class StartCodeInterpreterSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # **Required.**
    # The unique identifier of the code interpreter to use for this session.
    # This identifier specifies which code interpreter environment to
    # initialize for the session.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "codeInterpreterIdentifier"}

    # The name of the code interpreter session. This name helps you identify
    # and manage the session. The name does not need to be unique.
    member name : ::String, "name"

    # The duration in seconds (time-to-live) after which the session
    # automatically terminates, regardless of ongoing activity. Defaults to
    # 900 seconds (15 minutes). Recommended minimum: 60 seconds. Maximum
    # allowed: 28,800 seconds (8 hours).
    member session_timeout_seconds : ::Int32, "sessionTimeoutSeconds"

    # A list of certificates to install in the code interpreter session.
    member certificates : ::Array(AWS::BedrockAgentCore::Certificate), "certificates"

    # The file system configurations to mount into the code interpreter
    # session. Use these configurations to mount your own Amazon Simple
    # Storage Service (Amazon S3) Files or Amazon Elastic File System
    # (Amazon EFS) access points. Your session can then read and write your
    # data. If you don't specify this field, no additional file systems are
    # mounted.
    member filesystem_configurations : ::Array(AWS::BedrockAgentCore::ToolsFileSystemConfiguration::Type), "filesystemConfigurations", converter: AWS::BedrockAgentCore::ToolsFileSystemConfiguration::JSONArrayConverter

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock AgentCore ignores the request, but does not
    # return an error. This parameter helps prevent the creation of
    # duplicate sessions if there are temporary network issues.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCodeInterpreterSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the code interpreter.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", required: true

    # **Required.**
    # The unique identifier of the created code interpreter session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The time at which the code interpreter session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StartDatasetGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the dataset to add the generated examples to.
    # The dataset must be `ACTIVE`.
    member dataset_id : ::String, "datasetId", ignore_serialize: true, required: true, http: {location: :label, wire: "datasetId"}

    # **Required.**
    # The name of the dataset generation. The generation ID starts with this
    # name.
    member name : ::String, "name", required: true

    # A description of the dataset generation.
    member description : ::String, "description"

    # The type of scenario to generate. If you don't specify a value, the
    # generation produces `DYNAMIC` scenarios.
    member scenario_type : (AWS::BedrockAgentCore::ScenarioType | ::String), "scenarioType", converter: AWS::BedrockAgentCore::Converters::ScenarioType

    # **Required.**
    # Where the generation reads sessions from, and how it selects, samples,
    # labels and redacts them.
    member source : AWS::BedrockAgentCore::GenerationSource::Type, "source", converter: AWS::BedrockAgentCore::GenerationSource, required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDatasetGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dataset generation.
    member generation_id : ::String, "generationId", required: true

    # **Required.**
    # The name of the dataset generation.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the dataset.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The status of the dataset generation.
    member status : (AWS::BedrockAgentCore::DatasetGenerationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::DatasetGenerationStatus, required: true

    # **Required.**
    # The time at which the dataset generation started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StartMemoryExtractionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the memory for which to start extraction
    # jobs.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :label, wire: "memoryId"}

    # **Required.**
    # Extraction job to start in this operation.
    member extraction_job : AWS::BedrockAgentCore::ExtractionJob, "extractionJob", required: true

    # A unique, case-sensitive identifier to ensure idempotent processing of
    # the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartMemoryExtractionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Extraction Job ID that was attempted to start.
    member job_id : ::String, "jobId", required: true

    define_shape_methods
  end

  class StartRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the recommendation. Must be unique within your account.
    member name : ::String, "name", required: true

    # The description of the recommendation.
    member description : ::String, "description"

    # **Required.**
    # The type of recommendation to generate. Valid values are
    # `SYSTEM_PROMPT_RECOMMENDATION` for system prompt optimization or
    # `TOOL_DESCRIPTION_RECOMMENDATION` for tool description optimization.
    member type_ : (AWS::BedrockAgentCore::RecommendationType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::RecommendationType, required: true

    # **Required.**
    # The configuration for the recommendation, including the input to
    # optimize, agent traces to analyze, and evaluation settings.
    member recommendation_config : AWS::BedrockAgentCore::RecommendationConfig::Type, "recommendationConfig", converter: AWS::BedrockAgentCore::RecommendationConfig, required: true

    # The ARN of the KMS key used to encrypt recommendation data. If
    # provided, customer data is encrypted at rest with the specified key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    # A map of tag keys and values to associate with the recommendation.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", recommendation_config="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class StartRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created recommendation.
    member recommendation_arn : ::String, "recommendationArn", required: true

    # **Required.**
    # The name of the recommendation.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of recommendation.
    member type_ : (AWS::BedrockAgentCore::RecommendationType | ::String), "type", converter: AWS::BedrockAgentCore::Converters::RecommendationType, required: true

    # **Required.**
    # The configuration for the recommendation.
    member recommendation_config : AWS::BedrockAgentCore::RecommendationConfig::Type, "recommendationConfig", converter: AWS::BedrockAgentCore::RecommendationConfig, required: true

    # **Required.**
    # The status of the recommendation.
    member status : (AWS::BedrockAgentCore::RecommendationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::RecommendationStatus, required: true

    # **Required.**
    # The timestamp when the recommendation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the recommendation was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the recommendation.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommendation_id="
      @recommendation_id.inspect(io)
      io << ", recommendation_arn="
      @recommendation_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", recommendation_config="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  class StopBatchEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the batch evaluation to stop.
    member batch_evaluation_id : ::String, "batchEvaluationId", ignore_serialize: true, required: true, http: {location: :label, wire: "batchEvaluationId"}

    define_shape_methods
  end

  class StopBatchEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the stopped batch evaluation.
    member batch_evaluation_id : ::String, "batchEvaluationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the stopped batch evaluation.
    member batch_evaluation_arn : ::String, "batchEvaluationArn", required: true

    # **Required.**
    # The status of the batch evaluation after the stop request.
    member status : (AWS::BedrockAgentCore::BatchEvaluationStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::BatchEvaluationStatus, required: true

    # The description of the batch evaluation.
    member description : ::String, "description"

    define_shape_methods
  end

  class StopBrowserSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # **Required.**
    # The unique identifier of the browser associated with the session.
    member browser_identifier : ::String, "browserIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "browserIdentifier"}

    # **Required.**
    # The unique identifier of the browser session to stop.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock AgentCore ignores the request, but does not
    # return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StopBrowserSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the browser.
    member browser_identifier : ::String, "browserIdentifier", required: true

    # **Required.**
    # The identifier of the browser session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The time at which the browser session was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StopCodeInterpreterSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The trace identifier for request tracking.
    member trace_id : ::String, "traceId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Trace-Id"}

    # The parent trace information for distributed tracing.
    member trace_parent : ::String, "traceParent", ignore_serialize: true, http: {location: :header, wire: "traceparent"}

    # **Required.**
    # The unique identifier of the code interpreter associated with the
    # session.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "codeInterpreterIdentifier"}

    # **Required.**
    # The unique identifier of the code interpreter session to stop.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock AgentCore ignores the request, but does not
    # return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StopCodeInterpreterSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the code interpreter.
    member code_interpreter_identifier : ::String, "codeInterpreterIdentifier", required: true

    # **Required.**
    # The identifier of the code interpreter session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The timestamp when the code interpreter session was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class StopRuntimeSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the session that you want to stop.
    member runtime_session_id : ::String, "runtimeSessionId", ignore_serialize: true, required: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"}

    # **Required.**
    # The ARN of the agent that contains the session that you want to stop.
    member agent_runtime_arn : ::String, "agentRuntimeArn", ignore_serialize: true, required: true, http: {location: :label, wire: "agentRuntimeArn"}

    # Optional qualifier to specify an agent alias, such as `prod`code> or
    # `dev`. If you don't provide a value, the DEFAULT alias is used.
    member qualifier : ::String, "qualifier", ignore_serialize: true, http: {location: :query, wire: "qualifier"}

    # Idempotent token used to identify the request. If you use the same
    # token with multiple requests, the same response is returned. Use
    # ClientToken to prevent the same request from being processed more than
    # once.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StopRuntimeSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the session that you requested to stop.
    member runtime_session_id : ::String, "runtimeSessionId", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Bedrock-AgentCore-Runtime-Session-Id"}

    # The status code of the request to stop the session.
    member status_code : ::Int32, "statusCode", ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  # Contains information about an update to a stream.
  module StreamUpdate
    module Readers
      define_variant_readers(
        {as_automation_stream_update, Variants::AutomationStreamUpdate, AWS::BedrockAgentCore::AutomationStreamUpdate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The update to an automation stream.
      class AutomationStreamUpdate
        getter value : AWS::BedrockAgentCore::AutomationStreamUpdate

        def initialize(@value : AWS::BedrockAgentCore::AutomationStreamUpdate)
        end

        include Readers
        override_variant_reader(as_automation_stream_update, AWS::BedrockAgentCore::AutomationStreamUpdate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::AutomationStreamUpdate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AutomationStreamUpdate | Unknown

    define_variant_factories(
      {automation_stream_update, AutomationStreamUpdate, AWS::BedrockAgentCore::AutomationStreamUpdate},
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
                 when "automationStreamUpdate" then Variants::AutomationStreamUpdate.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "StreamUpdate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StreamUpdate",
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
              in Variants::AutomationStreamUpdate then "automationStreamUpdate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::StreamUpdate::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::StreamUpdate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::StreamUpdate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::StreamUpdate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::StreamUpdate.to_json(__v, json) } }
        end
      end
    end
  end

  # Stripe Privy token request parameters.
  class StripePrivyTokenRequestInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path of the Stripe Privy API request.
    member request_path : ::String, "requestPath", required: true

    # **Required.**
    # Request body JSON for the Privy API call.
    member request_body : ::String, "requestBody", required: true

    # The host for the Privy API request. Defaults to "api.privy.io".
    member request_host : ::String, "requestHost"

    # Set to true to generate privy-authorization-signature.
    member include_authorization_signature : ::Bool, "includeAuthorizationSignature", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " request_path="
      @request_path.inspect(io)
      io << ", request_body="
      io << "[REDACTED]"
      io << ", request_host="
      @request_host.inspect(io)
      io << ", include_authorization_signature="
      @include_authorization_signature.inspect(io)
      io << ">"
    end
  end

  # Stripe Privy token response containing appId, basicAuthToken, and
  # optionally authorizationSignature.
  class StripePrivyTokenResponseOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Privy app ID for the privy-app-id header.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # Base64-encoded Basic Auth token (appId:appSecret) for the
    # Authorization header.
    member basic_auth_token : ::String, "basicAuthToken", required: true

    # Base64-encoded ECDSA P-256 authorization signature (only present when
    # includeAuthorizationSignature is true).
    member authorization_signature : ::String, "authorizationSignature"

    # Unix timestamp in milliseconds when the authorization signature
    # expires.
    member request_expiry : ::Int64, "requestExpiry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", basic_auth_token="
      io << "[REDACTED]"
      io << ", authorization_signature="
      io << "[REDACTED]"
      io << ", request_expiry="
      @request_expiry.inspect(io)
      io << ">"
    end
  end

  # Stripe token request parameters. This structure has no members. Set it
  # to request the Stripe restricted key that the payment credential
  # provider stores.
  #
  # A Stripe restricted key can access only the resources that the merchant
  # granted it in the Stripe Dashboard.
  class StripeTokenRequestInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Stripe token response, containing the restricted key and, when the
  # payment credential provider stores one, the publishable key.
  class StripeTokenResponseOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Stripe restricted key that the payment credential provider stores,
    # with the `rk_live_` or `rk_test_` prefix. Send it in the
    # `Authorization` header of Stripe API requests as a bearer token.
    member bearer_token : ::String, "bearerToken", required: true

    # The Stripe publishable key, with the `pk_live_` or `pk_test_` prefix.
    # Returned only when the payment credential provider stores one. A
    # publishable key is meant for browser code, such as the Stripe Payment
    # Element.
    member publishable_key : ::String, "publishableKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bearer_token="
      io << "[REDACTED]"
      io << ", publishable_key="
      @publishable_key.inspect(io)
      io << ">"
    end
  end

  struct SubscriptionRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The URL to the Marketplace listing where you can subscribe.
    member subscription_url : ::String, "subscriptionUrl"

    # The name of the product that requires a Marketplace subscription.
    member product_name : ::String, "productName"

    define_shape_methods
  end

  # Returned when you attempt a wallet operation against a Coinbase
  # Marketplace connector whose account does not hold an active Marketplace
  # subscription and is not within the legacy exception period. Subscribe to
  # the Marketplace listing before you retry the operation.
  class SubscriptionRequiredException < ServiceError
    json_error SubscriptionRequiredExceptionPayload, message: message, message_key: "message"
  end

  # The system prompt input, either as inline text or from a configuration
  # bundle.
  module SystemPromptConfig
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_configuration_bundle, Variants::ConfigurationBundle, AWS::BedrockAgentCore::SystemPromptConfigurationBundle},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The system prompt text provided inline.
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

      # The system prompt sourced from a configuration bundle version.
      class ConfigurationBundle
        getter value : AWS::BedrockAgentCore::SystemPromptConfigurationBundle

        def initialize(@value : AWS::BedrockAgentCore::SystemPromptConfigurationBundle)
        end

        include Readers
        override_variant_reader(as_configuration_bundle, AWS::BedrockAgentCore::SystemPromptConfigurationBundle)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::SystemPromptConfigurationBundle.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ConfigurationBundle | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {configuration_bundle, ConfigurationBundle, AWS::BedrockAgentCore::SystemPromptConfigurationBundle},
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
                 when "text"                then Variants::Text.new(pull)
                 when "configurationBundle" then Variants::ConfigurationBundle.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SystemPromptConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SystemPromptConfig",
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
              in Variants::Text                then "text"
              in Variants::ConfigurationBundle then "configurationBundle"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::SystemPromptConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::SystemPromptConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::SystemPromptConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::SystemPromptConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::SystemPromptConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # A system prompt sourced from a configuration bundle version.
  class SystemPromptConfigurationBundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration bundle.
    member bundle_arn : ::String, "bundleArn", required: true

    # **Required.**
    # The version identifier of the configuration bundle.
    member version_id : ::String, "versionId", required: true

    # **Required.**
    # The JSON path within the configuration bundle that contains the system
    # prompt.
    member system_prompt_json_path : ::String, "systemPromptJsonPath", required: true

    define_shape_methods
  end

  # Configuration for generating system prompt optimization recommendations.
  class SystemPromptRecommendationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The current system prompt to optimize.
    member system_prompt : AWS::BedrockAgentCore::SystemPromptConfig::Type, "systemPrompt", converter: AWS::BedrockAgentCore::SystemPromptConfig, required: true

    # **Required.**
    # The agent traces to analyze for generating recommendations.
    member agent_traces : AWS::BedrockAgentCore::AgentTracesConfig::Type, "agentTraces", converter: AWS::BedrockAgentCore::AgentTracesConfig, required: true

    # The evaluation configuration specifying which evaluator to use for
    # assessing recommendation quality.
    member evaluation_config : AWS::BedrockAgentCore::RecommendationEvaluationConfig, "evaluationConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " system_prompt="
      io << "[REDACTED]"
      io << ", agent_traces="
      io << "[REDACTED]"
      io << ", evaluation_config="
      @evaluation_config.inspect(io)
      io << ">"
    end
  end

  # The result of a system prompt recommendation, containing the optimized
  # prompt.
  class SystemPromptRecommendationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The optimized system prompt text generated by the recommendation.
    member recommended_system_prompt : ::String, "recommendedSystemPrompt"

    # The configuration bundle containing the recommended system prompt, if
    # the input was sourced from a configuration bundle.
    member configuration_bundle : AWS::BedrockAgentCore::RecommendationResultConfigurationBundle, "configurationBundle"

    # An explanation of why the recommendation was generated and what
    # patterns were identified in the agent traces.
    member explanation : ::String, "explanation"

    # The error code if the recommendation failed.
    member error_code : ::String, "errorCode"

    # The error message if the recommendation failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " recommended_system_prompt="
      io << "[REDACTED]"
      io << ", configuration_bundle="
      @configuration_bundle.inspect(io)
      io << ", explanation="
      @explanation.inspect(io)
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ">"
    end
  end

  # A reference to a gateway target.
  class TargetRef
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the gateway target.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::TaskStatus, TaskStatus,
    {Submitted, "submitted", ""},
    {Working, "working", ""},
    {Completed, "completed", ""},
    {Canceled, "canceled", ""},
    {Failed, "failed", ""},
  )

  struct ThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Reduce the frequency
  # of requests and try again.
  class ThrottledException < ServiceError
    json_error ThrottledExceptionPayload, message: message, message_key: "message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The exception that occurs when the request was denied due to request
  # throttling. This happens when you exceed the allowed request rate for an
  # operation. Reduce the frequency of requests or implement exponential
  # backoff retry logic in your application.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A single token balance entry.
  class TokenBalance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Raw balance in the smallest denomination (e.g., USDC base units where
    # 1 USDC = 1000000).
    member amount : ::String, "amount", required: true

    # **Required.**
    # Number of decimal places for the token (e.g., 6 for USDC).
    member decimals : ::Int32, "decimals", required: true

    # **Required.**
    # The supported token for this balance.
    member token : (AWS::BedrockAgentCore::InstrumentBalanceToken | ::String), "token", converter: AWS::BedrockAgentCore::Converters::InstrumentBalanceToken, required: true

    # **Required.**
    # The blockchain network family (ETHEREUM or SOLANA).
    member network : (AWS::BedrockAgentCore::CryptoWalletNetwork | ::String), "network", converter: AWS::BedrockAgentCore::Converters::CryptoWalletNetwork, required: true

    # **Required.**
    # The specific blockchain chain.
    member chain : (AWS::BedrockAgentCore::BlockchainChainId | ::String), "chain", converter: AWS::BedrockAgentCore::Converters::BlockchainChainId, required: true

    define_shape_methods
  end

  # The token consumption statistics for language model operations during
  # evaluation. Provides detailed breakdown of input, output, and total
  # tokens used for cost tracking and performance monitoring.
  class TokenUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of tokens consumed for input processing during the
    # evaluation. Includes tokens from the evaluation prompt, agent traces,
    # and any additional context provided to the evaluator model.
    member input_tokens : ::Int32, "inputTokens"

    # The number of tokens generated by the evaluator model in its response.
    # Includes tokens for the score, explanation, and any additional output
    # produced during the evaluation process.
    member output_tokens : ::Int32, "outputTokens"

    # The total number of tokens consumed during the evaluation, calculated
    # as the sum of input and output tokens. Used for cost calculation and
    # rate limiting within the service limits.
    member total_tokens : ::Int32, "totalTokens"

    define_shape_methods
  end

  # The collection of arguments that specify the operation to perform and
  # its parameters when invoking a tool in Amazon Bedrock AgentCore.
  # Different tools require different arguments, and this structure provides
  # a flexible way to pass the appropriate arguments to each tool type.
  class ToolArguments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The code to execute in a code interpreter session. This is the source
    # code in the specified programming language that will be executed by
    # the code interpreter.
    member code : ::String, "code"

    # The programming language of the code to execute. This tells the code
    # interpreter which language runtime to use for execution.
    member language : (AWS::BedrockAgentCore::ProgrammingLanguage | ::String), "language", converter: AWS::BedrockAgentCore::Converters::ProgrammingLanguage

    # Whether to clear the context for the tool.
    member clear_context : ::Bool, "clearContext"

    # The command to execute with the tool.
    member command : ::String, "command"

    # The path for the tool operation.
    member path : ::String, "path"

    # The paths for the tool operation.
    member paths : ::Array(::String), "paths"

    # The content for the tool operation.
    member content : ::Array(AWS::BedrockAgentCore::InputContentBlock), "content"

    # The directory path for the tool operation.
    member directory_path : ::String, "directoryPath"

    # The identifier of the task for the tool operation.
    member task_id : ::String, "taskId"

    # The runtime environment to use for code execution. If not specified,
    # defaults to `deno` for JavaScript and TypeScript.
    member runtime : (AWS::BedrockAgentCore::LanguageRuntime | ::String), "runtime", converter: AWS::BedrockAgentCore::Converters::LanguageRuntime

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      @code.inspect(io)
      io << ", language="
      @language.inspect(io)
      io << ", clear_context="
      @clear_context.inspect(io)
      io << ", command="
      @command.inspect(io)
      io << ", path="
      @path.inspect(io)
      io << ", paths="
      @paths.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", directory_path="
      @directory_path.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", runtime="
      @runtime.inspect(io)
      io << ">"
    end
  end

  # The tool description content.
  module ToolDescriptionConfig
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
      # The tool description as inline text.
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
            "ToolDescriptionConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolDescriptionConfig",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ToolDescriptionConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ToolDescriptionConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ToolDescriptionConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ToolDescriptionConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ToolDescriptionConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Tool descriptions sourced from a configuration bundle version.
  class ToolDescriptionConfigurationBundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration bundle.
    member bundle_arn : ::String, "bundleArn", required: true

    # **Required.**
    # The version identifier of the configuration bundle.
    member version_id : ::String, "versionId", required: true

    # **Required.**
    # The list of tool entries mapping tool names to their JSON paths within
    # the bundle.
    member tools : ::Array(AWS::BedrockAgentCore::ConfigurationBundleToolEntry), "tools", required: true

    define_shape_methods
  end

  # A tool description input containing the tool name and its current
  # description.
  class ToolDescriptionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tool.
    member tool_name : ::String, "toolName", required: true

    # **Required.**
    # The current description of the tool to optimize.
    member tool_description : AWS::BedrockAgentCore::ToolDescriptionConfig::Type, "toolDescription", converter: AWS::BedrockAgentCore::ToolDescriptionConfig, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_name="
      @tool_name.inspect(io)
      io << ", tool_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The output for a single tool description recommendation.
  class ToolDescriptionOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the tool.
    member tool_name : ::String, "toolName", required: true

    # The optimized tool description text generated by the recommendation.
    member recommended_tool_description : ::String, "recommendedToolDescription"

    # An explanation of why the recommendation was generated for this tool
    # and what patterns were identified in the agent traces.
    member explanation : ::String, "explanation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_name="
      @tool_name.inspect(io)
      io << ", recommended_tool_description="
      io << "[REDACTED]"
      io << ", explanation="
      @explanation.inspect(io)
      io << ">"
    end
  end

  # Configuration for generating tool description optimization
  # recommendations.
  class ToolDescriptionRecommendationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The current tool descriptions to optimize.
    member tool_description : AWS::BedrockAgentCore::ToolDescriptionSource::Type, "toolDescription", converter: AWS::BedrockAgentCore::ToolDescriptionSource, required: true

    # **Required.**
    # The agent traces to analyze for generating tool description
    # recommendations.
    member agent_traces : AWS::BedrockAgentCore::AgentTracesConfig::Type, "agentTraces", converter: AWS::BedrockAgentCore::AgentTracesConfig, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tool_description="
      io << "[REDACTED]"
      io << ", agent_traces="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The result of a tool description recommendation, containing optimized
  # descriptions.
  class ToolDescriptionRecommendationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tools with their recommended descriptions.
    member tools : ::Array(AWS::BedrockAgentCore::ToolDescriptionOutput), "tools"

    # The configuration bundle containing the recommended tool descriptions,
    # if the input was sourced from a configuration bundle.
    member configuration_bundle : AWS::BedrockAgentCore::RecommendationResultConfigurationBundle, "configurationBundle"

    # The error code if the recommendation failed.
    member error_code : ::String, "errorCode"

    # The error message if the recommendation failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tools="
      io << "[REDACTED]"
      io << ", configuration_bundle="
      @configuration_bundle.inspect(io)
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ">"
    end
  end

  # The source of tool descriptions, either inline text or from a
  # configuration bundle.
  module ToolDescriptionSource
    module Readers
      define_variant_readers(
        {as_tool_description_text, Variants::ToolDescriptionText, AWS::BedrockAgentCore::ToolDescriptionTextInput},
        {as_configuration_bundle, Variants::ConfigurationBundle, AWS::BedrockAgentCore::ToolDescriptionConfigurationBundle},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Tool descriptions provided as inline text.
      class ToolDescriptionText
        getter value : AWS::BedrockAgentCore::ToolDescriptionTextInput

        def initialize(@value : AWS::BedrockAgentCore::ToolDescriptionTextInput)
        end

        include Readers
        override_variant_reader(as_tool_description_text, AWS::BedrockAgentCore::ToolDescriptionTextInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ToolDescriptionTextInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Tool descriptions sourced from a configuration bundle version.
      class ConfigurationBundle
        getter value : AWS::BedrockAgentCore::ToolDescriptionConfigurationBundle

        def initialize(@value : AWS::BedrockAgentCore::ToolDescriptionConfigurationBundle)
        end

        include Readers
        override_variant_reader(as_configuration_bundle, AWS::BedrockAgentCore::ToolDescriptionConfigurationBundle)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::ToolDescriptionConfigurationBundle.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ToolDescriptionText | Variants::ConfigurationBundle | Unknown

    define_variant_factories(
      {tool_description_text, ToolDescriptionText, AWS::BedrockAgentCore::ToolDescriptionTextInput},
      {configuration_bundle, ConfigurationBundle, AWS::BedrockAgentCore::ToolDescriptionConfigurationBundle},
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
                 when "toolDescriptionText" then Variants::ToolDescriptionText.new(pull)
                 when "configurationBundle" then Variants::ConfigurationBundle.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ToolDescriptionSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolDescriptionSource",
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
              in Variants::ToolDescriptionText then "toolDescriptionText"
              in Variants::ConfigurationBundle then "configurationBundle"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ToolDescriptionSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ToolDescriptionSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ToolDescriptionSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ToolDescriptionSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ToolDescriptionSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Inline tool description input containing a list of tools.
  class ToolDescriptionTextInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of tool descriptions to optimize.
    member tools : ::Array(AWS::BedrockAgentCore::ToolDescriptionInput), "tools", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tools="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ToolName, ToolName,
    {ExecuteCode, "executeCode", ""},
    {ExecuteCommand, "executeCommand", ""},
    {ReadFiles, "readFiles", ""},
    {ListFiles, "listFiles", ""},
    {RemoveFiles, "removeFiles", ""},
    {WriteFiles, "writeFiles", ""},
    {StartCommandExecution, "startCommandExecution", ""},
    {GetTask, "getTask", ""},
    {StopTask, "stopTask", ""},
  )

  # Contains structured content from a tool result.
  class ToolResultStructuredContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the task that produced the result.
    member task_id : ::String, "taskId"

    # The status of the task that produced the result.
    member task_status : (AWS::BedrockAgentCore::TaskStatus | ::String), "taskStatus", converter: AWS::BedrockAgentCore::Converters::TaskStatus

    # The standard output from the tool execution.
    member stdout : ::String, "stdout"

    # The standard error output from the tool execution.
    member stderr : ::String, "stderr"

    # The exit code from the tool execution.
    member exit_code : ::Int32, "exitCode"

    # The execution time of the tool operation in milliseconds.
    member execution_time : ::Float64, "executionTime", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The MCP tools definition with a protocol version and inline content. The
  # `protocolVersion` identifies the MCP protocol version that the tools
  # conform to. This differs from `schemaVersion` in the server definition,
  # which identifies the server configuration schema format.
  class ToolsDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MCP protocol version that the tools conform to. This differs from
    # the `schemaVersion` field in the server definition, which identifies
    # the server configuration schema format.
    member protocol_version : ::String, "protocolVersion"

    # The inline content of the tools definition.
    member inline_content : ::String, "inlineContent"

    define_shape_methods
  end

  # Specifies a file system to mount into the session by providing exactly one
  # of the following:
  #
  # - `s3FilesConfiguration` - Mounts an Amazon Simple Storage Service (Amazon
  #   S3) Files access point.
  # - `efsConfiguration` - Mounts an Amazon Elastic File System (Amazon EFS)
  #   access point.
  module ToolsFileSystemConfiguration
    module Readers
      define_variant_readers(
        {as_s3_files_configuration, Variants::S3FilesConfiguration, AWS::BedrockAgentCore::S3FilesConfiguration},
        {as_efs_configuration, Variants::EfsConfiguration, AWS::BedrockAgentCore::EfsConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for mounting your own Amazon Simple Storage Service
      # (Amazon S3) Files access point into the session.
      class S3FilesConfiguration
        getter value : AWS::BedrockAgentCore::S3FilesConfiguration

        def initialize(@value : AWS::BedrockAgentCore::S3FilesConfiguration)
        end

        include Readers
        override_variant_reader(as_s3_files_configuration, AWS::BedrockAgentCore::S3FilesConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::S3FilesConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for mounting your own Amazon Elastic File System
      # (Amazon EFS) access point into the session.
      class EfsConfiguration
        getter value : AWS::BedrockAgentCore::EfsConfiguration

        def initialize(@value : AWS::BedrockAgentCore::EfsConfiguration)
        end

        include Readers
        override_variant_reader(as_efs_configuration, AWS::BedrockAgentCore::EfsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::EfsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3FilesConfiguration | Variants::EfsConfiguration | Unknown

    define_variant_factories(
      {s3_files_configuration, S3FilesConfiguration, AWS::BedrockAgentCore::S3FilesConfiguration},
      {efs_configuration, EfsConfiguration, AWS::BedrockAgentCore::EfsConfiguration},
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
                 when "s3FilesConfiguration" then Variants::S3FilesConfiguration.new(pull)
                 when "efsConfiguration"     then Variants::EfsConfiguration.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ToolsFileSystemConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ToolsFileSystemConfiguration",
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
              in Variants::S3FilesConfiguration then "s3FilesConfiguration"
              in Variants::EfsConfiguration     then "efsConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::ToolsFileSystemConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::ToolsFileSystemConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::ToolsFileSystemConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::ToolsFileSystemConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::ToolsFileSystemConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The trace source a dataset generation was started with.
  class TraceGenerationRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Where the generation reads sessions from, including the resolved time
    # window.
    member source_config : AWS::BedrockAgentCore::TraceSourceConfig::Type, "sourceConfig", converter: AWS::BedrockAgentCore::TraceSourceConfig

    # How the generation chooses sessions. Filters are returned as
    # submitted, with the resolved maximum turn count. Session and trace IDs
    # are returned as counts. If this is absent, the request had no
    # selection.
    member selection : AWS::BedrockAgentCore::GenerationSelectionRecord::Type, "selection", converter: AWS::BedrockAgentCore::GenerationSelectionRecord

    # How many scenarios the generation produces.
    member sampling : AWS::BedrockAgentCore::GenerationSamplingConfig, "sampling"

    # The reference fields the generation copies into the examples. If the
    # request didn't specify quality filters, the filters the generation
    # applies are returned here.
    member ground_truth : AWS::BedrockAgentCore::GroundTruthConfig, "groundTruth"

    # The sensitive data the generation masks in the examples.
    member redaction_configuration : AWS::BedrockAgentCore::RedactionConfiguration, "redactionConfiguration"

    define_shape_methods
  end

  # Settings for generating examples from your agent's traces.
  class TraceGenerationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Where to read the sessions from.
    member source_config : AWS::BedrockAgentCore::TraceSourceConfig::Type, "sourceConfig", converter: AWS::BedrockAgentCore::TraceSourceConfig, required: true

    # How to choose sessions from the source. If you don't specify a
    # selection, the generation uses every session in the source and time
    # window that has at most 100 turns.
    member selection : AWS::BedrockAgentCore::GenerationSelection::Type, "selection", converter: AWS::BedrockAgentCore::GenerationSelection

    # How many scenarios to generate from the selected sessions.
    member sampling : AWS::BedrockAgentCore::GenerationSamplingConfig, "sampling"

    # Reference fields to copy from the sessions into the examples. If you
    # don't specify this, the examples have no reference fields.
    member ground_truth : AWS::BedrockAgentCore::GroundTruthConfig, "groundTruth"

    # Sensitive data to mask in the examples. If you don't specify this,
    # nothing is redacted.
    member redaction_configuration : AWS::BedrockAgentCore::RedactionConfiguration, "redactionConfiguration"

    define_shape_methods
  end

  # Where a dataset generation reads sessions from. Specify exactly one
  # source.
  module TraceSourceConfig
    module Readers
      define_variant_readers(
        {as_cloud_watch_logs, Variants::CloudWatchLogs, AWS::BedrockAgentCore::CloudWatchLogsSourceConfig},
        {as_online_evaluation, Variants::OnlineEvaluation, AWS::BedrockAgentCore::OnlineEvaluationSourceConfig},
        {as_batch_evaluation, Variants::BatchEvaluation, AWS::BedrockAgentCore::BatchEvaluationSourceConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Reads sessions from CloudWatch Logs log groups.
      class CloudWatchLogs
        getter value : AWS::BedrockAgentCore::CloudWatchLogsSourceConfig

        def initialize(@value : AWS::BedrockAgentCore::CloudWatchLogsSourceConfig)
        end

        include Readers
        override_variant_reader(as_cloud_watch_logs, AWS::BedrockAgentCore::CloudWatchLogsSourceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::CloudWatchLogsSourceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reads sessions, with their evaluation results, from an online
      # evaluation configuration.
      class OnlineEvaluation
        getter value : AWS::BedrockAgentCore::OnlineEvaluationSourceConfig

        def initialize(@value : AWS::BedrockAgentCore::OnlineEvaluationSourceConfig)
        end

        include Readers
        override_variant_reader(as_online_evaluation, AWS::BedrockAgentCore::OnlineEvaluationSourceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::OnlineEvaluationSourceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reads sessions, with their evaluation results, from a batch
      # evaluation.
      class BatchEvaluation
        getter value : AWS::BedrockAgentCore::BatchEvaluationSourceConfig

        def initialize(@value : AWS::BedrockAgentCore::BatchEvaluationSourceConfig)
        end

        include Readers
        override_variant_reader(as_batch_evaluation, AWS::BedrockAgentCore::BatchEvaluationSourceConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentCore::BatchEvaluationSourceConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CloudWatchLogs | Variants::OnlineEvaluation | Variants::BatchEvaluation | Unknown

    define_variant_factories(
      {cloud_watch_logs, CloudWatchLogs, AWS::BedrockAgentCore::CloudWatchLogsSourceConfig},
      {online_evaluation, OnlineEvaluation, AWS::BedrockAgentCore::OnlineEvaluationSourceConfig},
      {batch_evaluation, BatchEvaluation, AWS::BedrockAgentCore::BatchEvaluationSourceConfig},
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
                 when "cloudWatchLogs"   then Variants::CloudWatchLogs.new(pull)
                 when "onlineEvaluation" then Variants::OnlineEvaluation.new(pull)
                 when "batchEvaluation"  then Variants::BatchEvaluation.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TraceSourceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TraceSourceConfig",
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
              in Variants::CloudWatchLogs   then "cloudWatchLogs"
              in Variants::OnlineEvaluation then "onlineEvaluation"
              in Variants::BatchEvaluation  then "batchEvaluation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::TraceSourceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::TraceSourceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::TraceSourceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::TraceSourceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::TraceSourceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # A range of turn counts. Each bound is from 1 to 100, and `min` can't be
  # greater than `max`.
  class TurnCountRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum number of turns.
    member min : ::Int32, "min"

    # The maximum number of turns. The default is 100.
    member max : ::Int32, "max"

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the JWT bearer token is invalid or not
  # found for OAuth bearer token based access
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UpdateABTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the A/B test to update.
    member ab_test_id : ::String, "abTestId", ignore_serialize: true, required: true, http: {location: :label, wire: "abTestId"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    # The updated name of the A/B test.
    member name : ::String, "name"

    # The updated description of the A/B test.
    member description : ::String, "description"

    # The updated list of variants.
    member variants : ::Array(AWS::BedrockAgentCore::Variant), "variants"

    # The updated gateway filter.
    member gateway_filter : AWS::BedrockAgentCore::GatewayFilter, "gatewayFilter"

    # The updated evaluation configuration.
    member evaluation_config : AWS::BedrockAgentCore::ABTestEvaluationConfig::Type, "evaluationConfig", converter: AWS::BedrockAgentCore::ABTestEvaluationConfig

    # The updated IAM role ARN.
    member role_arn : ::String, "roleArn"

    # The updated execution status to enable or disable the A/B test.
    member execution_status : (AWS::BedrockAgentCore::ABTestExecutionStatus | ::String), "executionStatus", converter: AWS::BedrockAgentCore::Converters::ABTestExecutionStatus

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateABTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated A/B test.
    member ab_test_id : ::String, "abTestId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated A/B test.
    member ab_test_arn : ::String, "abTestArn", required: true

    # **Required.**
    # The status of the A/B test.
    member status : (AWS::BedrockAgentCore::ABTestStatus | ::String), "status", converter: AWS::BedrockAgentCore::Converters::ABTestStatus, required: true

    # **Required.**
    # The execution status of the A/B test.
    member execution_status : (AWS::BedrockAgentCore::ABTestExecutionStatus | ::String), "executionStatus", converter: AWS::BedrockAgentCore::Converters::ABTestExecutionStatus, required: true

    # **Required.**
    # The timestamp when the A/B test was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateAgentInsightRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application that the Agent Insight belongs to.
    member application_name : ::String, "applicationName", ignore_serialize: true, required: true, http: {location: :query, wire: "applicationName"}

    # **Required.**
    # The unique identifier of the Agent Insight to update.
    member agent_insight_id : ::String, "agentInsightId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentInsightId"}

    # **Required.**
    # The archive status to apply to the Agent Insight. Valid values:
    #
    # - `ACTIVE` - Marks the insight as active.
    # - `ARCHIVED` - Marks the insight as archived.
    member archive_status : (AWS::BedrockAgentCore::AgentInsightArchiveStatus | ::String), "archiveStatus", converter: AWS::BedrockAgentCore::Converters::AgentInsightArchiveStatus, required: true

    define_shape_methods
  end

  class UpdateAgentInsightResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated Agent Insight.
    member agent_insight_id : ::String, "agentInsightId", required: true

    # **Required.**
    # The archive status of the updated Agent Insight. Valid values:
    #
    # - `ACTIVE` - The insight is active.
    # - `ARCHIVED` - The insight is archived.
    member archive_status : (AWS::BedrockAgentCore::AgentInsightArchiveStatus | ::String), "archiveStatus", converter: AWS::BedrockAgentCore::Converters::AgentInsightArchiveStatus, required: true

    # **Required.**
    # The date and time when the Agent Insight was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class UpdateBrowserStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the browser.
    member browser_identifier : ::String, "browserIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "browserIdentifier"}

    # **Required.**
    # The identifier of the browser session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    # **Required.**
    # The update to apply to the browser stream.
    member stream_update : AWS::BedrockAgentCore::StreamUpdate::Type, "streamUpdate", converter: AWS::BedrockAgentCore::StreamUpdate, required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateBrowserStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the browser.
    member browser_identifier : ::String, "browserIdentifier", required: true

    # **Required.**
    # The identifier of the browser session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    member streams : AWS::BedrockAgentCore::BrowserSessionStream, "streams", required: true

    # **Required.**
    # The time at which the browser stream was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The OAuth2.0 token or user ID that was used to generate the workload
  # access token used for initiating the user authorization flow to retrieve
  # OAuth2.0 tokens.
  module UserIdentifier
    module Readers
      define_variant_readers(
        {as_user_token, Variants::UserToken, ::String},
        {as_user_id, Variants::UserId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OAuth2.0 token issued by the user’s identity provider that was
      # used to generate the workload access token
      class UserToken
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user_token, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ID of the user for whom you have retrieved a workload access token
      # for
      class UserId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UserToken | Variants::UserId | Unknown

    define_variant_factories(
      {user_token, UserToken, ::String},
      {user_id, UserId, ::String},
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
                 when "userToken" then Variants::UserToken.new(pull)
                 when "userId"    then Variants::UserId.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UserIdentifier",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UserIdentifier",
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
              in Variants::UserToken then "userToken"
              in Variants::UserId    then "userId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentCore::UserIdentifier::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentCore::UserIdentifier.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentCore::UserIdentifier.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentCore::UserIdentifier.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentCore::UserIdentifier.to_json(__v, json) } }
        end
      end
    end
  end

  # A session associated with a user intent cluster.
  class UserIntentAffectedSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The user messages from this session that contributed to the intent
    # cluster.
    member user_messages : ::Array(::String), "userMessages", required: true

    define_shape_methods
  end

  # A cluster of similar user intents identified across sessions.
  class UserIntentCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the user intent cluster.
    member cluster_id : ::Int32, "clusterId", required: true

    # **Required.**
    # The name of the user intent cluster.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of the user intent pattern.
    member description : ::String, "description", required: true

    # **Required.**
    # The number of sessions with this user intent.
    member affected_session_count : ::Int32, "affectedSessionCount", required: true

    # **Required.**
    # The list of sessions with this user intent.
    member affected_sessions : ::Array(AWS::BedrockAgentCore::UserIntentAffectedSession), "affectedSessions", required: true

    define_shape_methods
  end

  # The user intent clustering result containing grouped user intents
  # identified across evaluated sessions.
  class UserIntentClusteringResultContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of user intent clusters identified across analyzed sessions.
    member user_intents : ::Array(AWS::BedrockAgentCore::UserIntentCluster), "userIntents", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member reason : (AWS::BedrockAgentCore::ValidationExceptionReason | ::String), "reason", converter: AWS::BedrockAgentCore::Converters::ValidationExceptionReason

    member field_list : ::Array(AWS::BedrockAgentCore::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The exception that occurs when the input fails to satisfy the
  # constraints specified by the service. Check the error message for
  # details about which input parameter is invalid and correct your request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field passed inside a request that resulted
  # in an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # A message describing why this field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentCore::ValidationExceptionReason, ValidationExceptionReason,
    {CannotParse, "CannotParse", ""},
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {IdempotentParameterMismatchException, "IdempotentParameterMismatchException", ""},
    {RootEventInOtherSession, "EventInOtherSession", ""},
    {ResourceConflict, "ResourceConflict", ""},
  )

  # A variant in an A/B test, representing either the control (C) or
  # treatment (T1) configuration.
  class Variant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the variant. Must be `C` for control or `T1` for
    # treatment.
    member name : ::String, "name", required: true

    # **Required.**
    # The percentage of traffic to route to this variant. Weights across all
    # variants must sum to 100.
    member weight : ::Int32, "weight", required: true

    # **Required.**
    # The configuration for this variant, including the configuration bundle
    # or target reference.
    member variant_configuration : AWS::BedrockAgentCore::VariantConfiguration, "variantConfiguration", required: true

    define_shape_methods
  end

  # The configuration for an A/B test variant.
  class VariantConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A reference to a configuration bundle version to use for this variant.
    member configuration_bundle : AWS::BedrockAgentCore::ConfigurationBundleRef, "configurationBundle"

    # A reference to a gateway target to route traffic to for this variant.
    member target : AWS::BedrockAgentCore::TargetRef, "target"

    define_shape_methods
  end

  # Statistical results for a treatment variant compared against the
  # control.
  class VariantResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the treatment variant.
    member variant_name : ::String, "variantName", required: true

    # **Required.**
    # The number of sessions evaluated for this variant.
    member sample_size : ::Int32, "sampleSize", required: true

    # **Required.**
    # The mean evaluation score for this variant.
    member mean : ::Float64, "mean", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Whether the observed difference is statistically significant.
    member is_significant : ::Bool, "isSignificant", required: true

    # The absolute change in mean score compared to the control variant.
    member absolute_change : ::Float64, "absoluteChange", converter: AWS::JSON::Float64Converter

    # The percentage change in mean score compared to the control variant.
    member percent_change : ::Float64, "percentChange", converter: AWS::JSON::Float64Converter

    # The p-value indicating the statistical significance of the observed
    # difference.
    member p_value : ::Float64, "pValue", converter: AWS::JSON::Float64Converter

    # The confidence interval for the observed difference.
    member confidence_interval : AWS::BedrockAgentCore::ConfidenceInterval, "confidenceInterval"

    define_shape_methods
  end

  # The configuration that defines the dimensions of a browser viewport in a
  # browser session. The viewport determines the visible area of web content
  # and affects how web pages are rendered and displayed. Proper viewport
  # configuration ensures that web content is displayed correctly for the
  # agent's browsing tasks.
  class ViewPort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The width of the viewport in pixels. This value determines the
    # horizontal dimension of the visible area. Valid values range from 800
    # to 1920 pixels.
    member width : ::Int32, "width", required: true

    # **Required.**
    # The height of the viewport in pixels. This value determines the
    # vertical dimension of the visible area. Valid values range from 600 to
    # 1080 pixels.
    member height : ::Int32, "height", required: true

    define_shape_methods
  end

  # The filters to apply to a web search.
  class WebSearchFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domains to include in or exclude from the results.
    member domain_filter : AWS::BedrockAgentCore::DomainFilter, "domainFilter"

    # The publication time range of the results.
    member published_date_filter : AWS::BedrockAgentCore::PublishedDateFilter, "publishedDateFilter"

    define_shape_methods
  end

  # A web search result.
  class WebSearchResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A text extract from the page.
    member text : ::String, "text", required: true

    # The title of the page.
    member title : ::String, "title"

    # The URL of the page.
    member url : ::String, "url"

    # The time the page was published. This field is absent when the
    # publication time is not known.
    member published_at : ::Time, "publishedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The geographic location to use for the web search.
  class WebSearchUserLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The two-letter ISO 3166-1 alpha-2 country code. The code is
    # case-insensitive.
    member country : ::String, "country"

    define_shape_methods
  end
end
