require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BedrockAgent
  # Contains details about the OpenAPI schema for the action group. For more
  # information, see [Action group OpenAPI
  # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
  # You can either include the schema directly in the `payload` field or you
  # can upload it to an S3 bucket and specify the S3 bucket location in the
  # `s3` field.
  module APISchema
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::BedrockAgent::S3Identifier},
        {as_payload, Variants::Payload, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains details about the S3 object containing the OpenAPI schema for
      # the action group. For more information, see [Action group OpenAPI
      # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
      class S3
        getter value : AWS::BedrockAgent::S3Identifier

        def initialize(@value : AWS::BedrockAgent::S3Identifier)
        end

        include Readers
        override_variant_reader(as_s3, AWS::BedrockAgent::S3Identifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::S3Identifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The JSON or YAML-formatted payload defining the OpenAPI schema for the
      # action group. For more information, see [Action group OpenAPI
      # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
      class Payload
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_payload, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Payload | Unknown

    define_variant_factories(
      {s3, S3, AWS::BedrockAgent::S3Identifier},
      {payload, Payload, ::String},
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
                 when "s3"      then Variants::S3.new(pull)
                 when "payload" then Variants::Payload.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "APISchema",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "APISchema",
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
              in Variants::S3      then "s3"
              in Variants::Payload then "payload"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::APISchema::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::APISchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::APISchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::APISchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::APISchema.to_json(__v, json) } }
        end
      end
    end
  end

  # The access level for an access control entry.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::AccessControlAccess, AccessControlAccess,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # The type of principal in an access control entry.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::AccessControlPrincipalType, AccessControlPrincipalType,
    {User, "USER", ""},
  )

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

  # Contains details about the Lambda function containing the business logic
  # that is carried out upon invoking the action or the custom control method
  # for handling the information elicited from the user.
  module ActionGroupExecutor
    module Readers
      define_variant_readers(
        {as_lambda, Variants::Lambda, ::String},
        {as_custom_control, Variants::CustomControl, (AWS::BedrockAgent::CustomControlMethod | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of the Lambda function containing the
      # business logic that is carried out upon invoking the action.
      class Lambda
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_lambda, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # To return the action group invocation results directly in the
      # `InvokeAgent` response, specify `RETURN_CONTROL`.
      class CustomControl
        getter value : (AWS::BedrockAgent::CustomControlMethod | ::String)

        def initialize(@value : (AWS::BedrockAgent::CustomControlMethod | ::String))
        end

        include Readers
        override_variant_reader(as_custom_control, (AWS::BedrockAgent::CustomControlMethod | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::Converters::CustomControlMethod.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgent::Converters::CustomControlMethod.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Lambda | Variants::CustomControl | Unknown

    define_variant_factories(
      {lambda, Lambda, ::String},
      {custom_control, CustomControl, (AWS::BedrockAgent::CustomControlMethod | ::String)},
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
                 when "lambda"        then Variants::Lambda.new(pull)
                 when "customControl" then Variants::CustomControl.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ActionGroupExecutor",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ActionGroupExecutor",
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
              in Variants::Lambda        then "lambda"
              in Variants::CustomControl then "customControl"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::ActionGroupExecutor::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::ActionGroupExecutor.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::ActionGroupExecutor.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::ActionGroupExecutor.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::ActionGroupExecutor.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ActionGroupSignature, ActionGroupSignature,
    {AmazonUserinput, "AMAZON.UserInput", ""},
    {AmazonCodeinterpreter, "AMAZON.CodeInterpreter", ""},
    {AnthropicComputer, "ANTHROPIC.Computer", ""},
    {AnthropicBash, "ANTHROPIC.Bash", ""},
    {AnthropicTexteditor, "ANTHROPIC.TextEditor", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ActionGroupState, ActionGroupState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains details about an action group.
  class ActionGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the action group.
    member action_group_id : ::String, "actionGroupId", required: true

    # **Required.**
    # The name of the action group.
    member action_group_name : ::String, "actionGroupName", required: true

    # **Required.**
    # Specifies whether the action group is available for the agent to
    # invoke or not when sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member action_group_state : (AWS::BedrockAgent::ActionGroupState | ::String), "actionGroupState", converter: AWS::BedrockAgent::Converters::ActionGroupState, required: true

    # **Required.**
    # The time at which the action group was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the action group.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains details about an agent.
  class Agent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The name of the agent.
    member agent_name : ::String, "agentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the agent.
    member agent_arn : ::String, "agentArn", required: true

    # **Required.**
    # The version of the agent.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The status of the agent and whether it is ready for use. The following
    # statuses are possible:
    #
    # - CREATING – The agent is being created.
    # - PREPARING – The agent is being prepared.
    # - PREPARED – The agent is prepared and ready to be invoked.
    # - NOT_PREPARED – The agent has been created but not yet prepared.
    # - FAILED – The agent API operation failed.
    # - UPDATING – The agent is being updated.
    # - DELETING – The agent is being deleted.
    member agent_status : (AWS::BedrockAgent::AgentStatus | ::String), "agentStatus", converter: AWS::BedrockAgent::Converters::AgentStatus, required: true

    # **Required.**
    # The number of seconds for which Amazon Bedrock keeps information about
    # a user's conversation with the agent.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Bedrock deletes any data provided before the timeout.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role with permissions to
    # invoke API operations on the agent.
    member agent_resource_role_arn : ::String, "agentResourceRoleArn", required: true

    # **Required.**
    # The time at which the agent was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the agent was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # Instructions that tell the agent what it should do and how it should
    # interact with users.
    member instruction : ::String, "instruction"

    # The foundation model used for orchestration by the agent.
    member foundation_model : ::String, "foundationModel"

    # The description of the agent.
    member description : ::String, "description"

    # Specifies the orchestration strategy for the agent.
    member orchestration_type : (AWS::BedrockAgent::OrchestrationType | ::String), "orchestrationType", converter: AWS::BedrockAgent::Converters::OrchestrationType

    # Contains custom orchestration configurations for the agent.
    member custom_orchestration : AWS::BedrockAgent::CustomOrchestration, "customOrchestration"

    # The Amazon Resource Name (ARN) of the KMS key that encrypts the agent.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The time at which the agent was last prepared.
    member prepared_at : ::Time, "preparedAt", converter: AWS::JSON::DateTimeStringConverter

    # Contains reasons that the agent-related API that you invoked failed.
    member failure_reasons : ::Array(::String), "failureReasons"

    # Contains recommended actions to take for the agent-related API that
    # you invoked to succeed.
    member recommended_actions : ::Array(::String), "recommendedActions"

    # Contains configurations to override prompt templates in different
    # parts of an agent sequence. For more information, see [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    member prompt_override_configuration : AWS::BedrockAgent::PromptOverrideConfiguration, "promptOverrideConfiguration"

    # Details about the guardrail associated with the agent.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    # Contains memory configuration for the agent.
    member memory_configuration : AWS::BedrockAgent::MemoryConfiguration, "memoryConfiguration"

    # The agent's collaboration settings.
    member agent_collaboration : (AWS::BedrockAgent::AgentCollaboration | ::String), "agentCollaboration", converter: AWS::BedrockAgent::Converters::AgentCollaboration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_name="
      @agent_name.inspect(io)
      io << ", agent_arn="
      @agent_arn.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", agent_status="
      @agent_status.inspect(io)
      io << ", idle_session_ttl_in_seconds="
      @idle_session_ttl_in_seconds.inspect(io)
      io << ", agent_resource_role_arn="
      @agent_resource_role_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", foundation_model="
      @foundation_model.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", orchestration_type="
      @orchestration_type.inspect(io)
      io << ", custom_orchestration="
      @custom_orchestration.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", prepared_at="
      @prepared_at.inspect(io)
      io << ", failure_reasons="
      @failure_reasons.inspect(io)
      io << ", recommended_actions="
      @recommended_actions.inspect(io)
      io << ", prompt_override_configuration="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", memory_configuration="
      @memory_configuration.inspect(io)
      io << ", agent_collaboration="
      @agent_collaboration.inspect(io)
      io << ">"
    end
  end

  # Contains details about an action group.
  class AgentActionGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent to which the action group belongs.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The version of the agent to which the action group belongs.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The unique identifier of the action group.
    member action_group_id : ::String, "actionGroupId", required: true

    # **Required.**
    # The name of the action group.
    member action_group_name : ::String, "actionGroupName", required: true

    # **Required.**
    # The time at which the action group was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the action group was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Specifies whether the action group is available for the agent to
    # invoke or not when sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member action_group_state : (AWS::BedrockAgent::ActionGroupState | ::String), "actionGroupState", converter: AWS::BedrockAgent::Converters::ActionGroupState, required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # The description of the action group.
    member description : ::String, "description"

    # If this field is set as `AMAZON.UserInput`, the agent can request the
    # user for additional information when trying to complete a task. The
    # `description`, `apiSchema`, and `actionGroupExecutor` fields must be
    # blank for this action group.
    #
    # During orchestration, if the agent determines that it needs to invoke
    # an API in an action group, but doesn't have enough information to
    # complete the API request, it will invoke this action group instead and
    # return an
    # [Observation](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Observation.html)
    # reprompting the user for more information.
    member parent_action_signature : (AWS::BedrockAgent::ActionGroupSignature | ::String), "parentActionSignature", converter: AWS::BedrockAgent::Converters::ActionGroupSignature

    # The configuration settings for a computer use action.
    #
    # **Important:**
    #
    # Computer use is a new Anthropic Claude model capability (in beta)
    # available with Claude 3.7 Sonnet and Claude 3.5 Sonnet v2 only. For
    # more information, see [Configure an Amazon Bedrock Agent to complete
    # tasks with computer use
    # tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-computer-use.html).
    member parent_action_group_signature_params : ::Hash(::String, ::String), "parentActionGroupSignatureParams"

    # The Amazon Resource Name (ARN) of the Lambda function containing the
    # business logic that is carried out upon invoking the action or the
    # custom control method for handling the information elicited from the
    # user.
    member action_group_executor : AWS::BedrockAgent::ActionGroupExecutor::Type, "actionGroupExecutor", converter: AWS::BedrockAgent::ActionGroupExecutor

    # Contains either details about the S3 object containing the OpenAPI
    # schema for the action group or the JSON or YAML-formatted payload
    # defining the schema. For more information, see [Action group OpenAPI
    # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
    member api_schema : AWS::BedrockAgent::APISchema::Type, "apiSchema", converter: AWS::BedrockAgent::APISchema

    # Defines functions that each define parameters that the agent needs to
    # invoke from the user. Each function represents an action in an action
    # group.
    member function_schema : AWS::BedrockAgent::FunctionSchema::Type, "functionSchema", converter: AWS::BedrockAgent::FunctionSchema

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", action_group_id="
      @action_group_id.inspect(io)
      io << ", action_group_name="
      @action_group_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", action_group_state="
      @action_group_state.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", parent_action_signature="
      @parent_action_signature.inspect(io)
      io << ", parent_action_group_signature_params="
      @parent_action_group_signature_params.inspect(io)
      io << ", action_group_executor="
      @action_group_executor.inspect(io)
      io << ", api_schema="
      io << "[REDACTED]"
      io << ", function_schema="
      @function_schema.inspect(io)
      io << ">"
    end
  end

  # Contains details about an alias of an agent.
  class AgentAlias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The unique identifier of the alias of the agent.
    member agent_alias_id : ::String, "agentAliasId", required: true

    # **Required.**
    # The name of the alias of the agent.
    member agent_alias_name : ::String, "agentAliasName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alias of the agent.
    member agent_alias_arn : ::String, "agentAliasArn", required: true

    # **Required.**
    # Contains details about the routing configuration of the alias.
    member routing_configuration : ::Array(AWS::BedrockAgent::AgentAliasRoutingConfigurationListItem), "routingConfiguration", required: true

    # **Required.**
    # The time at which the alias of the agent was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the alias was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status of the alias of the agent and whether it is ready for use.
    # The following statuses are possible:
    #
    # - CREATING – The agent alias is being created.
    # - PREPARED – The agent alias is finished being created or updated
    #   and is ready to be invoked.
    # - FAILED – The agent alias API operation failed.
    # - UPDATING – The agent alias is being updated.
    # - DELETING – The agent alias is being deleted.
    # - DISSOCIATED - The agent alias has no version associated with it.
    member agent_alias_status : (AWS::BedrockAgent::AgentAliasStatus | ::String), "agentAliasStatus", converter: AWS::BedrockAgent::Converters::AgentAliasStatus, required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # The description of the alias of the agent.
    member description : ::String, "description"

    # Contains details about the history of the alias.
    member agent_alias_history_events : ::Array(AWS::BedrockAgent::AgentAliasHistoryEvent), "agentAliasHistoryEvents"

    # Information on the failure of Provisioned Throughput assigned to an
    # agent alias.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The invocation state for the agent alias. If the agent alias is
    # running, the value is `ACCEPT_INVOCATIONS`. If the agent alias is
    # paused, the value is `REJECT_INVOCATIONS`. Use the `UpdateAgentAlias`
    # operation to change the invocation state.
    member alias_invocation_state : (AWS::BedrockAgent::AliasInvocationState | ::String), "aliasInvocationState", converter: AWS::BedrockAgent::Converters::AliasInvocationState

    define_shape_methods
  end

  # Contains details about the history of the alias.
  class AgentAliasHistoryEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains details about the version of the agent with which the alias
    # is associated.
    member routing_configuration : ::Array(AWS::BedrockAgent::AgentAliasRoutingConfigurationListItem), "routingConfiguration"

    # The date that the alias stopped being associated to the version in the
    # `routingConfiguration` object
    member end_date : ::Time, "endDate", converter: AWS::JSON::DateTimeStringConverter

    # The date that the alias began being associated to the version in the
    # `routingConfiguration` object.
    member start_date : ::Time, "startDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains details about the routing configuration of the alias.
  class AgentAliasRoutingConfigurationListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The version of the agent with which the alias is associated.
    member agent_version : ::String, "agentVersion"

    # Information on the Provisioned Throughput assigned to an agent alias.
    member provisioned_throughput : ::String, "provisionedThroughput"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::AgentAliasStatus, AgentAliasStatus,
    {Creating, "CREATING", ""},
    {Prepared, "PREPARED", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Dissociated, "DISSOCIATED", ""},
  )

  # Contains details about an alias of an agent.
  class AgentAliasSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about
    member agent_alias_id : ::String, "agentAliasId", required: true

    # **Required.**
    # The name of the alias.
    member agent_alias_name : ::String, "agentAliasName", required: true

    # **Required.**
    # The status of the alias.
    member agent_alias_status : (AWS::BedrockAgent::AgentAliasStatus | ::String), "agentAliasStatus", converter: AWS::BedrockAgent::Converters::AgentAliasStatus, required: true

    # **Required.**
    # The time at which the alias of the agent was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the alias was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the alias.
    member description : ::String, "description"

    # Contains details about the version of the agent with which the alias
    # is associated.
    member routing_configuration : ::Array(AWS::BedrockAgent::AgentAliasRoutingConfigurationListItem), "routingConfiguration"

    # The invocation state for the agent alias. If the agent alias is
    # running, the value is `ACCEPT_INVOCATIONS`. If the agent alias is
    # paused, the value is `REJECT_INVOCATIONS`. Use the `UpdateAgentAlias`
    # operation to change the invocation state.
    member alias_invocation_state : (AWS::BedrockAgent::AliasInvocationState | ::String), "aliasInvocationState", converter: AWS::BedrockAgent::Converters::AliasInvocationState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::AgentCollaboration, AgentCollaboration,
    {Supervisor, "SUPERVISOR", ""},
    {SupervisorRouter, "SUPERVISOR_ROUTER", ""},
    {Disabled, "DISABLED", ""},
  )

  # An agent collaborator.
  class AgentCollaborator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The collaborator's agent ID.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The collaborator's agent version.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The collaborator's agent descriptor.
    member agent_descriptor : AWS::BedrockAgent::AgentDescriptor, "agentDescriptor", required: true

    # **Required.**
    # The collaborator's collaborator ID.
    member collaborator_id : ::String, "collaboratorId", required: true

    # **Required.**
    # The collaborator's instructions.
    member collaboration_instruction : ::String, "collaborationInstruction", required: true

    # **Required.**
    # The collaborator's collaborator name.
    member collaborator_name : ::String, "collaboratorName", required: true

    # **Required.**
    # When the collaborator was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the collaborator was updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The collaborator's relay conversation history.
    member relay_conversation_history : (AWS::BedrockAgent::RelayConversationHistory | ::String), "relayConversationHistory", converter: AWS::BedrockAgent::Converters::RelayConversationHistory

    # The collaborator's client token.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", agent_descriptor="
      @agent_descriptor.inspect(io)
      io << ", collaborator_id="
      @collaborator_id.inspect(io)
      io << ", collaboration_instruction="
      io << "[REDACTED]"
      io << ", collaborator_name="
      @collaborator_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", relay_conversation_history="
      @relay_conversation_history.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # An agent collaborator summary.
  class AgentCollaboratorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The collaborator's agent ID.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The collaborator's agent version.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The collaborator's ID.
    member collaborator_id : ::String, "collaboratorId", required: true

    # **Required.**
    # The collaborator's agent descriptor.
    member agent_descriptor : AWS::BedrockAgent::AgentDescriptor, "agentDescriptor", required: true

    # **Required.**
    # The collaborator's collaboration instruction.
    member collaboration_instruction : ::String, "collaborationInstruction", required: true

    # **Required.**
    # The collaborator's relay conversation history.
    member relay_conversation_history : (AWS::BedrockAgent::RelayConversationHistory | ::String), "relayConversationHistory", converter: AWS::BedrockAgent::Converters::RelayConversationHistory, required: true

    # **Required.**
    # The collaborator's name.
    member collaborator_name : ::String, "collaboratorName", required: true

    # **Required.**
    # When the collaborator was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the collaborator was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", collaborator_id="
      @collaborator_id.inspect(io)
      io << ", agent_descriptor="
      @agent_descriptor.inspect(io)
      io << ", collaboration_instruction="
      io << "[REDACTED]"
      io << ", relay_conversation_history="
      @relay_conversation_history.inspect(io)
      io << ", collaborator_name="
      @collaborator_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ">"
    end
  end

  # An agent descriptor.
  class AgentDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The agent's alias ARN.
    member alias_arn : ::String, "aliasArn"

    define_shape_methods
  end

  # Defines an agent node in your flow. You specify the agent to invoke at
  # this point in the flow. For more information, see [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  class AgentFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the alias of the agent to invoke.
    member agent_alias_arn : ::String, "agentAliasArn", default: "", required: true

    define_shape_methods
  end

  # Contains details about a knowledge base that is associated with an
  # agent.
  class AgentKnowledgeBase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent with which the knowledge base is
    # associated.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The version of the agent with which the knowledge base is associated.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The unique identifier of the association between the agent and the
    # knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The description of the association between the agent and the knowledge
    # base.
    member description : ::String, "description", required: true

    # **Required.**
    # The time at which the association between the agent and the knowledge
    # base was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the association between the agent and the knowledge
    # base was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Specifies whether to use the knowledge base or not when sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member knowledge_base_state : (AWS::BedrockAgent::KnowledgeBaseState | ::String), "knowledgeBaseState", converter: AWS::BedrockAgent::Converters::KnowledgeBaseState, required: true

    define_shape_methods
  end

  # Contains details about a knowledge base associated with an agent.
  class AgentKnowledgeBaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base associated with an agent.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # Specifies whether the agent uses the knowledge base or not when
    # sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member knowledge_base_state : (AWS::BedrockAgent::KnowledgeBaseState | ::String), "knowledgeBaseState", converter: AWS::BedrockAgent::Converters::KnowledgeBaseState, required: true

    # **Required.**
    # The time at which the knowledge base associated with an agent was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the knowledge base associated with an agent.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::AgentStatus, AgentStatus,
    {Creating, "CREATING", ""},
    {Preparing, "PREPARING", ""},
    {Prepared, "PREPARED", ""},
    {NotPrepared, "NOT_PREPARED", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Versioning, "VERSIONING", ""},
    {Updating, "UPDATING", ""},
  )

  # Contains details about an agent.
  class AgentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The name of the agent.
    member agent_name : ::String, "agentName", required: true

    # **Required.**
    # The status of the agent.
    member agent_status : (AWS::BedrockAgent::AgentStatus | ::String), "agentStatus", converter: AWS::BedrockAgent::Converters::AgentStatus, required: true

    # **Required.**
    # The time at which the agent was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the agent.
    member description : ::String, "description"

    # The latest version of the agent.
    member latest_agent_version : ::String, "latestAgentVersion"

    # Details about the guardrail associated with the agent.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    define_shape_methods
  end

  # Contains details about a version of an agent.
  class AgentVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent that the version belongs to.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The name of the agent that the version belongs to.
    member agent_name : ::String, "agentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the agent that the version belongs
    # to.
    member agent_arn : ::String, "agentArn", required: true

    # **Required.**
    # The version number.
    member version : ::String, "version", required: true

    # **Required.**
    # The status of the agent that the version belongs to.
    member agent_status : (AWS::BedrockAgent::AgentStatus | ::String), "agentStatus", converter: AWS::BedrockAgent::Converters::AgentStatus, required: true

    # **Required.**
    # The number of seconds for which Amazon Bedrock keeps information about
    # a user's conversation with the agent.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Bedrock deletes any data provided before the timeout.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role with permissions to
    # invoke API operations on the agent.
    member agent_resource_role_arn : ::String, "agentResourceRoleArn", required: true

    # **Required.**
    # The time at which the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the version was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The instructions provided to the agent.
    member instruction : ::String, "instruction"

    # The foundation model that the version invokes.
    member foundation_model : ::String, "foundationModel"

    # The description of the version.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that encrypts the agent.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # A list of reasons that the API operation on the version failed.
    member failure_reasons : ::Array(::String), "failureReasons"

    # A list of recommended actions to take for the failed API operation on
    # the version to succeed.
    member recommended_actions : ::Array(::String), "recommendedActions"

    # Contains configurations to override prompt templates in different
    # parts of an agent sequence. For more information, see [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    member prompt_override_configuration : AWS::BedrockAgent::PromptOverrideConfiguration, "promptOverrideConfiguration"

    # Details about the guardrail associated with the agent.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    # Contains details of the memory configuration on the version of the
    # agent.
    member memory_configuration : AWS::BedrockAgent::MemoryConfiguration, "memoryConfiguration"

    # The agent's collaboration settings.
    member agent_collaboration : (AWS::BedrockAgent::AgentCollaboration | ::String), "agentCollaboration", converter: AWS::BedrockAgent::Converters::AgentCollaboration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_name="
      @agent_name.inspect(io)
      io << ", agent_arn="
      @agent_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", agent_status="
      @agent_status.inspect(io)
      io << ", idle_session_ttl_in_seconds="
      @idle_session_ttl_in_seconds.inspect(io)
      io << ", agent_resource_role_arn="
      @agent_resource_role_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", foundation_model="
      @foundation_model.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", failure_reasons="
      @failure_reasons.inspect(io)
      io << ", recommended_actions="
      @recommended_actions.inspect(io)
      io << ", prompt_override_configuration="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", memory_configuration="
      @memory_configuration.inspect(io)
      io << ", agent_collaboration="
      @agent_collaboration.inspect(io)
      io << ">"
    end
  end

  # Contains details about a version of an agent.
  class AgentVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the agent to which the version belongs.
    member agent_name : ::String, "agentName", required: true

    # **Required.**
    # The status of the agent to which the version belongs.
    member agent_status : (AWS::BedrockAgent::AgentStatus | ::String), "agentStatus", converter: AWS::BedrockAgent::Converters::AgentStatus, required: true

    # **Required.**
    # The version of the agent.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The time at which the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the version was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the version of the agent.
    member description : ::String, "description"

    # Details about the guardrail associated with the agent.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    define_shape_methods
  end

  # Enum representing the invocation state of an agent alias
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::AliasInvocationState, AliasInvocationState,
    {AcceptInvocations, "ACCEPT_INVOCATIONS", "Agent is actively processing requests"},
    {RejectInvocations, "REJECT_INVOCATIONS", "Agent is paused and will not accept new requests"},
  )

  # Defines tools, at least one of which must be requested by the model. No
  # text is generated but the results of tool use are sent back to the model
  # to help generate a response. For more information, see [Use a tool to
  # complete an Amazon Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
  class AnyToolChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class AssociateAgentCollaboratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The agent's ID.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # An agent version.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The alias of the collaborator agent.
    member agent_descriptor : AWS::BedrockAgent::AgentDescriptor, "agentDescriptor", required: true

    # **Required.**
    # A name for the collaborator.
    member collaborator_name : ::String, "collaboratorName", required: true

    # **Required.**
    # Instruction for the collaborator.
    member collaboration_instruction : ::String, "collaborationInstruction", required: true

    # A relay conversation history for the collaborator.
    member relay_conversation_history : (AWS::BedrockAgent::RelayConversationHistory | ::String), "relayConversationHistory", converter: AWS::BedrockAgent::Converters::RelayConversationHistory

    # A client token.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", agent_descriptor="
      @agent_descriptor.inspect(io)
      io << ", collaborator_name="
      @collaborator_name.inspect(io)
      io << ", collaboration_instruction="
      io << "[REDACTED]"
      io << ", relay_conversation_history="
      @relay_conversation_history.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class AssociateAgentCollaboratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the collaborator.
    member agent_collaborator : AWS::BedrockAgent::AgentCollaborator, "agentCollaborator", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_collaborator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateAgentKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent with which you want to associate
    # the knowledge base.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent with which you want to associate the
    # knowledge base.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The unique identifier of the knowledge base to associate with the
    # agent.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # A description of what the agent should use the knowledge base for.
    member description : ::String, "description", required: true

    # Specifies whether to use the knowledge base or not when sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member knowledge_base_state : (AWS::BedrockAgent::KnowledgeBaseState | ::String), "knowledgeBaseState", converter: AWS::BedrockAgent::Converters::KnowledgeBaseState

    define_shape_methods
  end

  class AssociateAgentKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the knowledge base that has been associated
    # with the agent.
    member agent_knowledge_base : AWS::BedrockAgent::AgentKnowledgeBase, "agentKnowledgeBase", required: true

    define_shape_methods
  end

  # Configuration settings for processing audio content in multimodal
  # knowledge bases.
  class AudioConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for segmenting audio content during processing.
    member segmentation_configuration : AWS::BedrockAgent::AudioSegmentationConfiguration, "segmentationConfiguration", required: true

    define_shape_methods
  end

  # Configuration for audio extraction.
  class AudioExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether audio extraction is enabled or disabled.
    member audio_extraction_status : (AWS::BedrockAgent::EnabledOrDisabledState | ::String), "audioExtractionStatus", converter: AWS::BedrockAgent::Converters::EnabledOrDisabledState, required: true

    define_shape_methods
  end

  # Configuration for segmenting audio content during multimodal knowledge
  # base ingestion. Determines how audio files are divided into chunks for
  # processing.
  class AudioSegmentationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The duration in seconds for each audio segment. Audio files will be
    # divided into chunks of this length for processing.
    member fixed_length_duration : ::Int32, "fixedLengthDuration", required: true

    define_shape_methods
  end

  # Defines tools. The model automatically decides whether to call a tool or
  # to generate text instead. For more information, see [Use a tool to
  # complete an Amazon Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
  class AutoToolChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Contains configurations for using Amazon Bedrock Data Automation as the
  # parser for ingesting your data sources.
  class BedrockDataAutomationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to enable parsing of multimodal data, including both
    # text and/or images.
    member parsing_modality : (AWS::BedrockAgent::ParsingModality | ::String), "parsingModality", converter: AWS::BedrockAgent::Converters::ParsingModality

    define_shape_methods
  end

  # The vector configuration details for the Bedrock embeddings model.
  class BedrockEmbeddingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The dimensions details for the vector configuration used on the
    # Bedrock embeddings model.
    member dimensions : ::Int32, "dimensions"

    # The data type for the vectors when using a model to convert text into
    # vector embeddings. The model must support the specified data type for
    # vector embeddings. Floating-point (float32) is the default data type,
    # and is supported by most models for vector embeddings. See [Supported
    # embeddings
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-supported.html)
    # for information on the available models and their vector data types.
    member embedding_data_type : (AWS::BedrockAgent::EmbeddingDataType | ::String), "embeddingDataType", converter: AWS::BedrockAgent::Converters::EmbeddingDataType

    # **Deprecated since 2026-09-01.** Use Managed Knowledge Base's
    # modelConfiguration field.
    # https://docs.aws.amazon.com/bedrock/latest/userguide/kb-build-managed.html
    #
    # Configuration settings for processing audio content in multimodal
    # knowledge bases.
    #
    # **Important:**
    #
    # This field is deprecated. Use `modelConfiguration` instead.
    member audio : ::Array(AWS::BedrockAgent::AudioConfiguration), "audio"

    # **Deprecated since 2026-09-01.** Use Managed Knowledge Base's
    # modelConfiguration field.
    # https://docs.aws.amazon.com/bedrock/latest/userguide/kb-build-managed.html
    #
    # Configuration settings for processing video content in multimodal
    # knowledge bases.
    #
    # **Important:**
    #
    # This field is deprecated. Use `modelConfiguration` instead.
    member video : ::Array(AWS::BedrockAgent::VideoConfiguration), "video"

    # Model-specific configuration for the embedding model, provided as a
    # JSON object. Use this field to specify settings that apply to the
    # embedding model that you selected, such as how audio and video files
    # are divided into segments.
    #
    # The fields that this object accepts depend on the embedding model. For
    # the settings that each model accepts, see the documentation for that
    # model.
    #
    # For an example of a
    # [CreateKnowledgeBase](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateKnowledgeBase.html)
    # request that uses this field to configure a multimodal embedding
    # model, see the
    # [Examples](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateKnowledgeBase.html#API_agent_CreateKnowledgeBase_Examples)
    # section of
    # [CreateKnowledgeBase](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateKnowledgeBase.html).
    member model_configuration : ::AWS::Document, "modelConfiguration"

    define_shape_methods
  end

  # Settings for a foundation model used to parse documents for a data
  # source.
  class BedrockFoundationModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the foundation model to use for parsing.
    member model_arn : ::String, "modelArn", required: true

    # Instructions for interpreting the contents of a document.
    member parsing_prompt : AWS::BedrockAgent::ParsingPrompt, "parsingPrompt"

    # Specifies whether to enable parsing of multimodal data, including both
    # text and/or images.
    member parsing_modality : (AWS::BedrockAgent::ParsingModality | ::String), "parsingModality", converter: AWS::BedrockAgent::Converters::ParsingModality

    define_shape_methods
  end

  # Context enrichment configuration is used to provide additional context
  # to the RAG application using Amazon Bedrock foundation models.
  class BedrockFoundationModelContextEnrichmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The enrichment stategy used to provide additional context. For
    # example, Neptune GraphRAG uses Amazon Bedrock foundation models to
    # perform chunk entity extraction.
    member enrichment_strategy_configuration : AWS::BedrockAgent::EnrichmentStrategyConfiguration, "enrichmentStrategyConfiguration", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the model used to create vector
    # embeddings for the knowledge base.
    member model_arn : ::String, "modelArn", required: true

    define_shape_methods
  end

  # Contains information about content defined inline in bytes.
  class ByteContentDoc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The MIME type of the content. For a list of MIME types, see [Media
    # Types](https://www.iana.org/assignments/media-types/media-types.xhtml).
    # The following MIME types are supported:
    #
    # - text/plain
    # - text/html
    # - text/csv
    # - text/vtt
    # - message/rfc822
    # - application/xhtml+xml
    # - application/pdf
    # - application/msword
    # - application/vnd.ms-word.document.macroenabled.12
    # - application/vnd.ms-word.template.macroenabled.12
    # - application/vnd.ms-excel
    # - application/vnd.ms-excel.addin.macroenabled.12
    # - application/vnd.ms-excel.sheet.macroenabled.12
    # - application/vnd.ms-excel.template.macroenabled.12
    # - application/vnd.ms-excel.sheet.binary.macroenabled.12
    # - application/vnd.ms-spreadsheetml
    # - application/vnd.openxmlformats-officedocument.spreadsheetml.sheet
    # - application/vnd.openxmlformats-officedocument.spreadsheetml.template
    # - application/vnd.openxmlformats-officedocument.wordprocessingml.document
    # - application/vnd.openxmlformats-officedocument.wordprocessingml.template
    member mime_type : ::String, "mimeType", required: true

    # **Required.**
    # The base64-encoded string of the content.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mime_type="
      @mime_type.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Indicates where a cache checkpoint is located. All information before
  # this checkpoint is cached to be accessed on subsequent requests.
  class CachePointBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates that the CachePointBlock is of the default type
    member type_ : (AWS::BedrockAgent::CachePointType | ::String), "type", converter: AWS::BedrockAgent::Converters::CachePointType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::CachePointType, CachePointType,
    {Default, "default", ""},
  )

  # Contains configurations to use a prompt in a conversational format. For
  # more information, see [Create a prompt using Prompt
  # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html).
  class ChatPromptTemplateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains messages in the chat for the prompt.
    member messages : ::Array(AWS::BedrockAgent::Message), "messages", required: true

    # Contains system prompts to provide context to the model or to describe
    # how it should behave.
    member system : ::Array(AWS::BedrockAgent::SystemContentBlock::Type), "system", converter: AWS::BedrockAgent::SystemContentBlock::JSONArrayConverter

    # An array of the variables in the prompt template.
    member input_variables : ::Array(AWS::BedrockAgent::PromptInputVariable), "inputVariables"

    # Configuration information for the tools that the model can use when
    # generating a response.
    member tool_configuration : AWS::BedrockAgent::ToolConfiguration, "toolConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", system="
      io << "[REDACTED]"
      io << ", input_variables="
      io << "[REDACTED]"
      io << ", tool_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about how to chunk the documents in the data source. A *chunk*
  # refers to an excerpt from a data source that is returned when the
  # knowledge base that it belongs to is queried.
  class ChunkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Knowledge base can split your source data into chunks. A *chunk*
    # refers to an excerpt from a data source that is returned when the
    # knowledge base that it belongs to is queried. You have the following
    # options for chunking your data. If you opt for `NONE`, then you may
    # want to pre-process your files by splitting them up such that each
    # file corresponds to a chunk.
    #
    # - `FIXED_SIZE` – Amazon Bedrock splits your source data into chunks
    #   of the approximate size that you set in the
    #   `fixedSizeChunkingConfiguration`.
    # - `HIERARCHICAL` – Split documents into layers of chunks where the
    #   first layer contains large chunks, and the second layer contains
    #   smaller chunks derived from the first layer.
    # - `SEMANTIC` – Split documents into chunks based on groups of
    #   similar content derived with natural language processing.
    # - `NONE` – Amazon Bedrock treats each file as one chunk. If you
    #   choose this option, you may want to pre-process your documents by
    #   splitting them into separate files.
    member chunking_strategy : (AWS::BedrockAgent::ChunkingStrategy | ::String), "chunkingStrategy", converter: AWS::BedrockAgent::Converters::ChunkingStrategy, required: true

    # Configurations for when you choose fixed-size chunking. If you set the
    # `chunkingStrategy` as `NONE`, exclude this field.
    member fixed_size_chunking_configuration : AWS::BedrockAgent::FixedSizeChunkingConfiguration, "fixedSizeChunkingConfiguration"

    # Settings for hierarchical document chunking for a data source.
    # Hierarchical chunking splits documents into layers of chunks where the
    # first layer contains large chunks, and the second layer contains
    # smaller chunks derived from the first layer.
    member hierarchical_chunking_configuration : AWS::BedrockAgent::HierarchicalChunkingConfiguration, "hierarchicalChunkingConfiguration"

    # Settings for semantic document chunking for a data source. Semantic
    # chunking splits a document into into smaller documents based on groups
    # of similar content derived from the text with natural language
    # processing.
    member semantic_chunking_configuration : AWS::BedrockAgent::SemanticChunkingConfiguration, "semanticChunkingConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ChunkingStrategy, ChunkingStrategy,
    {FixedSize, "FIXED_SIZE", ""},
    {None, "NONE", ""},
    {Hierarchical, "HIERARCHICAL", ""},
    {Semantic, "SEMANTIC", ""},
  )

  # Defines a collector node in your flow. This node takes an iteration of
  # inputs and consolidates them into an array in the output. For more
  # information, see [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  class CollectorFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ConcurrencyType, ConcurrencyType,
    {Automatic, "Automatic", ""},
    {Manual, "Manual", ""},
  )

  # Defines a condition node in your flow. You can specify conditions that
  # determine which node comes next in the flow. For more information, see
  # [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  class ConditionFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of conditions. Each member contains the name of a condition
    # and an expression that defines the condition.
    member conditions : ::Array(AWS::BedrockAgent::FlowCondition), "conditions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " conditions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a conflict performing an operation.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ConfluenceAuthType, ConfluenceAuthType,
    {Basic, "BASIC", ""},
    {Oauth2ClientCredentials, "OAUTH2_CLIENT_CREDENTIALS", ""},
  )

  # The configuration of the Confluence content. For example, configuring
  # specific types of Confluence content.
  class ConfluenceCrawlerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration of filtering the Confluence content. For example,
    # configuring regular expression patterns to include or exclude certain
    # content.
    member filter_configuration : AWS::BedrockAgent::CrawlFilterConfiguration, "filterConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filter_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration information to connect to Confluence as your data
  # source for self-managed knowledge bases.
  class ConfluenceDataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint information to connect to your Confluence data source.
    member source_configuration : AWS::BedrockAgent::ConfluenceSourceConfiguration, "sourceConfiguration", required: true

    # The configuration of the Confluence content. For example, configuring
    # specific types of Confluence content.
    member crawler_configuration : AWS::BedrockAgent::ConfluenceCrawlerConfiguration, "crawlerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_configuration="
      @source_configuration.inspect(io)
      io << ", crawler_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ConfluenceHostType, ConfluenceHostType,
    {Saas, "SAAS", ""},
  )

  # The endpoint information to connect to your Confluence data source.
  class ConfluenceSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Confluence host URL or instance URL.
    member host_url : ::String, "hostUrl", required: true

    # **Required.**
    # The supported host type, whether online/cloud or server/on-premises.
    member host_type : (AWS::BedrockAgent::ConfluenceHostType | ::String), "hostType", converter: AWS::BedrockAgent::Converters::ConfluenceHostType, required: true

    # **Required.**
    # The supported authentication type to authenticate and connect to your
    # Confluence instance.
    member auth_type : (AWS::BedrockAgent::ConfluenceAuthType | ::String), "authType", converter: AWS::BedrockAgent::Converters::ConfluenceAuthType, required: true

    # **Required.**
    # The Amazon Resource Name of an Secrets Manager secret that stores your
    # authentication credentials for your Confluence instance URL. For more
    # information on the key-value pairs that must be included in your
    # secret, depending on your authentication type, see [Confluence
    # connection
    # configuration](https://docs.aws.amazon.com/bedrock/latest/userguide/confluence-data-source-connector.html#configuration-confluence-connector).
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    define_shape_methods
  end

  # Contains the content for the message you pass to, or receive from a model.
  # For more information, see [Create a prompt using Prompt
  # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html).
  module ContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_cache_point, Variants::CachePoint, AWS::BedrockAgent::CachePointBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text in the message.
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

      # Creates a cache checkpoint within a message.
      class CachePoint
        getter value : AWS::BedrockAgent::CachePointBlock

        def initialize(@value : AWS::BedrockAgent::CachePointBlock)
        end

        include Readers
        override_variant_reader(as_cache_point, AWS::BedrockAgent::CachePointBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::CachePointBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::CachePoint | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {cache_point, CachePoint, AWS::BedrockAgent::CachePointBlock},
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
                 when "cachePoint" then Variants::CachePoint.new(pull)
                 else                   Unknown.new(pull)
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
              in Variants::Text       then "text"
              in Variants::CachePoint then "cachePoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::ContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::ContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::ContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::ContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::ContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ContentDataSourceType, ContentDataSourceType,
    {Custom, "CUSTOM", ""},
    {S3, "S3", ""},
  )

  # Context enrichment configuration is used to provide additional context
  # to the RAG application.
  class ContextEnrichmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method used for context enrichment. It must be Amazon Bedrock
    # foundation models.
    member type_ : (AWS::BedrockAgent::ContextEnrichmentType | ::String), "type", converter: AWS::BedrockAgent::Converters::ContextEnrichmentType, required: true

    # The configuration of the Amazon Bedrock foundation model used for
    # context enrichment.
    member bedrock_foundation_model_configuration : AWS::BedrockAgent::BedrockFoundationModelContextEnrichmentConfiguration, "bedrockFoundationModelConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ContextEnrichmentType, ContextEnrichmentType,
    {BedrockFoundationModel, "BEDROCK_FOUNDATION_MODEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ConversationRole, ConversationRole,
    {User, "user", ""},
    {Assistant, "assistant", ""},
  )

  # The configuration of filtering the data source content. For example,
  # configuring regular expression patterns to include or exclude certain
  # content.
  class CrawlFilterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of filtering that you want to apply to certain objects or
    # content of the data source. For example, the `PATTERN` type is regular
    # expression patterns you can apply to filter your content.
    member type_ : (AWS::BedrockAgent::CrawlFilterConfigurationType | ::String), "type", converter: AWS::BedrockAgent::Converters::CrawlFilterConfigurationType, required: true

    # The configuration of filtering certain objects or content types of the
    # data source.
    member pattern_object_filter : AWS::BedrockAgent::PatternObjectFilterConfiguration, "patternObjectFilter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", pattern_object_filter="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::CrawlFilterConfigurationType, CrawlFilterConfigurationType,
    {Pattern, "PATTERN", ""},
  )

  class CreateAgentActionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent for which to create the action
    # group.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent for which to create the action group.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The name to give the action group.
    member action_group_name : ::String, "actionGroupName", required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # A description of the action group.
    member description : ::String, "description"

    # Specify a built-in or computer use action for this action group. If
    # you specify a value, you must leave the `description`, `apiSchema`,
    # and `actionGroupExecutor` fields empty for this action group.
    #
    # - To allow your agent to request the user for additional information
    #   when trying to complete a task, set this field to
    #   `AMAZON.UserInput`.
    # - To allow your agent to generate, run, and troubleshoot code when
    #   trying to complete a task, set this field to
    #   `AMAZON.CodeInterpreter`.
    # - To allow your agent to use an Anthropic computer use tool, specify
    #   one of the following values. Computer use is a new Anthropic Claude
    #   model capability (in beta) available with Anthropic Claude 3.7
    #   Sonnet and Claude 3.5 Sonnet v2 only. When operating computer use
    #   functionality, we recommend taking additional security precautions,
    #   such as executing computer actions in virtual environments with
    #   restricted data access and limited internet connectivity. For more
    #   information, see [Configure an Amazon Bedrock Agent to complete
    #   tasks with computer use
    #   tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-computer-use.html).
    #   `ANTHROPIC.Computer` - Gives the agent permission to use the mouse
    #   and keyboard and take screenshots.
    # - `ANTHROPIC.TextEditor` - Gives the agent permission to view, create
    #   and edit files.
    # - `ANTHROPIC.Bash` - Gives the agent permission to run commands in a
    #   bash shell.
    member parent_action_group_signature : (AWS::BedrockAgent::ActionGroupSignature | ::String), "parentActionGroupSignature", converter: AWS::BedrockAgent::Converters::ActionGroupSignature

    # The configuration settings for a computer use action.
    #
    # **Important:**
    #
    # Computer use is a new Anthropic Claude model capability (in beta)
    # available with Anthropic Claude 3.7 Sonnet and Claude 3.5 Sonnet v2
    # only. For more information, see [Configure an Amazon Bedrock Agent to
    # complete tasks with computer use
    # tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-computer-use.html).
    member parent_action_group_signature_params : ::Hash(::String, ::String), "parentActionGroupSignatureParams"

    # The Amazon Resource Name (ARN) of the Lambda function containing the
    # business logic that is carried out upon invoking the action or the
    # custom control method for handling the information elicited from the
    # user.
    member action_group_executor : AWS::BedrockAgent::ActionGroupExecutor::Type, "actionGroupExecutor", converter: AWS::BedrockAgent::ActionGroupExecutor

    # Contains either details about the S3 object containing the OpenAPI
    # schema for the action group or the JSON or YAML-formatted payload
    # defining the schema. For more information, see [Action group OpenAPI
    # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
    member api_schema : AWS::BedrockAgent::APISchema::Type, "apiSchema", converter: AWS::BedrockAgent::APISchema

    # Specifies whether the action group is available for the agent to
    # invoke or not when sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member action_group_state : (AWS::BedrockAgent::ActionGroupState | ::String), "actionGroupState", converter: AWS::BedrockAgent::Converters::ActionGroupState

    # Contains details about the function schema for the action group or the
    # JSON or YAML-formatted payload defining the schema.
    member function_schema : AWS::BedrockAgent::FunctionSchema::Type, "functionSchema", converter: AWS::BedrockAgent::FunctionSchema

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", action_group_name="
      @action_group_name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", parent_action_group_signature="
      @parent_action_group_signature.inspect(io)
      io << ", parent_action_group_signature_params="
      @parent_action_group_signature_params.inspect(io)
      io << ", action_group_executor="
      @action_group_executor.inspect(io)
      io << ", api_schema="
      io << "[REDACTED]"
      io << ", action_group_state="
      @action_group_state.inspect(io)
      io << ", function_schema="
      @function_schema.inspect(io)
      io << ">"
    end
  end

  class CreateAgentActionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the action group that was created.
    member agent_action_group : AWS::BedrockAgent::AgentActionGroup, "agentActionGroup", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_action_group="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAgentAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The name of the alias.
    member agent_alias_name : ::String, "agentAliasName", required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # A description of the alias of the agent.
    member description : ::String, "description"

    # Contains details about the routing configuration of the alias.
    member routing_configuration : ::Array(AWS::BedrockAgent::AgentAliasRoutingConfigurationListItem), "routingConfiguration"

    # Any tags that you want to attach to the alias of the agent.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAgentAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the alias that was created.
    member agent_alias : AWS::BedrockAgent::AgentAlias, "agentAlias", required: true

    define_shape_methods
  end

  class CreateAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the agent that you create.
    member agent_name : ::String, "agentName", required: true

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # Instructions that tell the agent what it should do and how it should
    # interact with users.
    member instruction : ::String, "instruction"

    # The identifier for the model that you want to be used for
    # orchestration by the agent you create.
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
    # - If you use a custom model, first purchase Provisioned Throughput for
    #   it. Then specify the ARN of the resulting provisioned model. For
    #   more information, see [Use a custom model in Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use an [imported
    #   model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html),
    #   specify the ARN of the imported model. You can get the model ARN
    #   from a successful call to
    #   [CreateModelImportJob](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateModelImportJob.html)
    #   or from the Imported models page in the Amazon Bedrock console.
    member foundation_model : ::String, "foundationModel"

    # A description of the agent.
    member description : ::String, "description"

    # Specifies the type of orchestration strategy for the agent. This is
    # set to `DEFAULT` orchestration type, by default.
    member orchestration_type : (AWS::BedrockAgent::OrchestrationType | ::String), "orchestrationType", converter: AWS::BedrockAgent::Converters::OrchestrationType

    # Contains details of the custom orchestration configured for the agent.
    member custom_orchestration : AWS::BedrockAgent::CustomOrchestration, "customOrchestration"

    # The number of seconds for which Amazon Bedrock keeps information about
    # a user's conversation with the agent.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Bedrock deletes any data provided before the timeout.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # The Amazon Resource Name (ARN) of the IAM role with permissions to
    # invoke API operations on the agent.
    member agent_resource_role_arn : ::String, "agentResourceRoleArn"

    # The Amazon Resource Name (ARN) of the KMS key with which to encrypt
    # the agent.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # Any tags that you want to attach to the agent.
    member tags : ::Hash(::String, ::String), "tags"

    # Contains configurations to override prompts in different parts of an
    # agent sequence. For more information, see [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    member prompt_override_configuration : AWS::BedrockAgent::PromptOverrideConfiguration, "promptOverrideConfiguration"

    # The unique Guardrail configuration assigned to the agent when it is
    # created.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    # Contains the details of the memory configured for the agent.
    member memory_configuration : AWS::BedrockAgent::MemoryConfiguration, "memoryConfiguration"

    # The agent's collaboration role.
    member agent_collaboration : (AWS::BedrockAgent::AgentCollaboration | ::String), "agentCollaboration", converter: AWS::BedrockAgent::Converters::AgentCollaboration

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_name="
      @agent_name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", foundation_model="
      @foundation_model.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", orchestration_type="
      @orchestration_type.inspect(io)
      io << ", custom_orchestration="
      @custom_orchestration.inspect(io)
      io << ", idle_session_ttl_in_seconds="
      @idle_session_ttl_in_seconds.inspect(io)
      io << ", agent_resource_role_arn="
      @agent_resource_role_arn.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", prompt_override_configuration="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", memory_configuration="
      @memory_configuration.inspect(io)
      io << ", agent_collaboration="
      @agent_collaboration.inspect(io)
      io << ">"
    end
  end

  class CreateAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the agent created.
    member agent : AWS::BedrockAgent::Agent, "agent", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base to which to add the data
    # source.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the data source.
    member name : ::String, "name", required: true

    # A description of the data source.
    member description : ::String, "description"

    # **Required.**
    # The connection configuration for the data source.
    member data_source_configuration : AWS::BedrockAgent::DataSourceConfiguration, "dataSourceConfiguration", required: true

    # The data deletion policy for the data source.
    #
    # You can set the data deletion policy to:
    #
    # - DELETE: Deletes all data from your data source that’s converted
    #   into vector embeddings upon deletion of a knowledge base or data
    #   source resource. Note that the **vector store itself is not
    #   deleted**, only the data. This flag is ignored if an Amazon Web
    #   Services account is deleted.
    # - RETAIN: Retains all data from your data source that’s converted
    #   into vector embeddings upon deletion of a knowledge base or data
    #   source resource. Note that the **vector store itself is not
    #   deleted** if you delete a knowledge base or data source resource.
    #
    # **Note:**
    #
    # For managed knowledge bases, the only supported option is `DELETE`,
    # which is also the default.
    member data_deletion_policy : (AWS::BedrockAgent::DataDeletionPolicy | ::String), "dataDeletionPolicy", converter: AWS::BedrockAgent::Converters::DataDeletionPolicy

    # Contains details about the server-side encryption for the data source.
    member server_side_encryption_configuration : AWS::BedrockAgent::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # Contains details about how to ingest the documents in the data source.
    member vector_ingestion_configuration : AWS::BedrockAgent::VectorIngestionConfiguration, "vectorIngestionConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", data_source_configuration="
      io << "[REDACTED]"
      io << ", data_deletion_policy="
      @data_deletion_policy.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", vector_ingestion_configuration="
      @vector_ingestion_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the data source.
    member data_source : AWS::BedrockAgent::DataSource, "dataSource", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateFlowAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the alias.
    member name : ::String, "name", required: true

    # A description for the alias.
    member description : ::String, "description"

    # **Required.**
    # Contains information about the version to which to map the alias.
    member routing_configuration : ::Array(AWS::BedrockAgent::FlowAliasRoutingConfigurationListItem), "routingConfiguration", required: true

    # The configuration that specifies how nodes in the flow are executed in
    # parallel.
    member concurrency_configuration : AWS::BedrockAgent::FlowAliasConcurrencyConfiguration, "concurrencyConfiguration"

    # **Required.**
    # The unique identifier of the flow for which to create an alias.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # Any tags that you want to attach to the alias of the flow. For more
    # information, see [Tagging resources in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFlowAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alias.
    member name : ::String, "name", required: true

    # **Required.**
    # Contains information about the version that the alias is mapped to.
    member routing_configuration : ::Array(AWS::BedrockAgent::FlowAliasRoutingConfigurationListItem), "routingConfiguration", required: true

    # **Required.**
    # The unique identifier of the flow that the alias belongs to.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The unique identifier of the alias.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alias.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time at which the alias was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the alias of the flow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the alias.
    member description : ::String, "description"

    # The configuration that specifies how nodes in the flow are executed in
    # parallel.
    member concurrency_configuration : AWS::BedrockAgent::FlowAliasConcurrencyConfiguration, "concurrencyConfiguration"

    define_shape_methods
  end

  class CreateFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the flow.
    member name : ::String, "name", required: true

    # A description for the flow.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # create and manage a flow. For more information, see [Create a service
    # role for flows in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html)
    # in the Amazon Bedrock User Guide.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # The Amazon Resource Name (ARN) of the KMS key to encrypt the flow.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # A definition of the nodes and connections between nodes in the flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # Any tags that you want to attach to the flow. For more information,
    # see [Tagging resources in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/tagging.html).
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
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # create a flow. For more information, see [Create a service role for
    # flows in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html)
    # in the Amazon Bedrock User Guide.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the flow. When you submit this request, the status will
    # be `NotPrepared`. If creation fails, the status becomes `Failed`.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the flow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The version of the flow. When you create a flow, the version created
    # is the `DRAFT` version.
    member version : ::String, "version", required: true

    # The description of the flow.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that you encrypted the
    # flow with.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # A definition of the nodes and connections between nodes in the flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateFlowVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow that you want to create a version
    # of.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # A description of the version of the flow.
    member description : ::String, "description"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFlowVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the version.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # create a flow. For more information, see [Create a service role for
    # flows in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html)
    # in the Amazon Bedrock User Guide.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the flow.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The version of the flow that was created. Versions are numbered
    # incrementally, starting from 1.
    member version : ::String, "version", required: true

    # The description of the version.
    member description : ::String, "description"

    # The KMS key that the flow is encrypted with.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # A definition of the nodes and connections in the flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # **Required.**
    # A name for the knowledge base.
    member name : ::String, "name", required: true

    # A description of the knowledge base.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role with permissions to
    # invoke API operations on the knowledge base.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Contains details about the embeddings model used for the knowledge
    # base.
    member knowledge_base_configuration : AWS::BedrockAgent::KnowledgeBaseConfiguration, "knowledgeBaseConfiguration", required: true

    # Contains details about the configuration of the vector database used
    # for the knowledge base.
    member storage_configuration : AWS::BedrockAgent::StorageConfiguration, "storageConfiguration"

    # Specifies the end-user identity that you want the knowledge base to
    # use to filter retrieval results by document access controls. If you
    # don't specify a value, the knowledge base uses `API_INPUT_ONLY`.
    member user_context_mode_for_retrieval : (AWS::BedrockAgent::UserContextModeForRetrieval | ::String), "userContextModeForRetrieval", converter: AWS::BedrockAgent::Converters::UserContextModeForRetrieval

    # Specifies up to 5 identity sources that you want the knowledge base to
    # trust for identity-enhanced sessions. An identity source is an AWS IAM
    # Identity Center identity store or an AWS Identity and Access
    # Management (IAM) identity provider.
    #
    # By default, the knowledge base trusts sessions from an identity store
    # or identity provider in your account. Use this list to also trust
    # identity sources in other accounts. The list applies only when
    # `userContextModeForRetrieval` isn't `API_INPUT_ONLY`.
    member trusted_identity_sources : ::Array(AWS::BedrockAgent::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::BedrockAgent::TrustedIdentitySource::JSONArrayConverter

    # Specify the key-value pairs for the tags that you want to attach to
    # your knowledge base in this object.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", knowledge_base_configuration="
      io << "[REDACTED]"
      io << ", storage_configuration="
      io << "[REDACTED]"
      io << ", user_context_mode_for_retrieval="
      @user_context_mode_for_retrieval.inspect(io)
      io << ", trusted_identity_sources="
      @trusted_identity_sources.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the knowledge base.
    member knowledge_base : AWS::BedrockAgent::KnowledgeBase, "knowledgeBase", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the prompt.
    member name : ::String, "name", required: true

    # A description for the prompt.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key to encrypt the prompt.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The name of the default variant for the prompt. This value must match
    # the `name` field in the relevant
    # [PromptVariant](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptVariant.html)
    # object.
    member default_variant : ::String, "defaultVariant"

    # A list of objects, each containing details about a variant of the
    # prompt.
    member variants : ::Array(AWS::BedrockAgent::PromptVariant), "variants"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # Any tags that you want to attach to the prompt. For more information,
    # see [Tagging resources in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/tagging.html).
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
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", default_variant="
      @default_variant.inspect(io)
      io << ", variants="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the prompt.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the prompt.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the prompt.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the prompt. When you create a prompt, the version
    # created is the `DRAFT` version.
    member version : ::String, "version", required: true

    # **Required.**
    # The time at which the prompt was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the prompt was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the prompt.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that you encrypted the
    # prompt with.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The name of the default variant for your prompt.
    member default_variant : ::String, "defaultVariant"

    # A list of objects, each containing details about a variant of the
    # prompt.
    member variants : ::Array(AWS::BedrockAgent::PromptVariant), "variants"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", default_variant="
      @default_variant.inspect(io)
      io << ", variants="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePromptVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the prompt that you want to create a version
    # of.
    member prompt_identifier : ::String, "promptIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "promptIdentifier"}

    # A description for the version of the prompt.
    member description : ::String, "description"

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # Any tags that you want to attach to the version of the prompt. For
    # more information, see [Tagging resources in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/tagging.html).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePromptVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the prompt.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the prompt.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the version of the prompt.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the prompt that was created. Versions are numbered
    # incrementally, starting from 1.
    member version : ::String, "version", required: true

    # **Required.**
    # The time at which the prompt was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the prompt was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description for the version.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key to encrypt the version
    # of the prompt.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The name of the default variant for the prompt. This value must match
    # the `name` field in the relevant
    # [PromptVariant](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptVariant.html)
    # object.
    member default_variant : ::String, "defaultVariant"

    # A list of objects, each containing details about a variant of the
    # prompt.
    member variants : ::Array(AWS::BedrockAgent::PromptVariant), "variants"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", default_variant="
      @default_variant.inspect(io)
      io << ", variants="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRetrievalInstructionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A caller-supplied token that makes a retried create return the
    # existing resource rather than a second one. The window is 8 hours.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Specifies the name of the retrieval instruction.
    member name : ::String, "name", required: true

    # **Required.**
    # The instruction content, as a set of named fields. Get does not return
    # this field until the create review passes.
    member instruction : AWS::BedrockAgent::RetrievalInstructionContent, "instruction", required: true

    # Specifies a description of the retrieval instruction.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of a customer managed AWS Key
    # Management Service (AWS KMS) key used to encrypt the instruction
    # content at rest. If you omit it, the service uses an AWS owned key.
    # You fix the key at create and cannot change it later.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # Tags for the retrieval instruction.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", instruction="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateRetrievalInstructionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the newly created retrieval instruction.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", required: true

    # **Required.**
    # The ARN of the newly created retrieval instruction.
    member retrieval_instruction_arn : ::String, "retrievalInstructionArn", required: true

    # **Required.**
    # The name of the retrieval instruction.
    member name : ::String, "name", required: true

    # **Required.**
    # Always INACTIVE on this response. The content review has not run when
    # this call returns, so the resource is not yet usable.
    member status : (AWS::BedrockAgent::RetrievalInstructionStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::RetrievalInstructionStatus, required: true

    # **Required.**
    # Always CREATING on this response. Poll GetRetrievalInstruction until
    # this member is neither CREATING nor UPDATING, then read the outcome
    # from it.
    member last_transition_status : (AWS::BedrockAgent::RetrievalInstructionLastTransitionStatus | ::String), "lastTransitionStatus", converter: AWS::BedrockAgent::Converters::RetrievalInstructionLastTransitionStatus, required: true

    # **Required.**
    # When you created the retrieval instruction.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the retrieval instruction was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_id="
      @retrieval_instruction_id.inspect(io)
      io << ", retrieval_instruction_arn="
      @retrieval_instruction_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", last_transition_status="
      @last_transition_status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class CreateRetrievalInstructionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the retrieval instruction to version.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrievalInstructionId"}

    # A description of this version. Independent of the retrieval
    # instruction's own description.
    member description : ::String, "description"

    # A caller-supplied token that makes a retried call return the version
    # created by the first call rather than a second version. The window is
    # 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_id="
      @retrieval_instruction_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateRetrievalInstructionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the retrieval instruction.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", required: true

    # **Required.**
    # The ARN of the retrieval instruction. Versions do not have their own
    # ARN.
    member retrieval_instruction_arn : ::String, "retrievalInstructionArn", required: true

    # **Required.**
    # The number of the version created. Versions are numbered from 1 and
    # allocated monotonically; a number is never reused, even after the
    # version is deleted.
    member version : ::String, "version", required: true

    # **Required.**
    # When this version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of this version, when one was supplied.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_id="
      @retrieval_instruction_id.inspect(io)
      io << ", retrieval_instruction_arn="
      @retrieval_instruction_arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateVpcConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base to associate this VPC
    # configuration with.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier of the VPC that the knowledge base connects through to
    # reach the resource.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnets, in the VPC identified by `vpcId`, that the knowledge base
    # uses to connect to the resource.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The private IPv4 address or DNS name of the resource you want the
    # knowledge base to reach. The target must be privately reachable from
    # inside your VPC, such as an internal load balancer or a private IP.
    # The following are not supported:
    #
    # - Internet-facing endpoints
    # - Loopback addresses
    # - Link-local addresses
    # - Wildcard addresses
    # - Multicast addresses
    # - IPv6 literals
    member resource_target : ::String, "resourceTarget", required: true

    # **Required.**
    # The port on which to reach the resource.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The protocol used to connect to the resource. Specify `HTTP` for
    # plaintext or `HTTPS` for TLS. When you specify `HTTPS`, you must also
    # provide `tlsServerName`.
    member protocol : (AWS::BedrockAgent::VpcProtocol | ::String), "protocol", converter: AWS::BedrockAgent::Converters::VpcProtocol, required: true

    # **Required.**
    # Controls how a domain-name `resourceTarget` is resolved. This applies
    # only when the target is a domain name; it has no effect for IP-address
    # targets, which have no name to resolve. In all cases the resolved
    # address must be reachable from inside your VPC. Valid values:
    #
    # - `IN_VPC` (default, recommended) – The target domain name is
    #   resolved privately, using the DNS resolvers of the VPC, such as
    #   private Route 53 hosted zones or on-premises DNS reachable from the
    #   VPC. Use this for targets that are private to your VPC, such as
    #   internal load balancers, private hosted-zone names, or on-premises
    #   hosts.
    # - `PUBLIC` – The target domain name is resolved against public DNS
    #   resolvers. Select this only when the target's domain name must be
    #   resolved through public DNS and the resulting address is still
    #   reachable from the VPC, an uncommon split-horizon configuration. If
    #   you are unsure, use `IN_VPC`.
    member resolution_mode : (AWS::BedrockAgent::VpcResolutionMode | ::String), "resolutionMode", converter: AWS::BedrockAgent::Converters::VpcResolutionMode, required: true

    # An optional HTTP `Host` header value to send when invoking the
    # resource. Set this only if your resource (or an upstream router or
    # ingress) routes by the `Host` header and that host differs from the
    # target. This setting is independent of `tlsServerName`.
    member host_header : ::String, "hostHeader"

    # The expected TLS server name. The service matches this value against
    # the Subject Alternative Names on your resource's TLS certificate
    # during invocation. This field is required when `protocol` is `HTTPS`.
    # Set it to a hostname on your certificate, such as
    # `app.internal.example.com`. You can use a single leftmost wildcard,
    # such as `*.example.com`. The value must be a hostname without a port.
    member tls_server_name : ::String, "tlsServerName"

    # An optional human-readable name for the VPC configuration. If you
    # don't specify a name, the VPC configuration has no name.
    member name : ::String, "name"

    # An optional description of the VPC configuration. If you don't specify
    # a description, the VPC configuration has no description.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVpcConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the VPC configuration that was created.
    member vpc_configuration_id : ::String, "vpcConfigurationId", required: true

    # **Required.**
    # The current status of the VPC configuration. Immediately after
    # creation this is `CREATING`.
    member status : (AWS::BedrockAgent::VpcConfigurationStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::VpcConfigurationStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::CreationMode, CreationMode,
    {Default, "DEFAULT", ""},
    {Overridden, "OVERRIDDEN", ""},
  )

  # Contains configurations for a query, each of which defines information
  # about example queries to help the query engine generate appropriate SQL
  # queries.
  class CuratedQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An example natural language query.
    member natural_language : ::String, "naturalLanguage", required: true

    # **Required.**
    # The SQL equivalent of the natural language query.
    member sql : ::String, "sql", required: true

    define_shape_methods
  end

  # Contains information about the content to ingest into a knowledge base
  # connected to a custom data source. Choose a `sourceType` and include the
  # field that corresponds to it.
  class CustomContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the document.
    member custom_document_identifier : AWS::BedrockAgent::CustomDocumentIdentifier, "customDocumentIdentifier", required: true

    # **Required.**
    # The source of the data to ingest.
    member source_type : (AWS::BedrockAgent::CustomSourceType | ::String), "sourceType", converter: AWS::BedrockAgent::Converters::CustomSourceType, required: true

    # Contains information about the Amazon S3 location of the file from
    # which to ingest data.
    member s3_location : AWS::BedrockAgent::CustomS3Location, "s3Location"

    # Contains information about content defined inline to ingest into a
    # knowledge base.
    member inline_content : AWS::BedrockAgent::InlineContent, "inlineContent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " custom_document_identifier="
      @custom_document_identifier.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", s3_location="
      @s3_location.inspect(io)
      io << ", inline_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::CustomControlMethod, CustomControlMethod,
    {ReturnControl, "RETURN_CONTROL", ""},
  )

  # Contains information about the identifier of the document to ingest into
  # a custom data source.
  class CustomDocumentIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the document to ingest into a custom data source.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Details of custom orchestration.
  class CustomOrchestration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The structure of the executor invoking the actions in custom
    # orchestration.
    member executor : AWS::BedrockAgent::OrchestrationExecutor::Type, "executor", converter: AWS::BedrockAgent::OrchestrationExecutor

    define_shape_methods
  end

  # Contains information about the Amazon S3 location of the file containing
  # the content to ingest into a knowledge base connected to a custom data
  # source.
  class CustomS3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 URI of the file containing the content to ingest.
    member uri : ::String, "uri", required: true

    # The identifier of the Amazon Web Services account that owns the S3
    # bucket containing the content to ingest.
    member bucket_owner_account_id : ::String, "bucketOwnerAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::CustomSourceType, CustomSourceType,
    {InLine, "IN_LINE", ""},
    {S3Location, "S3_LOCATION", ""},
  )

  # Settings for customizing steps in the data source content ingestion
  # pipeline.
  #
  # You can configure the data source to process documents with a Lambda
  # function after they are parsed and converted into chunks. When you add a
  # post-chunking transformation, the service stores chunked documents in an
  # S3 bucket and invokes a Lambda function to process them.
  #
  # To process chunked documents with a Lambda function, define an S3 bucket
  # path for input and output objects, and a transformation that specifies
  # the Lambda function to invoke. You can use the Lambda function to
  # customize how chunks are split, and the metadata for each chunk.
  class CustomTransformationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An S3 bucket path for input and output objects.
    member intermediate_storage : AWS::BedrockAgent::IntermediateStorage, "intermediateStorage", required: true

    # **Required.**
    # A Lambda function that processes documents.
    member transformations : ::Array(AWS::BedrockAgent::Transformation), "transformations", required: true

    define_shape_methods
  end

  # Details about a cyclic connection detected in the flow.
  class CyclicConnectionFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection that causes the cycle in the flow.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # A daily sync. The run time is system-chosen (off-peak) and not
  # configurable.
  class DailySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::DataDeletionPolicy, DataDeletionPolicy,
    {Retain, "RETAIN", ""},
    {Delete, "DELETE", ""},
  )

  # Contains details about a data source.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base to which the data source
    # belongs.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The unique identifier of the data source.
    member data_source_id : ::String, "dataSourceId", required: true

    # **Required.**
    # The name of the data source.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the data source. The following statuses are possible:
    #
    # - Available – The data source has been created and is ready for
    #   ingestion into the knowledge base.
    # - Deleting – The data source is being deleted.
    member status : (AWS::BedrockAgent::DataSourceStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::DataSourceStatus, required: true

    # **Required.**
    # The connection configuration for the data source.
    member data_source_configuration : AWS::BedrockAgent::DataSourceConfiguration, "dataSourceConfiguration", required: true

    # **Required.**
    # The time at which the data source was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the data source was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the data source.
    member description : ::String, "description"

    # Contains details about the configuration of the server-side
    # encryption.
    member server_side_encryption_configuration : AWS::BedrockAgent::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # Contains details about how to ingest the documents in the data source.
    member vector_ingestion_configuration : AWS::BedrockAgent::VectorIngestionConfiguration, "vectorIngestionConfiguration"

    # The data deletion policy for the data source.
    member data_deletion_policy : (AWS::BedrockAgent::DataDeletionPolicy | ::String), "dataDeletionPolicy", converter: AWS::BedrockAgent::Converters::DataDeletionPolicy

    # The detailed reasons on the failure to delete a data source.
    member failure_reasons : ::Array(::String), "failureReasons"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", data_source_id="
      @data_source_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", data_source_configuration="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", vector_ingestion_configuration="
      @vector_ingestion_configuration.inspect(io)
      io << ", data_deletion_policy="
      @data_deletion_policy.inspect(io)
      io << ", failure_reasons="
      @failure_reasons.inspect(io)
      io << ">"
    end
  end

  # The connection configuration for the data source.
  class DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of data source.
    member type_ : (AWS::BedrockAgent::DataSourceType | ::String), "type", converter: AWS::BedrockAgent::Converters::DataSourceType, required: true

    # Contains the configuration for a data source that connects a managed
    # knowledge base to a supported data source connector. Specify this
    # object when the data source type is
    # `MANAGED_KNOWLEDGE_BASE_CONNECTOR`.
    member managed_knowledge_base_connector_configuration : AWS::BedrockAgent::ManagedKnowledgeBaseConnectorConfiguration, "managedKnowledgeBaseConnectorConfiguration"

    # The configuration information to connect to Amazon S3 as your data
    # source for self-managed knowledge bases. To configure this data source
    # for managed knowledge bases, use
    # [managedKnowledgeBaseConnectorConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ManagedKnowledgeBaseConnectorConfiguration.html).
    member s3_configuration : AWS::BedrockAgent::S3DataSourceConfiguration, "s3Configuration"

    # The configuration of web URLs to crawl for your data source. You
    # should be authorized to crawl the URLs.
    #
    # **Note:**
    #
    # To configure this data source for managed knowledge bases, use
    # [managedKnowledgeBaseConnectorConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ManagedKnowledgeBaseConnectorConfiguration.html).
    # Web crawler data source connector for self-managed knowledge bases is
    # in preview release and is subject to change.
    member web_configuration : AWS::BedrockAgent::WebDataSourceConfiguration, "webConfiguration"

    # The configuration information to connect to Confluence as your data
    # source for self-managed knowledge bases.
    #
    # **Note:**
    #
    # To configure this data source for managed knowledge bases, use
    # [managedKnowledgeBaseConnectorConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ManagedKnowledgeBaseConnectorConfiguration.html).
    # Confluence data source connector for self-managed knowledge bases is
    # in preview release and is subject to change.
    member confluence_configuration : AWS::BedrockAgent::ConfluenceDataSourceConfiguration, "confluenceConfiguration"

    # The configuration information to connect to Salesforce as your data
    # source.
    #
    # **Note:**
    #
    # Salesforce data source connector for self-managed knowledge bases is
    # in preview release and is subject to change.
    member salesforce_configuration : AWS::BedrockAgent::SalesforceDataSourceConfiguration, "salesforceConfiguration"

    # The configuration information to connect to SharePoint as your data
    # source for self-managed knowledge bases.
    #
    # **Note:**
    #
    # To configure this data source for managed knowledge bases, use
    # [managedKnowledgeBaseConnectorConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ManagedKnowledgeBaseConnectorConfiguration.html).
    # SharePoint data source connector for self-managed knowledge bases is
    # in preview release and is subject to change.
    member share_point_configuration : AWS::BedrockAgent::SharePointDataSourceConfiguration, "sharePointConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", managed_knowledge_base_connector_configuration="
      @managed_knowledge_base_connector_configuration.inspect(io)
      io << ", s3_configuration="
      io << "[REDACTED]"
      io << ", web_configuration="
      io << "[REDACTED]"
      io << ", confluence_configuration="
      io << "[REDACTED]"
      io << ", salesforce_configuration="
      io << "[REDACTED]"
      io << ", share_point_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::DataSourceStatus, DataSourceStatus,
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {DeleteUnsuccessful, "DELETE_UNSUCCESSFUL", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains details about a data source.
  class DataSourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base to which the data source
    # belongs.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The unique identifier of the data source.
    member data_source_id : ::String, "dataSourceId", required: true

    # **Required.**
    # The name of the data source.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the data source.
    member status : (AWS::BedrockAgent::DataSourceStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::DataSourceStatus, required: true

    # **Required.**
    # The time at which the data source was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the data source.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::DataSourceType, DataSourceType,
    {S3, "S3", ""},
    {Web, "WEB", ""},
    {Confluence, "CONFLUENCE", ""},
    {Salesforce, "SALESFORCE", ""},
    {Sharepoint, "SHAREPOINT", ""},
    {Custom, "CUSTOM", ""},
    {RedshiftMetadata, "REDSHIFT_METADATA", ""},
    {ManagedKnowledgeBaseConnector, "MANAGED_KNOWLEDGE_BASE_CONNECTOR", ""},
  )

  # The day of the month on which a monthly sync runs. Specify exactly one of
  # `dayNumber` or `lastDayOfMonth`.
  module DayOfMonth
    module Readers
      define_variant_readers(
        {as_day_number, Variants::DayNumber, ::Int32},
        {as_last_day_of_month, Variants::LastDayOfMonth, AWS::BedrockAgent::LastDayOfMonth},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A specific day of the month, from 1 to 28. Values are capped at 28, so
      # a monthly sync runs in every month, including February.
      class DayNumber
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_day_number, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Set this option to run the monthly sync on the last calendar day of
      # each month.
      class LastDayOfMonth
        getter value : AWS::BedrockAgent::LastDayOfMonth

        def initialize(@value : AWS::BedrockAgent::LastDayOfMonth)
        end

        include Readers
        override_variant_reader(as_last_day_of_month, AWS::BedrockAgent::LastDayOfMonth)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::LastDayOfMonth.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DayNumber | Variants::LastDayOfMonth | Unknown

    define_variant_factories(
      {day_number, DayNumber, ::Int32},
      {last_day_of_month, LastDayOfMonth, AWS::BedrockAgent::LastDayOfMonth},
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
                 when "dayNumber"      then Variants::DayNumber.new(pull)
                 when "lastDayOfMonth" then Variants::LastDayOfMonth.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DayOfMonth",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DayOfMonth",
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
              in Variants::DayNumber      then "dayNumber"
              in Variants::LastDayOfMonth then "lastDayOfMonth"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::DayOfMonth::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::DayOfMonth.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::DayOfMonth.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::DayOfMonth.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::DayOfMonth.to_json(__v, json) } }
        end
      end
    end
  end

  # The day of the week on which a weekly sync runs. Valid values are the
  # standard English day names, for example, MONDAY or TUESDAY.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::DayOfWeek, DayOfWeek,
    {Sunday, "SUNDAY", ""},
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
  )

  class DeleteAgentActionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent that the action group belongs to.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent that the action group belongs to.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The unique identifier of the action group to delete.
    member action_group_id : ::String, "actionGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "actionGroupId"}

    # By default, this value is `false` and deletion is stopped if the
    # resource is in use. If you set it to `true`, the resource will be
    # deleted even if the resource is in use.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteAgentActionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAgentAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent that the alias belongs to.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The unique identifier of the alias to delete.
    member agent_alias_id : ::String, "agentAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentAliasId"}

    define_shape_methods
  end

  class DeleteAgentAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent that the alias belongs to.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The unique identifier of the alias that was deleted.
    member agent_alias_id : ::String, "agentAliasId", required: true

    # **Required.**
    # The status of the alias.
    member agent_alias_status : (AWS::BedrockAgent::AgentAliasStatus | ::String), "agentAliasStatus", converter: AWS::BedrockAgent::Converters::AgentAliasStatus, required: true

    define_shape_methods
  end

  class DeleteAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent to delete.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # By default, this value is `false` and deletion is stopped if the
    # resource is in use. If you set it to `true`, the resource will be
    # deleted even if the resource is in use.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent that was deleted.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The status of the agent.
    member agent_status : (AWS::BedrockAgent::AgentStatus | ::String), "agentStatus", converter: AWS::BedrockAgent::Converters::AgentStatus, required: true

    define_shape_methods
  end

  class DeleteAgentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent that the version belongs to.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent to delete.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # By default, this value is `false` and deletion is stopped if the
    # resource is in use. If you set it to `true`, the resource will be
    # deleted even if the resource is in use.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteAgentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent that the version belongs to.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The version that was deleted.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The status of the agent version.
    member agent_status : (AWS::BedrockAgent::AgentStatus | ::String), "agentStatus", converter: AWS::BedrockAgent::Converters::AgentStatus, required: true

    define_shape_methods
  end

  class DeleteDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base from which to delete the
    # data source.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source to delete.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    define_shape_methods
  end

  class DeleteDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base to which the data source
    # that was deleted belonged.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The unique identifier of the data source that was deleted.
    member data_source_id : ::String, "dataSourceId", required: true

    # **Required.**
    # The status of the data source.
    member status : (AWS::BedrockAgent::DataSourceStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::DataSourceStatus, required: true

    define_shape_methods
  end

  class DeleteFlowAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow that the alias belongs to.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the alias to be deleted.
    member alias_identifier : ::String, "aliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "aliasIdentifier"}

    define_shape_methods
  end

  class DeleteFlowAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the flow that the alias belongs to.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # By default, this value is `false` and deletion is stopped if the
    # resource is in use. If you set it to `true`, the resource will be
    # deleted even if the resource is in use.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteFlowVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow whose version that you want to
    # delete
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The version of the flow that you want to delete.
    member flow_version : ::String, "flowVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "flowVersion"}

    # By default, this value is `false` and deletion is stopped if the
    # resource is in use. If you set it to `true`, the resource will be
    # deleted even if the resource is in use.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteFlowVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The version of the flow being deleted.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  class DeleteKnowledgeBaseDocumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that is connected to the
    # data source.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source that contains the documents.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # **Required.**
    # A list of objects, each of which contains information to identify a
    # document to delete.
    member document_identifiers : ::Array(AWS::BedrockAgent::DocumentIdentifier), "documentIdentifiers", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteKnowledgeBaseDocumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects, each of which contains information about the
    # documents that were deleted.
    member document_details : ::Array(AWS::BedrockAgent::KnowledgeBaseDocumentDetail), "documentDetails"

    define_shape_methods
  end

  class DeleteKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base to delete.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class DeleteKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base that was deleted.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The status of the knowledge base and whether it has been successfully
    # deleted.
    member status : (AWS::BedrockAgent::KnowledgeBaseStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::KnowledgeBaseStatus, required: true

    define_shape_methods
  end

  class DeletePromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the prompt.
    member prompt_identifier : ::String, "promptIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "promptIdentifier"}

    # The version of the prompt to delete. To delete the prompt, omit this
    # field.
    member prompt_version : ::String, "promptVersion", ignore_serialize: true, http: {location: :query, wire: "promptVersion"}

    define_shape_methods
  end

  class DeletePromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the prompt that was deleted.
    member id : ::String, "id", required: true

    # The version of the prompt that was deleted.
    member version : ::String, "version"

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base to remove the
    # resource policy from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # The expected revision identifier of the resource policy. Use this to
    # prevent conflicts when multiple users update the same policy
    # concurrently.
    member expected_revision_id : ::String, "expectedRevisionId", ignore_serialize: true, http: {location: :query, wire: "expectedRevisionId"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the knowledge base that the resource policy was removed
    # from.
    member resource_arn : ::String, "resourceArn", required: true

    # The revision identifier after the resource policy was deleted.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class DeleteRetrievalInstructionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the retrieval instruction to delete.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrievalInstructionId"}

    # The version to delete. Omit this field to delete the retrieval
    # instruction itself, which you can do only when it has no versions;
    # while any version exists the service rejects the request with
    # ConflictException. You cannot delete DRAFT on its own; deleting the
    # retrieval instruction removes it.
    member retrieval_instruction_version : ::String, "retrievalInstructionVersion", ignore_serialize: true, http: {location: :query, wire: "retrievalInstructionVersion"}

    define_shape_methods
  end

  class DeleteRetrievalInstructionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the deleted retrieval instruction.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", required: true

    # **Required.**
    # The ARN of the retrieval instruction.
    member retrieval_instruction_arn : ::String, "retrievalInstructionArn", required: true

    # The version that you deleted. Absent when you deleted the whole
    # retrieval instruction.
    member version : ::String, "version"

    define_shape_methods
  end

  class DeleteVpcConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that owns the VPC
    # configuration.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the VPC configuration to delete.
    member vpc_configuration_id : ::String, "vpcConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "vpcConfigurationId"}

    define_shape_methods
  end

  class DeleteVpcConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the VPC configuration being deleted.
    member vpc_configuration_id : ::String, "vpcConfigurationId", required: true

    # **Required.**
    # The current status of the VPC configuration. Immediately after a
    # delete request this is `DELETING`.
    member status : (AWS::BedrockAgent::VpcConfigurationStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::VpcConfigurationStatus, required: true

    define_shape_methods
  end

  # Configuration for deletion protection.
  class DeletionProtectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enable or disable deletion protection for the connector.
    member deletion_protection_status : (AWS::BedrockAgent::EnabledOrDisabledState | ::String), "deletionProtectionStatus", converter: AWS::BedrockAgent::Converters::EnabledOrDisabledState, required: true

    # The threshold is the maximum percentage of documents that a sync job
    # can delete from your index. If a sync would delete more than this
    # percentage, the sync skips its delete phase, leaving your indexed
    # documents in place. Not supported for the Custom connector.
    member deletion_protection_threshold : ::Int32, "deletionProtectionThreshold", default: 15

    define_shape_methods
  end

  class DisassociateAgentCollaboratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An agent ID.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The agent's version.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The collaborator's ID.
    member collaborator_id : ::String, "collaboratorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collaboratorId"}

    define_shape_methods
  end

  class DisassociateAgentCollaboratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateAgentKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent from which to disassociate the
    # knowledge base.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent from which to disassociate the knowledge
    # base.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The unique identifier of the knowledge base to disassociate.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class DisassociateAgentKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An access control entry specifying a principal and their access level.
  class DocumentAccessControlEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user identifier.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of principal.
    member type_ : (AWS::BedrockAgent::AccessControlPrincipalType | ::String), "type", converter: AWS::BedrockAgent::Converters::AccessControlPrincipalType, required: true

    # **Required.**
    # Whether to allow or deny access.
    member access : (AWS::BedrockAgent::AccessControlAccess | ::String), "access", converter: AWS::BedrockAgent::Converters::AccessControlAccess, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", access="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the content of a document. Choose a
  # `dataSourceType` and include the field that corresponds to it.
  class DocumentContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of data source that is connected to the knowledge base to
    # which to ingest this document.
    member data_source_type : (AWS::BedrockAgent::ContentDataSourceType | ::String), "dataSourceType", converter: AWS::BedrockAgent::Converters::ContentDataSourceType, required: true

    # Contains information about the content to ingest into a knowledge base
    # connected to a custom data source.
    member custom : AWS::BedrockAgent::CustomContent, "custom"

    # Contains information about the content to ingest into a knowledge base
    # connected to an Amazon S3 data source
    member s3 : AWS::BedrockAgent::S3Content, "s3"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_source_type="
      @data_source_type.inspect(io)
      io << ", custom="
      io << "[REDACTED]"
      io << ", s3="
      @s3.inspect(io)
      io << ">"
    end
  end

  # Contains information that identifies the document.
  class DocumentIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of data source connected to the knowledge base that contains
    # the document.
    member data_source_type : (AWS::BedrockAgent::ContentDataSourceType | ::String), "dataSourceType", converter: AWS::BedrockAgent::Converters::ContentDataSourceType, required: true

    # Contains information that identifies the document in an S3 data
    # source.
    member s3 : AWS::BedrockAgent::S3Location, "s3"

    # Contains information that identifies the document in a custom data
    # source.
    member custom : AWS::BedrockAgent::CustomDocumentIdentifier, "custom"

    define_shape_methods
  end

  # Contains information about the metadata associate with the content to
  # ingest into a knowledge base. Choose a `type` and include the field that
  # corresponds to it.
  class DocumentMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the source source from which to add metadata.
    member type_ : (AWS::BedrockAgent::MetadataSourceType | ::String), "type", converter: AWS::BedrockAgent::Converters::MetadataSourceType, required: true

    # An array of objects, each of which defines a metadata attribute to
    # associate with the content to ingest. You define the attributes
    # inline.
    member inline_attributes : ::Array(AWS::BedrockAgent::MetadataAttribute), "inlineAttributes"

    # The Amazon S3 location of the file containing metadata to associate
    # with the content to ingest.
    member s3_location : AWS::BedrockAgent::CustomS3Location, "s3Location"

    # Access control list for the document. Used when metadata type is
    # IN_LINE_ATTRIBUTE.
    member access_control_list : ::Array(AWS::BedrockAgent::DocumentAccessControlEntry), "accessControlList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", inline_attributes="
      io << "[REDACTED]"
      io << ", s3_location="
      @s3_location.inspect(io)
      io << ", access_control_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::DocumentStatus, DocumentStatus,
    {Indexed, "INDEXED", ""},
    {PartiallyIndexed, "PARTIALLY_INDEXED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {MetadataPartiallyIndexed, "METADATA_PARTIALLY_INDEXED", ""},
    {MetadataUpdateFailed, "METADATA_UPDATE_FAILED", ""},
    {Ignored, "IGNORED", ""},
    {NotFound, "NOT_FOUND", ""},
    {Starting, "STARTING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Deleting, "DELETING", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
  )

  # Details about duplicate condition expressions found in a condition node.
  class DuplicateConditionExpressionFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node containing the duplicate condition expressions.
    member node : ::String, "node", required: true

    # **Required.**
    # The duplicated condition expression.
    member expression : ::String, "expression", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node="
      @node.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about duplicate connections found between two nodes in the flow.
  class DuplicateConnectionsFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source node where the duplicate connection starts.
    member source : ::String, "source", required: true

    # **Required.**
    # The name of the target node where the duplicate connection ends.
    member target : ::String, "target", required: true

    define_shape_methods
  end

  # Bedrock models embedding data type. Can be either float32 or binary.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::EmbeddingDataType, EmbeddingDataType,
    {Float32, "FLOAT32", ""},
    {Binary, "BINARY", ""},
  )

  # The configuration details for the embeddings model.
  class EmbeddingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The vector configuration details on the Bedrock embeddings model.
    member bedrock_embedding_model_configuration : AWS::BedrockAgent::BedrockEmbeddingModelConfiguration, "bedrockEmbeddingModelConfiguration"

    define_shape_methods
  end

  # Choose `CUSTOM` to provide your own Bedrock embedding model ARN. Choose
  # `MANAGED` to use a service-managed embedding model. For more
  # information, see [Embedding model
  # options](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-managed-create.html#kb-managed-embedding-models).
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::EmbeddingModelType, EmbeddingModelType,
    {Custom, "CUSTOM", ""},
    {Managed, "MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::EnabledOrDisabledState, EnabledOrDisabledState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The strategy used for performing context enrichment.
  class EnrichmentStrategyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method used for the context enrichment strategy.
    member method : (AWS::BedrockAgent::EnrichmentStrategyMethod | ::String), "method", converter: AWS::BedrockAgent::Converters::EnrichmentStrategyMethod, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::EnrichmentStrategyMethod, EnrichmentStrategyMethod,
    {ChunkEntityExtraction, "CHUNK_ENTITY_EXTRACTION", ""},
  )

  # Specifies a metadata field to include or exclude during the reranking
  # process.
  class FieldForReranking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the metadata field to include or exclude during reranking.
    member field_name : ::String, "fieldName", required: true

    define_shape_methods
  end

  # The data type of a custom metadata field. Valid values:
  #
  # - `STRING` – The field holds a single string value.
  # - `STRING_LIST` – The field holds a list of string values.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FieldType, FieldType,
    {String, "STRING", ""},
    {StringList, "STRING_LIST", ""},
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

  # Determines how multiple nodes in a flow can run in parallel. Running
  # nodes concurrently can improve your flow's performance.
  class FlowAliasConcurrencyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of concurrency to use for parallel node execution. Specify
    # one of the following options:
    #
    # - `Automatic` - Amazon Bedrock determines which nodes can be executed
    #   in parallel based on the flow definition and its dependencies.
    # - `Manual` - You specify which nodes can be executed in parallel.
    member type_ : (AWS::BedrockAgent::ConcurrencyType | ::String), "type", converter: AWS::BedrockAgent::Converters::ConcurrencyType, required: true

    # The maximum number of nodes that can be executed concurrently in the
    # flow.
    member max_concurrency : ::Int32, "maxConcurrency"

    define_shape_methods
  end

  # Contains information about a version that the alias maps to.
  class FlowAliasRoutingConfigurationListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The version that the alias maps to.
    member flow_version : ::String, "flowVersion"

    define_shape_methods
  end

  # Contains information about an alias of a flow.
  #
  # This data type is used in the following API operations:
  #
  # - [ListFlowAliases
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ListFlowAliases.html#API_agent_ListFlowAliases_ResponseSyntax)
  class FlowAliasSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alias.
    member name : ::String, "name", required: true

    # **Required.**
    # A list of configurations about the versions that the alias maps to.
    # Currently, you can only specify one.
    member routing_configuration : ::Array(AWS::BedrockAgent::FlowAliasRoutingConfigurationListItem), "routingConfiguration", required: true

    # **Required.**
    # The unique identifier of the flow.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The unique identifier of the alias of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alias.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time at which the alias was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the alias was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the alias.
    member description : ::String, "description"

    # The configuration that specifies how nodes in the flow are executed
    # concurrently.
    member concurrency_configuration : AWS::BedrockAgent::FlowAliasConcurrencyConfiguration, "concurrencyConfiguration"

    define_shape_methods
  end

  # Defines a condition in the condition node.
  class FlowCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the condition that you can reference.
    member name : ::String, "name", required: true

    # Defines the condition. You must refer to at least one of the inputs in
    # the condition. For more information, expand the Condition node section
    # in [Node types in prompt
    # flows](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-how-it-works.html#flows-nodes).
    member expression : ::String, "expression"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of a connection between a condition node and another
  # node.
  class FlowConditionalConnectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The condition that triggers this connection. For more information
    # about how to write conditions, see the **Condition** node type in the
    # [Node
    # types](https://docs.aws.amazon.com/bedrock/latest/userguide/node-types.html)
    # topic in the Amazon Bedrock User Guide.
    member condition : ::String, "condition", required: true

    define_shape_methods
  end

  # Contains information about a connection between two nodes in the flow.
  class FlowConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the source node that the connection begins from is a condition
    # node (`Conditional`) or not (`Data`).
    member type_ : (AWS::BedrockAgent::FlowConnectionType | ::String), "type", converter: AWS::BedrockAgent::Converters::FlowConnectionType, required: true

    # **Required.**
    # A name for the connection that you can reference.
    member name : ::String, "name", required: true

    # **Required.**
    # The node that the connection starts at.
    member source : ::String, "source", required: true

    # **Required.**
    # The node that the connection ends at.
    member target : ::String, "target", required: true

    # The configuration of the connection.
    member configuration : AWS::BedrockAgent::FlowConnectionConfiguration::Type, "configuration", converter: AWS::BedrockAgent::FlowConnectionConfiguration

    define_shape_methods
  end

  # The configuration of the connection.
  module FlowConnectionConfiguration
    module Readers
      define_variant_readers(
        {as_data, Variants::Data, AWS::BedrockAgent::FlowDataConnectionConfiguration},
        {as_conditional, Variants::Conditional, AWS::BedrockAgent::FlowConditionalConnectionConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration of a connection originating from a node that isn't a
      # Condition node.
      class Data
        getter value : AWS::BedrockAgent::FlowDataConnectionConfiguration

        def initialize(@value : AWS::BedrockAgent::FlowDataConnectionConfiguration)
        end

        include Readers
        override_variant_reader(as_data, AWS::BedrockAgent::FlowDataConnectionConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::FlowDataConnectionConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration of a connection originating from a Condition node.
      class Conditional
        getter value : AWS::BedrockAgent::FlowConditionalConnectionConfiguration

        def initialize(@value : AWS::BedrockAgent::FlowConditionalConnectionConfiguration)
        end

        include Readers
        override_variant_reader(as_conditional, AWS::BedrockAgent::FlowConditionalConnectionConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::FlowConditionalConnectionConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Data | Variants::Conditional | Unknown

    define_variant_factories(
      {data, Data, AWS::BedrockAgent::FlowDataConnectionConfiguration},
      {conditional, Conditional, AWS::BedrockAgent::FlowConditionalConnectionConfiguration},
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
                 when "data"        then Variants::Data.new(pull)
                 when "conditional" then Variants::Conditional.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowConnectionConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowConnectionConfiguration",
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
              in Variants::Data        then "data"
              in Variants::Conditional then "conditional"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::FlowConnectionConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::FlowConnectionConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::FlowConnectionConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::FlowConnectionConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::FlowConnectionConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FlowConnectionType, FlowConnectionType,
    {Data, "Data", ""},
    {Conditional, "Conditional", ""},
  )

  # The configuration of a connection originating from a node that isn't a
  # Condition node.
  class FlowDataConnectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the output in the source node that the connection begins
    # from.
    member source_output : ::String, "sourceOutput", required: true

    # **Required.**
    # The name of the input in the target node that the connection ends at.
    member target_input : ::String, "targetInput", required: true

    define_shape_methods
  end

  # The definition of the nodes and connections between nodes in the flow.
  class FlowDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of node definitions in the flow.
    member nodes : ::Array(AWS::BedrockAgent::FlowNode), "nodes"

    # An array of connection definitions in the flow.
    member connections : ::Array(AWS::BedrockAgent::FlowConnection), "connections"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " nodes="
      io << "[REDACTED]"
      io << ", connections="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations about a node in the flow.
  class FlowNode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the node.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of node. This value must match the name of the key that you
    # provide in the configuration you provide in the
    # `FlowNodeConfiguration` field.
    member type_ : (AWS::BedrockAgent::FlowNodeType | ::String), "type", converter: AWS::BedrockAgent::Converters::FlowNodeType, required: true

    # Contains configurations for the node.
    member configuration : AWS::BedrockAgent::FlowNodeConfiguration::Type, "configuration", converter: AWS::BedrockAgent::FlowNodeConfiguration

    # An array of objects, each of which contains information about an input
    # into the node.
    member inputs : ::Array(AWS::BedrockAgent::FlowNodeInput), "inputs"

    # A list of objects, each of which contains information about an output
    # from the node.
    member outputs : ::Array(AWS::BedrockAgent::FlowNodeOutput), "outputs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", inputs="
      io << "[REDACTED]"
      io << ", outputs="
      @outputs.inspect(io)
      io << ">"
    end
  end

  # Contains configurations for a node in your flow. For more information, see
  # [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  module FlowNodeConfiguration
    module Readers
      define_variant_readers(
        {as_input, Variants::Input, AWS::BedrockAgent::InputFlowNodeConfiguration},
        {as_output, Variants::Output, AWS::BedrockAgent::OutputFlowNodeConfiguration},
        {as_knowledge_base, Variants::KnowledgeBase, AWS::BedrockAgent::KnowledgeBaseFlowNodeConfiguration},
        {as_condition, Variants::Condition, AWS::BedrockAgent::ConditionFlowNodeConfiguration},
        {as_lex, Variants::Lex, AWS::BedrockAgent::LexFlowNodeConfiguration},
        {as_prompt, Variants::Prompt, AWS::BedrockAgent::PromptFlowNodeConfiguration},
        {as_lambda_function, Variants::LambdaFunction, AWS::BedrockAgent::LambdaFunctionFlowNodeConfiguration},
        {as_storage, Variants::Storage, AWS::BedrockAgent::StorageFlowNodeConfiguration},
        {as_agent, Variants::Agent, AWS::BedrockAgent::AgentFlowNodeConfiguration},
        {as_retrieval, Variants::Retrieval, AWS::BedrockAgent::RetrievalFlowNodeConfiguration},
        {as_iterator, Variants::Iterator, AWS::BedrockAgent::IteratorFlowNodeConfiguration},
        {as_collector, Variants::Collector, AWS::BedrockAgent::CollectorFlowNodeConfiguration},
        {as_inline_code, Variants::InlineCode, AWS::BedrockAgent::InlineCodeFlowNodeConfiguration},
        {as_loop, Variants::Loop, AWS::BedrockAgent::LoopFlowNodeConfiguration},
        {as_loop_input, Variants::LoopInput, AWS::BedrockAgent::LoopInputFlowNodeConfiguration},
        {as_loop_controller, Variants::LoopController, AWS::BedrockAgent::LoopControllerFlowNodeConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configurations for an input flow node in your flow. The first
      # node in the flow. `inputs` can't be specified for this node.
      class Input
        getter value : AWS::BedrockAgent::InputFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::InputFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_input, AWS::BedrockAgent::InputFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::InputFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for an output flow node in your flow. The last
      # node in the flow. `outputs` can't be specified for this node.
      class Output
        getter value : AWS::BedrockAgent::OutputFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::OutputFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_output, AWS::BedrockAgent::OutputFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::OutputFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a knowledge base node in your flow.
      # Queries a knowledge base and returns the retrieved results or
      # generated response.
      class KnowledgeBase
        getter value : AWS::BedrockAgent::KnowledgeBaseFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::KnowledgeBaseFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_knowledge_base, AWS::BedrockAgent::KnowledgeBaseFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::KnowledgeBaseFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a condition node in your flow. Defines
      # conditions that lead to different branches of the flow.
      class Condition
        getter value : AWS::BedrockAgent::ConditionFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::ConditionFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_condition, AWS::BedrockAgent::ConditionFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::ConditionFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a Lex node in your flow. Invokes an Amazon
      # Lex bot to identify the intent of the input and return the intent as
      # the output.
      class Lex
        getter value : AWS::BedrockAgent::LexFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::LexFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_lex, AWS::BedrockAgent::LexFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::LexFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a prompt node in your flow. Runs a prompt
      # and generates the model response as the output. You can use a prompt
      # from Prompt management or you can configure one in this node.
      class Prompt
        getter value : AWS::BedrockAgent::PromptFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::PromptFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_prompt, AWS::BedrockAgent::PromptFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::PromptFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a Lambda function node in your flow.
      # Invokes an Lambda function.
      class LambdaFunction
        getter value : AWS::BedrockAgent::LambdaFunctionFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::LambdaFunctionFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_lambda_function, AWS::BedrockAgent::LambdaFunctionFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::LambdaFunctionFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a storage node in your flow. Stores an
      # input in an Amazon S3 location.
      class Storage
        getter value : AWS::BedrockAgent::StorageFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::StorageFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_storage, AWS::BedrockAgent::StorageFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::StorageFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for an agent node in your flow. Invokes an
      # alias of an agent and returns the response.
      class Agent
        getter value : AWS::BedrockAgent::AgentFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::AgentFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_agent, AWS::BedrockAgent::AgentFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::AgentFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a retrieval node in your flow. Retrieves
      # data from an Amazon S3 location and returns it as the output.
      class Retrieval
        getter value : AWS::BedrockAgent::RetrievalFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::RetrievalFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_retrieval, AWS::BedrockAgent::RetrievalFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::RetrievalFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for an iterator node in your flow. Takes an
      # input that is an array and iteratively sends each item of the array as
      # an output to the following node. The size of the array is also
      # returned in the output.
      #
      # The output flow node at the end of the flow iteration will return a
      # response for each member of the array. To return only one response,
      # you can include a collector node downstream from the iterator node.
      class Iterator
        getter value : AWS::BedrockAgent::IteratorFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::IteratorFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_iterator, AWS::BedrockAgent::IteratorFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::IteratorFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a collector node in your flow. Collects an
      # iteration of inputs and consolidates them into an array of outputs.
      class Collector
        getter value : AWS::BedrockAgent::CollectorFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::CollectorFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_collector, AWS::BedrockAgent::CollectorFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::CollectorFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for an inline code node in your flow. Inline
      # code nodes let you write and execute code directly within your flow,
      # enabling data transformations, custom logic, and integrations without
      # needing an external Lambda function.
      class InlineCode
        getter value : AWS::BedrockAgent::InlineCodeFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::InlineCodeFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_inline_code, AWS::BedrockAgent::InlineCodeFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::InlineCodeFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a DoWhile loop in your flow.
      class Loop
        getter value : AWS::BedrockAgent::LoopFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::LoopFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_loop, AWS::BedrockAgent::LoopFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::LoopFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains input node configurations for a DoWhile loop in your flow.
      class LoopInput
        getter value : AWS::BedrockAgent::LoopInputFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::LoopInputFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_loop_input, AWS::BedrockAgent::LoopInputFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::LoopInputFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains controller node configurations for a DoWhile loop in your
      # flow.
      class LoopController
        getter value : AWS::BedrockAgent::LoopControllerFlowNodeConfiguration

        def initialize(@value : AWS::BedrockAgent::LoopControllerFlowNodeConfiguration)
        end

        include Readers
        override_variant_reader(as_loop_controller, AWS::BedrockAgent::LoopControllerFlowNodeConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::LoopControllerFlowNodeConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Input | Variants::Output | Variants::KnowledgeBase | Variants::Condition | Variants::Lex | Variants::Prompt | Variants::LambdaFunction | Variants::Storage | Variants::Agent | Variants::Retrieval | Variants::Iterator | Variants::Collector | Variants::InlineCode | Variants::Loop | Variants::LoopInput | Variants::LoopController | Unknown

    define_variant_factories(
      {input, Input, AWS::BedrockAgent::InputFlowNodeConfiguration},
      {output, Output, AWS::BedrockAgent::OutputFlowNodeConfiguration},
      {knowledge_base, KnowledgeBase, AWS::BedrockAgent::KnowledgeBaseFlowNodeConfiguration},
      {condition, Condition, AWS::BedrockAgent::ConditionFlowNodeConfiguration},
      {lex, Lex, AWS::BedrockAgent::LexFlowNodeConfiguration},
      {prompt, Prompt, AWS::BedrockAgent::PromptFlowNodeConfiguration},
      {lambda_function, LambdaFunction, AWS::BedrockAgent::LambdaFunctionFlowNodeConfiguration},
      {storage, Storage, AWS::BedrockAgent::StorageFlowNodeConfiguration},
      {agent, Agent, AWS::BedrockAgent::AgentFlowNodeConfiguration},
      {retrieval, Retrieval, AWS::BedrockAgent::RetrievalFlowNodeConfiguration},
      {iterator, Iterator, AWS::BedrockAgent::IteratorFlowNodeConfiguration},
      {collector, Collector, AWS::BedrockAgent::CollectorFlowNodeConfiguration},
      {inline_code, InlineCode, AWS::BedrockAgent::InlineCodeFlowNodeConfiguration},
      {loop, Loop, AWS::BedrockAgent::LoopFlowNodeConfiguration},
      {loop_input, LoopInput, AWS::BedrockAgent::LoopInputFlowNodeConfiguration},
      {loop_controller, LoopController, AWS::BedrockAgent::LoopControllerFlowNodeConfiguration},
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
                 when "input"          then Variants::Input.new(pull)
                 when "output"         then Variants::Output.new(pull)
                 when "knowledgeBase"  then Variants::KnowledgeBase.new(pull)
                 when "condition"      then Variants::Condition.new(pull)
                 when "lex"            then Variants::Lex.new(pull)
                 when "prompt"         then Variants::Prompt.new(pull)
                 when "lambdaFunction" then Variants::LambdaFunction.new(pull)
                 when "storage"        then Variants::Storage.new(pull)
                 when "agent"          then Variants::Agent.new(pull)
                 when "retrieval"      then Variants::Retrieval.new(pull)
                 when "iterator"       then Variants::Iterator.new(pull)
                 when "collector"      then Variants::Collector.new(pull)
                 when "inlineCode"     then Variants::InlineCode.new(pull)
                 when "loop"           then Variants::Loop.new(pull)
                 when "loopInput"      then Variants::LoopInput.new(pull)
                 when "loopController" then Variants::LoopController.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowNodeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowNodeConfiguration",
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
              in Variants::Input          then "input"
              in Variants::Output         then "output"
              in Variants::KnowledgeBase  then "knowledgeBase"
              in Variants::Condition      then "condition"
              in Variants::Lex            then "lex"
              in Variants::Prompt         then "prompt"
              in Variants::LambdaFunction then "lambdaFunction"
              in Variants::Storage        then "storage"
              in Variants::Agent          then "agent"
              in Variants::Retrieval      then "retrieval"
              in Variants::Iterator       then "iterator"
              in Variants::Collector      then "collector"
              in Variants::InlineCode     then "inlineCode"
              in Variants::Loop           then "loop"
              in Variants::LoopInput      then "loopInput"
              in Variants::LoopController then "loopController"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::FlowNodeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::FlowNodeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::FlowNodeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::FlowNodeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::FlowNodeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FlowNodeIODataType, FlowNodeIODataType,
    {String, "String", ""},
    {Number, "Number", ""},
    {Boolean, "Boolean", ""},
    {Object, "Object", ""},
    {Array, "Array", ""},
  )

  # Contains configurations for an input in an Amazon Bedrock Flows node.
  class FlowNodeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies a name for the input that you can reference.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies the data type of the input. If the input doesn't match this
    # type at runtime, a validation error will be thrown.
    member type_ : (AWS::BedrockAgent::FlowNodeIODataType | ::String), "type", converter: AWS::BedrockAgent::Converters::FlowNodeIODataType, required: true

    # **Required.**
    # An expression that formats the input for the node. For an explanation
    # of how to create expressions, see [Expressions in Prompt flows in
    # Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-expressions.html).
    member expression : ::String, "expression", required: true

    # Specifies how input data flows between iterations in a DoWhile loop.
    #
    # - `LoopCondition` - Controls whether the loop continues by evaluating
    #   condition expressions against the input data. Use this category to
    #   define the condition that determines if the loop should continue.
    # - `ReturnValueToLoopStart` - Defines data to pass back to the start of
    #   the loop's next iteration. Use this category for variables that you
    #   want to update for each loop iteration.
    # - `ExitLoop` - Defines the value that's available once the loop ends.
    #   Use this category to expose loop results to nodes outside the loop.
    member category : (AWS::BedrockAgent::FlowNodeInputCategory | ::String), "category", converter: AWS::BedrockAgent::Converters::FlowNodeInputCategory

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ", category="
      @category.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FlowNodeInputCategory, FlowNodeInputCategory,
    {LoopCondition, "LoopCondition", ""},
    {ReturnValueToLoopStart, "ReturnValueToLoopStart", ""},
    {ExitLoop, "ExitLoop", ""},
  )

  # Contains configurations for an output from a node.
  class FlowNodeOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the output that you can reference.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the output. If the output doesn't match this type at
    # runtime, a validation error will be thrown.
    member type_ : (AWS::BedrockAgent::FlowNodeIODataType | ::String), "type", converter: AWS::BedrockAgent::Converters::FlowNodeIODataType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FlowNodeType, FlowNodeType,
    {Input, "Input", ""},
    {Output, "Output", ""},
    {KnowledgeBase, "KnowledgeBase", ""},
    {Condition, "Condition", ""},
    {Lex, "Lex", ""},
    {Prompt, "Prompt", ""},
    {LambdaFunction, "LambdaFunction", ""},
    {Storage, "Storage", ""},
    {Agent, "Agent", ""},
    {Retrieval, "Retrieval", ""},
    {Iterator, "Iterator", ""},
    {Collector, "Collector", ""},
    {InlineCode, "InlineCode", ""},
    {Loop, "Loop", ""},
    {LoopInput, "LoopInput", ""},
    {LoopController, "LoopController", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FlowStatus, FlowStatus,
    {Failed, "Failed", ""},
    {Prepared, "Prepared", ""},
    {Preparing, "Preparing", ""},
    {NotPrepared, "NotPrepared", ""},
  )

  # Contains the definition of a flow.
  class FlowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the flow. The following statuses are possible:
    #
    # - NotPrepared – The flow has been created or updated, but hasn't
    #   been prepared. If you just created the flow, you can't test it. If
    #   you updated the flow, the `DRAFT` version won't contain the latest
    #   changes for testing. Send a
    #   [PrepareFlow](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PrepareFlow.html)
    #   request to package the latest changes into the `DRAFT` version.
    # - Preparing – The flow is being prepared so that the `DRAFT` version
    #   contains the latest changes for testing.
    # - Prepared – The flow is prepared and the `DRAFT` version contains
    #   the latest changes for testing.
    # - Failed – The last API operation that you invoked on the flow
    #   failed. Send a
    #   [GetFlow](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetFlow.html)
    #   request and check the error message in the `validations` field.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the flow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The latest version of the flow.
    member version : ::String, "version", required: true

    # A description of the flow.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains information about validation of the flow.
  #
  # This data type is used in the following API operations:
  #
  # - [GetFlow
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetFlow.html#API_agent_GetFlow_ResponseSyntax)
  # - [GetFlowVersion
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetFlowVersion.html#API_agent_GetFlowVersion_ResponseSyntax)
  class FlowValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the validation error.
    member message : ::String, "message", required: true

    # **Required.**
    # The severity of the issue described in the message.
    member severity : (AWS::BedrockAgent::FlowValidationSeverity | ::String), "severity", converter: AWS::BedrockAgent::Converters::FlowValidationSeverity, required: true

    # Specific details about the validation issue encountered in the flow.
    member details : AWS::BedrockAgent::FlowValidationDetails::Type, "details", converter: AWS::BedrockAgent::FlowValidationDetails

    # The type of validation issue encountered in the flow.
    member type_ : (AWS::BedrockAgent::FlowValidationType | ::String), "type", converter: AWS::BedrockAgent::Converters::FlowValidationType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      @message.inspect(io)
      io << ", severity="
      @severity.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  # A union type containing various possible validation issues in the flow.
  module FlowValidationDetails
    module Readers
      define_variant_readers(
        {as_cyclic_connection, Variants::CyclicConnection, AWS::BedrockAgent::CyclicConnectionFlowValidationDetails},
        {as_duplicate_connections, Variants::DuplicateConnections, AWS::BedrockAgent::DuplicateConnectionsFlowValidationDetails},
        {as_duplicate_condition_expression, Variants::DuplicateConditionExpression, AWS::BedrockAgent::DuplicateConditionExpressionFlowValidationDetails},
        {as_unreachable_node, Variants::UnreachableNode, AWS::BedrockAgent::UnreachableNodeFlowValidationDetails},
        {as_unknown_connection_source, Variants::UnknownConnectionSource, AWS::BedrockAgent::UnknownConnectionSourceFlowValidationDetails},
        {as_unknown_connection_source_output, Variants::UnknownConnectionSourceOutput, AWS::BedrockAgent::UnknownConnectionSourceOutputFlowValidationDetails},
        {as_unknown_connection_target, Variants::UnknownConnectionTarget, AWS::BedrockAgent::UnknownConnectionTargetFlowValidationDetails},
        {as_unknown_connection_target_input, Variants::UnknownConnectionTargetInput, AWS::BedrockAgent::UnknownConnectionTargetInputFlowValidationDetails},
        {as_unknown_connection_condition, Variants::UnknownConnectionCondition, AWS::BedrockAgent::UnknownConnectionConditionFlowValidationDetails},
        {as_malformed_condition_expression, Variants::MalformedConditionExpression, AWS::BedrockAgent::MalformedConditionExpressionFlowValidationDetails},
        {as_malformed_node_input_expression, Variants::MalformedNodeInputExpression, AWS::BedrockAgent::MalformedNodeInputExpressionFlowValidationDetails},
        {as_mismatched_node_input_type, Variants::MismatchedNodeInputType, AWS::BedrockAgent::MismatchedNodeInputTypeFlowValidationDetails},
        {as_mismatched_node_output_type, Variants::MismatchedNodeOutputType, AWS::BedrockAgent::MismatchedNodeOutputTypeFlowValidationDetails},
        {as_incompatible_connection_data_type, Variants::IncompatibleConnectionDataType, AWS::BedrockAgent::IncompatibleConnectionDataTypeFlowValidationDetails},
        {as_missing_connection_configuration, Variants::MissingConnectionConfiguration, AWS::BedrockAgent::MissingConnectionConfigurationFlowValidationDetails},
        {as_missing_default_condition, Variants::MissingDefaultCondition, AWS::BedrockAgent::MissingDefaultConditionFlowValidationDetails},
        {as_missing_ending_nodes, Variants::MissingEndingNodes, AWS::BedrockAgent::MissingEndingNodesFlowValidationDetails},
        {as_missing_node_configuration, Variants::MissingNodeConfiguration, AWS::BedrockAgent::MissingNodeConfigurationFlowValidationDetails},
        {as_missing_node_input, Variants::MissingNodeInput, AWS::BedrockAgent::MissingNodeInputFlowValidationDetails},
        {as_missing_node_output, Variants::MissingNodeOutput, AWS::BedrockAgent::MissingNodeOutputFlowValidationDetails},
        {as_missing_starting_nodes, Variants::MissingStartingNodes, AWS::BedrockAgent::MissingStartingNodesFlowValidationDetails},
        {as_multiple_node_input_connections, Variants::MultipleNodeInputConnections, AWS::BedrockAgent::MultipleNodeInputConnectionsFlowValidationDetails},
        {as_unfulfilled_node_input, Variants::UnfulfilledNodeInput, AWS::BedrockAgent::UnfulfilledNodeInputFlowValidationDetails},
        {as_unsatisfied_connection_conditions, Variants::UnsatisfiedConnectionConditions, AWS::BedrockAgent::UnsatisfiedConnectionConditionsFlowValidationDetails},
        {as_unspecified, Variants::Unspecified, AWS::BedrockAgent::UnspecifiedFlowValidationDetails},
        {as_unknown_node_input, Variants::UnknownNodeInput, AWS::BedrockAgent::UnknownNodeInputFlowValidationDetails},
        {as_unknown_node_output, Variants::UnknownNodeOutput, AWS::BedrockAgent::UnknownNodeOutputFlowValidationDetails},
        {as_missing_loop_input_node, Variants::MissingLoopInputNode, AWS::BedrockAgent::MissingLoopInputNodeFlowValidationDetails},
        {as_missing_loop_controller_node, Variants::MissingLoopControllerNode, AWS::BedrockAgent::MissingLoopControllerNodeFlowValidationDetails},
        {as_multiple_loop_input_nodes, Variants::MultipleLoopInputNodes, AWS::BedrockAgent::MultipleLoopInputNodesFlowValidationDetails},
        {as_multiple_loop_controller_nodes, Variants::MultipleLoopControllerNodes, AWS::BedrockAgent::MultipleLoopControllerNodesFlowValidationDetails},
        {as_loop_incompatible_node_type, Variants::LoopIncompatibleNodeType, AWS::BedrockAgent::LoopIncompatibleNodeTypeFlowValidationDetails},
        {as_invalid_loop_boundary, Variants::InvalidLoopBoundary, AWS::BedrockAgent::InvalidLoopBoundaryFlowValidationDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about a cyclic connection in the flow.
      class CyclicConnection
        getter value : AWS::BedrockAgent::CyclicConnectionFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::CyclicConnectionFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_cyclic_connection, AWS::BedrockAgent::CyclicConnectionFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::CyclicConnectionFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about duplicate connections between nodes.
      class DuplicateConnections
        getter value : AWS::BedrockAgent::DuplicateConnectionsFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::DuplicateConnectionsFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_duplicate_connections, AWS::BedrockAgent::DuplicateConnectionsFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::DuplicateConnectionsFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about duplicate condition expressions in a node.
      class DuplicateConditionExpression
        getter value : AWS::BedrockAgent::DuplicateConditionExpressionFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::DuplicateConditionExpressionFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_duplicate_condition_expression, AWS::BedrockAgent::DuplicateConditionExpressionFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::DuplicateConditionExpressionFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unreachable node in the flow.
      class UnreachableNode
        getter value : AWS::BedrockAgent::UnreachableNodeFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnreachableNodeFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unreachable_node, AWS::BedrockAgent::UnreachableNodeFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnreachableNodeFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unknown source node for a connection.
      class UnknownConnectionSource
        getter value : AWS::BedrockAgent::UnknownConnectionSourceFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnknownConnectionSourceFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unknown_connection_source, AWS::BedrockAgent::UnknownConnectionSourceFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnknownConnectionSourceFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unknown source output for a connection.
      class UnknownConnectionSourceOutput
        getter value : AWS::BedrockAgent::UnknownConnectionSourceOutputFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnknownConnectionSourceOutputFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unknown_connection_source_output, AWS::BedrockAgent::UnknownConnectionSourceOutputFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnknownConnectionSourceOutputFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unknown target node for a connection.
      class UnknownConnectionTarget
        getter value : AWS::BedrockAgent::UnknownConnectionTargetFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnknownConnectionTargetFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unknown_connection_target, AWS::BedrockAgent::UnknownConnectionTargetFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnknownConnectionTargetFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unknown target input for a connection.
      class UnknownConnectionTargetInput
        getter value : AWS::BedrockAgent::UnknownConnectionTargetInputFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnknownConnectionTargetInputFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unknown_connection_target_input, AWS::BedrockAgent::UnknownConnectionTargetInputFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnknownConnectionTargetInputFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unknown condition for a connection.
      class UnknownConnectionCondition
        getter value : AWS::BedrockAgent::UnknownConnectionConditionFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnknownConnectionConditionFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unknown_connection_condition, AWS::BedrockAgent::UnknownConnectionConditionFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnknownConnectionConditionFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a malformed condition expression in a node.
      class MalformedConditionExpression
        getter value : AWS::BedrockAgent::MalformedConditionExpressionFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MalformedConditionExpressionFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_malformed_condition_expression, AWS::BedrockAgent::MalformedConditionExpressionFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MalformedConditionExpressionFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a malformed input expression in a node.
      class MalformedNodeInputExpression
        getter value : AWS::BedrockAgent::MalformedNodeInputExpressionFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MalformedNodeInputExpressionFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_malformed_node_input_expression, AWS::BedrockAgent::MalformedNodeInputExpressionFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MalformedNodeInputExpressionFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about mismatched input data types in a node.
      class MismatchedNodeInputType
        getter value : AWS::BedrockAgent::MismatchedNodeInputTypeFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MismatchedNodeInputTypeFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_mismatched_node_input_type, AWS::BedrockAgent::MismatchedNodeInputTypeFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MismatchedNodeInputTypeFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about mismatched output data types in a node.
      class MismatchedNodeOutputType
        getter value : AWS::BedrockAgent::MismatchedNodeOutputTypeFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MismatchedNodeOutputTypeFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_mismatched_node_output_type, AWS::BedrockAgent::MismatchedNodeOutputTypeFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MismatchedNodeOutputTypeFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about incompatible data types in a connection.
      class IncompatibleConnectionDataType
        getter value : AWS::BedrockAgent::IncompatibleConnectionDataTypeFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::IncompatibleConnectionDataTypeFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_incompatible_connection_data_type, AWS::BedrockAgent::IncompatibleConnectionDataTypeFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::IncompatibleConnectionDataTypeFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about missing configuration for a connection.
      class MissingConnectionConfiguration
        getter value : AWS::BedrockAgent::MissingConnectionConfigurationFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingConnectionConfigurationFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_connection_configuration, AWS::BedrockAgent::MissingConnectionConfigurationFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingConnectionConfigurationFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a missing default condition in a conditional node.
      class MissingDefaultCondition
        getter value : AWS::BedrockAgent::MissingDefaultConditionFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingDefaultConditionFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_default_condition, AWS::BedrockAgent::MissingDefaultConditionFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingDefaultConditionFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about missing ending nodes in the flow.
      class MissingEndingNodes
        getter value : AWS::BedrockAgent::MissingEndingNodesFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingEndingNodesFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_ending_nodes, AWS::BedrockAgent::MissingEndingNodesFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingEndingNodesFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about missing configuration for a node.
      class MissingNodeConfiguration
        getter value : AWS::BedrockAgent::MissingNodeConfigurationFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingNodeConfigurationFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_node_configuration, AWS::BedrockAgent::MissingNodeConfigurationFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingNodeConfigurationFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a missing required input in a node.
      class MissingNodeInput
        getter value : AWS::BedrockAgent::MissingNodeInputFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingNodeInputFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_node_input, AWS::BedrockAgent::MissingNodeInputFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingNodeInputFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a missing required output in a node.
      class MissingNodeOutput
        getter value : AWS::BedrockAgent::MissingNodeOutputFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingNodeOutputFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_node_output, AWS::BedrockAgent::MissingNodeOutputFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingNodeOutputFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about missing starting nodes in the flow.
      class MissingStartingNodes
        getter value : AWS::BedrockAgent::MissingStartingNodesFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingStartingNodesFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_starting_nodes, AWS::BedrockAgent::MissingStartingNodesFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingStartingNodesFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about multiple connections to a single node input.
      class MultipleNodeInputConnections
        getter value : AWS::BedrockAgent::MultipleNodeInputConnectionsFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MultipleNodeInputConnectionsFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_multiple_node_input_connections, AWS::BedrockAgent::MultipleNodeInputConnectionsFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MultipleNodeInputConnectionsFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unfulfilled node input with no valid connections.
      class UnfulfilledNodeInput
        getter value : AWS::BedrockAgent::UnfulfilledNodeInputFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnfulfilledNodeInputFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unfulfilled_node_input, AWS::BedrockAgent::UnfulfilledNodeInputFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnfulfilledNodeInputFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about unsatisfied conditions for a connection.
      class UnsatisfiedConnectionConditions
        getter value : AWS::BedrockAgent::UnsatisfiedConnectionConditionsFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnsatisfiedConnectionConditionsFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unsatisfied_connection_conditions, AWS::BedrockAgent::UnsatisfiedConnectionConditionsFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnsatisfiedConnectionConditionsFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unspecified validation.
      class Unspecified
        getter value : AWS::BedrockAgent::UnspecifiedFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnspecifiedFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unspecified, AWS::BedrockAgent::UnspecifiedFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnspecifiedFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unknown input for a node.
      class UnknownNodeInput
        getter value : AWS::BedrockAgent::UnknownNodeInputFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnknownNodeInputFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unknown_node_input, AWS::BedrockAgent::UnknownNodeInputFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnknownNodeInputFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about an unknown output for a node.
      class UnknownNodeOutput
        getter value : AWS::BedrockAgent::UnknownNodeOutputFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::UnknownNodeOutputFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_unknown_node_output, AWS::BedrockAgent::UnknownNodeOutputFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::UnknownNodeOutputFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a flow that's missing a required `LoopInput` node in a
      # DoWhile loop.
      class MissingLoopInputNode
        getter value : AWS::BedrockAgent::MissingLoopInputNodeFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingLoopInputNodeFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_loop_input_node, AWS::BedrockAgent::MissingLoopInputNodeFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingLoopInputNodeFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a flow that's missing a required `LoopController` node
      # in a DoWhile loop.
      class MissingLoopControllerNode
        getter value : AWS::BedrockAgent::MissingLoopControllerNodeFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MissingLoopControllerNodeFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_missing_loop_controller_node, AWS::BedrockAgent::MissingLoopControllerNodeFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MissingLoopControllerNodeFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a flow that contains multiple `LoopInput` nodes in a
      # DoWhile loop.
      class MultipleLoopInputNodes
        getter value : AWS::BedrockAgent::MultipleLoopInputNodesFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MultipleLoopInputNodesFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_multiple_loop_input_nodes, AWS::BedrockAgent::MultipleLoopInputNodesFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MultipleLoopInputNodesFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a flow that contains multiple `LoopController` nodes in
      # a DoWhile loop.
      class MultipleLoopControllerNodes
        getter value : AWS::BedrockAgent::MultipleLoopControllerNodesFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::MultipleLoopControllerNodesFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_multiple_loop_controller_nodes, AWS::BedrockAgent::MultipleLoopControllerNodesFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MultipleLoopControllerNodesFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a flow that includes incompatible node types in a
      # DoWhile loop.
      class LoopIncompatibleNodeType
        getter value : AWS::BedrockAgent::LoopIncompatibleNodeTypeFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::LoopIncompatibleNodeTypeFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_loop_incompatible_node_type, AWS::BedrockAgent::LoopIncompatibleNodeTypeFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::LoopIncompatibleNodeTypeFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a flow that includes connections that violate loop
      # boundary rules.
      class InvalidLoopBoundary
        getter value : AWS::BedrockAgent::InvalidLoopBoundaryFlowValidationDetails

        def initialize(@value : AWS::BedrockAgent::InvalidLoopBoundaryFlowValidationDetails)
        end

        include Readers
        override_variant_reader(as_invalid_loop_boundary, AWS::BedrockAgent::InvalidLoopBoundaryFlowValidationDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::InvalidLoopBoundaryFlowValidationDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CyclicConnection | Variants::DuplicateConnections | Variants::DuplicateConditionExpression | Variants::UnreachableNode | Variants::UnknownConnectionSource | Variants::UnknownConnectionSourceOutput | Variants::UnknownConnectionTarget | Variants::UnknownConnectionTargetInput | Variants::UnknownConnectionCondition | Variants::MalformedConditionExpression | Variants::MalformedNodeInputExpression | Variants::MismatchedNodeInputType | Variants::MismatchedNodeOutputType | Variants::IncompatibleConnectionDataType | Variants::MissingConnectionConfiguration | Variants::MissingDefaultCondition | Variants::MissingEndingNodes | Variants::MissingNodeConfiguration | Variants::MissingNodeInput | Variants::MissingNodeOutput | Variants::MissingStartingNodes | Variants::MultipleNodeInputConnections | Variants::UnfulfilledNodeInput | Variants::UnsatisfiedConnectionConditions | Variants::Unspecified | Variants::UnknownNodeInput | Variants::UnknownNodeOutput | Variants::MissingLoopInputNode | Variants::MissingLoopControllerNode | Variants::MultipleLoopInputNodes | Variants::MultipleLoopControllerNodes | Variants::LoopIncompatibleNodeType | Variants::InvalidLoopBoundary | Unknown

    define_variant_factories(
      {cyclic_connection, CyclicConnection, AWS::BedrockAgent::CyclicConnectionFlowValidationDetails},
      {duplicate_connections, DuplicateConnections, AWS::BedrockAgent::DuplicateConnectionsFlowValidationDetails},
      {duplicate_condition_expression, DuplicateConditionExpression, AWS::BedrockAgent::DuplicateConditionExpressionFlowValidationDetails},
      {unreachable_node, UnreachableNode, AWS::BedrockAgent::UnreachableNodeFlowValidationDetails},
      {unknown_connection_source, UnknownConnectionSource, AWS::BedrockAgent::UnknownConnectionSourceFlowValidationDetails},
      {unknown_connection_source_output, UnknownConnectionSourceOutput, AWS::BedrockAgent::UnknownConnectionSourceOutputFlowValidationDetails},
      {unknown_connection_target, UnknownConnectionTarget, AWS::BedrockAgent::UnknownConnectionTargetFlowValidationDetails},
      {unknown_connection_target_input, UnknownConnectionTargetInput, AWS::BedrockAgent::UnknownConnectionTargetInputFlowValidationDetails},
      {unknown_connection_condition, UnknownConnectionCondition, AWS::BedrockAgent::UnknownConnectionConditionFlowValidationDetails},
      {malformed_condition_expression, MalformedConditionExpression, AWS::BedrockAgent::MalformedConditionExpressionFlowValidationDetails},
      {malformed_node_input_expression, MalformedNodeInputExpression, AWS::BedrockAgent::MalformedNodeInputExpressionFlowValidationDetails},
      {mismatched_node_input_type, MismatchedNodeInputType, AWS::BedrockAgent::MismatchedNodeInputTypeFlowValidationDetails},
      {mismatched_node_output_type, MismatchedNodeOutputType, AWS::BedrockAgent::MismatchedNodeOutputTypeFlowValidationDetails},
      {incompatible_connection_data_type, IncompatibleConnectionDataType, AWS::BedrockAgent::IncompatibleConnectionDataTypeFlowValidationDetails},
      {missing_connection_configuration, MissingConnectionConfiguration, AWS::BedrockAgent::MissingConnectionConfigurationFlowValidationDetails},
      {missing_default_condition, MissingDefaultCondition, AWS::BedrockAgent::MissingDefaultConditionFlowValidationDetails},
      {missing_ending_nodes, MissingEndingNodes, AWS::BedrockAgent::MissingEndingNodesFlowValidationDetails},
      {missing_node_configuration, MissingNodeConfiguration, AWS::BedrockAgent::MissingNodeConfigurationFlowValidationDetails},
      {missing_node_input, MissingNodeInput, AWS::BedrockAgent::MissingNodeInputFlowValidationDetails},
      {missing_node_output, MissingNodeOutput, AWS::BedrockAgent::MissingNodeOutputFlowValidationDetails},
      {missing_starting_nodes, MissingStartingNodes, AWS::BedrockAgent::MissingStartingNodesFlowValidationDetails},
      {multiple_node_input_connections, MultipleNodeInputConnections, AWS::BedrockAgent::MultipleNodeInputConnectionsFlowValidationDetails},
      {unfulfilled_node_input, UnfulfilledNodeInput, AWS::BedrockAgent::UnfulfilledNodeInputFlowValidationDetails},
      {unsatisfied_connection_conditions, UnsatisfiedConnectionConditions, AWS::BedrockAgent::UnsatisfiedConnectionConditionsFlowValidationDetails},
      {unspecified, Unspecified, AWS::BedrockAgent::UnspecifiedFlowValidationDetails},
      {unknown_node_input, UnknownNodeInput, AWS::BedrockAgent::UnknownNodeInputFlowValidationDetails},
      {unknown_node_output, UnknownNodeOutput, AWS::BedrockAgent::UnknownNodeOutputFlowValidationDetails},
      {missing_loop_input_node, MissingLoopInputNode, AWS::BedrockAgent::MissingLoopInputNodeFlowValidationDetails},
      {missing_loop_controller_node, MissingLoopControllerNode, AWS::BedrockAgent::MissingLoopControllerNodeFlowValidationDetails},
      {multiple_loop_input_nodes, MultipleLoopInputNodes, AWS::BedrockAgent::MultipleLoopInputNodesFlowValidationDetails},
      {multiple_loop_controller_nodes, MultipleLoopControllerNodes, AWS::BedrockAgent::MultipleLoopControllerNodesFlowValidationDetails},
      {loop_incompatible_node_type, LoopIncompatibleNodeType, AWS::BedrockAgent::LoopIncompatibleNodeTypeFlowValidationDetails},
      {invalid_loop_boundary, InvalidLoopBoundary, AWS::BedrockAgent::InvalidLoopBoundaryFlowValidationDetails},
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
                 when "cyclicConnection"                then Variants::CyclicConnection.new(pull)
                 when "duplicateConnections"            then Variants::DuplicateConnections.new(pull)
                 when "duplicateConditionExpression"    then Variants::DuplicateConditionExpression.new(pull)
                 when "unreachableNode"                 then Variants::UnreachableNode.new(pull)
                 when "unknownConnectionSource"         then Variants::UnknownConnectionSource.new(pull)
                 when "unknownConnectionSourceOutput"   then Variants::UnknownConnectionSourceOutput.new(pull)
                 when "unknownConnectionTarget"         then Variants::UnknownConnectionTarget.new(pull)
                 when "unknownConnectionTargetInput"    then Variants::UnknownConnectionTargetInput.new(pull)
                 when "unknownConnectionCondition"      then Variants::UnknownConnectionCondition.new(pull)
                 when "malformedConditionExpression"    then Variants::MalformedConditionExpression.new(pull)
                 when "malformedNodeInputExpression"    then Variants::MalformedNodeInputExpression.new(pull)
                 when "mismatchedNodeInputType"         then Variants::MismatchedNodeInputType.new(pull)
                 when "mismatchedNodeOutputType"        then Variants::MismatchedNodeOutputType.new(pull)
                 when "incompatibleConnectionDataType"  then Variants::IncompatibleConnectionDataType.new(pull)
                 when "missingConnectionConfiguration"  then Variants::MissingConnectionConfiguration.new(pull)
                 when "missingDefaultCondition"         then Variants::MissingDefaultCondition.new(pull)
                 when "missingEndingNodes"              then Variants::MissingEndingNodes.new(pull)
                 when "missingNodeConfiguration"        then Variants::MissingNodeConfiguration.new(pull)
                 when "missingNodeInput"                then Variants::MissingNodeInput.new(pull)
                 when "missingNodeOutput"               then Variants::MissingNodeOutput.new(pull)
                 when "missingStartingNodes"            then Variants::MissingStartingNodes.new(pull)
                 when "multipleNodeInputConnections"    then Variants::MultipleNodeInputConnections.new(pull)
                 when "unfulfilledNodeInput"            then Variants::UnfulfilledNodeInput.new(pull)
                 when "unsatisfiedConnectionConditions" then Variants::UnsatisfiedConnectionConditions.new(pull)
                 when "unspecified"                     then Variants::Unspecified.new(pull)
                 when "unknownNodeInput"                then Variants::UnknownNodeInput.new(pull)
                 when "unknownNodeOutput"               then Variants::UnknownNodeOutput.new(pull)
                 when "missingLoopInputNode"            then Variants::MissingLoopInputNode.new(pull)
                 when "missingLoopControllerNode"       then Variants::MissingLoopControllerNode.new(pull)
                 when "multipleLoopInputNodes"          then Variants::MultipleLoopInputNodes.new(pull)
                 when "multipleLoopControllerNodes"     then Variants::MultipleLoopControllerNodes.new(pull)
                 when "loopIncompatibleNodeType"        then Variants::LoopIncompatibleNodeType.new(pull)
                 when "invalidLoopBoundary"             then Variants::InvalidLoopBoundary.new(pull)
                 else                                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowValidationDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowValidationDetails",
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
              in Variants::CyclicConnection                then "cyclicConnection"
              in Variants::DuplicateConnections            then "duplicateConnections"
              in Variants::DuplicateConditionExpression    then "duplicateConditionExpression"
              in Variants::UnreachableNode                 then "unreachableNode"
              in Variants::UnknownConnectionSource         then "unknownConnectionSource"
              in Variants::UnknownConnectionSourceOutput   then "unknownConnectionSourceOutput"
              in Variants::UnknownConnectionTarget         then "unknownConnectionTarget"
              in Variants::UnknownConnectionTargetInput    then "unknownConnectionTargetInput"
              in Variants::UnknownConnectionCondition      then "unknownConnectionCondition"
              in Variants::MalformedConditionExpression    then "malformedConditionExpression"
              in Variants::MalformedNodeInputExpression    then "malformedNodeInputExpression"
              in Variants::MismatchedNodeInputType         then "mismatchedNodeInputType"
              in Variants::MismatchedNodeOutputType        then "mismatchedNodeOutputType"
              in Variants::IncompatibleConnectionDataType  then "incompatibleConnectionDataType"
              in Variants::MissingConnectionConfiguration  then "missingConnectionConfiguration"
              in Variants::MissingDefaultCondition         then "missingDefaultCondition"
              in Variants::MissingEndingNodes              then "missingEndingNodes"
              in Variants::MissingNodeConfiguration        then "missingNodeConfiguration"
              in Variants::MissingNodeInput                then "missingNodeInput"
              in Variants::MissingNodeOutput               then "missingNodeOutput"
              in Variants::MissingStartingNodes            then "missingStartingNodes"
              in Variants::MultipleNodeInputConnections    then "multipleNodeInputConnections"
              in Variants::UnfulfilledNodeInput            then "unfulfilledNodeInput"
              in Variants::UnsatisfiedConnectionConditions then "unsatisfiedConnectionConditions"
              in Variants::Unspecified                     then "unspecified"
              in Variants::UnknownNodeInput                then "unknownNodeInput"
              in Variants::UnknownNodeOutput               then "unknownNodeOutput"
              in Variants::MissingLoopInputNode            then "missingLoopInputNode"
              in Variants::MissingLoopControllerNode       then "missingLoopControllerNode"
              in Variants::MultipleLoopInputNodes          then "multipleLoopInputNodes"
              in Variants::MultipleLoopControllerNodes     then "multipleLoopControllerNodes"
              in Variants::LoopIncompatibleNodeType        then "loopIncompatibleNodeType"
              in Variants::InvalidLoopBoundary             then "invalidLoopBoundary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::FlowValidationDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::FlowValidationDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::FlowValidationDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::FlowValidationDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::FlowValidationDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FlowValidationSeverity, FlowValidationSeverity,
    {Warning, "Warning", ""},
    {Error, "Error", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::FlowValidationType, FlowValidationType,
    {CyclicConnection, "CyclicConnection", ""},
    {DuplicateConnections, "DuplicateConnections", ""},
    {DuplicateConditionExpression, "DuplicateConditionExpression", ""},
    {UnreachableNode, "UnreachableNode", ""},
    {UnknownConnectionSource, "UnknownConnectionSource", ""},
    {UnknownConnectionSourceOutput, "UnknownConnectionSourceOutput", ""},
    {UnknownConnectionTarget, "UnknownConnectionTarget", ""},
    {UnknownConnectionTargetInput, "UnknownConnectionTargetInput", ""},
    {UnknownConnectionCondition, "UnknownConnectionCondition", ""},
    {MalformedConditionExpression, "MalformedConditionExpression", ""},
    {MalformedNodeInputExpression, "MalformedNodeInputExpression", ""},
    {MismatchedNodeInputType, "MismatchedNodeInputType", ""},
    {MismatchedNodeOutputType, "MismatchedNodeOutputType", ""},
    {IncompatibleConnectionDataType, "IncompatibleConnectionDataType", ""},
    {MissingConnectionConfiguration, "MissingConnectionConfiguration", ""},
    {MissingDefaultCondition, "MissingDefaultCondition", ""},
    {MissingEndingNodes, "MissingEndingNodes", ""},
    {MissingNodeConfiguration, "MissingNodeConfiguration", ""},
    {MissingNodeInput, "MissingNodeInput", ""},
    {MissingNodeOutput, "MissingNodeOutput", ""},
    {MissingStartingNodes, "MissingStartingNodes", ""},
    {MultipleNodeInputConnections, "MultipleNodeInputConnections", ""},
    {UnfulfilledNodeInput, "UnfulfilledNodeInput", ""},
    {UnsatisfiedConnectionConditions, "UnsatisfiedConnectionConditions", ""},
    {Unspecified, "Unspecified", ""},
    {UnknownNodeInput, "UnknownNodeInput", ""},
    {UnknownNodeOutput, "UnknownNodeOutput", ""},
    {MissingLoopInputNode, "MissingLoopInputNode", ""},
    {MissingLoopControllerNode, "MissingLoopControllerNode", ""},
    {MultipleLoopInputNodes, "MultipleLoopInputNodes", ""},
    {MultipleLoopControllerNodes, "MultipleLoopControllerNodes", ""},
    {LoopIncompatibleNodeType, "LoopIncompatibleNodeType", ""},
    {InvalidLoopBoundary, "InvalidLoopBoundary", ""},
  )

  # Contains information about a version of a flow.
  #
  # This data type is used in the following API operations:
  #
  # - [ListFlowVersions
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ListFlowVersions.html#API_agent_ListFlowVersions_ResponseSyntax)
  class FlowVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that the version belongs
    # to.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the flow.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    # **Required.**
    # The time at the version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The version of the flow.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # Defines parameters that the agent needs to invoke from the user to
  # complete the function. Corresponds to an action in an action group.
  #
  # This data type is used in the following API operations:
  #
  # - [CreateAgentActionGroup
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateAgentActionGroup.html#API_agent_CreateAgentActionGroup_RequestSyntax)
  # - [CreateAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateAgentActionGroup.html#API_agent_CreateAgentActionGroup_ResponseSyntax)
  # - [UpdateAgentActionGroup
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_UpdateAgentActionGroup.html#API_agent_UpdateAgentActionGroup_RequestSyntax)
  # - [UpdateAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_UpdateAgentActionGroup.html#API_agent_UpdateAgentActionGroup_ResponseSyntax)
  # - [GetAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetAgentActionGroup.html#API_agent_GetAgentActionGroup_ResponseSyntax)
  class Function
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the function.
    member name : ::String, "name", required: true

    # A description of the function and its purpose.
    member description : ::String, "description"

    # The parameters that the agent elicits from the user to fulfill the
    # function.
    member parameters : ::Hash(::String, AWS::BedrockAgent::ParameterDetail), "parameters"

    # Contains information if user confirmation is required to invoke the
    # function.
    member require_confirmation : (AWS::BedrockAgent::RequireConfirmation | ::String), "requireConfirmation", converter: AWS::BedrockAgent::Converters::RequireConfirmation

    define_shape_methods
  end

  # Defines functions that each define parameters that the agent needs to
  # invoke from the user. Each function represents an action in an action
  # group.
  #
  # This data type is used in the following API operations:
  #
  # - [CreateAgentActionGroup
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateAgentActionGroup.html#API_agent_CreateAgentActionGroup_RequestSyntax)
  # - [CreateAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateAgentActionGroup.html#API_agent_CreateAgentActionGroup_ResponseSyntax)
  # - [UpdateAgentActionGroup
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_UpdateAgentActionGroup.html#API_agent_UpdateAgentActionGroup_RequestSyntax)
  # - [UpdateAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_UpdateAgentActionGroup.html#API_agent_UpdateAgentActionGroup_ResponseSyntax)
  # - [GetAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetAgentActionGroup.html#API_agent_GetAgentActionGroup_ResponseSyntax)
  module FunctionSchema
    module Readers
      define_variant_readers(
        {as_functions, Variants::Functions, ::Array(AWS::BedrockAgent::Function)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of functions that each define an action in the action group.
      class Functions
        getter value : ::Array(AWS::BedrockAgent::Function)

        def initialize(@value : ::Array(AWS::BedrockAgent::Function))
        end

        include Readers
        override_variant_reader(as_functions, ::Array(AWS::BedrockAgent::Function))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgent::Function
          pull.read_array { arr << AWS::BedrockAgent::Function.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Functions | Unknown

    define_variant_factories(
      {functions, Functions, ::Array(AWS::BedrockAgent::Function)},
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
                 when "functions" then Variants::Functions.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FunctionSchema",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FunctionSchema",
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
              in Variants::Functions then "functions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::FunctionSchema::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::FunctionSchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::FunctionSchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::FunctionSchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::FunctionSchema.to_json(__v, json) } }
        end
      end
    end
  end

  class GetAgentActionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent that the action group belongs to.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent that the action group belongs to.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The unique identifier of the action group for which to get
    # information.
    member action_group_id : ::String, "actionGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "actionGroupId"}

    define_shape_methods
  end

  class GetAgentActionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the action group.
    member agent_action_group : AWS::BedrockAgent::AgentActionGroup, "agentActionGroup", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_action_group="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgentAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent to which the alias to get
    # information belongs.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The unique identifier of the alias for which to get information.
    member agent_alias_id : ::String, "agentAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentAliasId"}

    define_shape_methods
  end

  class GetAgentAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the alias.
    member agent_alias : AWS::BedrockAgent::AgentAlias, "agentAlias", required: true

    define_shape_methods
  end

  class GetAgentCollaboratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The agent's ID.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The agent's version.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The collaborator's ID.
    member collaborator_id : ::String, "collaboratorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collaboratorId"}

    define_shape_methods
  end

  class GetAgentCollaboratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the collaborator.
    member agent_collaborator : AWS::BedrockAgent::AgentCollaborator, "agentCollaborator", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_collaborator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgentKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent with which the knowledge base is
    # associated.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent with which the knowledge base is associated.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The unique identifier of the knowledge base associated with the agent.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetAgentKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about a knowledge base attached to an agent.
    member agent_knowledge_base : AWS::BedrockAgent::AgentKnowledgeBase, "agentKnowledgeBase", required: true

    define_shape_methods
  end

  class GetAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    define_shape_methods
  end

  class GetAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the agent.
    member agent : AWS::BedrockAgent::Agent, "agent", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    define_shape_methods
  end

  class GetAgentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the version of the agent.
    member agent_version : AWS::BedrockAgent::AgentVersion, "agentVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base for the data source.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    define_shape_methods
  end

  class GetDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the data source.
    member data_source : AWS::BedrockAgent::DataSource, "dataSource", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetFlowAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow that the alias belongs to.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the alias for which to retrieve information.
    member alias_identifier : ::String, "aliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "aliasIdentifier"}

    define_shape_methods
  end

  class GetFlowAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alias.
    member name : ::String, "name", required: true

    # **Required.**
    # Contains information about the version that the alias is mapped to.
    member routing_configuration : ::Array(AWS::BedrockAgent::FlowAliasRoutingConfigurationListItem), "routingConfiguration", required: true

    # **Required.**
    # The unique identifier of the flow that the alias belongs to.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The unique identifier of the alias of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the alias was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the flow.
    member description : ::String, "description"

    # The configuration that specifies how nodes in the flow are executed in
    # parallel.
    member concurrency_configuration : AWS::BedrockAgent::FlowAliasConcurrencyConfiguration, "concurrencyConfiguration"

    define_shape_methods
  end

  class GetFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # Controls the scope of data returned. Set to `METADATA_ONLY` to return
    # only resource metadata. Set to `ALL_DATA` or omit this field to return
    # the full response.
    member included_data : (AWS::BedrockAgent::IncludedData | ::String), "includedData", converter: AWS::BedrockAgent::Converters::IncludedData, ignore_serialize: true, http: {location: :query, wire: "includedData"}

    define_shape_methods
  end

  class GetFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # create a flow. For more information, see [Create a service row for
    # flows](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html)
    # in the Amazon Bedrock User Guide.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the flow. The following statuses are possible:
    #
    # - NotPrepared – The flow has been created or updated, but hasn't
    #   been prepared. If you just created the flow, you can't test it. If
    #   you updated the flow, the `DRAFT` version won't contain the latest
    #   changes for testing. Send a
    #   [PrepareFlow](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PrepareFlow.html)
    #   request to package the latest changes into the `DRAFT` version.
    # - Preparing – The flow is being prepared so that the `DRAFT` version
    #   contains the latest changes for testing.
    # - Prepared – The flow is prepared and the `DRAFT` version contains
    #   the latest changes for testing.
    # - Failed – The last API operation that you invoked on the flow
    #   failed. Send a
    #   [GetFlow](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetFlow.html)
    #   request and check the error message in the `validations` field.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the flow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The version of the flow for which information was retrieved.
    member version : ::String, "version", required: true

    # The description of the flow.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that the flow is
    # encrypted with.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The definition of the nodes and connections between the nodes in the
    # flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition"

    # A list of validation error messages related to the last failed
    # operation on the flow.
    member validations : ::Array(AWS::BedrockAgent::FlowValidation), "validations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", validations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetFlowVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow for which to get information.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The version of the flow for which to get information.
    member flow_version : ::String, "flowVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "flowVersion"}

    # Controls the scope of data returned. Set to `METADATA_ONLY` to return
    # only resource metadata. Set to `ALL_DATA` or omit this field to return
    # the full response.
    member included_data : (AWS::BedrockAgent::IncludedData | ::String), "includedData", converter: AWS::BedrockAgent::Converters::IncludedData, ignore_serialize: true, http: {location: :query, wire: "includedData"}

    define_shape_methods
  end

  class GetFlowVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the version.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # create a flow. For more information, see [Create a service role for
    # flows in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html)
    # in the Amazon Bedrock User Guide.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the flow.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The version of the flow for which information was retrieved.
    member version : ::String, "version", required: true

    # The description of the flow.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that the version of the
    # flow is encrypted with.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The definition of the nodes and connections between nodes in the flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base for the data ingestion job
    # you want to get information on.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source for the data ingestion job
    # you want to get information on.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The unique identifier of the data ingestion job you want to get
    # information on.
    member ingestion_job_id : ::String, "ingestionJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionJobId"}

    define_shape_methods
  end

  class GetIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the data ingestion job.
    member ingestion_job : AWS::BedrockAgent::IngestionJob, "ingestionJob", required: true

    define_shape_methods
  end

  class GetKnowledgeBaseDocumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that is connected to the
    # data source.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source that contains the documents.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # A list of objects, each of which contains information to identify a
    # document for which to retrieve information.
    member document_identifiers : ::Array(AWS::BedrockAgent::DocumentIdentifier), "documentIdentifiers", required: true

    define_shape_methods
  end

  class GetKnowledgeBaseDocumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects, each of which contains information about the
    # documents that were retrieved.
    member document_details : ::Array(AWS::BedrockAgent::KnowledgeBaseDocumentDetail), "documentDetails"

    define_shape_methods
  end

  class GetKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base you want to get
    # information on.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    define_shape_methods
  end

  class GetKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the knowledge base.
    member knowledge_base : AWS::BedrockAgent::KnowledgeBase, "knowledgeBase", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the prompt.
    member prompt_identifier : ::String, "promptIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "promptIdentifier"}

    # The version of the prompt about which you want to retrieve
    # information. Omit this field to return information about the working
    # draft of the prompt.
    member prompt_version : ::String, "promptVersion", ignore_serialize: true, http: {location: :query, wire: "promptVersion"}

    # Controls the scope of data returned. Set to `METADATA_ONLY` to return
    # only resource metadata. Set to `ALL_DATA` or omit this field to return
    # the full response.
    member included_data : (AWS::BedrockAgent::IncludedData | ::String), "includedData", converter: AWS::BedrockAgent::Converters::IncludedData, ignore_serialize: true, http: {location: :query, wire: "includedData"}

    define_shape_methods
  end

  class GetPromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the prompt.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the prompt.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the prompt or the prompt version (if
    # you specified a version in the request).
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the prompt.
    member version : ::String, "version", required: true

    # **Required.**
    # The time at which the prompt was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the prompt was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The descriptino of the prompt.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that the prompt is
    # encrypted with.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The name of the default variant for the prompt. This value must match
    # the `name` field in the relevant
    # [PromptVariant](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptVariant.html)
    # object.
    member default_variant : ::String, "defaultVariant"

    # A list of objects, each containing details about a variant of the
    # prompt.
    member variants : ::Array(AWS::BedrockAgent::PromptVariant), "variants"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", default_variant="
      @default_variant.inspect(io)
      io << ", variants="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base to retrieve the
    # resource policy for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the knowledge base that the resource policy is associated
    # with.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The JSON-formatted resource policy associated with the knowledge base.
    member policy : ::String, "policy", required: true

    # **Required.**
    # The revision identifier of the resource policy.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  class GetRetrievalInstructionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the retrieval instruction to get.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrievalInstructionId"}

    # The version to return: a version number, or DRAFT for the retrieval
    # instruction's current reviewed content. When omitted, DRAFT is used.
    # This default is permanent: omitting retrievalInstructionVersion will
    # never resolve to a numbered version.
    member retrieval_instruction_version : ::String, "retrievalInstructionVersion", ignore_serialize: true, http: {location: :query, wire: "retrievalInstructionVersion"}

    define_shape_methods
  end

  class GetRetrievalInstructionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the retrieval instruction.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", required: true

    # **Required.**
    # The ARN of the retrieval instruction.
    member retrieval_instruction_arn : ::String, "retrievalInstructionArn", required: true

    # **Required.**
    # The name of the retrieval instruction.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies whether you can use the instruction. You can resolve only an
    # ACTIVE instruction at retrieval time. Monotone: INACTIVE to ACTIVE
    # once, never back. Numbered versions are always ACTIVE.
    member status : (AWS::BedrockAgent::RetrievalInstructionStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::RetrievalInstructionStatus, required: true

    # **Required.**
    # The outcome or in-progress state of the most recent create or update.
    # CREATING or UPDATING means the operation is still running. Independent
    # of status. Always has a value from the create 202 onward. On a
    # numbered version this is always CREATE_SUCCESSFUL: a version is
    # created once, from reviewed content, and is immutable.
    member last_transition_status : (AWS::BedrockAgent::RetrievalInstructionLastTransitionStatus | ::String), "lastTransitionStatus", converter: AWS::BedrockAgent::Converters::RetrievalInstructionLastTransitionStatus, required: true

    # **Required.**
    # When the retrieval instruction was created. On a numbered version,
    # when that version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the retrieval instruction was last updated. Equal to createdAt on
    # a numbered version, which is immutable.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The reviewed content this instruction serves — what
    # AgenticRetrieveStream resolves while status is ACTIVE. Absent until
    # the first create review passes. Always present on a numbered version.
    member instruction : AWS::BedrockAgent::RetrievalInstructionContent, "instruction"

    # A description of the retrieval instruction. On a numbered version, the
    # description of that version.
    member description : ::String, "description"

    # The ARN of the customer managed KMS key protecting this content, when
    # one was supplied at create.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # Why the most recent create or update was rejected. One entry for each
    # rejected field, or a single entry when the review itself failed. Each
    # entry has a machine-readable code and a message, and names the field
    # when it applies to one. The service includes this field only when
    # lastTransitionStatus is CREATE_FAILED or UPDATE_FAILED. Never present
    # on a numbered version.
    member last_transition_status_reasons : ::Array(AWS::BedrockAgent::RetrievalInstructionFailureReason), "lastTransitionStatusReasons"

    # The version this response describes: a version number, or DRAFT.
    member version : ::String, "version"

    # The largest version number that currently exists for this retrieval
    # instruction, that is, the newest version you can retrieve. Present
    # only on a DRAFT read, and only when at least one version exists.
    # Because version numbers are never reused, deleting versions can leave
    # gaps: this is the newest existing version, not a count and not the
    # highest number ever created.
    member latest_version : ::String, "latestVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_id="
      @retrieval_instruction_id.inspect(io)
      io << ", retrieval_instruction_arn="
      @retrieval_instruction_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", last_transition_status="
      @last_transition_status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", last_transition_status_reasons="
      @last_transition_status_reasons.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", latest_version="
      @latest_version.inspect(io)
      io << ">"
    end
  end

  class GetVpcConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that owns the VPC
    # configuration.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the VPC configuration to retrieve.
    member vpc_configuration_id : ::String, "vpcConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "vpcConfigurationId"}

    define_shape_methods
  end

  class GetVpcConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VPC configuration, including its connection settings, resolution
    # mode, and current lifecycle status.
    member vpc_configuration : AWS::BedrockAgent::VpcConfiguration, "vpcConfiguration", required: true

    define_shape_methods
  end

  # Details about a guardrail associated with a resource.
  class GuardrailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the guardrail.
    member guardrail_identifier : ::String, "guardrailIdentifier"

    # The version of the guardrail.
    member guardrail_version : ::String, "guardrailVersion"

    define_shape_methods
  end

  # Settings for hierarchical document chunking for a data source.
  # Hierarchical chunking splits documents into layers of chunks where the
  # first layer contains large chunks, and the second layer contains smaller
  # chunks derived from the first layer.
  #
  # You configure the number of tokens to overlap, or repeat across adjacent
  # chunks. For example, if you set overlap tokens to 60, the last 60 tokens
  # in the first chunk are also included at the beginning of the second
  # chunk. For each layer, you must also configure the maximum number of
  # tokens in a chunk.
  class HierarchicalChunkingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Token settings for each layer.
    member level_configurations : ::Array(AWS::BedrockAgent::HierarchicalChunkingLevelConfiguration), "levelConfigurations", required: true

    # **Required.**
    # The number of tokens to repeat across chunks in the same layer.
    member overlap_tokens : ::Int32, "overlapTokens", required: true

    define_shape_methods
  end

  # Token settings for a layer in a hierarchical chunking configuration.
  class HierarchicalChunkingLevelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of tokens that a chunk can contain in this layer.
    member max_tokens : ::Int32, "maxTokens", required: true

    define_shape_methods
  end

  # Configuration for image extraction.
  class ImageExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether image extraction is enabled or disabled.
    member image_extraction_status : (AWS::BedrockAgent::EnabledOrDisabledState | ::String), "imageExtractionStatus", converter: AWS::BedrockAgent::Converters::EnabledOrDisabledState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::IncludeExclude, IncludeExclude,
    {Include, "INCLUDE", ""},
    {Exclude, "EXCLUDE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::IncludedData, IncludedData,
    {AllData, "ALL_DATA", ""},
    {MetadataOnly, "METADATA_ONLY", ""},
  )

  # Details about incompatible data types in a connection between nodes.
  class IncompatibleConnectionDataTypeFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection with incompatible data types.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::IncompatibleLoopNodeType, IncompatibleLoopNodeType,
    {Input, "Input", ""},
    {Condition, "Condition", ""},
    {Iterator, "Iterator", ""},
    {Collector, "Collector", ""},
  )

  # Contains inference parameters to use when the agent invokes a foundation
  # model in the part of the agent sequence defined by the `promptType`. For
  # more information, see [Inference parameters for foundation
  # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
  class InferenceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The likelihood of the model selecting higher-probability options while
    # generating a response. A lower value makes the model more likely to
    # choose higher-probability options, while a higher value makes the
    # model more likely to choose lower-probability options.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # While generating a response, the model determines the probability of
    # the following token at each point of generation. The value that you
    # set for `Top P` determines the number of most-likely candidates from
    # which the model chooses the next token in the sequence. For example,
    # if you set `topP` to 0.8, the model only selects the next token from
    # the top 80% of the probability distribution of next tokens.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # While generating a response, the model determines the probability of
    # the following token at each point of generation. The value that you
    # set for `topK` is the number of most-likely candidates from which the
    # model chooses the next token in the sequence. For example, if you set
    # `topK` to 50, the model selects the next token from among the top 50
    # most likely choices.
    member top_k : ::Int32, "topK"

    # The maximum number of tokens to allow in the generated response.
    member maximum_length : ::Int32, "maximumLength"

    # A list of stop sequences. A stop sequence is a sequence of characters
    # that causes the model to stop generating the response.
    member stop_sequences : ::Array(::String), "stopSequences"

    define_shape_methods
  end

  class IngestKnowledgeBaseDocumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base to ingest the documents
    # into.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source connected to the knowledge
    # base that you're adding documents to.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # **Required.**
    # A list of objects, each of which contains information about the
    # documents to add.
    member documents : ::Array(AWS::BedrockAgent::KnowledgeBaseDocument), "documents", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", data_source_id="
      @data_source_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", documents="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class IngestKnowledgeBaseDocumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects, each of which contains information about the
    # documents that were ingested.
    member document_details : ::Array(AWS::BedrockAgent::KnowledgeBaseDocumentDetail), "documentDetails"

    define_shape_methods
  end

  # Contains details about a data ingestion job. Data sources are ingested
  # into a knowledge base so that Large Language Models (LLMs) can use your
  # data.
  #
  # This data type is used in the following API operations:
  #
  # - [StartIngestionJob
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_StartIngestionJob.html#API_agent_StartIngestionJob_ResponseSyntax)
  # - [GetIngestionJob
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetIngestionJob.html#API_agent_GetIngestionJob_ResponseSyntax)
  # - [ListIngestionJob
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ListIngestionJobs.html#API_agent_ListIngestionJobs_ResponseSyntax)
  class IngestionJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge for the data ingestion job.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The unique identifier of the data source for the data ingestion job.
    member data_source_id : ::String, "dataSourceId", required: true

    # **Required.**
    # The unique identifier of the data ingestion job.
    member ingestion_job_id : ::String, "ingestionJobId", required: true

    # **Required.**
    # The status of the data ingestion job.
    member status : (AWS::BedrockAgent::IngestionJobStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::IngestionJobStatus, required: true

    # **Required.**
    # The time the data ingestion job started.
    #
    # If you stop a data ingestion job, the `startedAt` time is the time the
    # job was started before the job was stopped.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the data ingestion job was last updated.
    #
    # If you stop a data ingestion job, the `updatedAt` time is the time the
    # job was stopped.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the data ingestion job.
    member description : ::String, "description"

    # Contains statistics about the data ingestion job.
    member statistics : AWS::BedrockAgent::IngestionJobStatistics, "statistics"

    # A list of reasons that the data ingestion job failed.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The time at which all text content in the data ingestion job finished
    # extraction and became available to query.
    #
    # This time isn't returned until text extraction is complete for all the
    # documents in the job.
    member text_ready_at : ::Time, "textReadyAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The definition of a filter to filter the data.
  class IngestionJobFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of field or attribute to apply the filter.
    member attribute : (AWS::BedrockAgent::IngestionJobFilterAttribute | ::String), "attribute", converter: AWS::BedrockAgent::Converters::IngestionJobFilterAttribute, required: true

    # **Required.**
    # The operation to apply to the field or attribute.
    member operator : (AWS::BedrockAgent::IngestionJobFilterOperator | ::String), "operator", converter: AWS::BedrockAgent::Converters::IngestionJobFilterOperator, required: true

    # **Required.**
    # A list of values that belong to the field or attribute.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::IngestionJobFilterAttribute, IngestionJobFilterAttribute,
    {Status, "STATUS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::IngestionJobFilterOperator, IngestionJobFilterOperator,
    {Eq, "EQ", ""},
  )

  # The parameters of sorting the data.
  class IngestionJobSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of field or attribute to apply sorting of data.
    member attribute : (AWS::BedrockAgent::IngestionJobSortByAttribute | ::String), "attribute", converter: AWS::BedrockAgent::Converters::IngestionJobSortByAttribute, required: true

    # **Required.**
    # The order for sorting the data.
    member order : (AWS::BedrockAgent::SortOrder | ::String), "order", converter: AWS::BedrockAgent::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::IngestionJobSortByAttribute, IngestionJobSortByAttribute,
    {Status, "STATUS", ""},
    {StartedAt, "STARTED_AT", ""},
  )

  # Contains the statistics for the data ingestion job.
  class IngestionJobStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of source documents that were scanned. Includes new,
    # updated, and unchanged documents.
    member number_of_documents_scanned : ::Int64, "numberOfDocumentsScanned", default: 0_i64

    # The total number of metadata files that were scanned. Includes new,
    # updated, and unchanged files.
    member number_of_metadata_documents_scanned : ::Int64, "numberOfMetadataDocumentsScanned", default: 0_i64

    # The number of new source documents in the data source that were
    # successfully indexed.
    member number_of_new_documents_indexed : ::Int64, "numberOfNewDocumentsIndexed", default: 0_i64

    # The number of modified source documents in the data source that were
    # successfully indexed.
    member number_of_modified_documents_indexed : ::Int64, "numberOfModifiedDocumentsIndexed", default: 0_i64

    # The number of metadata files that were updated or deleted.
    member number_of_metadata_documents_modified : ::Int64, "numberOfMetadataDocumentsModified", default: 0_i64

    # The number of source documents that were deleted.
    member number_of_documents_deleted : ::Int64, "numberOfDocumentsDeleted", default: 0_i64

    # The number of source documents that failed to be ingested.
    member number_of_documents_failed : ::Int64, "numberOfDocumentsFailed", default: 0_i64

    # The number of source documents that were skipped during ingestion.
    member number_of_documents_skipped : ::Int64, "numberOfDocumentsSkipped", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::IngestionJobStatus, IngestionJobStatus,
    {Starting, "STARTING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
  )

  # Contains details about a data ingestion job.
  class IngestionJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base for the data ingestion
    # job.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The unique identifier of the data source for the data ingestion job.
    member data_source_id : ::String, "dataSourceId", required: true

    # **Required.**
    # The unique identifier of the data ingestion job.
    member ingestion_job_id : ::String, "ingestionJobId", required: true

    # **Required.**
    # The status of the data ingestion job.
    member status : (AWS::BedrockAgent::IngestionJobStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::IngestionJobStatus, required: true

    # **Required.**
    # The time the data ingestion job started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the data ingestion job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the data ingestion job.
    member description : ::String, "description"

    # The time at which all text content in the data ingestion job finished
    # extraction and became available to query.
    #
    # This time isn't returned until text extraction is complete for all the
    # documents in the job.
    member text_ready_at : ::Time, "textReadyAt", converter: AWS::JSON::DateTimeStringConverter

    # Contains statistics for the data ingestion job.
    member statistics : AWS::BedrockAgent::IngestionJobStatistics, "statistics"

    define_shape_methods
  end

  # Contains configurations for an inline code node in your flow. Inline
  # code nodes let you write and execute code directly within your flow,
  # enabling data transformations, custom logic, and integrations without
  # needing an external Lambda function.
  class InlineCodeFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The code that's executed in your inline code node. The code can access
    # input data from previous nodes in the flow, perform operations on that
    # data, and produce output that can be used by other nodes in your flow.
    #
    # The code must be valid in the programming `language` that you specify.
    member code : ::String, "code", default: "", required: true

    # **Required.**
    # The programming language used by your inline code node.
    #
    # The code must be valid in the programming `language` that you specify.
    # Currently, only Python 3 (`Python_3`) is supported.
    member language : (AWS::BedrockAgent::SupportedLanguages | ::String), "language", default: AWS::BedrockAgent::SupportedLanguages::Python3, converter: AWS::BedrockAgent::Converters::SupportedLanguages, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", language="
      @language.inspect(io)
      io << ">"
    end
  end

  # Contains information about content defined inline to ingest into a data
  # source. Choose a `type` and include the field that corresponds to it.
  class InlineContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of inline content to define.
    member type_ : (AWS::BedrockAgent::InlineContentType | ::String), "type", converter: AWS::BedrockAgent::Converters::InlineContentType, required: true

    # Contains information about content defined inline in bytes.
    member byte_content : AWS::BedrockAgent::ByteContentDoc, "byteContent"

    # Contains information about content defined inline in text.
    member text_content : AWS::BedrockAgent::TextContentDoc, "textContent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", byte_content="
      io << "[REDACTED]"
      io << ", text_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::InlineContentType, InlineContentType,
    {Byte, "BYTE", ""},
    {Text, "TEXT", ""},
  )

  # Contains configurations for the input flow node for a flow. This node
  # takes the input from flow invocation and passes it to the next node in
  # the data type that you specify.
  class InputFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A location for storing content from data sources temporarily as it is
  # processed by custom components in the ingestion pipeline.
  class IntermediateStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An S3 bucket path.
    member s3_location : AWS::BedrockAgent::S3Location, "s3Location", required: true

    define_shape_methods
  end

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

  # Details about a flow that contains connections that violate loop
  # boundary rules.
  class InvalidLoopBoundaryFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection that violates loop boundary rules.
    member connection : ::String, "connection", required: true

    # **Required.**
    # The source node of the connection that violates DoWhile loop boundary
    # rules.
    member source : ::String, "source", required: true

    # **Required.**
    # The target node of the connection that violates DoWhile loop boundary
    # rules.
    member target : ::String, "target", required: true

    define_shape_methods
  end

  # Contains configurations for an iterator node in a flow. Takes an input
  # that is an array and iteratively sends each item of the array as an
  # output to the following node. The size of the array is also returned in
  # the output.
  #
  # The output flow node at the end of the flow iteration will return a
  # response for each member of the array. To return only one response, you
  # can include a collector node downstream from the iterator node.
  class IteratorFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Settings for an Amazon Kendra knowledge base.
  class KendraKnowledgeBaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Kendra index.
    member kendra_index_arn : ::String, "kendraIndexArn", required: true

    define_shape_methods
  end

  # Contains information about a knowledge base.
  class KnowledgeBase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base.
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role with permissions to
    # invoke API operations on the knowledge base.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Contains details about the embeddings configuration of the knowledge
    # base.
    member knowledge_base_configuration : AWS::BedrockAgent::KnowledgeBaseConfiguration, "knowledgeBaseConfiguration", required: true

    # **Required.**
    # The status of the knowledge base. The following statuses are possible:
    #
    # - CREATING – The knowledge base is being created.
    # - ACTIVE – The knowledge base is ready to be queried.
    # - DELETING – The knowledge base is being deleted.
    # - UPDATING – The knowledge base is being updated.
    # - FAILED – The knowledge base API operation failed.
    member status : (AWS::BedrockAgent::KnowledgeBaseStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::KnowledgeBaseStatus, required: true

    # **Required.**
    # The time the knowledge base was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time the knowledge base was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the knowledge base.
    member description : ::String, "description"

    # Contains details about the storage configuration of the knowledge
    # base.
    member storage_configuration : AWS::BedrockAgent::StorageConfiguration, "storageConfiguration"

    # A list of reasons that the API operation on the knowledge base failed.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The custom metadata field configurations of the knowledge base. Each
    # configuration specifies whether its field is searchable (`ENABLED` or
    # `DISABLED`).
    #
    # If the update fails, the knowledge base status becomes
    # `UPDATE_UNSUCCESSFUL`, the field configurations revert to their
    # previous values, and `failureReasons` describes the cause. You can
    # retry the update from `UPDATE_UNSUCCESSFUL`.
    member metadata_configurations : ::Array(AWS::BedrockAgent::MetadataConfiguration), "metadataConfigurations"

    # The end-user identity that your knowledge base uses to filter
    # retrieval results by document access controls.
    member user_context_mode_for_retrieval : (AWS::BedrockAgent::UserContextModeForRetrieval | ::String), "userContextModeForRetrieval", converter: AWS::BedrockAgent::Converters::UserContextModeForRetrieval

    # The identity sources that your knowledge base trusts for
    # identity-enhanced sessions, in addition to identity sources in your
    # account.
    member trusted_identity_sources : ::Array(AWS::BedrockAgent::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::BedrockAgent::TrustedIdentitySource::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", knowledge_base_arn="
      @knowledge_base_arn.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", knowledge_base_configuration="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", storage_configuration="
      io << "[REDACTED]"
      io << ", failure_reasons="
      @failure_reasons.inspect(io)
      io << ", metadata_configurations="
      io << "[REDACTED]"
      io << ", user_context_mode_for_retrieval="
      @user_context_mode_for_retrieval.inspect(io)
      io << ", trusted_identity_sources="
      @trusted_identity_sources.inspect(io)
      io << ">"
    end
  end

  # Contains details about the vector embeddings configuration of the
  # knowledge base.
  class KnowledgeBaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of data that the data source is converted into for the
    # knowledge base. Choose `MANAGED` to create a managed knowledge base.
    member type_ : (AWS::BedrockAgent::KnowledgeBaseType | ::String), "type", converter: AWS::BedrockAgent::Converters::KnowledgeBaseType, required: true

    # Contains details about the model that's used to convert the data
    # source into vector embeddings.
    member vector_knowledge_base_configuration : AWS::BedrockAgent::VectorKnowledgeBaseConfiguration, "vectorKnowledgeBaseConfiguration"

    # Contains configuration details for a knowledge base that uses a vector
    # store fully managed by Amazon Bedrock. Specify this object when the
    # knowledge base type is MANAGED.
    member managed_knowledge_base_configuration : AWS::BedrockAgent::ManagedKnowledgeBaseConfiguration, "managedKnowledgeBaseConfiguration"

    # Settings for an Amazon Kendra knowledge base.
    member kendra_knowledge_base_configuration : AWS::BedrockAgent::KendraKnowledgeBaseConfiguration, "kendraKnowledgeBaseConfiguration"

    # Specifies configurations for a knowledge base connected to an SQL
    # database.
    member sql_knowledge_base_configuration : AWS::BedrockAgent::SqlKnowledgeBaseConfiguration, "sqlKnowledgeBaseConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", vector_knowledge_base_configuration="
      @vector_knowledge_base_configuration.inspect(io)
      io << ", managed_knowledge_base_configuration="
      @managed_knowledge_base_configuration.inspect(io)
      io << ", kendra_knowledge_base_configuration="
      @kendra_knowledge_base_configuration.inspect(io)
      io << ", sql_knowledge_base_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a document to ingest into a knowledge base
  # and metadata to associate with it.
  class KnowledgeBaseDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the content of the document.
    member content : AWS::BedrockAgent::DocumentContent, "content", required: true

    # Contains the metadata to associate with the document.
    member metadata : AWS::BedrockAgent::DocumentMetadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the details for a document that was ingested or deleted.
  class KnowledgeBaseDocumentDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the knowledge base that the document was ingested
    # into or deleted from.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The identifier of the data source connected to the knowledge base that
    # the document was ingested into or deleted from.
    member data_source_id : ::String, "dataSourceId", required: true

    # **Required.**
    # The ingestion status of the document. The following statuses are
    # possible:
    #
    # - STARTING – You submitted the ingestion job containing the
    #   document.
    # - PENDING – The document is waiting to be ingested.
    # - IN_PROGRESS – The document is being ingested.
    # - INDEXED – The document was successfully indexed.
    # - PARTIALLY_INDEXED – The document was partially indexed.
    # - METADATA_PARTIALLY_INDEXED – You submitted metadata for an
    #   existing document and it was partially indexed.
    # - METADATA_UPDATE_FAILED – You submitted a metadata update for an
    #   existing document but it failed.
    # - FAILED – The document failed to be ingested.
    # - NOT_FOUND – The document wasn't found.
    # - IGNORED – The document was ignored during ingestion.
    # - DELETING – You submitted the delete job containing the document.
    # - DELETE_IN_PROGRESS – The document is being deleted.
    member status : (AWS::BedrockAgent::DocumentStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::DocumentStatus, required: true

    # **Required.**
    # Contains information that identifies the document.
    member identifier : AWS::BedrockAgent::DocumentIdentifier, "identifier", required: true

    # The reason for the status. Appears alongside the status `IGNORED`.
    member status_reason : ::String, "statusReason"

    # The date and time at which the document was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains configurations for a knowledge base node in a flow. This node
  # takes a query as the input and returns, as the output, the retrieved
  # responses directly (as an array) or a response generated based on the
  # retrieved responses. For more information, see [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  class KnowledgeBaseFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base to query.
    member knowledge_base_id : ::String, "knowledgeBaseId", default: "", required: true

    # The unique identifier of the model or [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html)
    # to use to generate a response from the query results. Omit this field
    # if you want to return the retrieved results as an array.
    member model_id : ::String, "modelId"

    # Contains configurations for a guardrail to apply during query and
    # response generation for the knowledge base in this configuration.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    # The number of results to retrieve from the knowledge base.
    member number_of_results : ::Int32, "numberOfResults"

    # A custom prompt template to use with the knowledge base for generating
    # responses.
    member prompt_template : AWS::BedrockAgent::KnowledgeBasePromptTemplate, "promptTemplate"

    # Contains inference configurations for the prompt.
    member inference_configuration : AWS::BedrockAgent::PromptInferenceConfiguration::Type, "inferenceConfiguration", converter: AWS::BedrockAgent::PromptInferenceConfiguration

    # The configuration for reranking the retrieved results from the
    # knowledge base to improve relevance.
    member reranking_configuration : AWS::BedrockAgent::VectorSearchRerankingConfiguration, "rerankingConfiguration"

    # The configuration for orchestrating the retrieval and generation
    # process in the knowledge base node.
    member orchestration_configuration : AWS::BedrockAgent::KnowledgeBaseOrchestrationConfiguration, "orchestrationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", model_id="
      @model_id.inspect(io)
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", number_of_results="
      @number_of_results.inspect(io)
      io << ", prompt_template="
      io << "[REDACTED]"
      io << ", inference_configuration="
      @inference_configuration.inspect(io)
      io << ", reranking_configuration="
      io << "[REDACTED]"
      io << ", orchestration_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configures how the knowledge base orchestrates the retrieval and
  # generation process, allowing for customization of prompts, inference
  # parameters, and performance settings.
  class KnowledgeBaseOrchestrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A custom prompt template for orchestrating the retrieval and
    # generation process.
    member prompt_template : AWS::BedrockAgent::KnowledgeBasePromptTemplate, "promptTemplate"

    # Contains inference configurations for the prompt.
    member inference_config : AWS::BedrockAgent::PromptInferenceConfiguration::Type, "inferenceConfig", converter: AWS::BedrockAgent::PromptInferenceConfiguration

    # The additional model-specific request parameters as key-value pairs to
    # be included in the request to the foundation model.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    # The performance configuration options for the knowledge base retrieval
    # and generation process.
    member performance_config : AWS::BedrockAgent::PerformanceConfiguration, "performanceConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_template="
      io << "[REDACTED]"
      io << ", inference_config="
      @inference_config.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ">"
    end
  end

  # Defines a custom prompt template for orchestrating the retrieval and
  # generation process.
  class KnowledgeBasePromptTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The text of the prompt template.
    member text_prompt_template : ::String, "textPromptTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_prompt_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::KnowledgeBaseState, KnowledgeBaseState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::KnowledgeBaseStatus, KnowledgeBaseStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
    {DeleteUnsuccessful, "DELETE_UNSUCCESSFUL", ""},
    {UpdateUnsuccessful, "UPDATE_UNSUCCESSFUL", ""},
  )

  # The storage type of a knowledge base.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::KnowledgeBaseStorageType, KnowledgeBaseStorageType,
    {OpensearchServerless, "OPENSEARCH_SERVERLESS", ""},
    {Pinecone, "PINECONE", ""},
    {RedisEnterpriseCloud, "REDIS_ENTERPRISE_CLOUD", ""},
    {Rds, "RDS", ""},
    {MongoDbAtlas, "MONGO_DB_ATLAS", ""},
    {NeptuneAnalytics, "NEPTUNE_ANALYTICS", ""},
    {OpensearchManagedCluster, "OPENSEARCH_MANAGED_CLUSTER", ""},
    {S3Vectors, "S3_VECTORS", ""},
  )

  # Contains details about a knowledge base.
  class KnowledgeBaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The name of the knowledge base.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the knowledge base.
    member status : (AWS::BedrockAgent::KnowledgeBaseStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::KnowledgeBaseStatus, required: true

    # **Required.**
    # The time the knowledge base was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the knowledge base.
    member description : ::String, "description"

    define_shape_methods
  end

  # The type of a knowledge base.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::KnowledgeBaseType, KnowledgeBaseType,
    {Vector, "VECTOR", ""},
    {Kendra, "KENDRA", ""},
    {Sql, "SQL", ""},
    {Managed, "MANAGED", ""},
  )

  # Contains configurations for a Lambda function node in the flow. You
  # specify the Lambda function to invoke and the inputs into the function.
  # The output is the response that is defined in the Lambda function. For
  # more information, see [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  class LambdaFunctionFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function to invoke.
    member lambda_arn : ::String, "lambdaArn", default: "", required: true

    define_shape_methods
  end

  # The option to run the monthly sync on the last calendar day of each
  # month.
  class LastDayOfMonth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Contains configurations for a Lex node in the flow. You specify a Amazon
  # Lex bot to invoke. This node takes an utterance as the input and returns
  # as the output the intent identified by the Amazon Lex bot. For more
  # information, see [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  class LexFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Lex bot alias to invoke.
    member bot_alias_arn : ::String, "botAliasArn", default: "", required: true

    # **Required.**
    # The Region to invoke the Amazon Lex bot in.
    member locale_id : ::String, "localeId", default: "", required: true

    define_shape_methods
  end

  class ListAgentActionGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentActionGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains information about an action
    # group.
    member action_group_summaries : ::Array(AWS::BedrockAgent::ActionGroupSummary), "actionGroupSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains information about an alias
    # of the agent.
    member agent_alias_summaries : ::Array(AWS::BedrockAgent::AgentAliasSummary), "agentAliasSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentCollaboratorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The agent's ID.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The agent's version.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # The maximum number of agent collaborators to return in one page of
    # results.
    member max_results : ::Int32, "maxResults"

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentCollaboratorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of collaborator summaries.
    member agent_collaborator_summaries : ::Array(AWS::BedrockAgent::AgentCollaboratorSummary), "agentCollaboratorSummaries", required: true

    # Specify the pagination token from a previous request to retrieve the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_collaborator_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAgentKnowledgeBasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent for which to return information
    # about knowledge bases associated with it.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent for which to return information about
    # knowledge bases associated with it.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentKnowledgeBasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains information about a
    # knowledge base associated with the agent.
    member agent_knowledge_base_summaries : ::Array(AWS::BedrockAgent::AgentKnowledgeBaseSummary), "agentKnowledgeBaseSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains information about a version
    # of the agent.
    member agent_version_summaries : ::Array(AWS::BedrockAgent::AgentVersionSummary), "agentVersionSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains information about an agent.
    member agent_summaries : ::Array(AWS::BedrockAgent::AgentSummary), "agentSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base for which to return a list
    # of information.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains information about a data
    # source.
    member data_source_summaries : ::Array(AWS::BedrockAgent::DataSourceSummary), "dataSourceSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFlowAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow for which aliases are being
    # returned.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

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

  class ListFlowAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list, each member of which contains information about an alias.
    member flow_alias_summaries : ::Array(AWS::BedrockAgent::FlowAliasSummary), "flowAliasSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFlowVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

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

  class ListFlowVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list, each member of which contains information about a flow.
    member flow_version_summaries : ::Array(AWS::BedrockAgent::FlowVersionSummary), "flowVersionSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFlowsRequest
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

  class ListFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list, each member of which contains information about a flow.
    member flow_summaries : ::Array(AWS::BedrockAgent::FlowSummary), "flowSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIngestionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base for the list of data
    # ingestion jobs.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source for the list of data
    # ingestion jobs.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # Contains information about the filters for filtering the data.
    member filters : ::Array(AWS::BedrockAgent::IngestionJobFilter), "filters"

    # Contains details about how to sort the data.
    member sort_by : AWS::BedrockAgent::IngestionJobSortBy, "sortBy"

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIngestionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of data ingestion jobs with information about each job.
    member ingestion_job_summaries : ::Array(AWS::BedrockAgent::IngestionJobSummary), "ingestionJobSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKnowledgeBaseDocumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that is connected to the
    # data source.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source that contains the documents.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKnowledgeBaseDocumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of objects, each of which contains information about the
    # documents that were retrieved.
    member document_details : ::Array(AWS::BedrockAgent::KnowledgeBaseDocumentDetail), "documentDetails", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKnowledgeBasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListKnowledgeBasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of knowledge bases with information about each knowledge base.
    member knowledge_base_summaries : ::Array(AWS::BedrockAgent::KnowledgeBaseSummary), "knowledgeBaseSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPromptsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the prompt for whose versions you want to
    # return information. Omit this field to list information about all
    # prompts in an account.
    member prompt_identifier : ::String, "promptIdentifier", ignore_serialize: true, http: {location: :query, wire: "promptIdentifier"}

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

  class ListPromptsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list, each member of which contains information about a prompt using
    # Prompt management.
    member prompt_summaries : ::Array(AWS::BedrockAgent::PromptSummary), "promptSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRetrievalInstructionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the retrieval instruction whose versions to list.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrievalInstructionId"}

    # Specifies the maximum number of versions to return in a single page.
    # The service enforces the effective upper bound.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous ListRetrievalInstructionVersions
    # response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRetrievalInstructionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version summaries in this page, newest first.
    member retrieval_instruction_version_summaries : ::Array(AWS::BedrockAgent::RetrievalInstructionVersionSummary), "retrievalInstructionVersionSummaries", required: true

    # The pagination token to pass to the next
    # ListRetrievalInstructionVersions call, absent on the last page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRetrievalInstructionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Return only instructions with this availability status.
    member status : (AWS::BedrockAgent::RetrievalInstructionStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::RetrievalInstructionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to return in a single page. The
    # effective upper bound is enforced service-side.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous ListRetrievalInstructions
    # response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRetrievalInstructionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieval instruction summaries in this page.
    member retrieval_instruction_summaries : ::Array(AWS::BedrockAgent::RetrievalInstructionSummary), "retrievalInstructionSummaries", required: true

    # The pagination token to pass to the next ListRetrievalInstructions
    # call, absent on the last page.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_summaries="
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
    # The Amazon Resource Name (ARN) of the resource for which to list tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value pairs for the tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListVpcConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base whose VPC configurations
    # you want to list.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # The status to filter the results by. Only VPC configurations with the
    # specified status are returned.
    member status_filter : (AWS::BedrockAgent::VpcConfigurationStatus | ::String), "statusFilter", converter: AWS::BedrockAgent::Converters::VpcConfigurationStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to return in the response. If more
    # results are available, the response returns a `nextToken`.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token to retrieve the next page of results, returned in a
    # previous response when more results are available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListVpcConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of VPC configuration summaries.
    member items : ::Array(AWS::BedrockAgent::VpcConfigurationSummary), "items", required: true

    # A pagination token to retrieve the next page of results, present when
    # the total number of results exceeds the maximum number of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains configurations for the controller node of a DoWhile loop in the
  # flow.
  class LoopControllerFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the condition that determines when the flow exits the
    # DoWhile loop. The loop executes until this condition evaluates to
    # true.
    member continue_condition : AWS::BedrockAgent::FlowCondition, "continueCondition", required: true

    # Specifies the maximum number of times the DoWhile loop can iterate
    # before the flow exits the loop.
    member max_iterations : ::Int32, "maxIterations", default: 10

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " continue_condition="
      io << "[REDACTED]"
      io << ", max_iterations="
      @max_iterations.inspect(io)
      io << ">"
    end
  end

  # Contains configurations for the nodes of a DoWhile loop in your flow.
  #
  # A DoWhile loop is made up of the following nodes:
  #
  # - `Loop` - The container node that holds the loop's flow definition.
  #   This node encompasses the entire loop structure.
  # - `LoopInput` - The entry point node for the loop. This node receives
  #   inputs from nodes outside the loop and from previous loop iterations.
  # - Body nodes - The processing nodes that execute within each loop
  #   iteration. These can be nodes for handling data in your flow, such as
  #   a prompt or Lambda function nodes. Some node types aren't supported
  #   inside a DoWhile loop body. For more information, see
  #   [LoopIncompatibleNodeTypeFlowValidationDetails](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_LoopIncompatibleNodeTypeFlowValidationDetails.html).
  # - `LoopController` - The node that evaluates whether the loop should
  #   continue or exit based on a condition.
  #
  # These nodes work together to create a loop that runs at least once and
  # continues until a specified condition is met or a maximum number of
  # iterations is reached.
  class LoopFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The definition of the DoWhile loop nodes and connections between nodes
    # in the flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a flow that contains an incompatible node in a DoWhile
  # loop.
  class LoopIncompatibleNodeTypeFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `Loop` container node that contains an incompatible node.
    member node : ::String, "node", required: true

    # **Required.**
    # The node type of the incompatible node in the DoWhile loop. Some node
    # types, like a condition node, aren't allowed in a DoWhile loop.
    member incompatible_node_type : (AWS::BedrockAgent::IncompatibleLoopNodeType | ::String), "incompatibleNodeType", converter: AWS::BedrockAgent::Converters::IncompatibleLoopNodeType, required: true

    # **Required.**
    # The node that's incompatible in the DoWhile loop.
    member incompatible_node_name : ::String, "incompatibleNodeName", required: true

    define_shape_methods
  end

  # Contains configurations for the input node of a DoWhile loop in the
  # flow.
  class LoopInputFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Details about a malformed condition expression in a node.
  class MalformedConditionExpressionFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node containing the malformed condition expression.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the malformed condition.
    member condition : ::String, "condition", required: true

    # **Required.**
    # The error message describing why the condition expression is
    # malformed.
    member cause : ::String, "cause", required: true

    define_shape_methods
  end

  # Details about a malformed input expression in a node.
  class MalformedNodeInputExpressionFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node containing the malformed input expression.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the input with the malformed expression.
    member input : ::String, "input", required: true

    # **Required.**
    # The error message describing why the input expression is malformed.
    member cause : ::String, "cause", required: true

    define_shape_methods
  end

  # Configurations for a managed knowledge base.
  class ManagedKnowledgeBaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Choose CUSTOM to provide your own Bedrock embedding model ARN. Choose
    # MANAGED to use a service-managed embedding model.
    member embedding_model_type : (AWS::BedrockAgent::EmbeddingModelType | ::String), "embeddingModelType", converter: AWS::BedrockAgent::Converters::EmbeddingModelType

    # The ARN for the embeddings model.
    member embedding_model_arn : ::String, "embeddingModelArn"

    # The configuration details for the embeddings model. Not required when
    # choosing the MANAGED embeddingModelType.
    member embedding_model_configuration : AWS::BedrockAgent::EmbeddingModelConfiguration, "embeddingModelConfiguration"

    # Contains the configuration for server-side encryption for your managed
    # knowledge base.
    member server_side_encryption_configuration : AWS::BedrockAgent::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # Use this object to specify the Amazon S3 location that the knowledge
    # base uses to process and ingest multimodal content. This field is
    # required when you use a native multimodal embedding model.
    member supplemental_data_storage_configuration : AWS::BedrockAgent::SupplementalDataStorageConfiguration, "supplementalDataStorageConfiguration"

    define_shape_methods
  end

  # Configuration for managed knowledge base connector data sources.
  class ManagedKnowledgeBaseConnectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A safeguard against accidental bulk deletion of indexed content.
    member deletion_protection_configuration : AWS::BedrockAgent::DeletionProtectionConfiguration, "deletionProtectionConfiguration"

    # Configuration for extracting media (images, audio, video) from data
    # source files.
    member media_extraction_configuration : AWS::BedrockAgent::MediaExtractionConfiguration, "mediaExtractionConfiguration"

    # Connector-specific parameters. For more information, see [Connect a
    # data
    # source](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-managed-connect-ds.html).
    member connector_parameters : ::AWS::Document, "connectorParameters"

    # The recurring schedule on which the connector automatically syncs this
    # data source. If not specified, the data source is not synced
    # automatically and you start each sync yourself. Not supported for the
    # Custom connector.
    member sync_schedule : AWS::BedrockAgent::SyncSchedule::Type, "syncSchedule", converter: AWS::BedrockAgent::SyncSchedule

    define_shape_methods
  end

  # Configuration for media extraction settings.
  class MediaExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for image extraction.
    member image_extraction_configuration : AWS::BedrockAgent::ImageExtractionConfiguration, "imageExtractionConfiguration"

    # Configuration for audio extraction.
    member audio_extraction_configuration : AWS::BedrockAgent::AudioExtractionConfiguration, "audioExtractionConfiguration"

    # Configuration for video extraction.
    member video_extraction_configuration : AWS::BedrockAgent::VideoExtractionConfiguration, "videoExtractionConfiguration"

    define_shape_methods
  end

  # Details of the memory configuration.
  class MemoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of memory that is stored.
    member enabled_memory_types : ::Array((AWS::BedrockAgent::MemoryType | ::String)), "enabledMemoryTypes", converter: ::JSON::ArrayConverter(AWS::BedrockAgent::Converters::MemoryType), required: true

    # The number of days the agent is configured to retain the
    # conversational context.
    member storage_days : ::Int32, "storageDays", default: 30

    # Contains the configuration for SESSION_SUMMARY memory type enabled for
    # the agent.
    member session_summary_configuration : AWS::BedrockAgent::SessionSummaryConfiguration, "sessionSummaryConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::MemoryType, MemoryType,
    {SessionSummary, "SESSION_SUMMARY", ""},
  )

  # A message input or response from a model. For more information, see
  # [Create a prompt using Prompt
  # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html).
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role that the message belongs to.
    member role : (AWS::BedrockAgent::ConversationRole | ::String), "role", converter: AWS::BedrockAgent::Converters::ConversationRole, required: true

    # **Required.**
    # The content in the message.
    member content : ::Array(AWS::BedrockAgent::ContentBlock::Type), "content", converter: AWS::BedrockAgent::ContentBlock::JSONArrayConverter, required: true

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

  # Contains information about a metadata attribute.
  class MetadataAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the metadata attribute.
    member key : ::String, "key", required: true

    # **Required.**
    # Contains the value of the metadata attribute.
    member value : AWS::BedrockAgent::MetadataAttributeValue, "value", required: true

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

  # Contains the value of the metadata attribute. Choose a `type` and
  # include the field that corresponds to it.
  class MetadataAttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the metadata attribute.
    member type_ : (AWS::BedrockAgent::MetadataValueType | ::String), "type", converter: AWS::BedrockAgent::Converters::MetadataValueType, required: true

    # The value of the numeric metadata attribute.
    member number_value : ::Float64, "numberValue", converter: AWS::JSON::Float64Converter

    # The value of the Boolean metadata attribute.
    member boolean_value : ::Bool, "booleanValue"

    # The value of the string metadata attribute.
    member string_value : ::String, "stringValue"

    # An array of strings that define the value of the metadata attribute.
    member string_list_value : ::Array(::String), "stringListValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", number_value="
      io << "[REDACTED]"
      io << ", boolean_value="
      @boolean_value.inspect(io)
      io << ", string_value="
      io << "[REDACTED]"
      io << ", string_list_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the configuration of a single custom metadata field in a
  # knowledge base, including its name, data type, and whether the field is
  # searchable.
  class MetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom metadata field.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the custom metadata field. Valid values are `STRING`
    # and `STRING_LIST`.
    member type_ : (AWS::BedrockAgent::FieldType | ::String), "type", converter: AWS::BedrockAgent::Converters::FieldType, required: true

    # **Required.**
    # Specifies whether the custom metadata field is searchable. Valid
    # values:
    #
    # - `ENABLED` – The field is searchable.
    # - `DISABLED` – The field is not searchable.
    member searchability : (AWS::BedrockAgent::SearchableStatus | ::String), "searchability", converter: AWS::BedrockAgent::Converters::SearchableStatus, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", searchability="
      @searchability.inspect(io)
      io << ">"
    end
  end

  # Specifies how metadata fields should be handled during the reranking
  # process.
  class MetadataConfigurationForReranking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mode for selecting metadata fields for reranking.
    member selection_mode : (AWS::BedrockAgent::RerankingMetadataSelectionMode | ::String), "selectionMode", converter: AWS::BedrockAgent::Converters::RerankingMetadataSelectionMode, required: true

    # The configuration for selective metadata field inclusion or exclusion
    # during reranking.
    member selective_mode_configuration : AWS::BedrockAgent::RerankingMetadataSelectiveModeConfiguration::Type, "selectiveModeConfiguration", converter: AWS::BedrockAgent::RerankingMetadataSelectiveModeConfiguration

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::MetadataSourceType, MetadataSourceType,
    {InLineAttribute, "IN_LINE_ATTRIBUTE", ""},
    {S3Location, "S3_LOCATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::MetadataValueType, MetadataValueType,
    {Boolean, "BOOLEAN", ""},
    {Number, "NUMBER", ""},
    {String, "STRING", ""},
    {StringList, "STRING_LIST", ""},
  )

  # Details about mismatched input data types in a node.
  class MismatchedNodeInputTypeFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node containing the input with the mismatched data
    # type.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the input with the mismatched data type.
    member input : ::String, "input", required: true

    # **Required.**
    # The expected data type for the node input.
    member expected_type : (AWS::BedrockAgent::FlowNodeIODataType | ::String), "expectedType", converter: AWS::BedrockAgent::Converters::FlowNodeIODataType, required: true

    define_shape_methods
  end

  # Details about mismatched output data types in a node.
  class MismatchedNodeOutputTypeFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node containing the output with the mismatched data
    # type.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the output with the mismatched data type.
    member output : ::String, "output", required: true

    # **Required.**
    # The expected data type for the node output.
    member expected_type : (AWS::BedrockAgent::FlowNodeIODataType | ::String), "expectedType", converter: AWS::BedrockAgent::Converters::FlowNodeIODataType, required: true

    define_shape_methods
  end

  # Details about a connection missing required configuration.
  class MissingConnectionConfigurationFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection missing configuration.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # Details about a missing default condition in a conditional node.
  class MissingDefaultConditionFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node missing the default condition.
    member node : ::String, "node", required: true

    define_shape_methods
  end

  # Details about missing ending nodes (such as FlowOutputNode) in the flow.
  class MissingEndingNodesFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about a flow that's missing a required `LoopController` node in
  # a DoWhile loop.
  class MissingLoopControllerNodeFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DoWhile loop in a flow that's missing a required `LoopController`
    # node.
    member loop_node : ::String, "loopNode", required: true

    define_shape_methods
  end

  # Details about a flow that's missing a required `LoopInput` node in a
  # DoWhile loop.
  class MissingLoopInputNodeFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DoWhile loop in a flow that's missing a required `LoopInput` node.
    member loop_node : ::String, "loopNode", required: true

    define_shape_methods
  end

  # Details about a node missing a required configuration.
  class MissingNodeConfigurationFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node missing a required configuration.
    member node : ::String, "node", required: true

    define_shape_methods
  end

  # Details about a missing required input in a node.
  class MissingNodeInputFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node missing the required input.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the missing input.
    member input : ::String, "input", required: true

    define_shape_methods
  end

  # Details about a missing required output in a node.
  class MissingNodeOutputFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node missing the required output.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the missing output.
    member output : ::String, "output", required: true

    define_shape_methods
  end

  # Details about missing starting nodes (such as FlowInputNode) in the
  # flow.
  class MissingStartingNodesFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains details about the storage configuration of the knowledge base
  # in MongoDB Atlas.
  class MongoDbAtlasConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint URL of your MongoDB Atlas cluster for your knowledge
    # base.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The database name in your MongoDB Atlas cluster for your knowledge
    # base.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # The collection name of the knowledge base in MongoDB Atlas.
    member collection_name : ::String, "collectionName", required: true

    # **Required.**
    # The name of the MongoDB Atlas vector search index.
    member vector_index_name : ::String, "vectorIndexName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the secret that you created in
    # Secrets Manager that contains user credentials for your MongoDB Atlas
    # cluster.
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    # **Required.**
    # Contains the names of the fields to which to map information about the
    # vector store.
    member field_mapping : AWS::BedrockAgent::MongoDbAtlasFieldMapping, "fieldMapping", required: true

    # The name of the VPC endpoint service in your account that is connected
    # to your MongoDB Atlas cluster.
    member endpoint_service_name : ::String, "endpointServiceName"

    # The name of the text search index in the MongoDB collection. This is
    # required for using the hybrid search feature.
    member text_index_name : ::String, "textIndexName"

    define_shape_methods
  end

  # Contains the names of the fields to which to map information about the
  # vector store.
  class MongoDbAtlasFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the vector
    # embeddings for your data sources.
    member vector_field : ::String, "vectorField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the raw text from
    # your data. The text is split according to the chunking strategy you
    # choose.
    member text_field : ::String, "textField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores metadata about
    # the vector store.
    member metadata_field : ::String, "metadataField", required: true

    define_shape_methods
  end

  # A monthly sync on a specified day of the month.
  class MonthlySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The day of the month on which the monthly sync runs.
    member day_of_month : AWS::BedrockAgent::DayOfMonth::Type, "dayOfMonth", converter: AWS::BedrockAgent::DayOfMonth, required: true

    define_shape_methods
  end

  # Details about a flow that contains multiple `LoopController` nodes in a
  # DoWhile loop.
  class MultipleLoopControllerNodesFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DoWhile loop in a flow that contains multiple `LoopController`
    # nodes.
    member loop_node : ::String, "loopNode", required: true

    define_shape_methods
  end

  # Details about a flow that contains multiple `LoopInput` nodes in a
  # DoWhile loop.
  class MultipleLoopInputNodesFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The DoWhile loop in a flow that contains multiple `LoopInput` nodes.
    member loop_node : ::String, "loopNode", required: true

    define_shape_methods
  end

  # Details about multiple connections to a single node input.
  class MultipleNodeInputConnectionsFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node containing the input with multiple connections.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the input with multiple connections to it.
    member input : ::String, "input", required: true

    define_shape_methods
  end

  # Contains details about the storage configuration of the knowledge base
  # in Amazon Neptune Analytics. For more information, see [Create a vector
  # index in Amazon Neptune
  # Analytics](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-neptune.html).
  class NeptuneAnalyticsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Neptune Analytics vector store.
    member graph_arn : ::String, "graphArn", required: true

    # **Required.**
    # Contains the names of the fields to which to map information about the
    # vector store.
    member field_mapping : AWS::BedrockAgent::NeptuneAnalyticsFieldMapping, "fieldMapping", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " graph_arn="
      io << "[REDACTED]"
      io << ", field_mapping="
      @field_mapping.inspect(io)
      io << ">"
    end
  end

  # Contains the names of the fields to which to map information about the
  # vector store.
  class NeptuneAnalyticsFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the raw text from
    # your data. The text is split according to the chunking strategy you
    # choose.
    member text_field : ::String, "textField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores metadata about
    # the vector store.
    member metadata_field : ::String, "metadataField", required: true

    define_shape_methods
  end

  # Contains details about the Managed Cluster configuration of the
  # knowledge base in Amazon OpenSearch Service. For more information, see
  # [Create a vector index in OpenSearch Managed
  # Cluster](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-osm.html).
  class OpenSearchManagedClusterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint URL the OpenSearch domain.
    member domain_endpoint : ::String, "domainEndpoint", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the OpenSearch domain.
    member domain_arn : ::String, "domainArn", required: true

    # **Required.**
    # The name of the vector store.
    member vector_index_name : ::String, "vectorIndexName", required: true

    # **Required.**
    # Contains the names of the fields to which to map information about the
    # vector store.
    member field_mapping : AWS::BedrockAgent::OpenSearchManagedClusterFieldMapping, "fieldMapping", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_endpoint="
      @domain_endpoint.inspect(io)
      io << ", domain_arn="
      @domain_arn.inspect(io)
      io << ", vector_index_name="
      io << "[REDACTED]"
      io << ", field_mapping="
      @field_mapping.inspect(io)
      io << ">"
    end
  end

  # Contains the names of the fields to which to map information about the
  # vector store.
  class OpenSearchManagedClusterFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the vector
    # embeddings for your data sources.
    member vector_field : ::String, "vectorField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the raw text from
    # your data. The text is split according to the chunking strategy you
    # choose.
    member text_field : ::String, "textField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores metadata about
    # the vector store.
    member metadata_field : ::String, "metadataField", required: true

    define_shape_methods
  end

  # Contains details about the storage configuration of the knowledge base
  # in Amazon OpenSearch Service. For more information, see [Create a vector
  # index in Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-oss.html).
  class OpenSearchServerlessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the OpenSearch Service vector store.
    member collection_arn : ::String, "collectionArn", required: true

    # **Required.**
    # The name of the vector store.
    member vector_index_name : ::String, "vectorIndexName", required: true

    # **Required.**
    # Contains the names of the fields to which to map information about the
    # vector store.
    member field_mapping : AWS::BedrockAgent::OpenSearchServerlessFieldMapping, "fieldMapping", required: true

    define_shape_methods
  end

  # Contains the names of the fields to which to map information about the
  # vector store.
  class OpenSearchServerlessFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the vector
    # embeddings for your data sources.
    member vector_field : ::String, "vectorField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the raw text from
    # your data. The text is split according to the chunking strategy you
    # choose.
    member text_field : ::String, "textField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores metadata about
    # the vector store.
    member metadata_field : ::String, "metadataField", required: true

    define_shape_methods
  end

  # Contains details about the Lambda function containing the orchestration
  # logic carried out upon invoking the custom orchestration.
  module OrchestrationExecutor
    module Readers
      define_variant_readers(
        {as_lambda, Variants::Lambda, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of the Lambda function containing the
      # business logic that is carried out upon invoking the action.
      class Lambda
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_lambda, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Lambda | Unknown

    define_variant_factories(
      {lambda, Lambda, ::String},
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
                 when "lambda" then Variants::Lambda.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OrchestrationExecutor",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OrchestrationExecutor",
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
              in Variants::Lambda then "lambda"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::OrchestrationExecutor::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::OrchestrationExecutor.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::OrchestrationExecutor.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::OrchestrationExecutor.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::OrchestrationExecutor.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::OrchestrationType, OrchestrationType,
    {Default, "DEFAULT", ""},
    {CustomOrchestration, "CUSTOM_ORCHESTRATION", ""},
  )

  # Contains configurations for an output flow node in the flow. You specify
  # the data type expected for the input into the node in the `type` field
  # and how to return the final output in the `expression` field.
  class OutputFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Contains details about a parameter in a function for an action group.
  #
  # This data type is used in the following API operations:
  #
  # - [CreateAgentActionGroup
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateAgentActionGroup.html#API_agent_CreateAgentActionGroup_RequestSyntax)
  # - [CreateAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_CreateAgentActionGroup.html#API_agent_CreateAgentActionGroup_ResponseSyntax)
  # - [UpdateAgentActionGroup
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_UpdateAgentActionGroup.html#API_agent_UpdateAgentActionGroup_RequestSyntax)
  # - [UpdateAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_UpdateAgentActionGroup.html#API_agent_UpdateAgentActionGroup_ResponseSyntax)
  # - [GetAgentActionGroup
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_GetAgentActionGroup.html#API_agent_GetAgentActionGroup_ResponseSyntax)
  class ParameterDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data type of the parameter.
    member type_ : (AWS::BedrockAgent::Type | ::String), "type", converter: AWS::BedrockAgent::Converters::Type, required: true

    # A description of the parameter. Helps the foundation model determine
    # how to elicit the parameters from the user.
    member description : ::String, "description"

    # Whether the parameter is required for the agent to complete the
    # function for action group invocation.
    member required : ::Bool, "required"

    define_shape_methods
  end

  # Settings for parsing document contents. If you exclude this field, the
  # default parser converts the contents of each document into text before
  # splitting it into chunks. Specify the parsing strategy to use in the
  # `parsingStrategy` field and include the relevant configuration, or omit
  # it to use the Amazon Bedrock default parser. For more information, see
  # [Parsing options for your data
  # source](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-advanced-parsing.html).
  #
  # **Note:**
  #
  # If you specify `BEDROCK_DATA_AUTOMATION` or `BEDROCK_FOUNDATION_MODEL`
  # and it fails to parse a file, the Amazon Bedrock default parser will be
  # used instead.
  class ParsingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The parsing strategy for the data source.
    #
    # For managed knowledge bases, the strategy that you can select depends
    # on the embedding model that your knowledge base uses:
    #
    # - If your knowledge base uses a native multimodal embedding model,
    #   specify `MULTI_MODAL_EMBEDDINGS`. With this strategy, files are sent
    #   directly to the embedding model instead of being parsed into text.
    #   This is the only strategy that is supported for these knowledge
    #   bases.
    # - Otherwise, specify `SMART_PARSING`.
    #
    # For more information, see [Customize ingestion for managed knowledge
    # bases](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-managed-customize-ingestion.html).
    member parsing_strategy : (AWS::BedrockAgent::ParsingStrategy | ::String), "parsingStrategy", converter: AWS::BedrockAgent::Converters::ParsingStrategy, required: true

    # If you specify `BEDROCK_FOUNDATION_MODEL` as the parsing strategy for
    # ingesting your data source, use this object to modify configurations
    # for using a foundation model to parse documents.
    member bedrock_foundation_model_configuration : AWS::BedrockAgent::BedrockFoundationModelConfiguration, "bedrockFoundationModelConfiguration"

    # If you specify `BEDROCK_DATA_AUTOMATION` as the parsing strategy for
    # ingesting your data source, use this object to modify configurations
    # for using the Amazon Bedrock Data Automation parser.
    member bedrock_data_automation_configuration : AWS::BedrockAgent::BedrockDataAutomationConfiguration, "bedrockDataAutomationConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ParsingModality, ParsingModality,
    {Multimodal, "MULTIMODAL", ""},
  )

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::ParsingStrategy, ParsingStrategy,
    {BedrockFoundationModel, "BEDROCK_FOUNDATION_MODEL", ""},
    {BedrockDataAutomation, "BEDROCK_DATA_AUTOMATION", ""},
    {SmartParsing, "SMART_PARSING", ""},
    {MultiModalEmbeddings, "MULTI_MODAL_EMBEDDINGS", ""},
  )

  # The specific filters applied to your data source content. You can filter
  # out or include certain content.
  class PatternObjectFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The supported object type or content type of the data source.
    member object_type : ::String, "objectType", required: true

    # A list of one or more inclusion regular expression patterns to include
    # certain object types that adhere to the pattern. If you specify an
    # inclusion and exclusion filter/pattern and both match a document, the
    # exclusion filter takes precedence and the document isn’t crawled.
    member inclusion_filters : ::Array(::String), "inclusionFilters"

    # A list of one or more exclusion regular expression patterns to exclude
    # certain object types that adhere to the pattern. If you specify an
    # inclusion and exclusion filter/pattern and both match a document, the
    # exclusion filter takes precedence and the document isn’t crawled.
    member exclusion_filters : ::Array(::String), "exclusionFilters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " object_type="
      io << "[REDACTED]"
      io << ", inclusion_filters="
      io << "[REDACTED]"
      io << ", exclusion_filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of filtering certain objects or content types of the
  # data source.
  class PatternObjectFilterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration of specific filters applied to your data source
    # content. You can filter out or include certain content.
    member filters : ::Array(AWS::BedrockAgent::PatternObjectFilter), "filters", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::PerformanceConfigLatency, PerformanceConfigLatency,
    {Standard, "standard", ""},
    {Optimized, "optimized", ""},
  )

  # The performance-related configuration options for the knowledge base
  # retrieval and generation process.
  class PerformanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The latency optimization setting.
    member latency : (AWS::BedrockAgent::PerformanceConfigLatency | ::String), "latency", default: AWS::BedrockAgent::PerformanceConfigLatency::Standard, converter: AWS::BedrockAgent::Converters::PerformanceConfigLatency

    define_shape_methods
  end

  # Contains details about the storage configuration of the knowledge base
  # in Pinecone. For more information, see [Create a vector index in
  # Pinecone](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-pinecone.html).
  class PineconeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint URL for your index management page.
    member connection_string : ::String, "connectionString", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the secret that you created in
    # Secrets Manager that is linked to your Pinecone API key.
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    # **Required.**
    # Contains the names of the fields to which to map information about the
    # vector store.
    member field_mapping : AWS::BedrockAgent::PineconeFieldMapping, "fieldMapping", required: true

    # The namespace to be used to write new data to your database.
    member namespace : ::String, "namespace"

    define_shape_methods
  end

  # Contains the names of the fields to which to map information about the
  # vector store.
  class PineconeFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the raw text from
    # your data. The text is split according to the chunking strategy you
    # choose.
    member text_field : ::String, "textField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores metadata about
    # the vector store.
    member metadata_field : ::String, "metadataField", required: true

    define_shape_methods
  end

  class PrepareAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent for which to create a `DRAFT`
    # version.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    define_shape_methods
  end

  class PrepareAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agent for which the `DRAFT` version was
    # created.
    member agent_id : ::String, "agentId", required: true

    # **Required.**
    # The status of the `DRAFT` version and whether it is ready for use.
    member agent_status : (AWS::BedrockAgent::AgentStatus | ::String), "agentStatus", converter: AWS::BedrockAgent::Converters::AgentStatus, required: true

    # **Required.**
    # The version of the agent.
    member agent_version : ::String, "agentVersion", required: true

    # **Required.**
    # The time at which the `DRAFT` version of the agent was last prepared.
    member prepared_at : ::Time, "preparedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class PrepareFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    define_shape_methods
  end

  class PrepareFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The status of the flow. When you submit this request, the status will
    # be `NotPrepared`. If preparation succeeds, the status becomes
    # `Prepared`. If it fails, the status becomes `FAILED`.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    define_shape_methods
  end

  # Contains specifications for an Amazon Bedrock agent with which to use
  # the prompt. For more information, see [Create a prompt using Prompt
  # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html)
  # and [Automate tasks in your application using conversational
  # agents](https://docs.aws.amazon.com/bedrock/latest/userguide/agents.html).
  class PromptAgentResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the agent with which to use the prompt.
    member agent_identifier : ::String, "agentIdentifier", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_identifier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations to override a prompt template in one part of an
  # agent sequence. For more information, see [Advanced
  # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
  class PromptConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The step in the agent sequence that this prompt configuration applies
    # to.
    member prompt_type : (AWS::BedrockAgent::PromptType | ::String), "promptType", converter: AWS::BedrockAgent::Converters::PromptType

    # Specifies whether to override the default prompt template for this
    # `promptType`. Set this value to `OVERRIDDEN` to use the prompt that
    # you provide in the `basePromptTemplate`. If you leave it as `DEFAULT`,
    # the agent uses a default prompt template.
    member prompt_creation_mode : (AWS::BedrockAgent::CreationMode | ::String), "promptCreationMode", converter: AWS::BedrockAgent::Converters::CreationMode

    # Specifies whether to allow the agent to carry out the step specified
    # in the `promptType`. If you set this value to `DISABLED`, the agent
    # skips that step. The default state for each `promptType` is as
    # follows.
    #
    # - `PRE_PROCESSING` – `DISABLED`
    # - `ORCHESTRATION` – `ENABLED`
    # - `KNOWLEDGE_BASE_RESPONSE_GENERATION` – `ENABLED`
    # - `POST_PROCESSING` – `DISABLED`
    member prompt_state : (AWS::BedrockAgent::PromptState | ::String), "promptState", converter: AWS::BedrockAgent::Converters::PromptState

    # Defines the prompt template with which to replace the default prompt
    # template. You can use placeholder variables in the base prompt
    # template to customize the prompt. For more information, see [Prompt
    # template placeholder
    # variables](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-placeholders.html).
    # For more information, see [Configure the prompt
    # templates](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts-configure.html).
    member base_prompt_template : ::String, "basePromptTemplate"

    # Contains inference parameters to use when the agent invokes a
    # foundation model in the part of the agent sequence defined by the
    # `promptType`. For more information, see [Inference parameters for
    # foundation
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member inference_configuration : AWS::BedrockAgent::InferenceConfiguration, "inferenceConfiguration"

    # Specifies whether to override the default parser Lambda function when
    # parsing the raw foundation model output in the part of the agent
    # sequence defined by the `promptType`. If you set the field as
    # `OVERRIDDEN`, the `overrideLambda` field in the
    # [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
    # must be specified with the ARN of a Lambda function.
    member parser_mode : (AWS::BedrockAgent::CreationMode | ::String), "parserMode", converter: AWS::BedrockAgent::Converters::CreationMode

    # The agent's foundation model.
    member foundation_model : ::String, "foundationModel"

    # If the Converse or ConverseStream operations support the model,
    # `additionalModelRequestFields` contains additional inference
    # parameters, beyond the base set of inference parameters in the
    # `inferenceConfiguration` field.
    #
    # For more information, see *Inference request parameters and response
    # fields for foundation models* in the Amazon Bedrock user guide.
    member additional_model_request_fields : ::AWS::Document, "additionalModelRequestFields"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_type="
      @prompt_type.inspect(io)
      io << ", prompt_creation_mode="
      @prompt_creation_mode.inspect(io)
      io << ", prompt_state="
      @prompt_state.inspect(io)
      io << ", base_prompt_template="
      io << "[REDACTED]"
      io << ", inference_configuration="
      @inference_configuration.inspect(io)
      io << ", parser_mode="
      @parser_mode.inspect(io)
      io << ", foundation_model="
      @foundation_model.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ">"
    end
  end

  # Contains configurations for a prompt node in the flow. You can use a
  # prompt from Prompt management or you can define one in this node. If the
  # prompt contains variables, the inputs into this node will fill in the
  # variables. The output from this node is the response generated by the
  # model. For more information, see [Node types in a
  # flow](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-nodes.html)
  # in the Amazon Bedrock User Guide.
  class PromptFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the prompt is from Prompt management or defined
    # inline.
    member source_configuration : AWS::BedrockAgent::PromptFlowNodeSourceConfiguration::Type, "sourceConfiguration", converter: AWS::BedrockAgent::PromptFlowNodeSourceConfiguration, required: true

    # Contains configurations for a guardrail to apply to the prompt in this
    # node and the response generated from it.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_configuration="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ">"
    end
  end

  # Contains configurations for a prompt defined inline in the node.
  class PromptFlowNodeInlineConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of prompt template.
    member template_type : (AWS::BedrockAgent::PromptTemplateType | ::String), "templateType", default: AWS::BedrockAgent::PromptTemplateType::Text, converter: AWS::BedrockAgent::Converters::PromptTemplateType, required: true

    # **Required.**
    # Contains a prompt and variables in the prompt that can be replaced
    # with values at runtime.
    member template_configuration : AWS::BedrockAgent::PromptTemplateConfiguration::Type, "templateConfiguration", converter: AWS::BedrockAgent::PromptTemplateConfiguration, required: true

    # **Required.**
    # The unique identifier of the model or [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html)
    # to run inference with.
    member model_id : ::String, "modelId", default: "", required: true

    # Contains inference configurations for the prompt.
    member inference_configuration : AWS::BedrockAgent::PromptInferenceConfiguration::Type, "inferenceConfiguration", converter: AWS::BedrockAgent::PromptInferenceConfiguration

    # Additional fields to be included in the model request for the Prompt
    # node.
    member additional_model_request_fields : ::AWS::Document, "additionalModelRequestFields"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_type="
      @template_type.inspect(io)
      io << ", template_configuration="
      io << "[REDACTED]"
      io << ", model_id="
      @model_id.inspect(io)
      io << ", inference_configuration="
      @inference_configuration.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ">"
    end
  end

  # Contains configurations for a prompt from Prompt management to use in a
  # node.
  class PromptFlowNodeResourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the prompt from Prompt management.
    member prompt_arn : ::String, "promptArn", default: "", required: true

    define_shape_methods
  end

  # Contains configurations for a prompt and whether it is from Prompt
  # management or defined inline.
  module PromptFlowNodeSourceConfiguration
    module Readers
      define_variant_readers(
        {as_resource, Variants::Resource, AWS::BedrockAgent::PromptFlowNodeResourceConfiguration},
        {as_inline, Variants::Inline, AWS::BedrockAgent::PromptFlowNodeInlineConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configurations for a prompt from Prompt management.
      class Resource
        getter value : AWS::BedrockAgent::PromptFlowNodeResourceConfiguration

        def initialize(@value : AWS::BedrockAgent::PromptFlowNodeResourceConfiguration)
        end

        include Readers
        override_variant_reader(as_resource, AWS::BedrockAgent::PromptFlowNodeResourceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::PromptFlowNodeResourceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations for a prompt that is defined inline
      class Inline
        getter value : AWS::BedrockAgent::PromptFlowNodeInlineConfiguration

        def initialize(@value : AWS::BedrockAgent::PromptFlowNodeInlineConfiguration)
        end

        include Readers
        override_variant_reader(as_inline, AWS::BedrockAgent::PromptFlowNodeInlineConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::PromptFlowNodeInlineConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Resource | Variants::Inline | Unknown

    define_variant_factories(
      {resource, Resource, AWS::BedrockAgent::PromptFlowNodeResourceConfiguration},
      {inline, Inline, AWS::BedrockAgent::PromptFlowNodeInlineConfiguration},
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
                 when "resource" then Variants::Resource.new(pull)
                 when "inline"   then Variants::Inline.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PromptFlowNodeSourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PromptFlowNodeSourceConfiguration",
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
              in Variants::Resource then "resource"
              in Variants::Inline   then "inline"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::PromptFlowNodeSourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::PromptFlowNodeSourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::PromptFlowNodeSourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::PromptFlowNodeSourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::PromptFlowNodeSourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains specifications for a generative AI resource with which to use the
  # prompt. For more information, see [Create a prompt using Prompt
  # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html).
  module PromptGenAiResource
    module Readers
      define_variant_readers(
        {as_agent, Variants::Agent, AWS::BedrockAgent::PromptAgentResource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies an Amazon Bedrock agent with which to use the prompt.
      class Agent
        getter value : AWS::BedrockAgent::PromptAgentResource

        def initialize(@value : AWS::BedrockAgent::PromptAgentResource)
        end

        include Readers
        override_variant_reader(as_agent, AWS::BedrockAgent::PromptAgentResource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::PromptAgentResource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Agent | Unknown

    define_variant_factories(
      {agent, Agent, AWS::BedrockAgent::PromptAgentResource},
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
                 when "agent" then Variants::Agent.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PromptGenAiResource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PromptGenAiResource",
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
              in Variants::Agent then "agent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::PromptGenAiResource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::PromptGenAiResource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::PromptGenAiResource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::PromptGenAiResource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::PromptGenAiResource.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains inference configurations for the prompt.
  module PromptInferenceConfiguration
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::BedrockAgent::PromptModelInferenceConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains inference configurations for a text prompt.
      class Text
        getter value : AWS::BedrockAgent::PromptModelInferenceConfiguration

        def initialize(@value : AWS::BedrockAgent::PromptModelInferenceConfiguration)
        end

        include Readers
        override_variant_reader(as_text, AWS::BedrockAgent::PromptModelInferenceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::PromptModelInferenceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Unknown

    define_variant_factories(
      {text, Text, AWS::BedrockAgent::PromptModelInferenceConfiguration},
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
            "PromptInferenceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PromptInferenceConfiguration",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::PromptInferenceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::PromptInferenceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::PromptInferenceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::PromptInferenceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::PromptInferenceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about a variable in the prompt.
  class PromptInputVariable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the variable.
    member name : ::String, "name"

    define_shape_methods
  end

  # Contains a key-value pair that defines a metadata tag and value to
  # attach to a prompt variant. For more information, see [Create a prompt
  # using Prompt
  # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html).
  class PromptMetadataEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of a metadata tag for a prompt variant.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of a metadata tag for a prompt variant.
    member value : ::String, "value", required: true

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

  # Contains inference configurations related to model inference for a
  # prompt. For more information, see [Inference
  # parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/inference-parameters.html).
  class PromptModelInferenceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls the randomness of the response. Choose a lower value for more
    # predictable outputs and a higher value for more surprising outputs.
    member temperature : ::Float32, "temperature", converter: AWS::JSON::Float32Converter

    # The percentage of most-likely candidates that the model considers for
    # the next token.
    member top_p : ::Float32, "topP", converter: AWS::JSON::Float32Converter

    # The maximum number of tokens to return in the response.
    member max_tokens : ::Int32, "maxTokens"

    # A list of strings that define sequences after which the model will
    # stop generating.
    member stop_sequences : ::Array(::String), "stopSequences"

    define_shape_methods
  end

  # Contains configurations to override prompts in different parts of an
  # agent sequence. For more information, see [Advanced
  # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
  class PromptOverrideConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains configurations to override a prompt template in one part of
    # an agent sequence. For more information, see [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    member prompt_configurations : ::Array(AWS::BedrockAgent::PromptConfiguration), "promptConfigurations", required: true

    # The ARN of the Lambda function to use when parsing the raw foundation
    # model output in parts of the agent sequence. If you specify this
    # field, at least one of the `promptConfigurations` must contain a
    # `parserMode` value that is set to `OVERRIDDEN`. For more information,
    # see [Parser Lambda function in Amazon Bedrock
    # Agents](https://docs.aws.amazon.com/bedrock/latest/userguide/lambda-parser.html).
    member override_lambda : ::String, "overrideLambda"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_configurations="
      io << "[REDACTED]"
      io << ", override_lambda="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::PromptState, PromptState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about a prompt in your Prompt management tool.
  #
  # This data type is used in the following API operations:
  #
  # - [ListPrompts
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ListPrompts.html#API_agent_ListPrompts_ResponseSyntax)
  class PromptSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the prompt.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the prompt.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the prompt or the prompt version (if
    # you specified a version in the request).
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the prompt that this summary applies to.
    member version : ::String, "version", required: true

    # **Required.**
    # The time at which the prompt was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the prompt was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the prompt.
    member description : ::String, "description"

    define_shape_methods
  end

  # Contains the message for a prompt. For more information, see [Construct
  # and store reusable prompts with Prompt management in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management.html).
  module PromptTemplateConfiguration
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, AWS::BedrockAgent::TextPromptTemplateConfiguration},
        {as_chat, Variants::Chat, AWS::BedrockAgent::ChatPromptTemplateConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configurations for the text in a message for a prompt.
      class Text
        getter value : AWS::BedrockAgent::TextPromptTemplateConfiguration

        def initialize(@value : AWS::BedrockAgent::TextPromptTemplateConfiguration)
        end

        include Readers
        override_variant_reader(as_text, AWS::BedrockAgent::TextPromptTemplateConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::TextPromptTemplateConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configurations to use the prompt in a conversational format.
      class Chat
        getter value : AWS::BedrockAgent::ChatPromptTemplateConfiguration

        def initialize(@value : AWS::BedrockAgent::ChatPromptTemplateConfiguration)
        end

        include Readers
        override_variant_reader(as_chat, AWS::BedrockAgent::ChatPromptTemplateConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::ChatPromptTemplateConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Chat | Unknown

    define_variant_factories(
      {text, Text, AWS::BedrockAgent::TextPromptTemplateConfiguration},
      {chat, Chat, AWS::BedrockAgent::ChatPromptTemplateConfiguration},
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
                 when "chat" then Variants::Chat.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PromptTemplateConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PromptTemplateConfiguration",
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
              in Variants::Chat then "chat"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::PromptTemplateConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::PromptTemplateConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::PromptTemplateConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::PromptTemplateConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::PromptTemplateConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::PromptTemplateType, PromptTemplateType,
    {Text, "TEXT", ""},
    {Chat, "CHAT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::PromptType, PromptType,
    {PreProcessing, "PRE_PROCESSING", ""},
    {Orchestration, "ORCHESTRATION", ""},
    {PostProcessing, "POST_PROCESSING", ""},
    {KnowledgeBaseResponseGeneration, "KNOWLEDGE_BASE_RESPONSE_GENERATION", ""},
    {MemorySummarization, "MEMORY_SUMMARIZATION", ""},
  )

  # Contains details about a variant of the prompt.
  class PromptVariant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the prompt variant.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of prompt template to use.
    member template_type : (AWS::BedrockAgent::PromptTemplateType | ::String), "templateType", converter: AWS::BedrockAgent::Converters::PromptTemplateType, required: true

    # **Required.**
    # Contains configurations for the prompt template.
    member template_configuration : AWS::BedrockAgent::PromptTemplateConfiguration::Type, "templateConfiguration", converter: AWS::BedrockAgent::PromptTemplateConfiguration, required: true

    # The unique identifier of the model or [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html)
    # with which to run inference on the prompt.
    member model_id : ::String, "modelId"

    # Contains inference configurations for the prompt variant.
    member inference_configuration : AWS::BedrockAgent::PromptInferenceConfiguration::Type, "inferenceConfiguration", converter: AWS::BedrockAgent::PromptInferenceConfiguration

    # An array of objects, each containing a key-value pair that defines a
    # metadata tag and value to attach to a prompt variant.
    member metadata : ::Array(AWS::BedrockAgent::PromptMetadataEntry), "metadata"

    # Contains model-specific inference configurations that aren't in the
    # `inferenceConfiguration` field. To see model-specific inference
    # parameters, see [Inference request parameters and response fields for
    # foundation
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member additional_model_request_fields : ::AWS::Document, "additionalModelRequestFields"

    # Specifies a generative AI resource with which to use the prompt.
    member gen_ai_resource : AWS::BedrockAgent::PromptGenAiResource::Type, "genAiResource", converter: AWS::BedrockAgent::PromptGenAiResource

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", template_type="
      io << "[REDACTED]"
      io << ", template_configuration="
      io << "[REDACTED]"
      io << ", model_id="
      io << "[REDACTED]"
      io << ", inference_configuration="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", additional_model_request_fields="
      io << "[REDACTED]"
      io << ", gen_ai_resource="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the knowledge base to attach the
    # resource policy to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The JSON-formatted resource policy to associate with the knowledge
    # base.
    member policy : ::String, "policy", required: true

    # The expected revision identifier of the resource policy. Use this to
    # prevent conflicts when multiple users update the same policy
    # concurrently. Specify the `revisionId` from the most recent
    # `GetResourcePolicy` or `PutResourcePolicy` response.
    member expected_revision_id : ::String, "expectedRevisionId"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the knowledge base that the resource policy was attached
    # to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The revision identifier of the resource policy. Use this value in the
    # `expectedRevisionId` field of a subsequent `PutResourcePolicy` or
    # `DeleteResourcePolicy` request.
    member revision_id : ::String, "revisionId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::QueryEngineType, QueryEngineType,
    {Redshift, "REDSHIFT", ""},
  )

  # Contains information about a column in the current table for the query
  # engine to consider.
  class QueryGenerationColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the column for which the other fields in this object
    # apply.
    member name : ::String, "name"

    # A description of the column that helps the query engine understand the
    # contents of the column.
    member description : ::String, "description"

    # Specifies whether to include or exclude the column during query
    # generation. If you specify `EXCLUDE`, the column will be ignored. If
    # you specify `INCLUDE`, all other columns in the table will be ignored.
    member inclusion : (AWS::BedrockAgent::IncludeExclude | ::String), "inclusion", converter: AWS::BedrockAgent::Converters::IncludeExclude

    define_shape_methods
  end

  # Contains configurations for query generation. For more information, see
  # [Build a knowledge base by connecting to a structured data
  # source](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-build-structured.html)
  # in the Amazon Bedrock User Guide..
  class QueryGenerationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time after which query generation will time out.
    member execution_timeout_seconds : ::Int32, "executionTimeoutSeconds"

    # Specifies configurations for context to use during query generation.
    member generation_context : AWS::BedrockAgent::QueryGenerationContext, "generationContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_timeout_seconds="
      @execution_timeout_seconds.inspect(io)
      io << ", generation_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # >Contains configurations for context to use during query generation.
  class QueryGenerationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of objects, each of which defines information about a table
    # in the database.
    member tables : ::Array(AWS::BedrockAgent::QueryGenerationTable), "tables"

    # An array of objects, each of which defines information about example
    # queries to help the query engine generate appropriate SQL queries.
    member curated_queries : ::Array(AWS::BedrockAgent::CuratedQuery), "curatedQueries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tables="
      io << "[REDACTED]"
      io << ", curated_queries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a table for the query engine to consider.
  class QueryGenerationTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the table for which the other fields in this object apply.
    member name : ::String, "name", required: true

    # A description of the table that helps the query engine understand the
    # contents of the table.
    member description : ::String, "description"

    # Specifies whether to include or exclude the table during query
    # generation. If you specify `EXCLUDE`, the table will be ignored. If
    # you specify `INCLUDE`, all other tables will be ignored.
    member inclusion : (AWS::BedrockAgent::IncludeExclude | ::String), "inclusion", converter: AWS::BedrockAgent::Converters::IncludeExclude

    # An array of objects, each of which defines information about a column
    # in the table.
    member columns : ::Array(AWS::BedrockAgent::QueryGenerationColumn), "columns"

    define_shape_methods
  end

  # Contains details about the storage configuration of the knowledge base
  # in Amazon RDS. For more information, see [Create a vector index in
  # Amazon
  # RDS](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-rds.html).
  class RdsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the vector store.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the secret that you created in
    # Secrets Manager that is linked to your Amazon RDS database.
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    # **Required.**
    # The name of your Amazon RDS database.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # The name of the table in the database.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # Contains the names of the fields to which to map information about the
    # vector store.
    member field_mapping : AWS::BedrockAgent::RdsFieldMapping, "fieldMapping", required: true

    define_shape_methods
  end

  # Contains the names of the fields to which to map information about the
  # vector store.
  class RdsFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the ID for each
    # entry.
    member primary_key_field : ::String, "primaryKeyField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the vector
    # embeddings for your data sources.
    member vector_field : ::String, "vectorField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the raw text from
    # your data. The text is split according to the chunking strategy you
    # choose.
    member text_field : ::String, "textField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores metadata about
    # the vector store.
    member metadata_field : ::String, "metadataField", required: true

    # Provide a name for the universal metadata field where Amazon Bedrock
    # will store any custom metadata from your data source.
    member custom_metadata_field : ::String, "customMetadataField"

    define_shape_methods
  end

  # Contains details about the storage configuration of the knowledge base
  # in Redis Enterprise Cloud. For more information, see [Create a vector
  # index in Redis Enterprise
  # Cloud](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-oss.html).
  class RedisEnterpriseCloudConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint URL of the Redis Enterprise Cloud database.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The name of the vector index.
    member vector_index_name : ::String, "vectorIndexName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the secret that you created in
    # Secrets Manager that is linked to your Redis Enterprise Cloud
    # database.
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    # **Required.**
    # Contains the names of the fields to which to map information about the
    # vector store.
    member field_mapping : AWS::BedrockAgent::RedisEnterpriseCloudFieldMapping, "fieldMapping", required: true

    define_shape_methods
  end

  # Contains the names of the fields to which to map information about the
  # vector store.
  class RedisEnterpriseCloudFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the vector
    # embeddings for your data sources.
    member vector_field : ::String, "vectorField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores the raw text from
    # your data. The text is split according to the chunking strategy you
    # choose.
    member text_field : ::String, "textField", required: true

    # **Required.**
    # The name of the field in which Amazon Bedrock stores metadata about
    # the vector store.
    member metadata_field : ::String, "metadataField", required: true

    define_shape_methods
  end

  # Contains configurations for an Amazon Redshift database. For more
  # information, see [Build a knowledge base by connecting to a structured
  # data
  # source](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-build-structured.html)
  # in the Amazon Bedrock User Guide.
  class RedshiftConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies configurations for Amazon Redshift database storage.
    member storage_configurations : ::Array(AWS::BedrockAgent::RedshiftQueryEngineStorageConfiguration), "storageConfigurations", required: true

    # **Required.**
    # Specifies configurations for an Amazon Redshift query engine.
    member query_engine_configuration : AWS::BedrockAgent::RedshiftQueryEngineConfiguration, "queryEngineConfiguration", required: true

    # Specifies configurations for generating queries.
    member query_generation_configuration : AWS::BedrockAgent::QueryGenerationConfiguration, "queryGenerationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " storage_configurations="
      @storage_configurations.inspect(io)
      io << ", query_engine_configuration="
      @query_engine_configuration.inspect(io)
      io << ", query_generation_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations for authentication to an Amazon Redshift
  # provisioned data warehouse. Specify the type of authentication to use in
  # the `type` field and include the corresponding field. If you specify IAM
  # authentication, you don't need to include another field.
  class RedshiftProvisionedAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of authentication to use.
    member type_ : (AWS::BedrockAgent::RedshiftProvisionedAuthType | ::String), "type", converter: AWS::BedrockAgent::Converters::RedshiftProvisionedAuthType, required: true

    # The database username for authentication to an Amazon Redshift
    # provisioned data warehouse.
    member database_user : ::String, "databaseUser"

    # The ARN of an Secrets Manager secret for authentication.
    member username_password_secret_arn : ::String, "usernamePasswordSecretArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RedshiftProvisionedAuthType, RedshiftProvisionedAuthType,
    {Iam, "IAM", ""},
    {UsernamePassword, "USERNAME_PASSWORD", ""},
    {Username, "USERNAME", ""},
  )

  # Contains configurations for a provisioned Amazon Redshift query engine.
  class RedshiftProvisionedConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Amazon Redshift cluster.
    member cluster_identifier : ::String, "clusterIdentifier", required: true

    # **Required.**
    # Specifies configurations for authentication to Amazon Redshift.
    member auth_configuration : AWS::BedrockAgent::RedshiftProvisionedAuthConfiguration, "authConfiguration", required: true

    define_shape_methods
  end

  # Contains configurations for storage in Glue Data Catalog.
  class RedshiftQueryEngineAwsDataCatalogStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of names of the tables to use.
    member table_names : ::Array(::String), "tableNames", required: true

    define_shape_methods
  end

  # Contains configurations for an Amazon Redshift query engine. Specify the
  # type of query engine in `type` and include the corresponding field. For
  # more information, see [Build a knowledge base by connecting to a
  # structured data
  # source](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-build-structured.html)
  # in the Amazon Bedrock User Guide.
  class RedshiftQueryEngineConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of query engine.
    member type_ : (AWS::BedrockAgent::RedshiftQueryEngineType | ::String), "type", converter: AWS::BedrockAgent::Converters::RedshiftQueryEngineType, required: true

    # Specifies configurations for a serverless Amazon Redshift query
    # engine.
    member serverless_configuration : AWS::BedrockAgent::RedshiftServerlessConfiguration, "serverlessConfiguration"

    # Specifies configurations for a provisioned Amazon Redshift query
    # engine.
    member provisioned_configuration : AWS::BedrockAgent::RedshiftProvisionedConfiguration, "provisionedConfiguration"

    define_shape_methods
  end

  # Contains configurations for storage in Amazon Redshift.
  class RedshiftQueryEngineRedshiftStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Redshift database.
    member database_name : ::String, "databaseName", required: true

    define_shape_methods
  end

  # Contains configurations for Amazon Redshift data storage. Specify the
  # data storage service to use in the `type` field and include the
  # corresponding field. For more information, see [Build a knowledge base
  # by connecting to a structured data
  # source](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-build-structured.html)
  # in the Amazon Bedrock User Guide.
  class RedshiftQueryEngineStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data storage service to use.
    member type_ : (AWS::BedrockAgent::RedshiftQueryEngineStorageType | ::String), "type", converter: AWS::BedrockAgent::Converters::RedshiftQueryEngineStorageType, required: true

    # Specifies configurations for storage in Glue Data Catalog.
    member aws_data_catalog_configuration : AWS::BedrockAgent::RedshiftQueryEngineAwsDataCatalogStorageConfiguration, "awsDataCatalogConfiguration"

    # Specifies configurations for storage in Amazon Redshift.
    member redshift_configuration : AWS::BedrockAgent::RedshiftQueryEngineRedshiftStorageConfiguration, "redshiftConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RedshiftQueryEngineStorageType, RedshiftQueryEngineStorageType,
    {Redshift, "REDSHIFT", ""},
    {AwsDataCatalog, "AWS_DATA_CATALOG", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RedshiftQueryEngineType, RedshiftQueryEngineType,
    {Serverless, "SERVERLESS", ""},
    {Provisioned, "PROVISIONED", ""},
  )

  # Specifies configurations for authentication to a Redshift Serverless.
  # Specify the type of authentication to use in the `type` field and
  # include the corresponding field. If you specify IAM authentication, you
  # don't need to include another field.
  class RedshiftServerlessAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of authentication to use.
    member type_ : (AWS::BedrockAgent::RedshiftServerlessAuthType | ::String), "type", converter: AWS::BedrockAgent::Converters::RedshiftServerlessAuthType, required: true

    # The ARN of an Secrets Manager secret for authentication.
    member username_password_secret_arn : ::String, "usernamePasswordSecretArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RedshiftServerlessAuthType, RedshiftServerlessAuthType,
    {Iam, "IAM", ""},
    {UsernamePassword, "USERNAME_PASSWORD", ""},
  )

  # Contains configurations for authentication to Amazon Redshift
  # Serverless.
  class RedshiftServerlessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Redshift workgroup.
    member workgroup_arn : ::String, "workgroupArn", required: true

    # **Required.**
    # Specifies configurations for authentication to an Amazon Redshift
    # provisioned data warehouse.
    member auth_configuration : AWS::BedrockAgent::RedshiftServerlessAuthConfiguration, "authConfiguration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RelayConversationHistory, RelayConversationHistory,
    {ToCollaborator, "TO_COLLABORATOR", ""},
    {Disabled, "DISABLED", ""},
  )

  # Whether the action requires user confirmation.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RequireConfirmation, RequireConfirmation,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RerankingMetadataSelectionMode, RerankingMetadataSelectionMode,
    {Selective, "SELECTIVE", ""},
    {All, "ALL", ""},
  )

  # Configures the metadata fields to include or exclude during the reranking
  # process when using selective mode.
  module RerankingMetadataSelectiveModeConfiguration
    module Readers
      define_variant_readers(
        {as_fields_to_include, Variants::FieldsToInclude, ::Array(AWS::BedrockAgent::FieldForReranking)},
        {as_fields_to_exclude, Variants::FieldsToExclude, ::Array(AWS::BedrockAgent::FieldForReranking)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies the metadata fields to include in the reranking process.
      class FieldsToInclude
        getter value : ::Array(AWS::BedrockAgent::FieldForReranking)

        def initialize(@value : ::Array(AWS::BedrockAgent::FieldForReranking))
        end

        include Readers
        override_variant_reader(as_fields_to_include, ::Array(AWS::BedrockAgent::FieldForReranking))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgent::FieldForReranking
          pull.read_array { arr << AWS::BedrockAgent::FieldForReranking.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the metadata fields to exclude from the reranking process.
      class FieldsToExclude
        getter value : ::Array(AWS::BedrockAgent::FieldForReranking)

        def initialize(@value : ::Array(AWS::BedrockAgent::FieldForReranking))
        end

        include Readers
        override_variant_reader(as_fields_to_exclude, ::Array(AWS::BedrockAgent::FieldForReranking))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgent::FieldForReranking
          pull.read_array { arr << AWS::BedrockAgent::FieldForReranking.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldsToInclude | Variants::FieldsToExclude | Unknown

    define_variant_factories(
      {fields_to_include, FieldsToInclude, ::Array(AWS::BedrockAgent::FieldForReranking)},
      {fields_to_exclude, FieldsToExclude, ::Array(AWS::BedrockAgent::FieldForReranking)},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::RerankingMetadataSelectiveModeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::RerankingMetadataSelectiveModeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::RerankingMetadataSelectiveModeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::RerankingMetadataSelectiveModeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::RerankingMetadataSelectiveModeConfiguration.to_json(__v, json) } }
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

  # The specified resource Amazon Resource Name (ARN) was not found. Check
  # the Amazon Resource Name (ARN) and try your request again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains configurations for a Retrieval node in a flow. This node
  # retrieves data from the Amazon S3 location that you specify and returns
  # it as the output.
  class RetrievalFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains configurations for the service to use for retrieving data to
    # return as the output from the node.
    member service_configuration : AWS::BedrockAgent::RetrievalFlowNodeServiceConfiguration::Type, "serviceConfiguration", converter: AWS::BedrockAgent::RetrievalFlowNodeServiceConfiguration, required: true

    define_shape_methods
  end

  # Contains configurations for the Amazon S3 location from which to
  # retrieve data to return as the output from the node.
  class RetrievalFlowNodeS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket from which to retrieve data.
    member bucket_name : ::String, "bucketName", default: "", required: true

    define_shape_methods
  end

  # Contains configurations for the service to use for retrieving data to
  # return as the output from the node.
  module RetrievalFlowNodeServiceConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::BedrockAgent::RetrievalFlowNodeS3Configuration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configurations for the Amazon S3 location from which to
      # retrieve data to return as the output from the node.
      class S3
        getter value : AWS::BedrockAgent::RetrievalFlowNodeS3Configuration

        def initialize(@value : AWS::BedrockAgent::RetrievalFlowNodeS3Configuration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::BedrockAgent::RetrievalFlowNodeS3Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::RetrievalFlowNodeS3Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::BedrockAgent::RetrievalFlowNodeS3Configuration},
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
            "RetrievalFlowNodeServiceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RetrievalFlowNodeServiceConfiguration",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::RetrievalFlowNodeServiceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::RetrievalFlowNodeServiceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::RetrievalFlowNodeServiceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::RetrievalFlowNodeServiceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::RetrievalFlowNodeServiceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # The instruction content, as a set of named fields. Every field is
  # optional; at least one must be present. Service-side validation enforces
  # per-field and aggregate size limits.
  class RetrievalInstructionContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # How to interpret and decompose the question, and what to prioritise
    # when searching.
    member retrieval_guidance : ::String, "retrievalGuidance"

    # Who the assistant is: identity, tone and language.
    member persona : ::String, "persona"

    # How the answer is structured, including how sources are cited.
    member answer_format : ::String, "answerFormat"

    # Whether and how to answer: how strongly an answer must be supported,
    # and what to do with questions outside scope.
    member answer_policy : ::String, "answerPolicy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_guidance="
      io << "[REDACTED]"
      io << ", persona="
      io << "[REDACTED]"
      io << ", answer_format="
      io << "[REDACTED]"
      io << ", answer_policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One reason the most recent create or update did not succeed. code drives
  # programmatic branching (fix the text, fix the configuration, or retry);
  # message carries the specific cause.
  class RetrievalInstructionFailureReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Stable, machine-readable classification by fault attribution. Valid
    # values:
    #
    # - CONTENT_REJECTED – The review rejected the named field's content;
    #   revise the text and resubmit.
    # - CLIENT_ERROR – The review could not run for a customer-side
    #   reason, for example the customer managed AWS KMS key could not be
    #   used; fix the configuration and resubmit.
    # - INTERNAL_ERROR – The review could not complete due to a service
    #   fault; retry the create or update.
    #
    # New values may be added over time; your client should tolerate values
    # it does not recognize and treat them as a failure.
    member code : (AWS::BedrockAgent::RetrievalInstructionFailureReasonCode | ::String), "code", converter: AWS::BedrockAgent::Converters::RetrievalInstructionFailureReasonCode, required: true

    # **Required.**
    # Human-readable explanation of the specific cause. Never contains the
    # customer's own text.
    member message : ::String, "message", required: true

    # The instruction field this entry is about. Present on review
    # rejections of a specific field; absent when the failure applies to the
    # whole review, because a client-side execution failure or a service
    # fault has no single field.
    member field_name : (AWS::BedrockAgent::RetrievalInstructionFieldName | ::String), "fieldName", converter: AWS::BedrockAgent::Converters::RetrievalInstructionFieldName

    define_shape_methods
  end

  # A machine-readable failure classification. See
  # RetrievalInstructionFailureReason.code for the value semantics.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RetrievalInstructionFailureReasonCode, RetrievalInstructionFailureReasonCode,
    {ContentRejected, "CONTENT_REJECTED", ""},
    {ClientError, "CLIENT_ERROR", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # Identifies one field of RetrievalInstructionContent:
  #
  # - RETRIEVAL_GUIDANCE – retrievalGuidance
  # - PERSONA – persona
  # - ANSWER_FORMAT – answerFormat
  # - ANSWER_POLICY – answerPolicy
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RetrievalInstructionFieldName, RetrievalInstructionFieldName,
    {RetrievalGuidance, "RETRIEVAL_GUIDANCE", ""},
    {Persona, "PERSONA", ""},
    {AnswerFormat, "ANSWER_FORMAT", ""},
    {AnswerPolicy, "ANSWER_POLICY", ""},
  )

  # The outcome or in-progress state of the most recent create or update of
  # a retrieval instruction. Delete is synchronous and has no representation
  # here. Independent of RetrievalInstructionStatus.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RetrievalInstructionLastTransitionStatus, RetrievalInstructionLastTransitionStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {CreateSuccessful, "CREATE_SUCCESSFUL", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateSuccessful, "UPDATE_SUCCESSFUL", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Specifies whether you can use a retrieval instruction. You can resolve
  # only an ACTIVE retrieval instruction at retrieval time. Monotone:
  # INACTIVE to ACTIVE once, never back.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::RetrievalInstructionStatus, RetrievalInstructionStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # A summary of a retrieval instruction, without the content.
  class RetrievalInstructionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the retrieval instruction.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", required: true

    # **Required.**
    # The ARN of the retrieval instruction.
    member retrieval_instruction_arn : ::String, "retrievalInstructionArn", required: true

    # **Required.**
    # The name of the retrieval instruction.
    member name : ::String, "name", required: true

    # **Required.**
    # Whether the instruction can be used. Only ACTIVE is resolvable at
    # retrieval time.
    member status : (AWS::BedrockAgent::RetrievalInstructionStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::RetrievalInstructionStatus, required: true

    # **Required.**
    # The outcome or in-progress state of the most recent create or update
    # of the retrieval instruction.
    member last_transition_status : (AWS::BedrockAgent::RetrievalInstructionLastTransitionStatus | ::String), "lastTransitionStatus", converter: AWS::BedrockAgent::Converters::RetrievalInstructionLastTransitionStatus, required: true

    # **Required.**
    # When you created the retrieval instruction.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the retrieval instruction was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the retrieval instruction.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_id="
      @retrieval_instruction_id.inspect(io)
      io << ", retrieval_instruction_arn="
      @retrieval_instruction_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", last_transition_status="
      @last_transition_status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of one numbered version of a retrieval instruction, without
  # the content.
  class RetrievalInstructionVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version number.
    member version : ::String, "version", required: true

    # **Required.**
    # When this version was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains information about the content to ingest into a knowledge base
  # connected to an Amazon S3 data source.
  class S3Content
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 location of the file containing the content to ingest.
    member s3_location : AWS::BedrockAgent::S3Location, "s3Location", required: true

    define_shape_methods
  end

  # The configuration information to connect to Amazon S3 as your data
  # source for self-managed knowledge bases. To configure this data source
  # for managed knowledge bases, use
  # [managedKnowledgeBaseConnectorConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_ManagedKnowledgeBaseConnectorConfiguration.html).
  class S3DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the S3 bucket that contains your
    # data.
    member bucket_arn : ::String, "bucketArn", required: true

    # A list of S3 prefixes to include certain files or content. For more
    # information, see [Organizing objects using
    # prefixes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-prefixes.html).
    member inclusion_prefixes : ::Array(::String), "inclusionPrefixes"

    # The account ID for the owner of the S3 bucket.
    member bucket_owner_account_id : ::String, "bucketOwnerAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bucket_arn="
      @bucket_arn.inspect(io)
      io << ", inclusion_prefixes="
      io << "[REDACTED]"
      io << ", bucket_owner_account_id="
      @bucket_owner_account_id.inspect(io)
      io << ">"
    end
  end

  # The identifier information for an Amazon S3 bucket.
  class S3Identifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the S3 bucket.
    member s3_bucket_name : ::String, "s3BucketName"

    # The S3 object key for the S3 resource.
    member s3_object_key : ::String, "s3ObjectKey"

    define_shape_methods
  end

  # An Amazon S3 location.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location's URI. For example, `s3://my-bucket/chunk-processor/`.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  # Contains the storage configuration of the knowledge base for S3 vectors.
  class S3VectorsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the S3 bucket where vector
    # embeddings are stored. This bucket contains the vector data used by
    # the knowledge base.
    member vector_bucket_arn : ::String, "vectorBucketArn"

    # The Amazon Resource Name (ARN) of the vector index used for the
    # knowledge base. This ARN identifies the specific vector index resource
    # within Amazon Bedrock.
    member index_arn : ::String, "indexArn"

    # The name of the vector index used for the knowledge base. This name
    # identifies the vector index within the Amazon Bedrock service.
    member index_name : ::String, "indexName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vector_bucket_arn="
      io << "[REDACTED]"
      io << ", index_arn="
      io << "[REDACTED]"
      io << ", index_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::SalesforceAuthType, SalesforceAuthType,
    {Oauth2ClientCredentials, "OAUTH2_CLIENT_CREDENTIALS", ""},
  )

  # The configuration of the Salesforce content. For example, configuring
  # specific types of Salesforce content.
  class SalesforceCrawlerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration of filtering the Salesforce content. For example,
    # configuring regular expression patterns to include or exclude certain
    # content.
    member filter_configuration : AWS::BedrockAgent::CrawlFilterConfiguration, "filterConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filter_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration information to connect to Salesforce as your data
  # source.
  class SalesforceDataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint information to connect to your Salesforce data source.
    member source_configuration : AWS::BedrockAgent::SalesforceSourceConfiguration, "sourceConfiguration", required: true

    # The configuration of the Salesforce content. For example, configuring
    # specific types of Salesforce content.
    member crawler_configuration : AWS::BedrockAgent::SalesforceCrawlerConfiguration, "crawlerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_configuration="
      @source_configuration.inspect(io)
      io << ", crawler_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The endpoint information to connect to your Salesforce data source.
  class SalesforceSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Salesforce host URL or instance URL.
    member host_url : ::String, "hostUrl", required: true

    # **Required.**
    # The supported authentication type to authenticate and connect to your
    # Salesforce instance.
    member auth_type : (AWS::BedrockAgent::SalesforceAuthType | ::String), "authType", converter: AWS::BedrockAgent::Converters::SalesforceAuthType, required: true

    # **Required.**
    # The Amazon Resource Name of an Secrets Manager secret that stores your
    # authentication credentials for your Salesforce instance URL. For more
    # information on the key-value pairs that must be included in your
    # secret, depending on your authentication type, see [Salesforce
    # connection
    # configuration](https://docs.aws.amazon.com/bedrock/latest/userguide/salesforce-data-source-connector.html#configuration-salesforce-connector).
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    define_shape_methods
  end

  # Specifies whether a custom metadata field is searchable. The knowledge
  # base matches query text against the values of searchable fields.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::SearchableStatus, SearchableStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The seed or starting point URL. You should be authorized to crawl the
  # URL.
  class SeedUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A seed or starting point URL.
    member url : ::String, "url"

    define_shape_methods
  end

  # Settings for semantic document chunking for a data source. Semantic
  # chunking splits a document into into smaller documents based on groups
  # of similar content derived from the text with natural language
  # processing.
  #
  # With semantic chunking, each sentence is compared to the next to
  # determine how similar they are. You specify a threshold in the form of a
  # percentile, where adjacent sentences that are less similar than that
  # percentage of sentence pairs are divided into separate chunks. For
  # example, if you set the threshold to 90, then the 10 percent of sentence
  # pairs that are least similar are split. So if you have 101 sentences,
  # 100 sentence pairs are compared, and the 10 with the least similarity
  # are split, creating 11 chunks. These chunks are further split if they
  # exceed the max token size.
  #
  # You must also specify a buffer size, which determines whether sentences
  # are compared in isolation, or within a moving context window that
  # includes the previous and following sentence. For example, if you set
  # the buffer size to `1`, the embedding for sentence 10 is derived from
  # sentences 9, 10, and 11 combined.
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

  # Contains the configuration for server-side encryption for your managed
  # knowledge base.
  class ServerSideEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # resource.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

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

  # Configuration for SESSION_SUMMARY memory type enabled for the agent.
  class SessionSummaryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of recent session summaries to include in the agent's
    # prompt context.
    member max_recent_sessions : ::Int32, "maxRecentSessions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::SharePointAuthType, SharePointAuthType,
    {Oauth2ClientCredentials, "OAUTH2_CLIENT_CREDENTIALS", ""},
    {Oauth2SharepointAppOnlyClientCredentials, "OAUTH2_SHAREPOINT_APP_ONLY_CLIENT_CREDENTIALS", ""},
  )

  # The configuration of the SharePoint content. For example, configuring
  # specific types of SharePoint content.
  class SharePointCrawlerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration of filtering the SharePoint content. For example,
    # configuring regular expression patterns to include or exclude certain
    # content.
    member filter_configuration : AWS::BedrockAgent::CrawlFilterConfiguration, "filterConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filter_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration information to connect to SharePoint as your data
  # source for self-managed knowledge bases.
  class SharePointDataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint information to connect to your SharePoint data source.
    member source_configuration : AWS::BedrockAgent::SharePointSourceConfiguration, "sourceConfiguration", required: true

    # The configuration of the SharePoint content. For example, configuring
    # specific types of SharePoint content.
    member crawler_configuration : AWS::BedrockAgent::SharePointCrawlerConfiguration, "crawlerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_configuration="
      @source_configuration.inspect(io)
      io << ", crawler_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::SharePointHostType, SharePointHostType,
    {Online, "ONLINE", ""},
  )

  # The endpoint information to connect to your SharePoint data source.
  class SharePointSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain of your SharePoint instance or site URL/URLs.
    member domain : ::String, "domain", required: true

    # **Required.**
    # A list of one or more SharePoint site URLs.
    member site_urls : ::Array(::String), "siteUrls", required: true

    # **Required.**
    # The supported host type, whether online/cloud or server/on-premises.
    member host_type : (AWS::BedrockAgent::SharePointHostType | ::String), "hostType", converter: AWS::BedrockAgent::Converters::SharePointHostType, required: true

    # **Required.**
    # The supported authentication type to authenticate and connect to your
    # SharePoint site/sites.
    member auth_type : (AWS::BedrockAgent::SharePointAuthType | ::String), "authType", converter: AWS::BedrockAgent::Converters::SharePointAuthType, required: true

    # **Required.**
    # The Amazon Resource Name of an Secrets Manager secret that stores your
    # authentication credentials for your SharePoint site/sites. For more
    # information on the key-value pairs that must be included in your
    # secret, depending on your authentication type, see [SharePoint
    # connection
    # configuration](https://docs.aws.amazon.com/bedrock/latest/userguide/sharepoint-data-source-connector.html#configuration-sharepoint-connector).
    member credentials_secret_arn : ::String, "credentialsSecretArn", required: true

    # The identifier of your Microsoft 365 tenant.
    member tenant_id : ::String, "tenantId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Defines a specific tool that the model must request. No text is
  # generated but the results of tool use are sent back to the model to help
  # generate a response. For more information, see [Use a tool to complete
  # an Amazon Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
  class SpecificToolChoice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tool.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Contains configurations for a knowledge base connected to an SQL
  # database. Specify the SQL database type in the `type` field and include
  # the corresponding field. For more information, see [Build a knowledge
  # base by connecting to a structured data
  # source](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-build-structured.html)
  # in the Amazon Bedrock User Guide.
  class SqlKnowledgeBaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of SQL database to connect to the knowledge base.
    member type_ : (AWS::BedrockAgent::QueryEngineType | ::String), "type", converter: AWS::BedrockAgent::Converters::QueryEngineType, required: true

    # Specifies configurations for a knowledge base connected to an Amazon
    # Redshift database.
    member redshift_configuration : AWS::BedrockAgent::RedshiftConfiguration, "redshiftConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", redshift_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base for the data ingestion
    # job.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source you want to ingest into your
    # knowledge base.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # A unique, case-sensitive identifier to ensure that the API request
    # completes no more than one time. If this token matches a previous
    # request, Amazon Bedrock ignores the request, but does not return an
    # error. For more information, see [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html).
    member client_token : ::String, "clientToken"

    # A description of the data ingestion job.
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the data ingestion job.
    member ingestion_job : AWS::BedrockAgent::IngestionJob, "ingestionJob", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::StepType, StepType,
    {PostChunking, "POST_CHUNKING", ""},
  )

  class StopIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base for the data ingestion job
    # you want to stop.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source for the data ingestion job
    # you want to stop.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The unique identifier of the data ingestion job you want to stop.
    member ingestion_job_id : ::String, "ingestionJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionJobId"}

    define_shape_methods
  end

  class StopIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the stopped data ingestion job.
    member ingestion_job : AWS::BedrockAgent::IngestionJob, "ingestionJob", required: true

    define_shape_methods
  end

  # Contains the storage configuration of the knowledge base.
  class StorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The vector store service in which the knowledge base is stored.
    member type_ : (AWS::BedrockAgent::KnowledgeBaseStorageType | ::String), "type", converter: AWS::BedrockAgent::Converters::KnowledgeBaseStorageType, required: true

    # Contains the storage configuration of the knowledge base in Amazon
    # OpenSearch Service.
    member opensearch_serverless_configuration : AWS::BedrockAgent::OpenSearchServerlessConfiguration, "opensearchServerlessConfiguration"

    # Contains details about the storage configuration of the knowledge base
    # in OpenSearch Managed Cluster. For more information, see [Create a
    # vector index in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-osm.html).
    member opensearch_managed_cluster_configuration : AWS::BedrockAgent::OpenSearchManagedClusterConfiguration, "opensearchManagedClusterConfiguration"

    # Contains the storage configuration of the knowledge base in Pinecone.
    member pinecone_configuration : AWS::BedrockAgent::PineconeConfiguration, "pineconeConfiguration"

    # Contains the storage configuration of the knowledge base in Redis
    # Enterprise Cloud.
    member redis_enterprise_cloud_configuration : AWS::BedrockAgent::RedisEnterpriseCloudConfiguration, "redisEnterpriseCloudConfiguration"

    # Contains details about the storage configuration of the knowledge base
    # in Amazon RDS. For more information, see [Create a vector index in
    # Amazon
    # RDS](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-rds.html).
    member rds_configuration : AWS::BedrockAgent::RdsConfiguration, "rdsConfiguration"

    # Contains the storage configuration of the knowledge base in MongoDB
    # Atlas.
    member mongo_db_atlas_configuration : AWS::BedrockAgent::MongoDbAtlasConfiguration, "mongoDbAtlasConfiguration"

    # Contains details about the Neptune Analytics configuration of the
    # knowledge base in Amazon Neptune. For more information, see [Create a
    # vector index in Amazon Neptune
    # Analytics.](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-setup-neptune.html).
    member neptune_analytics_configuration : AWS::BedrockAgent::NeptuneAnalyticsConfiguration, "neptuneAnalyticsConfiguration"

    # The configuration settings for storing knowledge base data using S3
    # vectors. This includes vector index information and S3 bucket details
    # for vector storage.
    member s3_vectors_configuration : AWS::BedrockAgent::S3VectorsConfiguration, "s3VectorsConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", opensearch_serverless_configuration="
      @opensearch_serverless_configuration.inspect(io)
      io << ", opensearch_managed_cluster_configuration="
      io << "[REDACTED]"
      io << ", pinecone_configuration="
      @pinecone_configuration.inspect(io)
      io << ", redis_enterprise_cloud_configuration="
      @redis_enterprise_cloud_configuration.inspect(io)
      io << ", rds_configuration="
      @rds_configuration.inspect(io)
      io << ", mongo_db_atlas_configuration="
      @mongo_db_atlas_configuration.inspect(io)
      io << ", neptune_analytics_configuration="
      io << "[REDACTED]"
      io << ", s3_vectors_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations for a Storage node in a flow. This node stores
  # the input in an Amazon S3 location that you specify.
  class StorageFlowNodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains configurations for the service to use for storing the input
    # into the node.
    member service_configuration : AWS::BedrockAgent::StorageFlowNodeServiceConfiguration::Type, "serviceConfiguration", converter: AWS::BedrockAgent::StorageFlowNodeServiceConfiguration, required: true

    define_shape_methods
  end

  # Contains configurations for the Amazon S3 location in which to store the
  # input into the node.
  class StorageFlowNodeS3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket in which to store the input into the
    # node.
    member bucket_name : ::String, "bucketName", default: "", required: true

    define_shape_methods
  end

  # Contains configurations for the service to use for storing the input into
  # the node.
  module StorageFlowNodeServiceConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::BedrockAgent::StorageFlowNodeS3Configuration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configurations for the Amazon S3 location in which to store
      # the input into the node.
      class S3
        getter value : AWS::BedrockAgent::StorageFlowNodeS3Configuration

        def initialize(@value : AWS::BedrockAgent::StorageFlowNodeS3Configuration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::BedrockAgent::StorageFlowNodeS3Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::StorageFlowNodeS3Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::BedrockAgent::StorageFlowNodeS3Configuration},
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
            "StorageFlowNodeServiceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "StorageFlowNodeServiceConfiguration",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::StorageFlowNodeServiceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::StorageFlowNodeServiceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::StorageFlowNodeServiceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::StorageFlowNodeServiceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::StorageFlowNodeServiceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies configurations for the storage location of multimedia content
  # (images, audio, and video) extracted from multimodal documents in your
  # data source. This content can be retrieved and returned to the end user
  # with timestamp references for audio and video segments.
  class SupplementalDataStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of objects specifying storage locations for multimedia content
    # (images, audio, and video) extracted from multimodal documents in your
    # data source.
    member storage_locations : ::Array(AWS::BedrockAgent::SupplementalDataStorageLocation), "storageLocations", required: true

    define_shape_methods
  end

  # Contains information about a storage location for multimedia content
  # (images, audio, and video) extracted from multimodal documents in your
  # data source.
  class SupplementalDataStorageLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the storage service used for this location.
    member type_ : (AWS::BedrockAgent::SupplementalDataStorageLocationType | ::String), "type", converter: AWS::BedrockAgent::Converters::SupplementalDataStorageLocationType, required: true

    # Contains information about the Amazon S3 location for the extracted
    # multimedia content.
    member s3_location : AWS::BedrockAgent::S3Location, "s3Location"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::SupplementalDataStorageLocationType, SupplementalDataStorageLocationType,
    {S3, "S3", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::SupportedLanguages, SupportedLanguages,
    {Python3, "Python_3", ""},
  )

  # The recurring schedule on which a managed knowledge base connector
  # automatically syncs its data source. Specify exactly one of `daily`,
  # `weekly`, or `monthly`.
  module SyncSchedule
    module Readers
      define_variant_readers(
        {as_daily, Variants::Daily, AWS::BedrockAgent::DailySchedule},
        {as_weekly, Variants::Weekly, AWS::BedrockAgent::WeeklySchedule},
        {as_monthly, Variants::Monthly, AWS::BedrockAgent::MonthlySchedule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A daily sync that runs once a day at a system-chosen off-peak time.
      # The run time is not configurable.
      class Daily
        getter value : AWS::BedrockAgent::DailySchedule

        def initialize(@value : AWS::BedrockAgent::DailySchedule)
        end

        include Readers
        override_variant_reader(as_daily, AWS::BedrockAgent::DailySchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::DailySchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A weekly sync that runs once a week on the specified day of the week.
      class Weekly
        getter value : AWS::BedrockAgent::WeeklySchedule

        def initialize(@value : AWS::BedrockAgent::WeeklySchedule)
        end

        include Readers
        override_variant_reader(as_weekly, AWS::BedrockAgent::WeeklySchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::WeeklySchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A monthly sync that runs once a month on the specified day of the
      # month.
      class Monthly
        getter value : AWS::BedrockAgent::MonthlySchedule

        def initialize(@value : AWS::BedrockAgent::MonthlySchedule)
        end

        include Readers
        override_variant_reader(as_monthly, AWS::BedrockAgent::MonthlySchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::MonthlySchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Daily | Variants::Weekly | Variants::Monthly | Unknown

    define_variant_factories(
      {daily, Daily, AWS::BedrockAgent::DailySchedule},
      {weekly, Weekly, AWS::BedrockAgent::WeeklySchedule},
      {monthly, Monthly, AWS::BedrockAgent::MonthlySchedule},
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
                 when "daily"   then Variants::Daily.new(pull)
                 when "weekly"  then Variants::Weekly.new(pull)
                 when "monthly" then Variants::Monthly.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SyncSchedule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SyncSchedule",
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
              in Variants::Daily   then "daily"
              in Variants::Weekly  then "weekly"
              in Variants::Monthly then "monthly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::SyncSchedule::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::SyncSchedule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::SyncSchedule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::SyncSchedule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::SyncSchedule.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains a system prompt to provide context to the model or to describe
  # how it should behave. For more information, see [Create a prompt using
  # Prompt
  # management](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-create.html).
  module SystemContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_cache_point, Variants::CachePoint, AWS::BedrockAgent::CachePointBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text in the system prompt.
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

      # Creates a cache checkpoint within a tool designation
      class CachePoint
        getter value : AWS::BedrockAgent::CachePointBlock

        def initialize(@value : AWS::BedrockAgent::CachePointBlock)
        end

        include Readers
        override_variant_reader(as_cache_point, AWS::BedrockAgent::CachePointBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::CachePointBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::CachePoint | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {cache_point, CachePoint, AWS::BedrockAgent::CachePointBlock},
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
                 when "cachePoint" then Variants::CachePoint.new(pull)
                 else                   Unknown.new(pull)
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
              in Variants::Text       then "text"
              in Variants::CachePoint then "cachePoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::SystemContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::SystemContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::SystemContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::SystemContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::SystemContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # An object containing key-value pairs that define the tags to attach to
    # the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about content defined inline in text.
  class TextContentDoc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text of the content.
    member data : ::String, "data", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations for a text prompt template. To include a
  # variable, enclose a word in double curly braces as in `{{variable}}`.
  class TextPromptTemplateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The message for the prompt.
    member text : ::String, "text", required: true

    # A cache checkpoint within a template configuration.
    member cache_point : AWS::BedrockAgent::CachePointBlock, "cachePoint"

    # An array of the variables in the prompt template.
    member input_variables : ::Array(AWS::BedrockAgent::PromptInputVariable), "inputVariables"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", cache_point="
      io << "[REDACTED]"
      io << ", input_variables="
      io << "[REDACTED]"
      io << ">"
    end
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

  # Contains configurations for a tool that a model can use when generating a
  # response. For more information, see [Use a tool to complete an Amazon
  # Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
  module Tool
    module Readers
      define_variant_readers(
        {as_tool_spec, Variants::ToolSpec, AWS::BedrockAgent::ToolSpecification},
        {as_cache_point, Variants::CachePoint, AWS::BedrockAgent::CachePointBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The specification for the tool.
      class ToolSpec
        getter value : AWS::BedrockAgent::ToolSpecification

        def initialize(@value : AWS::BedrockAgent::ToolSpecification)
        end

        include Readers
        override_variant_reader(as_tool_spec, AWS::BedrockAgent::ToolSpecification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::ToolSpecification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Creates a cache checkpoint within a tool designation
      class CachePoint
        getter value : AWS::BedrockAgent::CachePointBlock

        def initialize(@value : AWS::BedrockAgent::CachePointBlock)
        end

        include Readers
        override_variant_reader(as_cache_point, AWS::BedrockAgent::CachePointBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::CachePointBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ToolSpec | Variants::CachePoint | Unknown

    define_variant_factories(
      {tool_spec, ToolSpec, AWS::BedrockAgent::ToolSpecification},
      {cache_point, CachePoint, AWS::BedrockAgent::CachePointBlock},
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
              in Variants::CachePoint then "cachePoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::Tool::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::Tool.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::Tool.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::Tool.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::Tool.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines which tools the model should request when invoked. For more
  # information, see [Use a tool to complete an Amazon Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
  module ToolChoice
    module Readers
      define_variant_readers(
        {as_auto, Variants::Auto, AWS::BedrockAgent::AutoToolChoice},
        {as_any, Variants::Any, AWS::BedrockAgent::AnyToolChoice},
        {as_tool, Variants::Tool, AWS::BedrockAgent::SpecificToolChoice},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Defines tools. The model automatically decides whether to call a tool
      # or to generate text instead.
      class Auto
        getter value : AWS::BedrockAgent::AutoToolChoice

        def initialize(@value : AWS::BedrockAgent::AutoToolChoice)
        end

        include Readers
        override_variant_reader(as_auto, AWS::BedrockAgent::AutoToolChoice)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::AutoToolChoice.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Defines tools, at least one of which must be requested by the model.
      # No text is generated but the results of tool use are sent back to the
      # model to help generate a response.
      class Any
        getter value : AWS::BedrockAgent::AnyToolChoice

        def initialize(@value : AWS::BedrockAgent::AnyToolChoice)
        end

        include Readers
        override_variant_reader(as_any, AWS::BedrockAgent::AnyToolChoice)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::AnyToolChoice.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Defines a specific tool that the model must request. No text is
      # generated but the results of tool use are sent back to the model to
      # help generate a response.
      class Tool
        getter value : AWS::BedrockAgent::SpecificToolChoice

        def initialize(@value : AWS::BedrockAgent::SpecificToolChoice)
        end

        include Readers
        override_variant_reader(as_tool, AWS::BedrockAgent::SpecificToolChoice)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgent::SpecificToolChoice.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Auto | Variants::Any | Variants::Tool | Unknown

    define_variant_factories(
      {auto, Auto, AWS::BedrockAgent::AutoToolChoice},
      {any, Any, AWS::BedrockAgent::AnyToolChoice},
      {tool, Tool, AWS::BedrockAgent::SpecificToolChoice},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::ToolChoice::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::ToolChoice.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::ToolChoice.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::ToolChoice.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::ToolChoice.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration information for the tools that the model can use when
  # generating a response. For more information, see [Use a tool to complete
  # an Amazon Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
  class ToolConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of tools to pass to a model.
    member tools : ::Array(AWS::BedrockAgent::Tool::Type), "tools", converter: AWS::BedrockAgent::Tool::JSONArrayConverter, required: true

    # Defines which tools the model should request when invoked.
    member tool_choice : AWS::BedrockAgent::ToolChoice::Type, "toolChoice", converter: AWS::BedrockAgent::ToolChoice

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tools="
      io << "[REDACTED]"
      io << ", tool_choice="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input schema for the tool. For more information, see [Use a tool to
  # complete an Amazon Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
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
      # A JSON object defining the input schema for the tool.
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::ToolInputSchema::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::ToolInputSchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::ToolInputSchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::ToolInputSchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::ToolInputSchema.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains a specification for a tool. For more information, see [Use a
  # tool to complete an Amazon Bedrock model
  # response](https://docs.aws.amazon.com/bedrock/latest/userguide/tool-use.html).
  class ToolSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tool.
    member name : ::String, "name", required: true

    # **Required.**
    # The input schema for the tool.
    member input_schema : AWS::BedrockAgent::ToolInputSchema::Type, "inputSchema", converter: AWS::BedrockAgent::ToolInputSchema, required: true

    # The description of the tool.
    member description : ::String, "description"

    # Whether the tool schema is strictly enforced.
    member strict : ::Bool, "strict"

    define_shape_methods
  end

  # A custom processing step for documents moving through a data source
  # ingestion pipeline. To process documents after they have been converted
  # into chunks, set the step to apply to `POST_CHUNKING`.
  class Transformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A Lambda function that processes documents.
    member transformation_function : AWS::BedrockAgent::TransformationFunction, "transformationFunction", required: true

    # **Required.**
    # When the service applies the transformation.
    member step_to_apply : (AWS::BedrockAgent::StepType | ::String), "stepToApply", converter: AWS::BedrockAgent::Converters::StepType, required: true

    define_shape_methods
  end

  # A Lambda function that processes documents.
  class TransformationFunction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Lambda function.
    member transformation_lambda_configuration : AWS::BedrockAgent::TransformationLambdaConfiguration, "transformationLambdaConfiguration", required: true

    define_shape_methods
  end

  # A Lambda function that processes documents.
  class TransformationLambdaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The function's ARN identifier.
    member lambda_arn : ::String, "lambdaArn", required: true

    define_shape_methods
  end

  # An identity source that you want a knowledge base to trust for
  # identity-enhanced sessions. Specify exactly one of `identityStoreArn` or
  # `identityProviderArn`.
  module TrustedIdentitySource
    module Readers
      define_variant_readers(
        {as_identity_store_arn, Variants::IdentityStoreArn, ::String},
        {as_identity_provider_arn, Variants::IdentityProviderArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon Resource Name (ARN) of an AWS IAM Identity Center identity
      # store. The knowledge base trusts sessions whose user comes from this
      # identity store.
      class IdentityStoreArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_identity_store_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Resource Name (ARN) of an AWS Identity and Access
      # Management (IAM) Security Assertion Markup Language (SAML) or OpenID
      # Connect (OIDC) identity provider. The knowledge base trusts sessions
      # that are federated through this identity provider.
      class IdentityProviderArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_identity_provider_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdentityStoreArn | Variants::IdentityProviderArn | Unknown

    define_variant_factories(
      {identity_store_arn, IdentityStoreArn, ::String},
      {identity_provider_arn, IdentityProviderArn, ::String},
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
                 when "identityStoreArn"    then Variants::IdentityStoreArn.new(pull)
                 when "identityProviderArn" then Variants::IdentityProviderArn.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TrustedIdentitySource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TrustedIdentitySource",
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
              in Variants::IdentityStoreArn    then "identityStoreArn"
              in Variants::IdentityProviderArn then "identityProviderArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgent::TrustedIdentitySource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgent::TrustedIdentitySource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgent::TrustedIdentitySource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgent::TrustedIdentitySource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgent::TrustedIdentitySource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::Type, Type,
    {String, "string", ""},
    {Number, "number", ""},
    {Integer, "integer", ""},
    {Boolean, "boolean", ""},
    {Array, "array", ""},
  )

  # Details about an unfulfilled node input with no valid connections.
  class UnfulfilledNodeInputFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node containing the unfulfilled input.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the unfulfilled input. An input is unfulfilled if there
    # are no data connections to it.
    member input : ::String, "input", required: true

    define_shape_methods
  end

  # Details about an unknown condition for a connection.
  class UnknownConnectionConditionFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection with the unknown condition.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # Details about an unknown source node for a connection.
  class UnknownConnectionSourceFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection with the unknown source.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # Details about an unknown source output for a connection.
  class UnknownConnectionSourceOutputFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection with the unknown source output.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # Details about an unknown target node for a connection.
  class UnknownConnectionTargetFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection with the unknown target.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # Details about an unknown target input for a connection.
  class UnknownConnectionTargetInputFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection with the unknown target input.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # Details about an unknown input for a node.
  class UnknownNodeInputFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the unknown input.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the node with the unknown input.
    member input : ::String, "input", required: true

    define_shape_methods
  end

  # Details about an unknown output for a node.
  class UnknownNodeOutputFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node with the unknown output.
    member node : ::String, "node", required: true

    # **Required.**
    # The name of the unknown output.
    member output : ::String, "output", required: true

    define_shape_methods
  end

  # Details about an unreachable node in the flow. A node is unreachable
  # when there are no paths to it from any starting node.
  class UnreachableNodeFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the unreachable node.
    member node : ::String, "node", required: true

    define_shape_methods
  end

  # Details about unsatisfied conditions for a connection. A condition is
  # unsatisfied if it can never be true, for example two branches of
  # condition node cannot be simultaneously true.
  class UnsatisfiedConnectionConditionsFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connection with unsatisfied conditions.
    member connection : ::String, "connection", required: true

    define_shape_methods
  end

  # Details about an unspecified validation that doesn't fit other
  # categories.
  class UnspecifiedFlowValidationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which to remove
    # tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAgentActionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent for which to update the action
    # group.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The unique identifier of the agent version for which to update the
    # action group.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The unique identifier of the action group.
    member action_group_id : ::String, "actionGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "actionGroupId"}

    # **Required.**
    # Specifies a new name for the action group.
    member action_group_name : ::String, "actionGroupName", required: true

    # Specifies a new name for the action group.
    member description : ::String, "description"

    # Update the built-in or computer use action for this action group. If
    # you specify a value, you must leave the `description`, `apiSchema`,
    # and `actionGroupExecutor` fields empty for this action group.
    #
    # - To allow your agent to request the user for additional information
    #   when trying to complete a task, set this field to
    #   `AMAZON.UserInput`.
    # - To allow your agent to generate, run, and troubleshoot code when
    #   trying to complete a task, set this field to
    #   `AMAZON.CodeInterpreter`.
    # - To allow your agent to use an Anthropic computer use tool, specify
    #   one of the following values. Computer use is a new Anthropic Claude
    #   model capability (in beta) available with Anthropic Claude 3.7
    #   Sonnet and Claude 3.5 Sonnet v2 only. When operating computer use
    #   functionality, we recommend taking additional security precautions,
    #   such as executing computer actions in virtual environments with
    #   restricted data access and limited internet connectivity. For more
    #   information, see [Configure an Amazon Bedrock Agent to complete
    #   tasks with computer use
    #   tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-computer-use.html).
    #   `ANTHROPIC.Computer` - Gives the agent permission to use the mouse
    #   and keyboard and take screenshots.
    # - `ANTHROPIC.TextEditor` - Gives the agent permission to view, create
    #   and edit files.
    # - `ANTHROPIC.Bash` - Gives the agent permission to run commands in a
    #   bash shell.
    #
    # During orchestration, if your agent determines that it needs to invoke
    # an API in an action group, but doesn't have enough information to
    # complete the API request, it will invoke this action group instead and
    # return an
    # [Observation](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Observation.html)
    # reprompting the user for more information.
    member parent_action_group_signature : (AWS::BedrockAgent::ActionGroupSignature | ::String), "parentActionGroupSignature", converter: AWS::BedrockAgent::Converters::ActionGroupSignature

    # The configuration settings for a computer use action.
    #
    # **Important:**
    #
    # Computer use is a new Anthropic Claude model capability (in beta)
    # available with Claude 3.7 Sonnet and Claude 3.5 Sonnet v2 only. For
    # more information, see [Configure an Amazon Bedrock Agent to complete
    # tasks with computer use
    # tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-computer-use.html).
    member parent_action_group_signature_params : ::Hash(::String, ::String), "parentActionGroupSignatureParams"

    # The Amazon Resource Name (ARN) of the Lambda function containing the
    # business logic that is carried out upon invoking the action.
    member action_group_executor : AWS::BedrockAgent::ActionGroupExecutor::Type, "actionGroupExecutor", converter: AWS::BedrockAgent::ActionGroupExecutor

    # Specifies whether the action group is available for the agent to
    # invoke or not when sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member action_group_state : (AWS::BedrockAgent::ActionGroupState | ::String), "actionGroupState", converter: AWS::BedrockAgent::Converters::ActionGroupState

    # Contains either details about the S3 object containing the OpenAPI
    # schema for the action group or the JSON or YAML-formatted payload
    # defining the schema. For more information, see [Action group OpenAPI
    # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
    member api_schema : AWS::BedrockAgent::APISchema::Type, "apiSchema", converter: AWS::BedrockAgent::APISchema

    # Contains details about the function schema for the action group or the
    # JSON or YAML-formatted payload defining the schema.
    member function_schema : AWS::BedrockAgent::FunctionSchema::Type, "functionSchema", converter: AWS::BedrockAgent::FunctionSchema

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", action_group_id="
      @action_group_id.inspect(io)
      io << ", action_group_name="
      @action_group_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", parent_action_group_signature="
      @parent_action_group_signature.inspect(io)
      io << ", parent_action_group_signature_params="
      @parent_action_group_signature_params.inspect(io)
      io << ", action_group_executor="
      @action_group_executor.inspect(io)
      io << ", action_group_state="
      @action_group_state.inspect(io)
      io << ", api_schema="
      io << "[REDACTED]"
      io << ", function_schema="
      @function_schema.inspect(io)
      io << ">"
    end
  end

  class UpdateAgentActionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the action group that was updated.
    member agent_action_group : AWS::BedrockAgent::AgentActionGroup, "agentActionGroup", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_action_group="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAgentAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The unique identifier of the alias.
    member agent_alias_id : ::String, "agentAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentAliasId"}

    # **Required.**
    # Specifies a new name for the alias.
    member agent_alias_name : ::String, "agentAliasName", required: true

    # Specifies a new description for the alias.
    member description : ::String, "description"

    # Contains details about the routing configuration of the alias.
    member routing_configuration : ::Array(AWS::BedrockAgent::AgentAliasRoutingConfigurationListItem), "routingConfiguration"

    # The invocation state for the agent alias. To pause the agent alias,
    # set the value to `REJECT_INVOCATIONS`. To start the agent alias
    # running again, set the value to `ACCEPT_INVOCATIONS`. Use the
    # `GetAgentAlias`, or `ListAgentAliases`, operation to get the
    # invocation state of an agent alias.
    member alias_invocation_state : (AWS::BedrockAgent::AliasInvocationState | ::String), "aliasInvocationState", converter: AWS::BedrockAgent::Converters::AliasInvocationState

    define_shape_methods
  end

  class UpdateAgentAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the alias that was updated.
    member agent_alias : AWS::BedrockAgent::AgentAlias, "agentAlias", required: true

    define_shape_methods
  end

  class UpdateAgentCollaboratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The agent's ID.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The agent's version.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The collaborator's ID.
    member collaborator_id : ::String, "collaboratorId", ignore_serialize: true, required: true, http: {location: :label, wire: "collaboratorId"}

    # **Required.**
    # An agent descriptor for the agent collaborator.
    member agent_descriptor : AWS::BedrockAgent::AgentDescriptor, "agentDescriptor", required: true

    # **Required.**
    # The collaborator's name.
    member collaborator_name : ::String, "collaboratorName", required: true

    # **Required.**
    # Instruction for the collaborator.
    member collaboration_instruction : ::String, "collaborationInstruction", required: true

    # A relay conversation history for the collaborator.
    member relay_conversation_history : (AWS::BedrockAgent::RelayConversationHistory | ::String), "relayConversationHistory", converter: AWS::BedrockAgent::Converters::RelayConversationHistory

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", collaborator_id="
      @collaborator_id.inspect(io)
      io << ", agent_descriptor="
      @agent_descriptor.inspect(io)
      io << ", collaborator_name="
      @collaborator_name.inspect(io)
      io << ", collaboration_instruction="
      io << "[REDACTED]"
      io << ", relay_conversation_history="
      @relay_conversation_history.inspect(io)
      io << ">"
    end
  end

  class UpdateAgentCollaboratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the collaborator.
    member agent_collaborator : AWS::BedrockAgent::AgentCollaborator, "agentCollaborator", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_collaborator="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAgentKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent associated with the knowledge base
    # that you want to update.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The version of the agent associated with the knowledge base that you
    # want to update.
    member agent_version : ::String, "agentVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "agentVersion"}

    # **Required.**
    # The unique identifier of the knowledge base that has been associated
    # with an agent.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # Specifies a new description for the knowledge base associated with an
    # agent.
    member description : ::String, "description"

    # Specifies whether the agent uses the knowledge base or not when
    # sending an
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # request.
    member knowledge_base_state : (AWS::BedrockAgent::KnowledgeBaseState | ::String), "knowledgeBaseState", converter: AWS::BedrockAgent::Converters::KnowledgeBaseState

    define_shape_methods
  end

  class UpdateAgentKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the knowledge base that has been associated
    # with an agent.
    member agent_knowledge_base : AWS::BedrockAgent::AgentKnowledgeBase, "agentKnowledgeBase", required: true

    define_shape_methods
  end

  class UpdateAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # Specifies a new name for the agent.
    member agent_name : ::String, "agentName", required: true

    # Specifies new instructions that tell the agent what it should do and
    # how it should interact with users.
    member instruction : ::String, "instruction"

    # **Required.**
    # The identifier for the model that you want to be used for
    # orchestration by the agent you create.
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
    # - If you use a custom model, first purchase Provisioned Throughput for
    #   it. Then specify the ARN of the resulting provisioned model. For
    #   more information, see [Use a custom model in Amazon
    #   Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-use.html)
    #   in the Amazon Bedrock User Guide.
    # - If you use an [imported
    #   model](https://docs.aws.amazon.com/bedrock/latest/userguide/model-customization-import-model.html),
    #   specify the ARN of the imported model. You can get the model ARN
    #   from a successful call to
    #   [CreateModelImportJob](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_CreateModelImportJob.html)
    #   or from the Imported models page in the Amazon Bedrock console.
    member foundation_model : ::String, "foundationModel", required: true

    # Specifies a new description of the agent.
    member description : ::String, "description"

    # Specifies the type of orchestration strategy for the agent. This is
    # set to `DEFAULT` orchestration type, by default.
    member orchestration_type : (AWS::BedrockAgent::OrchestrationType | ::String), "orchestrationType", converter: AWS::BedrockAgent::Converters::OrchestrationType

    # Contains details of the custom orchestration configured for the agent.
    member custom_orchestration : AWS::BedrockAgent::CustomOrchestration, "customOrchestration"

    # The number of seconds for which Amazon Bedrock keeps information about
    # a user's conversation with the agent.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Bedrock deletes any data provided before the timeout.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role with permissions to
    # invoke API operations on the agent.
    member agent_resource_role_arn : ::String, "agentResourceRoleArn", required: true

    # The Amazon Resource Name (ARN) of the KMS key with which to encrypt
    # the agent.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # Contains configurations to override prompts in different parts of an
    # agent sequence. For more information, see [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    member prompt_override_configuration : AWS::BedrockAgent::PromptOverrideConfiguration, "promptOverrideConfiguration"

    # The unique Guardrail configuration assigned to the agent when it is
    # updated.
    member guardrail_configuration : AWS::BedrockAgent::GuardrailConfiguration, "guardrailConfiguration"

    # Specifies the new memory configuration for the agent.
    member memory_configuration : AWS::BedrockAgent::MemoryConfiguration, "memoryConfiguration"

    # The agent's collaboration role.
    member agent_collaboration : (AWS::BedrockAgent::AgentCollaboration | ::String), "agentCollaboration", converter: AWS::BedrockAgent::Converters::AgentCollaboration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_id="
      @agent_id.inspect(io)
      io << ", agent_name="
      @agent_name.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", foundation_model="
      @foundation_model.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", orchestration_type="
      @orchestration_type.inspect(io)
      io << ", custom_orchestration="
      @custom_orchestration.inspect(io)
      io << ", idle_session_ttl_in_seconds="
      @idle_session_ttl_in_seconds.inspect(io)
      io << ", agent_resource_role_arn="
      @agent_resource_role_arn.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", prompt_override_configuration="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", memory_configuration="
      @memory_configuration.inspect(io)
      io << ", agent_collaboration="
      @agent_collaboration.inspect(io)
      io << ">"
    end
  end

  class UpdateAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the agent that was updated.
    member agent : AWS::BedrockAgent::Agent, "agent", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base for the data source.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # Specifies a new name for the data source.
    member name : ::String, "name", required: true

    # Specifies a new description for the data source.
    member description : ::String, "description"

    # **Required.**
    # The connection configuration for the data source that you want to
    # update.
    member data_source_configuration : AWS::BedrockAgent::DataSourceConfiguration, "dataSourceConfiguration", required: true

    # The data deletion policy for the data source that you want to update.
    member data_deletion_policy : (AWS::BedrockAgent::DataDeletionPolicy | ::String), "dataDeletionPolicy", converter: AWS::BedrockAgent::Converters::DataDeletionPolicy

    # Contains details about server-side encryption of the data source.
    member server_side_encryption_configuration : AWS::BedrockAgent::ServerSideEncryptionConfiguration, "serverSideEncryptionConfiguration"

    # Contains details about how to ingest the documents in the data source.
    member vector_ingestion_configuration : AWS::BedrockAgent::VectorIngestionConfiguration, "vectorIngestionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", data_source_id="
      @data_source_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", data_source_configuration="
      io << "[REDACTED]"
      io << ", data_deletion_policy="
      @data_deletion_policy.inspect(io)
      io << ", server_side_encryption_configuration="
      @server_side_encryption_configuration.inspect(io)
      io << ", vector_ingestion_configuration="
      @vector_ingestion_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the data source.
    member data_source : AWS::BedrockAgent::DataSource, "dataSource", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateFlowAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the alias.
    member name : ::String, "name", required: true

    # A description for the alias.
    member description : ::String, "description"

    # **Required.**
    # Contains information about the version to which to map the alias.
    member routing_configuration : ::Array(AWS::BedrockAgent::FlowAliasRoutingConfigurationListItem), "routingConfiguration", required: true

    # The configuration that specifies how nodes in the flow are executed in
    # parallel.
    member concurrency_configuration : AWS::BedrockAgent::FlowAliasConcurrencyConfiguration, "concurrencyConfiguration"

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the alias.
    member alias_identifier : ::String, "aliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "aliasIdentifier"}

    define_shape_methods
  end

  class UpdateFlowAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alias.
    member name : ::String, "name", required: true

    # **Required.**
    # Contains information about the version that the alias is mapped to.
    member routing_configuration : ::Array(AWS::BedrockAgent::FlowAliasRoutingConfigurationListItem), "routingConfiguration", required: true

    # **Required.**
    # The unique identifier of the flow.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The unique identifier of the alias.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the alias was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the flow.
    member description : ::String, "description"

    # The configuration that specifies how nodes in the flow are executed in
    # parallel.
    member concurrency_configuration : AWS::BedrockAgent::FlowAliasConcurrencyConfiguration, "concurrencyConfiguration"

    define_shape_methods
  end

  class UpdateFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the flow.
    member name : ::String, "name", required: true

    # A description for the flow.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # create and manage a flow. For more information, see [Create a service
    # role for flows in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html)
    # in the Amazon Bedrock User Guide.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # The Amazon Resource Name (ARN) of the KMS key to encrypt the flow.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # A definition of the nodes and the connections between the nodes in the
    # flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition"

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", flow_identifier="
      @flow_identifier.inspect(io)
      io << ">"
    end
  end

  class UpdateFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the flow.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service role with permissions to
    # create a flow. For more information, see [Create a service role for
    # flows in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-permissions.html)
    # in the Amazon Bedrock User Guide.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The unique identifier of the flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the flow. When you submit this request, the status will
    # be `NotPrepared`. If updating fails, the status becomes `Failed`.
    member status : (AWS::BedrockAgent::FlowStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::FlowStatus, required: true

    # **Required.**
    # The time at which the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the flow was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The version of the flow. When you update a flow, the version updated
    # is the `DRAFT` version.
    member version : ::String, "version", required: true

    # The description of the flow.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key that the flow was
    # encrypted with.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # A definition of the nodes and the connections between nodes in the
    # flow.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateKnowledgeBaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base to update.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # Specifies a new name for the knowledge base.
    member name : ::String, "name", required: true

    # Specifies a new description for the knowledge base.
    member description : ::String, "description"

    # **Required.**
    # Specifies a different Amazon Resource Name (ARN) of the IAM role with
    # permissions to invoke API operations on the knowledge base.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Specifies the configuration for the embeddings model used for the
    # knowledge base. You must use the same configuration as when the
    # knowledge base was created.
    member knowledge_base_configuration : AWS::BedrockAgent::KnowledgeBaseConfiguration, "knowledgeBaseConfiguration", required: true

    # Specifies the configuration for the vector store used for the
    # knowledge base. You must use the same configuration as when the
    # knowledge base was created.
    member storage_configuration : AWS::BedrockAgent::StorageConfiguration, "storageConfiguration"

    # Specifies up to 30 custom metadata field configurations for a managed
    # knowledge base.
    #
    # The list that you specify replaces the existing configurations. The
    # update removes any configuration that you leave out, and its field is
    # no longer searchable. An empty list removes all configurations. If you
    # don't specify a list, the existing configurations don't change.
    member metadata_configurations : ::Array(AWS::BedrockAgent::MetadataConfiguration), "metadataConfigurations"

    # Specifies the end-user identity that you want the knowledge base to
    # use to filter retrieval results by document access controls. If you
    # don't specify a value, the knowledge base keeps its current value.
    member user_context_mode_for_retrieval : (AWS::BedrockAgent::UserContextModeForRetrieval | ::String), "userContextModeForRetrieval", converter: AWS::BedrockAgent::Converters::UserContextModeForRetrieval

    # Specifies up to 5 identity sources that you want the knowledge base to
    # trust for identity-enhanced sessions. An identity source is an AWS IAM
    # Identity Center identity store or an AWS Identity and Access
    # Management (IAM) identity provider.
    #
    # The list that you specify replaces the existing list. To remove all
    # identity sources, specify an empty list. If you don't specify a list,
    # the knowledge base keeps its current identity sources.
    member trusted_identity_sources : ::Array(AWS::BedrockAgent::TrustedIdentitySource::Type), "trustedIdentitySources", converter: AWS::BedrockAgent::TrustedIdentitySource::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", knowledge_base_configuration="
      io << "[REDACTED]"
      io << ", storage_configuration="
      io << "[REDACTED]"
      io << ", metadata_configurations="
      io << "[REDACTED]"
      io << ", user_context_mode_for_retrieval="
      @user_context_mode_for_retrieval.inspect(io)
      io << ", trusted_identity_sources="
      @trusted_identity_sources.inspect(io)
      io << ">"
    end
  end

  class UpdateKnowledgeBaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains details about the knowledge base.
    member knowledge_base : AWS::BedrockAgent::KnowledgeBase, "knowledgeBase", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the prompt.
    member name : ::String, "name", required: true

    # A description for the prompt.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key to encrypt the prompt.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The name of the default variant for the prompt. This value must match
    # the `name` field in the relevant
    # [PromptVariant](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptVariant.html)
    # object.
    member default_variant : ::String, "defaultVariant"

    # A list of objects, each containing details about a variant of the
    # prompt.
    member variants : ::Array(AWS::BedrockAgent::PromptVariant), "variants"

    # **Required.**
    # The unique identifier of the prompt.
    member prompt_identifier : ::String, "promptIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "promptIdentifier"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", default_variant="
      @default_variant.inspect(io)
      io << ", variants="
      io << "[REDACTED]"
      io << ", prompt_identifier="
      @prompt_identifier.inspect(io)
      io << ">"
    end
  end

  class UpdatePromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the prompt.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the prompt.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the prompt.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version of the prompt. When you update a prompt, the version
    # updated is the `DRAFT` version.
    member version : ::String, "version", required: true

    # **Required.**
    # The time at which the prompt was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the prompt was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the prompt.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the KMS key to encrypt the prompt.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The name of the default variant for the prompt. This value must match
    # the `name` field in the relevant
    # [PromptVariant](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptVariant.html)
    # object.
    member default_variant : ::String, "defaultVariant"

    # A list of objects, each containing details about a variant of the
    # prompt.
    member variants : ::Array(AWS::BedrockAgent::PromptVariant), "variants"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", default_variant="
      @default_variant.inspect(io)
      io << ", variants="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRetrievalInstructionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the retrieval instruction to update.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrievalInstructionId"}

    # **Required.**
    # The replacement instruction content. This is a full replacement of all
    # four fields, not a patch. During UPDATING, Get continues to return the
    # previously-served content until the update review passes.
    member instruction : AWS::BedrockAgent::RetrievalInstructionContent, "instruction", required: true

    # A replacement description; applied together with the content when the
    # review passes. Omit to clear.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_id="
      @retrieval_instruction_id.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRetrievalInstructionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the retrieval instruction.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", required: true

    # **Required.**
    # The ARN of the retrieval instruction.
    member retrieval_instruction_arn : ::String, "retrievalInstructionArn", required: true

    # **Required.**
    # The name of the retrieval instruction.
    member name : ::String, "name", required: true

    # **Required.**
    # Whether the instruction can be used. An update never lowers status.
    # Unchanged from the previous value on this response.
    member status : (AWS::BedrockAgent::RetrievalInstructionStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::RetrievalInstructionStatus, required: true

    # **Required.**
    # Always UPDATING on this response. Poll GetRetrievalInstruction until
    # this member is neither CREATING nor UPDATING, then read the outcome
    # from it.
    member last_transition_status : (AWS::BedrockAgent::RetrievalInstructionLastTransitionStatus | ::String), "lastTransitionStatus", converter: AWS::BedrockAgent::Converters::RetrievalInstructionLastTransitionStatus, required: true

    # **Required.**
    # When you created the retrieval instruction.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # When the retrieval instruction was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_instruction_id="
      @retrieval_instruction_id.inspect(io)
      io << ", retrieval_instruction_arn="
      @retrieval_instruction_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", last_transition_status="
      @last_transition_status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # The configuration of web URLs that you want to crawl. You should be
  # authorized to crawl the URLs.
  class UrlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or more seed or starting point URLs.
    member seed_urls : ::Array(AWS::BedrockAgent::SeedUrl), "seedUrls"

    define_shape_methods
  end

  # Specifies the end-user identity that a knowledge base uses to filter
  # retrieval results by document access controls. Valid values:
  #
  # - `API_INPUT_ONLY` – The knowledge base uses only the user context in
  #   the request. This is the default.
  # - `IDENTITY_ENHANCED_SESSION_ELSE_API_INPUT` – The knowledge base uses
  #   the user identity from a trusted identity-enhanced session. If you
  #   also include a user context in the request, it must match the session
  #   identity. Otherwise, the request fails with a validation error. If you
  #   don't make the request with an identity-enhanced session, the
  #   knowledge base uses the user context in the request.
  # - `IDENTITY_ENHANCED_SESSION` – The knowledge base uses only the user
  #   identity from a trusted identity-enhanced session and ignores any user
  #   context in the request.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::UserContextModeForRetrieval, UserContextModeForRetrieval,
    {ApiInputOnly, "API_INPUT_ONLY", ""},
    {IdentityEnhancedSessionElseApiInput, "IDENTITY_ENHANCED_SESSION_ELSE_API_INPUT", ""},
    {IdentityEnhancedSession, "IDENTITY_ENHANCED_SESSION", ""},
  )

  class ValidateFlowDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The definition of a flow to validate.
    member definition : AWS::BedrockAgent::FlowDefinition, "definition", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ValidateFlowDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains an array of objects, each of which contains an error
    # identified by validation.
    member validations : ::Array(AWS::BedrockAgent::FlowValidation), "validations", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " validations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A list of objects containing fields that caused validation errors and
    # their corresponding validation error messages.
    member field_list : ::Array(AWS::BedrockAgent::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # Input validation failed. Check your request parameters and retry the
  # request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field passed inside a request that resulted
  # in an validation error.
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

  # Contains details about how to ingest the documents in a data source.
  class VectorIngestionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details about how to chunk the documents in the data source. A *chunk*
    # refers to an excerpt from a data source that is returned when the
    # knowledge base that it belongs to is queried.
    member chunking_configuration : AWS::BedrockAgent::ChunkingConfiguration, "chunkingConfiguration"

    # A custom document transformer for parsed data source documents.
    member custom_transformation_configuration : AWS::BedrockAgent::CustomTransformationConfiguration, "customTransformationConfiguration"

    # Configurations for a parser to use for parsing documents in your data
    # source. If you exclude this field, the default parser will be used.
    member parsing_configuration : AWS::BedrockAgent::ParsingConfiguration, "parsingConfiguration"

    # The context enrichment configuration used for ingestion of the data
    # into the vector store.
    member context_enrichment_configuration : AWS::BedrockAgent::ContextEnrichmentConfiguration, "contextEnrichmentConfiguration"

    define_shape_methods
  end

  # Contains details about the model used to create vector embeddings for
  # the knowledge base.
  class VectorKnowledgeBaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the model used to create vector
    # embeddings for the knowledge base.
    member embedding_model_arn : ::String, "embeddingModelArn", required: true

    # The embeddings model configuration details for the vector model used
    # in Knowledge Base.
    member embedding_model_configuration : AWS::BedrockAgent::EmbeddingModelConfiguration, "embeddingModelConfiguration"

    # If you include multimodal data from your data source, use this object
    # to specify configurations for the storage location of the images
    # extracted from your documents. These images can be retrieved and
    # returned to the end user. They can also be used in generation when
    # using
    # [RetrieveAndGenerate](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html).
    member supplemental_data_storage_configuration : AWS::BedrockAgent::SupplementalDataStorageConfiguration, "supplementalDataStorageConfiguration"

    define_shape_methods
  end

  # Configures the Amazon Bedrock reranker model to improve the relevance of
  # retrieved results.
  class VectorSearchBedrockRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the configuration for the Amazon Bedrock reranker model.
    member model_configuration : AWS::BedrockAgent::VectorSearchBedrockRerankingModelConfiguration, "modelConfiguration", required: true

    # Specifies the number of results to return after reranking.
    member number_of_reranked_results : ::Int32, "numberOfRerankedResults"

    # Specifies how metadata fields should be handled during the reranking
    # process.
    member metadata_configuration : AWS::BedrockAgent::MetadataConfigurationForReranking, "metadataConfiguration"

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

  # Configures the Amazon Bedrock model used for reranking retrieved
  # results.
  class VectorSearchBedrockRerankingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Bedrock reranker model.
    member model_arn : ::String, "modelArn", required: true

    # Specifies additional model-specific request parameters as key-value
    # pairs that are included in the request to the Amazon Bedrock reranker
    # model.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods
  end

  # Specifies how retrieved results from a knowledge base are reranked to
  # improve relevance.
  class VectorSearchRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the type of reranking model to use. Currently, the only
    # supported value is `BEDROCK_RERANKING_MODEL`.
    member type_ : (AWS::BedrockAgent::VectorSearchRerankingConfigurationType | ::String), "type", converter: AWS::BedrockAgent::Converters::VectorSearchRerankingConfigurationType, required: true

    # Specifies the configuration for using an Amazon Bedrock reranker model
    # to rerank retrieved results.
    member bedrock_reranking_configuration : AWS::BedrockAgent::VectorSearchBedrockRerankingConfiguration, "bedrockRerankingConfiguration"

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::VectorSearchRerankingConfigurationType, VectorSearchRerankingConfigurationType,
    {BedrockRerankingModel, "BEDROCK_RERANKING_MODEL", ""},
  )

  # Configuration settings for processing video content in multimodal
  # knowledge bases.
  class VideoConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for segmenting video content during processing.
    member segmentation_configuration : AWS::BedrockAgent::VideoSegmentationConfiguration, "segmentationConfiguration", required: true

    define_shape_methods
  end

  # Configuration for video extraction.
  class VideoExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether video extraction is enabled or disabled.
    member video_extraction_status : (AWS::BedrockAgent::EnabledOrDisabledState | ::String), "videoExtractionStatus", converter: AWS::BedrockAgent::Converters::EnabledOrDisabledState, required: true

    define_shape_methods
  end

  # Configuration for segmenting video content during multimodal knowledge
  # base ingestion. Determines how video files are divided into chunks for
  # processing.
  class VideoSegmentationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The duration in seconds for each video segment. Video files will be
    # divided into chunks of this length for processing.
    member fixed_length_duration : ::Int32, "fixedLengthDuration", required: true

    define_shape_methods
  end

  # Contains the details of a VPC configuration, including its connection
  # settings, resolution mode, and current lifecycle status.
  class VpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the VPC configuration.
    member vpc_configuration_id : ::String, "vpcConfigurationId", required: true

    # **Required.**
    # The current lifecycle status of the VPC configuration.
    member status : (AWS::BedrockAgent::VpcConfigurationStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::VpcConfigurationStatus, required: true

    # **Required.**
    # The identifier of the VPC that the knowledge base connects through to
    # reach the resource.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnets that the knowledge base uses to connect to the resource.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The private IPv4 address or DNS name of the resource.
    member resource_target : ::String, "resourceTarget", required: true

    # **Required.**
    # The port on which the resource is reached.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The protocol used to connect to the resource.
    member protocol : (AWS::BedrockAgent::VpcProtocol | ::String), "protocol", converter: AWS::BedrockAgent::Converters::VpcProtocol, required: true

    # **Required.**
    # Specifies how the resource target is resolved.
    member resolution_mode : (AWS::BedrockAgent::VpcResolutionMode | ::String), "resolutionMode", converter: AWS::BedrockAgent::Converters::VpcResolutionMode, required: true

    # **Required.**
    # The time at which the VPC configuration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The time at which the VPC configuration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Additional detail about the current status, such as the cause of a
    # `CREATE_FAILED` or `DELETE_FAILED` status.
    member status_message : ::String, "statusMessage"

    # The HTTP `Host` header value sent when invoking the resource, if
    # configured.
    member host_header : ::String, "hostHeader"

    # The expected TLS server name that the service matches against the
    # Subject Alternative Names on the resource's TLS certificate. Present
    # when `protocol` is `HTTPS`.
    member tls_server_name : ::String, "tlsServerName"

    # The human-readable name of the VPC configuration, if provided.
    member name : ::String, "name"

    # The description of the VPC configuration, if provided.
    member description : ::String, "description"

    define_shape_methods
  end

  # The lifecycle status of a VPC configuration. Valid values:
  #
  # - `CREATING` – The configuration is being created.
  # - `CREATED` – The configuration is ready to use.
  # - `DELETING` – The configuration is being deleted.
  # - `CREATE_FAILED` – Creation failed. See `statusMessage` for the
  #   cause.
  # - `DELETE_FAILED` – Deletion failed. See `statusMessage` for the
  #   cause.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::VpcConfigurationStatus, VpcConfigurationStatus,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # A summary of a VPC configuration returned by `ListVpcConfigurations`.
  class VpcConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the VPC configuration.
    member vpc_configuration_id : ::String, "vpcConfigurationId", required: true

    # **Required.**
    # The current lifecycle status of the VPC configuration.
    member status : (AWS::BedrockAgent::VpcConfigurationStatus | ::String), "status", converter: AWS::BedrockAgent::Converters::VpcConfigurationStatus, required: true

    # **Required.**
    # The identifier of the VPC that the knowledge base connects through to
    # reach the resource.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The private IPv4 address or DNS name of the resource.
    member resource_target : ::String, "resourceTarget", required: true

    # **Required.**
    # The port on which the resource is reached.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The protocol used to connect to the resource.
    member protocol : (AWS::BedrockAgent::VpcProtocol | ::String), "protocol", converter: AWS::BedrockAgent::Converters::VpcProtocol, required: true

    # **Required.**
    # Specifies how the resource target is resolved.
    member resolution_mode : (AWS::BedrockAgent::VpcResolutionMode | ::String), "resolutionMode", converter: AWS::BedrockAgent::Converters::VpcResolutionMode, required: true

    # **Required.**
    # The time at which the VPC configuration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Additional detail about the current status, such as the cause of a
    # failure.
    member status_message : ::String, "statusMessage"

    # The HTTP `Host` header value sent when invoking the resource, if
    # configured.
    member host_header : ::String, "hostHeader"

    # The expected TLS server name that the service matches against the
    # Subject Alternative Names on the resource's TLS certificate. Present
    # when `protocol` is `HTTPS`.
    member tls_server_name : ::String, "tlsServerName"

    # The human-readable name of the VPC configuration, if provided.
    member name : ::String, "name"

    # The description of the VPC configuration, if provided.
    member description : ::String, "description"

    define_shape_methods
  end

  # The protocol used to connect to the resource. Valid values:
  #
  # - `HTTP` – Connect over plaintext HTTP.
  # - `HTTPS` – Connect over TLS.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::VpcProtocol, VpcProtocol,
    {Http, "HTTP", ""},
    {Https, "HTTPS", ""},
  )

  # Controls how a domain-name resource target is resolved. This applies
  # only when the target is a domain name; it has no effect for IP-address
  # targets. In all cases the resolved address must be reachable from inside
  # the VPC. Valid values:
  #
  # - `IN_VPC` (default, recommended) – The target domain name is resolved
  #   privately, using the DNS resolvers of the VPC.
  # - `PUBLIC` – The target domain name is resolved against public DNS
  #   resolvers, for the uncommon case where the name must resolve through
  #   public DNS but the resulting address remains reachable from the VPC.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::VpcResolutionMode, VpcResolutionMode,
    {Public, "PUBLIC", ""},
    {InVpc, "IN_VPC", ""},
  )

  # The configuration of web URLs that you want to crawl. You should be
  # authorized to crawl the URLs.
  class WebCrawlerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration of crawl limits for the web URLs.
    member crawler_limits : AWS::BedrockAgent::WebCrawlerLimits, "crawlerLimits"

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

    # The scope of what is crawled for your URLs.
    #
    # You can choose to crawl only web pages that belong to the same host or
    # primary domain. For example, only web pages that contain the seed URL
    # "https://docs.aws.amazon.com/bedrock/latest/userguide/" and no other
    # domains. You can choose to include sub domains in addition to the host
    # or primary domain. For example, web pages that contain
    # "aws.amazon.com" can also include sub domain "docs.aws.amazon.com".
    member scope : (AWS::BedrockAgent::WebScopeType | ::String), "scope", converter: AWS::BedrockAgent::Converters::WebScopeType

    # Returns the user agent suffix for your web crawler.
    member user_agent : ::String, "userAgent"

    # A string used for identifying the crawler or bot when it accesses a
    # web server. The user agent header value consists of the `bedrockbot`,
    # UUID, and a user agent suffix for your crawler (if one is provided).
    # By default, it is set to `bedrockbot_UUID`. You can optionally append
    # a custom suffix to `bedrockbot_UUID` to allowlist a specific user
    # agent permitted to access your source URLs.
    member user_agent_header : ::String, "userAgentHeader"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " crawler_limits="
      @crawler_limits.inspect(io)
      io << ", inclusion_filters="
      io << "[REDACTED]"
      io << ", exclusion_filters="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ", user_agent="
      io << "[REDACTED]"
      io << ", user_agent_header="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The rate limits for the URLs that you want to crawl. You should be
  # authorized to crawl the URLs.
  class WebCrawlerLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The max rate at which pages are crawled, up to 300 per minute per
    # host.
    member rate_limit : ::Int32, "rateLimit"

    # The max number of web pages crawled from your source URLs, up to
    # 25,000 pages. If the web pages exceed this limit, the data source sync
    # will fail and no web pages will be ingested.
    member max_pages : ::Int32, "maxPages"

    define_shape_methods
  end

  # The configuration details for the web data source.
  class WebDataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source configuration details for the web data source.
    member source_configuration : AWS::BedrockAgent::WebSourceConfiguration, "sourceConfiguration", required: true

    # The Web Crawler configuration details for the web data source.
    member crawler_configuration : AWS::BedrockAgent::WebCrawlerConfiguration, "crawlerConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_configuration="
      @source_configuration.inspect(io)
      io << ", crawler_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgent::WebScopeType, WebScopeType,
    {HostOnly, "HOST_ONLY", ""},
    {Subdomains, "SUBDOMAINS", ""},
  )

  # The configuration of the URL/URLs for the web content that you want to
  # crawl. You should be authorized to crawl the URLs.
  class WebSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration of the URL/URLs.
    member url_configuration : AWS::BedrockAgent::UrlConfiguration, "urlConfiguration", required: true

    define_shape_methods
  end

  # A weekly sync on a specified day of the week.
  class WeeklySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The day of the week on which the weekly sync runs.
    member day_of_week : (AWS::BedrockAgent::DayOfWeek | ::String), "dayOfWeek", converter: AWS::BedrockAgent::Converters::DayOfWeek, required: true

    define_shape_methods
  end
end
