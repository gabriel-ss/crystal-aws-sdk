require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BedrockAgentRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("bedrock-agent-runtime", config, signing_name: "bedrock", sdk_id: "Bedrock Agent Runtime")
    end

    # Retrieves information from one or more knowledge bases using an
    # agentic approach. Agentic retrieval uses a foundation model to
    # intelligently decompose complex queries into sub-queries and
    # iteratively retrieve relevant information from your knowledge bases.
    # This approach improves retrieval accuracy for complex, multi-step
    # questions that a single retrieval pass might not fully address.
    #
    # The operation returns results through a stream that includes retrieval
    # results, trace events for visibility into the process, and a generated
    # response synthesized from the results by default, which can be turned
    # off.
    def agentic_retrieve_stream(input : AgenticRetrieveStreamRequest, &__user_block : ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/agenticRetrieveStream"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "AgenticRetrieveStream", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "result"
              ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Variants::Result.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type?)
            when "traceEvent"
              ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Variants::TraceEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type?)
            when "responseEvent"
              ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Variants::ResponseEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type?)
            else ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Unknown.new.as(::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceQuotaExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ServiceQuotaExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "conflictException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ConflictException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "dependencyFailedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::DependencyFailedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "badGatewayException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::BadGatewayException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponseOutput::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"           then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException"     then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:agentic_retrieve_stream, ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamRequest, ::AWS::BedrockAgentRuntime::AgenticRetrieveStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _agentic_retrieve_stream_request_parts(input : AgenticRetrieveStreamRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/agenticRetrieveStream"
      ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "AgenticRetrieveStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Checks whether a user has access to a specific document by verifying
    # against the ingested access control list (ACL) in a knowledge base.
    # Use this operation to validate that document-level access control is
    # working as expected after ingestion. To use this operation, you must
    # have the `bedrock:CheckIngestedDocumentAcl` permission.
    rest_operation check_ingested_document_acl, "CheckIngestedDocumentAcl", ::AWS::BedrockAgentRuntime::CheckIngestedDocumentAclRequest, ::AWS::BedrockAgentRuntime::CheckIngestedDocumentAclResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/check-ingested-document-acl", path_shape: "CheckIngestedDocumentAclRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the flow definition snapshot used for a flow execution. The
    # snapshot represents the flow metadata and definition as it existed at
    # the time the execution was started. Note that even if the flow is
    # edited after an execution starts, the snapshot connected to the
    # execution remains unchanged.
    #
    # **Note:**
    #
    # Flow executions is in preview release for Amazon Bedrock and is
    # subject to change.
    rest_operation get_execution_flow_snapshot, "GetExecutionFlowSnapshot", ::AWS::BedrockAgentRuntime::GetExecutionFlowSnapshotRequest, ::AWS::BedrockAgentRuntime::GetExecutionFlowSnapshotResponse, "GET", "/flows/{flowIdentifier}/aliases/{flowAliasIdentifier}/executions/{executionIdentifier}/flowsnapshot", path_shape: "GetExecutionFlowSnapshotRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about a specific flow execution, including its
    # status, start and end times, and any errors that occurred during
    # execution.
    rest_operation get_flow_execution, "GetFlowExecution", ::AWS::BedrockAgentRuntime::GetFlowExecutionRequest, ::AWS::BedrockAgentRuntime::GetFlowExecutionResponse, "GET", "/flows/{flowIdentifier}/aliases/{flowAliasIdentifier}/executions/{executionIdentifier}", path_shape: "GetFlowExecutionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists events that occurred during a flow execution. Events provide
    # detailed information about the execution progress, including node
    # inputs and outputs, flow inputs and outputs, condition results, and
    # failure events.
    #
    # **Note:**
    #
    # Flow executions is in preview release for Amazon Bedrock and is
    # subject to change.
    rest_operation list_flow_execution_events, "ListFlowExecutionEvents", ::AWS::BedrockAgentRuntime::ListFlowExecutionEventsRequest, ::AWS::BedrockAgentRuntime::ListFlowExecutionEventsResponse, "GET", "/flows/{flowIdentifier}/aliases/{flowAliasIdentifier}/executions/{executionIdentifier}/events", path_shape: "ListFlowExecutionEventsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all executions of a flow. Results can be paginated and include
    # summary information about each execution, such as status, start and
    # end times, and the execution's Amazon Resource Name (ARN).
    #
    # **Note:**
    #
    # Flow executions is in preview release for Amazon Bedrock and is
    # subject to change.
    rest_operation list_flow_executions, "ListFlowExecutions", ::AWS::BedrockAgentRuntime::ListFlowExecutionsRequest, ::AWS::BedrockAgentRuntime::ListFlowExecutionsResponse, "GET", "/flows/{flowIdentifier}/executions", path_shape: "ListFlowExecutionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts an execution of an Amazon Bedrock flow. Unlike flows that run
    # until completion or time out after five minutes, flow executions let
    # you run flows asynchronously for longer durations. Flow executions
    # also yield control so that your application can perform other tasks.
    #
    # This operation returns an Amazon Resource Name (ARN) that you can use
    # to track and manage your flow execution.
    #
    # **Note:**
    #
    # Flow executions is in preview release for Amazon Bedrock and is
    # subject to change.
    rest_operation start_flow_execution, "StartFlowExecution", ::AWS::BedrockAgentRuntime::StartFlowExecutionRequest, ::AWS::BedrockAgentRuntime::StartFlowExecutionResponse, "POST", "/flows/{flowIdentifier}/aliases/{flowAliasIdentifier}/executions", path_shape: "StartFlowExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Stops an Amazon Bedrock flow's execution. This operation prevents
    # further processing of the flow and changes the execution status to
    # `Aborted`.
    rest_operation stop_flow_execution, "StopFlowExecution", ::AWS::BedrockAgentRuntime::StopFlowExecutionRequest, ::AWS::BedrockAgentRuntime::StopFlowExecutionResponse, "POST", "/flows/{flowIdentifier}/aliases/{flowAliasIdentifier}/executions/{executionIdentifier}/stop", path_shape: "StopFlowExecutionRequest",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Invokes an alias of a flow to run the inputs that you specify and
    # return the output of each node as a stream. If there's an error, the
    # error is returned. For more information, see [Test a flow in Amazon
    # Bedrock](https://docs.aws.amazon.com/bedrock/latest/userguide/flows-test.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    #
    # **Note:**
    #
    # The CLI doesn't support streaming operations in Amazon Bedrock,
    # including `InvokeFlow`.
    def invoke_flow(input : InvokeFlowRequest, &__user_block : ::AWS::BedrockAgentRuntime::InvokeFlowResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/flows/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.flow_identifier, "InvokeFlowRequest", "flow_identifier"))), "/aliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.flow_alias_identifier, "InvokeFlowRequest", "flow_alias_identifier")))}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "InvokeFlow", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "flowOutputEvent"
              ::AWS::BedrockAgentRuntime::FlowResponseStream::Variants::FlowOutputEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::FlowResponseStream::Type?)
            when "flowCompletionEvent"
              ::AWS::BedrockAgentRuntime::FlowResponseStream::Variants::FlowCompletionEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::FlowResponseStream::Type?)
            when "flowTraceEvent"
              ::AWS::BedrockAgentRuntime::FlowResponseStream::Variants::FlowTraceEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::FlowResponseStream::Type?)
            when "flowMultiTurnInputRequestEvent"
              ::AWS::BedrockAgentRuntime::FlowResponseStream::Variants::FlowMultiTurnInputRequestEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::FlowResponseStream::Type?)
            else ::AWS::BedrockAgentRuntime::FlowResponseStream::Unknown.new.as(::AWS::BedrockAgentRuntime::FlowResponseStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceQuotaExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ServiceQuotaExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "conflictException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ConflictException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "dependencyFailedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::DependencyFailedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "badGatewayException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::BadGatewayException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentRuntime::FlowResponseStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentRuntime::InvokeFlowResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"           then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException"     then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_flow, ::AWS::BedrockAgentRuntime::InvokeFlowRequest, ::AWS::BedrockAgentRuntime::InvokeFlowResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_flow_request_parts(input : InvokeFlowRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/flows/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.flow_identifier, "InvokeFlowRequest", "flow_identifier"))), "/aliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.flow_alias_identifier, "InvokeFlowRequest", "flow_alias_identifier")))}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeFlow",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Generates an SQL query from a natural language query. For more
    # information, see [Generate a query for structured
    # data](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-generate-query.html)
    # in the Amazon Bedrock User Guide.
    rest_operation generate_query, "GenerateQuery", ::AWS::BedrockAgentRuntime::GenerateQueryRequest, ::AWS::BedrockAgentRuntime::GenerateQueryResponse, "POST", "/generateQuery",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the content of an ingested document from a knowledge base,
    # or of an image embedded in the document. Returns a pre-signed URL for
    # downloading the content. Use this operation to display the source of a
    # `Retrieve` result.
    rest_operation get_document_content, "GetDocumentContent", ::AWS::BedrockAgentRuntime::GetDocumentContentRequest, ::AWS::BedrockAgentRuntime::GetDocumentContentResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/documents/{documentId}/content", path_shape: "GetDocumentContentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the ingested access control list (ACL) for a specific
    # document in a knowledge base. Use this operation to inspect the allow
    # and deny lists that were ingested for a document to troubleshoot
    # access control issues. To use this operation, you must have the
    # `bedrock:GetIngestedDocumentAcl` permission.
    rest_operation get_ingested_document_acl, "GetIngestedDocumentAcl", ::AWS::BedrockAgentRuntime::GetIngestedDocumentAclRequest, ::AWS::BedrockAgentRuntime::GetIngestedDocumentAclResponse, "POST", "/knowledgebases/{knowledgeBaseId}/datasources/{dataSourceId}/get-ingested-document-acl", path_shape: "GetIngestedDocumentAclRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Note:**
    #
    # Amazon Bedrock Agents (now Amazon Bedrock Agents Classic) is no longer
    # open to new customers. For capabilities similar to Bedrock Agents
    # Classic, explore Amazon Bedrock AgentCore. Existing customers can
    # continue to use the service as normal. For more information, see
    # [Amazon Bedrock Agents Classic availability
    # change](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-classic-maintenance-mode.html).
    #
    # Sends a prompt for the agent to process and respond to. Note the
    # following fields for the request:
    #
    # - To continue the same conversation with an agent, use the same
    #   `sessionId` value in the request.
    # - To activate trace enablement, turn `enableTrace` to `true`. Trace
    #   enablement helps you follow the agent's reasoning process that led
    #   it to the information it processed, the actions it took, and the
    #   final result it yielded. For more information, see [Trace
    #   enablement](https://docs.aws.amazon.com/bedrock/latest/userguide/agents-test.html#trace-events).
    # - End a conversation by setting `endSession` to `true`.
    # - In the `sessionState` object, you can include attributes for the
    #   session or prompt or, if you configured an action group to return
    #   control, results from invocation of the action group.
    #
    # The response contains both **chunk** and **trace** attributes.
    #
    # The final response is returned in the `bytes` field of the `chunk`
    # object. The `InvokeAgent` returns one chunk for the entire
    # interaction.
    #
    # - The `attribution` object contains citations for parts of the
    #   response.
    # - If you set `enableTrace` to `true` in the request, you can trace the
    #   agent's steps and reasoning process that led it to the response.
    # - If the action predicted was configured to return control, the
    #   response returns parameters for the action, elicited from the user,
    #   in the `returnControl` field.
    # - Errors are also surfaced in the response.
    def invoke_agent(input : InvokeAgentRequest, &__user_block : ::AWS::BedrockAgentRuntime::InvokeAgentResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/agents/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_id, "InvokeAgentRequest", "agent_id"))), "/agentAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_alias_id, "InvokeAgentRequest", "agent_alias_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "InvokeAgentRequest", "session_id"))), "/text"}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "InvokeAgent", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "chunk"
              ::AWS::BedrockAgentRuntime::ResponseStream::Variants::Chunk.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::ResponseStream::Type?)
            when "trace"
              ::AWS::BedrockAgentRuntime::ResponseStream::Variants::Trace.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::ResponseStream::Type?)
            when "returnControl"
              ::AWS::BedrockAgentRuntime::ResponseStream::Variants::ReturnControl.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::ResponseStream::Type?)
            when "files"
              ::AWS::BedrockAgentRuntime::ResponseStream::Variants::Files.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::ResponseStream::Type?)
            else ::AWS::BedrockAgentRuntime::ResponseStream::Unknown.new.as(::AWS::BedrockAgentRuntime::ResponseStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceQuotaExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ServiceQuotaExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "conflictException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ConflictException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "dependencyFailedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::DependencyFailedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "badGatewayException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::BadGatewayException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "modelNotReadyException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ModelNotReadyException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentRuntime::ResponseStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentRuntime::InvokeAgentResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"           then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException"     then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ModelNotReadyException"        then raise ModelNotReadyException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_agent, ::AWS::BedrockAgentRuntime::InvokeAgentRequest, ::AWS::BedrockAgentRuntime::InvokeAgentResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_agent_request_parts(input : InvokeAgentRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/agents/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_id, "InvokeAgentRequest", "agent_id"))), "/agentAliases/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.agent_alias_id, "InvokeAgentRequest", "agent_alias_id"))), "/sessions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "InvokeAgentRequest", "session_id"))), "/text"}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeAgent",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Invokes an inline Amazon Bedrock agent using the configurations you
    # provide with the request.
    #
    # - Specify the following fields for security purposes. (Optional)
    #   `customerEncryptionKeyArn` – The Amazon Resource Name (ARN) of a
    #   KMS key to encrypt the creation of the agent.
    # - (Optional) `idleSessionTTLinSeconds` – Specify the number of
    #   seconds for which the agent should maintain session information.
    #   After this time expires, the subsequent `InvokeInlineAgent` request
    #   begins a new session.
    #
    # To override the default prompt behavior for agent orchestration and to
    # use advanced prompts, include a `promptOverrideConfiguration` object.
    # For more information, see [Advanced
    # prompts](https://docs.aws.amazon.com/bedrock/latest/userguide/advanced-prompts.html).
    #
    # The agent instructions will not be honored if your agent has only one
    # knowledge base, uses default prompts, has no action group, and user
    # input is disabled.
    def invoke_inline_agent(input : InvokeInlineAgentRequest, &__user_block : ::AWS::BedrockAgentRuntime::InvokeInlineAgentResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/agents/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "InvokeInlineAgentRequest", "session_id")))}.join("")
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "InvokeInlineAgent", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "chunk"
              ::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Variants::Chunk.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type?)
            when "trace"
              ::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Variants::Trace.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type?)
            when "returnControl"
              ::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Variants::ReturnControl.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type?)
            when "files"
              ::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Variants::Files.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type?)
            else ::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Unknown.new.as(::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceQuotaExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ServiceQuotaExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "conflictException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ConflictException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "dependencyFailedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::DependencyFailedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "badGatewayException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::BadGatewayException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentRuntime::InlineAgentResponseStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentRuntime::InvokeInlineAgentResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"           then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException"     then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_inline_agent, ::AWS::BedrockAgentRuntime::InvokeInlineAgentRequest, ::AWS::BedrockAgentRuntime::InvokeInlineAgentResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_inline_agent_request_parts(input : InvokeInlineAgentRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/agents/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.session_id, "InvokeInlineAgentRequest", "session_id")))}.join("")
      ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeInlineAgent",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Deletes memory from the specified memory identifier.
    rest_operation delete_agent_memory, "DeleteAgentMemory", ::AWS::BedrockAgentRuntime::DeleteAgentMemoryRequest, ::AWS::BedrockAgentRuntime::DeleteAgentMemoryResponse, "DELETE", "/agents/{agentId}/agentAliases/{agentAliasId}/memories", path_shape: "DeleteAgentMemoryRequest",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Gets the sessions stored in the memory of the agent.
    rest_operation get_agent_memory, "GetAgentMemory", ::AWS::BedrockAgentRuntime::GetAgentMemoryRequest, ::AWS::BedrockAgentRuntime::GetAgentMemoryResponse, "GET", "/agents/{agentId}/agentAliases/{agentAliasId}/memories", path_shape: "GetAgentMemoryRequest",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Optimizes a prompt for the task that you specify. For more
    # information, see [Optimize a
    # prompt](https://docs.aws.amazon.com/bedrock/latest/userguide/prompt-management-optimize.html)
    # in the [Amazon Bedrock User
    # Guide](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html).
    def optimize_prompt(input : OptimizePromptRequest, &__user_block : ::AWS::BedrockAgentRuntime::OptimizePromptResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/optimize-prompt"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "OptimizePrompt", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "optimizedPromptEvent"
              ::AWS::BedrockAgentRuntime::OptimizedPromptStream::Variants::OptimizedPromptEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::OptimizedPromptStream::Type?)
            when "analyzePromptEvent"
              ::AWS::BedrockAgentRuntime::OptimizedPromptStream::Variants::AnalyzePromptEvent.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::OptimizedPromptStream::Type?)
            else ::AWS::BedrockAgentRuntime::OptimizedPromptStream::Unknown.new.as(::AWS::BedrockAgentRuntime::OptimizedPromptStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "dependencyFailedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::DependencyFailedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "badGatewayException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::BadGatewayException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentRuntime::OptimizedPromptStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentRuntime::OptimizePromptResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"     then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"       then raise BadGatewayException.from_response(__response, __err_body)
          when "DependencyFailedException" then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"   then raise InternalServerException.from_response(__response, __err_body)
          when "ThrottlingException"       then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"       then raise ValidationException.from_response(__response, __err_body)
          else                                  raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:optimize_prompt, ::AWS::BedrockAgentRuntime::OptimizePromptRequest, ::AWS::BedrockAgentRuntime::OptimizePromptResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _optimize_prompt_request_parts(input : OptimizePromptRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/optimize-prompt"
      ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "OptimizePrompt",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Reranks the relevance of sources based on queries. For more
    # information, see [Improve the relevance of query responses with a
    # reranker
    # model](https://docs.aws.amazon.com/bedrock/latest/userguide/rerank.html).
    rest_operation rerank, "Rerank", ::AWS::BedrockAgentRuntime::RerankRequest, ::AWS::BedrockAgentRuntime::RerankResponse, "POST", "/rerank",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Queries a knowledge base and generates responses based on the
    # retrieved results and using the specified foundation model or
    # [inference
    # profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html).
    # The response only cites sources that are relevant to the query.
    #
    # **Note:**
    #
    # This API cannot be used with managed knowledge bases. Use
    # [AgenticRetrieveStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_AgenticRetrieveStream.html)
    # or
    # [Retrieve](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html)
    # with managed knowledge bases.
    rest_operation retrieve_and_generate, "RetrieveAndGenerate", ::AWS::BedrockAgentRuntime::RetrieveAndGenerateRequest, ::AWS::BedrockAgentRuntime::RetrieveAndGenerateResponse, "POST", "/retrieveAndGenerate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Queries a knowledge base and generates responses based on the
    # retrieved results, with output in streaming format.
    #
    # **Note:**
    #
    # This API cannot be used with managed knowledge bases. Use
    # [AgenticRetrieveStream](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_AgenticRetrieveStream.html)
    # or
    # [Retrieve](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_Retrieve.html)
    # with managed knowledge bases.
    #
    # **Note:**
    #
    # The CLI doesn't support streaming operations in Amazon Bedrock,
    # including `InvokeModelWithResponseStream`.
    #
    # This operation requires permission for the
    # `bedrock:RetrieveAndGenerate` action.
    def retrieve_and_generate_stream(input : RetrieveAndGenerateStreamRequest, &__user_block : ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/retrieveAndGenerateStream"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "RetrieveAndGenerateStream", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new, static_endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "output"
              ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Variants::Output.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type?)
            when "citation"
              ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Variants::Citation.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type?)
            when "guardrail"
              ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Variants::Guardrail.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type?)
            else ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Unknown.new.as(::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "internalServerException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::InternalServerException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "validationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ValidationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "serviceQuotaExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ServiceQuotaExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "conflictException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::ConflictException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "dependencyFailedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::DependencyFailedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "badGatewayException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::BedrockAgentRuntime::BadGatewayException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponseOutput::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "BadGatewayException"           then raise BadGatewayException.from_response(__response, __err_body)
          when "ConflictException"             then raise ConflictException.from_response(__response, __err_body)
          when "DependencyFailedException"     then raise DependencyFailedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:retrieve_and_generate_stream, ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamRequest, ::AWS::BedrockAgentRuntime::RetrieveAndGenerateStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _retrieve_and_generate_stream_request_parts(input : RetrieveAndGenerateStreamRequest) : ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/retrieveAndGenerateStream"
      ::AWS::PreparedRequest(::AWS::BedrockAgentRuntime::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "RetrieveAndGenerateStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::BedrockAgentRuntime::Client::EndpointParams.new,
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Queries a knowledge base and retrieves information from it.
    rest_operation retrieve, "Retrieve", ::AWS::BedrockAgentRuntime::RetrieveRequest, ::AWS::BedrockAgentRuntime::RetrieveResponse, "POST", "/knowledgebases/{knowledgeBaseId}/retrieve", path_shape: "RetrieveRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadGatewayException, ConflictException, DependencyFailedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a session to temporarily store conversations for generative AI
    # (GenAI) applications built with open-source frameworks such as
    # LangGraph and LlamaIndex. Sessions enable you to save the state of
    # conversations at checkpoints, with the added security and
    # infrastructure of Amazon Web Services. For more information, see
    # [Store and retrieve conversation history and context with Amazon
    # Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    #
    # By default, Amazon Bedrock uses Amazon Web Services-managed keys for
    # session encryption, including session metadata, or you can use your
    # own KMS key. For more information, see [Amazon Bedrock session
    # encryption](https://docs.aws.amazon.com/bedrock/latest/userguide/session-encryption.html).
    #
    # **Note:**
    #
    # You use a session to store state and conversation history for
    # generative AI applications built with open-source frameworks. For
    # Amazon Bedrock Agents, the service automatically manages conversation
    # context and associates them with the agent-specific sessionId you
    # specify in the
    # [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html)
    # API operation.
    #
    # Related APIs:
    #
    # - [ListSessions](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_ListSessions.html)
    # - [GetSession](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_GetSession.html)
    # - [EndSession](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_EndSession.html)
    # - [DeleteSession](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_DeleteSession.html)
    rest_operation create_session, "CreateSession", ::AWS::BedrockAgentRuntime::CreateSessionRequest, ::AWS::BedrockAgentRuntime::CreateSessionResponse, "PUT", "/sessions/",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves details about a specific session. For more information about
    # sessions, see [Store and retrieve conversation history and context
    # with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation get_session, "GetSession", ::AWS::BedrockAgentRuntime::GetSessionRequest, ::AWS::BedrockAgentRuntime::GetSessionResponse, "GET", "/sessions/{sessionIdentifier}/", path_shape: "GetSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the metadata or encryption settings of a session. For more
    # information about sessions, see [Store and retrieve conversation
    # history and context with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation update_session, "UpdateSession", ::AWS::BedrockAgentRuntime::UpdateSessionRequest, ::AWS::BedrockAgentRuntime::UpdateSessionResponse, "PUT", "/sessions/{sessionIdentifier}/", path_shape: "UpdateSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a session that you ended. You can't delete a session with an
    # `ACTIVE` status. To delete an active session, you must first end it
    # with the
    # [EndSession](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_EndSession.html)
    # API operation. For more information about sessions, see [Store and
    # retrieve conversation history and context with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation delete_session, "DeleteSession", ::AWS::BedrockAgentRuntime::DeleteSessionRequest, ::AWS::BedrockAgentRuntime::DeleteSessionResponse, "DELETE", "/sessions/{sessionIdentifier}/", path_shape: "DeleteSessionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all sessions in your Amazon Web Services account. For more
    # information about sessions, see [Store and retrieve conversation
    # history and context with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation list_sessions, "ListSessions", ::AWS::BedrockAgentRuntime::ListSessionsRequest, ::AWS::BedrockAgentRuntime::ListSessionsResponse, "POST", "/sessions/",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Ends the session. After you end a session, you can still access its
    # content but you can’t add to it. To delete the session and it's
    # content, you use the DeleteSession API operation. For more information
    # about sessions, see [Store and retrieve conversation history and
    # context with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation end_session, "EndSession", ::AWS::BedrockAgentRuntime::EndSessionRequest, ::AWS::BedrockAgentRuntime::EndSessionResponse, "PATCH", "/sessions/{sessionIdentifier}", path_shape: "EndSessionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new invocation within a session. An invocation groups the
    # related invocation steps that store the content from a conversation.
    # For more information about sessions, see [Store and retrieve
    # conversation history and context with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    #
    # Related APIs
    #
    # - [ListInvocations](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_ListInvocations.html)
    # - [ListSessions](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_ListSessions.html)
    # - [GetSession](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_GetSession.html)
    rest_operation create_invocation, "CreateInvocation", ::AWS::BedrockAgentRuntime::CreateInvocationRequest, ::AWS::BedrockAgentRuntime::CreateInvocationResponse, "PUT", "/sessions/{sessionIdentifier}/invocations/", path_shape: "CreateInvocationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Lists all invocations associated with a specific session. For more
    # information about sessions, see [Store and retrieve conversation
    # history and context with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation list_invocations, "ListInvocations", ::AWS::BedrockAgentRuntime::ListInvocationsRequest, ::AWS::BedrockAgentRuntime::ListInvocationsResponse, "POST", "/sessions/{sessionIdentifier}/invocations/", path_shape: "ListInvocationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Add an invocation step to an invocation in a session. An invocation
    # step stores fine-grained state checkpoints, including text and images,
    # for each interaction. For more information about sessions, see [Store
    # and retrieve conversation history and context with Amazon Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    #
    # Related APIs:
    #
    # - [GetInvocationStep](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_GetInvocationStep.html)
    # - [ListInvocationSteps](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_ListInvocationSteps.html)
    # - [ListInvocations](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_ListInvocations.html)
    # - [ListSessions](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_ListInvocations.html)
    rest_operation put_invocation_step, "PutInvocationStep", ::AWS::BedrockAgentRuntime::PutInvocationStepRequest, ::AWS::BedrockAgentRuntime::PutInvocationStepResponse, "PUT", "/sessions/{sessionIdentifier}/invocationSteps/", path_shape: "PutInvocationStepRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the details of a specific invocation step within an
    # invocation in a session. For more information about sessions, see
    # [Store and retrieve conversation history and context with Amazon
    # Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation get_invocation_step, "GetInvocationStep", ::AWS::BedrockAgentRuntime::GetInvocationStepRequest, ::AWS::BedrockAgentRuntime::GetInvocationStepResponse, "POST", "/sessions/{sessionIdentifier}/invocationSteps/{invocationStepId}", path_shape: "GetInvocationStepRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all invocation steps associated with a session and optionally,
    # an invocation within the session. For more information about sessions,
    # see [Store and retrieve conversation history and context with Amazon
    # Bedrock
    # sessions](https://docs.aws.amazon.com/bedrock/latest/userguide/sessions.html).
    rest_operation list_invocation_steps, "ListInvocationSteps", ::AWS::BedrockAgentRuntime::ListInvocationStepsRequest, ::AWS::BedrockAgentRuntime::ListInvocationStepsResponse, "POST", "/sessions/{sessionIdentifier}/invocationSteps/", path_shape: "ListInvocationStepsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all the tags for the resource you specify.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BedrockAgentRuntime::ListTagsForResourceRequest, ::AWS::BedrockAgentRuntime::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associate tags with a resource. For more information, see [Tagging
    # resources](https://docs.aws.amazon.com/bedrock/latest/userguide/what-is-service.html)
    # in the Amazon Bedrock User Guide.
    rest_operation tag_resource, "TagResource", ::AWS::BedrockAgentRuntime::TagResourceRequest, ::AWS::BedrockAgentRuntime::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Remove tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::BedrockAgentRuntime::UntagResourceRequest, ::AWS::BedrockAgentRuntime::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_flow_execution_events_pages(input : ListFlowExecutionEventsRequest) : ::Iterator(ListFlowExecutionEventsResponse)
      Paginators::ListFlowExecutionEvents.new(self, input)
    end

    define_kwargs_overload(:list_flow_execution_events_pages, ListFlowExecutionEventsRequest, ::Iterator(ListFlowExecutionEventsResponse))

    def list_flow_execution_events_each_item(input : ListFlowExecutionEventsRequest) : ::Iterator(FlowExecutionEvent::Type)
      list_flow_execution_events_pages(input).flat_map do |page|
        page.flow_execution_events || ::Array(FlowExecutionEvent::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_execution_events_each_item, ListFlowExecutionEventsRequest, ::Iterator(FlowExecutionEvent::Type))

    def list_flow_executions_pages(input : ListFlowExecutionsRequest) : ::Iterator(ListFlowExecutionsResponse)
      Paginators::ListFlowExecutions.new(self, input)
    end

    define_kwargs_overload(:list_flow_executions_pages, ListFlowExecutionsRequest, ::Iterator(ListFlowExecutionsResponse))

    def list_flow_executions_each_item(input : ListFlowExecutionsRequest) : ::Iterator(FlowExecutionSummary)
      list_flow_executions_pages(input).flat_map do |page|
        page.flow_execution_summaries || ::Array(FlowExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flow_executions_each_item, ListFlowExecutionsRequest, ::Iterator(FlowExecutionSummary))

    def get_agent_memory_pages(input : GetAgentMemoryRequest) : ::Iterator(GetAgentMemoryResponse)
      Paginators::GetAgentMemory.new(self, input)
    end

    define_kwargs_overload(:get_agent_memory_pages, GetAgentMemoryRequest, ::Iterator(GetAgentMemoryResponse))

    def get_agent_memory_each_item(input : GetAgentMemoryRequest) : ::Iterator(Memory::Type)
      get_agent_memory_pages(input).flat_map do |page|
        page.memory_contents || ::Array(Memory::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_agent_memory_each_item, GetAgentMemoryRequest, ::Iterator(Memory::Type))

    def rerank_pages(input : RerankRequest) : ::Iterator(RerankResponse)
      Paginators::Rerank.new(self, input)
    end

    define_kwargs_overload(:rerank_pages, RerankRequest, ::Iterator(RerankResponse))

    def rerank_each_item(input : RerankRequest) : ::Iterator(RerankResult)
      rerank_pages(input).flat_map do |page|
        page.results || ::Array(RerankResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:rerank_each_item, RerankRequest, ::Iterator(RerankResult))

    def retrieve_pages(input : RetrieveRequest) : ::Iterator(RetrieveResponse)
      Paginators::Retrieve.new(self, input)
    end

    define_kwargs_overload(:retrieve_pages, RetrieveRequest, ::Iterator(RetrieveResponse))

    def retrieve_each_item(input : RetrieveRequest) : ::Iterator(KnowledgeBaseRetrievalResult)
      retrieve_pages(input).flat_map do |page|
        page.retrieval_results || ::Array(KnowledgeBaseRetrievalResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:retrieve_each_item, RetrieveRequest, ::Iterator(KnowledgeBaseRetrievalResult))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(SessionSummary)
      list_sessions_pages(input).flat_map do |page|
        page.session_summaries || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(SessionSummary))

    def list_invocations_pages(input : ListInvocationsRequest) : ::Iterator(ListInvocationsResponse)
      Paginators::ListInvocations.new(self, input)
    end

    define_kwargs_overload(:list_invocations_pages, ListInvocationsRequest, ::Iterator(ListInvocationsResponse))

    def list_invocations_each_item(input : ListInvocationsRequest) : ::Iterator(InvocationSummary)
      list_invocations_pages(input).flat_map do |page|
        page.invocation_summaries || ::Array(InvocationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invocations_each_item, ListInvocationsRequest, ::Iterator(InvocationSummary))

    def list_invocation_steps_pages(input : ListInvocationStepsRequest) : ::Iterator(ListInvocationStepsResponse)
      Paginators::ListInvocationSteps.new(self, input)
    end

    define_kwargs_overload(:list_invocation_steps_pages, ListInvocationStepsRequest, ::Iterator(ListInvocationStepsResponse))

    def list_invocation_steps_each_item(input : ListInvocationStepsRequest) : ::Iterator(InvocationStepSummary)
      list_invocation_steps_pages(input).flat_map do |page|
        page.invocation_step_summaries || ::Array(InvocationStepSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invocation_steps_each_item, ListInvocationStepsRequest, ::Iterator(InvocationStepSummary))
    OPERATIONS = {
      {name: :agentic_retrieve_stream, input: AgenticRetrieveStreamRequest, output: AgenticRetrieveStreamResponse, kind: :event_stream},
      {name: :check_ingested_document_acl, input: CheckIngestedDocumentAclRequest, output: CheckIngestedDocumentAclResponse, kind: :request},
      {name: :get_execution_flow_snapshot, input: GetExecutionFlowSnapshotRequest, output: GetExecutionFlowSnapshotResponse, kind: :request},
      {name: :get_flow_execution, input: GetFlowExecutionRequest, output: GetFlowExecutionResponse, kind: :request},
      {name: :list_flow_execution_events, input: ListFlowExecutionEventsRequest, output: ListFlowExecutionEventsResponse, kind: :request},
      {name: :list_flow_executions, input: ListFlowExecutionsRequest, output: ListFlowExecutionsResponse, kind: :request},
      {name: :start_flow_execution, input: StartFlowExecutionRequest, output: StartFlowExecutionResponse, kind: :request},
      {name: :stop_flow_execution, input: StopFlowExecutionRequest, output: StopFlowExecutionResponse, kind: :request},
      {name: :invoke_flow, input: InvokeFlowRequest, output: InvokeFlowResponse, kind: :event_stream},
      {name: :generate_query, input: GenerateQueryRequest, output: GenerateQueryResponse, kind: :request},
      {name: :get_document_content, input: GetDocumentContentRequest, output: GetDocumentContentResponse, kind: :request},
      {name: :get_ingested_document_acl, input: GetIngestedDocumentAclRequest, output: GetIngestedDocumentAclResponse, kind: :request},
      {name: :invoke_agent, input: InvokeAgentRequest, output: InvokeAgentResponse, kind: :event_stream},
      {name: :invoke_inline_agent, input: InvokeInlineAgentRequest, output: InvokeInlineAgentResponse, kind: :event_stream},
      {name: :delete_agent_memory, input: DeleteAgentMemoryRequest, output: DeleteAgentMemoryResponse, kind: :request},
      {name: :get_agent_memory, input: GetAgentMemoryRequest, output: GetAgentMemoryResponse, kind: :request},
      {name: :optimize_prompt, input: OptimizePromptRequest, output: OptimizePromptResponse, kind: :event_stream},
      {name: :rerank, input: RerankRequest, output: RerankResponse, kind: :request},
      {name: :retrieve_and_generate, input: RetrieveAndGenerateRequest, output: RetrieveAndGenerateResponse, kind: :request},
      {name: :retrieve_and_generate_stream, input: RetrieveAndGenerateStreamRequest, output: RetrieveAndGenerateStreamResponse, kind: :event_stream},
      {name: :retrieve, input: RetrieveRequest, output: RetrieveResponse, kind: :request},
      {name: :create_session, input: CreateSessionRequest, output: CreateSessionResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :update_session, input: UpdateSessionRequest, output: UpdateSessionResponse, kind: :request},
      {name: :delete_session, input: DeleteSessionRequest, output: DeleteSessionResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :end_session, input: EndSessionRequest, output: EndSessionResponse, kind: :request},
      {name: :create_invocation, input: CreateInvocationRequest, output: CreateInvocationResponse, kind: :request},
      {name: :list_invocations, input: ListInvocationsRequest, output: ListInvocationsResponse, kind: :request},
      {name: :put_invocation_step, input: PutInvocationStepRequest, output: PutInvocationStepResponse, kind: :request},
      {name: :get_invocation_step, input: GetInvocationStepRequest, output: GetInvocationStepResponse, kind: :request},
      {name: :list_invocation_steps, input: ListInvocationStepsRequest, output: ListInvocationStepsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
