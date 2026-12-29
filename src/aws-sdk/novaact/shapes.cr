require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::NovaAct
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # You don't have sufficient permissions to perform this action. Verify
    # your IAM permissions and try again.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Error information when an act fails to execute successfully.
  class ActError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A human-readable description of the error that occurred.
    member message : ::String, "message", required: true

    # The type or category of error that occurred.
    member type_ : ::String, "type"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::ActStatus, ActStatus,
    {Running, "RUNNING", ""},
    {PendingClientAction, "PENDING_CLIENT_ACTION", ""},
    {PendingHumanAction, "PENDING_HUMAN_ACTION", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Summary information about an act, including its status and execution
  # timing.
  class ActSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the workflow run containing this act.
    member workflow_run_id : ::String, "workflowRunId", required: true

    # **Required.**
    # The unique identifier of the session containing this act.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The unique identifier of the act.
    member act_id : ::String, "actId", required: true

    # **Required.**
    # The current execution status of the act.
    member status : (AWS::NovaAct::ActStatus | ::String), "status", converter: AWS::NovaAct::Converters::ActStatus, required: true

    # **Required.**
    # The timestamp when the act started execution.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the act completed execution, if applicable.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The location where trace information for this act is stored.
    member trace_location : AWS::NovaAct::TraceLocation, "traceLocation"

    define_shape_methods
  end

  # A request for the client to execute a specific tool with given
  # parameters.
  class Call
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for this tool call, used to match results back to
    # requests.
    member call_id : ::String, "callId", required: true

    # **Required.**
    # The input parameters for the tool call, formatted according to the
    # tool's schema.
    member input : ::AWS::Document, "input", required: true

    # **Required.**
    # The name of the tool to invoke, following the pattern
    # 'tool.{toolName}' or 'browser.{browserAction}'.
    member name : ::String, "name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " call_id="
      @call_id.inspect(io)
      io << ", input="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # The result returned from executing a tool call.
  class CallResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content returned by the tool execution, which can include text or
    # other media types.
    member content : ::Array(AWS::NovaAct::CallResultContent::Type), "content", converter: AWS::NovaAct::CallResultContent::JSONArrayConverter, required: true

    # The identifier of the tool call that this result corresponds to.
    member call_id : ::String, "callId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", call_id="
      @call_id.inspect(io)
      io << ">"
    end
  end

  # Content returned from a tool call execution.
  module CallResultContent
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
      # Text content returned from the tool execution.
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
            "CallResultContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CallResultContent",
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NovaAct::CallResultContent::Unknown"))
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
        pull.read_array { arr << ::AWS::NovaAct::CallResultContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NovaAct::CallResultContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NovaAct::CallResultContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NovaAct::CallResultContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about the client making API requests, used for compatibility
  # checking.
  class ClientInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The compatibility version of the client, used to ensure API
    # compatibility.
    member compatibility_version : ::Int32, "compatibilityVersion", required: true

    # The version of the SDK being used by the client.
    member sdk_version : ::String, "sdkVersion"

    define_shape_methods
  end

  # Information about client compatibility and supported model versions.
  class CompatibilityInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The client compatibility version that was requested.
    member client_compatibility_version : ::Int32, "clientCompatibilityVersion", required: true

    # **Required.**
    # A list of model IDs that are supported for the client compatibility
    # version.
    member supported_model_ids : ::Array(::String), "supportedModelIds", required: true

    # Additional information about compatibility requirements or
    # recommendations.
    member message : ::String, "message"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested operation conflicts with the current state of the
    # resource.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that caused the conflict.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that caused the conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateActRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the session.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run containing the session.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    # **Required.**
    # The unique identifier of the session to create the act in.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The task description that defines what the act should accomplish.
    member task : ::String, "task", required: true

    # A list of tool specifications that the act can invoke to complete its
    # task.
    member tool_specs : ::Array(AWS::NovaAct::ToolSpec), "toolSpecs"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_definition_name="
      @workflow_definition_name.inspect(io)
      io << ", workflow_run_id="
      @workflow_run_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", task="
      io << "[REDACTED]"
      io << ", tool_specs="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateActResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the created act.
    member act_id : ::String, "actId", required: true

    # **Required.**
    # The initial status of the act after creation.
    member status : (AWS::NovaAct::ActStatus | ::String), "status", converter: AWS::NovaAct::Converters::ActStatus, required: true

    define_shape_methods
  end

  class CreateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the workflow run.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run to create the session in.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the created session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  class CreateWorkflowDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition. Must be unique within your
    # account and region.
    member name : ::String, "name", required: true

    # An optional description of the workflow definition's purpose and
    # functionality.
    member description : ::String, "description"

    # Configuration for exporting workflow execution data to Amazon Simple
    # Storage Service.
    member export_config : AWS::NovaAct::WorkflowExportConfig, "exportConfig"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", export_config="
      @export_config.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateWorkflowDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the workflow definition after creation.
    member status : (AWS::NovaAct::WorkflowDefinitionStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowDefinitionStatus, required: true

    define_shape_methods
  end

  class CreateWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition to execute.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The ID of the AI model to use for workflow execution.
    member model_id : ::String, "modelId", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # The CloudWatch log group name for storing workflow execution logs.
    member log_group_name : ::String, "logGroupName"

    # **Required.**
    # Information about the client making the request, including
    # compatibility version and SDK version.
    member client_info : AWS::NovaAct::ClientInfo, "clientInfo", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the created workflow run.
    member workflow_run_id : ::String, "workflowRunId", required: true

    # **Required.**
    # The initial status of the workflow run after creation.
    member status : (AWS::NovaAct::WorkflowRunStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowRunStatus, required: true

    define_shape_methods
  end

  class DeleteWorkflowDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition to delete.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    define_shape_methods
  end

  class DeleteWorkflowDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the workflow definition after deletion request.
    member status : (AWS::NovaAct::WorkflowDefinitionStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowDefinitionStatus, required: true

    define_shape_methods
  end

  class DeleteWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the workflow run.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run to delete.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    define_shape_methods
  end

  class DeleteWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the workflow run after deletion request.
    member status : (AWS::NovaAct::WorkflowRunStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowRunStatus, required: true

    define_shape_methods
  end

  class GetWorkflowDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition to retrieve.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    define_shape_methods
  end

  class GetWorkflowDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the workflow definition.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow definition.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The timestamp when the workflow definition was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the workflow definition.
    member status : (AWS::NovaAct::WorkflowDefinitionStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowDefinitionStatus, required: true

    # The description of the workflow definition.
    member description : ::String, "description"

    # The export configuration for the workflow definition.
    member export_config : AWS::NovaAct::WorkflowExportConfig, "exportConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", export_config="
      @export_config.inspect(io)
      io << ">"
    end
  end

  class GetWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the workflow run.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run to retrieve.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    define_shape_methods
  end

  class GetWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow run.
    member workflow_run_arn : ::String, "workflowRunArn", required: true

    # **Required.**
    # The unique identifier of the workflow run.
    member workflow_run_id : ::String, "workflowRunId", required: true

    # **Required.**
    # The current execution status of the workflow run.
    member status : (AWS::NovaAct::WorkflowRunStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowRunStatus, required: true

    # **Required.**
    # The timestamp when the workflow run started execution.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the AI model being used for this workflow run.
    member model_id : ::String, "modelId", required: true

    # The timestamp when the workflow run completed execution, if
    # applicable.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The CloudWatch log group name for this workflow run's logs.
    member log_group_name : ::String, "logGroupName"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The service encountered an internal error. Try again later.
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    # The reason for the internal server error.
    member reason : (AWS::NovaAct::InternalServerExceptionReason | ::String), "reason", converter: AWS::NovaAct::Converters::InternalServerExceptionReason

    define_shape_methods
  end

  # An internal server error occurred. Please try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::InternalServerExceptionReason, InternalServerExceptionReason,
    {InvalidModelGeneration, "InvalidModelGeneration", ""},
    {TokenLimitExceeded, "RequestTokenLimitExceeded", ""},
  )

  class InvokeActStepRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the act.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run containing the act.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    # **Required.**
    # The unique identifier of the session containing the act.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The unique identifier of the act to invoke the next step for.
    member act_id : ::String, "actId", ignore_serialize: true, required: true, http: {location: :label, wire: "actId"}

    # **Required.**
    # The results from previous tool calls that the act requested.
    member call_results : ::Array(AWS::NovaAct::CallResult), "callResults", required: true

    # The identifier of the previous step, used for tracking execution flow.
    member previous_step_id : ::String, "previousStepId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_definition_name="
      @workflow_definition_name.inspect(io)
      io << ", workflow_run_id="
      @workflow_run_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", act_id="
      @act_id.inspect(io)
      io << ", call_results="
      io << "[REDACTED]"
      io << ", previous_step_id="
      @previous_step_id.inspect(io)
      io << ">"
    end
  end

  class InvokeActStepResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tool calls that the act wants to execute in this step.
    member calls : ::Array(AWS::NovaAct::Call), "calls", required: true

    # **Required.**
    # The unique identifier for this execution step.
    member step_id : ::String, "stepId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calls="
      io << "[REDACTED]"
      io << ", step_id="
      @step_id.inspect(io)
      io << ">"
    end
  end

  class ListActsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the session.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # The unique identifier of the workflow run containing the session.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, http: {location: :query, wire: "workflowRunId"}

    # The unique identifier of the session to list acts for.
    member session_id : ::String, "sessionId", ignore_serialize: true, http: {location: :query, wire: "sessionId"}

    # The maximum number of acts to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for retrieving the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The sort order for the returned acts (ascending or descending).
    member sort_order : (AWS::NovaAct::SortOrder | ::String), "sortOrder", converter: AWS::NovaAct::Converters::SortOrder

    define_shape_methods
  end

  class ListActsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information for acts in the session.
    member act_summaries : ::Array(AWS::NovaAct::ActSummary), "actSummaries", required: true

    # The token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The client compatibility version to filter models by compatibility.
    member client_compatibility_version : ::Int32, "clientCompatibilityVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "clientCompatibilityVersion"}

    define_shape_methods
  end

  class ListModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of available AI models with their status and compatibility
    # information.
    member model_summaries : ::Array(AWS::NovaAct::ModelSummary), "modelSummaries", required: true

    # **Required.**
    # A list of model aliases that provide stable references to model
    # versions.
    member model_aliases : ::Array(AWS::NovaAct::ModelAlias), "modelAliases", required: true

    # **Required.**
    # Information about client compatibility and supported models.
    member compatibility_information : AWS::NovaAct::CompatibilityInformation, "compatibilityInformation", required: true

    define_shape_methods
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the workflow run.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run to list sessions for.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    # The maximum number of sessions to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for retrieving the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The sort order for the returned sessions (ascending or descending).
    member sort_order : (AWS::NovaAct::SortOrder | ::String), "sortOrder", converter: AWS::NovaAct::Converters::SortOrder

    define_shape_methods
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information for sessions in the workflow run.
    member session_summaries : ::Array(AWS::NovaAct::SessionSummary), "sessionSummaries", required: true

    # The token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of workflow definitions to return in a single
    # response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for retrieving the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The sort order for the returned workflow definitions (ascending or
    # descending).
    member sort_order : (AWS::NovaAct::SortOrder | ::String), "sortOrder", converter: AWS::NovaAct::Converters::SortOrder

    define_shape_methods
  end

  class ListWorkflowDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information for workflow definitions.
    member workflow_definition_summaries : ::Array(AWS::NovaAct::WorkflowDefinitionSummary), "workflowDefinitionSummaries", required: true

    # The token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition to list workflow runs for.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # The maximum number of workflow runs to return in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for retrieving the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The sort order for the returned workflow runs (ascending or
    # descending).
    member sort_order : (AWS::NovaAct::SortOrder | ::String), "sortOrder", converter: AWS::NovaAct::Converters::SortOrder

    define_shape_methods
  end

  class ListWorkflowRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of summary information for workflow runs.
    member workflow_run_summaries : ::Array(AWS::NovaAct::WorkflowRunSummary), "workflowRunSummaries", required: true

    # The token for retrieving the next page of results, if available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # An alias that provides a stable reference to a model version.
  class ModelAlias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the model alias.
    member alias_name : ::String, "aliasName", required: true

    # **Required.**
    # The model ID that this alias currently points to.
    member latest_model_id : ::String, "latestModelId", required: true

    # The resolved model ID after alias resolution.
    member resolved_model_id : ::String, "resolvedModelId"

    define_shape_methods
  end

  # Lifecycle information for an AI model.
  class ModelLifecycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current lifecycle status of the model.
    member status : (AWS::NovaAct::ModelStatus | ::String), "status", converter: AWS::NovaAct::Converters::ModelStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::ModelStatus, ModelStatus,
    {Active, "ACTIVE", ""},
    {Legacy, "LEGACY", ""},
    {Deprecated, "DEPRECATED", ""},
    {Preview, "PREVIEW", ""},
  )

  # Summary information about an available AI model.
  class ModelSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the model.
    member model_id : ::String, "modelId", required: true

    # **Required.**
    # The lifecycle information for the model.
    member model_lifecycle : AWS::NovaAct::ModelLifecycle, "modelLifecycle", required: true

    # **Required.**
    # The minimum client compatibility version required to use this model.
    member minimum_compatibility_version : ::Int32, "minimumCompatibilityVersion", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The specified resource was not found.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that wasn't found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that wasn't found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The request would exceed one or more service quotas for your account.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that exceeded the quota.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that exceeded the quota.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The service code for the quota that was exceeded.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The code for the specific quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would exceed a service quota limit.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Summary information about a session within a workflow run.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::SortOrder, SortOrder,
    {Asc, "Ascending", ""},
    {Desc, "Descending", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request was denied due to request throttling.
    member message : ::String, "message"

    # The service code where throttling occurred.
    member service_code : ::String, "serviceCode"

    # The quota code related to the throttling.
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before retrying the throttled request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was throttled due to too many requests. Please try again
  # later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # The schema definition for tool input parameters.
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
      # The JSON schema that defines the expected input format for the tool.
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NovaAct::ToolInputSchema::Unknown"))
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
        pull.read_array { arr << ::AWS::NovaAct::ToolInputSchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NovaAct::ToolInputSchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NovaAct::ToolInputSchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NovaAct::ToolInputSchema.to_json(__v, json) } }
        end
      end
    end
  end

  # Specification for a tool that acts can invoke, including its name,
  # description, and input schema.
  class ToolSpec
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the tool that acts will use to invoke it.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of what the tool does and how it should be used.
    member description : ::String, "description", required: true

    # **Required.**
    # The JSON schema that defines the expected input format for the tool.
    member input_schema : AWS::NovaAct::ToolInputSchema::Type, "inputSchema", converter: AWS::NovaAct::ToolInputSchema, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", input_schema="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about where trace data is stored for debugging and
  # monitoring.
  class TraceLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of storage location for the trace data.
    member location_type : (AWS::NovaAct::TraceLocationType | ::String), "locationType", converter: AWS::NovaAct::Converters::TraceLocationType, required: true

    # **Required.**
    # The specific location where the trace data is stored.
    member location : ::String, "location", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::TraceLocationType, TraceLocationType,
    {S3, "S3", ""},
  )

  class UpdateActRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the act.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run containing the act.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    # **Required.**
    # The unique identifier of the session containing the act.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    # **Required.**
    # The unique identifier of the act to update.
    member act_id : ::String, "actId", ignore_serialize: true, required: true, http: {location: :label, wire: "actId"}

    # **Required.**
    # The new status to set for the act.
    member status : (AWS::NovaAct::ActStatus | ::String), "status", converter: AWS::NovaAct::Converters::ActStatus, required: true

    # Error information to associate with the act, if applicable.
    member error : AWS::NovaAct::ActError, "error"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workflow_definition_name="
      @workflow_definition_name.inspect(io)
      io << ", workflow_run_id="
      @workflow_run_id.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", act_id="
      @act_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", error="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateActResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWorkflowRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow definition containing the workflow run.
    member workflow_definition_name : ::String, "workflowDefinitionName", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowDefinitionName"}

    # **Required.**
    # The unique identifier of the workflow run to update.
    member workflow_run_id : ::String, "workflowRunId", ignore_serialize: true, required: true, http: {location: :label, wire: "workflowRunId"}

    # **Required.**
    # The new status to set for the workflow run.
    member status : (AWS::NovaAct::WorkflowRunStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowRunStatus, required: true

    define_shape_methods
  end

  class UpdateWorkflowRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input fails to satisfy the constraints specified by the service.
    member message : ::String, "message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::NovaAct::ValidationExceptionReason | ::String), "reason", converter: AWS::NovaAct::Converters::ValidationExceptionReason

    # The list of fields that failed validation.
    member field_list : ::Array(AWS::NovaAct::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input parameters for the request are invalid.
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
    # A description of the validation error for this field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {InvalidStatus, "InvalidStatus", ""},
    {GuardrailIntervened, "GuardrailIntervened", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::WorkflowDefinitionStatus, WorkflowDefinitionStatus,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary information about a workflow definition, used in list
  # operations.
  class WorkflowDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow definition.
    member workflow_definition_arn : ::String, "workflowDefinitionArn", required: true

    # **Required.**
    # The name of the workflow definition.
    member workflow_definition_name : ::String, "workflowDefinitionName", required: true

    # **Required.**
    # The timestamp when the workflow definition was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the workflow definition.
    member status : (AWS::NovaAct::WorkflowDefinitionStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowDefinitionStatus, required: true

    define_shape_methods
  end

  # Configuration settings for exporting workflow execution data and logs to
  # Amazon Simple Storage Service (Amazon S3).
  class WorkflowExportConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your Amazon S3 bucket, that Nova Act uses to export your
    # workflow data. Note that the IAM role used to access Nova Act must
    # also have write permissions to this bucket.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # An optional prefix for Amazon S3 object keys to organize exported
    # data.
    member s3_key_prefix : ::String, "s3KeyPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NovaAct::WorkflowRunStatus, WorkflowRunStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Deleting, "DELETING", ""},
  )

  # Summary information about a workflow run, including execution status and
  # timing.
  class WorkflowRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow run.
    member workflow_run_arn : ::String, "workflowRunArn", required: true

    # **Required.**
    # The unique identifier of the workflow run.
    member workflow_run_id : ::String, "workflowRunId", required: true

    # **Required.**
    # The current execution status of the workflow run.
    member status : (AWS::NovaAct::WorkflowRunStatus | ::String), "status", converter: AWS::NovaAct::Converters::WorkflowRunStatus, required: true

    # **Required.**
    # The timestamp when the workflow run started execution.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the workflow run completed execution, if
    # applicable.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::DateTimeStringConverter

    # The location where trace information for this workflow run is stored.
    member trace_location : AWS::NovaAct::TraceLocation, "traceLocation"

    define_shape_methods
  end
end
