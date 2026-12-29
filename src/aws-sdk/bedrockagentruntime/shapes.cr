require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BedrockAgentRuntime
  # Contains details about the OpenAPI schema for the action group. For more
  # information, see [Action group OpenAPI
  # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
  # You can either include the schema directly in the payload field or you can
  # upload it to an S3 bucket and specify the S3 bucket location in the s3
  # field.
  module APISchema
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::BedrockAgentRuntime::S3Identifier},
        {as_payload, Variants::Payload, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains details about the S3 object containing the OpenAPI schema for
      # the action group.
      class S3
        getter value : AWS::BedrockAgentRuntime::S3Identifier

        def initialize(@value : AWS::BedrockAgentRuntime::S3Identifier)
        end

        include Readers
        override_variant_reader(as_s3, AWS::BedrockAgentRuntime::S3Identifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::S3Identifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The JSON or YAML-formatted payload defining the OpenAPI schema for the
      # action group.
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
      {s3, S3, AWS::BedrockAgentRuntime::S3Identifier},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::APISchema::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::APISchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::APISchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::APISchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::APISchema.to_json(__v, json) } }
        end
      end
    end
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is denied because of missing access permissions. Check your
  # permissions and retry your request.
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
        {as_custom_control, Variants::CustomControl, (AWS::BedrockAgentRuntime::CustomControlMethod | ::String)},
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
      # `InvokeInlineAgent` response, specify `RETURN_CONTROL`.
      class CustomControl
        getter value : (AWS::BedrockAgentRuntime::CustomControlMethod | ::String)

        def initialize(@value : (AWS::BedrockAgentRuntime::CustomControlMethod | ::String))
        end

        include Readers
        override_variant_reader(as_custom_control, (AWS::BedrockAgentRuntime::CustomControlMethod | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::Converters::CustomControlMethod.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::Converters::CustomControlMethod.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Lambda | Variants::CustomControl | Unknown

    define_variant_factories(
      {lambda, Lambda, ::String},
      {custom_control, CustomControl, (AWS::BedrockAgentRuntime::CustomControlMethod | ::String)},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::ActionGroupExecutor::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::ActionGroupExecutor.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::ActionGroupExecutor.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::ActionGroupExecutor.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::ActionGroupExecutor.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the action group being invoked. For more
  # information about the possible structures, see the InvocationInput tab
  # in
  # [OrchestrationTrace](https://docs.aws.amazon.com/bedrock/latest/userguide/trace-orchestration.html)
  # in the [Amazon Bedrock User
  # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
  class ActionGroupInvocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the action group.
    member action_group_name : ::String, "actionGroupName"

    # The API method being used, based off the action group.
    member verb : ::String, "verb"

    # The path to the API to call, based off the action group.
    member api_path : ::String, "apiPath"

    # The parameters in the Lambda input event.
    member parameters : ::Array(AWS::BedrockAgentRuntime::Parameter), "parameters"

    # The parameters in the request body for the Lambda input event.
    member request_body : AWS::BedrockAgentRuntime::RequestBody, "requestBody"

    # The function in the action group to call.
    member function : ::String, "function"

    # How fulfillment of the action is handled. For more information, see
    # [Handling fulfillment of the
    # action](https://docs.aws.amazon.com/bedrock/latest/userguide/action-handle.html).
    member execution_type : (AWS::BedrockAgentRuntime::ExecutionType | ::String), "executionType", converter: AWS::BedrockAgentRuntime::Converters::ExecutionType

    # The unique identifier of the invocation. Only returned if the
    # `executionType` is `RETURN_CONTROL`.
    member invocation_id : ::String, "invocationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_group_name="
      io << "[REDACTED]"
      io << ", verb="
      io << "[REDACTED]"
      io << ", api_path="
      io << "[REDACTED]"
      io << ", parameters="
      @parameters.inspect(io)
      io << ", request_body="
      @request_body.inspect(io)
      io << ", function="
      io << "[REDACTED]"
      io << ", execution_type="
      @execution_type.inspect(io)
      io << ", invocation_id="
      @invocation_id.inspect(io)
      io << ">"
    end
  end

  # Contains the JSON-formatted string returned by the API invoked by the
  # action group.
  class ActionGroupInvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON-formatted string returned by the API invoked by the action
    # group.
    member text : ::String, "text"

    # Contains information about the action group output.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ActionGroupSignature, ActionGroupSignature,
    {AmazonUserinput, "AMAZON.UserInput", ""},
    {AmazonCodeinterpreter, "AMAZON.CodeInterpreter", ""},
    {AnthropicComputer, "ANTHROPIC.Computer", ""},
    {AnthropicBash, "ANTHROPIC.Bash", ""},
    {AnthropicTexteditor, "ANTHROPIC.TextEditor", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ActionInvocationType, ActionInvocationType,
    {Result, "RESULT", ""},
    {UserConfirmation, "USER_CONFIRMATION", ""},
    {UserConfirmationAndResult, "USER_CONFIRMATION_AND_RESULT", ""},
  )

  # Contains details of the inline agent's action group.
  class AgentActionGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the action group.
    member action_group_name : ::String, "actionGroupName", required: true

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
    #   tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agent-computer-use.html).
    #   `ANTHROPIC.Computer` - Gives the agent permission to use the mouse
    #   and keyboard and take screenshots.
    # - `ANTHROPIC.TextEditor` - Gives the agent permission to view, create
    #   and edit files.
    # - `ANTHROPIC.Bash` - Gives the agent permission to run commands in a
    #   bash shell.
    member parent_action_group_signature : (AWS::BedrockAgentRuntime::ActionGroupSignature | ::String), "parentActionGroupSignature", converter: AWS::BedrockAgentRuntime::Converters::ActionGroupSignature

    # The Amazon Resource Name (ARN) of the Lambda function containing the
    # business logic that is carried out upon invoking the action or the
    # custom control method for handling the information elicited from the
    # user.
    member action_group_executor : AWS::BedrockAgentRuntime::ActionGroupExecutor::Type, "actionGroupExecutor", converter: AWS::BedrockAgentRuntime::ActionGroupExecutor

    # Contains either details about the S3 object containing the OpenAPI
    # schema for the action group or the JSON or YAML-formatted payload
    # defining the schema. For more information, see [Action group OpenAPI
    # schemas](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-api-schema.html).
    member api_schema : AWS::BedrockAgentRuntime::APISchema::Type, "apiSchema", converter: AWS::BedrockAgentRuntime::APISchema

    # Contains details about the function schema for the action group or the
    # JSON or YAML-formatted payload defining the schema.
    member function_schema : AWS::BedrockAgentRuntime::FunctionSchema::Type, "functionSchema", converter: AWS::BedrockAgentRuntime::FunctionSchema

    # The configuration settings for a computer use action.
    #
    # **Important:**
    #
    # Computer use is a new Anthropic Claude model capability (in beta)
    # available with Claude 3.7 Sonnet and Claude 3.5 Sonnet v2 only. For
    # more information, see [Configure an Amazon Bedrock Agent to complete
    # tasks with computer use
    # tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agent-computer-use.html).
    member parent_action_group_signature_params : ::Hash(::String, ::String), "parentActionGroupSignatureParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_group_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", parent_action_group_signature="
      @parent_action_group_signature.inspect(io)
      io << ", action_group_executor="
      @action_group_executor.inspect(io)
      io << ", api_schema="
      io << "[REDACTED]"
      io << ", function_schema="
      io << "[REDACTED]"
      io << ", parent_action_group_signature_params="
      @parent_action_group_signature_params.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgentCollaboration, AgentCollaboration,
    {Supervisor, "SUPERVISOR", ""},
    {SupervisorRouter, "SUPERVISOR_ROUTER", ""},
    {Disabled, "DISABLED", ""},
  )

  # Input for an agent collaborator. The input can be text or an action
  # invocation result.
  class AgentCollaboratorInputPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The input type.
    member type_ : (AWS::BedrockAgentRuntime::PayloadType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::PayloadType

    # Input text.
    member text : ::String, "text"

    # An action invocation result.
    member return_control_results : AWS::BedrockAgentRuntime::ReturnControlResults, "returnControlResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", return_control_results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An agent collaborator invocation input.
  class AgentCollaboratorInvocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collaborator's name.
    member agent_collaborator_name : ::String, "agentCollaboratorName"

    # The collaborator's alias ARN.
    member agent_collaborator_alias_arn : ::String, "agentCollaboratorAliasArn"

    # Text or action invocation result input for the collaborator.
    member input : AWS::BedrockAgentRuntime::AgentCollaboratorInputPayload, "input"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_collaborator_name="
      @agent_collaborator_name.inspect(io)
      io << ", agent_collaborator_alias_arn="
      @agent_collaborator_alias_arn.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output from an agent collaborator.
  class AgentCollaboratorInvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output's agent collaborator name.
    member agent_collaborator_name : ::String, "agentCollaboratorName"

    # The output's agent collaborator alias ARN.
    member agent_collaborator_alias_arn : ::String, "agentCollaboratorAliasArn"

    # The output's output.
    member output : AWS::BedrockAgentRuntime::AgentCollaboratorOutputPayload, "output"

    # Contains information about the output from the agent collaborator.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_collaborator_name="
      @agent_collaborator_name.inspect(io)
      io << ", agent_collaborator_alias_arn="
      @agent_collaborator_alias_arn.inspect(io)
      io << ", output="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output from an agent collaborator. The output can be text or an action
  # invocation result.
  class AgentCollaboratorOutputPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of output.
    member type_ : (AWS::BedrockAgentRuntime::PayloadType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::PayloadType

    # Text output.
    member text : ::String, "text"

    # An action invocation result.
    member return_control_payload : AWS::BedrockAgentRuntime::ReturnControlPayload, "returnControlPayload"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", text="
      io << "[REDACTED]"
      io << ", return_control_payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An action taken during agentic retrieval.
  class AgenticRetrieveAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the retrieve action.
    member retrieve : AWS::BedrockAgentRuntime::AgenticRetrieveActionDetails, "retrieve"

    # Details of a full document expansion action.
    member full_document_expansion : AWS::BedrockAgentRuntime::AgenticRetrieveFullDocExpansionDetails, "fullDocumentExpansion"

    # The details of a long-term memory retrieval that the agent chose to
    # perform.
    member memory_retrieve : AWS::BedrockAgentRuntime::AgenticRetrieveMemoryRetrieveDetails, "memoryRetrieve"

    # The details of code that the agent chose to run.
    member code_execution : AWS::BedrockAgentRuntime::AgenticRetrieveCodeExecutionDetails, "codeExecution"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieve="
      io << "[REDACTED]"
      io << ", full_document_expansion="
      @full_document_expansion.inspect(io)
      io << ", memory_retrieve="
      io << "[REDACTED]"
      io << ", code_execution="
      @code_execution.inspect(io)
      io << ">"
    end
  end

  # Details of a retrieve action including the query and target retrievers.
  class AgenticRetrieveActionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input query used for retrieval.
    member input_query : AWS::BedrockAgentRuntime::AgenticRetrieveMessageContent, "inputQuery", required: true

    # **Required.**
    # The list of source retrievers targeted by this action.
    member source_retrievers : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveSourceRetriever), "sourceRetrievers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_query="
      io << "[REDACTED]"
      io << ", source_retrievers="
      @source_retrievers.inspect(io)
      io << ">"
    end
  end

  # The retrieval instruction, identified by its ID and version, that was
  # applied to the request.
  class AgenticRetrieveAppliedInstruction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the retrieval instruction applied.
    member id : ::String, "id", required: true

    # The version that was applied: a version number, or DRAFT. The service
    # reports this version whenever it reports appliedInstruction, including
    # DRAFT when the request did not specify a version.
    member version : ::String, "version"

    define_shape_methods
  end

  # Configuration for a Bedrock guardrail applied during agentic retrieval.
  class AgenticRetrieveBedrockGuardrailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the guardrail.
    member guardrail_id : ::String, "guardrailId", required: true

    # **Required.**
    # The version of the guardrail to use.
    member guardrail_version : ::String, "guardrailVersion", required: true

    define_shape_methods
  end

  # Configuration for a Bedrock reranking model.
  class AgenticRetrieveBedrockRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model configuration containing the model ARN.
    member model_configuration : AWS::BedrockAgentRuntime::AgenticRetrieveBedrockRerankingModelConfiguration, "modelConfiguration", required: true

    define_shape_methods
  end

  # Model configuration for a Bedrock reranking model.
  class AgenticRetrieveBedrockRerankingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Bedrock reranking model.
    member model_arn : ::String, "modelArn", required: true

    define_shape_methods
  end

  # A citation mapping a span of the generated answer to supporting results.
  class AgenticRetrieveCitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Character offset start in the answer text.
    member start_index : ::Int32, "startIndex", required: true

    # **Required.**
    # Character offset end (exclusive) in the answer text.
    member end_index : ::Int32, "endIndex", required: true

    # **Required.**
    # References to results that support this span.
    member references : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveCitationReference), "references", required: true

    define_shape_methods
  end

  # A reference to a specific result item.
  class AgenticRetrieveCitationReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Index into the results array on the same event.
    member result_index : ::Int32, "resultIndex", required: true

    define_shape_methods
  end

  # The details of code that the agent chose to run in an isolated sandbox.
  # The record includes the documents that the code reads. The corresponding
  # CodeExecution step reports the outcome.
  class AgenticRetrieveCodeExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The documents that the code reads. This field is present when the code
    # reads documents.
    member documents : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveCodeExecutionDocument), "documents"

    define_shape_methods
  end

  # A document that a code execution action reads.
  class AgenticRetrieveCodeExecutionDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document.
    member document_id : ::String, "documentId"

    # The source retriever associated with the document.
    member source_retriever : AWS::BedrockAgentRuntime::AgenticRetrieveSourceRetriever, "sourceRetriever"

    define_shape_methods
  end

  # Configuration settings for the agentic retrieval operation.
  class AgenticRetrieveConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of foundation model to use. CUSTOM uses a specified model,
    # MANAGED uses the service default.
    member foundation_model_type : (AWS::BedrockAgentRuntime::FoundationModelType | ::String), "foundationModelType", default: AWS::BedrockAgentRuntime::FoundationModelType::Managed, converter: AWS::BedrockAgentRuntime::Converters::FoundationModelType

    # The foundation model configuration. Required when foundationModelType
    # is CUSTOM.
    member foundation_model_configuration : AWS::BedrockAgentRuntime::FoundationModelConfiguration, "foundationModelConfiguration"

    # The type of reranking model to use. CUSTOM uses a specified model,
    # MANAGED uses the service default. If not specified, defaults to
    # MANAGED for managed embedding knowledge bases and NONE for custom
    # embedding knowledge bases.
    member reranking_model_type : (AWS::BedrockAgentRuntime::AgenticRetrieveRerankingModelType | ::String), "rerankingModelType", converter: AWS::BedrockAgentRuntime::Converters::AgenticRetrieveRerankingModelType

    # The reranking model configuration. Required when rerankingModelType is
    # CUSTOM.
    member reranking_configuration : AWS::BedrockAgentRuntime::AgenticRetrieveRerankingConfiguration, "rerankingConfiguration"

    # The maximum number of agent iterations for retrieval.
    member max_agent_iteration : ::Int32, "maxAgentIteration", default: 5

    define_shape_methods
  end

  # A failure that occurred during agentic retrieval.
  class AgenticRetrieveFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Details of a full document expansion action.
  class AgenticRetrieveFullDocExpansionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document to expand.
    member document_id : ::String, "documentId"

    # The source retriever associated with the document.
    member source_retriever : AWS::BedrockAgentRuntime::AgenticRetrieveSourceRetriever, "sourceRetriever"

    define_shape_methods
  end

  # The generated response synthesized from retrieved results.
  class AgenticRetrieveGeneratedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The generated answer text.
    member answer : ::String, "answer", required: true

    # Citations mapping spans of the answer to supporting results.
    member citations : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveCitation), "citations"

    define_shape_methods
  end

  # A warning generated by a guardrail during agentic retrieval.
  class AgenticRetrieveGuardrailWarning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the guardrail.
    member id : ::String, "id", required: true

    # **Required.**
    # The version of the guardrail.
    member version : ::String, "version", required: true

    # **Required.**
    # The action taken by the guardrail.
    member action : (AWS::BedrockAgentRuntime::GuardrailAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailAction, required: true

    # A message describing the guardrail evaluation result.
    member message : ::String, "message"

    define_shape_methods
  end

  # The retrieval instruction, identified by its ID and optional version, to
  # apply to this request.
  class AgenticRetrieveInstructionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the retrieval instruction. The instruction must
    # exist in the caller's account and its status must be ACTIVE.
    member retrieval_instruction_id : ::String, "retrievalInstructionId", required: true

    # The version of the retrieval instruction to apply: a version number,
    # or DRAFT for the instruction's current reviewed content. When omitted,
    # DRAFT is used. This default is permanent.
    member version : ::String, "version"

    define_shape_methods
  end

  # Specifies an AgentCore Memory resource and how this retrieval uses it.
  # Set sessionBinding to restore and continue a session. Set
  # retrievalConfigs to let the agent retrieve from long-term memory. You
  # must specify at least one of the two.
  class AgenticRetrieveMemoryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the AgentCore Memory resource to use. The resource
    # must exist in your account and be in the ACTIVE state.
    member memory_id : ::String, "memoryId", required: true

    # The short-term memory session whose history is restored for this
    # retrieval. To persist the agent-generated answer to the session, omit
    # persistenceMode or set it to DEFAULT. To leave the session unchanged,
    # set persistenceMode to NONE. Supply session history through the
    # existing messages parameter or through short-term memory, but not
    # both.
    member session_binding : AWS::BedrockAgentRuntime::AgenticRetrieveMemorySessionBinding, "sessionBinding"

    # Specifies the long-term memory configuration the agent can retrieve
    # from. The agent decides whether to retrieve and composes its own
    # query. This field currently accepts at most one entry.
    member retrieval_configs : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveMemoryRetrievalConfig), "retrievalConfigs"

    # Specifies whether the agent-generated answer is written back to the
    # given short-term memory session, and applies only when sessionBinding
    # is set. Valid values:
    #
    # - `DEFAULT` (default) – Specifies that the question and the
    #   agent-generated answer are persisted to the session as a single
    #   event. This value requires generateResponse to be true.
    # - `NONE` – Specifies that the session is left unchanged.
    member persistence_mode : (AWS::BedrockAgentRuntime::AgenticRetrieveMemoryPersistenceMode | ::String), "persistenceMode", converter: AWS::BedrockAgentRuntime::Converters::AgenticRetrieveMemoryPersistenceMode

    define_shape_methods
  end

  # A metadata filter expression, in the form accepted by the AgentCore
  # Memory RetrieveMemoryRecords operation. The expression has a left
  # operand that names the metadata key, an operator, and a right operand.
  # For the EXISTS and NOT_EXISTS operators, omit the right operand.
  class AgenticRetrieveMemoryMetadataFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata key that the expression evaluates.
    member left : AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterLeft::Type, "left", converter: AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterLeft, required: true

    # **Required.**
    # The relationship that the metadata key and value must have for a
    # memory record to match.
    member operator : (AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterOperator | ::String), "operator", converter: AWS::BedrockAgentRuntime::Converters::AgenticRetrieveMemoryMetadataFilterOperator, required: true

    # The value that the expression compares the metadata key against.
    # Supply this value for every operator except EXISTS and NOT_EXISTS.
    member right : AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterRight::Type, "right", converter: AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterRight

    define_shape_methods
  end

  # The left operand of a metadata filter expression. Set exactly one member.
  module AgenticRetrieveMemoryMetadataFilterLeft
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
            "AgenticRetrieveMemoryMetadataFilterLeft",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgenticRetrieveMemoryMetadataFilterLeft",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterLeft::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterLeft.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterLeft.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterLeft.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterLeft.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the relationship that a metadata key and value must have for a
  # memory record to match a filter expression.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterOperator, AgenticRetrieveMemoryMetadataFilterOperator,
    {EqualsTo, "EQUALS_TO", "The EQUALS_TO operator matches memory records whose metadata value equals\nthe supplied value."},
    {Exists, "EXISTS", "The EXISTS operator matches memory records that carry the metadata key,\nwhatever its value. This operator takes no right operand."},
    {NotExists, "NOT_EXISTS", "The NOT_EXISTS operator matches memory records that do not carry the\nmetadata key. This operator takes no right operand."},
    {Before, "BEFORE", "The BEFORE operator matches memory records whose timestamp metadata value\nfalls before the supplied value."},
    {After, "AFTER", "The AFTER operator matches memory records whose timestamp metadata value\nfalls after the supplied value."},
    {Contains, "CONTAINS", "The CONTAINS operator matches memory records whose metadata value contains\nthe supplied value."},
    {GreaterThan, "GREATER_THAN", "The GREATER_THAN operator matches memory records whose numeric metadata\nvalue is greater than the supplied value."},
    {GreaterThanOrEquals, "GREATER_THAN_OR_EQUALS", "The GREATER_THAN_OR_EQUALS operator matches memory records whose numeric\nmetadata value is greater than or equal to the supplied value."},
    {LessThan, "LESS_THAN", "The LESS_THAN operator matches memory records whose numeric metadata value\nis less than the supplied value."},
    {LessThanOrEquals, "LESS_THAN_OR_EQUALS", "The LESS_THAN_OR_EQUALS operator matches memory records whose numeric\nmetadata value is less than or equal to the supplied value."},
  )

  # The right operand of a metadata filter expression. Set exactly one member.
  module AgenticRetrieveMemoryMetadataFilterRight
    module Readers
      define_variant_readers(
        {as_metadata_value, Variants::MetadataValue, AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The value to compare the metadata key against.
      class MetadataValue
        getter value : AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue::Type

        def initialize(@value : AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue::Type)
        end

        include Readers
        override_variant_reader(as_metadata_value, AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue.to_json(value, json)
        end
      end
    end

    alias Type = Variants::MetadataValue | Unknown

    define_variant_factories(
      {metadata_value, MetadataValue, AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue::Type},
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
            "AgenticRetrieveMemoryMetadataFilterRight",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgenticRetrieveMemoryMetadataFilterRight",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterRight::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterRight.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterRight.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterRight.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilterRight.to_json(__v, json) } }
        end
      end
    end
  end

  # A metadata value that a filter expression compares against. Set exactly
  # one member.
  module AgenticRetrieveMemoryMetadataValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_number_value, Variants::NumberValue, ::Float64},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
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

    alias Type = Variants::StringValue | Variants::NumberValue | Variants::StringListValue | Variants::DateTimeValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {number_value, NumberValue, ::Float64},
      {string_list_value, StringListValue, ::Array(::String)},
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
                 when "numberValue"     then Variants::NumberValue.new(pull)
                 when "stringListValue" then Variants::StringListValue.new(pull)
                 when "dateTimeValue"   then Variants::DateTimeValue.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgenticRetrieveMemoryMetadataValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgenticRetrieveMemoryMetadataValue",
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
              in Variants::NumberValue     then "numberValue"
              in Variants::StringListValue then "stringListValue"
              in Variants::DateTimeValue   then "dateTimeValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies whether the agent-generated answer is written back to a
  # short-term memory session.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgenticRetrieveMemoryPersistenceMode, AgenticRetrieveMemoryPersistenceMode,
    {Default, "DEFAULT", "Specifies that the question and the agent-generated answer are persisted\nto the session. This is the default when persistenceMode is omitted."},
    {None, "NONE", "Specifies that the session is left unchanged."},
  )

  # The long-term memory namespace that the agent might retrieve memory
  # records from, and the filters applied to that retrieval. You must
  # specify either namespace or namespacePath.
  class AgenticRetrieveMemoryRetrievalConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The namespace prefix to filter memory records by. The agent retrieves
    # memory records in namespaces that start with the provided prefix. You
    # must specify either namespace or namespacePath.
    member namespace : ::String, "namespace"

    # The parent namespace to use for hierarchical retrievals. The agent
    # retrieves all memory records whose namespace falls under the same
    # parent hierarchy. You must specify either namespace or namespacePath.
    member namespace_path : ::String, "namespacePath"

    # The extraction strategy ID that restricts retrieval to memory records
    # produced by a single strategy. Omit this parameter to retrieve records
    # from every strategy on the memory resource.
    member strategy_id : ::String, "strategyId"

    # The metadata filter expressions that restrict retrieval to matching
    # memory records. You can specify a maximum of 5 expressions.
    member metadata_filters : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveMemoryMetadataFilter), "metadataFilters"

    define_shape_methods
  end

  # A long-term memory retrieval that the agent chose to perform. The record
  # reports the query and the namespace. The corresponding Retrieval step
  # reports the results.
  class AgenticRetrieveMemoryRetrieveDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query that the agent composed.
    member input_query : AWS::BedrockAgentRuntime::AgenticRetrieveMessageContent, "inputQuery", required: true

    # **Required.**
    # The identifier of the AgentCore Memory resource retrieved from.
    member memory_id : ::String, "memoryId", required: true

    # The namespace prefix retrieved from, as supplied in the request. This
    # field is present when the request specified namespace.
    member namespace : ::String, "namespace"

    # The parent namespace retrieved from hierarchically, as supplied in the
    # request. This field is present when the request specified
    # namespacePath.
    member namespace_path : ::String, "namespacePath"

    # The extraction strategy that restricted retrieval, if the request
    # specified one.
    member strategy_id : ::String, "strategyId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_query="
      io << "[REDACTED]"
      io << ", memory_id="
      @memory_id.inspect(io)
      io << ", namespace="
      @namespace.inspect(io)
      io << ", namespace_path="
      @namespace_path.inspect(io)
      io << ", strategy_id="
      @strategy_id.inspect(io)
      io << ">"
    end
  end

  # The short-term memory session that this retrieval reads from and writes
  # to.
  class AgenticRetrieveMemorySessionBinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the end user or agent that the session belongs to.
    # This identifier scopes session history so that one actor's history is
    # never returned for another. You are responsible for sending the
    # correct actor value.
    member actor_id : ::String, "actorId", required: true

    # **Required.**
    # The identifier of the session to restore and continue. You are
    # responsible for sending the correct session value.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # A message in the agentic retrieval conversation.
  class AgenticRetrieveMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content of the message.
    member content : AWS::BedrockAgentRuntime::AgenticRetrieveMessageContent, "content", required: true

    # **Required.**
    # The role of the message sender (e.g., user or assistant).
    member role : (AWS::BedrockAgentRuntime::ConversationRole | ::String), "role", converter: AWS::BedrockAgentRuntime::Converters::ConversationRole, required: true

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

  # The content of an agentic retrieval message.
  class AgenticRetrieveMessageContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The text content of the message.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Policy configuration for agentic retrieval.
  class AgenticRetrievePolicyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for Bedrock guardrails to apply during retrieval.
    member bedrock_guardrail_configuration : AWS::BedrockAgentRuntime::AgenticRetrieveBedrockGuardrailConfiguration, "bedrockGuardrailConfiguration"

    define_shape_methods
  end

  # Configuration for the reranking model.
  class AgenticRetrieveRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of reranking configuration.
    member type_ : (AWS::BedrockAgentRuntime::AgenticRetrieveRerankingConfigurationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::AgenticRetrieveRerankingConfigurationType, required: true

    # The Bedrock reranking model configuration.
    member bedrock_reranking_configuration : AWS::BedrockAgentRuntime::AgenticRetrieveBedrockRerankingConfiguration, "bedrockRerankingConfiguration"

    define_shape_methods
  end

  # The type of reranking configuration.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgenticRetrieveRerankingConfigurationType, AgenticRetrieveRerankingConfigurationType,
    {BedrockRerankingModel, "BEDROCK_RERANKING_MODEL", ""},
  )

  # The type of reranking model.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgenticRetrieveRerankingModelType, AgenticRetrieveRerankingModelType,
    {Custom, "CUSTOM", ""},
    {Managed, "MANAGED", ""},
    {None, "NONE", ""},
  )

  # A chunk of the generated answer text.
  class AgenticRetrieveResponseEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The generated text chunk.
    member text : ::String, "text", required: true

    define_shape_methods
  end

  # An event containing agentic retrieval results.
  class AgenticRetrieveResultEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of retrieved result items.
    member results : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveResultItem), "results", required: true

    # The generated response. Present only when generateResponse is true.
    member generated_response : AWS::BedrockAgentRuntime::AgenticRetrieveGeneratedResponse, "generatedResponse"

    # Opaque continuation token for paginated results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A single item from the agentic retrieval results.
  class AgenticRetrieveResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The retrieved content.
    member content : AWS::BedrockAgentRuntime::RetrievalContent, "content", required: true

    # **Required.**
    # The source retriever that produced this result.
    member source_retriever : AWS::BedrockAgentRuntime::AgenticRetrieveSourceRetriever, "sourceRetriever", required: true

    # Metadata associated with the retrieved item.
    member metadata : ::Hash(::String, ::AWS::Document), "metadata"

    define_shape_methods
  end

  # Metadata about a retrieval source.
  class AgenticRetrieveSourceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the retrieval source.
    member identifier : ::String, "identifier"

    # The type of retrieval source.
    member retrieval_type : (AWS::BedrockAgentRuntime::AgenticRetrieveType | ::String), "retrievalType", converter: AWS::BedrockAgentRuntime::Converters::AgenticRetrieveType

    define_shape_methods
  end

  # A source retriever that produced retrieval results.
  class AgenticRetrieveSourceRetriever
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the source retriever.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  # The status of an agentic retrieval step.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgenticRetrieveStatus, AgenticRetrieveStatus,
    {InProgress, "IN_PROGRESS", "The step is currently in progress."},
    {Succeeded, "SUCCEEDED", "The step completed successfully."},
    {Failed, "FAILED", "The step failed."},
  )

  # The step in the agentic retrieval process.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgenticRetrieveStep, AgenticRetrieveStep,
    {Planning, "Planning", "The planning phase of retrieval."},
    {Retrieval, "Retrieval", "The retrieval phase where data is fetched."},
    {SpeculativeRetrieval, "SpeculativeRetrieval", "A speculative retrieval phase for optimization."},
    {FullDocumentExpansion, "FullDocumentExpansion", "The full document expansion phase."},
    {SessionHistoryLoad, "SessionHistoryLoad", "The phase that restores prior session history from AgentCore Memory\nshort-term memory, before the agent begins work."},
    {CodeExecution, "CodeExecution", "The phase that runs agent-generated code in an isolated sandbox. The code\ncan read documents retrieved earlier in the same request."},
  )

  # Request structure for the agentic retrieve stream operation.
  class AgenticRetrieveStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of messages for the agentic retrieval conversation.
    member messages : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveMessage), "messages", required: true

    # **Required.**
    # The list of retrievers to use for agentic retrieval.
    member retrievers : ::Array(AWS::BedrockAgentRuntime::AgenticRetriever), "retrievers", required: true

    # **Required.**
    # Configuration settings for the agentic retrieval operation.
    member agentic_retrieve_configuration : AWS::BedrockAgentRuntime::AgenticRetrieveConfiguration, "agenticRetrieveConfiguration", required: true

    # Policy configuration for guardrails and content filtering.
    member policy_configuration : AWS::BedrockAgentRuntime::AgenticRetrievePolicyConfiguration, "policyConfiguration"

    # Opaque continuation token for paginated results.
    member next_token : ::String, "nextToken"

    # Contains information about the user making the request. This is used
    # for access control filtering to ensure that retrieval results only
    # include documents the user is authorized to access.
    member user_context : AWS::BedrockAgentRuntime::UserContext, "userContext"

    # The configuration for using an Amazon Bedrock AgentCore Memory
    # resource with this retrieval.
    member memory_configuration : AWS::BedrockAgentRuntime::AgenticRetrieveMemoryConfiguration, "memoryConfiguration"

    # A retrieval instruction to apply to this request.
    member retrieval_instruction_configuration : AWS::BedrockAgentRuntime::AgenticRetrieveInstructionConfiguration, "retrievalInstructionConfiguration"

    # Whether to generate a response based on the retrieved results.
    member generate_response : ::Bool, "generateResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", retrievers="
      io << "[REDACTED]"
      io << ", agentic_retrieve_configuration="
      @agentic_retrieve_configuration.inspect(io)
      io << ", policy_configuration="
      @policy_configuration.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", user_context="
      io << "[REDACTED]"
      io << ", memory_configuration="
      @memory_configuration.inspect(io)
      io << ", retrieval_instruction_configuration="
      @retrieval_instruction_configuration.inspect(io)
      io << ", generate_response="
      @generate_response.inspect(io)
      io << ">"
    end
  end

  # Response structure for the agentic retrieve stream operation.
  class AgenticRetrieveStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # The output stream containing retrieval results and trace events.
    @[::JSON::Field(key: "stream", ignore: true)]
    @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type)? = nil
    define_field_accessors(stream, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type))

    def initialize(
      @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type)) : self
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

  # The streaming output for agentic retrieval, containing results, traces,
  # and errors.
  module AgenticRetrieveStreamResponseOutput
    module Readers
      define_variant_readers(
        {as_result, Variants::Result, AWS::BedrockAgentRuntime::AgenticRetrieveResultEvent},
        {as_trace_event, Variants::TraceEvent, AWS::BedrockAgentRuntime::AgenticRetrieveTraceEvent},
        {as_response_event, Variants::ResponseEvent, AWS::BedrockAgentRuntime::AgenticRetrieveResponseEvent},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentRuntime::ValidationException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
        {as_conflict_exception, Variants::ConflictException, AWS::BedrockAgentRuntime::ConflictException},
        {as_dependency_failed_exception, Variants::DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
        {as_bad_gateway_exception, Variants::BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A retrieval result event containing the retrieved items.
      class Result
        getter value : AWS::BedrockAgentRuntime::AgenticRetrieveResultEvent

        def initialize(@value : AWS::BedrockAgentRuntime::AgenticRetrieveResultEvent)
        end

        include Readers
        override_variant_reader(as_result, AWS::BedrockAgentRuntime::AgenticRetrieveResultEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AgenticRetrieveResultEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A trace event providing visibility into the retrieval process.
      class TraceEvent
        getter value : AWS::BedrockAgentRuntime::AgenticRetrieveTraceEvent

        def initialize(@value : AWS::BedrockAgentRuntime::AgenticRetrieveTraceEvent)
        end

        include Readers
        override_variant_reader(as_trace_event, AWS::BedrockAgentRuntime::AgenticRetrieveTraceEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AgenticRetrieveTraceEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A chunk of the generated answer. Emitted only when generateResponse is
      # true.
      class ResponseEvent
        getter value : AWS::BedrockAgentRuntime::AgenticRetrieveResponseEvent

        def initialize(@value : AWS::BedrockAgentRuntime::AgenticRetrieveResponseEvent)
        end

        include Readers
        override_variant_reader(as_response_event, AWS::BedrockAgentRuntime::AgenticRetrieveResponseEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AgenticRetrieveResponseEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred.
      class InternalServerException
        getter value : AWS::BedrockAgentRuntime::InternalServerException

        def initialize(@value : AWS::BedrockAgentRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request validation failed.
      class ValidationException
        getter value : AWS::BedrockAgentRuntime::ValidationException

        def initialize(@value : AWS::BedrockAgentRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The specified resource was not found.
      class ResourceNotFoundException
        getter value : AWS::BedrockAgentRuntime::ResourceNotFoundException

        def initialize(@value : AWS::BedrockAgentRuntime::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::BedrockAgentRuntime::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The service quota has been exceeded.
      class ServiceQuotaExceededException
        getter value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException

        def initialize(@value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::BedrockAgentRuntime::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ServiceQuotaExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request was throttled.
      class ThrottlingException
        getter value : AWS::BedrockAgentRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockAgentRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Access to the resource was denied.
      class AccessDeniedException
        getter value : AWS::BedrockAgentRuntime::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentRuntime::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentRuntime::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A conflict occurred with the current state of the resource.
      class ConflictException
        getter value : AWS::BedrockAgentRuntime::ConflictException

        def initialize(@value : AWS::BedrockAgentRuntime::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::BedrockAgentRuntime::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A dependency failed during the operation.
      class DependencyFailedException
        getter value : AWS::BedrockAgentRuntime::DependencyFailedException

        def initialize(@value : AWS::BedrockAgentRuntime::DependencyFailedException)
        end

        include Readers
        override_variant_reader(as_dependency_failed_exception, AWS::BedrockAgentRuntime::DependencyFailedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::DependencyFailedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A bad gateway error occurred.
      class BadGatewayException
        getter value : AWS::BedrockAgentRuntime::BadGatewayException

        def initialize(@value : AWS::BedrockAgentRuntime::BadGatewayException)
        end

        include Readers
        override_variant_reader(as_bad_gateway_exception, AWS::BedrockAgentRuntime::BadGatewayException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::BadGatewayException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Result | Variants::TraceEvent | Variants::ResponseEvent | Variants::InternalServerException | Variants::ValidationException | Variants::ResourceNotFoundException | Variants::ServiceQuotaExceededException | Variants::ThrottlingException | Variants::AccessDeniedException | Variants::ConflictException | Variants::DependencyFailedException | Variants::BadGatewayException | Unknown

    define_variant_factories(
      {result, Result, AWS::BedrockAgentRuntime::AgenticRetrieveResultEvent},
      {trace_event, TraceEvent, AWS::BedrockAgentRuntime::AgenticRetrieveTraceEvent},
      {response_event, ResponseEvent, AWS::BedrockAgentRuntime::AgenticRetrieveResponseEvent},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
      {validation_exception, ValidationException, AWS::BedrockAgentRuntime::ValidationException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
      {conflict_exception, ConflictException, AWS::BedrockAgentRuntime::ConflictException},
      {dependency_failed_exception, DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
      {bad_gateway_exception, BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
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
                 when "traceEvent"                    then Variants::TraceEvent.new(pull)
                 when "responseEvent"                 then Variants::ResponseEvent.new(pull)
                 when "internalServerException"       then Variants::InternalServerException.new(pull)
                 when "validationException"           then Variants::ValidationException.new(pull)
                 when "resourceNotFoundException"     then Variants::ResourceNotFoundException.new(pull)
                 when "serviceQuotaExceededException" then Variants::ServiceQuotaExceededException.new(pull)
                 when "throttlingException"           then Variants::ThrottlingException.new(pull)
                 when "accessDeniedException"         then Variants::AccessDeniedException.new(pull)
                 when "conflictException"             then Variants::ConflictException.new(pull)
                 when "dependencyFailedException"     then Variants::DependencyFailedException.new(pull)
                 when "badGatewayException"           then Variants::BadGatewayException.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgenticRetrieveStreamResponseOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgenticRetrieveStreamResponseOutput",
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
              in Variants::TraceEvent                    then "traceEvent"
              in Variants::ResponseEvent                 then "responseEvent"
              in Variants::InternalServerException       then "internalServerException"
              in Variants::ValidationException           then "validationException"
              in Variants::ResourceNotFoundException     then "resourceNotFoundException"
              in Variants::ServiceQuotaExceededException then "serviceQuotaExceededException"
              in Variants::ThrottlingException           then "throttlingException"
              in Variants::AccessDeniedException         then "accessDeniedException"
              in Variants::ConflictException             then "conflictException"
              in Variants::DependencyFailedException     then "dependencyFailedException"
              in Variants::BadGatewayException           then "badGatewayException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # A trace event providing visibility into the agentic retrieval process.
  class AgenticRetrieveTraceEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the trace event.
    member id : ::String, "id", required: true

    # **Required.**
    # The timestamp when the trace event occurred.
    member timestamp : ::Int64, "timestamp", required: true

    # **Required.**
    # The attributes describing the trace event details.
    member attributes : AWS::BedrockAgentRuntime::AgenticRetrieveTraceEventAttributes, "attributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Attributes describing the details of an agentic retrieval trace event.
  class AgenticRetrieveTraceEventAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current step in the retrieval process.
    member step : (AWS::BedrockAgentRuntime::AgenticRetrieveStep | ::String), "step", converter: AWS::BedrockAgentRuntime::Converters::AgenticRetrieveStep, required: true

    # **Required.**
    # The status of the current step.
    member status : (AWS::BedrockAgentRuntime::AgenticRetrieveStatus | ::String), "status", converter: AWS::BedrockAgentRuntime::Converters::AgenticRetrieveStatus, required: true

    # **Required.**
    # A human-readable message describing the trace event.
    member message : ::String, "message", required: true

    # The list of actions taken during this step.
    member actions : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveAction), "actions"

    # Warnings generated during this step.
    member warnings : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveWarning::Type), "warnings", converter: AWS::BedrockAgentRuntime::AgenticRetrieveWarning::JSONArrayConverter

    # Failures that occurred during this step.
    member failures : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveFailure), "failures"

    # Metadata about the retrieval sources used.
    member retrieval_metadata : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveSourceMetadata), "retrievalMetadata"

    # The retrieval results from this step.
    member retrieval_response : ::Array(AWS::BedrockAgentRuntime::AgenticRetrieveTraceResultItem), "retrievalResponse"

    # The agent reports the retrieval instruction applied to this request on
    # the first planning step.
    member applied_instruction : AWS::BedrockAgentRuntime::AgenticRetrieveAppliedInstruction, "appliedInstruction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " step="
      @step.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", actions="
      io << "[REDACTED]"
      io << ", warnings="
      @warnings.inspect(io)
      io << ", failures="
      @failures.inspect(io)
      io << ", retrieval_metadata="
      @retrieval_metadata.inspect(io)
      io << ", retrieval_response="
      @retrieval_response.inspect(io)
      io << ", applied_instruction="
      @applied_instruction.inspect(io)
      io << ">"
    end
  end

  # A result item from an agentic retrieval trace.
  class AgenticRetrieveTraceResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retrieved content.
    member content : AWS::BedrockAgentRuntime::RetrievalContent, "content"

    # Metadata associated with the retrieved item.
    member metadata : ::Hash(::String, ::AWS::Document), "metadata"

    # The source retriever that produced this result.
    member source_retriever : AWS::BedrockAgentRuntime::AgenticRetrieveSourceRetriever, "sourceRetriever"

    define_shape_methods
  end

  # The type of retrieval source.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AgenticRetrieveType, AgenticRetrieveType,
    {BedrockKnowledgeBase, "BedrockKnowledgeBase", "A Bedrock knowledge base retrieval source."},
    {BedrockAgentCoreMemory, "BedrockAgentCoreMemory", "An AgentCore Memory resource. Long-term memory retrievals report under the\nRetrieval step with this source type."},
  )

  # A warning generated during agentic retrieval.
  module AgenticRetrieveWarning
    module Readers
      define_variant_readers(
        {as_message, Variants::Message, AWS::BedrockAgentRuntime::AgenticRetrieveWarningMessage},
        {as_guardrail, Variants::Guardrail, AWS::BedrockAgentRuntime::AgenticRetrieveGuardrailWarning},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A general warning message.
      class Message
        getter value : AWS::BedrockAgentRuntime::AgenticRetrieveWarningMessage

        def initialize(@value : AWS::BedrockAgentRuntime::AgenticRetrieveWarningMessage)
        end

        include Readers
        override_variant_reader(as_message, AWS::BedrockAgentRuntime::AgenticRetrieveWarningMessage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AgenticRetrieveWarningMessage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A warning from a guardrail evaluation.
      class Guardrail
        getter value : AWS::BedrockAgentRuntime::AgenticRetrieveGuardrailWarning

        def initialize(@value : AWS::BedrockAgentRuntime::AgenticRetrieveGuardrailWarning)
        end

        include Readers
        override_variant_reader(as_guardrail, AWS::BedrockAgentRuntime::AgenticRetrieveGuardrailWarning)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AgenticRetrieveGuardrailWarning.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Message | Variants::Guardrail | Unknown

    define_variant_factories(
      {message, Message, AWS::BedrockAgentRuntime::AgenticRetrieveWarningMessage},
      {guardrail, Guardrail, AWS::BedrockAgentRuntime::AgenticRetrieveGuardrailWarning},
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
                 when "message"   then Variants::Message.new(pull)
                 when "guardrail" then Variants::Guardrail.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AgenticRetrieveWarning",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AgenticRetrieveWarning",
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
              in Variants::Message   then "message"
              in Variants::Guardrail then "guardrail"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::AgenticRetrieveWarning::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::AgenticRetrieveWarning.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::AgenticRetrieveWarning.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::AgenticRetrieveWarning.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::AgenticRetrieveWarning.to_json(__v, json) } }
        end
      end
    end
  end

  # A general warning message from agentic retrieval.
  class AgenticRetrieveWarningMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The warning message text.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # A retriever used in agentic retrieval.
  class AgenticRetriever
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for this retriever.
    member configuration : AWS::BedrockAgentRuntime::RetrieverConfiguration::Type, "configuration", converter: AWS::BedrockAgentRuntime::RetrieverConfiguration, required: true

    # A description of the retriever's purpose.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ">"
    end
  end

  # An event in which the prompt was analyzed in preparation for
  # optimization.
  class AnalyzePromptEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the analysis of the prompt.
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the API operation that the agent predicts
  # should be called.
  #
  # This data type is used in the following API operations:
  #
  # - In the `returnControl` field of the [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  class ApiInvocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action group that the API operation belongs to.
    member action_group : ::String, "actionGroup", required: true

    # The HTTP method of the API operation.
    member http_method : ::String, "httpMethod"

    # The path to the API operation.
    member api_path : ::String, "apiPath"

    # The parameters to provide for the API request, as the agent elicited
    # from the user.
    member parameters : ::Array(AWS::BedrockAgentRuntime::ApiParameter), "parameters"

    # The request body to provide for the API request, as the agent elicited
    # from the user.
    member request_body : AWS::BedrockAgentRuntime::ApiRequestBody, "requestBody"

    # Contains information about the API operation to invoke.
    member action_invocation_type : (AWS::BedrockAgentRuntime::ActionInvocationType | ::String), "actionInvocationType", converter: AWS::BedrockAgentRuntime::Converters::ActionInvocationType

    # The agent's ID.
    member agent_id : ::String, "agentId"

    # The agent collaborator's name.
    member collaborator_name : ::String, "collaboratorName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_group="
      @action_group.inspect(io)
      io << ", http_method="
      @http_method.inspect(io)
      io << ", api_path="
      io << "[REDACTED]"
      io << ", parameters="
      @parameters.inspect(io)
      io << ", request_body="
      @request_body.inspect(io)
      io << ", action_invocation_type="
      @action_invocation_type.inspect(io)
      io << ", agent_id="
      @agent_id.inspect(io)
      io << ", collaborator_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about a parameter to provide to the API request.
  #
  # This data type is used in the following API operations:
  #
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  class ApiParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member name : ::String, "name"

    # The data type for the parameter.
    member type_ : ::String, "type"

    # The value of the parameter.
    member value : ::String, "value"

    define_shape_methods
  end

  # The request body to provide for the API request, as the agent elicited
  # from the user.
  #
  # This data type is used in the following API operations:
  #
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  class ApiRequestBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the request body. The key of the object in this field
    # is a media type defining the format of the request body.
    member content : ::Hash(::String, AWS::BedrockAgentRuntime::PropertyParameters), "content"

    define_shape_methods
  end

  # Contains information about the API operation that was called from the
  # action group and the response body that was returned.
  #
  # This data type is used in the following API operations:
  #
  # - In the `returnControlInvocationResults` of the [InvokeAgent
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_RequestSyntax)
  class ApiResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action group that the API operation belongs to.
    member action_group : ::String, "actionGroup", required: true

    # The HTTP method for the API operation.
    member http_method : ::String, "httpMethod"

    # The path to the API operation.
    member api_path : ::String, "apiPath"

    # Controls the API operations or functions to invoke based on the user
    # confirmation.
    member confirmation_state : (AWS::BedrockAgentRuntime::ConfirmationState | ::String), "confirmationState", converter: AWS::BedrockAgentRuntime::Converters::ConfirmationState

    # Controls the final response state returned to end user when
    # API/Function execution failed. When this state is FAILURE, the request
    # would fail with dependency failure exception. When this state is
    # REPROMPT, the API/function response will be sent to model for
    # re-prompt
    member response_state : (AWS::BedrockAgentRuntime::ResponseState | ::String), "responseState", converter: AWS::BedrockAgentRuntime::Converters::ResponseState

    # http status code from API execution response (for example: 200, 400,
    # 500).
    member http_status_code : ::Int32, "httpStatusCode"

    # The response body from the API operation. The key of the object is the
    # content type (currently, only `TEXT` is supported). The response may
    # be returned directly or from the Lambda function.
    member response_body : ::Hash(::String, AWS::BedrockAgentRuntime::ContentBody), "responseBody"

    # The agent's ID.
    member agent_id : ::String, "agentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_group="
      @action_group.inspect(io)
      io << ", http_method="
      @http_method.inspect(io)
      io << ", api_path="
      io << "[REDACTED]"
      io << ", confirmation_state="
      @confirmation_state.inspect(io)
      io << ", response_state="
      @response_state.inspect(io)
      io << ", http_status_code="
      @http_status_code.inspect(io)
      io << ", response_body="
      @response_body.inspect(io)
      io << ", agent_id="
      @agent_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::AttributeType, AttributeType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
    {Boolean, "BOOLEAN", ""},
    {StringList, "STRING_LIST", ""},
  )

  # Contains citations for a part of an agent response.
  class Attribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of citations and related information for a part of an agent
    # response.
    member citations : ::Array(AWS::BedrockAgentRuntime::Citation), "citations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " citations="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an audio segment retrieved from a knowledge
  # base, including its location and transcription.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_ResponseSyntax)
  #   – in the `audio` field
  class AudioSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 URI where this specific audio segment is stored in the
    # multimodal storage destination.
    member s3_uri : ::String, "s3Uri", required: true

    # The text transcription of the audio segment content.
    member transcription : ::String, "transcription"

    define_shape_methods
  end

  struct BadGatewayExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the dependency that caused the issue, such as Amazon
    # Bedrock, Lambda, or STS.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # There was an issue with a dependency due to a server issue. Retry your
  # request.
  class BadGatewayException < ServiceError
    json_error BadGatewayExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for a Bedrock foundation model.
  class BedrockFoundationModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model configuration containing the model ARN.
    member model_configuration : AWS::BedrockAgentRuntime::BedrockFoundationModelModelConfiguration, "modelConfiguration", required: true

    define_shape_methods
  end

  # Model configuration for a Bedrock foundation model.
  class BedrockFoundationModelModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Bedrock foundation model.
    member model_arn : ::String, "modelArn", required: true

    define_shape_methods
  end

  # Settings for a model called with InvokeAgent.
  class BedrockModelConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The performance configuration for the model.
    member performance_config : AWS::BedrockAgentRuntime::PerformanceConfiguration, "performanceConfig"

    define_shape_methods
  end

  # Contains configurations for an Amazon Bedrock reranker model.
  class BedrockRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains configurations for a reranker model.
    member model_configuration : AWS::BedrockAgentRuntime::BedrockRerankingModelConfiguration, "modelConfiguration", required: true

    # The number of results to return after reranking.
    member number_of_results : ::Int32, "numberOfResults"

    define_shape_methods
  end

  # Contains configurations for a reranker model.
  class BedrockRerankingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the reranker model.
    member model_arn : ::String, "modelArn", required: true

    # A JSON object whose keys are request fields for the model and whose
    # values are values for those fields.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods
  end

  # A block of content that you pass to, or receive from, a Amazon Bedrock
  # session in an invocation step. You pass the content to a session in the
  # `payLoad` of the
  # [PutInvocationStep](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_PutInvocationStep.html)
  # API operation. You retrieve the content with the
  # [GetInvocationStep](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_GetInvocationStep.html)
  # API operation.
  #
  # For more information about sessions, see [Store and retrieve conversation
  # history and context with Amazon Bedrock
  # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
  module BedrockSessionContentBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_image, Variants::Image, AWS::BedrockAgentRuntime::ImageBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The text in the invocation step.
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

      # The image in the invocation step.
      class Image
        getter value : AWS::BedrockAgentRuntime::ImageBlock

        def initialize(@value : AWS::BedrockAgentRuntime::ImageBlock)
        end

        include Readers
        override_variant_reader(as_image, AWS::BedrockAgentRuntime::ImageBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ImageBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::Image | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {image, Image, AWS::BedrockAgentRuntime::ImageBlock},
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
            "BedrockSessionContentBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BedrockSessionContentBlock",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::BedrockSessionContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::BedrockSessionContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::BedrockSessionContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::BedrockSessionContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::BedrockSessionContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # This property contains the document to chat with, along with its
  # attributes.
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

  # The property contains the file to chat with, along with its attributes.
  class ByteContentFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The MIME type of data contained in the file used for chat.
    member media_type : ::String, "mediaType", required: true

    # **Required.**
    # The raw bytes of the file to attach. The maximum size of all files
    # that is attached is 10MB. You can attach a maximum of 5 files.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_type="
      @media_type.inspect(io)
      io << ", data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a caller.
  module Caller
    module Readers
      define_variant_readers(
        {as_agent_alias_arn, Variants::AgentAliasArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The caller's agent alias ARN.
      class AgentAliasArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_agent_alias_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentAliasArn | Unknown

    define_variant_factories(
      {agent_alias_arn, AgentAliasArn, ::String},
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
                 when "agentAliasArn" then Variants::AgentAliasArn.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Caller",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Caller",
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
              in Variants::AgentAliasArn then "agentAliasArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::Caller::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::Caller.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::Caller.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::Caller.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::Caller.to_json(__v, json) } }
        end
      end
    end
  end

  class CheckIngestedDocumentAclRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that contains the
    # document.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source that contains the document.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The unique identifier of the document to check access for.
    member document_id : ::String, "documentId", required: true

    # **Required.**
    # The context object containing identity information for access control
    # filtering, including user ID and optional group memberships used to
    # evaluate the document access control list (ACL).
    member user_context : AWS::BedrockAgentRuntime::UserContext, "userContext", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", data_source_id="
      @data_source_id.inspect(io)
      io << ", document_id="
      @document_id.inspect(io)
      io << ", user_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CheckIngestedDocumentAclResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the user has access to the document based on the
    # ingested access control list (ACL). Returns `true` if the user is
    # allowed access, and `false` otherwise.
    member has_access : ::Bool, "hasAccess", required: true

    define_shape_methods
  end

  # An object containing a segment of the generated response that is based
  # on a source in the knowledge base, alongside information about the
  # source.
  #
  # This data type is used in the following API operations:
  #
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `citations` field
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `citations` field
  class Citation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the generated response and metadata
    member generated_response_part : AWS::BedrockAgentRuntime::GeneratedResponsePart, "generatedResponsePart"

    # Contains metadata about the sources cited for the generated response.
    member retrieved_references : ::Array(AWS::BedrockAgentRuntime::RetrievedReference), "retrievedReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " generated_response_part="
      io << "[REDACTED]"
      io << ", retrieved_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A citation event.
  class CitationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated since 2024-12-17.** Citation is deprecated. Please use
    # GeneratedResponsePart and RetrievedReferences for citation event.
    #
    # The citation.
    member citation : AWS::BedrockAgentRuntime::Citation, "citation"

    # The generated response to the citation event.
    member generated_response_part : AWS::BedrockAgentRuntime::GeneratedResponsePart, "generatedResponsePart"

    # The retrieved references of the citation event.
    member retrieved_references : ::Array(AWS::BedrockAgentRuntime::RetrievedReference), "retrievedReferences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " citation="
      io << "[REDACTED]"
      io << ", generated_response_part="
      io << "[REDACTED]"
      io << ", retrieved_references="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the code interpreter being invoked.
  class CodeInterpreterInvocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code for the code interpreter to use.
    member code : ::String, "code"

    # Files that are uploaded for code interpreter to use.
    member files : ::Array(::String), "files"

    define_shape_methods
  end

  # Contains the JSON-formatted string returned by the API invoked by the
  # code interpreter.
  class CodeInterpreterInvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the successful output returned from code execution
    member execution_output : ::String, "executionOutput"

    # Contains the error returned from code execution.
    member execution_error : ::String, "executionError"

    # Contains output files, if generated by code execution.
    member files : ::Array(::String), "files"

    # Indicates if the execution of the code timed out.
    member execution_timeout : ::Bool, "executionTimeout"

    # Contains information about the output from the code interpreter.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_output="
      @execution_output.inspect(io)
      io << ", execution_error="
      @execution_error.inspect(io)
      io << ", files="
      @files.inspect(io)
      io << ", execution_timeout="
      @execution_timeout.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # List of inline collaborators.
  class Collaborator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The foundation model used by the inline collaborator agent.
    member foundation_model : ::String, "foundationModel", required: true

    # **Required.**
    # Instruction that tell the inline collaborator agent what it should do
    # and how it should interact with users.
    member instruction : ::String, "instruction", required: true

    # The Amazon Resource Name (ARN) of the AWS KMS key that encrypts the
    # inline collaborator.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # The number of seconds for which the Amazon Bedrock keeps information
    # about the user's conversation with the inline collaborator agent.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Bedrock deletes any data provided before the timeout.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # List of action groups with each action group defining tasks the inline
    # collaborator agent needs to carry out.
    member action_groups : ::Array(AWS::BedrockAgentRuntime::AgentActionGroup), "actionGroups"

    # Knowledge base associated with the inline collaborator agent.
    member knowledge_bases : ::Array(AWS::BedrockAgentRuntime::KnowledgeBase), "knowledgeBases"

    # Details of the guardwrail associated with the inline collaborator.
    member guardrail_configuration : AWS::BedrockAgentRuntime::GuardrailConfigurationWithArn, "guardrailConfiguration"

    # Contains configurations to override prompt templates in different
    # parts of an inline collaborator sequence. For more information, see
    # [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    member prompt_override_configuration : AWS::BedrockAgentRuntime::PromptOverrideConfiguration, "promptOverrideConfiguration"

    # Defines how the inline supervisor agent handles information across
    # multiple collaborator agents to coordinate a final response.
    member agent_collaboration : (AWS::BedrockAgentRuntime::AgentCollaboration | ::String), "agentCollaboration", converter: AWS::BedrockAgentRuntime::Converters::AgentCollaboration

    # Settings of the collaborator agent.
    member collaborator_configurations : ::Array(AWS::BedrockAgentRuntime::CollaboratorConfiguration), "collaboratorConfigurations"

    # Name of the inline collaborator agent which must be the same name as
    # specified for `collaboratorName`.
    member agent_name : ::String, "agentName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " foundation_model="
      @foundation_model.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", idle_session_ttl_in_seconds="
      @idle_session_ttl_in_seconds.inspect(io)
      io << ", action_groups="
      io << "[REDACTED]"
      io << ", knowledge_bases="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", prompt_override_configuration="
      io << "[REDACTED]"
      io << ", agent_collaboration="
      @agent_collaboration.inspect(io)
      io << ", collaborator_configurations="
      io << "[REDACTED]"
      io << ", agent_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Settings of an inline collaborator agent.
  class CollaboratorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the inline collaborator agent which must be the same name as
    # specified for `agentName`.
    member collaborator_name : ::String, "collaboratorName", required: true

    # **Required.**
    # Instructions that tell the inline collaborator agent what it should do
    # and how it should interact with users.
    member collaborator_instruction : ::String, "collaboratorInstruction", required: true

    # The Amazon Resource Name (ARN) of the inline collaborator agent.
    member agent_alias_arn : ::String, "agentAliasArn"

    # A relay conversation history for the inline collaborator agent.
    member relay_conversation_history : (AWS::BedrockAgentRuntime::RelayConversationHistory | ::String), "relayConversationHistory", converter: AWS::BedrockAgentRuntime::Converters::RelayConversationHistory

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " collaborator_name="
      io << "[REDACTED]"
      io << ", collaborator_instruction="
      io << "[REDACTED]"
      io << ", agent_alias_arn="
      @agent_alias_arn.inspect(io)
      io << ", relay_conversation_history="
      @relay_conversation_history.inspect(io)
      io << ">"
    end
  end

  # Contains information about a condition evaluation result during a flow
  # execution. This event is generated when a condition node in the flow
  # evaluates its conditions.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class ConditionResultEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the condition node that evaluated the conditions.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The timestamp when the condition evaluation occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A list of conditions that were satisfied during the evaluation.
    member satisfied_conditions : ::Array(AWS::BedrockAgentRuntime::SatisfiedCondition), "satisfiedConditions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", satisfied_conditions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ConfirmationState, ConfirmationState,
    {Confirm, "CONFIRM", ""},
    {Deny, "DENY", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a conflict performing an operation. Resolve the conflict and
  # retry your request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # A content block.
  module ContentBlock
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
      # The block's text.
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
              in Variants::Text then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::ContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::ContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::ContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::ContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::ContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the body of the API response.
  #
  # This data type is used in the following API operations:
  #
  # - In the `returnControlInvocationResults` field of the [InvokeAgent
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_RequestSyntax)
  class ContentBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the API response.
    member body : ::String, "body"

    # Lists details, including format and source, for the image in the
    # response from the function call. You can specify only one image and
    # the function in the `returnControlInvocationResults` must be a
    # computer use action. For more information, see [Configure an Amazon
    # Bedrock Agent to complete tasks with computer use
    # tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agent-computer-use.html).
    member images : ::Array(AWS::BedrockAgentRuntime::ImageInput), "images"

    define_shape_methods
  end

  # A conversation history.
  class ConversationHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The conversation's messages.
    member messages : ::Array(AWS::BedrockAgentRuntime::Message), "messages"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ConversationRole, ConversationRole,
    {User, "user", ""},
    {Assistant, "assistant", ""},
  )

  class CreateInvocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique identifier for the invocation in UUID format.
    member invocation_id : ::String, "invocationId"

    # A description for the interactions in the invocation. For example,
    # "User asking about weather in Seattle".
    member description : ::String, "description"

    # **Required.**
    # The unique identifier for the associated session for the invocation.
    # You can specify either the session's `sessionId` or its Amazon
    # Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class CreateInvocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the session associated with the invocation.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The unique identifier for the invocation.
    member invocation_id : ::String, "invocationId", required: true

    # **Required.**
    # The timestamp for when the invocation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class CreateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of key-value pairs containing attributes to be persisted across
    # the session. For example, the user's ID, their language preference,
    # and the type of device they are using.
    member session_metadata : ::Hash(::String, ::String), "sessionMetadata"

    # The Amazon Resource Name (ARN) of the KMS key to use to encrypt the
    # session data. The user or role creating the session must have
    # permission to use the key. For more information, see [Amazon Bedrock
    # session
    # encryption](https://docs.aws.amazon.com/bedrock/latest/userguide/session-encryption.html).
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # Specify the key-value pairs for the tags that you want to attach to
    # the session.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The current status of the session.
    member session_status : (AWS::BedrockAgentRuntime::SessionStatus | ::String), "sessionStatus", converter: AWS::BedrockAgentRuntime::Converters::SessionStatus, required: true

    # **Required.**
    # The timestamp for when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::CreationMode, CreationMode,
    {Default, "DEFAULT", ""},
    {Overridden, "OVERRIDDEN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::CustomControlMethod, CustomControlMethod,
    {ReturnControl, "RETURN_CONTROL", ""},
  )

  # Contains details of the custom orchestration configured for the agent.
  class CustomOrchestration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The structure of the executor invoking the actions in custom
    # orchestration.
    member executor : AWS::BedrockAgentRuntime::OrchestrationExecutor::Type, "executor", converter: AWS::BedrockAgentRuntime::OrchestrationExecutor

    define_shape_methods
  end

  # The trace behavior for the custom orchestration.
  class CustomOrchestrationTrace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # The event details used with the custom orchestration.
    member event : AWS::BedrockAgentRuntime::CustomOrchestrationTraceEvent, "event"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The event in the custom orchestration sequence. Events are the responses
  # which the custom orchestration Lambda function sends as response to the
  # agent.
  class CustomOrchestrationTraceEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text that prompted the event at this step.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteAgentMemoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent to which the alias belongs.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The unique identifier of an alias of an agent.
    member agent_alias_id : ::String, "agentAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentAliasId"}

    # The unique identifier of the memory.
    member memory_id : ::String, "memoryId", ignore_serialize: true, http: {location: :query, wire: "memoryId"}

    # The unique session identifier of the memory.
    member session_id : ::String, "sessionId", ignore_serialize: true, http: {location: :query, wire: "sessionId"}

    define_shape_methods
  end

  class DeleteAgentMemoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the session to be deleted. You can specify
    # either the session's `sessionId` or its Amazon Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class DeleteSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DependencyFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The name of the dependency that caused the issue, such as Amazon
    # Bedrock, Lambda, or STS.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # There was an issue with a dependency. Check the resource configurations
  # and retry the request.
  class DependencyFailedException < ServiceError
    json_error DependencyFailedExceptionPayload, message: message, message_key: "message"
  end

  # The access control list for a document, containing allow and deny
  # membership lists. Each list specifies conditions that determine which
  # users and groups are granted or denied access.
  class DocumentAcl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of principals allowed access to the document.
    member allow_list : AWS::BedrockAgentRuntime::DocumentAclMembership, "allowList"

    # The list of principals denied access to the document.
    member deny_list : AWS::BedrockAgentRuntime::DocumentAclMembership, "denyList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allow_list="
      io << "[REDACTED]"
      io << ", deny_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A condition within a document access control list (ACL) membership,
  # specifying users and groups that are evaluated together.
  class DocumentAclCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical operator for combining users and groups within this
    # condition. Valid values: `AND` – Both a user match and a group match
    # are required. `OR` – Either a user match or a group match is
    # sufficient.
    member condition_operator : (AWS::BedrockAgentRuntime::DocumentAclMemberRelation | ::String), "conditionOperator", converter: AWS::BedrockAgentRuntime::Converters::DocumentAclMemberRelation

    # The list of user entries in this condition.
    member users : ::Array(AWS::BedrockAgentRuntime::DocumentAclUser), "users"

    # The list of group entries in this condition.
    member groups : ::Array(AWS::BedrockAgentRuntime::DocumentAclGroup), "groups"

    define_shape_methods
  end

  # A group entry within a document access control list (ACL) condition.
  class DocumentAclGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the group.
    member id : ::String, "id", required: true

    # **Required.**
    # The membership type indicating the scope of the group entry.
    member type_ : (AWS::BedrockAgentRuntime::DocumentAclMembershipType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::DocumentAclMembershipType, required: true

    define_shape_methods
  end

  # The logical relation for combining access control list (ACL) membership
  # conditions.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::DocumentAclMemberRelation, DocumentAclMemberRelation,
    {And, "AND", ""},
    {Or, "OR", ""},
  )

  # The membership entry for a document access control list (ACL),
  # containing conditions and their logical relation.
  class DocumentAclMembership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical relation between conditions. Valid values: `AND` – All
    # conditions must match. `OR` – At least one condition must match.
    member member_relation : (AWS::BedrockAgentRuntime::DocumentAclMemberRelation | ::String), "memberRelation", converter: AWS::BedrockAgentRuntime::Converters::DocumentAclMemberRelation

    # The list of conditions that determine membership.
    member conditions : ::Array(AWS::BedrockAgentRuntime::DocumentAclCondition), "conditions"

    define_shape_methods
  end

  # The scope type for a document access control list (ACL) membership
  # condition. Valid values: `KNOWLEDGE_BASE` – The entry applies at the
  # knowledge base level. `DATA_SOURCE` – The entry applies at the data
  # source level.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::DocumentAclMembershipType, DocumentAclMembershipType,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {DataSource, "DATA_SOURCE", ""},
  )

  # A user entry within a document access control list (ACL) condition.
  class DocumentAclUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the user.
    member id : ::String, "id", required: true

    # **Required.**
    # The membership type indicating the scope of the user entry.
    member type_ : (AWS::BedrockAgentRuntime::DocumentAclMembershipType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::DocumentAclMembershipType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::DocumentOutputFormat, DocumentOutputFormat,
    {Raw, "RAW", ""},
    {Extracted, "EXTRACTED", ""},
  )

  class EndSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the session to end. You can specify either
    # the session's `sessionId` or its Amazon Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class EndSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session you ended.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session you ended.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The current status of the session you ended.
    member session_status : (AWS::BedrockAgentRuntime::SessionStatus | ::String), "sessionStatus", converter: AWS::BedrockAgentRuntime::Converters::SessionStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ExecutionType, ExecutionType,
    {Lambda, "LAMBDA", ""},
    {ReturnControl, "RETURN_CONTROL", ""},
  )

  # The unique external source of the content contained in the wrapper
  # object.
  class ExternalSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source type of the external source wrapper object.
    member source_type : (AWS::BedrockAgentRuntime::ExternalSourceType | ::String), "sourceType", converter: AWS::BedrockAgentRuntime::Converters::ExternalSourceType, required: true

    # The S3 location of the external source wrapper object.
    member s3_location : AWS::BedrockAgentRuntime::S3ObjectDoc, "s3Location"

    # The identifier, contentType, and data of the external source wrapper
    # object.
    member byte_content : AWS::BedrockAgentRuntime::ByteContentDoc, "byteContent"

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ExternalSourceType, ExternalSourceType,
    {S3, "S3", ""},
    {ByteContent, "BYTE_CONTENT", ""},
  )

  # Contains the generation configuration of the external source wrapper
  # object.
  class ExternalSourcesGenerationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contain the textPromptTemplate string for the external source wrapper
    # object.
    member prompt_template : AWS::BedrockAgentRuntime::PromptTemplate, "promptTemplate"

    # The configuration details for the guardrail.
    member guardrail_configuration : AWS::BedrockAgentRuntime::GuardrailConfiguration, "guardrailConfiguration"

    # Configuration settings for inference when using RetrieveAndGenerate to
    # generate responses while using an external source.
    member inference_config : AWS::BedrockAgentRuntime::InferenceConfig, "inferenceConfig"

    # Additional model parameters and their corresponding values not
    # included in the textInferenceConfig structure for an external source.
    # Takes in custom model parameters specific to the language model being
    # used.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    # The latency configuration for the model.
    member performance_config : AWS::BedrockAgentRuntime::PerformanceConfiguration, "performanceConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_template="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", inference_config="
      @inference_config.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ">"
    end
  end

  # The configurations of the external source wrapper object in the
  # `retrieveAndGenerate` function.
  class ExternalSourcesRetrieveAndGenerateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model Amazon Resource Name (ARN) for the external source wrapper
    # object in the `retrieveAndGenerate` function.
    member model_arn : ::String, "modelArn", required: true

    # **Required.**
    # The document for the external source wrapper object in the
    # `retrieveAndGenerate` function.
    member sources : ::Array(AWS::BedrockAgentRuntime::ExternalSource), "sources", required: true

    # The prompt used with the external source wrapper object with the
    # `retrieveAndGenerate` function.
    member generation_configuration : AWS::BedrockAgentRuntime::ExternalSourcesGenerationConfiguration, "generationConfiguration"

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

  # Contains information about the failure of the interaction.
  class FailureTrace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # The reason the interaction failed.
    member failure_reason : ::String, "failureReason"

    # The failure code for the trace.
    member failure_code : ::Int32, "failureCode"

    # Information about the failure that occurred.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", failure_reason="
      io << "[REDACTED]"
      io << ", failure_code="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information for a metadata field to include in or exclude from
  # consideration when reranking.
  class FieldForReranking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a metadata field to include in or exclude from
    # consideration when reranking.
    member field_name : ::String, "fieldName", required: true

    define_shape_methods
  end

  # Contains intermediate response for code interpreter if any files have
  # been generated.
  class FilePart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Files containing intermediate response for the user.
    member files : ::Array(AWS::BedrockAgentRuntime::OutputFile), "files"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " files="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The source file of the content contained in the wrapper object.
  class FileSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source type of the files to attach.
    member source_type : (AWS::BedrockAgentRuntime::FileSourceType | ::String), "sourceType", converter: AWS::BedrockAgentRuntime::Converters::FileSourceType, required: true

    # The s3 location of the files to attach.
    member s3_location : AWS::BedrockAgentRuntime::S3ObjectFile, "s3Location"

    # The data and the text of the attached files.
    member byte_content : AWS::BedrockAgentRuntime::ByteContentFile, "byteContent"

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FileSourceType, FileSourceType,
    {S3, "S3", ""},
    {ByteContent, "BYTE_CONTENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FileUseCase, FileUseCase,
    {CodeInterpreter, "CODE_INTERPRETER", ""},
    {Chat, "CHAT", ""},
  )

  # Specifies the name that the metadata attribute must match and the value
  # to which to compare the value of the metadata attribute. For more
  # information, see [Query
  # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  class FilterAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that the metadata attribute must match.
    member key : ::String, "key", required: true

    # **Required.**
    # The value to which to compare the value of the metadata attribute.
    member value : ::AWS::Document, "value", required: true

    define_shape_methods
  end

  # Contains details about the response to the user.
  class FinalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text in the response to the user.
    member text : ::String, "text"

    # Contains information about the invoke agent operation.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about why a flow completed.
  class FlowCompletionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason that the flow completed.
    member completion_reason : (AWS::BedrockAgentRuntime::FlowCompletionReason | ::String), "completionReason", converter: AWS::BedrockAgentRuntime::Converters::FlowCompletionReason, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowCompletionReason, FlowCompletionReason,
    {Success, "SUCCESS", ""},
    {InputRequired, "INPUT_REQUIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowControlNodeType, FlowControlNodeType,
    {Iterator, "Iterator", ""},
    {Loop, "Loop", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowErrorCode, FlowErrorCode,
    {Validation, "VALIDATION", ""},
    {InternalServer, "INTERNAL_SERVER", ""},
    {NodeExecutionFailed, "NODE_EXECUTION_FAILED", ""},
  )

  # Contains the content of an flow execution input or output field.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject to
  # change.
  module FlowExecutionContent
    module Readers
      define_variant_readers(
        {as_document, Variants::Document, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The document content of the field, which can contain text or
      # structured data.
      class Document
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_document, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Document | Unknown

    define_variant_factories(
      {document, Document, ::AWS::Document},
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
                 when "document" then Variants::Document.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowExecutionContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowExecutionContent",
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
              in Variants::Document then "document"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowExecutionContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowExecutionContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowExecutionContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowExecutionContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowExecutionContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about an error that occurred during an flow
  # execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class FlowExecutionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the node in the flow where the error occurred (if
    # applicable).
    member node_name : ::String, "nodeName"

    # The error code for the type of error that occurred.
    member error : (AWS::BedrockAgentRuntime::FlowExecutionErrorType | ::String), "error", converter: AWS::BedrockAgentRuntime::Converters::FlowExecutionErrorType

    # A descriptive message that provides details about the error.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowExecutionErrorType, FlowExecutionErrorType,
    {TimedOut, "ExecutionTimedOut", ""},
  )

  # Represents an event that occurred during an flow execution. This is a
  # union type that can contain one of several event types, such as node input
  # and output events; flow input and output events; condition node result
  # events, or failure events.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject to
  # change.
  module FlowExecutionEvent
    module Readers
      define_variant_readers(
        {as_flow_input_event, Variants::FlowInputEvent, AWS::BedrockAgentRuntime::FlowExecutionInputEvent},
        {as_flow_output_event, Variants::FlowOutputEvent, AWS::BedrockAgentRuntime::FlowExecutionOutputEvent},
        {as_node_input_event, Variants::NodeInputEvent, AWS::BedrockAgentRuntime::NodeInputEvent},
        {as_node_output_event, Variants::NodeOutputEvent, AWS::BedrockAgentRuntime::NodeOutputEvent},
        {as_condition_result_event, Variants::ConditionResultEvent, AWS::BedrockAgentRuntime::ConditionResultEvent},
        {as_node_failure_event, Variants::NodeFailureEvent, AWS::BedrockAgentRuntime::NodeFailureEvent},
        {as_flow_failure_event, Variants::FlowFailureEvent, AWS::BedrockAgentRuntime::FlowFailureEvent},
        {as_node_action_event, Variants::NodeActionEvent, AWS::BedrockAgentRuntime::NodeActionEvent},
        {as_node_dependency_event, Variants::NodeDependencyEvent, AWS::BedrockAgentRuntime::NodeDependencyEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about the inputs provided to the flow at the
      # start of execution.
      class FlowInputEvent
        getter value : AWS::BedrockAgentRuntime::FlowExecutionInputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowExecutionInputEvent)
        end

        include Readers
        override_variant_reader(as_flow_input_event, AWS::BedrockAgentRuntime::FlowExecutionInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowExecutionInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about the outputs produced by the flow at the end
      # of execution.
      class FlowOutputEvent
        getter value : AWS::BedrockAgentRuntime::FlowExecutionOutputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowExecutionOutputEvent)
        end

        include Readers
        override_variant_reader(as_flow_output_event, AWS::BedrockAgentRuntime::FlowExecutionOutputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowExecutionOutputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about the inputs provided to a specific node
      # during execution.
      class NodeInputEvent
        getter value : AWS::BedrockAgentRuntime::NodeInputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::NodeInputEvent)
        end

        include Readers
        override_variant_reader(as_node_input_event, AWS::BedrockAgentRuntime::NodeInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::NodeInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about the outputs produced by a specific node
      # during execution.
      class NodeOutputEvent
        getter value : AWS::BedrockAgentRuntime::NodeOutputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::NodeOutputEvent)
        end

        include Readers
        override_variant_reader(as_node_output_event, AWS::BedrockAgentRuntime::NodeOutputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::NodeOutputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about a condition evaluation result during the
      # flow execution. This event is generated when a condition node in the
      # flow evaluates its conditions.
      class ConditionResultEvent
        getter value : AWS::BedrockAgentRuntime::ConditionResultEvent

        def initialize(@value : AWS::BedrockAgentRuntime::ConditionResultEvent)
        end

        include Readers
        override_variant_reader(as_condition_result_event, AWS::BedrockAgentRuntime::ConditionResultEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ConditionResultEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about a failure that occurred at a specific node
      # during execution.
      class NodeFailureEvent
        getter value : AWS::BedrockAgentRuntime::NodeFailureEvent

        def initialize(@value : AWS::BedrockAgentRuntime::NodeFailureEvent)
        end

        include Readers
        override_variant_reader(as_node_failure_event, AWS::BedrockAgentRuntime::NodeFailureEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::NodeFailureEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about a failure that occurred at the flow level
      # during execution.
      class FlowFailureEvent
        getter value : AWS::BedrockAgentRuntime::FlowFailureEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowFailureEvent)
        end

        include Readers
        override_variant_reader(as_flow_failure_event, AWS::BedrockAgentRuntime::FlowFailureEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowFailureEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about an action (operation) called by a node
      # during execution.
      class NodeActionEvent
        getter value : AWS::BedrockAgentRuntime::NodeActionEvent

        def initialize(@value : AWS::BedrockAgentRuntime::NodeActionEvent)
        end

        include Readers
        override_variant_reader(as_node_action_event, AWS::BedrockAgentRuntime::NodeActionEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::NodeActionEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about an internal trace of a specific node during
      # execution.
      class NodeDependencyEvent
        getter value : AWS::BedrockAgentRuntime::NodeDependencyEvent

        def initialize(@value : AWS::BedrockAgentRuntime::NodeDependencyEvent)
        end

        include Readers
        override_variant_reader(as_node_dependency_event, AWS::BedrockAgentRuntime::NodeDependencyEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::NodeDependencyEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FlowInputEvent | Variants::FlowOutputEvent | Variants::NodeInputEvent | Variants::NodeOutputEvent | Variants::ConditionResultEvent | Variants::NodeFailureEvent | Variants::FlowFailureEvent | Variants::NodeActionEvent | Variants::NodeDependencyEvent | Unknown

    define_variant_factories(
      {flow_input_event, FlowInputEvent, AWS::BedrockAgentRuntime::FlowExecutionInputEvent},
      {flow_output_event, FlowOutputEvent, AWS::BedrockAgentRuntime::FlowExecutionOutputEvent},
      {node_input_event, NodeInputEvent, AWS::BedrockAgentRuntime::NodeInputEvent},
      {node_output_event, NodeOutputEvent, AWS::BedrockAgentRuntime::NodeOutputEvent},
      {condition_result_event, ConditionResultEvent, AWS::BedrockAgentRuntime::ConditionResultEvent},
      {node_failure_event, NodeFailureEvent, AWS::BedrockAgentRuntime::NodeFailureEvent},
      {flow_failure_event, FlowFailureEvent, AWS::BedrockAgentRuntime::FlowFailureEvent},
      {node_action_event, NodeActionEvent, AWS::BedrockAgentRuntime::NodeActionEvent},
      {node_dependency_event, NodeDependencyEvent, AWS::BedrockAgentRuntime::NodeDependencyEvent},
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
                 when "flowInputEvent"       then Variants::FlowInputEvent.new(pull)
                 when "flowOutputEvent"      then Variants::FlowOutputEvent.new(pull)
                 when "nodeInputEvent"       then Variants::NodeInputEvent.new(pull)
                 when "nodeOutputEvent"      then Variants::NodeOutputEvent.new(pull)
                 when "conditionResultEvent" then Variants::ConditionResultEvent.new(pull)
                 when "nodeFailureEvent"     then Variants::NodeFailureEvent.new(pull)
                 when "flowFailureEvent"     then Variants::FlowFailureEvent.new(pull)
                 when "nodeActionEvent"      then Variants::NodeActionEvent.new(pull)
                 when "nodeDependencyEvent"  then Variants::NodeDependencyEvent.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowExecutionEvent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowExecutionEvent",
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
              in Variants::FlowInputEvent       then "flowInputEvent"
              in Variants::FlowOutputEvent      then "flowOutputEvent"
              in Variants::NodeInputEvent       then "nodeInputEvent"
              in Variants::NodeOutputEvent      then "nodeOutputEvent"
              in Variants::ConditionResultEvent then "conditionResultEvent"
              in Variants::NodeFailureEvent     then "nodeFailureEvent"
              in Variants::FlowFailureEvent     then "flowFailureEvent"
              in Variants::NodeActionEvent      then "nodeActionEvent"
              in Variants::NodeDependencyEvent  then "nodeDependencyEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowExecutionEvent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowExecutionEvent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowExecutionEvent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowExecutionEvent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowExecutionEvent.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowExecutionEventType, FlowExecutionEventType,
    {Node, "Node", ""},
    {Flow, "Flow", ""},
  )

  # Contains information about the inputs provided to the flow at the start
  # of a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class FlowExecutionInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that receives the inputs.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The timestamp when the inputs are provided.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A list of input fields provided to the flow.
    member fields : ::Array(AWS::BedrockAgentRuntime::FlowInputField), "fields", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", fields="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the outputs produced by the flow during a
  # flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class FlowExecutionOutputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that produces the outputs.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The timestamp when the outputs are produced.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A list of output fields produced by the flow.
    member fields : ::Array(AWS::BedrockAgentRuntime::FlowOutputField), "fields", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", fields="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowExecutionStatus, FlowExecutionStatus,
    {Running, "Running", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {TimedOut, "TimedOut", ""},
    {Aborted, "Aborted", ""},
  )

  # Contains summary information about a flow execution, including its
  # status, timestamps, and identifiers.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class FlowExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the flow
    # execution.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The unique identifier of the flow alias used for the execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", required: true

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", required: true

    # **Required.**
    # The version of the flow used for the execution.
    member flow_version : ::String, "flowVersion", required: true

    # **Required.**
    # The current status of the flow execution.
    #
    # Flow executions time out after 24 hours.
    member status : (AWS::BedrockAgentRuntime::FlowExecutionStatus | ::String), "status", converter: AWS::BedrockAgentRuntime::Converters::FlowExecutionStatus, required: true

    # **Required.**
    # The timestamp when the flow execution was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the flow execution ended. This field is only
    # populated when the execution has completed, failed, timed out, or been
    # aborted.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains information about a failure that occurred at the flow level
  # during a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class FlowFailureEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the failure occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The error code that identifies the type of failure that occurred.
    member error_code : (AWS::BedrockAgentRuntime::FlowErrorCode | ::String), "errorCode", converter: AWS::BedrockAgentRuntime::Converters::FlowErrorCode, required: true

    # **Required.**
    # A descriptive message that provides details about the failure.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " timestamp="
      io << "[REDACTED]"
      io << ", error_code="
      io << "[REDACTED]"
      io << ", error_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an input into the prompt flow and where to
  # send it.
  class FlowInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the flow input node that begins the prompt flow.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # Contains information about an input into the prompt flow.
    member content : AWS::BedrockAgentRuntime::FlowInputContent::Type, "content", converter: AWS::BedrockAgentRuntime::FlowInputContent, required: true

    # The name of the output from the flow input node that begins the prompt
    # flow.
    member node_output_name : ::String, "nodeOutputName"

    # The name of the input from the flow input node.
    member node_input_name : ::String, "nodeInputName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      @node_name.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", node_output_name="
      @node_output_name.inspect(io)
      io << ", node_input_name="
      @node_input_name.inspect(io)
      io << ">"
    end
  end

  # Contains information about an input into the flow.
  module FlowInputContent
    module Readers
      define_variant_readers(
        {as_document, Variants::Document, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The input to send to the prompt flow input node.
      class Document
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_document, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Document | Unknown

    define_variant_factories(
      {document, Document, ::AWS::Document},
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
                 when "document" then Variants::Document.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowInputContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowInputContent",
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
              in Variants::Document then "document"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowInputContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowInputContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowInputContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowInputContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowInputContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents an input field provided to a flow during a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class FlowInputField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the input field as defined in the flow's input schema.
    member name : ::String, "name", required: true

    # **Required.**
    # The content of the input field, which can contain text or structured
    # data.
    member content : AWS::BedrockAgentRuntime::FlowExecutionContent::Type, "content", converter: AWS::BedrockAgentRuntime::FlowExecutionContent, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content structure containing input information for multi-turn flow
  # interactions.
  module FlowMultiTurnInputContent
    module Readers
      define_variant_readers(
        {as_document, Variants::Document, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The requested additional input to send back to the multi-turn flow
      # node.
      class Document
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_document, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Document | Unknown

    define_variant_factories(
      {document, Document, ::AWS::Document},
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
                 when "document" then Variants::Document.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowMultiTurnInputContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowMultiTurnInputContent",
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
              in Variants::Document then "document"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowMultiTurnInputContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowMultiTurnInputContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowMultiTurnInputContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowMultiTurnInputContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowMultiTurnInputContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Response object from the flow multi-turn node requesting additional
  # information.
  class FlowMultiTurnInputRequestEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node in the flow that is requesting the input.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The type of the node in the flow that is requesting the input.
    member node_type : (AWS::BedrockAgentRuntime::NodeType | ::String), "nodeType", converter: AWS::BedrockAgentRuntime::Converters::NodeType, required: true

    # **Required.**
    # The content payload containing the input request details for the
    # multi-turn interaction.
    member content : AWS::BedrockAgentRuntime::FlowMultiTurnInputContent::Type, "content", converter: AWS::BedrockAgentRuntime::FlowMultiTurnInputContent, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", node_type="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowNodeIODataType, FlowNodeIODataType,
    {String, "String", ""},
    {Number, "Number", ""},
    {Boolean, "Boolean", ""},
    {Object, "Object", ""},
    {Array, "Array", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FlowNodeInputCategory, FlowNodeInputCategory,
    {LoopCondition, "LoopCondition", ""},
    {ReturnValueToLoopStart, "ReturnValueToLoopStart", ""},
    {ExitLoop, "ExitLoop", ""},
  )

  # Contains information about the content in an output from prompt flow
  # invocation.
  module FlowOutputContent
    module Readers
      define_variant_readers(
        {as_document, Variants::Document, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content in the output.
      class Document
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_document, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Document | Unknown

    define_variant_factories(
      {document, Document, ::AWS::Document},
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
                 when "document" then Variants::Document.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowOutputContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowOutputContent",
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
              in Variants::Document then "document"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowOutputContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowOutputContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowOutputContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowOutputContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowOutputContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about an output from prompt flow invoction.
  class FlowOutputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the flow output node that the output is from.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The type of the node that the output is from.
    member node_type : (AWS::BedrockAgentRuntime::NodeType | ::String), "nodeType", converter: AWS::BedrockAgentRuntime::Converters::NodeType, required: true

    # **Required.**
    # The content in the output.
    member content : AWS::BedrockAgentRuntime::FlowOutputContent::Type, "content", converter: AWS::BedrockAgentRuntime::FlowOutputContent, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", node_type="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents an output field produced by a flow during a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class FlowOutputField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the output field as defined in the flow's output schema.
    member name : ::String, "name", required: true

    # **Required.**
    # The content of the output field, which can contain text or structured
    # data.
    member content : AWS::BedrockAgentRuntime::FlowExecutionContent::Type, "content", converter: AWS::BedrockAgentRuntime::FlowExecutionContent, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The output of the flow.
  module FlowResponseStream
    module Readers
      define_variant_readers(
        {as_flow_output_event, Variants::FlowOutputEvent, AWS::BedrockAgentRuntime::FlowOutputEvent},
        {as_flow_completion_event, Variants::FlowCompletionEvent, AWS::BedrockAgentRuntime::FlowCompletionEvent},
        {as_flow_trace_event, Variants::FlowTraceEvent, AWS::BedrockAgentRuntime::FlowTraceEvent},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentRuntime::ValidationException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
        {as_conflict_exception, Variants::ConflictException, AWS::BedrockAgentRuntime::ConflictException},
        {as_dependency_failed_exception, Variants::DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
        {as_bad_gateway_exception, Variants::BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
        {as_flow_multi_turn_input_request_event, Variants::FlowMultiTurnInputRequestEvent, AWS::BedrockAgentRuntime::FlowMultiTurnInputRequestEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about an output from flow invocation.
      class FlowOutputEvent
        getter value : AWS::BedrockAgentRuntime::FlowOutputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowOutputEvent)
        end

        include Readers
        override_variant_reader(as_flow_output_event, AWS::BedrockAgentRuntime::FlowOutputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowOutputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about why the flow completed.
      class FlowCompletionEvent
        getter value : AWS::BedrockAgentRuntime::FlowCompletionEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowCompletionEvent)
        end

        include Readers
        override_variant_reader(as_flow_completion_event, AWS::BedrockAgentRuntime::FlowCompletionEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowCompletionEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about a trace, which tracks an input or output
      # for a node in the flow.
      class FlowTraceEvent
        getter value : AWS::BedrockAgentRuntime::FlowTraceEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowTraceEvent)
        end

        include Readers
        override_variant_reader(as_flow_trace_event, AWS::BedrockAgentRuntime::FlowTraceEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowTraceEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred. Retry your request.
      class InternalServerException
        getter value : AWS::BedrockAgentRuntime::InternalServerException

        def initialize(@value : AWS::BedrockAgentRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input validation failed. Check your request parameters and retry the
      # request.
      class ValidationException
        getter value : AWS::BedrockAgentRuntime::ValidationException

        def initialize(@value : AWS::BedrockAgentRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The specified resource Amazon Resource Name (ARN) was not found. Check
      # the Amazon Resource Name (ARN) and try your request again.
      class ResourceNotFoundException
        getter value : AWS::BedrockAgentRuntime::ResourceNotFoundException

        def initialize(@value : AWS::BedrockAgentRuntime::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::BedrockAgentRuntime::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The number of requests exceeds the service quota. Resubmit your
      # request later.
      class ServiceQuotaExceededException
        getter value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException

        def initialize(@value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::BedrockAgentRuntime::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ServiceQuotaExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The number of requests exceeds the limit. Resubmit your request later.
      class ThrottlingException
        getter value : AWS::BedrockAgentRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockAgentRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request is denied because of missing access permissions. Check
      # your permissions and retry your request.
      class AccessDeniedException
        getter value : AWS::BedrockAgentRuntime::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentRuntime::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentRuntime::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was a conflict performing an operation. Resolve the conflict and
      # retry your request.
      class ConflictException
        getter value : AWS::BedrockAgentRuntime::ConflictException

        def initialize(@value : AWS::BedrockAgentRuntime::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::BedrockAgentRuntime::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency. Check the resource
      # configurations and retry the request.
      class DependencyFailedException
        getter value : AWS::BedrockAgentRuntime::DependencyFailedException

        def initialize(@value : AWS::BedrockAgentRuntime::DependencyFailedException)
        end

        include Readers
        override_variant_reader(as_dependency_failed_exception, AWS::BedrockAgentRuntime::DependencyFailedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::DependencyFailedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency due to a server issue. Retry your
      # request.
      class BadGatewayException
        getter value : AWS::BedrockAgentRuntime::BadGatewayException

        def initialize(@value : AWS::BedrockAgentRuntime::BadGatewayException)
        end

        include Readers
        override_variant_reader(as_bad_gateway_exception, AWS::BedrockAgentRuntime::BadGatewayException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::BadGatewayException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The event stream containing the multi-turn input request information
      # from the flow.
      class FlowMultiTurnInputRequestEvent
        getter value : AWS::BedrockAgentRuntime::FlowMultiTurnInputRequestEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowMultiTurnInputRequestEvent)
        end

        include Readers
        override_variant_reader(as_flow_multi_turn_input_request_event, AWS::BedrockAgentRuntime::FlowMultiTurnInputRequestEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowMultiTurnInputRequestEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FlowOutputEvent | Variants::FlowCompletionEvent | Variants::FlowTraceEvent | Variants::InternalServerException | Variants::ValidationException | Variants::ResourceNotFoundException | Variants::ServiceQuotaExceededException | Variants::ThrottlingException | Variants::AccessDeniedException | Variants::ConflictException | Variants::DependencyFailedException | Variants::BadGatewayException | Variants::FlowMultiTurnInputRequestEvent | Unknown

    define_variant_factories(
      {flow_output_event, FlowOutputEvent, AWS::BedrockAgentRuntime::FlowOutputEvent},
      {flow_completion_event, FlowCompletionEvent, AWS::BedrockAgentRuntime::FlowCompletionEvent},
      {flow_trace_event, FlowTraceEvent, AWS::BedrockAgentRuntime::FlowTraceEvent},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
      {validation_exception, ValidationException, AWS::BedrockAgentRuntime::ValidationException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
      {conflict_exception, ConflictException, AWS::BedrockAgentRuntime::ConflictException},
      {dependency_failed_exception, DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
      {bad_gateway_exception, BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
      {flow_multi_turn_input_request_event, FlowMultiTurnInputRequestEvent, AWS::BedrockAgentRuntime::FlowMultiTurnInputRequestEvent},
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
                 when "flowOutputEvent"                then Variants::FlowOutputEvent.new(pull)
                 when "flowCompletionEvent"            then Variants::FlowCompletionEvent.new(pull)
                 when "flowTraceEvent"                 then Variants::FlowTraceEvent.new(pull)
                 when "internalServerException"        then Variants::InternalServerException.new(pull)
                 when "validationException"            then Variants::ValidationException.new(pull)
                 when "resourceNotFoundException"      then Variants::ResourceNotFoundException.new(pull)
                 when "serviceQuotaExceededException"  then Variants::ServiceQuotaExceededException.new(pull)
                 when "throttlingException"            then Variants::ThrottlingException.new(pull)
                 when "accessDeniedException"          then Variants::AccessDeniedException.new(pull)
                 when "conflictException"              then Variants::ConflictException.new(pull)
                 when "dependencyFailedException"      then Variants::DependencyFailedException.new(pull)
                 when "badGatewayException"            then Variants::BadGatewayException.new(pull)
                 when "flowMultiTurnInputRequestEvent" then Variants::FlowMultiTurnInputRequestEvent.new(pull)
                 else                                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowResponseStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowResponseStream",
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
              in Variants::FlowOutputEvent                then "flowOutputEvent"
              in Variants::FlowCompletionEvent            then "flowCompletionEvent"
              in Variants::FlowTraceEvent                 then "flowTraceEvent"
              in Variants::InternalServerException        then "internalServerException"
              in Variants::ValidationException            then "validationException"
              in Variants::ResourceNotFoundException      then "resourceNotFoundException"
              in Variants::ServiceQuotaExceededException  then "serviceQuotaExceededException"
              in Variants::ThrottlingException            then "throttlingException"
              in Variants::AccessDeniedException          then "accessDeniedException"
              in Variants::ConflictException              then "conflictException"
              in Variants::DependencyFailedException      then "dependencyFailedException"
              in Variants::BadGatewayException            then "badGatewayException"
              in Variants::FlowMultiTurnInputRequestEvent then "flowMultiTurnInputRequestEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about an input or output for a node in the flow. For
  # more information, see [Track each step in your prompt flow by viewing its
  # trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  module FlowTrace
    module Readers
      define_variant_readers(
        {as_node_input_trace, Variants::NodeInputTrace, AWS::BedrockAgentRuntime::FlowTraceNodeInputEvent},
        {as_node_output_trace, Variants::NodeOutputTrace, AWS::BedrockAgentRuntime::FlowTraceNodeOutputEvent},
        {as_condition_node_result_trace, Variants::ConditionNodeResultTrace, AWS::BedrockAgentRuntime::FlowTraceConditionNodeResultEvent},
        {as_node_action_trace, Variants::NodeActionTrace, AWS::BedrockAgentRuntime::FlowTraceNodeActionEvent},
        {as_node_dependency_trace, Variants::NodeDependencyTrace, AWS::BedrockAgentRuntime::FlowTraceDependencyEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about the input into a node.
      class NodeInputTrace
        getter value : AWS::BedrockAgentRuntime::FlowTraceNodeInputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowTraceNodeInputEvent)
        end

        include Readers
        override_variant_reader(as_node_input_trace, AWS::BedrockAgentRuntime::FlowTraceNodeInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowTraceNodeInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about the output from a node.
      class NodeOutputTrace
        getter value : AWS::BedrockAgentRuntime::FlowTraceNodeOutputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowTraceNodeOutputEvent)
        end

        include Readers
        override_variant_reader(as_node_output_trace, AWS::BedrockAgentRuntime::FlowTraceNodeOutputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowTraceNodeOutputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about an output from a condition node.
      class ConditionNodeResultTrace
        getter value : AWS::BedrockAgentRuntime::FlowTraceConditionNodeResultEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowTraceConditionNodeResultEvent)
        end

        include Readers
        override_variant_reader(as_condition_node_result_trace, AWS::BedrockAgentRuntime::FlowTraceConditionNodeResultEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowTraceConditionNodeResultEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about an action (operation) called by a node.
      class NodeActionTrace
        getter value : AWS::BedrockAgentRuntime::FlowTraceNodeActionEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowTraceNodeActionEvent)
        end

        include Readers
        override_variant_reader(as_node_action_trace, AWS::BedrockAgentRuntime::FlowTraceNodeActionEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowTraceNodeActionEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about an internal trace of a node.
      class NodeDependencyTrace
        getter value : AWS::BedrockAgentRuntime::FlowTraceDependencyEvent

        def initialize(@value : AWS::BedrockAgentRuntime::FlowTraceDependencyEvent)
        end

        include Readers
        override_variant_reader(as_node_dependency_trace, AWS::BedrockAgentRuntime::FlowTraceDependencyEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FlowTraceDependencyEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NodeInputTrace | Variants::NodeOutputTrace | Variants::ConditionNodeResultTrace | Variants::NodeActionTrace | Variants::NodeDependencyTrace | Unknown

    define_variant_factories(
      {node_input_trace, NodeInputTrace, AWS::BedrockAgentRuntime::FlowTraceNodeInputEvent},
      {node_output_trace, NodeOutputTrace, AWS::BedrockAgentRuntime::FlowTraceNodeOutputEvent},
      {condition_node_result_trace, ConditionNodeResultTrace, AWS::BedrockAgentRuntime::FlowTraceConditionNodeResultEvent},
      {node_action_trace, NodeActionTrace, AWS::BedrockAgentRuntime::FlowTraceNodeActionEvent},
      {node_dependency_trace, NodeDependencyTrace, AWS::BedrockAgentRuntime::FlowTraceDependencyEvent},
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
                 when "nodeInputTrace"           then Variants::NodeInputTrace.new(pull)
                 when "nodeOutputTrace"          then Variants::NodeOutputTrace.new(pull)
                 when "conditionNodeResultTrace" then Variants::ConditionNodeResultTrace.new(pull)
                 when "nodeActionTrace"          then Variants::NodeActionTrace.new(pull)
                 when "nodeDependencyTrace"      then Variants::NodeDependencyTrace.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowTrace",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowTrace",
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
              in Variants::NodeInputTrace           then "nodeInputTrace"
              in Variants::NodeOutputTrace          then "nodeOutputTrace"
              in Variants::ConditionNodeResultTrace then "conditionNodeResultTrace"
              in Variants::NodeActionTrace          then "nodeActionTrace"
              in Variants::NodeDependencyTrace      then "nodeDependencyTrace"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowTrace::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowTrace.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowTrace.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowTrace.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowTrace.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about a condition that was satisfied. For more
  # information, see [Track each step in your prompt flow by viewing its
  # trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  class FlowTraceCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the condition.
    member condition_name : ::String, "conditionName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " condition_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an output from a condition node. For more
  # information, see [Track each step in your prompt flow by viewing its
  # trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  class FlowTraceConditionNodeResultEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the condition node.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The date and time that the trace was returned.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # An array of objects containing information about the conditions that
    # were satisfied.
    member satisfied_conditions : ::Array(AWS::BedrockAgentRuntime::FlowTraceCondition), "satisfiedConditions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", satisfied_conditions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a dependency trace event in the flow.
  class FlowTraceDependencyEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that generated the dependency trace.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The date and time that the dependency trace was generated.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The trace elements containing detailed information about the
    # dependency.
    member trace_elements : AWS::BedrockAgentRuntime::TraceElements::Type, "traceElements", converter: AWS::BedrockAgentRuntime::TraceElements, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", trace_elements="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a trace, which tracks an input or output for
  # a node in the flow. For more information, see [Track each step in your
  # prompt flow by viewing its trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  class FlowTraceEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The trace object containing information about an input or output for a
    # node in the flow.
    member trace : AWS::BedrockAgentRuntime::FlowTrace::Type, "trace", converter: AWS::BedrockAgentRuntime::FlowTrace, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an action (operation) called by a node in an
  # Amazon Bedrock flow. The service generates action events for calls made
  # by prompt nodes, agent nodes, and Amazon Web Services Lambda nodes.
  class FlowTraceNodeActionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that called the operation.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The date and time that the operation was called.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the request that the node made to the operation.
    member request_id : ::String, "requestId", required: true

    # **Required.**
    # The name of the service that the node called.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the operation that the node called.
    member operation_name : ::String, "operationName", required: true

    # The request payload sent to the downstream service.
    member operation_request : ::AWS::Document, "operationRequest"

    # The response payload received from the downstream service.
    member operation_response : ::AWS::Document, "operationResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", request_id="
      io << "[REDACTED]"
      io << ", service_name="
      io << "[REDACTED]"
      io << ", operation_name="
      io << "[REDACTED]"
      io << ", operation_request="
      io << "[REDACTED]"
      io << ", operation_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the content of the node input. For more information, see [Track
  # each step in your prompt flow by viewing its trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  module FlowTraceNodeInputContent
    module Readers
      define_variant_readers(
        {as_document, Variants::Document, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the node input.
      class Document
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_document, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Document | Unknown

    define_variant_factories(
      {document, Document, ::AWS::Document},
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
                 when "document" then Variants::Document.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowTraceNodeInputContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowTraceNodeInputContent",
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
              in Variants::Document then "document"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowTraceNodeInputContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowTraceNodeInputContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowTraceNodeInputContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowTraceNodeInputContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowTraceNodeInputContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the input into a node. For more information,
  # see [Track each step in your prompt flow by viewing its trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  class FlowTraceNodeInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that received the input.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The date and time that the trace was returned.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # An array of objects containing information about each field in the
    # input.
    member fields : ::Array(AWS::BedrockAgentRuntime::FlowTraceNodeInputField), "fields", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", fields="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents an item in the execution chain for flow trace node input
  # tracking.
  class FlowTraceNodeInputExecutionChainItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node in the execution chain.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The type of execution chain item. Supported values are Iterator and
    # Loop.
    member type_ : (AWS::BedrockAgentRuntime::FlowControlNodeType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::FlowControlNodeType, required: true

    # The index position of this item in the execution chain.
    member index : ::Int32, "index"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", index="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a field in the input into a node. For more
  # information, see [Track each step in your prompt flow by viewing its
  # trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  class FlowTraceNodeInputField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node input.
    member node_input_name : ::String, "nodeInputName", required: true

    # **Required.**
    # The content of the node input.
    member content : AWS::BedrockAgentRuntime::FlowTraceNodeInputContent::Type, "content", converter: AWS::BedrockAgentRuntime::FlowTraceNodeInputContent, required: true

    # The source node that provides input data to this field.
    member source : AWS::BedrockAgentRuntime::FlowTraceNodeInputSource, "source"

    # The data type of the input field for compatibility validation.
    member type_ : (AWS::BedrockAgentRuntime::FlowNodeIODataType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::FlowNodeIODataType

    # The category of the input field.
    member category : (AWS::BedrockAgentRuntime::FlowNodeInputCategory | ::String), "category", converter: AWS::BedrockAgentRuntime::Converters::FlowNodeInputCategory

    # The execution path through nested nodes like iterators and loops.
    member execution_chain : ::Array(AWS::BedrockAgentRuntime::FlowTraceNodeInputExecutionChainItem), "executionChain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_input_name="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", category="
      io << "[REDACTED]"
      io << ", execution_chain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the source of input data for a flow trace node field.
  class FlowTraceNodeInputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source node that provides the input data.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The name of the output field from the source node.
    member output_field_name : ::String, "outputFieldName", required: true

    # **Required.**
    # The expression used to extract data from the source.
    member expression : ::String, "expression", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", output_field_name="
      io << "[REDACTED]"
      io << ", expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the content of the node output. For more information, see [Track
  # each step in your prompt flow by viewing its trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  module FlowTraceNodeOutputContent
    module Readers
      define_variant_readers(
        {as_document, Variants::Document, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content of the node output.
      class Document
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_document, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Document | Unknown

    define_variant_factories(
      {document, Document, ::AWS::Document},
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
                 when "document" then Variants::Document.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlowTraceNodeOutputContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlowTraceNodeOutputContent",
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
              in Variants::Document then "document"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FlowTraceNodeOutputContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FlowTraceNodeOutputContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FlowTraceNodeOutputContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FlowTraceNodeOutputContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FlowTraceNodeOutputContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the output from a node. For more information,
  # see [Track each step in your prompt flow by viewing its trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  class FlowTraceNodeOutputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that yielded the output.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The date and time that the trace was returned.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # An array of objects containing information about each field in the
    # output.
    member fields : ::Array(AWS::BedrockAgentRuntime::FlowTraceNodeOutputField), "fields", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", fields="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a field in the output from a node. For more
  # information, see [Track each step in your prompt flow by viewing its
  # trace in Amazon
  # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
  class FlowTraceNodeOutputField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node output.
    member node_output_name : ::String, "nodeOutputName", required: true

    # **Required.**
    # The content of the node output.
    member content : AWS::BedrockAgentRuntime::FlowTraceNodeOutputContent::Type, "content", converter: AWS::BedrockAgentRuntime::FlowTraceNodeOutputContent, required: true

    # The next node that receives output data from this field.
    member next_ : ::Array(AWS::BedrockAgentRuntime::FlowTraceNodeOutputNext), "next"

    # The data type of the output field for compatibility validation.
    member type_ : (AWS::BedrockAgentRuntime::FlowNodeIODataType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::FlowNodeIODataType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_output_name="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ", next_="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the next node that receives output data from a flow trace.
  class FlowTraceNodeOutputNext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the next node that receives the output data.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The name of the input field in the next node that receives the data.
    member input_field_name : ::String, "inputFieldName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", input_field_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for the foundation model.
  class FoundationModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of foundation model configuration.
    member type_ : (AWS::BedrockAgentRuntime::FoundationModelConfigurationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::FoundationModelConfigurationType, required: true

    # The Bedrock foundation model configuration.
    member bedrock_foundation_model_configuration : AWS::BedrockAgentRuntime::BedrockFoundationModelConfiguration, "bedrockFoundationModelConfiguration"

    # The Mantle foundation model configuration.
    member mantle_foundation_model_configuration : AWS::BedrockAgentRuntime::MantleFoundationModelConfiguration, "mantleFoundationModelConfiguration"

    define_shape_methods
  end

  # The type of foundation model configuration.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FoundationModelConfigurationType, FoundationModelConfigurationType,
    {BedrockFoundationModel, "BEDROCK_FOUNDATION_MODEL", ""},
    {MantleFoundationModel, "MANTLE_FOUNDATION_MODEL", ""},
  )

  # The type of foundation model.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::FoundationModelType, FoundationModelType,
    {Custom, "CUSTOM", ""},
    {Managed, "MANAGED", ""},
  )

  # Defines parameters that the agent needs to invoke from the user to
  # complete the function. Corresponds to an action in an action group.
  class FunctionDefinition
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
    member parameters : ::Hash(::String, AWS::BedrockAgentRuntime::ParameterDetail), "parameters"

    # Contains information if user confirmation is required to invoke the
    # function.
    member require_confirmation : (AWS::BedrockAgentRuntime::RequireConfirmation | ::String), "requireConfirmation", converter: AWS::BedrockAgentRuntime::Converters::RequireConfirmation

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", parameters="
      @parameters.inspect(io)
      io << ", require_confirmation="
      @require_confirmation.inspect(io)
      io << ">"
    end
  end

  # Contains information about the function that the agent predicts should
  # be called.
  #
  # This data type is used in the following API operations:
  #
  # - In the `returnControl` field of the [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  class FunctionInvocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action group that the function belongs to.
    member action_group : ::String, "actionGroup", required: true

    # A list of parameters of the function.
    member parameters : ::Array(AWS::BedrockAgentRuntime::FunctionParameter), "parameters"

    # The name of the function.
    member function : ::String, "function"

    # Contains information about the function to invoke,
    member action_invocation_type : (AWS::BedrockAgentRuntime::ActionInvocationType | ::String), "actionInvocationType", converter: AWS::BedrockAgentRuntime::Converters::ActionInvocationType

    # The agent's ID.
    member agent_id : ::String, "agentId"

    # The collaborator's name.
    member collaborator_name : ::String, "collaboratorName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_group="
      @action_group.inspect(io)
      io << ", parameters="
      @parameters.inspect(io)
      io << ", function="
      @function.inspect(io)
      io << ", action_invocation_type="
      @action_invocation_type.inspect(io)
      io << ", agent_id="
      @agent_id.inspect(io)
      io << ", collaborator_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a parameter of the function.
  #
  # This data type is used in the following API operations:
  #
  # - In the `returnControl` field of the [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  class FunctionParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member name : ::String, "name"

    # The data type of the parameter.
    member type_ : ::String, "type"

    # The value of the parameter.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains information about the function that was called from the action
  # group and the response that was returned.
  #
  # This data type is used in the following API operations:
  #
  # - In the `returnControlInvocationResults` of the [InvokeAgent
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_RequestSyntax)
  class FunctionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action group that the function belongs to.
    member action_group : ::String, "actionGroup", required: true

    # Contains the user confirmation information about the function that was
    # called.
    member confirmation_state : (AWS::BedrockAgentRuntime::ConfirmationState | ::String), "confirmationState", converter: AWS::BedrockAgentRuntime::Converters::ConfirmationState

    # The name of the function that was called.
    member function : ::String, "function"

    # The response from the function call using the parameters. The response
    # might be returned directly or from the Lambda function. Specify `TEXT`
    # or `IMAGES`. The key of the object is the content type. You can only
    # specify one type. If you specify `IMAGES`, you can specify only one
    # image. You can specify images only when the function in the
    # `returnControlInvocationResults` is a computer use action. For more
    # information, see [Configure an Amazon Bedrock Agent to complete tasks
    # with computer use
    # tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agent-computer-use.html).
    member response_body : ::Hash(::String, AWS::BedrockAgentRuntime::ContentBody), "responseBody"

    # Controls the final response state returned to end user when
    # API/Function execution failed. When this state is FAILURE, the request
    # would fail with dependency failure exception. When this state is
    # REPROMPT, the API/function response will be sent to model for
    # re-prompt
    member response_state : (AWS::BedrockAgentRuntime::ResponseState | ::String), "responseState", converter: AWS::BedrockAgentRuntime::Converters::ResponseState

    # The agent's ID.
    member agent_id : ::String, "agentId"

    define_shape_methods
  end

  # Contains details about the function schema for the action group or the
  # JSON or YAML-formatted payload defining the schema.
  module FunctionSchema
    module Readers
      define_variant_readers(
        {as_functions, Variants::Functions, ::Array(AWS::BedrockAgentRuntime::FunctionDefinition)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of functions that each define an action in the action group.
      class Functions
        getter value : ::Array(AWS::BedrockAgentRuntime::FunctionDefinition)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::FunctionDefinition))
        end

        include Readers
        override_variant_reader(as_functions, ::Array(AWS::BedrockAgentRuntime::FunctionDefinition))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::FunctionDefinition
          pull.read_array { arr << AWS::BedrockAgentRuntime::FunctionDefinition.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Functions | Unknown

    define_variant_factories(
      {functions, Functions, ::Array(AWS::BedrockAgentRuntime::FunctionDefinition)},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::FunctionSchema::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::FunctionSchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::FunctionSchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::FunctionSchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::FunctionSchema.to_json(__v, json) } }
        end
      end
    end
  end

  class GenerateQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies information about a natural language query to transform into
    # SQL.
    member query_generation_input : AWS::BedrockAgentRuntime::QueryGenerationInput, "queryGenerationInput", required: true

    # **Required.**
    # Specifies configurations for transforming the natural language query
    # into SQL.
    member transformation_configuration : AWS::BedrockAgentRuntime::TransformationConfiguration, "transformationConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " query_generation_input="
      io << "[REDACTED]"
      io << ", transformation_configuration="
      @transformation_configuration.inspect(io)
      io << ">"
    end
  end

  class GenerateQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects, each of which defines a generated query that can
    # correspond to the natural language queries.
    member queries : ::Array(AWS::BedrockAgentRuntime::GeneratedQuery), "queries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " queries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a query generated for a natural language
  # query.
  class GeneratedQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of transformed query.
    member type_ : (AWS::BedrockAgentRuntime::GeneratedQueryType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::GeneratedQueryType

    # An SQL query that corresponds to the natural language query.
    member sql : ::String, "sql"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", sql="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GeneratedQueryType, GeneratedQueryType,
    {RedshiftSql, "REDSHIFT_SQL", ""},
  )

  # Contains metadata about a part of the generated response that is
  # accompanied by a citation.
  #
  # This data type is used in the following API operations:
  #
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `generatedResponsePart` field
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `generatedResponsePart` field
  class GeneratedResponsePart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains metadata about a textual part of the generated response that
    # is accompanied by a citation.
    member text_response_part : AWS::BedrockAgentRuntime::TextResponsePart, "textResponsePart"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_response_part="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations for response generation based on the knowledge
  # base query results.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  class GenerationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the template for the prompt that's sent to the model for
    # response generation. Generation prompts must include the
    # `$search_results$` variable. For more information, see [Use
    # placeholder
    # variables](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-placeholders.html)
    # in the user guide.
    member prompt_template : AWS::BedrockAgentRuntime::PromptTemplate, "promptTemplate"

    # The configuration details for the guardrail.
    member guardrail_configuration : AWS::BedrockAgentRuntime::GuardrailConfiguration, "guardrailConfiguration"

    # Configuration settings for inference when using RetrieveAndGenerate to
    # generate responses while using a knowledge base as a source.
    member inference_config : AWS::BedrockAgentRuntime::InferenceConfig, "inferenceConfig"

    # Additional model parameters and corresponding values not included in
    # the textInferenceConfig structure for a knowledge base. This allows
    # users to provide custom model parameters specific to the language
    # model being used.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    # The latency configuration for the model.
    member performance_config : AWS::BedrockAgentRuntime::PerformanceConfiguration, "performanceConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_template="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", inference_config="
      @inference_config.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ">"
    end
  end

  class GetAgentMemoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the total number of results is greater than the maxItems value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of items to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_items : ::Int32, "maxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # **Required.**
    # The unique identifier of the agent to which the alias belongs.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The unique identifier of an alias of an agent.
    member agent_alias_id : ::String, "agentAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentAliasId"}

    # **Required.**
    # The type of memory.
    member memory_type : (AWS::BedrockAgentRuntime::MemoryType | ::String), "memoryType", converter: AWS::BedrockAgentRuntime::Converters::MemoryType, ignore_serialize: true, required: true, http: {location: :query, wire: "memoryType"}

    # **Required.**
    # The unique identifier of the memory.
    member memory_id : ::String, "memoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "memoryId"}

    define_shape_methods
  end

  class GetAgentMemoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the total number of results is greater than the maxItems value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    # Contains details of the sessions stored in the memory
    member memory_contents : ::Array(AWS::BedrockAgentRuntime::Memory::Type), "memoryContents", converter: AWS::BedrockAgentRuntime::Memory::JSONArrayConverter

    define_shape_methods
  end

  class GetDocumentContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that contains the
    # document.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source that contains the document.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The unique identifier of the document to retrieve content for.
    member document_id : ::String, "documentId", ignore_serialize: true, required: true, http: {location: :label, wire: "documentId"}

    # The unique identifier (in UUID format) of an image embedded in the
    # specified document. Set this parameter to the `_media_id` value in the
    # metadata of the corresponding `Retrieve` result. If you specify this
    # parameter, the response contains a pre-signed URL for the image
    # instead of the document, and you must omit `outputFormat` or set it to
    # `RAW`.
    member media_id : ::String, "mediaId"

    # The output format for the content. You can specify one of the
    # following values:
    #
    # RAW
    #
    # Returns the original document, or the selected image if you specify
    # `mediaId`.
    #
    # EXTRACTED
    #
    # Returns parsed document text as JSON.
    #
    # If you omit this parameter, the default is `RAW`. You can't use
    # `EXTRACTED` with `mediaId`.
    member output_format : (AWS::BedrockAgentRuntime::DocumentOutputFormat | ::String), "outputFormat", converter: AWS::BedrockAgentRuntime::Converters::DocumentOutputFormat

    # Contains information about the user making the request. This is used
    # for access control filtering to ensure that results only include
    # documents the user is authorized to access.
    member user_context : AWS::BedrockAgentRuntime::UserContext, "userContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", data_source_id="
      @data_source_id.inspect(io)
      io << ", document_id="
      @document_id.inspect(io)
      io << ", media_id="
      @media_id.inspect(io)
      io << ", output_format="
      @output_format.inspect(io)
      io << ", user_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDocumentContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The MIME type of the returned content. For `RAW` format, this is the
    # original file type (for example, `application/pdf`), or the image type
    # (for example, `image/png`) if you specify `mediaId`. For `EXTRACTED`
    # format, this is always `application/json`.
    member mime_type : ::String, "mimeType", required: true

    # **Required.**
    # A pre-signed URL for downloading the document content, or the selected
    # image if you specify `mediaId`. The URL expires after 5 minutes.
    member presigned_url : ::String, "presignedUrl", required: true

    # The size, in bytes, of the content available at the pre-signed URL.
    member document_content_length : ::Int64, "documentContentLength"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mime_type="
      @mime_type.inspect(io)
      io << ", presigned_url="
      io << "[REDACTED]"
      io << ", document_content_length="
      @document_content_length.inspect(io)
      io << ">"
    end
  end

  class GetExecutionFlowSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the flow alias used for the flow execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowAliasIdentifier"}

    # **Required.**
    # The unique identifier of the flow execution.
    member execution_identifier : ::String, "executionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "executionIdentifier"}

    define_shape_methods
  end

  class GetExecutionFlowSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", required: true

    # **Required.**
    # The unique identifier of the flow alias used for the flow execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", required: true

    # **Required.**
    # The version of the flow used for the flow execution.
    member flow_version : ::String, "flowVersion", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM service role that's used by
    # the flow execution.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # **Required.**
    # The flow definition used for the flow execution, including the nodes,
    # connections, and configuration at the time when the execution started.
    #
    # The definition returns as a string that follows the structure of a
    # [FlowDefinition](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_FlowDefinition.html)
    # object.
    member definition : ::String, "definition", required: true

    # The Amazon Resource Name (ARN) of the customer managed KMS key that's
    # used to encrypt the flow snapshot.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    define_shape_methods
  end

  class GetFlowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the flow alias used for the execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowAliasIdentifier"}

    # **Required.**
    # The unique identifier of the flow execution to retrieve.
    member execution_identifier : ::String, "executionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "executionIdentifier"}

    define_shape_methods
  end

  class GetFlowExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the flow
    # execution.
    member execution_arn : ::String, "executionArn", required: true

    # **Required.**
    # The current status of the flow execution.
    #
    # Flow executions time out after 24 hours.
    member status : (AWS::BedrockAgentRuntime::FlowExecutionStatus | ::String), "status", converter: AWS::BedrockAgentRuntime::Converters::FlowExecutionStatus, required: true

    # **Required.**
    # The timestamp when the flow execution started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the flow alias used for the execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", required: true

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", required: true

    # **Required.**
    # The version of the flow used for the execution.
    member flow_version : ::String, "flowVersion", required: true

    # The timestamp when the flow execution ended. This field is only
    # populated when the execution has completed, failed, timed out, or been
    # aborted.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of errors that occurred during the flow execution. Each error
    # includes an error code, message, and the node where the error
    # occurred, if applicable.
    member errors : ::Array(AWS::BedrockAgentRuntime::FlowExecutionError), "errors"

    define_shape_methods
  end

  class GetIngestedDocumentAclRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that contains the
    # document.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # The unique identifier of the data source that contains the document.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The unique identifier of the document to retrieve the ingested access
    # control list (ACL) for.
    member document_id : ::String, "documentId", required: true

    define_shape_methods
  end

  class GetIngestedDocumentAclResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ingested document access control list (ACL) containing allow and
    # deny membership information.
    member document_acl : AWS::BedrockAgentRuntime::DocumentAcl, "documentAcl", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document_acl="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetInvocationStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the invocation in UUID format.
    member invocation_identifier : ::String, "invocationIdentifier", required: true

    # **Required.**
    # The unique identifier (in UUID format) for the specific invocation
    # step to retrieve.
    member invocation_step_id : ::String, "invocationStepId", ignore_serialize: true, required: true, http: {location: :label, wire: "invocationStepId"}

    # **Required.**
    # The unique identifier for the invocation step's associated session.
    # You can specify either the session's `sessionId` or its Amazon
    # Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class GetInvocationStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The complete details of the requested invocation step.
    member invocation_step : AWS::BedrockAgentRuntime::InvocationStep, "invocationStep", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_step="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the session to retrieve. You can specify
    # either the session's `sessionId` or its Amazon Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the session in UUID format.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The current status of the session.
    member session_status : (AWS::BedrockAgentRuntime::SessionStatus | ::String), "sessionStatus", converter: AWS::BedrockAgentRuntime::Converters::SessionStatus, required: true

    # **Required.**
    # The timestamp for when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the session was last modified.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A map of key-value pairs containing attributes persisted across the
    # session.
    member session_metadata : ::Hash(::String, ::String), "sessionMetadata"

    # The Amazon Resource Name (ARN) of the Key Management Service key used
    # to encrypt the session data. For more information, see [Amazon Bedrock
    # session
    # encryption](https://docs.aws.amazon.com/bedrock/latest/userguide/session-encryption.html).
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuadrailAction, GuadrailAction,
    {Intervened, "INTERVENED", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailAction, GuardrailAction,
    {Intervened, "INTERVENED", ""},
    {None, "NONE", ""},
  )

  # Assessment details of the content analyzed by Guardrails.
  class GuardrailAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Topic policy details of the Guardrail.
    member topic_policy : AWS::BedrockAgentRuntime::GuardrailTopicPolicyAssessment, "topicPolicy"

    # Content policy details of the Guardrail.
    member content_policy : AWS::BedrockAgentRuntime::GuardrailContentPolicyAssessment, "contentPolicy"

    # Word policy details of the Guardrail.
    member word_policy : AWS::BedrockAgentRuntime::GuardrailWordPolicyAssessment, "wordPolicy"

    # Sensitive Information policy details of Guardrail.
    member sensitive_information_policy : AWS::BedrockAgentRuntime::GuardrailSensitiveInformationPolicyAssessment, "sensitiveInformationPolicy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topic_policy="
      io << "[REDACTED]"
      io << ", content_policy="
      io << "[REDACTED]"
      io << ", word_policy="
      io << "[REDACTED]"
      io << ", sensitive_information_policy="
      io << "[REDACTED]"
      io << ">"
    end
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

  # The configuration details for the guardrail.
  class GuardrailConfigurationWithArn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the guardrail.
    member guardrail_identifier : ::String, "guardrailIdentifier", required: true

    # **Required.**
    # The version of the guardrail.
    member guardrail_version : ::String, "guardrailVersion", required: true

    define_shape_methods
  end

  # Details of the content filter used in the Guardrail.
  class GuardrailContentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of content detected in the filter by the Guardrail.
    member type_ : (AWS::BedrockAgentRuntime::GuardrailContentFilterType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::GuardrailContentFilterType

    # The confidence level regarding the content detected in the filter by
    # the Guardrail.
    member confidence : (AWS::BedrockAgentRuntime::GuardrailContentFilterConfidence | ::String), "confidence", converter: AWS::BedrockAgentRuntime::Converters::GuardrailContentFilterConfidence

    # The action placed on the content by the Guardrail filter.
    member action : (AWS::BedrockAgentRuntime::GuardrailContentPolicyAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailContentPolicyAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", confidence="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailContentFilterConfidence, GuardrailContentFilterConfidence,
    {None, "NONE", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailContentFilterType, GuardrailContentFilterType,
    {Insults, "INSULTS", ""},
    {Hate, "HATE", ""},
    {Sexual, "SEXUAL", ""},
    {Violence, "VIOLENCE", ""},
    {Misconduct, "MISCONDUCT", ""},
    {PromptAttack, "PROMPT_ATTACK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailContentPolicyAction, GuardrailContentPolicyAction,
    {Blocked, "BLOCKED", ""},
  )

  # The details of the policy assessment in the Guardrails filter.
  class GuardrailContentPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filter details of the policy assessment used in the Guardrails
    # filter.
    member filters : ::Array(AWS::BedrockAgentRuntime::GuardrailContentFilter), "filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The custom word details for the filter in the Guardrail.
  class GuardrailCustomWord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The match details for the custom word filter in the Guardrail.
    member match : ::String, "match"

    # The action details for the custom word filter in the Guardrail.
    member action : (AWS::BedrockAgentRuntime::GuardrailWordPolicyAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailWordPolicyAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " match="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A guardrail event.
  class GuardrailEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The guardrail action.
    member action : (AWS::BedrockAgentRuntime::GuadrailAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuadrailAction

    define_shape_methods
  end

  # The managed word details for the filter in the Guardrail.
  class GuardrailManagedWord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The match details for the managed word filter in the Guardrail.
    member match : ::String, "match"

    # The type details for the managed word filter in the Guardrail.
    member type_ : (AWS::BedrockAgentRuntime::GuardrailManagedWordType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::GuardrailManagedWordType

    # The action details for the managed word filter in the Guardrail.
    member action : (AWS::BedrockAgentRuntime::GuardrailWordPolicyAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailWordPolicyAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " match="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailManagedWordType, GuardrailManagedWordType,
    {Profanity, "PROFANITY", ""},
  )

  # The Guardrail filter to identify and remove personally identifiable
  # information (PII).
  class GuardrailPiiEntityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of PII the Guardrail filter has identified and removed.
    member type_ : (AWS::BedrockAgentRuntime::GuardrailPiiEntityType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::GuardrailPiiEntityType

    # The match to settings in the Guardrail filter to identify and remove
    # PII.
    member match : ::String, "match"

    # The action of the Guardrail filter to identify and remove PII.
    member action : (AWS::BedrockAgentRuntime::GuardrailSensitiveInformationPolicyAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailSensitiveInformationPolicyAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", match="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailPiiEntityType, GuardrailPiiEntityType,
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

  # The details for the regex filter used in the Guardrail.
  class GuardrailRegexFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name details for the regex filter used in the Guardrail.
    member name : ::String, "name"

    # The regex details for the regex filter used in the Guardrail.
    member regex : ::String, "regex"

    # The match details for the regex filter used in the Guardrail.
    member match : ::String, "match"

    # The action details for the regex filter used in the Guardrail.
    member action : (AWS::BedrockAgentRuntime::GuardrailSensitiveInformationPolicyAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailSensitiveInformationPolicyAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", regex="
      io << "[REDACTED]"
      io << ", match="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailSensitiveInformationPolicyAction, GuardrailSensitiveInformationPolicyAction,
    {Blocked, "BLOCKED", ""},
    {Anonymized, "ANONYMIZED", ""},
  )

  # The details of the sensitive policy assessment used in the Guardrail.
  class GuardrailSensitiveInformationPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the PII entities used in the sensitive policy
    # assessment for the Guardrail.
    member pii_entities : ::Array(AWS::BedrockAgentRuntime::GuardrailPiiEntityFilter), "piiEntities"

    # The details of the regexes used in the sensitive policy assessment for
    # the Guardrail.
    member regexes : ::Array(AWS::BedrockAgentRuntime::GuardrailRegexFilter), "regexes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pii_entities="
      io << "[REDACTED]"
      io << ", regexes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details for a specific topic defined in the Guardrail.
  class GuardrailTopic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name details on a specific topic in the Guardrail.
    member name : ::String, "name"

    # The type details on a specific topic in the Guardrail.
    member type_ : (AWS::BedrockAgentRuntime::GuardrailTopicType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::GuardrailTopicType

    # The action details on a specific topic in the Guardrail.
    member action : (AWS::BedrockAgentRuntime::GuardrailTopicPolicyAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailTopicPolicyAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailTopicPolicyAction, GuardrailTopicPolicyAction,
    {Blocked, "BLOCKED", ""},
  )

  # The details of the policy assessment used in the Guardrail.
  class GuardrailTopicPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic details of the policy assessment used in the Guardrail.
    member topics : ::Array(AWS::BedrockAgentRuntime::GuardrailTopic), "topics"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " topics="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailTopicType, GuardrailTopicType,
    {Deny, "DENY", ""},
  )

  # The trace details used in the Guardrail.
  class GuardrailTrace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The trace action details used with the Guardrail.
    member action : (AWS::BedrockAgentRuntime::GuardrailAction | ::String), "action", converter: AWS::BedrockAgentRuntime::Converters::GuardrailAction

    # The details of the trace Id used in the Guardrail Trace.
    member trace_id : ::String, "traceId"

    # The details of the input assessments used in the Guardrail Trace.
    member input_assessments : ::Array(AWS::BedrockAgentRuntime::GuardrailAssessment), "inputAssessments"

    # The details of the output assessments used in the Guardrail Trace.
    member output_assessments : ::Array(AWS::BedrockAgentRuntime::GuardrailAssessment), "outputAssessments"

    # Contains information about the Guardrail output.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      io << "[REDACTED]"
      io << ", trace_id="
      io << "[REDACTED]"
      io << ", input_assessments="
      io << "[REDACTED]"
      io << ", output_assessments="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::GuardrailWordPolicyAction, GuardrailWordPolicyAction,
    {Blocked, "BLOCKED", ""},
  )

  # The assessment details for words defined in the Guardrail filter.
  class GuardrailWordPolicyAssessment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom word details for words defined in the Guardrail filter.
    member custom_words : ::Array(AWS::BedrockAgentRuntime::GuardrailCustomWord), "customWords"

    # The managed word lists for words defined in the Guardrail filter.
    member managed_word_lists : ::Array(AWS::BedrockAgentRuntime::GuardrailManagedWord), "managedWordLists"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " custom_words="
      io << "[REDACTED]"
      io << ", managed_word_lists="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Image content for an invocation step.
  class ImageBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the image.
    member format : (AWS::BedrockAgentRuntime::ImageFormat | ::String), "format", converter: AWS::BedrockAgentRuntime::Converters::ImageFormat, required: true

    # **Required.**
    # The source for the image.
    member source : AWS::BedrockAgentRuntime::ImageSource::Type, "source", converter: AWS::BedrockAgentRuntime::ImageSource, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ImageFormat, ImageFormat,
    {Png, "png", ""},
    {Jpeg, "jpeg", ""},
    {Gif, "gif", ""},
    {Webp, "webp", ""},
  )

  # Details about an image in the result from a function in the action group
  # invocation. You can specify images only when the function is a computer
  # use action. For more information, see [Configure an Amazon Bedrock Agent
  # to complete tasks with computer use
  # tools](https://docs.aws.amazon.com/bedrock/latest/userguide/agent-computer-use.html).
  class ImageInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of image in the result.
    member format : (AWS::BedrockAgentRuntime::ImageInputFormat | ::String), "format", converter: AWS::BedrockAgentRuntime::Converters::ImageInputFormat, required: true

    # **Required.**
    # The source of the image in the result.
    member source : AWS::BedrockAgentRuntime::ImageInputSource::Type, "source", converter: AWS::BedrockAgentRuntime::ImageInputSource, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ImageInputFormat, ImageInputFormat,
    {Png, "png", ""},
    {Jpeg, "jpeg", ""},
    {Gif, "gif", ""},
    {Webp, "webp", ""},
  )

  # Details about the source of an input image in the result from a function
  # in the action group invocation.
  module ImageInputSource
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
      # The raw image bytes for the image. If you use an Amazon Web Services
      # SDK, you don't need to encode the image bytes in base64.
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
            "ImageInputSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ImageInputSource",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::ImageInputSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::ImageInputSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::ImageInputSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::ImageInputSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::ImageInputSource.to_json(__v, json) } }
        end
      end
    end
  end

  # The source for an image.
  module ImageSource
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
        {as_s3_location, Variants::S3Location, AWS::BedrockAgentRuntime::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The raw image bytes for the image. If you use an Amazon Web Services
      # SDK, you don't need to encode the image bytes in base64.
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

      # The path to the Amazon S3 bucket where the image is stored.
      class S3Location
        getter value : AWS::BedrockAgentRuntime::S3Location

        def initialize(@value : AWS::BedrockAgentRuntime::S3Location)
        end

        include Readers
        override_variant_reader(as_s3_location, AWS::BedrockAgentRuntime::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Variants::S3Location | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
      {s3_location, S3Location, AWS::BedrockAgentRuntime::S3Location},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::ImageSource::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::ImageSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::ImageSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::ImageSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::ImageSource.to_json(__v, json) } }
        end
      end
    end
  end

  # Settings for implicit filtering, where a model generates a metadata
  # filter based on the prompt.
  class ImplicitFilterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Metadata that can be used in a filter.
    member metadata_attributes : ::Array(AWS::BedrockAgentRuntime::MetadataAttributeSchema), "metadataAttributes", required: true

    # **Required.**
    # The model that generates the filter.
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

  # The configuration for inference settings when generating responses using
  # RetrieveAndGenerate.
  class InferenceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration settings specific to text generation while generating
    # responses using RetrieveAndGenerate.
    member text_inference_config : AWS::BedrockAgentRuntime::TextInferenceConfig, "textInferenceConfig"

    define_shape_methods
  end

  # Specifications about the inference parameters that were provided
  # alongside the prompt. These are specified in the
  # [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
  # object that was set when the agent was created or updated. For more
  # information, see [Inference parameters for foundation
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

    # The maximum number of tokens allowed in the generated response.
    member maximum_length : ::Int32, "maximumLength"

    # A list of stop sequences. A stop sequence is a sequence of characters
    # that causes the model to stop generating the response.
    member stop_sequences : ::Array(::String), "stopSequences"

    define_shape_methods
  end

  # Contains intermediate response for code interpreter if any files have
  # been generated.
  class InlineAgentFilePart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Files containing intermediate response for the user.
    member files : ::Array(AWS::BedrockAgentRuntime::OutputFile), "files"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " files="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains a part of an agent response and citations for it.
  class InlineAgentPayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A part of the agent response in bytes.
    member bytes : ::Bytes, "bytes", converter: AWS::JSON::Base64Converter

    # Contains citations for a part of an agent response.
    member attribution : AWS::BedrockAgentRuntime::Attribution, "attribution"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ", attribution="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response from invoking the agent and associated citations and trace
  # information.
  module InlineAgentResponseStream
    module Readers
      define_variant_readers(
        {as_chunk, Variants::Chunk, AWS::BedrockAgentRuntime::InlineAgentPayloadPart},
        {as_trace, Variants::Trace, AWS::BedrockAgentRuntime::InlineAgentTracePart},
        {as_return_control, Variants::ReturnControl, AWS::BedrockAgentRuntime::InlineAgentReturnControlPayload},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentRuntime::ValidationException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
        {as_conflict_exception, Variants::ConflictException, AWS::BedrockAgentRuntime::ConflictException},
        {as_dependency_failed_exception, Variants::DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
        {as_bad_gateway_exception, Variants::BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
        {as_files, Variants::Files, AWS::BedrockAgentRuntime::InlineAgentFilePart},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains a part of an agent response and citations for it.
      class Chunk
        getter value : AWS::BedrockAgentRuntime::InlineAgentPayloadPart

        def initialize(@value : AWS::BedrockAgentRuntime::InlineAgentPayloadPart)
        end

        include Readers
        override_variant_reader(as_chunk, AWS::BedrockAgentRuntime::InlineAgentPayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InlineAgentPayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about the agent and session, alongside the
      # agent's reasoning process and results from calling actions and
      # querying knowledge bases and metadata about the trace. You can use the
      # trace to understand how the agent arrived at the response it provided
      # the customer. For more information, see [Trace
      # events](https://docs.aws.amazon.com/bedrock/latest/userguide/trace-events.html).
      class Trace
        getter value : AWS::BedrockAgentRuntime::InlineAgentTracePart

        def initialize(@value : AWS::BedrockAgentRuntime::InlineAgentTracePart)
        end

        include Readers
        override_variant_reader(as_trace, AWS::BedrockAgentRuntime::InlineAgentTracePart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InlineAgentTracePart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the parameters and information that the agent elicited from
      # the customer to carry out an action. This information is returned to
      # the system and can be used in your own setup for fulfilling the
      # action.
      class ReturnControl
        getter value : AWS::BedrockAgentRuntime::InlineAgentReturnControlPayload

        def initialize(@value : AWS::BedrockAgentRuntime::InlineAgentReturnControlPayload)
        end

        include Readers
        override_variant_reader(as_return_control, AWS::BedrockAgentRuntime::InlineAgentReturnControlPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InlineAgentReturnControlPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred. Retry your request.
      class InternalServerException
        getter value : AWS::BedrockAgentRuntime::InternalServerException

        def initialize(@value : AWS::BedrockAgentRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input validation failed. Check your request parameters and retry the
      # request.
      class ValidationException
        getter value : AWS::BedrockAgentRuntime::ValidationException

        def initialize(@value : AWS::BedrockAgentRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The specified resource Amazon Resource Name (ARN) was not found. Check
      # the Amazon Resource Name (ARN) and try your request again.
      class ResourceNotFoundException
        getter value : AWS::BedrockAgentRuntime::ResourceNotFoundException

        def initialize(@value : AWS::BedrockAgentRuntime::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::BedrockAgentRuntime::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The number of requests exceeds the service quota. Resubmit your
      # request later.
      class ServiceQuotaExceededException
        getter value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException

        def initialize(@value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::BedrockAgentRuntime::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ServiceQuotaExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The number of requests exceeds the limit. Resubmit your request later.
      class ThrottlingException
        getter value : AWS::BedrockAgentRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockAgentRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request is denied because of missing access permissions. Check
      # your permissions and retry your request.
      class AccessDeniedException
        getter value : AWS::BedrockAgentRuntime::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentRuntime::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentRuntime::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was a conflict performing an operation. Resolve the conflict and
      # retry your request.
      class ConflictException
        getter value : AWS::BedrockAgentRuntime::ConflictException

        def initialize(@value : AWS::BedrockAgentRuntime::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::BedrockAgentRuntime::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency. Check the resource
      # configurations and retry the request.
      class DependencyFailedException
        getter value : AWS::BedrockAgentRuntime::DependencyFailedException

        def initialize(@value : AWS::BedrockAgentRuntime::DependencyFailedException)
        end

        include Readers
        override_variant_reader(as_dependency_failed_exception, AWS::BedrockAgentRuntime::DependencyFailedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::DependencyFailedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency due to a server issue. Retry your
      # request.
      class BadGatewayException
        getter value : AWS::BedrockAgentRuntime::BadGatewayException

        def initialize(@value : AWS::BedrockAgentRuntime::BadGatewayException)
        end

        include Readers
        override_variant_reader(as_bad_gateway_exception, AWS::BedrockAgentRuntime::BadGatewayException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::BadGatewayException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains intermediate response for code interpreter if any files have
      # been generated.
      class Files
        getter value : AWS::BedrockAgentRuntime::InlineAgentFilePart

        def initialize(@value : AWS::BedrockAgentRuntime::InlineAgentFilePart)
        end

        include Readers
        override_variant_reader(as_files, AWS::BedrockAgentRuntime::InlineAgentFilePart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InlineAgentFilePart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Chunk | Variants::Trace | Variants::ReturnControl | Variants::InternalServerException | Variants::ValidationException | Variants::ResourceNotFoundException | Variants::ServiceQuotaExceededException | Variants::ThrottlingException | Variants::AccessDeniedException | Variants::ConflictException | Variants::DependencyFailedException | Variants::BadGatewayException | Variants::Files | Unknown

    define_variant_factories(
      {chunk, Chunk, AWS::BedrockAgentRuntime::InlineAgentPayloadPart},
      {trace, Trace, AWS::BedrockAgentRuntime::InlineAgentTracePart},
      {return_control, ReturnControl, AWS::BedrockAgentRuntime::InlineAgentReturnControlPayload},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
      {validation_exception, ValidationException, AWS::BedrockAgentRuntime::ValidationException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
      {conflict_exception, ConflictException, AWS::BedrockAgentRuntime::ConflictException},
      {dependency_failed_exception, DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
      {bad_gateway_exception, BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
      {files, Files, AWS::BedrockAgentRuntime::InlineAgentFilePart},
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
                 when "trace"                         then Variants::Trace.new(pull)
                 when "returnControl"                 then Variants::ReturnControl.new(pull)
                 when "internalServerException"       then Variants::InternalServerException.new(pull)
                 when "validationException"           then Variants::ValidationException.new(pull)
                 when "resourceNotFoundException"     then Variants::ResourceNotFoundException.new(pull)
                 when "serviceQuotaExceededException" then Variants::ServiceQuotaExceededException.new(pull)
                 when "throttlingException"           then Variants::ThrottlingException.new(pull)
                 when "accessDeniedException"         then Variants::AccessDeniedException.new(pull)
                 when "conflictException"             then Variants::ConflictException.new(pull)
                 when "dependencyFailedException"     then Variants::DependencyFailedException.new(pull)
                 when "badGatewayException"           then Variants::BadGatewayException.new(pull)
                 when "files"                         then Variants::Files.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InlineAgentResponseStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InlineAgentResponseStream",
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
              in Variants::Trace                         then "trace"
              in Variants::ReturnControl                 then "returnControl"
              in Variants::InternalServerException       then "internalServerException"
              in Variants::ValidationException           then "validationException"
              in Variants::ResourceNotFoundException     then "resourceNotFoundException"
              in Variants::ServiceQuotaExceededException then "serviceQuotaExceededException"
              in Variants::ThrottlingException           then "throttlingException"
              in Variants::AccessDeniedException         then "accessDeniedException"
              in Variants::ConflictException             then "conflictException"
              in Variants::DependencyFailedException     then "dependencyFailedException"
              in Variants::BadGatewayException           then "badGatewayException"
              in Variants::Files                         then "files"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::InlineAgentResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::InlineAgentResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::InlineAgentResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::InlineAgentResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::InlineAgentResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information to return from the action group that the agent has
  # predicted to invoke.
  #
  # This data type is used in the [InvokeAgent
  # response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  # API operation.
  class InlineAgentReturnControlPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain information about the parameters and
    # inputs that need to be sent into the API operation or function, based
    # on what the agent determines from its session with the user.
    member invocation_inputs : ::Array(AWS::BedrockAgentRuntime::InvocationInputMember::Type), "invocationInputs", converter: AWS::BedrockAgentRuntime::InvocationInputMember::JSONArrayConverter

    # The identifier of the action group invocation.
    member invocation_id : ::String, "invocationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_inputs="
      io << "[REDACTED]"
      io << ", invocation_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the agent and session, alongside the agent's
  # reasoning process and results from calling API actions and querying
  # knowledge bases and metadata about the trace. You can use the trace to
  # understand how the agent arrived at the response it provided the
  # customer. For more information, see [Trace
  # enablement](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-test.html#trace-enablement).
  class InlineAgentTracePart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the session with the agent.
    member session_id : ::String, "sessionId"

    # Contains one part of the agent's reasoning process and results from
    # calling API actions and querying knowledge bases. You can use the
    # trace to understand how the agent arrived at the response it provided
    # the customer. For more information, see [Trace
    # enablement](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-test.html#trace-enablement).
    member trace : AWS::BedrockAgentRuntime::Trace::Type, "trace", converter: AWS::BedrockAgentRuntime::Trace

    # The caller chain for the trace part.
    member caller_chain : ::Array(AWS::BedrockAgentRuntime::Caller::Type), "callerChain", converter: AWS::BedrockAgentRuntime::Caller::JSONArrayConverter

    # The time that trace occurred.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::DateTimeStringConverter

    # The collaborator name for the trace part.
    member collaborator_name : ::String, "collaboratorName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      io << "[REDACTED]"
      io << ", trace="
      io << "[REDACTED]"
      io << ", caller_chain="
      io << "[REDACTED]"
      io << ", event_time="
      io << "[REDACTED]"
      io << ", collaborator_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Settings for a model called with InvokeInlineAgent.
  class InlineBedrockModelConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The latency configuration for the model.
    member performance_config : AWS::BedrockAgentRuntime::PerformanceConfiguration, "performanceConfig"

    define_shape_methods
  end

  # Contains parameters that specify various attributes that persist across
  # a session or prompt. You can define session state attributes as
  # key-value pairs when writing a [Lambda
  # function](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-lambda.html)
  # for an action group or pass them when making an `InvokeInlineAgent`
  # request. Use session state attributes to control and provide
  # conversational context for your inline agent and to help customize your
  # agent's behavior. For more information, see [Control session
  # context](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html)
  class InlineSessionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains attributes that persist across a session and the values of
    # those attributes.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # Contains attributes that persist across a session and the values of
    # those attributes.
    member prompt_session_attributes : ::Hash(::String, ::String), "promptSessionAttributes"

    # Contains information about the results from the action group
    # invocation. For more information, see [Return control to the agent
    # developer](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-returncontrol.html).
    #
    # **Note:**
    #
    # If you include this field in the `sessionState` field, the `inputText`
    # field will be ignored.
    member return_control_invocation_results : ::Array(AWS::BedrockAgentRuntime::InvocationResultMember::Type), "returnControlInvocationResults", converter: AWS::BedrockAgentRuntime::InvocationResultMember::JSONArrayConverter

    # The identifier of the invocation of an action. This value must match
    # the `invocationId` returned in the `InvokeInlineAgent` response for
    # the action whose results are provided in the
    # `returnControlInvocationResults` field. For more information, see
    # [Return control to the agent
    # developer](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-returncontrol.html).
    member invocation_id : ::String, "invocationId"

    # Contains information about the files used by code interpreter.
    member files : ::Array(AWS::BedrockAgentRuntime::InputFile), "files"

    # Contains the conversation history that persist across sessions.
    member conversation_history : AWS::BedrockAgentRuntime::ConversationHistory, "conversationHistory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_attributes="
      @session_attributes.inspect(io)
      io << ", prompt_session_attributes="
      @prompt_session_attributes.inspect(io)
      io << ", return_control_invocation_results="
      io << "[REDACTED]"
      io << ", invocation_id="
      @invocation_id.inspect(io)
      io << ", files="
      io << "[REDACTED]"
      io << ", conversation_history="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details of the source files.
  class InputFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the source file.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies where the files are located.
    member source : AWS::BedrockAgentRuntime::FileSource, "source", required: true

    # **Required.**
    # Specifies how the source files will be used by the code interpreter.
    member use_case : (AWS::BedrockAgentRuntime::FileUseCase | ::String), "useCase", converter: AWS::BedrockAgentRuntime::Converters::FileUseCase, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", source="
      io << "[REDACTED]"
      io << ", use_case="
      @use_case.inspect(io)
      io << ">"
    end
  end

  # Contains the image data for multimodal knowledge base queries, including
  # format and content.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_RequestSyntax)
  #   – in the `image` field
  class InputImage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the input image. Supported formats include png, gif,
    # jpeg, and webp.
    member format : (AWS::BedrockAgentRuntime::InputImageFormat | ::String), "format", converter: AWS::BedrockAgentRuntime::Converters::InputImageFormat, required: true

    # **Required.**
    # The base64-encoded image data for inline image content. Maximum size
    # is 5MB.
    member inline_content : ::Bytes, "inlineContent", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " format="
      @format.inspect(io)
      io << ", inline_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::InputImageFormat, InputImageFormat,
    {Png, "png", ""},
    {Jpeg, "jpeg", ""},
    {Gif, "gif", ""},
    {Webp, "webp", ""},
  )

  # Contains information about the prompt to optimize.
  module InputPrompt
    module Readers
      define_variant_readers(
        {as_text_prompt, Variants::TextPrompt, AWS::BedrockAgentRuntime::TextPrompt},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about the text prompt to optimize.
      class TextPrompt
        getter value : AWS::BedrockAgentRuntime::TextPrompt

        def initialize(@value : AWS::BedrockAgentRuntime::TextPrompt)
        end

        include Readers
        override_variant_reader(as_text_prompt, AWS::BedrockAgentRuntime::TextPrompt)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::TextPrompt.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextPrompt | Unknown

    define_variant_factories(
      {text_prompt, TextPrompt, AWS::BedrockAgentRuntime::TextPrompt},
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
                 when "textPrompt" then Variants::TextPrompt.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InputPrompt",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InputPrompt",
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
              in Variants::TextPrompt then "textPrompt"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::InputPrompt::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::InputPrompt.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::InputPrompt.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::InputPrompt.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::InputPrompt.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::InputQueryType, InputQueryType,
    {Text, "TEXT", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # The reason for the exception. If the reason is
    # `BEDROCK_MODEL_INVOCATION_SERVICE_UNAVAILABLE`, the model invocation
    # service is unavailable. Retry your request.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Contains information pertaining to the action group or knowledge base
  # that is being invoked.
  class InvocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # Specifies whether the agent is invoking an action group or a knowledge
    # base.
    member invocation_type : (AWS::BedrockAgentRuntime::InvocationType | ::String), "invocationType", converter: AWS::BedrockAgentRuntime::Converters::InvocationType

    # Contains information about the action group to be invoked.
    member action_group_invocation_input : AWS::BedrockAgentRuntime::ActionGroupInvocationInput, "actionGroupInvocationInput"

    # Contains details about the knowledge base to look up and the query to
    # be made.
    member knowledge_base_lookup_input : AWS::BedrockAgentRuntime::KnowledgeBaseLookupInput, "knowledgeBaseLookupInput"

    # Contains information about the code interpreter to be invoked.
    member code_interpreter_invocation_input : AWS::BedrockAgentRuntime::CodeInterpreterInvocationInput, "codeInterpreterInvocationInput"

    # The collaborator's invocation input.
    member agent_collaborator_invocation_input : AWS::BedrockAgentRuntime::AgentCollaboratorInvocationInput, "agentCollaboratorInvocationInput"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", invocation_type="
      io << "[REDACTED]"
      io << ", action_group_invocation_input="
      io << "[REDACTED]"
      io << ", knowledge_base_lookup_input="
      io << "[REDACTED]"
      io << ", code_interpreter_invocation_input="
      io << "[REDACTED]"
      io << ", agent_collaborator_invocation_input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about the API operation or function that the agent
  # predicts should be called.
  #
  # This data type is used in the following API operations:
  #
  # - In the `returnControl` field of the [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  module InvocationInputMember
    module Readers
      define_variant_readers(
        {as_api_invocation_input, Variants::ApiInvocationInput, AWS::BedrockAgentRuntime::ApiInvocationInput},
        {as_function_invocation_input, Variants::FunctionInvocationInput, AWS::BedrockAgentRuntime::FunctionInvocationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about the API operation that the agent predicts
      # should be called.
      class ApiInvocationInput
        getter value : AWS::BedrockAgentRuntime::ApiInvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::ApiInvocationInput)
        end

        include Readers
        override_variant_reader(as_api_invocation_input, AWS::BedrockAgentRuntime::ApiInvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ApiInvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about the function that the agent predicts should
      # be called.
      class FunctionInvocationInput
        getter value : AWS::BedrockAgentRuntime::FunctionInvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::FunctionInvocationInput)
        end

        include Readers
        override_variant_reader(as_function_invocation_input, AWS::BedrockAgentRuntime::FunctionInvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FunctionInvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ApiInvocationInput | Variants::FunctionInvocationInput | Unknown

    define_variant_factories(
      {api_invocation_input, ApiInvocationInput, AWS::BedrockAgentRuntime::ApiInvocationInput},
      {function_invocation_input, FunctionInvocationInput, AWS::BedrockAgentRuntime::FunctionInvocationInput},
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
                 when "apiInvocationInput"      then Variants::ApiInvocationInput.new(pull)
                 when "functionInvocationInput" then Variants::FunctionInvocationInput.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvocationInputMember",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvocationInputMember",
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
              in Variants::ApiInvocationInput      then "apiInvocationInput"
              in Variants::FunctionInvocationInput then "functionInvocationInput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::InvocationInputMember::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::InvocationInputMember.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::InvocationInputMember.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::InvocationInputMember.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::InvocationInputMember.to_json(__v, json) } }
        end
      end
    end
  end

  # A result from the invocation of an action. For more information, see
  # [Return control to the agent
  # developer](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-returncontrol.html)
  # and [Control session
  # context](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html).
  #
  # This data type is used in the following API operations:
  #
  # - [InvokeAgent
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_RequestSyntax)
  module InvocationResultMember
    module Readers
      define_variant_readers(
        {as_api_result, Variants::ApiResult, AWS::BedrockAgentRuntime::ApiResult},
        {as_function_result, Variants::FunctionResult, AWS::BedrockAgentRuntime::FunctionResult},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The result from the API response from the action group invocation.
      class ApiResult
        getter value : AWS::BedrockAgentRuntime::ApiResult

        def initialize(@value : AWS::BedrockAgentRuntime::ApiResult)
        end

        include Readers
        override_variant_reader(as_api_result, AWS::BedrockAgentRuntime::ApiResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ApiResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The result from the function from the action group invocation.
      class FunctionResult
        getter value : AWS::BedrockAgentRuntime::FunctionResult

        def initialize(@value : AWS::BedrockAgentRuntime::FunctionResult)
        end

        include Readers
        override_variant_reader(as_function_result, AWS::BedrockAgentRuntime::FunctionResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FunctionResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ApiResult | Variants::FunctionResult | Unknown

    define_variant_factories(
      {api_result, ApiResult, AWS::BedrockAgentRuntime::ApiResult},
      {function_result, FunctionResult, AWS::BedrockAgentRuntime::FunctionResult},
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
                 when "apiResult"      then Variants::ApiResult.new(pull)
                 when "functionResult" then Variants::FunctionResult.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvocationResultMember",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvocationResultMember",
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
              in Variants::ApiResult      then "apiResult"
              in Variants::FunctionResult then "functionResult"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::InvocationResultMember::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::InvocationResultMember.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::InvocationResultMember.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::InvocationResultMember.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::InvocationResultMember.to_json(__v, json) } }
        end
      end
    end
  end

  # Stores fine-grained state checkpoints, including text and images, for
  # each interaction in an invocation in a session. For more information
  # about sessions, see [Store and retrieve conversation history and context
  # with Amazon Bedrock
  # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
  class InvocationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session containing the invocation step.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The unique identifier (in UUID format) for the invocation that
    # includes the invocation step.
    member invocation_id : ::String, "invocationId", required: true

    # **Required.**
    # The unique identifier (in UUID format) for the invocation step.
    member invocation_step_id : ::String, "invocationStepId", required: true

    # **Required.**
    # The timestamp for when the invocation step was created.
    member invocation_step_time : ::Time, "invocationStepTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Payload content, such as text and images, for the invocation step.
    member payload : AWS::BedrockAgentRuntime::InvocationStepPayload::Type, "payload", converter: AWS::BedrockAgentRuntime::InvocationStepPayload, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", invocation_id="
      @invocation_id.inspect(io)
      io << ", invocation_step_id="
      @invocation_step_id.inspect(io)
      io << ", invocation_step_time="
      @invocation_step_time.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Payload content, such as text and images, for the invocation step.
  module InvocationStepPayload
    module Readers
      define_variant_readers(
        {as_content_blocks, Variants::ContentBlocks, ::Array(AWS::BedrockAgentRuntime::BedrockSessionContentBlock::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The content for the invocation step.
      class ContentBlocks
        getter value : ::Array(AWS::BedrockAgentRuntime::BedrockSessionContentBlock::Type)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::BedrockSessionContentBlock::Type))
        end

        include Readers
        override_variant_reader(as_content_blocks, ::Array(AWS::BedrockAgentRuntime::BedrockSessionContentBlock::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::BedrockSessionContentBlock::Type
          pull.read_array { arr << AWS::BedrockAgentRuntime::BedrockSessionContentBlock.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::BedrockSessionContentBlock::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::ContentBlocks | Unknown

    define_variant_factories(
      {content_blocks, ContentBlocks, ::Array(AWS::BedrockAgentRuntime::BedrockSessionContentBlock::Type)},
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
                 when "contentBlocks" then Variants::ContentBlocks.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InvocationStepPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InvocationStepPayload",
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
              in Variants::ContentBlocks then "contentBlocks"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::InvocationStepPayload::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::InvocationStepPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::InvocationStepPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::InvocationStepPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::InvocationStepPayload.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains details about an invocation step within an invocation in a
  # session. For more information about sessions, see [Store and retrieve
  # conversation history and context with Amazon Bedrock
  # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
  class InvocationStepSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the session associated with the invocation
    # step.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # A unique identifier for the invocation in UUID format.
    member invocation_id : ::String, "invocationId", required: true

    # **Required.**
    # The unique identifier (in UUID format) for the invocation step.
    member invocation_step_id : ::String, "invocationStepId", required: true

    # **Required.**
    # The timestamp for when the invocation step was created.
    member invocation_step_time : ::Time, "invocationStepTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains details about an invocation in a session. For more information
  # about sessions, see [Store and retrieve conversation history and context
  # with Amazon Bedrock
  # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
  class InvocationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the session associated with the invocation.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # A unique identifier for the invocation in UUID format.
    member invocation_id : ::String, "invocationId", required: true

    # **Required.**
    # The timestamp for when the invocation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::InvocationType, InvocationType,
    {ActionGroup, "ACTION_GROUP", ""},
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {Finish, "FINISH", ""},
    {ActionGroupCodeInterpreter, "ACTION_GROUP_CODE_INTERPRETER", ""},
    {AgentCollaborator, "AGENT_COLLABORATOR", ""},
  )

  class InvokeAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains parameters that specify various attributes of the session.
    # For more information, see [Control session
    # context](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html).
    #
    # **Note:**
    #
    # If you include `returnControlInvocationResults` in the `sessionState`
    # field, the `inputText` field will be ignored.
    member session_state : AWS::BedrockAgentRuntime::SessionState, "sessionState"

    # **Required.**
    # The unique identifier of the agent to use.
    member agent_id : ::String, "agentId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentId"}

    # **Required.**
    # The alias of the agent to use.
    member agent_alias_id : ::String, "agentAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentAliasId"}

    # **Required.**
    # The unique identifier of the session. Use the same value across
    # requests to continue the same conversation.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # Specifies whether to end the session with the agent or not.
    member end_session : ::Bool, "endSession"

    # Specifies whether to turn on the trace or not to track the agent's
    # reasoning process. For more information, see [Trace
    # enablement](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-test.html#trace-events).
    member enable_trace : ::Bool, "enableTrace"

    # The prompt text to send the agent.
    #
    # **Note:**
    #
    # If you include `returnControlInvocationResults` in the `sessionState`
    # field, the `inputText` field will be ignored.
    member input_text : ::String, "inputText"

    # The unique identifier of the agent memory.
    member memory_id : ::String, "memoryId"

    # Model performance settings for the request.
    member bedrock_model_configurations : AWS::BedrockAgentRuntime::BedrockModelConfigurations, "bedrockModelConfigurations"

    # Specifies the configurations for streaming.
    #
    # **Note:**
    #
    # To use agent streaming, you need permissions to perform the
    # `bedrock:InvokeModelWithResponseStream` action.
    member streaming_configurations : AWS::BedrockAgentRuntime::StreamingConfigurations, "streamingConfigurations"

    # Specifies parameters that control how the service populates the agent
    # prompt for an `InvokeAgent` request. You can control which aspects of
    # previous invocations in the same agent session the service uses to
    # populate the agent prompt. This gives you more granular control over
    # the contextual history that is used to process the current request.
    member prompt_creation_configurations : AWS::BedrockAgentRuntime::PromptCreationConfigurations, "promptCreationConfigurations"

    # The ARN of the resource making the request.
    member source_arn : ::String, "sourceArn", ignore_serialize: true, http: {location: :header, wire: "x-amz-source-arn"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_state="
      io << "[REDACTED]"
      io << ", agent_id="
      @agent_id.inspect(io)
      io << ", agent_alias_id="
      @agent_alias_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", end_session="
      @end_session.inspect(io)
      io << ", enable_trace="
      @enable_trace.inspect(io)
      io << ", input_text="
      io << "[REDACTED]"
      io << ", memory_id="
      @memory_id.inspect(io)
      io << ", bedrock_model_configurations="
      @bedrock_model_configurations.inspect(io)
      io << ", streaming_configurations="
      @streaming_configurations.inspect(io)
      io << ", prompt_creation_configurations="
      @prompt_creation_configurations.inspect(io)
      io << ", source_arn="
      @source_arn.inspect(io)
      io << ">"
    end
  end

  class InvokeAgentResponse
    include ::JSON::Serializable

    # **Required.**
    # The agent's response to the user prompt.
    @[::JSON::Field(key: "completion", ignore: true)]
    @completion : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::ResponseStream::Type)? = nil
    define_field_accessors(completion, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::ResponseStream::Type))

    # **Required.**
    # The MIME type of the input data in the request. The default value is
    # `application/json`.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # **Required.**
    # The unique identifier of the session with the agent.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    # The unique identifier of the agent memory.
    @[::JSON::Field(key: "memoryId", ignore_serialize: true)]
    @memory_id : ::String? = nil
    define_field_accessors(memory_id, ::String)

    def initialize(
      @completion : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::ResponseStream::Type)? = nil,
      @content_type : ::String? = nil,
      @session_id : ::String? = nil,
      @memory_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @content_type = "" if @content_type.nil?
      @session_id = "" if @session_id.nil?
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::ResponseStream::Type)) : self
      result = new
      result.completion = event_stream
      result.content_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-bedrock-agent-content-type"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-bedrock-agent-session-id"]?, ::String)
      result.memory_id = AWS::Core::HttpField.from_header(response.headers["x-amz-bedrock-agent-memory-id"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", memory_id="
      @memory_id.inspect(io)
      io << ">"
    end
  end

  class InvokeFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the flow alias.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowAliasIdentifier"}

    # **Required.**
    # A list of objects, each containing information about an input into the
    # flow.
    member inputs : ::Array(AWS::BedrockAgentRuntime::FlowInput), "inputs", required: true

    # Specifies whether to return the trace for the flow or not. Traces
    # track inputs and outputs for nodes in the flow. For more information,
    # see [Track each step in your prompt flow by viewing its trace in
    # Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-trace.html).
    member enable_trace : ::Bool, "enableTrace"

    # Model performance settings for the request.
    member model_performance_configuration : AWS::BedrockAgentRuntime::ModelPerformanceConfiguration, "modelPerformanceConfiguration"

    # The unique identifier for the current flow execution. If you don't
    # provide a value, Amazon Bedrock creates the identifier for you.
    member execution_id : ::String, "executionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_identifier="
      @flow_identifier.inspect(io)
      io << ", flow_alias_identifier="
      @flow_alias_identifier.inspect(io)
      io << ", inputs="
      io << "[REDACTED]"
      io << ", enable_trace="
      @enable_trace.inspect(io)
      io << ", model_performance_configuration="
      @model_performance_configuration.inspect(io)
      io << ", execution_id="
      @execution_id.inspect(io)
      io << ">"
    end
  end

  class InvokeFlowResponse
    include ::JSON::Serializable

    # **Required.**
    # The output of the flow, returned as a stream. If there's an error, the
    # error is returned.
    @[::JSON::Field(key: "responseStream", ignore: true)]
    @response_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::FlowResponseStream::Type)? = nil
    define_field_accessors(response_stream, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::FlowResponseStream::Type))

    # The unique identifier for the current flow execution.
    @[::JSON::Field(key: "executionId", ignore_serialize: true)]
    @execution_id : ::String? = nil
    define_field_accessors(execution_id, ::String)

    def initialize(
      @response_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::FlowResponseStream::Type)? = nil,
      @execution_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::FlowResponseStream::Type)) : self
      result = new
      result.response_stream = event_stream
      result.execution_id = AWS::Core::HttpField.from_header(response.headers["x-amz-bedrock-flow-execution-id"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " response_stream="
      io << "[REDACTED]"
      io << ", execution_id="
      @execution_id.inspect(io)
      io << ">"
    end
  end

  class InvokeInlineAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the Amazon Web Services KMS key to
    # use to encrypt your inline agent.
    member customer_encryption_key_arn : ::String, "customerEncryptionKeyArn"

    # **Required.**
    # The [model identifier
    # (ID)](https://docs.aws.amazon.com/bedrock/latest/userguide/model-ids.html#model-ids-arns)
    # of the model to use for orchestration by the inline agent. For
    # example, `meta.llama3-1-70b-instruct-v1:0`.
    member foundation_model : ::String, "foundationModel", required: true

    # **Required.**
    # The instructions that tell the inline agent what it should do and how
    # it should interact with users.
    member instruction : ::String, "instruction", required: true

    # The number of seconds for which the inline agent should maintain
    # session information. After this time expires, the subsequent
    # `InvokeInlineAgent` request begins a new session.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and the
    # data provided before the timeout is deleted.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # A list of action groups with each action group defining the action the
    # inline agent needs to carry out.
    member action_groups : ::Array(AWS::BedrockAgentRuntime::AgentActionGroup), "actionGroups"

    # Contains information of the knowledge bases to associate with.
    member knowledge_bases : ::Array(AWS::BedrockAgentRuntime::KnowledgeBase), "knowledgeBases"

    # The
    # [guardrails](https://docs.aws.amazon.com/bedrock/latest/userguide/guardrails.html)
    # to assign to the inline agent.
    member guardrail_configuration : AWS::BedrockAgentRuntime::GuardrailConfigurationWithArn, "guardrailConfiguration"

    # Configurations for advanced prompts used to override the default
    # prompts to enhance the accuracy of the inline agent.
    member prompt_override_configuration : AWS::BedrockAgentRuntime::PromptOverrideConfiguration, "promptOverrideConfiguration"

    # Defines how the inline collaborator agent handles information across
    # multiple collaborator agents to coordinate a final response. The
    # inline collaborator agent can also be the supervisor.
    member agent_collaboration : (AWS::BedrockAgentRuntime::AgentCollaboration | ::String), "agentCollaboration", converter: AWS::BedrockAgentRuntime::Converters::AgentCollaboration

    # Settings for an inline agent collaborator called with
    # [InvokeInlineAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeInlineAgent.html).
    member collaborator_configurations : ::Array(AWS::BedrockAgentRuntime::CollaboratorConfiguration), "collaboratorConfigurations"

    # The name for the agent.
    member agent_name : ::String, "agentName"

    # **Required.**
    # The unique identifier of the session. Use the same value across
    # requests to continue the same conversation.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # Specifies whether to end the session with the inline agent or not.
    member end_session : ::Bool, "endSession"

    # Specifies whether to turn on the trace or not to track the agent's
    # reasoning process. For more information, see [Using
    # trace](https://docs.aws.amazon.com/bedrock/latest/userguide/trace-events.html).
    member enable_trace : ::Bool, "enableTrace"

    # The prompt text to send to the agent.
    #
    # **Note:**
    #
    # If you include `returnControlInvocationResults` in the `sessionState`
    # field, the `inputText` field will be ignored.
    member input_text : ::String, "inputText"

    # Specifies the configurations for streaming.
    #
    # **Note:**
    #
    # To use agent streaming, you need permissions to perform the
    # `bedrock:InvokeModelWithResponseStream` action.
    member streaming_configurations : AWS::BedrockAgentRuntime::StreamingConfigurations, "streamingConfigurations"

    # Specifies parameters that control how the service populates the agent
    # prompt for an `InvokeInlineAgent` request. You can control which
    # aspects of previous invocations in the same agent session the service
    # uses to populate the agent prompt. This gives you more granular
    # control over the contextual history that is used to process the
    # current request.
    member prompt_creation_configurations : AWS::BedrockAgentRuntime::PromptCreationConfigurations, "promptCreationConfigurations"

    # Parameters that specify the various attributes of a sessions. You can
    # include attributes for the session or prompt or, if you configured an
    # action group to return control, results from invocation of the action
    # group. For more information, see [Control session
    # context](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html).
    #
    # **Note:**
    #
    # If you include `returnControlInvocationResults` in the `sessionState`
    # field, the `inputText` field will be ignored.
    member inline_session_state : AWS::BedrockAgentRuntime::InlineSessionState, "inlineSessionState"

    # List of collaborator inline agents.
    member collaborators : ::Array(AWS::BedrockAgentRuntime::Collaborator), "collaborators"

    # Model settings for the request.
    member bedrock_model_configurations : AWS::BedrockAgentRuntime::InlineBedrockModelConfigurations, "bedrockModelConfigurations"

    # Specifies the type of orchestration strategy for the agent. This is
    # set to DEFAULT orchestration type, by default.
    member orchestration_type : (AWS::BedrockAgentRuntime::OrchestrationType | ::String), "orchestrationType", converter: AWS::BedrockAgentRuntime::Converters::OrchestrationType

    # Contains details of the custom orchestration configured for the agent.
    member custom_orchestration : AWS::BedrockAgentRuntime::CustomOrchestration, "customOrchestration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer_encryption_key_arn="
      @customer_encryption_key_arn.inspect(io)
      io << ", foundation_model="
      @foundation_model.inspect(io)
      io << ", instruction="
      io << "[REDACTED]"
      io << ", idle_session_ttl_in_seconds="
      @idle_session_ttl_in_seconds.inspect(io)
      io << ", action_groups="
      io << "[REDACTED]"
      io << ", knowledge_bases="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", prompt_override_configuration="
      io << "[REDACTED]"
      io << ", agent_collaboration="
      @agent_collaboration.inspect(io)
      io << ", collaborator_configurations="
      io << "[REDACTED]"
      io << ", agent_name="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", end_session="
      @end_session.inspect(io)
      io << ", enable_trace="
      @enable_trace.inspect(io)
      io << ", input_text="
      io << "[REDACTED]"
      io << ", streaming_configurations="
      @streaming_configurations.inspect(io)
      io << ", prompt_creation_configurations="
      @prompt_creation_configurations.inspect(io)
      io << ", inline_session_state="
      io << "[REDACTED]"
      io << ", collaborators="
      io << "[REDACTED]"
      io << ", bedrock_model_configurations="
      @bedrock_model_configurations.inspect(io)
      io << ", orchestration_type="
      @orchestration_type.inspect(io)
      io << ", custom_orchestration="
      @custom_orchestration.inspect(io)
      io << ">"
    end
  end

  class InvokeInlineAgentResponse
    include ::JSON::Serializable

    # **Required.**
    # The inline agent's response to the user prompt.
    @[::JSON::Field(key: "completion", ignore: true)]
    @completion : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type)? = nil
    define_field_accessors(completion, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type))

    # **Required.**
    # The MIME type of the input data in the request. The default value is
    # application/json.
    @[::JSON::Field(key: "contentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # **Required.**
    # The unique identifier of the session with the agent.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    def initialize(
      @completion : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type)? = nil,
      @content_type : ::String? = nil,
      @session_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @content_type = "" if @content_type.nil?
      @session_id = "" if @session_id.nil?
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type)) : self
      result = new
      result.completion = event_stream
      result.content_type = AWS::Core::HttpField.from_header(response.headers["x-amzn-bedrock-agent-content-type"]?, ::String)
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amz-bedrock-agent-session-id"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " completion="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ">"
    end
  end

  # Details of the knowledge base associated withe inline agent.
  class KnowledgeBase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a knowledge base associated with the inline
    # agent.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The description of the knowledge base associated with the inline
    # agent.
    member description : ::String, "description", required: true

    # The configurations to apply to the knowledge base during query. For
    # more information, see [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member retrieval_configuration : AWS::BedrockAgentRuntime::KnowledgeBaseRetrievalConfiguration, "retrievalConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", retrieval_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configurations to apply to a knowledge base attached to the agent during
  # query. For more information, see [Knowledge base retrieval
  # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html#session-state-kb).
  class KnowledgeBaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a knowledge base attached to the agent.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The configurations to apply to the knowledge base during query. For
    # more information, see [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member retrieval_configuration : AWS::BedrockAgentRuntime::KnowledgeBaseRetrievalConfiguration, "retrievalConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", retrieval_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about the knowledge base to look up and the query to be
  # made.
  class KnowledgeBaseLookupInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query made to the knowledge base.
    member text : ::String, "text"

    # The unique identifier of the knowledge base to look up.
    member knowledge_base_id : ::String, "knowledgeBaseId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", knowledge_base_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about the results from looking up the knowledge base.
  class KnowledgeBaseLookupOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains metadata about the sources cited for the generated response.
    member retrieved_references : ::Array(AWS::BedrockAgentRuntime::RetrievedReference), "retrievedReferences"

    # Contains information about the knowledge base output.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieved_references="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the query made to the knowledge base.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_RequestSyntax)
  #   – in the `retrievalQuery` field
  class KnowledgeBaseQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of query being performed.
    member type_ : (AWS::BedrockAgentRuntime::KnowledgeBaseQueryType | ::String), "type", default: AWS::BedrockAgentRuntime::KnowledgeBaseQueryType::Text, converter: AWS::BedrockAgentRuntime::Converters::KnowledgeBaseQueryType

    # The text of the query made to the knowledge base.
    member text : ::String, "text", default: ""

    # An image to include in the knowledge base query for multimodal
    # retrieval.
    member image : AWS::BedrockAgentRuntime::InputImage, "image"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", text="
      io << "[REDACTED]"
      io << ", image="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::KnowledgeBaseQueryType, KnowledgeBaseQueryType,
    {Text, "TEXT", ""},
    {Image, "IMAGE", ""},
  )

  # Contains configurations for knowledge base query. For more information,
  # see [Query
  # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_RequestSyntax)
  #   – in the `retrievalConfiguration` field
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `retrievalConfiguration` field
  class KnowledgeBaseRetrievalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains details about how the results from the vector search should
    # be returned. For more information, see [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member vector_search_configuration : AWS::BedrockAgentRuntime::KnowledgeBaseVectorSearchConfiguration, "vectorSearchConfiguration"

    # Contains configurations for managed search. For more information, see
    # [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member managed_search_configuration : AWS::BedrockAgentRuntime::ManagedSearchConfiguration, "managedSearchConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vector_search_configuration="
      io << "[REDACTED]"
      io << ", managed_search_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a result from querying the knowledge base.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_ResponseSyntax)
  #   – in the `retrievalResults` field
  class KnowledgeBaseRetrievalResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the content of the chunk.
    member content : AWS::BedrockAgentRuntime::RetrievalResultContent, "content", required: true

    # Contains information about the location of the data source.
    member location : AWS::BedrockAgentRuntime::RetrievalResultLocation, "location"

    # The level of relevance of the result to the query.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # Contains metadata attributes and their values for the file in the data
    # source. For more information, see [Metadata and
    # filtering](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-ds.html#kb-ds-metadata).
    member metadata : ::Hash(::String, ::AWS::Document), "metadata"

    # The unique identifier of the document. Use with `GetDocumentContent`
    # to retrieve the full document.
    member document_id : ::String, "documentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", location="
      io << "[REDACTED]"
      io << ", score="
      @score.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ", document_id="
      @document_id.inspect(io)
      io << ">"
    end
  end

  # Contains details about the resource being queried.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_RequestSyntax)
  #   – in the `knowledgeBaseConfiguration` field
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `knowledgeBaseConfiguration` field
  class KnowledgeBaseRetrieveAndGenerateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base that is queried.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # **Required.**
    # The ARN of the foundation model or [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html)
    # used to generate a response.
    member model_arn : ::String, "modelArn", required: true

    # Contains configurations for how to retrieve and return the knowledge
    # base query.
    member retrieval_configuration : AWS::BedrockAgentRuntime::KnowledgeBaseRetrievalConfiguration, "retrievalConfiguration"

    # Contains configurations for response generation based on the knowledge
    # base query results.
    member generation_configuration : AWS::BedrockAgentRuntime::GenerationConfiguration, "generationConfiguration"

    # Settings for how the model processes the prompt prior to retrieval and
    # generation.
    member orchestration_configuration : AWS::BedrockAgentRuntime::OrchestrationConfiguration, "orchestrationConfiguration"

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
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for retrieving from a Bedrock knowledge base.
  class KnowledgeBaseRetrieverConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base.
    member knowledge_base_id : ::String, "knowledgeBaseId", required: true

    # Overrides for retrieval behavior such as filters and result limits.
    member retrieval_overrides : AWS::BedrockAgentRuntime::RetrievalOverrides, "retrievalOverrides"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", retrieval_overrides="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configurations for how to perform the search query and return results.
  # For more information, see [Query
  # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_RequestSyntax)
  #   – in the `vectorSearchConfiguration` field
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `vectorSearchConfiguration` field
  class KnowledgeBaseVectorSearchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of source chunks to retrieve.
    member number_of_results : ::Int32, "numberOfResults", default: 5

    # By default, Amazon Bedrock decides a search strategy for you. If
    # you're using an Amazon OpenSearch Serverless vector store that
    # contains a filterable text field, you can specify whether to query the
    # knowledge base with a `HYBRID` search using both vector embeddings and
    # raw text, or `SEMANTIC` search using only vector embeddings. For other
    # vector store configurations, only `SEMANTIC` search is available. For
    # more information, see [Test a knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-test.html).
    member override_search_type : (AWS::BedrockAgentRuntime::SearchType | ::String), "overrideSearchType", converter: AWS::BedrockAgentRuntime::Converters::SearchType

    # Specifies the filters to use on the metadata in the knowledge base
    # data sources before returning results. For more information, see
    # [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member filter : AWS::BedrockAgentRuntime::RetrievalFilter::Type, "filter", converter: AWS::BedrockAgentRuntime::RetrievalFilter

    # Contains configurations for reranking the retrieved results. For more
    # information, see [Improve the relevance of query responses with a
    # reranker
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/rerank.html).
    member reranking_configuration : AWS::BedrockAgentRuntime::VectorSearchRerankingConfiguration, "rerankingConfiguration"

    # Settings for implicit filtering.
    member implicit_filter_configuration : AWS::BedrockAgentRuntime::ImplicitFilterConfiguration, "implicitFilterConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " number_of_results="
      @number_of_results.inspect(io)
      io << ", override_search_type="
      @override_search_type.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ", reranking_configuration="
      io << "[REDACTED]"
      io << ", implicit_filter_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListFlowExecutionEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the flow alias used for the execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowAliasIdentifier"}

    # **Required.**
    # The unique identifier of the flow execution.
    member execution_identifier : ::String, "executionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "executionIdentifier"}

    # The maximum number of events to return in a single response. If more
    # events exist than the specified maxResults value, a token is included
    # in the response so that the remaining results can be retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to retrieve the next set of results. This value is returned in
    # the response if more results are available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The type of events to retrieve. Specify `Node` for node-level events
    # or `Flow` for flow-level events.
    member event_type : (AWS::BedrockAgentRuntime::FlowExecutionEventType | ::String), "eventType", converter: AWS::BedrockAgentRuntime::Converters::FlowExecutionEventType, ignore_serialize: true, required: true, http: {location: :query, wire: "eventType"}

    define_shape_methods
  end

  class ListFlowExecutionEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of events that occurred during the flow execution. Events can
    # include node inputs and outputs, flow inputs and outputs, condition
    # results, and failure events.
    member flow_execution_events : ::Array(AWS::BedrockAgentRuntime::FlowExecutionEvent::Type), "flowExecutionEvents", converter: AWS::BedrockAgentRuntime::FlowExecutionEvent::JSONArrayConverter, required: true

    # A token to retrieve the next set of results. This value is returned if
    # more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_execution_events="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListFlowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow to list executions for.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # The unique identifier of the flow alias to list executions for.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", ignore_serialize: true, http: {location: :query, wire: "flowAliasIdentifier"}

    # The maximum number of flow executions to return in a single response.
    # If more executions exist than the specified `maxResults` value, a
    # token is included in the response so that the remaining results can be
    # retrieved.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to retrieve the next set of results. This value is returned in
    # the response if more results are available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListFlowExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of flow execution summaries. Each summary includes the
    # execution ARN, flow identifier, flow alias identifier, flow version,
    # status, and timestamps.
    member flow_execution_summaries : ::Array(AWS::BedrockAgentRuntime::FlowExecutionSummary), "flowExecutionSummaries", required: true

    # A token to retrieve the next set of results. This value is returned if
    # more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInvocationStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier (in UUID format) for the invocation to list
    # invocation steps for.
    member invocation_identifier : ::String, "invocationIdentifier"

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The unique identifier for the session associated with the invocation
    # steps. You can specify either the session's `sessionId` or its Amazon
    # Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class ListInvocationStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summaries for each invocation step associated with a session
    # and if you specified it, an invocation within the session.
    member invocation_step_summaries : ::Array(AWS::BedrockAgentRuntime::InvocationStepSummary), "invocationStepSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInvocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, enter the token returned in the `nextToken`
    # field in the response in this field to return the next batch of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in the response. If the total
    # number of results is greater than this value, use the token returned
    # in the response in the `nextToken` field when making another request
    # to return the next batch of results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The unique identifier for the session to list invocations for. You can
    # specify either the session's `sessionId` or its Amazon Resource Name
    # (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class ListInvocationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of invocation summaries associated with the session.
    member invocation_summaries : ::Array(AWS::BedrockAgentRuntime::InvocationSummary), "invocationSummaries", required: true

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

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summaries for each session in your Amazon Web Services
    # account.
    member session_summaries : ::Array(AWS::BedrockAgentRuntime::SessionSummary), "sessionSummaries", required: true

    # If the total number of results is greater than the `maxResults` value
    # provided in the request, use this token when making another request in
    # the `nextToken` field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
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

  # Configuration for a Bedrock reranking model used in managed search.
  class ManagedSearchBedrockRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model configuration containing the model ARN for reranking.
    member model_configuration : AWS::BedrockAgentRuntime::ManagedSearchBedrockRerankingModelConfiguration, "modelConfiguration", required: true

    # The number of results to return after reranking.
    member number_of_reranked_results : ::Int32, "numberOfRerankedResults"

    # The metadata configuration for reranking.
    member metadata_configuration : AWS::BedrockAgentRuntime::MetadataConfigurationForReranking, "metadataConfiguration"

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

  # Model configuration for a Bedrock reranking model used in managed
  # search.
  class ManagedSearchBedrockRerankingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Bedrock reranking model.
    member model_arn : ::String, "modelArn", required: true

    # Additional request fields to pass to the reranking model.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods
  end

  # Configuration for managed search in a knowledge base. Managed search
  # automatically determines the best search strategy based on your data
  # store configuration.
  class ManagedSearchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of results to retrieve.
    member number_of_results : ::Int32, "numberOfResults"

    # Filters the metadata of the retrieved results so that Amazon Bedrock
    # returns only results that match the filter.
    member filter : AWS::BedrockAgentRuntime::RetrievalFilter::Type, "filter", converter: AWS::BedrockAgentRuntime::RetrievalFilter

    # The type of reranking model to use when reranking results retrieved
    # from the managed search. Use `CUSTOM` to specify a model, `MANAGED` to
    # use the service default, or `NONE` to disable reranking.
    member reranking_model_type : (AWS::BedrockAgentRuntime::RerankingModelType | ::String), "rerankingModelType", converter: AWS::BedrockAgentRuntime::Converters::RerankingModelType

    # Contains configurations for reranking the results retrieved from the
    # managed search.
    member reranking_configuration : AWS::BedrockAgentRuntime::ManagedSearchRerankingConfiguration, "rerankingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " number_of_results="
      @number_of_results.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ", reranking_model_type="
      @reranking_model_type.inspect(io)
      io << ", reranking_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for the reranking model used in managed search.
  class ManagedSearchRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of reranking configuration.
    member type_ : (AWS::BedrockAgentRuntime::ManagedSearchRerankingConfigurationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::ManagedSearchRerankingConfigurationType, required: true

    # The Bedrock reranking model configuration for managed search.
    member bedrock_reranking_configuration : AWS::BedrockAgentRuntime::ManagedSearchBedrockRerankingConfiguration, "bedrockRerankingConfiguration"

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

  # The type of reranking configuration for managed search.
  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ManagedSearchRerankingConfigurationType, ManagedSearchRerankingConfigurationType,
    {BedrockRerankingModel, "BEDROCK_RERANKING_MODEL", ""},
  )

  # Configuration for a Mantle foundation model.
  class MantleFoundationModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The model configuration containing the model ARN and project ID.
    member model_configuration : AWS::BedrockAgentRuntime::MantleFoundationModelModelConfiguration, "modelConfiguration", required: true

    define_shape_methods
  end

  # Model configuration for a Mantle foundation model.
  class MantleFoundationModelModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Mantle foundation model.
    member model_arn : ::String, "modelArn", required: true

    # The Amazon Bedrock project ID used for billing and usage attribution.
    # If you don't specify a value, the service uses the default project.
    member project_id : ::String, "projectId"

    define_shape_methods
  end

  # Contains sessions summaries.
  module Memory
    module Readers
      define_variant_readers(
        {as_session_summary, Variants::SessionSummary, AWS::BedrockAgentRuntime::MemorySessionSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains summary of a session.
      class SessionSummary
        getter value : AWS::BedrockAgentRuntime::MemorySessionSummary

        def initialize(@value : AWS::BedrockAgentRuntime::MemorySessionSummary)
        end

        include Readers
        override_variant_reader(as_session_summary, AWS::BedrockAgentRuntime::MemorySessionSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::MemorySessionSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SessionSummary | Unknown

    define_variant_factories(
      {session_summary, SessionSummary, AWS::BedrockAgentRuntime::MemorySessionSummary},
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
                 when "sessionSummary" then Variants::SessionSummary.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Memory",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Memory",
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
              in Variants::SessionSummary then "sessionSummary"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::Memory::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::Memory.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::Memory.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::Memory.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::Memory.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains details of a session summary.
  class MemorySessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the memory where the session summary is
    # stored.
    member memory_id : ::String, "memoryId"

    # The identifier for this session.
    member session_id : ::String, "sessionId"

    # The start time for this session.
    member session_start_time : ::Time, "sessionStartTime", converter: AWS::JSON::DateTimeStringConverter

    # The time when the memory duration for the session is set to end.
    member session_expiry_time : ::Time, "sessionExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # The summarized text for this session.
    member summary_text : ::String, "summaryText"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::MemoryType, MemoryType,
    {SessionSummary, "SESSION_SUMMARY", ""},
  )

  # Details about a message.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The message's role.
    member role : (AWS::BedrockAgentRuntime::ConversationRole | ::String), "role", converter: AWS::BedrockAgentRuntime::Converters::ConversationRole, required: true

    # **Required.**
    # The message's content.
    member content : ::Array(AWS::BedrockAgentRuntime::ContentBlock::Type), "content", converter: AWS::BedrockAgentRuntime::ContentBlock::JSONArrayConverter, required: true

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

  # Provides information about the execution process for different types of
  # invocations, such as model invocation, knowledge base invocation, agent
  # collaborator invocation, guardrail invocation, and code interpreter
  # Invocation.
  class Metadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # In the final response, `startTime` is the start time of the agent
    # invocation operation.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # In the final response, `endTime` is the end time of the agent
    # invocation operation.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The total execution time for the specific invocation being processed
    # (model, knowledge base, guardrail, agent collaborator, or code
    # interpreter). It represents how long the individual invocation took.
    member total_time_ms : ::Int64, "totalTimeMs"

    # The total time it took for the agent to complete execution. This field
    # is only set for the final response.
    member operation_total_time_ms : ::Int64, "operationTotalTimeMs"

    # A unique identifier associated with the downstream invocation. This ID
    # can be used for tracing, debugging, and identifying specific
    # invocations in customer logs or systems.
    member client_request_id : ::String, "clientRequestId"

    # Specific to model invocation and contains details about the usage of a
    # foundation model.
    member usage : AWS::BedrockAgentRuntime::Usage, "usage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_time="
      io << "[REDACTED]"
      io << ", end_time="
      io << "[REDACTED]"
      io << ", total_time_ms="
      io << "[REDACTED]"
      io << ", operation_total_time_ms="
      io << "[REDACTED]"
      io << ", client_request_id="
      io << "[REDACTED]"
      io << ", usage="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a metadata attribute.
  class MetadataAttributeSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute's key.
    member key : ::String, "key", required: true

    # **Required.**
    # The attribute's type.
    member type_ : (AWS::BedrockAgentRuntime::AttributeType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::AttributeType, required: true

    # **Required.**
    # The attribute's description.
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

  # Contains configurations for the metadata to use in reranking.
  class MetadataConfigurationForReranking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to consider all metadata when reranking, or only the
    # metadata that you select. If you specify `SELECTIVE`, include the
    # `selectiveModeConfiguration` field.
    member selection_mode : (AWS::BedrockAgentRuntime::RerankingMetadataSelectionMode | ::String), "selectionMode", converter: AWS::BedrockAgentRuntime::Converters::RerankingMetadataSelectionMode, required: true

    # Contains configurations for the metadata fields to include or exclude
    # when considering reranking.
    member selective_mode_configuration : AWS::BedrockAgentRuntime::RerankingMetadataSelectiveModeConfiguration::Type, "selectiveModeConfiguration", converter: AWS::BedrockAgentRuntime::RerankingMetadataSelectiveModeConfiguration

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

  # The input for the pre-processing step.
  #
  # - The `type` matches the agent step.
  # - The `text` contains the prompt.
  # - The `inferenceConfiguration`, `parserMode`, and `overrideLambda`
  #   values are set in the
  #   [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
  #   object that was set when the agent was created or updated.
  class ModelInvocationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # The text that prompted the agent at this step.
    member text : ::String, "text"

    # The step in the agent sequence.
    member type_ : (AWS::BedrockAgentRuntime::PromptType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::PromptType

    # The ARN of the Lambda function to use when parsing the raw foundation
    # model output in parts of the agent sequence.
    member override_lambda : ::String, "overrideLambda"

    # Specifies whether the default prompt template was `OVERRIDDEN`. If it
    # was, the `basePromptTemplate` that was set in the
    # [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
    # object when the agent was created or updated is used instead.
    member prompt_creation_mode : (AWS::BedrockAgentRuntime::CreationMode | ::String), "promptCreationMode", converter: AWS::BedrockAgentRuntime::Converters::CreationMode

    # Specifications about the inference parameters that were provided
    # alongside the prompt. These are specified in the
    # [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
    # object that was set when the agent was created or updated. For more
    # information, see [Inference parameters for foundation
    # models](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html).
    member inference_configuration : AWS::BedrockAgentRuntime::InferenceConfiguration, "inferenceConfiguration"

    # Specifies whether to override the default parser Lambda function when
    # parsing the raw foundation model output in the part of the agent
    # sequence defined by the `promptType`.
    member parser_mode : (AWS::BedrockAgentRuntime::CreationMode | ::String), "parserMode", converter: AWS::BedrockAgentRuntime::Converters::CreationMode

    # The identifier of a foundation model.
    member foundation_model : ::String, "foundationModel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", text="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", override_lambda="
      io << "[REDACTED]"
      io << ", prompt_creation_mode="
      io << "[REDACTED]"
      io << ", inference_configuration="
      io << "[REDACTED]"
      io << ", parser_mode="
      io << "[REDACTED]"
      io << ", foundation_model="
      io << "[REDACTED]"
      io << ">"
    end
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

  # The performance configuration for a model called with InvokeFlow.
  class ModelPerformanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The latency configuration for the model.
    member performance_config : AWS::BedrockAgentRuntime::PerformanceConfiguration, "performanceConfig"

    define_shape_methods
  end

  # Contains information about an action (operation) called by a node during
  # execution.
  class NodeActionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that called the operation.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The date and time that the operation was called.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the request that the node made to the operation.
    member request_id : ::String, "requestId", required: true

    # **Required.**
    # The name of the service that the node called.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the operation that the node called.
    member operation_name : ::String, "operationName", required: true

    # The request payload sent to the downstream service.
    member operation_request : ::AWS::Document, "operationRequest"

    # The response payload received from the downstream service.
    member operation_response : ::AWS::Document, "operationResponse"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", request_id="
      io << "[REDACTED]"
      io << ", service_name="
      io << "[REDACTED]"
      io << ", operation_name="
      io << "[REDACTED]"
      io << ", operation_request="
      io << "[REDACTED]"
      io << ", operation_response="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an internal trace of a specific node during
  # execution.
  class NodeDependencyEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that generated the dependency trace.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The date and time that the dependency trace was generated.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The trace elements containing detailed information about the node
    # execution.
    member trace_elements : AWS::BedrockAgentRuntime::NodeTraceElements::Type, "traceElements", converter: AWS::BedrockAgentRuntime::NodeTraceElements, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", trace_elements="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::NodeErrorCode, NodeErrorCode,
    {Validation, "VALIDATION", ""},
    {DependencyFailed, "DEPENDENCY_FAILED", ""},
    {BadGateway, "BAD_GATEWAY", ""},
    {InternalServer, "INTERNAL_SERVER", ""},
  )

  # Contains the content of a flow node's input or output field for a flow
  # execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject to
  # change.
  module NodeExecutionContent
    module Readers
      define_variant_readers(
        {as_document, Variants::Document, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The document content of the field, which can contain text or
      # structured data.
      class Document
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_document, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Document | Unknown

    define_variant_factories(
      {document, Document, ::AWS::Document},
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
                 when "document" then Variants::Document.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NodeExecutionContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NodeExecutionContent",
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
              in Variants::Document then "document"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::NodeExecutionContent::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::NodeExecutionContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::NodeExecutionContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::NodeExecutionContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::NodeExecutionContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about a failure that occurred at a specific node
  # during a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class NodeFailureEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node where the failure occurred.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The timestamp when the node failure occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The error code that identifies the type of failure that occurred at
    # the node.
    member error_code : (AWS::BedrockAgentRuntime::NodeErrorCode | ::String), "errorCode", converter: AWS::BedrockAgentRuntime::Converters::NodeErrorCode, required: true

    # **Required.**
    # A descriptive message that provides details about the node failure.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", error_code="
      io << "[REDACTED]"
      io << ", error_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the inputs provided to a specific node during
  # a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class NodeInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that received the inputs.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The timestamp when the inputs were provided to the node.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A list of input fields provided to the node.
    member fields : ::Array(AWS::BedrockAgentRuntime::NodeInputField), "fields", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", fields="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents an item in the execution chain for node input tracking.
  class NodeInputExecutionChainItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node in the execution chain.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The type of execution chain item. Supported values are Iterator and
    # Loop.
    member type_ : (AWS::BedrockAgentRuntime::FlowControlNodeType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::FlowControlNodeType, required: true

    # The index position of this item in the execution chain.
    member index : ::Int32, "index"

    define_shape_methods
  end

  # Represents an input field provided to a node during a flow execution.
  class NodeInputField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the input field as defined in the node's input schema.
    member name : ::String, "name", required: true

    # **Required.**
    # The content of the input field, which can contain text or structured
    # data.
    member content : AWS::BedrockAgentRuntime::NodeExecutionContent::Type, "content", converter: AWS::BedrockAgentRuntime::NodeExecutionContent, required: true

    # The source node that provides input data to this field.
    member source : AWS::BedrockAgentRuntime::NodeInputSource, "source"

    # The data type of the input field for compatibility validation.
    member type_ : (AWS::BedrockAgentRuntime::FlowNodeIODataType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::FlowNodeIODataType

    # The category of the input field.
    member category : (AWS::BedrockAgentRuntime::FlowNodeInputCategory | ::String), "category", converter: AWS::BedrockAgentRuntime::Converters::FlowNodeInputCategory

    # The execution path through nested nodes like iterators and loops.
    member execution_chain : ::Array(AWS::BedrockAgentRuntime::NodeInputExecutionChainItem), "executionChain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", category="
      io << "[REDACTED]"
      io << ", execution_chain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the source of input data for a node field.
  class NodeInputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the source node that provides the input data.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The name of the output field from the source node.
    member output_field_name : ::String, "outputFieldName", required: true

    # **Required.**
    # The expression used to extract data from the source.
    member expression : ::String, "expression", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      @node_name.inspect(io)
      io << ", output_field_name="
      @output_field_name.inspect(io)
      io << ", expression="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the outputs produced by a specific node
  # during a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class NodeOutputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the node that produced the outputs.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The timestamp when the outputs were produced by the node.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A list of output fields produced by the node.
    member fields : ::Array(AWS::BedrockAgentRuntime::NodeOutputField), "fields", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", timestamp="
      io << "[REDACTED]"
      io << ", fields="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents an output field produced by a node during a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class NodeOutputField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the output field as defined in the node's output schema.
    member name : ::String, "name", required: true

    # **Required.**
    # The content of the output field, which can contain text or structured
    # data.
    member content : AWS::BedrockAgentRuntime::NodeExecutionContent::Type, "content", converter: AWS::BedrockAgentRuntime::NodeExecutionContent, required: true

    # The next node that receives output data from this field.
    member next_ : ::Array(AWS::BedrockAgentRuntime::NodeOutputNext), "next"

    # The data type of the output field for compatibility validation.
    member type_ : (AWS::BedrockAgentRuntime::FlowNodeIODataType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::FlowNodeIODataType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", content="
      io << "[REDACTED]"
      io << ", next_="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the next node that receives output data.
  class NodeOutputNext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the next node that receives the output data.
    member node_name : ::String, "nodeName", required: true

    # **Required.**
    # The name of the input field in the next node that receives the data.
    member input_field_name : ::String, "inputFieldName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " node_name="
      io << "[REDACTED]"
      io << ", input_field_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains trace elements for node execution tracking.
  module NodeTraceElements
    module Readers
      define_variant_readers(
        {as_agent_traces, Variants::AgentTraces, ::Array(AWS::BedrockAgentRuntime::TracePart)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Agent trace information for the node execution.
      class AgentTraces
        getter value : ::Array(AWS::BedrockAgentRuntime::TracePart)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::TracePart))
        end

        include Readers
        override_variant_reader(as_agent_traces, ::Array(AWS::BedrockAgentRuntime::TracePart))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::TracePart
          pull.read_array { arr << AWS::BedrockAgentRuntime::TracePart.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentTraces | Unknown

    define_variant_factories(
      {agent_traces, AgentTraces, ::Array(AWS::BedrockAgentRuntime::TracePart)},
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
                 when "agentTraces" then Variants::AgentTraces.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NodeTraceElements",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NodeTraceElements",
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
              in Variants::AgentTraces then "agentTraces"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::NodeTraceElements::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::NodeTraceElements.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::NodeTraceElements.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::NodeTraceElements.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::NodeTraceElements.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::NodeType, NodeType,
    {FlowInputNode, "FlowInputNode", ""},
    {FlowOutputNode, "FlowOutputNode", ""},
    {LambdaFunctionNode, "LambdaFunctionNode", ""},
    {KnowledgeBaseNode, "KnowledgeBaseNode", ""},
    {PromptNode, "PromptNode", ""},
    {ConditionNode, "ConditionNode", ""},
    {LexNode, "LexNode", ""},
  )

  # Contains the result or output of an action group or knowledge base, or
  # the response to the user.
  class Observation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # Specifies what kind of information the agent returns in the
    # observation. The following values are possible.
    #
    # - `ACTION_GROUP` – The agent returns the result of an action group.
    # - `KNOWLEDGE_BASE` – The agent returns information from a knowledge
    #   base.
    # - `FINISH` – The agent returns a final response to the user with no
    #   follow-up.
    # - `ASK_USER` – The agent asks the user a question.
    # - `REPROMPT` – The agent prompts the user again for the same
    #   information.
    member type_ : (AWS::BedrockAgentRuntime::Type | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::Type

    # Contains the JSON-formatted string returned by the API invoked by the
    # action group.
    member action_group_invocation_output : AWS::BedrockAgentRuntime::ActionGroupInvocationOutput, "actionGroupInvocationOutput"

    # A collaborator's invocation output.
    member agent_collaborator_invocation_output : AWS::BedrockAgentRuntime::AgentCollaboratorInvocationOutput, "agentCollaboratorInvocationOutput"

    # Contains details about the results from looking up the knowledge base.
    member knowledge_base_lookup_output : AWS::BedrockAgentRuntime::KnowledgeBaseLookupOutput, "knowledgeBaseLookupOutput"

    # Contains details about the response to the user.
    member final_response : AWS::BedrockAgentRuntime::FinalResponse, "finalResponse"

    # Contains details about the response to reprompt the input.
    member reprompt_response : AWS::BedrockAgentRuntime::RepromptResponse, "repromptResponse"

    # Contains the JSON-formatted string returned by the API invoked by the
    # code interpreter.
    member code_interpreter_invocation_output : AWS::BedrockAgentRuntime::CodeInterpreterInvocationOutput, "codeInterpreterInvocationOutput"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", action_group_invocation_output="
      io << "[REDACTED]"
      io << ", agent_collaborator_invocation_output="
      io << "[REDACTED]"
      io << ", knowledge_base_lookup_output="
      io << "[REDACTED]"
      io << ", final_response="
      io << "[REDACTED]"
      io << ", reprompt_response="
      io << "[REDACTED]"
      io << ", code_interpreter_invocation_output="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class OptimizePromptRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the prompt to optimize.
    member input : AWS::BedrockAgentRuntime::InputPrompt::Type, "input", converter: AWS::BedrockAgentRuntime::InputPrompt, required: true

    # **Required.**
    # The unique identifier of the model that you want to optimize the
    # prompt for.
    member target_model_id : ::String, "targetModelId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input="
      io << "[REDACTED]"
      io << ", target_model_id="
      @target_model_id.inspect(io)
      io << ">"
    end
  end

  class OptimizePromptResponse
    include ::JSON::Serializable

    # **Required.**
    # The prompt after being optimized for the task.
    @[::JSON::Field(key: "optimizedPrompt", ignore: true)]
    @optimized_prompt : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::OptimizedPromptStream::Type)? = nil
    define_field_accessors(optimized_prompt, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::OptimizedPromptStream::Type))

    def initialize(
      @optimized_prompt : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::OptimizedPromptStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::OptimizedPromptStream::Type)) : self
      result = new
      result.optimized_prompt = event_stream
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optimized_prompt="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the optimized prompt.
  module OptimizedPrompt
    module Readers
      define_variant_readers(
        {as_text_prompt, Variants::TextPrompt, AWS::BedrockAgentRuntime::TextPrompt},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about the text in the prompt that was optimized.
      class TextPrompt
        getter value : AWS::BedrockAgentRuntime::TextPrompt

        def initialize(@value : AWS::BedrockAgentRuntime::TextPrompt)
        end

        include Readers
        override_variant_reader(as_text_prompt, AWS::BedrockAgentRuntime::TextPrompt)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::TextPrompt.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextPrompt | Unknown

    define_variant_factories(
      {text_prompt, TextPrompt, AWS::BedrockAgentRuntime::TextPrompt},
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
                 when "textPrompt" then Variants::TextPrompt.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OptimizedPrompt",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OptimizedPrompt",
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
              in Variants::TextPrompt then "textPrompt"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::OptimizedPrompt::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::OptimizedPrompt.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::OptimizedPrompt.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::OptimizedPrompt.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::OptimizedPrompt.to_json(__v, json) } }
        end
      end
    end
  end

  # An event in which the prompt was optimized.
  class OptimizedPromptEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the optimized prompt.
    member optimized_prompt : AWS::BedrockAgentRuntime::OptimizedPrompt::Type, "optimizedPrompt", converter: AWS::BedrockAgentRuntime::OptimizedPrompt

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " optimized_prompt="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The stream containing events in the prompt optimization process.
  module OptimizedPromptStream
    module Readers
      define_variant_readers(
        {as_optimized_prompt_event, Variants::OptimizedPromptEvent, AWS::BedrockAgentRuntime::OptimizedPromptEvent},
        {as_analyze_prompt_event, Variants::AnalyzePromptEvent, AWS::BedrockAgentRuntime::AnalyzePromptEvent},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentRuntime::ValidationException},
        {as_dependency_failed_exception, Variants::DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
        {as_bad_gateway_exception, Variants::BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An event in which the prompt was optimized.
      class OptimizedPromptEvent
        getter value : AWS::BedrockAgentRuntime::OptimizedPromptEvent

        def initialize(@value : AWS::BedrockAgentRuntime::OptimizedPromptEvent)
        end

        include Readers
        override_variant_reader(as_optimized_prompt_event, AWS::BedrockAgentRuntime::OptimizedPromptEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::OptimizedPromptEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An event in which the prompt was analyzed in preparation for
      # optimization.
      class AnalyzePromptEvent
        getter value : AWS::BedrockAgentRuntime::AnalyzePromptEvent

        def initialize(@value : AWS::BedrockAgentRuntime::AnalyzePromptEvent)
        end

        include Readers
        override_variant_reader(as_analyze_prompt_event, AWS::BedrockAgentRuntime::AnalyzePromptEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AnalyzePromptEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred. Retry your request.
      class InternalServerException
        getter value : AWS::BedrockAgentRuntime::InternalServerException

        def initialize(@value : AWS::BedrockAgentRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InternalServerException.new(pull))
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
        getter value : AWS::BedrockAgentRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockAgentRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input validation failed. Check your request parameters and retry the
      # request.
      class ValidationException
        getter value : AWS::BedrockAgentRuntime::ValidationException

        def initialize(@value : AWS::BedrockAgentRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency. Check the resource
      # configurations and retry the request.
      class DependencyFailedException
        getter value : AWS::BedrockAgentRuntime::DependencyFailedException

        def initialize(@value : AWS::BedrockAgentRuntime::DependencyFailedException)
        end

        include Readers
        override_variant_reader(as_dependency_failed_exception, AWS::BedrockAgentRuntime::DependencyFailedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::DependencyFailedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request is denied because of missing access permissions. Check
      # your permissions and retry your request.
      class AccessDeniedException
        getter value : AWS::BedrockAgentRuntime::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentRuntime::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentRuntime::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency due to a server issue. Retry your
      # request.
      class BadGatewayException
        getter value : AWS::BedrockAgentRuntime::BadGatewayException

        def initialize(@value : AWS::BedrockAgentRuntime::BadGatewayException)
        end

        include Readers
        override_variant_reader(as_bad_gateway_exception, AWS::BedrockAgentRuntime::BadGatewayException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::BadGatewayException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OptimizedPromptEvent | Variants::AnalyzePromptEvent | Variants::InternalServerException | Variants::ThrottlingException | Variants::ValidationException | Variants::DependencyFailedException | Variants::AccessDeniedException | Variants::BadGatewayException | Unknown

    define_variant_factories(
      {optimized_prompt_event, OptimizedPromptEvent, AWS::BedrockAgentRuntime::OptimizedPromptEvent},
      {analyze_prompt_event, AnalyzePromptEvent, AWS::BedrockAgentRuntime::AnalyzePromptEvent},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
      {validation_exception, ValidationException, AWS::BedrockAgentRuntime::ValidationException},
      {dependency_failed_exception, DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
      {bad_gateway_exception, BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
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
                 when "optimizedPromptEvent"      then Variants::OptimizedPromptEvent.new(pull)
                 when "analyzePromptEvent"        then Variants::AnalyzePromptEvent.new(pull)
                 when "internalServerException"   then Variants::InternalServerException.new(pull)
                 when "throttlingException"       then Variants::ThrottlingException.new(pull)
                 when "validationException"       then Variants::ValidationException.new(pull)
                 when "dependencyFailedException" then Variants::DependencyFailedException.new(pull)
                 when "accessDeniedException"     then Variants::AccessDeniedException.new(pull)
                 when "badGatewayException"       then Variants::BadGatewayException.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OptimizedPromptStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OptimizedPromptStream",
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
              in Variants::OptimizedPromptEvent      then "optimizedPromptEvent"
              in Variants::AnalyzePromptEvent        then "analyzePromptEvent"
              in Variants::InternalServerException   then "internalServerException"
              in Variants::ThrottlingException       then "throttlingException"
              in Variants::ValidationException       then "validationException"
              in Variants::DependencyFailedException then "dependencyFailedException"
              in Variants::AccessDeniedException     then "accessDeniedException"
              in Variants::BadGatewayException       then "badGatewayException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::OptimizedPromptStream::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::OptimizedPromptStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::OptimizedPromptStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::OptimizedPromptStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::OptimizedPromptStream.to_json(__v, json) } }
        end
      end
    end
  end

  # Settings for how the model processes the prompt prior to retrieval and
  # generation.
  class OrchestrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the template for the prompt that's sent to the model.
    # Orchestration prompts must include the `$conversation_history$` and
    # `$output_format_instructions$` variables. For more information, see
    # [Use placeholder
    # variables](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-placeholders.html)
    # in the user guide.
    member prompt_template : AWS::BedrockAgentRuntime::PromptTemplate, "promptTemplate"

    # Configuration settings for inference when using RetrieveAndGenerate to
    # generate responses while using a knowledge base as a source.
    member inference_config : AWS::BedrockAgentRuntime::InferenceConfig, "inferenceConfig"

    # Additional model parameters and corresponding values not included in
    # the textInferenceConfig structure for a knowledge base. This allows
    # users to provide custom model parameters specific to the language
    # model being used.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    # To split up the prompt and retrieve multiple sources, set the
    # transformation type to `QUERY_DECOMPOSITION`.
    member query_transformation_configuration : AWS::BedrockAgentRuntime::QueryTransformationConfiguration, "queryTransformationConfiguration"

    # The latency configuration for the model.
    member performance_config : AWS::BedrockAgentRuntime::PerformanceConfiguration, "performanceConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt_template="
      io << "[REDACTED]"
      io << ", inference_config="
      @inference_config.inspect(io)
      io << ", additional_model_request_fields="
      @additional_model_request_fields.inspect(io)
      io << ", query_transformation_configuration="
      @query_transformation_configuration.inspect(io)
      io << ", performance_config="
      @performance_config.inspect(io)
      io << ">"
    end
  end

  # The structure of the executor invoking the actions in custom
  # orchestration.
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::OrchestrationExecutor::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::OrchestrationExecutor.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::OrchestrationExecutor.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::OrchestrationExecutor.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::OrchestrationExecutor.to_json(__v, json) } }
        end
      end
    end
  end

  # The foundation model output from the orchestration step.
  class OrchestrationModelInvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # Contains details of the raw response from the foundation model output.
    member raw_response : AWS::BedrockAgentRuntime::RawResponse, "rawResponse"

    # Contains information about the foundation model output from the
    # orchestration step.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    # Contains content about the reasoning that the model made during the
    # orchestration step.
    member reasoning_content : AWS::BedrockAgentRuntime::ReasoningContentBlock::Type, "reasoningContent", converter: AWS::BedrockAgentRuntime::ReasoningContentBlock

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", raw_response="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", reasoning_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the orchestration step, in which the agent determines the
  # order in which actions are executed and which knowledge bases are
  # retrieved.
  module OrchestrationTrace
    module Readers
      define_variant_readers(
        {as_rationale, Variants::Rationale, AWS::BedrockAgentRuntime::Rationale},
        {as_invocation_input, Variants::InvocationInput, AWS::BedrockAgentRuntime::InvocationInput},
        {as_observation, Variants::Observation, AWS::BedrockAgentRuntime::Observation},
        {as_model_invocation_input, Variants::ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
        {as_model_invocation_output, Variants::ModelInvocationOutput, AWS::BedrockAgentRuntime::OrchestrationModelInvocationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details about the reasoning, based on the input, that the agent uses
      # to justify carrying out an action group or getting information from a
      # knowledge base.
      class Rationale
        getter value : AWS::BedrockAgentRuntime::Rationale

        def initialize(@value : AWS::BedrockAgentRuntime::Rationale)
        end

        include Readers
        override_variant_reader(as_rationale, AWS::BedrockAgentRuntime::Rationale)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::Rationale.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information pertaining to the action group or knowledge base
      # that is being invoked.
      class InvocationInput
        getter value : AWS::BedrockAgentRuntime::InvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::InvocationInput)
        end

        include Readers
        override_variant_reader(as_invocation_input, AWS::BedrockAgentRuntime::InvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the observation (the output of the action group Lambda
      # or knowledge base) made by the agent.
      class Observation
        getter value : AWS::BedrockAgentRuntime::Observation

        def initialize(@value : AWS::BedrockAgentRuntime::Observation)
        end

        include Readers
        override_variant_reader(as_observation, AWS::BedrockAgentRuntime::Observation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::Observation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The input for the orchestration step.
      #
      # - The `type` is `ORCHESTRATION`.
      # - The `text` contains the prompt.
      # - The `inferenceConfiguration`, `parserMode`, and `overrideLambda`
      #   values are set in the
      #   [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
      #   object that was set when the agent was created or updated.
      class ModelInvocationInput
        getter value : AWS::BedrockAgentRuntime::ModelInvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::ModelInvocationInput)
        end

        include Readers
        override_variant_reader(as_model_invocation_input, AWS::BedrockAgentRuntime::ModelInvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ModelInvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information pertaining to the output from the foundation
      # model that is being invoked.
      class ModelInvocationOutput
        getter value : AWS::BedrockAgentRuntime::OrchestrationModelInvocationOutput

        def initialize(@value : AWS::BedrockAgentRuntime::OrchestrationModelInvocationOutput)
        end

        include Readers
        override_variant_reader(as_model_invocation_output, AWS::BedrockAgentRuntime::OrchestrationModelInvocationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::OrchestrationModelInvocationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Rationale | Variants::InvocationInput | Variants::Observation | Variants::ModelInvocationInput | Variants::ModelInvocationOutput | Unknown

    define_variant_factories(
      {rationale, Rationale, AWS::BedrockAgentRuntime::Rationale},
      {invocation_input, InvocationInput, AWS::BedrockAgentRuntime::InvocationInput},
      {observation, Observation, AWS::BedrockAgentRuntime::Observation},
      {model_invocation_input, ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
      {model_invocation_output, ModelInvocationOutput, AWS::BedrockAgentRuntime::OrchestrationModelInvocationOutput},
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
                 when "rationale"             then Variants::Rationale.new(pull)
                 when "invocationInput"       then Variants::InvocationInput.new(pull)
                 when "observation"           then Variants::Observation.new(pull)
                 when "modelInvocationInput"  then Variants::ModelInvocationInput.new(pull)
                 when "modelInvocationOutput" then Variants::ModelInvocationOutput.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OrchestrationTrace",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OrchestrationTrace",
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
              in Variants::Rationale             then "rationale"
              in Variants::InvocationInput       then "invocationInput"
              in Variants::Observation           then "observation"
              in Variants::ModelInvocationInput  then "modelInvocationInput"
              in Variants::ModelInvocationOutput then "modelInvocationOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::OrchestrationTrace::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::OrchestrationTrace.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::OrchestrationTrace.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::OrchestrationTrace.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::OrchestrationTrace.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::OrchestrationType, OrchestrationType,
    {Default, "DEFAULT", ""},
    {CustomOrchestration, "CUSTOM_ORCHESTRATION", ""},
  )

  # Contains details of the response from code interpreter.
  class OutputFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the file containing response from code interpreter.
    member name : ::String, "name"

    # The type of file that contains response from the code interpreter.
    member type_ : ::String, "type"

    # The byte count of files that contains response from code interpreter.
    member bytes : ::Bytes, "bytes", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ", bytes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A parameter for the API request or function.
  class Parameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member name : ::String, "name"

    # The type of the parameter.
    member type_ : ::String, "type"

    # The value of the parameter.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains details about a parameter in a function for an action group.
  class ParameterDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data type of the parameter.
    member type_ : (AWS::BedrockAgentRuntime::ParameterType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::ParameterType, required: true

    # A description of the parameter. Helps the foundation model determine
    # how to elicit the parameters from the user.
    member description : ::String, "description"

    # Whether the parameter is required for the agent to complete the
    # function for action group invocation.
    member required : ::Bool, "required"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ParameterType, ParameterType,
    {String, "string", ""},
    {Number, "number", ""},
    {Integer, "integer", ""},
    {Boolean, "boolean", ""},
    {Array, "array", ""},
  )

  # Contains a part of an agent response and citations for it.
  class PayloadPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A part of the agent response in bytes.
    member bytes : ::Bytes, "bytes", converter: AWS::JSON::Base64Converter

    # Contains citations for a part of an agent response.
    member attribution : AWS::BedrockAgentRuntime::Attribution, "attribution"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bytes="
      io << "[REDACTED]"
      io << ", attribution="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::PayloadType, PayloadType,
    {Text, "TEXT", ""},
    {ReturnControl, "RETURN_CONTROL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::PerformanceConfigLatency, PerformanceConfigLatency,
    {Standard, "standard", ""},
    {Optimized, "optimized", ""},
  )

  # Performance settings for a model.
  class PerformanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To use a latency-optimized version of the model, set to `optimized`.
    member latency : (AWS::BedrockAgentRuntime::PerformanceConfigLatency | ::String), "latency", default: AWS::BedrockAgentRuntime::PerformanceConfigLatency::Standard, converter: AWS::BedrockAgentRuntime::Converters::PerformanceConfigLatency

    define_shape_methods
  end

  # The foundation model output from the post-processing step.
  class PostProcessingModelInvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # Details about the response from the Lambda parsing of the output of
    # the post-processing step.
    member parsed_response : AWS::BedrockAgentRuntime::PostProcessingParsedResponse, "parsedResponse"

    # Details of the raw response from the foundation model output.
    member raw_response : AWS::BedrockAgentRuntime::RawResponse, "rawResponse"

    # Contains information about the foundation model output from the
    # post-processing step.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    # Contains content about the reasoning that the model made during the
    # post-processing step.
    member reasoning_content : AWS::BedrockAgentRuntime::ReasoningContentBlock::Type, "reasoningContent", converter: AWS::BedrockAgentRuntime::ReasoningContentBlock

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", parsed_response="
      io << "[REDACTED]"
      io << ", raw_response="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", reasoning_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the response from the Lambda parsing of the output from
  # the post-processing step.
  class PostProcessingParsedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text returned by the parser.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the post-processing step, in which the agent shapes the
  # response.
  module PostProcessingTrace
    module Readers
      define_variant_readers(
        {as_model_invocation_input, Variants::ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
        {as_model_invocation_output, Variants::ModelInvocationOutput, AWS::BedrockAgentRuntime::PostProcessingModelInvocationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The input for the post-processing step.
      #
      # - The `type` is `POST_PROCESSING`.
      # - The `text` contains the prompt.
      # - The `inferenceConfiguration`, `parserMode`, and `overrideLambda`
      #   values are set in the
      #   [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
      #   object that was set when the agent was created or updated.
      class ModelInvocationInput
        getter value : AWS::BedrockAgentRuntime::ModelInvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::ModelInvocationInput)
        end

        include Readers
        override_variant_reader(as_model_invocation_input, AWS::BedrockAgentRuntime::ModelInvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ModelInvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The foundation model output from the post-processing step.
      class ModelInvocationOutput
        getter value : AWS::BedrockAgentRuntime::PostProcessingModelInvocationOutput

        def initialize(@value : AWS::BedrockAgentRuntime::PostProcessingModelInvocationOutput)
        end

        include Readers
        override_variant_reader(as_model_invocation_output, AWS::BedrockAgentRuntime::PostProcessingModelInvocationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::PostProcessingModelInvocationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ModelInvocationInput | Variants::ModelInvocationOutput | Unknown

    define_variant_factories(
      {model_invocation_input, ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
      {model_invocation_output, ModelInvocationOutput, AWS::BedrockAgentRuntime::PostProcessingModelInvocationOutput},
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
                 when "modelInvocationInput"  then Variants::ModelInvocationInput.new(pull)
                 when "modelInvocationOutput" then Variants::ModelInvocationOutput.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PostProcessingTrace",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PostProcessingTrace",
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
              in Variants::ModelInvocationInput  then "modelInvocationInput"
              in Variants::ModelInvocationOutput then "modelInvocationOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::PostProcessingTrace::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::PostProcessingTrace.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::PostProcessingTrace.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::PostProcessingTrace.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::PostProcessingTrace.to_json(__v, json) } }
        end
      end
    end
  end

  # The foundation model output from the pre-processing step.
  class PreProcessingModelInvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace.
    member trace_id : ::String, "traceId"

    # Details about the response from the Lambda parsing of the output of
    # the pre-processing step.
    member parsed_response : AWS::BedrockAgentRuntime::PreProcessingParsedResponse, "parsedResponse"

    # Details of the raw response from the foundation model output.
    member raw_response : AWS::BedrockAgentRuntime::RawResponse, "rawResponse"

    # Contains information about the foundation model output from the
    # pre-processing step.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    # Contains content about the reasoning that the model made during the
    # pre-processing step.
    member reasoning_content : AWS::BedrockAgentRuntime::ReasoningContentBlock::Type, "reasoningContent", converter: AWS::BedrockAgentRuntime::ReasoningContentBlock

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", parsed_response="
      io << "[REDACTED]"
      io << ", raw_response="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", reasoning_content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the response from the Lambda parsing of the output from
  # the pre-processing step.
  class PreProcessingParsedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text returned by the parsing of the pre-processing step,
    # explaining the steps that the agent plans to take in orchestration, if
    # the user input is valid.
    member rationale : ::String, "rationale"

    # Whether the user input is valid or not. If `false`, the agent doesn't
    # proceed to orchestration.
    member is_valid : ::Bool, "isValid"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rationale="
      io << "[REDACTED]"
      io << ", is_valid="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about the pre-processing step, in which the agent contextualizes
  # and categorizes user inputs.
  module PreProcessingTrace
    module Readers
      define_variant_readers(
        {as_model_invocation_input, Variants::ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
        {as_model_invocation_output, Variants::ModelInvocationOutput, AWS::BedrockAgentRuntime::PreProcessingModelInvocationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The input for the pre-processing step.
      #
      # - The `type` is `PRE_PROCESSING`.
      # - The `text` contains the prompt.
      # - The `inferenceConfiguration`, `parserMode`, and `overrideLambda`
      #   values are set in the
      #   [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
      #   object that was set when the agent was created or updated.
      class ModelInvocationInput
        getter value : AWS::BedrockAgentRuntime::ModelInvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::ModelInvocationInput)
        end

        include Readers
        override_variant_reader(as_model_invocation_input, AWS::BedrockAgentRuntime::ModelInvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ModelInvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The foundation model output from the pre-processing step.
      class ModelInvocationOutput
        getter value : AWS::BedrockAgentRuntime::PreProcessingModelInvocationOutput

        def initialize(@value : AWS::BedrockAgentRuntime::PreProcessingModelInvocationOutput)
        end

        include Readers
        override_variant_reader(as_model_invocation_output, AWS::BedrockAgentRuntime::PreProcessingModelInvocationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::PreProcessingModelInvocationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ModelInvocationInput | Variants::ModelInvocationOutput | Unknown

    define_variant_factories(
      {model_invocation_input, ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
      {model_invocation_output, ModelInvocationOutput, AWS::BedrockAgentRuntime::PreProcessingModelInvocationOutput},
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
                 when "modelInvocationInput"  then Variants::ModelInvocationInput.new(pull)
                 when "modelInvocationOutput" then Variants::ModelInvocationOutput.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PreProcessingTrace",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PreProcessingTrace",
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
              in Variants::ModelInvocationInput  then "modelInvocationInput"
              in Variants::ModelInvocationOutput then "modelInvocationOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::PreProcessingTrace::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::PreProcessingTrace.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::PreProcessingTrace.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::PreProcessingTrace.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::PreProcessingTrace.to_json(__v, json) } }
        end
      end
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
    member prompt_type : (AWS::BedrockAgentRuntime::PromptType | ::String), "promptType", converter: AWS::BedrockAgentRuntime::Converters::PromptType

    # Specifies whether to override the default prompt template for this
    # `promptType`. Set this value to `OVERRIDDEN` to use the prompt that
    # you provide in the `basePromptTemplate`. If you leave it as `DEFAULT`,
    # the agent uses a default prompt template.
    member prompt_creation_mode : (AWS::BedrockAgentRuntime::CreationMode | ::String), "promptCreationMode", converter: AWS::BedrockAgentRuntime::Converters::CreationMode

    # Specifies whether to allow the inline agent to carry out the step
    # specified in the `promptType`. If you set this value to `DISABLED`,
    # the agent skips that step. The default state for each `promptType` is
    # as follows.
    #
    # - `PRE_PROCESSING` – `ENABLED`
    # - `ORCHESTRATION` – `ENABLED`
    # - `KNOWLEDGE_BASE_RESPONSE_GENERATION` – `ENABLED`
    # - `POST_PROCESSING` – `DISABLED`
    member prompt_state : (AWS::BedrockAgentRuntime::PromptState | ::String), "promptState", converter: AWS::BedrockAgentRuntime::Converters::PromptState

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
    member inference_configuration : AWS::BedrockAgentRuntime::InferenceConfiguration, "inferenceConfiguration"

    # Specifies whether to override the default parser Lambda function when
    # parsing the raw foundation model output in the part of the agent
    # sequence defined by the `promptType`. If you set the field as
    # `OVERRIDDEN`, the `overrideLambda` field in the
    # [PromptOverrideConfiguration](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_PromptOverrideConfiguration.html)
    # must be specified with the ARN of a Lambda function.
    member parser_mode : (AWS::BedrockAgentRuntime::CreationMode | ::String), "parserMode", converter: AWS::BedrockAgentRuntime::Converters::CreationMode

    # The foundation model to use.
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

  # Specifies parameters that control how the service populates the agent
  # prompt for an `InvokeAgent` or `InvokeInlineAgent` request. You can
  # control which aspects of previous invocations in the same agent session
  # the service uses to populate the agent prompt. This gives you more
  # granular control over the contextual history that is used to process the
  # current request.
  class PromptCreationConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of previous conversations from the ongoing agent session to
    # include in the conversation history of the agent prompt, during the
    # current invocation. This gives you more granular control over the
    # context that the model is made aware of, and helps the model remove
    # older context which is no longer useful during the ongoing agent
    # session.
    member previous_conversation_turns_to_include : ::Int32, "previousConversationTurnsToInclude"

    # If `true`, the service removes any content between `` tags from
    # previous conversations in an agent session. The service will only
    # remove content from already processed turns. This helps you remove
    # content which might not be useful for current and subsequent
    # invocations. This can reduce the input token count and potentially
    # save costs. The default value is `false`.
    member exclude_previous_thinking_steps : ::Bool, "excludePreviousThinkingSteps", default: false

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
    member prompt_configurations : ::Array(AWS::BedrockAgentRuntime::PromptConfiguration), "promptConfigurations", required: true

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::PromptState, PromptState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains the template for the prompt that's sent to the model for
  # response generation. For more information, see [Knowledge base prompt
  # templates](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html#kb-test-config-sysprompt).
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `filter` field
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
    # For more information, see the following resources:
    #
    # - [Knowledge base prompt
    #   templates](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html#kb-test-config-sysprompt)
    # - [Use XML tags with Anthropic Claude
    #   models](https://docs.claude.com/en/docs/build-with-claude/prompt-engineering/use-xml-tags)
    member text_prompt_template : ::String, "textPromptTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_prompt_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::PromptType, PromptType,
    {PreProcessing, "PRE_PROCESSING", ""},
    {Orchestration, "ORCHESTRATION", ""},
    {KnowledgeBaseResponseGeneration, "KNOWLEDGE_BASE_RESPONSE_GENERATION", ""},
    {PostProcessing, "POST_PROCESSING", ""},
    {RoutingClassifier, "ROUTING_CLASSIFIER", ""},
  )

  # Contains the parameters in the request body.
  class PropertyParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of parameters in the request body.
    member properties : ::Array(AWS::BedrockAgentRuntime::Parameter), "properties"

    define_shape_methods
  end

  class PutInvocationStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the session to add the invocation step to.
    # You can specify either the session's `sessionId` or its Amazon
    # Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    # **Required.**
    # The unique identifier (in UUID format) of the invocation to add the
    # invocation step to.
    member invocation_identifier : ::String, "invocationIdentifier", required: true

    # **Required.**
    # The timestamp for when the invocation step occurred.
    member invocation_step_time : ::Time, "invocationStepTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The payload for the invocation step, including text and images for the
    # interaction.
    member payload : AWS::BedrockAgentRuntime::InvocationStepPayload::Type, "payload", converter: AWS::BedrockAgentRuntime::InvocationStepPayload, required: true

    # The unique identifier of the invocation step in UUID format.
    member invocation_step_id : ::String, "invocationStepId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_identifier="
      @session_identifier.inspect(io)
      io << ", invocation_identifier="
      @invocation_identifier.inspect(io)
      io << ", invocation_step_time="
      @invocation_step_time.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", invocation_step_id="
      @invocation_step_id.inspect(io)
      io << ">"
    end
  end

  class PutInvocationStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the invocation step in UUID format.
    member invocation_step_id : ::String, "invocationStepId", required: true

    define_shape_methods
  end

  # Contains information about a natural language query to transform into
  # SQL.
  class QueryGenerationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the query.
    member type_ : (AWS::BedrockAgentRuntime::InputQueryType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::InputQueryType, required: true

    # **Required.**
    # The text of the query.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # To split up the prompt and retrieve multiple sources, set the
  # transformation type to `QUERY_DECOMPOSITION`.
  class QueryTransformationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of transformation to apply to the prompt.
    member type_ : (AWS::BedrockAgentRuntime::QueryTransformationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::QueryTransformationType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::QueryTransformationMode, QueryTransformationMode,
    {TextToSql, "TEXT_TO_SQL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::QueryTransformationType, QueryTransformationType,
    {QueryDecomposition, "QUERY_DECOMPOSITION", ""},
  )

  # Contains the reasoning, based on the input, that the agent uses to
  # justify carrying out an action group or getting information from a
  # knowledge base.
  class Rationale
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the trace step.
    member trace_id : ::String, "traceId"

    # The reasoning or thought process of the agent, based on the input.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the raw output from the foundation model.
  class RawResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The foundation model's raw output content.
    member content : ::String, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains content regarding the reasoning that the foundation model made
  # with respect to the content in the content block. Reasoning refers to a
  # Chain of Thought (CoT) that the model generates to enhance the accuracy of
  # its final response.
  module ReasoningContentBlock
    module Readers
      define_variant_readers(
        {as_reasoning_text, Variants::ReasoningText, AWS::BedrockAgentRuntime::ReasoningTextBlock},
        {as_redacted_content, Variants::RedactedContent, ::Bytes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about the reasoning that the model used to return
      # the content in the content block.
      class ReasoningText
        getter value : AWS::BedrockAgentRuntime::ReasoningTextBlock

        def initialize(@value : AWS::BedrockAgentRuntime::ReasoningTextBlock)
        end

        include Readers
        override_variant_reader(as_reasoning_text, AWS::BedrockAgentRuntime::ReasoningTextBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ReasoningTextBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content in the reasoning that was encrypted by the model provider
      # for trust and safety reasons.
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
      {reasoning_text, ReasoningText, AWS::BedrockAgentRuntime::ReasoningTextBlock},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::ReasoningContentBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::ReasoningContentBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::ReasoningContentBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::ReasoningContentBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::ReasoningContentBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the reasoning that the model used to return
  # the content in the content block.
  class ReasoningTextBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Text describing the reasoning that the model used to return the
    # content in the content block.
    member text : ::String, "text", required: true

    # A hash of all the messages in the conversation to ensure that the
    # content in the reasoning text block isn't tampered with. You must
    # submit the signature in subsequent `Converse` requests, in addition to
    # the previous messages. If the previous messages are tampered with, the
    # response throws an error.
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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RelayConversationHistory, RelayConversationHistory,
    {ToCollaborator, "TO_COLLABORATOR", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains details about the agent's response to reprompt the input.
  class RepromptResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text reprompting the input.
    member text : ::String, "text"

    # Specifies what output is prompting the agent to reprompt the input.
    member source : (AWS::BedrockAgentRuntime::Source | ::String), "source", converter: AWS::BedrockAgentRuntime::Converters::Source

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameters in the API request body.
  class RequestBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content in the request body.
    member content : ::Hash(::String, ::Array(AWS::BedrockAgentRuntime::Parameter)), "content"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RequireConfirmation, RequireConfirmation,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about a document to rerank. Choose the `type` to
  # define and include the field that corresponds to the type.
  class RerankDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of document to rerank.
    member type_ : (AWS::BedrockAgentRuntime::RerankDocumentType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RerankDocumentType, required: true

    # Contains information about a text document to rerank.
    member text_document : AWS::BedrockAgentRuntime::RerankTextDocument, "textDocument"

    # Contains a JSON document to rerank.
    member json_document : ::AWS::Document, "jsonDocument"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", text_document="
      io << "[REDACTED]"
      io << ", json_document="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RerankDocumentType, RerankDocumentType,
    {Text, "TEXT", ""},
    {Json, "JSON", ""},
  )

  # Contains information about a query to submit to the reranker model.
  class RerankQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the query.
    member type_ : (AWS::BedrockAgentRuntime::RerankQueryContentType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RerankQueryContentType, required: true

    # **Required.**
    # Contains information about a text query.
    member text_query : AWS::BedrockAgentRuntime::RerankTextDocument, "textQuery", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", text_query="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RerankQueryContentType, RerankQueryContentType,
    {Text, "TEXT", ""},
  )

  class RerankRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of objects, each of which contains information about a query
    # to submit to the reranker model.
    member queries : ::Array(AWS::BedrockAgentRuntime::RerankQuery), "queries", required: true

    # **Required.**
    # An array of objects, each of which contains information about the
    # sources to rerank.
    member sources : ::Array(AWS::BedrockAgentRuntime::RerankSource), "sources", required: true

    # **Required.**
    # Contains configurations for reranking.
    member reranking_configuration : AWS::BedrockAgentRuntime::RerankingConfiguration, "rerankingConfiguration", required: true

    # If the total number of results was greater than could fit in a
    # response, a token is returned in the `nextToken` field. You can enter
    # that token in this field to return the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " queries="
      io << "[REDACTED]"
      io << ", sources="
      io << "[REDACTED]"
      io << ", reranking_configuration="
      @reranking_configuration.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class RerankResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects, each of which contains information about the
    # results of reranking.
    member results : ::Array(AWS::BedrockAgentRuntime::RerankResult), "results", required: true

    # If the total number of results is greater than can fit in the
    # response, use this token in the `nextToken` field when making another
    # request to return the next batch of results.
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

  # Contains information about a document that was reranked.
  class RerankResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The original index of the document from the input sources array.
    member index : ::Int32, "index", required: true

    # **Required.**
    # The relevance score of the document.
    member relevance_score : ::Float32, "relevanceScore", converter: AWS::JSON::Float32Converter, required: true

    # Contains information about the document.
    member document : AWS::BedrockAgentRuntime::RerankDocument, "document"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " index="
      @index.inspect(io)
      io << ", relevance_score="
      @relevance_score.inspect(io)
      io << ", document="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a source for reranking.
  class RerankSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the source.
    member type_ : (AWS::BedrockAgentRuntime::RerankSourceType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RerankSourceType, required: true

    # **Required.**
    # Contains an inline definition of a source for reranking.
    member inline_document_source : AWS::BedrockAgentRuntime::RerankDocument, "inlineDocumentSource", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", inline_document_source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RerankSourceType, RerankSourceType,
    {Inline, "INLINE", ""},
  )

  # Contains information about a text document to rerank.
  class RerankTextDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The text of the document.
    member text : ::String, "text"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations for reranking.
  class RerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of reranker that the configurations apply to.
    member type_ : (AWS::BedrockAgentRuntime::RerankingConfigurationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RerankingConfigurationType, required: true

    # **Required.**
    # Contains configurations for an Amazon Bedrock reranker.
    member bedrock_reranking_configuration : AWS::BedrockAgentRuntime::BedrockRerankingConfiguration, "bedrockRerankingConfiguration", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RerankingConfigurationType, RerankingConfigurationType,
    {BedrockRerankingModel, "BEDROCK_RERANKING_MODEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RerankingMetadataSelectionMode, RerankingMetadataSelectionMode,
    {Selective, "SELECTIVE", ""},
    {All, "ALL", ""},
  )

  # Contains configurations for the metadata fields to include or exclude when
  # considering reranking. If you include the `fieldsToExclude` field, the
  # reranker ignores all the metadata fields that you specify. If you include
  # the `fieldsToInclude` field, the reranker uses only the metadata fields
  # that you specify and ignores all others. You can include only one of these
  # fields.
  module RerankingMetadataSelectiveModeConfiguration
    module Readers
      define_variant_readers(
        {as_fields_to_include, Variants::FieldsToInclude, ::Array(AWS::BedrockAgentRuntime::FieldForReranking)},
        {as_fields_to_exclude, Variants::FieldsToExclude, ::Array(AWS::BedrockAgentRuntime::FieldForReranking)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An array of objects, each of which specifies a metadata field to
      # include in consideration when reranking. The remaining metadata fields
      # are ignored.
      class FieldsToInclude
        getter value : ::Array(AWS::BedrockAgentRuntime::FieldForReranking)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::FieldForReranking))
        end

        include Readers
        override_variant_reader(as_fields_to_include, ::Array(AWS::BedrockAgentRuntime::FieldForReranking))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::FieldForReranking
          pull.read_array { arr << AWS::BedrockAgentRuntime::FieldForReranking.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An array of objects, each of which specifies a metadata field to
      # exclude from consideration when reranking.
      class FieldsToExclude
        getter value : ::Array(AWS::BedrockAgentRuntime::FieldForReranking)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::FieldForReranking))
        end

        include Readers
        override_variant_reader(as_fields_to_exclude, ::Array(AWS::BedrockAgentRuntime::FieldForReranking))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::FieldForReranking
          pull.read_array { arr << AWS::BedrockAgentRuntime::FieldForReranking.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldsToInclude | Variants::FieldsToExclude | Unknown

    define_variant_factories(
      {fields_to_include, FieldsToInclude, ::Array(AWS::BedrockAgentRuntime::FieldForReranking)},
      {fields_to_exclude, FieldsToExclude, ::Array(AWS::BedrockAgentRuntime::FieldForReranking)},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::RerankingMetadataSelectiveModeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::RerankingMetadataSelectiveModeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::RerankingMetadataSelectiveModeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::RerankingMetadataSelectiveModeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::RerankingMetadataSelectiveModeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RerankingModelType, RerankingModelType,
    {Custom, "CUSTOM", ""},
    {Managed, "MANAGED", ""},
    {None, "NONE", ""},
  )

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::ResponseState, ResponseState,
    {Failure, "FAILURE", ""},
    {Reprompt, "REPROMPT", ""},
  )

  # The response from invoking the agent and associated citations and trace
  # information.
  module ResponseStream
    module Readers
      define_variant_readers(
        {as_chunk, Variants::Chunk, AWS::BedrockAgentRuntime::PayloadPart},
        {as_trace, Variants::Trace, AWS::BedrockAgentRuntime::TracePart},
        {as_return_control, Variants::ReturnControl, AWS::BedrockAgentRuntime::ReturnControlPayload},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentRuntime::ValidationException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
        {as_conflict_exception, Variants::ConflictException, AWS::BedrockAgentRuntime::ConflictException},
        {as_dependency_failed_exception, Variants::DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
        {as_bad_gateway_exception, Variants::BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
        {as_model_not_ready_exception, Variants::ModelNotReadyException, AWS::BedrockAgentRuntime::ModelNotReadyException},
        {as_files, Variants::Files, AWS::BedrockAgentRuntime::FilePart},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains a part of an agent response and citations for it.
      class Chunk
        getter value : AWS::BedrockAgentRuntime::PayloadPart

        def initialize(@value : AWS::BedrockAgentRuntime::PayloadPart)
        end

        include Readers
        override_variant_reader(as_chunk, AWS::BedrockAgentRuntime::PayloadPart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::PayloadPart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about the agent and session, alongside the
      # agent's reasoning process and results from calling actions and
      # querying knowledge bases and metadata about the trace. You can use the
      # trace to understand how the agent arrived at the response it provided
      # the customer. For more information, see [Trace
      # events](https://docs.aws.amazon.com/bedrock/latest/userguide/trace-events.html).
      class Trace
        getter value : AWS::BedrockAgentRuntime::TracePart

        def initialize(@value : AWS::BedrockAgentRuntime::TracePart)
        end

        include Readers
        override_variant_reader(as_trace, AWS::BedrockAgentRuntime::TracePart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::TracePart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the parameters and information that the agent elicited from
      # the customer to carry out an action. This information is returned to
      # the system and can be used in your own setup for fulfilling the
      # action.
      class ReturnControl
        getter value : AWS::BedrockAgentRuntime::ReturnControlPayload

        def initialize(@value : AWS::BedrockAgentRuntime::ReturnControlPayload)
        end

        include Readers
        override_variant_reader(as_return_control, AWS::BedrockAgentRuntime::ReturnControlPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ReturnControlPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred. Retry your request.
      class InternalServerException
        getter value : AWS::BedrockAgentRuntime::InternalServerException

        def initialize(@value : AWS::BedrockAgentRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InternalServerException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Input validation failed. Check your request parameters and retry the
      # request.
      class ValidationException
        getter value : AWS::BedrockAgentRuntime::ValidationException

        def initialize(@value : AWS::BedrockAgentRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The specified resource Amazon Resource Name (ARN) was not found. Check
      # the Amazon Resource Name (ARN) and try your request again.
      class ResourceNotFoundException
        getter value : AWS::BedrockAgentRuntime::ResourceNotFoundException

        def initialize(@value : AWS::BedrockAgentRuntime::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::BedrockAgentRuntime::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The number of requests exceeds the service quota. Resubmit your
      # request later.
      class ServiceQuotaExceededException
        getter value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException

        def initialize(@value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::BedrockAgentRuntime::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ServiceQuotaExceededException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The number of requests exceeds the limit. Resubmit your request later.
      class ThrottlingException
        getter value : AWS::BedrockAgentRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockAgentRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request is denied because of missing access permissions. Check
      # your permissions and retry your request.
      class AccessDeniedException
        getter value : AWS::BedrockAgentRuntime::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentRuntime::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentRuntime::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was a conflict performing an operation. Resolve the conflict and
      # retry your request.
      class ConflictException
        getter value : AWS::BedrockAgentRuntime::ConflictException

        def initialize(@value : AWS::BedrockAgentRuntime::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::BedrockAgentRuntime::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency. Check the resource
      # configurations and retry the request.
      class DependencyFailedException
        getter value : AWS::BedrockAgentRuntime::DependencyFailedException

        def initialize(@value : AWS::BedrockAgentRuntime::DependencyFailedException)
        end

        include Readers
        override_variant_reader(as_dependency_failed_exception, AWS::BedrockAgentRuntime::DependencyFailedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::DependencyFailedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # There was an issue with a dependency due to a server issue. Retry your
      # request.
      class BadGatewayException
        getter value : AWS::BedrockAgentRuntime::BadGatewayException

        def initialize(@value : AWS::BedrockAgentRuntime::BadGatewayException)
        end

        include Readers
        override_variant_reader(as_bad_gateway_exception, AWS::BedrockAgentRuntime::BadGatewayException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::BadGatewayException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The model specified in the request is not ready to serve Inference
      # requests. The AWS SDK will automatically retry the operation up to 5
      # times. For information about configuring automatic retries, see [Retry
      # behavior](https://docs.aws.amazon.com/sdkref/latest/guide/feature-retry-behavior.html)
      # in the *AWS SDKs and Tools* reference guide.
      class ModelNotReadyException
        getter value : AWS::BedrockAgentRuntime::ModelNotReadyException

        def initialize(@value : AWS::BedrockAgentRuntime::ModelNotReadyException)
        end

        include Readers
        override_variant_reader(as_model_not_ready_exception, AWS::BedrockAgentRuntime::ModelNotReadyException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ModelNotReadyException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains intermediate response for code interpreter if any files have
      # been generated.
      class Files
        getter value : AWS::BedrockAgentRuntime::FilePart

        def initialize(@value : AWS::BedrockAgentRuntime::FilePart)
        end

        include Readers
        override_variant_reader(as_files, AWS::BedrockAgentRuntime::FilePart)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilePart.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Chunk | Variants::Trace | Variants::ReturnControl | Variants::InternalServerException | Variants::ValidationException | Variants::ResourceNotFoundException | Variants::ServiceQuotaExceededException | Variants::ThrottlingException | Variants::AccessDeniedException | Variants::ConflictException | Variants::DependencyFailedException | Variants::BadGatewayException | Variants::ModelNotReadyException | Variants::Files | Unknown

    define_variant_factories(
      {chunk, Chunk, AWS::BedrockAgentRuntime::PayloadPart},
      {trace, Trace, AWS::BedrockAgentRuntime::TracePart},
      {return_control, ReturnControl, AWS::BedrockAgentRuntime::ReturnControlPayload},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
      {validation_exception, ValidationException, AWS::BedrockAgentRuntime::ValidationException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
      {conflict_exception, ConflictException, AWS::BedrockAgentRuntime::ConflictException},
      {dependency_failed_exception, DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
      {bad_gateway_exception, BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
      {model_not_ready_exception, ModelNotReadyException, AWS::BedrockAgentRuntime::ModelNotReadyException},
      {files, Files, AWS::BedrockAgentRuntime::FilePart},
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
                 when "trace"                         then Variants::Trace.new(pull)
                 when "returnControl"                 then Variants::ReturnControl.new(pull)
                 when "internalServerException"       then Variants::InternalServerException.new(pull)
                 when "validationException"           then Variants::ValidationException.new(pull)
                 when "resourceNotFoundException"     then Variants::ResourceNotFoundException.new(pull)
                 when "serviceQuotaExceededException" then Variants::ServiceQuotaExceededException.new(pull)
                 when "throttlingException"           then Variants::ThrottlingException.new(pull)
                 when "accessDeniedException"         then Variants::AccessDeniedException.new(pull)
                 when "conflictException"             then Variants::ConflictException.new(pull)
                 when "dependencyFailedException"     then Variants::DependencyFailedException.new(pull)
                 when "badGatewayException"           then Variants::BadGatewayException.new(pull)
                 when "modelNotReadyException"        then Variants::ModelNotReadyException.new(pull)
                 when "files"                         then Variants::Files.new(pull)
                 else                                      Unknown.new(pull)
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
              in Variants::Chunk                         then "chunk"
              in Variants::Trace                         then "trace"
              in Variants::ReturnControl                 then "returnControl"
              in Variants::InternalServerException       then "internalServerException"
              in Variants::ValidationException           then "validationException"
              in Variants::ResourceNotFoundException     then "resourceNotFoundException"
              in Variants::ServiceQuotaExceededException then "serviceQuotaExceededException"
              in Variants::ThrottlingException           then "throttlingException"
              in Variants::AccessDeniedException         then "accessDeniedException"
              in Variants::ConflictException             then "conflictException"
              in Variants::DependencyFailedException     then "dependencyFailedException"
              in Variants::BadGatewayException           then "badGatewayException"
              in Variants::ModelNotReadyException        then "modelNotReadyException"
              in Variants::Files                         then "files"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::ResponseStream::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::ResponseStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::ResponseStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::ResponseStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::ResponseStream.to_json(__v, json) } }
        end
      end
    end
  end

  # The content retrieved from a knowledge source.
  class RetrievalContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The MIME type of the retrieved content.
    member mime_type : ::String, "mimeType", required: true

    # The binary content of the retrieved item.
    member byte_content : ::Bytes, "byteContent", converter: AWS::JSON::Base64Converter

    # The text content of the retrieved item.
    member text : ::String, "text"

    define_shape_methods
  end

  # Specifies the filters to use on the metadata attributes in the knowledge
  # base data sources before returning results. For more information, see
  # [Query
  # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
  # See the examples below to see how to use these filters.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_RequestSyntax)
  #   – in the `filter` field
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `filter` field
  module RetrievalFilter
    module Readers
      define_variant_readers(
        {as_equals, Variants::Equals, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_not_equals, Variants::NotEquals, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_greater_than, Variants::GreaterThan, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_greater_than_or_equals, Variants::GreaterThanOrEquals, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_less_than, Variants::LessThan, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_less_than_or_equals, Variants::LessThanOrEquals, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_in_v, Variants::In, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_not_in, Variants::NotIn, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_starts_with, Variants::StartsWith, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_list_contains, Variants::ListContains, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_string_contains, Variants::StringContains, AWS::BedrockAgentRuntime::FilterAttribute},
        {as_and_all, Variants::AndAll, ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type)},
        {as_or_all, Variants::OrAll, ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value matches the
      # `value` in this object.
      #
      # The following example would return data sources with an `animal`
      # attribute whose value is `cat`:
      #
      # `"equals": { "key": "animal", "value": "cat" }`
      class Equals
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_equals, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned when:
      #
      # - It contains a metadata attribute whose name matches the `key` and
      #   whose value doesn't match the `value` in this object.
      # - The key is not present in the document.
      #
      # The following example would return data sources that don't contain an
      # `animal` attribute whose value is `cat`.
      #
      # `"notEquals": { "key": "animal", "value": "cat" }`
      class NotEquals
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_not_equals, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value is greater than
      # the `value` in this object.
      #
      # The following example would return data sources with an `year`
      # attribute whose value is greater than `1989`:
      #
      # `"greaterThan": { "key": "year", "value": 1989 }`
      class GreaterThan
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value is greater than
      # or equal to the `value` in this object.
      #
      # The following example would return data sources with an `year`
      # attribute whose value is greater than or equal to `1989`:
      #
      # `"greaterThanOrEquals": { "key": "year", "value": 1989 }`
      class GreaterThanOrEquals
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_greater_than_or_equals, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value is less than
      # the `value` in this object.
      #
      # The following example would return data sources with an `year`
      # attribute whose value is less than to `1989`.
      #
      # `"lessThan": { "key": "year", "value": 1989 }`
      class LessThan
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value is less than or
      # equal to the `value` in this object.
      #
      # The following example would return data sources with an `year`
      # attribute whose value is less than or equal to `1989`.
      #
      # `"lessThanOrEquals": { "key": "year", "value": 1989 }`
      class LessThanOrEquals
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_less_than_or_equals, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value is in the list
      # specified in the `value` in this object.
      #
      # The following example would return data sources with an `animal`
      # attribute that is either `cat` or `dog`:
      #
      # `"in": { "key": "animal", "value": ["cat", "dog"] }`
      class In
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_in_v, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value isn't in the
      # list specified in the `value` in this object.
      #
      # The following example would return data sources whose `animal`
      # attribute is neither `cat` nor `dog`.
      #
      # `"notIn": { "key": "animal", "value": ["cat", "dog"] }`
      class NotIn
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_not_in, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value starts with the
      # `value` in this object. This filter is currently only supported for
      # Amazon OpenSearch Serverless vector stores.
      #
      # The following example would return data sources with an `animal`
      # attribute starts with `ca` (for example, `cat` or `camel`).
      #
      # `"startsWith": { "key": "animal", "value": "ca" }`
      class StartsWith
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_starts_with, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value is a list that
      # contains the `value` as one of its members.
      #
      # The following example would return data sources with an `animals`
      # attribute that is a list containing a `cat` member (for example
      # `["dog", "cat"]`).
      #
      # `"listContains": { "key": "animals", "value": "cat" }`
      class ListContains
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_list_contains, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if they contain a metadata
      # attribute whose name matches the `key` and whose value is one of the
      # following:
      #
      # - A string that contains the `value` as a substring. The following
      #   example would return data sources with an `animal` attribute that
      #   contains the substring `at` (for example `cat`). `"stringContains":
      #   { "key": "animal", "value": "at" }`
      # - A list with a member that contains the `value` as a substring. The
      #   following example would return data sources with an `animals`
      #   attribute that is a list containing a member that contains the
      #   substring `at` (for example `["dog", "cat"]`). `"stringContains": {
      #   "key": "animals", "value": "at" }`
      class StringContains
        getter value : AWS::BedrockAgentRuntime::FilterAttribute

        def initialize(@value : AWS::BedrockAgentRuntime::FilterAttribute)
        end

        include Readers
        override_variant_reader(as_string_contains, AWS::BedrockAgentRuntime::FilterAttribute)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FilterAttribute.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Knowledge base data sources are returned if their metadata attributes
      # fulfill all the filter conditions inside this list.
      class AndAll
        getter value : ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type))
        end

        include Readers
        override_variant_reader(as_and_all, ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::RetrievalFilter::Type
          pull.read_array { arr << AWS::BedrockAgentRuntime::RetrievalFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::RetrievalFilter::JSONArrayConverter.to_json(value, json)
        end
      end

      # Knowledge base data sources are returned if their metadata attributes
      # fulfill at least one of the filter conditions inside this list.
      class OrAll
        getter value : ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type))
        end

        include Readers
        override_variant_reader(as_or_all, ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::RetrievalFilter::Type
          pull.read_array { arr << AWS::BedrockAgentRuntime::RetrievalFilter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::RetrievalFilter::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Equals | Variants::NotEquals | Variants::GreaterThan | Variants::GreaterThanOrEquals | Variants::LessThan | Variants::LessThanOrEquals | Variants::In | Variants::NotIn | Variants::StartsWith | Variants::ListContains | Variants::StringContains | Variants::AndAll | Variants::OrAll | Unknown

    define_variant_factories(
      {equals, Equals, AWS::BedrockAgentRuntime::FilterAttribute},
      {not_equals, NotEquals, AWS::BedrockAgentRuntime::FilterAttribute},
      {greater_than, GreaterThan, AWS::BedrockAgentRuntime::FilterAttribute},
      {greater_than_or_equals, GreaterThanOrEquals, AWS::BedrockAgentRuntime::FilterAttribute},
      {less_than, LessThan, AWS::BedrockAgentRuntime::FilterAttribute},
      {less_than_or_equals, LessThanOrEquals, AWS::BedrockAgentRuntime::FilterAttribute},
      {in_v, In, AWS::BedrockAgentRuntime::FilterAttribute},
      {not_in, NotIn, AWS::BedrockAgentRuntime::FilterAttribute},
      {starts_with, StartsWith, AWS::BedrockAgentRuntime::FilterAttribute},
      {list_contains, ListContains, AWS::BedrockAgentRuntime::FilterAttribute},
      {string_contains, StringContains, AWS::BedrockAgentRuntime::FilterAttribute},
      {and_all, AndAll, ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type)},
      {or_all, OrAll, ::Array(AWS::BedrockAgentRuntime::RetrievalFilter::Type)},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::RetrievalFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::RetrievalFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::RetrievalFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::RetrievalFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::RetrievalFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Overrides for retrieval behavior.
  class RetrievalOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter to apply to the retrieval results.
    member filter : AWS::BedrockAgentRuntime::RetrievalFilter::Type, "filter", converter: AWS::BedrockAgentRuntime::RetrievalFilter

    # The maximum number of results to return.
    member max_number_of_results : ::Int32, "maxNumberOfResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filter="
      io << "[REDACTED]"
      io << ", max_number_of_results="
      @max_number_of_results.inspect(io)
      io << ">"
    end
  end

  # The Confluence data source location.
  class RetrievalResultConfluenceLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Confluence host URL for the data source location.
    member url : ::String, "url"

    define_shape_methods
  end

  # Contains information about a chunk of text from a data source in the
  # knowledge base. If the result is from a structured data source, the cell
  # in the database and the type of the value is also identified.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_ResponseSyntax)
  #   – in the `content` field
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `content` field
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `content` field
  class RetrievalResultContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of content in the retrieval result.
    member type_ : (AWS::BedrockAgentRuntime::RetrievalResultContentType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RetrievalResultContentType

    # The cited text from the data source.
    member text : ::String, "text", default: ""

    # A data URI with base64-encoded content from the data source. The URI
    # is in the following format: returned in the following format:
    # `data:image/jpeg;base64,${base64-encoded string}`.
    member byte_content : ::String, "byteContent"

    # Video segment information when the retrieval result contains video
    # content.
    member video : AWS::BedrockAgentRuntime::VideoSegment, "video"

    # Audio segment information when the retrieval result contains audio
    # content.
    member audio : AWS::BedrockAgentRuntime::AudioSegment, "audio"

    # Specifies information about the rows with the cells to return in
    # retrieval.
    member row : ::Array(AWS::BedrockAgentRuntime::RetrievalResultContentColumn), "row"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", text="
      io << "[REDACTED]"
      io << ", byte_content="
      io << "[REDACTED]"
      io << ", video="
      io << "[REDACTED]"
      io << ", audio="
      io << "[REDACTED]"
      io << ", row="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a column with a cell to return in retrieval.
  class RetrievalResultContentColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the column.
    member column_name : ::String, "columnName"

    # The value in the column.
    member column_value : ::String, "columnValue"

    # The data type of the value.
    member type_ : (AWS::BedrockAgentRuntime::RetrievalResultContentColumnType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RetrievalResultContentColumnType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " column_name="
      io << "[REDACTED]"
      io << ", column_value="
      io << "[REDACTED]"
      io << ", type_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RetrievalResultContentColumnType, RetrievalResultContentColumnType,
    {Blob, "BLOB", ""},
    {Boolean, "BOOLEAN", ""},
    {Double, "DOUBLE", ""},
    {Null, "NULL", ""},
    {Long, "LONG", ""},
    {String, "STRING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RetrievalResultContentType, RetrievalResultContentType,
    {Text, "TEXT", ""},
    {Image, "IMAGE", ""},
    {Row, "ROW", ""},
    {Audio, "AUDIO", ""},
    {Video, "VIDEO", ""},
  )

  # Contains information about the location of a document in a custom data
  # source.
  class RetrievalResultCustomDocumentLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the document.
    member id : ::String, "id"

    define_shape_methods
  end

  # The Google Drive location of a retrieval result.
  class RetrievalResultGoogleDriveLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Google Drive URL for the data source location.
    member url : ::String, "url"

    define_shape_methods
  end

  # The location of a result in Amazon Kendra.
  class RetrievalResultKendraDocumentLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The document's uri.
    member uri : ::String, "uri"

    define_shape_methods
  end

  # Contains information about the data source location.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_ResponseSyntax)
  #   – in the `location` field
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `location` field
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `location` field
  class RetrievalResultLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of data source location.
    member type_ : (AWS::BedrockAgentRuntime::RetrievalResultLocationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RetrievalResultLocationType, required: true

    # The S3 data source location.
    member s3_location : AWS::BedrockAgentRuntime::RetrievalResultS3Location, "s3Location"

    # The web URL/URLs data source location.
    member web_location : AWS::BedrockAgentRuntime::RetrievalResultWebLocation, "webLocation"

    # The Confluence data source location.
    member confluence_location : AWS::BedrockAgentRuntime::RetrievalResultConfluenceLocation, "confluenceLocation"

    # The Salesforce data source location.
    member salesforce_location : AWS::BedrockAgentRuntime::RetrievalResultSalesforceLocation, "salesforceLocation"

    # The SharePoint data source location.
    member share_point_location : AWS::BedrockAgentRuntime::RetrievalResultSharePointLocation, "sharePointLocation"

    # Specifies the location of a document in a custom data source.
    member custom_document_location : AWS::BedrockAgentRuntime::RetrievalResultCustomDocumentLocation, "customDocumentLocation"

    # The location of a document in Amazon Kendra.
    member kendra_document_location : AWS::BedrockAgentRuntime::RetrievalResultKendraDocumentLocation, "kendraDocumentLocation"

    # Specifies information about the SQL query used to retrieve the result.
    member sql_location : AWS::BedrockAgentRuntime::RetrievalResultSqlLocation, "sqlLocation"

    # The Microsoft OneDrive data source location.
    member one_drive_location : AWS::BedrockAgentRuntime::RetrievalResultOneDriveLocation, "oneDriveLocation"

    # The Google Drive data source location.
    member google_drive_location : AWS::BedrockAgentRuntime::RetrievalResultGoogleDriveLocation, "googleDriveLocation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      io << "[REDACTED]"
      io << ", s3_location="
      io << "[REDACTED]"
      io << ", web_location="
      io << "[REDACTED]"
      io << ", confluence_location="
      io << "[REDACTED]"
      io << ", salesforce_location="
      io << "[REDACTED]"
      io << ", share_point_location="
      io << "[REDACTED]"
      io << ", custom_document_location="
      io << "[REDACTED]"
      io << ", kendra_document_location="
      io << "[REDACTED]"
      io << ", sql_location="
      io << "[REDACTED]"
      io << ", one_drive_location="
      io << "[REDACTED]"
      io << ", google_drive_location="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RetrievalResultLocationType, RetrievalResultLocationType,
    {S3, "S3", ""},
    {Web, "WEB", ""},
    {Confluence, "CONFLUENCE", ""},
    {Salesforce, "SALESFORCE", ""},
    {Sharepoint, "SHAREPOINT", ""},
    {Custom, "CUSTOM", ""},
    {Kendra, "KENDRA", ""},
    {Sql, "SQL", ""},
    {Onedrive, "ONEDRIVE", ""},
    {Googledrive, "GOOGLEDRIVE", ""},
  )

  # The Microsoft OneDrive location of a retrieval result.
  class RetrievalResultOneDriveLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OneDrive URL for the data source location.
    member url : ::String, "url"

    define_shape_methods
  end

  # The S3 data source location.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_ResponseSyntax)
  #   – in the `s3Location` field
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `s3Location` field
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `s3Location` field
  class RetrievalResultS3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The S3 URI for the data source location.
    member uri : ::String, "uri"

    define_shape_methods
  end

  # The Salesforce data source location.
  class RetrievalResultSalesforceLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Salesforce host URL for the data source location.
    member url : ::String, "url"

    define_shape_methods
  end

  # The SharePoint data source location.
  class RetrievalResultSharePointLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SharePoint site URL for the data source location.
    member url : ::String, "url"

    define_shape_methods
  end

  # Contains information about the SQL query used to retrieve the result.
  class RetrievalResultSqlLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SQL query used to retrieve the result.
    member query : ::String, "query"

    define_shape_methods
  end

  # The web URL/URLs data source location.
  class RetrievalResultWebLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The web URL/URLs for the data source location.
    member url : ::String, "url"

    define_shape_methods
  end

  # Contains details about the resource being queried.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `retrieveAndGenerateConfiguration` field
  class RetrieveAndGenerateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource that contains your data for retrieving
    # information and generating responses.
    #
    # **Note:**
    #
    # If you choose to use `EXTERNAL_SOURCES`, then currently only Anthropic
    # Claude 3 Sonnet models for knowledge bases are supported.
    member type_ : (AWS::BedrockAgentRuntime::RetrieveAndGenerateType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::RetrieveAndGenerateType, required: true

    # Contains details about the knowledge base for retrieving information
    # and generating responses.
    member knowledge_base_configuration : AWS::BedrockAgentRuntime::KnowledgeBaseRetrieveAndGenerateConfiguration, "knowledgeBaseConfiguration"

    # The configuration for the external source wrapper object in the
    # `retrieveAndGenerate` function.
    member external_sources_configuration : AWS::BedrockAgentRuntime::ExternalSourcesRetrieveAndGenerateConfiguration, "externalSourcesConfiguration"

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

  # Contains the query made to the knowledge base.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `input` field
  class RetrieveAndGenerateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The query made to the knowledge base, in characters.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response generated from querying the knowledge base.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `output` field
  class RetrieveAndGenerateOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response generated from querying the knowledge base.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A retrieve and generate output event.
  class RetrieveAndGenerateOutputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A text response.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RetrieveAndGenerateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the session. When you first make a
    # `RetrieveAndGenerate` request, Amazon Bedrock automatically generates
    # this value. You must reuse this value for all subsequent requests in
    # the same conversational session. This value allows Amazon Bedrock to
    # maintain context and knowledge from previous interactions. You can't
    # explicitly set the `sessionId` yourself.
    member session_id : ::String, "sessionId"

    # **Required.**
    # Contains the query to be made to the knowledge base.
    member input : AWS::BedrockAgentRuntime::RetrieveAndGenerateInput, "input", required: true

    # Contains configurations for the knowledge base query and retrieval
    # process. For more information, see [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member retrieve_and_generate_configuration : AWS::BedrockAgentRuntime::RetrieveAndGenerateConfiguration, "retrieveAndGenerateConfiguration"

    # Contains details about the session with the knowledge base.
    member session_configuration : AWS::BedrockAgentRuntime::RetrieveAndGenerateSessionConfiguration, "sessionConfiguration"

    # Contains information about the user making the request. This is used
    # for access control filtering to ensure that retrieval results only
    # include documents the user is authorized to access.
    member user_context : AWS::BedrockAgentRuntime::UserContext, "userContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", retrieve_and_generate_configuration="
      io << "[REDACTED]"
      io << ", session_configuration="
      @session_configuration.inspect(io)
      io << ", user_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RetrieveAndGenerateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session. When you first make a
    # `RetrieveAndGenerate` request, Amazon Bedrock automatically generates
    # this value. You must reuse this value for all subsequent requests in
    # the same conversational session. This value allows Amazon Bedrock to
    # maintain context and knowledge from previous interactions. You can't
    # explicitly set the `sessionId` yourself.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # Contains the response generated from querying the knowledge base.
    member output : AWS::BedrockAgentRuntime::RetrieveAndGenerateOutput, "output", required: true

    # A list of segments of the generated response that are based on sources
    # in the knowledge base, alongside information about the sources.
    member citations : ::Array(AWS::BedrockAgentRuntime::Citation), "citations"

    # Specifies if there is a guardrail intervention in the response.
    member guardrail_action : (AWS::BedrockAgentRuntime::GuadrailAction | ::String), "guardrailAction", converter: AWS::BedrockAgentRuntime::Converters::GuadrailAction

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", output="
      io << "[REDACTED]"
      io << ", citations="
      io << "[REDACTED]"
      io << ", guardrail_action="
      @guardrail_action.inspect(io)
      io << ">"
    end
  end

  # Contains configuration about the session with the knowledge base.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   request](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_RequestSyntax)
  #   – in the `sessionConfiguration` field
  class RetrieveAndGenerateSessionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the KMS key encrypting the session.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    define_shape_methods
  end

  class RetrieveAndGenerateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the session. When you first make a
    # `RetrieveAndGenerate` request, Amazon Bedrock automatically generates
    # this value. You must reuse this value for all subsequent requests in
    # the same conversational session. This value allows Amazon Bedrock to
    # maintain context and knowledge from previous interactions. You can't
    # explicitly set the `sessionId` yourself.
    member session_id : ::String, "sessionId"

    # **Required.**
    # Contains the query to be made to the knowledge base.
    member input : AWS::BedrockAgentRuntime::RetrieveAndGenerateInput, "input", required: true

    # Contains configurations for the knowledge base query and retrieval
    # process. For more information, see [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member retrieve_and_generate_configuration : AWS::BedrockAgentRuntime::RetrieveAndGenerateConfiguration, "retrieveAndGenerateConfiguration"

    # Contains details about the session with the knowledge base.
    member session_configuration : AWS::BedrockAgentRuntime::RetrieveAndGenerateSessionConfiguration, "sessionConfiguration"

    # Contains information about the user making the request. This is used
    # for access control filtering to ensure that retrieval results only
    # include documents the user is authorized to access.
    member user_context : AWS::BedrockAgentRuntime::UserContext, "userContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", retrieve_and_generate_configuration="
      io << "[REDACTED]"
      io << ", session_configuration="
      @session_configuration.inspect(io)
      io << ", user_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RetrieveAndGenerateStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # A stream of events from the model.
    @[::JSON::Field(key: "stream", ignore: true)]
    @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type)? = nil
    define_field_accessors(stream, ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type))

    # **Required.**
    # The session ID.
    @[::JSON::Field(key: "sessionId", ignore_serialize: true)]
    @session_id : ::String? = nil
    define_field_accessors(session_id, ::String)

    def initialize(
      @stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type)? = nil,
      @session_id : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @session_id = "" if @session_id.nil?
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type)) : self
      result = new
      result.stream = event_stream
      result.session_id = AWS::Core::HttpField.from_header(response.headers["x-amzn-bedrock-knowledge-base-session-id"]?, ::String)
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stream="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ">"
    end
  end

  # A retrieve and generate stream response output.
  module RetrieveAndGenerateStreamResponseOutput
    module Readers
      define_variant_readers(
        {as_output, Variants::Output, AWS::BedrockAgentRuntime::RetrieveAndGenerateOutputEvent},
        {as_citation, Variants::Citation, AWS::BedrockAgentRuntime::CitationEvent},
        {as_guardrail, Variants::Guardrail, AWS::BedrockAgentRuntime::GuardrailEvent},
        {as_internal_server_exception, Variants::InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
        {as_validation_exception, Variants::ValidationException, AWS::BedrockAgentRuntime::ValidationException},
        {as_resource_not_found_exception, Variants::ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
        {as_service_quota_exceeded_exception, Variants::ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
        {as_throttling_exception, Variants::ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
        {as_access_denied_exception, Variants::AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
        {as_conflict_exception, Variants::ConflictException, AWS::BedrockAgentRuntime::ConflictException},
        {as_dependency_failed_exception, Variants::DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
        {as_bad_gateway_exception, Variants::BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An output event.
      class Output
        getter value : AWS::BedrockAgentRuntime::RetrieveAndGenerateOutputEvent

        def initialize(@value : AWS::BedrockAgentRuntime::RetrieveAndGenerateOutputEvent)
        end

        include Readers
        override_variant_reader(as_output, AWS::BedrockAgentRuntime::RetrieveAndGenerateOutputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::RetrieveAndGenerateOutputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A citation event.
      class Citation
        getter value : AWS::BedrockAgentRuntime::CitationEvent

        def initialize(@value : AWS::BedrockAgentRuntime::CitationEvent)
        end

        include Readers
        override_variant_reader(as_citation, AWS::BedrockAgentRuntime::CitationEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::CitationEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A guardrail event.
      class Guardrail
        getter value : AWS::BedrockAgentRuntime::GuardrailEvent

        def initialize(@value : AWS::BedrockAgentRuntime::GuardrailEvent)
        end

        include Readers
        override_variant_reader(as_guardrail, AWS::BedrockAgentRuntime::GuardrailEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::GuardrailEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An internal server error occurred. Retry your request.
      class InternalServerException
        getter value : AWS::BedrockAgentRuntime::InternalServerException

        def initialize(@value : AWS::BedrockAgentRuntime::InternalServerException)
        end

        include Readers
        override_variant_reader(as_internal_server_exception, AWS::BedrockAgentRuntime::InternalServerException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InternalServerException.new(pull))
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
        getter value : AWS::BedrockAgentRuntime::ValidationException

        def initialize(@value : AWS::BedrockAgentRuntime::ValidationException)
        end

        include Readers
        override_variant_reader(as_validation_exception, AWS::BedrockAgentRuntime::ValidationException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ValidationException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The specified resource ARN was not found. For troubleshooting this
      # error, see
      # [ResourceNotFound](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-resource-not-found)
      # in the Amazon Bedrock User Guide.
      class ResourceNotFoundException
        getter value : AWS::BedrockAgentRuntime::ResourceNotFoundException

        def initialize(@value : AWS::BedrockAgentRuntime::ResourceNotFoundException)
        end

        include Readers
        override_variant_reader(as_resource_not_found_exception, AWS::BedrockAgentRuntime::ResourceNotFoundException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ResourceNotFoundException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Your request exceeds the service quota for your account. You can view
      # your quotas at [Viewing service
      # quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/gs-request-quota.html).
      # You can resubmit your request later.
      class ServiceQuotaExceededException
        getter value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException

        def initialize(@value : AWS::BedrockAgentRuntime::ServiceQuotaExceededException)
        end

        include Readers
        override_variant_reader(as_service_quota_exceeded_exception, AWS::BedrockAgentRuntime::ServiceQuotaExceededException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ServiceQuotaExceededException.new(pull))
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
        getter value : AWS::BedrockAgentRuntime::ThrottlingException

        def initialize(@value : AWS::BedrockAgentRuntime::ThrottlingException)
        end

        include Readers
        override_variant_reader(as_throttling_exception, AWS::BedrockAgentRuntime::ThrottlingException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ThrottlingException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request is denied because you do not have sufficient permissions
      # to perform the requested action. For troubleshooting this error, see
      # [AccessDeniedException](https://docs.aws.amazon.com/bedrock/latest/userguide/troubleshooting-api-error-codes.html#ts-access-denied)
      # in the Amazon Bedrock User Guide.
      class AccessDeniedException
        getter value : AWS::BedrockAgentRuntime::AccessDeniedException

        def initialize(@value : AWS::BedrockAgentRuntime::AccessDeniedException)
        end

        include Readers
        override_variant_reader(as_access_denied_exception, AWS::BedrockAgentRuntime::AccessDeniedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::AccessDeniedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Error occurred because of a conflict while performing an operation.
      class ConflictException
        getter value : AWS::BedrockAgentRuntime::ConflictException

        def initialize(@value : AWS::BedrockAgentRuntime::ConflictException)
        end

        include Readers
        override_variant_reader(as_conflict_exception, AWS::BedrockAgentRuntime::ConflictException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ConflictException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request failed due to a dependency error.
      class DependencyFailedException
        getter value : AWS::BedrockAgentRuntime::DependencyFailedException

        def initialize(@value : AWS::BedrockAgentRuntime::DependencyFailedException)
        end

        include Readers
        override_variant_reader(as_dependency_failed_exception, AWS::BedrockAgentRuntime::DependencyFailedException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::DependencyFailedException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The request failed due to a bad gateway error.
      class BadGatewayException
        getter value : AWS::BedrockAgentRuntime::BadGatewayException

        def initialize(@value : AWS::BedrockAgentRuntime::BadGatewayException)
        end

        include Readers
        override_variant_reader(as_bad_gateway_exception, AWS::BedrockAgentRuntime::BadGatewayException)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::BadGatewayException.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Output | Variants::Citation | Variants::Guardrail | Variants::InternalServerException | Variants::ValidationException | Variants::ResourceNotFoundException | Variants::ServiceQuotaExceededException | Variants::ThrottlingException | Variants::AccessDeniedException | Variants::ConflictException | Variants::DependencyFailedException | Variants::BadGatewayException | Unknown

    define_variant_factories(
      {output, Output, AWS::BedrockAgentRuntime::RetrieveAndGenerateOutputEvent},
      {citation, Citation, AWS::BedrockAgentRuntime::CitationEvent},
      {guardrail, Guardrail, AWS::BedrockAgentRuntime::GuardrailEvent},
      {internal_server_exception, InternalServerException, AWS::BedrockAgentRuntime::InternalServerException},
      {validation_exception, ValidationException, AWS::BedrockAgentRuntime::ValidationException},
      {resource_not_found_exception, ResourceNotFoundException, AWS::BedrockAgentRuntime::ResourceNotFoundException},
      {service_quota_exceeded_exception, ServiceQuotaExceededException, AWS::BedrockAgentRuntime::ServiceQuotaExceededException},
      {throttling_exception, ThrottlingException, AWS::BedrockAgentRuntime::ThrottlingException},
      {access_denied_exception, AccessDeniedException, AWS::BedrockAgentRuntime::AccessDeniedException},
      {conflict_exception, ConflictException, AWS::BedrockAgentRuntime::ConflictException},
      {dependency_failed_exception, DependencyFailedException, AWS::BedrockAgentRuntime::DependencyFailedException},
      {bad_gateway_exception, BadGatewayException, AWS::BedrockAgentRuntime::BadGatewayException},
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
                 when "output"                        then Variants::Output.new(pull)
                 when "citation"                      then Variants::Citation.new(pull)
                 when "guardrail"                     then Variants::Guardrail.new(pull)
                 when "internalServerException"       then Variants::InternalServerException.new(pull)
                 when "validationException"           then Variants::ValidationException.new(pull)
                 when "resourceNotFoundException"     then Variants::ResourceNotFoundException.new(pull)
                 when "serviceQuotaExceededException" then Variants::ServiceQuotaExceededException.new(pull)
                 when "throttlingException"           then Variants::ThrottlingException.new(pull)
                 when "accessDeniedException"         then Variants::AccessDeniedException.new(pull)
                 when "conflictException"             then Variants::ConflictException.new(pull)
                 when "dependencyFailedException"     then Variants::DependencyFailedException.new(pull)
                 when "badGatewayException"           then Variants::BadGatewayException.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RetrieveAndGenerateStreamResponseOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RetrieveAndGenerateStreamResponseOutput",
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
              in Variants::Output                        then "output"
              in Variants::Citation                      then "citation"
              in Variants::Guardrail                     then "guardrail"
              in Variants::InternalServerException       then "internalServerException"
              in Variants::ValidationException           then "validationException"
              in Variants::ResourceNotFoundException     then "resourceNotFoundException"
              in Variants::ServiceQuotaExceededException then "serviceQuotaExceededException"
              in Variants::ThrottlingException           then "throttlingException"
              in Variants::AccessDeniedException         then "accessDeniedException"
              in Variants::ConflictException             then "conflictException"
              in Variants::DependencyFailedException     then "dependencyFailedException"
              in Variants::BadGatewayException           then "badGatewayException"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::RetrieveAndGenerateType, RetrieveAndGenerateType,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {ExternalSources, "EXTERNAL_SOURCES", ""},
  )

  class RetrieveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the knowledge base to query.
    member knowledge_base_id : ::String, "knowledgeBaseId", ignore_serialize: true, required: true, http: {location: :label, wire: "knowledgeBaseId"}

    # **Required.**
    # Contains the query to send the knowledge base.
    member retrieval_query : AWS::BedrockAgentRuntime::KnowledgeBaseQuery, "retrievalQuery", required: true

    # Contains configurations for the knowledge base query and retrieval
    # process. For more information, see [Query
    # configurations](https://docs.aws.amazon.com/bedrock/latest/userguide/kb-test-config.html).
    member retrieval_configuration : AWS::BedrockAgentRuntime::KnowledgeBaseRetrievalConfiguration, "retrievalConfiguration"

    # Guardrail settings.
    member guardrail_configuration : AWS::BedrockAgentRuntime::GuardrailConfiguration, "guardrailConfiguration"

    # If there are more results than can fit in the response, the response
    # returns a `nextToken`. Use this token in the `nextToken` field of
    # another request to retrieve the next batch of results.
    member next_token : ::String, "nextToken"

    # Contains information about the user making the request. This is used
    # for access control filtering to ensure that retrieval results only
    # include documents the user is authorized to access.
    member user_context : AWS::BedrockAgentRuntime::UserContext, "userContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " knowledge_base_id="
      @knowledge_base_id.inspect(io)
      io << ", retrieval_query="
      io << "[REDACTED]"
      io << ", retrieval_configuration="
      io << "[REDACTED]"
      io << ", guardrail_configuration="
      @guardrail_configuration.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", user_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RetrieveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of results from querying the knowledge base.
    member retrieval_results : ::Array(AWS::BedrockAgentRuntime::KnowledgeBaseRetrievalResult), "retrievalResults", required: true

    # Specifies if there is a guardrail intervention in the response.
    member guardrail_action : (AWS::BedrockAgentRuntime::GuadrailAction | ::String), "guardrailAction", converter: AWS::BedrockAgentRuntime::Converters::GuadrailAction

    # If there are more results than can fit in the response, the response
    # returns a `nextToken`. Use this token in the `nextToken` field of
    # another request to retrieve the next batch of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " retrieval_results="
      io << "[REDACTED]"
      io << ", guardrail_action="
      @guardrail_action.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains metadata about a source cited for the generated response.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `retrievedReferences` field
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `retrievedReferences` field
  class RetrievedReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the cited text from the data source.
    member content : AWS::BedrockAgentRuntime::RetrievalResultContent, "content"

    # Contains information about the location of the data source.
    member location : AWS::BedrockAgentRuntime::RetrievalResultLocation, "location"

    # Contains metadata attributes and their values for the file in the data
    # source. For more information, see [Metadata and
    # filtering](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-ds.html#kb-ds-metadata).
    member metadata : ::Hash(::String, ::AWS::Document), "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", location="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for a retriever, specified as a union of retriever types.
  module RetrieverConfiguration
    module Readers
      define_variant_readers(
        {as_knowledge_base, Variants::KnowledgeBase, AWS::BedrockAgentRuntime::KnowledgeBaseRetrieverConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for a knowledge base retriever.
      class KnowledgeBase
        getter value : AWS::BedrockAgentRuntime::KnowledgeBaseRetrieverConfiguration

        def initialize(@value : AWS::BedrockAgentRuntime::KnowledgeBaseRetrieverConfiguration)
        end

        include Readers
        override_variant_reader(as_knowledge_base, AWS::BedrockAgentRuntime::KnowledgeBaseRetrieverConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::KnowledgeBaseRetrieverConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KnowledgeBase | Unknown

    define_variant_factories(
      {knowledge_base, KnowledgeBase, AWS::BedrockAgentRuntime::KnowledgeBaseRetrieverConfiguration},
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
                 when "knowledgeBase" then Variants::KnowledgeBase.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RetrieverConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RetrieverConfiguration",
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
              in Variants::KnowledgeBase then "knowledgeBase"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::RetrieverConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::RetrieverConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::RetrieverConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::RetrieverConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::RetrieverConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information to return from the action group that the agent has
  # predicted to invoke.
  #
  # This data type is used in the following API operations:
  #
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  class ReturnControlPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain information about the parameters and
    # inputs that need to be sent into the API operation or function, based
    # on what the agent determines from its session with the user.
    member invocation_inputs : ::Array(AWS::BedrockAgentRuntime::InvocationInputMember::Type), "invocationInputs", converter: AWS::BedrockAgentRuntime::InvocationInputMember::JSONArrayConverter

    # The identifier of the action group invocation.
    member invocation_id : ::String, "invocationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_inputs="
      io << "[REDACTED]"
      io << ", invocation_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An action invocation result.
  class ReturnControlResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action's invocation ID.
    member invocation_id : ::String, "invocationId"

    # The action invocation result.
    member return_control_invocation_results : ::Array(AWS::BedrockAgentRuntime::InvocationResultMember::Type), "returnControlInvocationResults", converter: AWS::BedrockAgentRuntime::InvocationResultMember::JSONArrayConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invocation_id="
      @invocation_id.inspect(io)
      io << ", return_control_invocation_results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Invocation output from a routing classifier model.
  class RoutingClassifierModelInvocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The invocation's trace ID.
    member trace_id : ::String, "traceId"

    # The invocation's raw response.
    member raw_response : AWS::BedrockAgentRuntime::RawResponse, "rawResponse"

    # The invocation's metadata.
    member metadata : AWS::BedrockAgentRuntime::Metadata, "metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " trace_id="
      io << "[REDACTED]"
      io << ", raw_response="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A trace for a routing classifier.
  module RoutingClassifierTrace
    module Readers
      define_variant_readers(
        {as_invocation_input, Variants::InvocationInput, AWS::BedrockAgentRuntime::InvocationInput},
        {as_observation, Variants::Observation, AWS::BedrockAgentRuntime::Observation},
        {as_model_invocation_input, Variants::ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
        {as_model_invocation_output, Variants::ModelInvocationOutput, AWS::BedrockAgentRuntime::RoutingClassifierModelInvocationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The classifier's invocation input.
      class InvocationInput
        getter value : AWS::BedrockAgentRuntime::InvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::InvocationInput)
        end

        include Readers
        override_variant_reader(as_invocation_input, AWS::BedrockAgentRuntime::InvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::InvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The classifier's observation.
      class Observation
        getter value : AWS::BedrockAgentRuntime::Observation

        def initialize(@value : AWS::BedrockAgentRuntime::Observation)
        end

        include Readers
        override_variant_reader(as_observation, AWS::BedrockAgentRuntime::Observation)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::Observation.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The classifier's model invocation input.
      class ModelInvocationInput
        getter value : AWS::BedrockAgentRuntime::ModelInvocationInput

        def initialize(@value : AWS::BedrockAgentRuntime::ModelInvocationInput)
        end

        include Readers
        override_variant_reader(as_model_invocation_input, AWS::BedrockAgentRuntime::ModelInvocationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::ModelInvocationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The classifier's model invocation output.
      class ModelInvocationOutput
        getter value : AWS::BedrockAgentRuntime::RoutingClassifierModelInvocationOutput

        def initialize(@value : AWS::BedrockAgentRuntime::RoutingClassifierModelInvocationOutput)
        end

        include Readers
        override_variant_reader(as_model_invocation_output, AWS::BedrockAgentRuntime::RoutingClassifierModelInvocationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::RoutingClassifierModelInvocationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InvocationInput | Variants::Observation | Variants::ModelInvocationInput | Variants::ModelInvocationOutput | Unknown

    define_variant_factories(
      {invocation_input, InvocationInput, AWS::BedrockAgentRuntime::InvocationInput},
      {observation, Observation, AWS::BedrockAgentRuntime::Observation},
      {model_invocation_input, ModelInvocationInput, AWS::BedrockAgentRuntime::ModelInvocationInput},
      {model_invocation_output, ModelInvocationOutput, AWS::BedrockAgentRuntime::RoutingClassifierModelInvocationOutput},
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
                 when "invocationInput"       then Variants::InvocationInput.new(pull)
                 when "observation"           then Variants::Observation.new(pull)
                 when "modelInvocationInput"  then Variants::ModelInvocationInput.new(pull)
                 when "modelInvocationOutput" then Variants::ModelInvocationOutput.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RoutingClassifierTrace",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RoutingClassifierTrace",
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
              in Variants::InvocationInput       then "invocationInput"
              in Variants::Observation           then "observation"
              in Variants::ModelInvocationInput  then "modelInvocationInput"
              in Variants::ModelInvocationOutput then "modelInvocationOutput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::RoutingClassifierTrace::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::RoutingClassifierTrace.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::RoutingClassifierTrace.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::RoutingClassifierTrace.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::RoutingClassifierTrace.to_json(__v, json) } }
        end
      end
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

  # Information about the Amazon S3 bucket where the image is stored.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to the Amazon S3 bucket where the image is stored.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  # The unique wrapper object of the document from the S3 location.
  class S3ObjectDoc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The file location of the S3 wrapper object.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  # Contains details of the s3 object where the source file is located.
  class S3ObjectFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The uri of the s3 object.
    member uri : ::String, "uri", required: true

    define_shape_methods
  end

  # Represents a condition that was satisfied during a condition node
  # evaluation in a flow execution.
  #
  # **Note:**
  #
  # Flow executions is in preview release for Amazon Bedrock and is subject
  # to change.
  class SatisfiedCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the condition that was satisfied.
    member condition_name : ::String, "conditionName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " condition_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::SearchType, SearchType,
    {Hybrid, "HYBRID", ""},
    {Semantic, "SEMANTIC", ""},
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

  # Contains parameters that specify various attributes that persist across
  # a session or prompt. You can define session state attributes as
  # key-value pairs when writing a [Lambda
  # function](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-lambda.html)
  # for an action group or pass them when making an
  # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
  # request. Use session state attributes to control and provide
  # conversational context for your agent and to help customize your agent's
  # behavior. For more information, see [Control session
  # context](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html).
  class SessionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains attributes that persist across a session and the values of
    # those attributes. If `sessionAttributes` are passed to a supervisor
    # agent in [multi-agent
    # collaboration](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-multi-agent-collaboration.html),
    # it will be forwarded to all agent collaborators.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # Contains attributes that persist across a prompt and the values of
    # those attributes.
    #
    # - In orchestration prompt template, these attributes replace the
    #   $prompt_session_attributes$ placeholder variable. For more
    #   information, see [Prompt template placeholder
    #   variables](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-placeholders.html).
    # - In [multi-agent
    #   collaboration](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-multi-agent-collaboration.html),
    #   the `promptSessionAttributes` will only be used by supervisor agent
    #   when $prompt_session_attributes$ is present in prompt template.
    member prompt_session_attributes : ::Hash(::String, ::String), "promptSessionAttributes"

    # Contains information about the results from the action group
    # invocation. For more information, see [Return control to the agent
    # developer](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-returncontrol.html)
    # and [Control session
    # context](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html).
    #
    # **Note:**
    #
    # If you include this field, the `inputText` field will be ignored.
    member return_control_invocation_results : ::Array(AWS::BedrockAgentRuntime::InvocationResultMember::Type), "returnControlInvocationResults", converter: AWS::BedrockAgentRuntime::InvocationResultMember::JSONArrayConverter

    # The identifier of the invocation of an action. This value must match
    # the `invocationId` returned in the `InvokeAgent` response for the
    # action whose results are provided in the
    # `returnControlInvocationResults` field. For more information, see
    # [Return control to the agent
    # developer](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-returncontrol.html)
    # and [Control session
    # context](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-session-state.html).
    member invocation_id : ::String, "invocationId"

    # Contains information about the files used by code interpreter.
    member files : ::Array(AWS::BedrockAgentRuntime::InputFile), "files"

    # An array of configurations, each of which applies to a knowledge base
    # attached to the agent.
    member knowledge_base_configurations : ::Array(AWS::BedrockAgentRuntime::KnowledgeBaseConfiguration), "knowledgeBaseConfigurations"

    # The state's conversation history.
    member conversation_history : AWS::BedrockAgentRuntime::ConversationHistory, "conversationHistory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_attributes="
      @session_attributes.inspect(io)
      io << ", prompt_session_attributes="
      @prompt_session_attributes.inspect(io)
      io << ", return_control_invocation_results="
      io << "[REDACTED]"
      io << ", invocation_id="
      @invocation_id.inspect(io)
      io << ", files="
      io << "[REDACTED]"
      io << ", knowledge_base_configurations="
      io << "[REDACTED]"
      io << ", conversation_history="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::SessionStatus, SessionStatus,
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {Ended, "ENDED", ""},
  )

  # Contains details about a session. For more information about sessions,
  # see [Store and retrieve conversation history and context with Amazon
  # Bedrock
  # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The current status of the session.
    member session_status : (AWS::BedrockAgentRuntime::SessionStatus | ::String), "sessionStatus", converter: AWS::BedrockAgentRuntime::Converters::SessionStatus, required: true

    # **Required.**
    # The timestamp for when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the session was last modified.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::Source, Source,
    {ActionGroup, "ACTION_GROUP", ""},
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {Parser, "PARSER", ""},
  )

  # Contains information about where the text with a citation begins and
  # ends in the generated output.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `span` field
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `span` field
  class Span
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Where the text with a citation starts in the generated output.
    member start : ::Int32, "start"

    # Where the text with a citation ends in the generated output.
    member end_ : ::Int32, "end"

    define_shape_methods
  end

  class StartFlowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow to execute.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the flow alias to use for the flow execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowAliasIdentifier"}

    # The unique name for the flow execution. If you don't provide one, a
    # system-generated name is used.
    member flow_execution_name : ::String, "flowExecutionName"

    # **Required.**
    # The input data required for the flow execution. This must match the
    # input schema defined in the flow.
    member inputs : ::Array(AWS::BedrockAgentRuntime::FlowInput), "inputs", required: true

    # The performance settings for the foundation model used in the flow
    # execution.
    member model_performance_configuration : AWS::BedrockAgentRuntime::ModelPerformanceConfiguration, "modelPerformanceConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " flow_identifier="
      @flow_identifier.inspect(io)
      io << ", flow_alias_identifier="
      @flow_alias_identifier.inspect(io)
      io << ", flow_execution_name="
      @flow_execution_name.inspect(io)
      io << ", inputs="
      io << "[REDACTED]"
      io << ", model_performance_configuration="
      @model_performance_configuration.inspect(io)
      io << ">"
    end
  end

  class StartFlowExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that uniquely identifies the flow
    # execution.
    member execution_arn : ::String, "executionArn"

    define_shape_methods
  end

  class StopFlowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the flow.
    member flow_identifier : ::String, "flowIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowIdentifier"}

    # **Required.**
    # The unique identifier of the flow alias used for the execution.
    member flow_alias_identifier : ::String, "flowAliasIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "flowAliasIdentifier"}

    # **Required.**
    # The unique identifier of the flow execution to stop.
    member execution_identifier : ::String, "executionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "executionIdentifier"}

    define_shape_methods
  end

  class StopFlowExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated status of the flow execution after the stop request. This
    # will typically be ABORTED if the execution was successfully stopped.
    member status : (AWS::BedrockAgentRuntime::FlowExecutionStatus | ::String), "status", converter: AWS::BedrockAgentRuntime::Converters::FlowExecutionStatus, required: true

    # The Amazon Resource Name (ARN) that uniquely identifies the flow
    # execution that was stopped.
    member execution_arn : ::String, "executionArn"

    define_shape_methods
  end

  # Configurations for streaming.
  class StreamingConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to enable streaming for the final response. This is
    # set to `false` by default.
    member stream_final_response : ::Bool, "streamFinalResponse", default: false

    # The guardrail interval to apply as response is generated. By default,
    # the guardrail interval is set to 50 characters. If a larger interval
    # is specified, the response will be generated in larger chunks with
    # fewer `ApplyGuardrail` calls. The following examples show the response
    # generated for *Hello, I am an agent* input string.
    #
    # **Example response in chunks: Interval set to 3 characters**
    #
    # `'Hel', 'lo, ','I am', ' an', ' Age', 'nt'`
    #
    # Each chunk has at least 3 characters except for the last chunk
    #
    # **Example response in chunks: Interval set to 20 or more characters**
    #
    # `Hello, I am an Agent`
    member apply_guardrail_interval : ::Int32, "applyGuardrailInterval"

    define_shape_methods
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

  # Configuration settings for text generation using a language model via
  # the RetrieveAndGenerate operation. Includes parameters like temperature,
  # top-p, maximum token count, and stop sequences.
  #
  # **Note:**
  #
  # The valid range of `maxTokens` depends on the accepted values for your
  # chosen model's inference parameters. To see the inference parameters for
  # your model, see [Inference parameters for foundation
  # models.](https://docs.aws.amazon.com/bedrock/latest/userguide/model-parameters.html)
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
    # described here are arbitary values, for actual values consult the
    # limits defined by your specific model.
    member max_tokens : ::Int32, "maxTokens"

    # A list of sequences of characters that, if generated, will cause the
    # model to stop generating further tokens. Do not use a minimum length
    # of 1 or a maximum length of 1000. The limit values described here are
    # arbitary values, for actual values consult the limits defined by your
    # specific model.
    member stop_sequences : ::Array(::String), "stopSequences"

    define_shape_methods
  end

  # Contains information about the text prompt to optimize.
  class TextPrompt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text in the text prompt to optimize.
    member text : ::String, "text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the part of the generated text that contains a citation,
  # alongside where it begins and ends.
  #
  # This data type is used in the following API operations:
  #
  # - [RetrieveAndGenerate
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_RetrieveAndGenerate.html#API_agent-runtime_RetrieveAndGenerate_ResponseSyntax)
  #   – in the `textResponsePart` field
  # - [InvokeAgent
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html#API_agent-runtime_InvokeAgent_ResponseSyntax)
  #   – in the `textResponsePart` field
  class TextResponsePart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The part of the generated text that contains a citation.
    member text : ::String, "text"

    # Contains information about where the text with a citation begins and
    # ends in the generated output.
    member span : AWS::BedrockAgentRuntime::Span, "span"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", span="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations for transforming text to SQL.
  class TextToSqlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource to use in transformation.
    member type_ : (AWS::BedrockAgentRuntime::TextToSqlConfigurationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::TextToSqlConfigurationType, required: true

    # Specifies configurations for a knowledge base to use in
    # transformation.
    member knowledge_base_configuration : AWS::BedrockAgentRuntime::TextToSqlKnowledgeBaseConfiguration, "knowledgeBaseConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::TextToSqlConfigurationType, TextToSqlConfigurationType,
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
  )

  # Contains configurations for a knowledge base to use in transformation.
  class TextToSqlKnowledgeBaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the knowledge base
    member knowledge_base_arn : ::String, "knowledgeBaseArn", required: true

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

  # Contains one part of the agent's reasoning process and results from
  # calling API actions and querying knowledge bases. You can use the trace to
  # understand how the agent arrived at the response it provided the customer.
  # For more information, see [Trace
  # enablement](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-test.html#trace-enablement).
  module Trace
    module Readers
      define_variant_readers(
        {as_guardrail_trace, Variants::GuardrailTrace, AWS::BedrockAgentRuntime::GuardrailTrace},
        {as_pre_processing_trace, Variants::PreProcessingTrace, AWS::BedrockAgentRuntime::PreProcessingTrace::Type},
        {as_orchestration_trace, Variants::OrchestrationTrace, AWS::BedrockAgentRuntime::OrchestrationTrace::Type},
        {as_post_processing_trace, Variants::PostProcessingTrace, AWS::BedrockAgentRuntime::PostProcessingTrace::Type},
        {as_routing_classifier_trace, Variants::RoutingClassifierTrace, AWS::BedrockAgentRuntime::RoutingClassifierTrace::Type},
        {as_failure_trace, Variants::FailureTrace, AWS::BedrockAgentRuntime::FailureTrace},
        {as_custom_orchestration_trace, Variants::CustomOrchestrationTrace, AWS::BedrockAgentRuntime::CustomOrchestrationTrace},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The trace details for a trace defined in the Guardrail filter.
      class GuardrailTrace
        getter value : AWS::BedrockAgentRuntime::GuardrailTrace

        def initialize(@value : AWS::BedrockAgentRuntime::GuardrailTrace)
        end

        include Readers
        override_variant_reader(as_guardrail_trace, AWS::BedrockAgentRuntime::GuardrailTrace)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::GuardrailTrace.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the pre-processing step, in which the agent
      # contextualizes and categorizes user inputs.
      class PreProcessingTrace
        getter value : AWS::BedrockAgentRuntime::PreProcessingTrace::Type

        def initialize(@value : AWS::BedrockAgentRuntime::PreProcessingTrace::Type)
        end

        include Readers
        override_variant_reader(as_pre_processing_trace, AWS::BedrockAgentRuntime::PreProcessingTrace::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::PreProcessingTrace.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::PreProcessingTrace.to_json(value, json)
        end
      end

      # Details about the orchestration step, in which the agent determines
      # the order in which actions are executed and which knowledge bases are
      # retrieved.
      class OrchestrationTrace
        getter value : AWS::BedrockAgentRuntime::OrchestrationTrace::Type

        def initialize(@value : AWS::BedrockAgentRuntime::OrchestrationTrace::Type)
        end

        include Readers
        override_variant_reader(as_orchestration_trace, AWS::BedrockAgentRuntime::OrchestrationTrace::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::OrchestrationTrace.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::OrchestrationTrace.to_json(value, json)
        end
      end

      # Details about the post-processing step, in which the agent shapes the
      # response..
      class PostProcessingTrace
        getter value : AWS::BedrockAgentRuntime::PostProcessingTrace::Type

        def initialize(@value : AWS::BedrockAgentRuntime::PostProcessingTrace::Type)
        end

        include Readers
        override_variant_reader(as_post_processing_trace, AWS::BedrockAgentRuntime::PostProcessingTrace::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::PostProcessingTrace.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::PostProcessingTrace.to_json(value, json)
        end
      end

      # A routing classifier's trace.
      class RoutingClassifierTrace
        getter value : AWS::BedrockAgentRuntime::RoutingClassifierTrace::Type

        def initialize(@value : AWS::BedrockAgentRuntime::RoutingClassifierTrace::Type)
        end

        include Readers
        override_variant_reader(as_routing_classifier_trace, AWS::BedrockAgentRuntime::RoutingClassifierTrace::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::RoutingClassifierTrace.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::BedrockAgentRuntime::RoutingClassifierTrace.to_json(value, json)
        end
      end

      # Contains information about the failure of the interaction.
      class FailureTrace
        getter value : AWS::BedrockAgentRuntime::FailureTrace

        def initialize(@value : AWS::BedrockAgentRuntime::FailureTrace)
        end

        include Readers
        override_variant_reader(as_failure_trace, AWS::BedrockAgentRuntime::FailureTrace)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::FailureTrace.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about the custom orchestration step in which the agent
      # determines the order in which actions are executed.
      class CustomOrchestrationTrace
        getter value : AWS::BedrockAgentRuntime::CustomOrchestrationTrace

        def initialize(@value : AWS::BedrockAgentRuntime::CustomOrchestrationTrace)
        end

        include Readers
        override_variant_reader(as_custom_orchestration_trace, AWS::BedrockAgentRuntime::CustomOrchestrationTrace)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BedrockAgentRuntime::CustomOrchestrationTrace.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GuardrailTrace | Variants::PreProcessingTrace | Variants::OrchestrationTrace | Variants::PostProcessingTrace | Variants::RoutingClassifierTrace | Variants::FailureTrace | Variants::CustomOrchestrationTrace | Unknown

    define_variant_factories(
      {guardrail_trace, GuardrailTrace, AWS::BedrockAgentRuntime::GuardrailTrace},
      {pre_processing_trace, PreProcessingTrace, AWS::BedrockAgentRuntime::PreProcessingTrace::Type},
      {orchestration_trace, OrchestrationTrace, AWS::BedrockAgentRuntime::OrchestrationTrace::Type},
      {post_processing_trace, PostProcessingTrace, AWS::BedrockAgentRuntime::PostProcessingTrace::Type},
      {routing_classifier_trace, RoutingClassifierTrace, AWS::BedrockAgentRuntime::RoutingClassifierTrace::Type},
      {failure_trace, FailureTrace, AWS::BedrockAgentRuntime::FailureTrace},
      {custom_orchestration_trace, CustomOrchestrationTrace, AWS::BedrockAgentRuntime::CustomOrchestrationTrace},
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
                 when "guardrailTrace"           then Variants::GuardrailTrace.new(pull)
                 when "preProcessingTrace"       then Variants::PreProcessingTrace.new(pull)
                 when "orchestrationTrace"       then Variants::OrchestrationTrace.new(pull)
                 when "postProcessingTrace"      then Variants::PostProcessingTrace.new(pull)
                 when "routingClassifierTrace"   then Variants::RoutingClassifierTrace.new(pull)
                 when "failureTrace"             then Variants::FailureTrace.new(pull)
                 when "customOrchestrationTrace" then Variants::CustomOrchestrationTrace.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Trace",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Trace",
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
              in Variants::GuardrailTrace           then "guardrailTrace"
              in Variants::PreProcessingTrace       then "preProcessingTrace"
              in Variants::OrchestrationTrace       then "orchestrationTrace"
              in Variants::PostProcessingTrace      then "postProcessingTrace"
              in Variants::RoutingClassifierTrace   then "routingClassifierTrace"
              in Variants::FailureTrace             then "failureTrace"
              in Variants::CustomOrchestrationTrace then "customOrchestrationTrace"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::Trace::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::Trace.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::Trace.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::Trace.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::Trace.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains trace elements for flow execution tracking.
  module TraceElements
    module Readers
      define_variant_readers(
        {as_agent_traces, Variants::AgentTraces, ::Array(AWS::BedrockAgentRuntime::TracePart)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Agent trace information for the flow execution.
      class AgentTraces
        getter value : ::Array(AWS::BedrockAgentRuntime::TracePart)

        def initialize(@value : ::Array(AWS::BedrockAgentRuntime::TracePart))
        end

        include Readers
        override_variant_reader(as_agent_traces, ::Array(AWS::BedrockAgentRuntime::TracePart))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::BedrockAgentRuntime::TracePart
          pull.read_array { arr << AWS::BedrockAgentRuntime::TracePart.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AgentTraces | Unknown

    define_variant_factories(
      {agent_traces, AgentTraces, ::Array(AWS::BedrockAgentRuntime::TracePart)},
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
                 when "agentTraces" then Variants::AgentTraces.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TraceElements",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TraceElements",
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
              in Variants::AgentTraces then "agentTraces"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BedrockAgentRuntime::TraceElements::Unknown"))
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
        pull.read_array { arr << ::AWS::BedrockAgentRuntime::TraceElements.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BedrockAgentRuntime::TraceElements.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BedrockAgentRuntime::TraceElements.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BedrockAgentRuntime::TraceElements.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the agent and session, alongside the agent's
  # reasoning process and results from calling API actions and querying
  # knowledge bases and metadata about the trace. You can use the trace to
  # understand how the agent arrived at the response it provided the
  # customer. For more information, see [Trace
  # enablement](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-test.html#trace-enablement).
  class TracePart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the session with the agent.
    member session_id : ::String, "sessionId"

    # Contains one part of the agent's reasoning process and results from
    # calling API actions and querying knowledge bases. You can use the
    # trace to understand how the agent arrived at the response it provided
    # the customer. For more information, see [Trace
    # enablement](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-test.html#trace-enablement).
    member trace : AWS::BedrockAgentRuntime::Trace::Type, "trace", converter: AWS::BedrockAgentRuntime::Trace

    # The part's caller chain.
    member caller_chain : ::Array(AWS::BedrockAgentRuntime::Caller::Type), "callerChain", converter: AWS::BedrockAgentRuntime::Caller::JSONArrayConverter

    # The time of the trace.
    member event_time : ::Time, "eventTime", converter: AWS::JSON::DateTimeStringConverter

    # The part's collaborator name.
    member collaborator_name : ::String, "collaboratorName"

    # The unique identifier of the agent.
    member agent_id : ::String, "agentId"

    # The unique identifier of the alias of the agent.
    member agent_alias_id : ::String, "agentAliasId"

    # The version of the agent.
    member agent_version : ::String, "agentVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      io << "[REDACTED]"
      io << ", trace="
      io << "[REDACTED]"
      io << ", caller_chain="
      io << "[REDACTED]"
      io << ", event_time="
      io << "[REDACTED]"
      io << ", collaborator_name="
      io << "[REDACTED]"
      io << ", agent_id="
      io << "[REDACTED]"
      io << ", agent_alias_id="
      io << "[REDACTED]"
      io << ", agent_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configurations for transforming the natural language query into
  # SQL.
  class TransformationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mode of the transformation.
    member mode : (AWS::BedrockAgentRuntime::QueryTransformationMode | ::String), "mode", converter: AWS::BedrockAgentRuntime::Converters::QueryTransformationMode, required: true

    # Specifies configurations for transforming text to SQL.
    member text_to_sql_configuration : AWS::BedrockAgentRuntime::TextToSqlConfiguration, "textToSqlConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::Type, Type,
    {ActionGroup, "ACTION_GROUP", ""},
    {AgentCollaborator, "AGENT_COLLABORATOR", ""},
    {KnowledgeBase, "KNOWLEDGE_BASE", ""},
    {Finish, "FINISH", ""},
    {AskUser, "ASK_USER", ""},
    {Reprompt, "REPROMPT", ""},
  )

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

  class UpdateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of key-value pairs containing attributes to be persisted across
    # the session. For example the user's ID, their language preference, and
    # the type of device they are using.
    member session_metadata : ::Hash(::String, ::String), "sessionMetadata"

    # **Required.**
    # The unique identifier of the session to modify. You can specify either
    # the session's `sessionId` or its Amazon Resource Name (ARN).
    member session_identifier : ::String, "sessionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionIdentifier"}

    define_shape_methods
  end

  class UpdateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session you updated.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the session that was updated.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The status of the session you updated.
    member session_status : (AWS::BedrockAgentRuntime::SessionStatus | ::String), "sessionStatus", converter: AWS::BedrockAgentRuntime::Converters::SessionStatus, required: true

    # **Required.**
    # The timestamp for when the session was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp for when the session was last modified.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains information of the usage of the foundation model.
  class Usage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the input tokens from the foundation model
    # usage.
    member input_tokens : ::Int32, "inputTokens"

    # Contains information about the output tokens from the foundation model
    # usage.
    member output_tokens : ::Int32, "outputTokens"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input_tokens="
      io << "[REDACTED]"
      io << ", output_tokens="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about the user making the request. Use this to pass
  # user identity information for access control filtering, so that
  # retrieval results only include documents the user is authorized to
  # access.
  class UserContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the user making the retrieval request.
    member user_id : ::String, "userId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      io << "[REDACTED]"
      io << ">"
    end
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

  # Contains configurations for reranking with an Amazon Bedrock reranker
  # model.
  class VectorSearchBedrockRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains configurations for the reranker model.
    member model_configuration : AWS::BedrockAgentRuntime::VectorSearchBedrockRerankingModelConfiguration, "modelConfiguration", required: true

    # The number of results to return after reranking.
    member number_of_reranked_results : ::Int32, "numberOfRerankedResults"

    # Contains configurations for the metadata to use in reranking.
    member metadata_configuration : AWS::BedrockAgentRuntime::MetadataConfigurationForReranking, "metadataConfiguration"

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

  # Contains configurations for an Amazon Bedrock reranker model.
  class VectorSearchBedrockRerankingModelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the reranker model to use.
    member model_arn : ::String, "modelArn", required: true

    # A JSON object whose keys are request fields for the model and whose
    # values are values for those fields.
    member additional_model_request_fields : ::Hash(::String, ::AWS::Document), "additionalModelRequestFields"

    define_shape_methods
  end

  # Contains configurations for reranking the retrieved results.
  class VectorSearchRerankingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of reranker model.
    member type_ : (AWS::BedrockAgentRuntime::VectorSearchRerankingConfigurationType | ::String), "type", converter: AWS::BedrockAgentRuntime::Converters::VectorSearchRerankingConfigurationType, required: true

    # Contains configurations for an Amazon Bedrock reranker model.
    member bedrock_reranking_configuration : AWS::BedrockAgentRuntime::VectorSearchBedrockRerankingConfiguration, "bedrockRerankingConfiguration"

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

  ::AWS::Core.define_aws_enum(::AWS::BedrockAgentRuntime::VectorSearchRerankingConfigurationType, VectorSearchRerankingConfigurationType,
    {BedrockRerankingModel, "BEDROCK_RERANKING_MODEL", ""},
  )

  # Contains information about a video segment retrieved from a knowledge
  # base, including its location and summary.
  #
  # This data type is used in the following API operations:
  #
  # - [Retrieve
  #   response](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html#API_agent-runtime_Retrieve_ResponseSyntax)
  #   – in the `video` field
  class VideoSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 URI where this specific video segment is stored in the
    # multimodal storage destination.
    member s3_uri : ::String, "s3Uri", required: true

    # A text summary describing the content of the video segment.
    member summary : ::String, "summary"

    define_shape_methods
  end
end
